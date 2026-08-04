import AppKit

let size = NSSize(width: 1024, height: 1024)
let image = NSImage(size: size)
image.lockFocus()

NSGraphicsContext.current?.imageInterpolation = .high

NSGraphicsContext.saveGraphicsState()
let shadow = NSShadow()
shadow.shadowColor = NSColor.black.withAlphaComponent(0.28)
shadow.shadowBlurRadius = 34
shadow.shadowOffset = NSSize(width: 0, height: -16)
shadow.set()

let backgroundRect = NSRect(x: 76, y: 76, width: 872, height: 872)
let background = NSBezierPath(roundedRect: backgroundRect, xRadius: 205, yRadius: 205)
let gradient = NSGradient(
    starting: NSColor(red: 0.10, green: 0.24, blue: 0.55, alpha: 1),
    ending: NSColor(red: 0.10, green: 0.72, blue: 0.70, alpha: 1)
)!
gradient.draw(in: background, angle: -52)

NSGraphicsContext.restoreGraphicsState()

func drawDocument(_ rect: NSRect, alpha: CGFloat) {
    let path = NSBezierPath(roundedRect: rect, xRadius: 48, yRadius: 48)
    NSColor.white.withAlphaComponent(alpha).setFill()
    path.fill()
}

drawDocument(NSRect(x: 250, y: 340, width: 455, height: 440), alpha: 0.76)
drawDocument(NSRect(x: 322, y: 258, width: 455, height: 440), alpha: 0.96)

let lineColor = NSColor(red: 0.10, green: 0.36, blue: 0.61, alpha: 0.83)
lineColor.setStroke()
for y in [585, 515, 445] as [CGFloat] {
    let line = NSBezierPath()
    line.lineWidth = 24
    line.lineCapStyle = .round
    line.move(to: NSPoint(x: 418, y: y))
    line.line(to: NSPoint(x: 681, y: y))
    line.stroke()
}

let pathLine = NSBezierPath()
pathLine.lineWidth = 30
pathLine.lineCapStyle = .round
pathLine.lineJoinStyle = .round
pathLine.move(to: NSPoint(x: 360, y: 375))
pathLine.curve(
    to: NSPoint(x: 686, y: 365),
    controlPoint1: NSPoint(x: 455, y: 270),
    controlPoint2: NSPoint(x: 585, y: 470)
)
NSColor(red: 0.04, green: 0.66, blue: 0.61, alpha: 1).setStroke()
pathLine.stroke()

for point in [NSPoint(x: 360, y: 375), NSPoint(x: 686, y: 365)] {
    let node = NSBezierPath(ovalIn: NSRect(x: point.x - 31, y: point.y - 31, width: 62, height: 62))
    NSColor.white.setFill()
    node.fill()
    NSColor(red: 0.04, green: 0.66, blue: 0.61, alpha: 1).setStroke()
    node.lineWidth = 16
    node.stroke()
}

image.unlockFocus()

guard
    let tiff = image.tiffRepresentation,
    let bitmap = NSBitmapImageRep(data: tiff),
    let png = bitmap.representation(using: .png, properties: [:])
else {
    fatalError("Unable to render icon")
}

try png.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
