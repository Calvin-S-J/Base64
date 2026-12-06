//
//  main.swift
//  Base64
//
//  Created by Calvin Sam Joju on 06/12/26.
//

import Foundation

let base64 = Base64Coder()

var input : String = "Hello@World"

print("Input String :",input)

let encode = base64.base64Encode(_str1: input)

print("Encoded String :",encode)

let decode = base64.base64Decode(_str1: encode)

print("Decoded String :",decode)

