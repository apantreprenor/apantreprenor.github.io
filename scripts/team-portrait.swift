// Team portrait cropper.
//
// Takes any photo of a team member and writes the two 4:5 files the site needs:
//   <basename>.jpg       480x600   (1x)
//   <basename>@2x.jpg    720x900   (2x)
//
// The crop is centred on the detected face, with headroom tuned to the
// .person-portrait / .profile-portrait cards (aspect-ratio 4/5, object-fit: cover).
//
// Usage:
//   swift scripts/team-portrait.swift <input.jpg> <output-basename> [--pick largest|left|right|<n>]
//
// For group photos Vision finds several faces; --pick selects one (1-based index
// in the printed left-to-right list). Default is the largest face.
//
// Requires only the macOS SDK (Vision + CoreImage) — no installs.

import AppKit
import CoreImage
import ImageIO
import Vision

let args = CommandLine.arguments
guard args.count >= 3 else {
    print("usage: swift scripts/team-portrait.swift <input.jpg> <output-basename> [--pick largest|left|right|<n>]")
    exit(2)
}
let inputURL = URL(fileURLWithPath: args[1])
let baseName = args[2]
var pick = "largest"
if let flagIndex = args.firstIndex(of: "--pick"), flagIndex + 1 < args.count {
    pick = args[flagIndex + 1]
}

// MARK: - Load with EXIF orientation applied

guard let source = CGImageSourceCreateWithURL(inputURL as CFURL, nil),
      let cgImage = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
    FileHandle.standardError.write(Data("cannot read \(args[1])\n".utf8))
    exit(1)
}

var orientation: CGImagePropertyOrientation = .up
if let props = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
   let raw = props[kCGImagePropertyOrientation] as? UInt32,
   let parsed = CGImagePropertyOrientation(rawValue: raw) {
    orientation = parsed
}

var image = CIImage(cgImage: cgImage).oriented(orientation)
image = image.transformed(by: CGAffineTransform(translationX: -image.extent.minX, y: -image.extent.minY))
let size = image.extent.size
let width = size.width, height = size.height

// MARK: - Detect faces

let request = VNDetectFaceRectanglesRequest()
try VNImageRequestHandler(ciImage: image, orientation: .up, options: [:]).perform([request])
let faces = (request.results ?? []).sorted { $0.boundingBox.minX < $1.boundingBox.minX }

if faces.isEmpty {
    FileHandle.standardError.write(Data("no face detected in \(args[1]); crop by hand\n".utf8))
    exit(1)
}

print("\(faces.count) face(s) detected:")
for (index, face) in faces.enumerated() {
    let b = face.boundingBox
    let px = CGRect(x: b.minX * width, y: b.minY * height, width: b.width * width, height: b.height * height)
    print(String(format: "  %d. x=%.0f y=%.0f w=%.0f h=%.0f", index + 1, px.minX, px.minY, px.width, px.height))
}

func chosenFace() -> VNFaceObservation {
    switch pick {
    case "largest": return faces.max { $0.boundingBox.width < $1.boundingBox.width }!
    case "left": return faces.first!
    case "right": return faces.last!
    default:
        guard let index = Int(pick), index >= 1, index <= faces.count else {
            FileHandle.standardError.write(Data("bad --pick \(pick)\n".utf8))
            exit(2)
        }
        return faces[index - 1]
    }
}

let face = chosenFace()
let box = face.boundingBox
// Vision normalised boxes: origin bottom-left. Work in top-left coordinates below.
let faceWidth = box.width * width
let faceHeight = box.height * height
let faceCenterX = (box.minX + box.width / 2) * width
let faceCenterTop = height - (box.minY + box.height / 2) * height

// MARK: - Portrait crop geometry (4:5)

// Head + shoulders: ~3.1 face heights tall keeps the same framing as the
// hand-cropped portraits already in images/team/.
var cropHeight = faceHeight * 3.1
var cropWidth = cropHeight * 0.8
if cropWidth > width { cropWidth = width; cropHeight = cropWidth * 1.25 }
if cropHeight > height { cropHeight = height; cropWidth = cropHeight * 0.8 }

// Face centre sits at 42% of the height: eyes above the middle, room for shoulders.
var cropTop = faceCenterTop - 0.42 * cropHeight
var cropLeft = faceCenterX - cropWidth / 2
cropLeft = min(max(0, cropLeft), width - cropWidth)
cropTop = min(max(0, cropTop), height - cropHeight)

let cropRect = CGRect(x: cropLeft, y: height - cropTop - cropHeight, width: cropWidth, height: cropHeight)
let cropped = image.cropped(to: cropRect).transformed(by: CGAffineTransform(translationX: -cropRect.minX, y: -cropRect.minY))
print(String(format: "crop %.0fx%.0f at (%.0f, %.0f) of %.0fx%.0f", cropWidth, cropHeight, cropLeft, cropTop, width, height))

// MARK: - Resample and write

let context = CIContext(options: [.useSoftwareRenderer: false])
let colorSpace = CGColorSpace(name: CGColorSpace.sRGB)!

func write(width targetWidth: Int, height targetHeight: Int, to url: URL) {
    let scale = CGFloat(targetWidth) / cropRect.width
    var out = cropped.applyingFilter("CILanczosScaleTransform", parameters: [
        "inputScale": scale,
        "inputAspectRatio": 1.0,
    ])
    if scale < 1 {
        // Downscaling a sharp phone photo reads slightly crunchy on screen without a
        // whisper of local contrast.
        out = out.applyingFilter("CIUnsharpMask", parameters: ["inputRadius": 1.0, "inputIntensity": 0.2])
    }
    out = out.cropped(to: CGRect(x: 0, y: 0, width: targetWidth, height: targetHeight))
    guard let data = context.jpegRepresentation(of: out, colorSpace: colorSpace, options: [
        kCGImageDestinationLossyCompressionQuality as CIImageRepresentationOption: 0.88,
    ]) else {
        FileHandle.standardError.write(Data("failed to encode \(url.path)\n".utf8))
        exit(1)
    }
    try? data.write(to: url)
    print("wrote \(url.path)")
}

write(width: 480, height: 600, to: URL(fileURLWithPath: "\(baseName).jpg"))
write(width: 720, height: 900, to: URL(fileURLWithPath: "\(baseName)@2x.jpg"))
