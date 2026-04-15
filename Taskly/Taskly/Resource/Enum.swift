//
//  Enum.swift
//  Taskly
//
//  Created by Deepak  on 08/04/26.
//

import Foundation

enum DatePickerCategory{
    case futureDate
}

enum DateFormatString : String{
    case dd_mm_yyyy = "dd-MM-yyyy"
    case yyyy_mm_dd = "yyyy-MM-dd"
    case mm_dd_yyyy = "MM-dd-yyyy"
    case yyyy_dd_mm = "yyyy-dd-MM"
    case dd_MM_yyyy_slash = "dd/MM/yyyy"
    case MM_dd_yyyy_slash = "MM/dd/yyyy"
    case yyyy_MM_dd_slash = "yyyy/MM/dd"
    case yyyy_dd_MM_slash = "yyyy/dd/MM"
    case mon_dd_yyy = "MMM dd yyyy"
}
