//
//  AttributeText.swift
//  Taskly
//
//  Created by Deepak  on 09/04/26.
//

import UIKit


final class AttributeText{
    private init(){}
    static var shared = AttributeText()
    
    
    static func attributeStringConveter(mainString: String, substring: String = "*", substringColor: UIColor = .systemRed, customFontName: String? = nil, size: CGFloat? = nil) -> NSAttributedString {
        let main_string = mainString + substring
        let string_to_color = substring
        let range = (main_string as NSString).range(of: string_to_color)
        let attributedString = NSMutableAttributedString(string:main_string)
        attributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: substringColor , range: range)
        return attributedString
    }
    
    
}
