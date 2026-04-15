//
//  UIViewDesignable.swift
//  Taskly
//
//  Created by Deepak  on 07/04/26.
//

import UIKit

@IBDesignable
class UIViewDesignable: UIView {
    
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet { layer.cornerRadius = cornerRadius }
    }
    
    @IBInspectable var shadowRadius: CGFloat = 0 {
        didSet { layer.shadowRadius = shadowRadius }
    }
    
    @IBInspectable var shadowOpacity: Float = 0 {
        didSet { layer.shadowOpacity = shadowOpacity }
    }
    
    @IBInspectable var shadowOffset: CGSize = .init(width: 0, height: 0) {
        didSet { layer.shadowOffset = shadowOffset }
    }
    
    @IBInspectable var shadowColor: UIColor = .clear {
        didSet { layer.shadowColor = shadowColor.cgColor }
    }
    
    @IBInspectable var borderColor: UIColor = .clear {
        didSet { layer.borderColor = borderColor.cgColor }
    }
    
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet { layer.borderWidth = borderWidth }
    }
}

@IBDesignable
class UIViewMaskedCornersDesignable: UIView {
    
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet { updateMask() }
    }
    @IBInspectable var topLeft: Bool = false {
        didSet { updateMask() }
    }
    @IBInspectable var topRight: Bool = false {
        didSet { updateMask() }
    }
    @IBInspectable var bottomLeft: Bool = false {
        didSet { updateMask() }
    }
    @IBInspectable var bottomRight: Bool = false {
        didSet { updateMask() }
    }
    
    @IBInspectable var shadowRadius: CGFloat = 0 {
        didSet { layer.shadowRadius = shadowRadius }
    }
    @IBInspectable var shadowOpacity: Float = 0 {
        didSet { layer.shadowOpacity = shadowOpacity }
    }
    @IBInspectable var shadowOffset: CGSize = .zero {
        didSet { layer.shadowOffset = shadowOffset }
    }
    @IBInspectable var shadowColor: UIColor = .clear {
        didSet { layer.shadowColor = shadowColor.cgColor }
    }
    
    @IBInspectable var borderColor: UIColor = .clear {
        didSet { layer.borderColor = borderColor.cgColor }
    }
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet { layer.borderWidth = borderWidth }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        updateMask()
    }
    
    override func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder()
        updateMask()
    }
    
    private func updateMask() {
        var maskedCorners: CACornerMask = []
        if topLeft { maskedCorners.insert(.layerMinXMinYCorner) }
        if topRight { maskedCorners.insert(.layerMaxXMinYCorner) }
        if bottomLeft { maskedCorners.insert(.layerMinXMaxYCorner) }
        if bottomRight { maskedCorners.insert(.layerMaxXMaxYCorner) }
        
        layer.cornerRadius = cornerRadius
        layer.maskedCorners = maskedCorners
        layer.masksToBounds = false
    }
}


@IBDesignable
class UIStackDesignable: UIStackView {
    
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet { layer.cornerRadius = cornerRadius }
    }
    
    @IBInspectable var shadowRadius: CGFloat = 0 {
        didSet { layer.shadowRadius = shadowRadius }
    }
    
    @IBInspectable var shadowOpacity: Float = 0 {
        didSet { layer.shadowOpacity = shadowOpacity }
    }
    
    @IBInspectable var shadowOffset: CGSize = .init(width: 0, height: 0) {
        didSet { layer.shadowOffset = shadowOffset }
    }
    
    @IBInspectable var shadowColor: UIColor = .clear {
        didSet { layer.shadowColor = shadowColor.cgColor }
    }
    
    @IBInspectable var borderColor: UIColor = .clear {
        didSet { layer.borderColor = borderColor.cgColor }
    }
    
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet { layer.borderWidth = borderWidth }
    }
}

@IBDesignable
class UIStackMaskedCornersDesignable: UIStackView {
    
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet { updateMask() }
    }
    @IBInspectable var topLeft: Bool = false {
        didSet { updateMask() }
    }
    @IBInspectable var topRight: Bool = false {
        didSet { updateMask() }
    }
    @IBInspectable var bottomLeft: Bool = false {
        didSet { updateMask() }
    }
    @IBInspectable var bottomRight: Bool = false {
        didSet { updateMask() }
    }
    
    @IBInspectable var shadowRadius: CGFloat = 0 {
        didSet { layer.shadowRadius = shadowRadius }
    }
    @IBInspectable var shadowOpacity: Float = 0 {
        didSet { layer.shadowOpacity = shadowOpacity }
    }
    @IBInspectable var shadowOffset: CGSize = .zero {
        didSet { layer.shadowOffset = shadowOffset }
    }
    @IBInspectable var shadowColor: UIColor = .clear {
        didSet { layer.shadowColor = shadowColor.cgColor }
    }
    
    @IBInspectable var borderColor: UIColor = .clear {
        didSet { layer.borderColor = borderColor.cgColor }
    }
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet { layer.borderWidth = borderWidth }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        updateMask()
    }
    
    override func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder()
        updateMask()
    }
    
    private func updateMask() {
        var maskedCorners: CACornerMask = []
        if topLeft { maskedCorners.insert(.layerMinXMinYCorner) }
        if topRight { maskedCorners.insert(.layerMaxXMinYCorner) }
        if bottomLeft { maskedCorners.insert(.layerMinXMaxYCorner) }
        if bottomRight { maskedCorners.insert(.layerMaxXMaxYCorner) }
        
        layer.cornerRadius = cornerRadius
        layer.maskedCorners = maskedCorners
        layer.masksToBounds = false
    }
}

@IBDesignable
class UIViewCustomCornersWithShadow: UIView {

    // MARK: - Corner Radii (Per Edge)
    @IBInspectable var topLeftRadius: CGFloat = 0 { didSet { setNeedsLayout() } }
    @IBInspectable var topRightRadius: CGFloat = 0 { didSet { setNeedsLayout() } }
    @IBInspectable var bottomLeftRadius: CGFloat = 0 { didSet { setNeedsLayout() } }
    @IBInspectable var bottomRightRadius: CGFloat = 0 { didSet { setNeedsLayout() } }

    // MARK: - Shadow
    @IBInspectable var shadowColor: UIColor = .clear { didSet { setNeedsLayout() } }
    @IBInspectable var shadowOpacity: Float = 0 { didSet { setNeedsLayout() } }
    @IBInspectable var shadowRadius: CGFloat = 0 { didSet { setNeedsLayout() } }
    @IBInspectable var shadowOffset: CGSize = .zero { didSet { setNeedsLayout() } }

    // MARK: - Border
    @IBInspectable var borderColor: UIColor = .clear {
        didSet { layer.borderColor = borderColor.cgColor }
    }
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet { layer.borderWidth = borderWidth }
    }

    private var shapeLayer: CAShapeLayer?

    // MARK: - Lifecycle
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCornersAndShadow()
    }

    override func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder()
        applyCornersAndShadow()
    }

    // MARK: - Core Logic
    private func applyCornersAndShadow() {
        let path = createBezierPath()

        // ---- MASK (for corner clipping)
        let maskLayer = CAShapeLayer()
        maskLayer.path = path.cgPath
        layer.mask = maskLayer

        // ---- SHADOW
        layer.shadowColor = shadowColor.cgColor
        layer.shadowOpacity = shadowOpacity
        layer.shadowRadius = shadowRadius
        layer.shadowOffset = shadowOffset

        // 🔥 CRITICAL: Shadow must match shape
        layer.shadowPath = path.cgPath

        // Shadow + mask need this
        layer.masksToBounds = false
    }

    // MARK: - Bezier Path
    private func createBezierPath() -> UIBezierPath {
        let w = bounds.width
        let h = bounds.height

        let tl = min(topLeftRadius, min(w, h) / 2)
        let tr = min(topRightRadius, min(w, h) / 2)
        let bl = min(bottomLeftRadius, min(w, h) / 2)
        let br = min(bottomRightRadius, min(w, h) / 2)

        let path = UIBezierPath()

        path.move(to: CGPoint(x: tl, y: 0))
        path.addLine(to: CGPoint(x: w - tr, y: 0))
        path.addArc(
            withCenter: CGPoint(x: w - tr, y: tr),
            radius: tr,
            startAngle: -.pi / 2,
            endAngle: 0,
            clockwise: true
        )

        path.addLine(to: CGPoint(x: w, y: h - br))
        path.addArc(
            withCenter: CGPoint(x: w - br, y: h - br),
            radius: br,
            startAngle: 0,
            endAngle: .pi / 2,
            clockwise: true
        )

        path.addLine(to: CGPoint(x: bl, y: h))
        path.addArc(
            withCenter: CGPoint(x: bl, y: h - bl),
            radius: bl,
            startAngle: .pi / 2,
            endAngle: .pi,
            clockwise: true
        )

        path.addLine(to: CGPoint(x: 0, y: tl))
        path.addArc(
            withCenter: CGPoint(x: tl, y: tl),
            radius: tl,
            startAngle: .pi,
            endAngle: 3 * .pi / 2,
            clockwise: true
        )

        path.close()
        return path
    }
}
