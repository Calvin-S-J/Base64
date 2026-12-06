//
//  Basic64Coder.swift
//  Base64
//
//  Created by Calvin Sam Joju on 06/12/26.
//

import Foundation

class Base64Coder {
    //Bas64 Encoding:

    func base64Encode (_str1 : String) -> String{

        let array1 : [Character] = Array(_str1)

        var block_Array : [String] = []

        var deci_Array : [Int] = []

        var bit_Array : [Int] = []

        var base_Array : [Int] = []

        var count = 0

        for i in 0..<array1.count{

            deci_Array.append(Int(array1[i].asciiValue ?? 0 ))

        }

        var bin_String : String = ""

        for i in deci_Array{

            count += 1

            var n = i

            var r : Int = 0

            var binary : String = ""

            while n > 0 {

                r = n % 2

                binary = binary + String(r)

                n = n / 2

            }

            if binary.count < 8{

                binary += String(repeating: "0", count: 8-binary.count)

            }

            bin_String += String(binary.reversed())

            if count == 3{

                block_Array.append(bin_String)

                count = 0

                bin_String = ""

            }

        }

        if count == 2{

            block_Array.append(bin_String + "00000000")

        }

        else if count == 1{

            block_Array.append(bin_String + "0000000000000000")

        }

        for k in block_Array{

            var array : [Character] = Array(k)

            var i = 0

            let size = array.count

            if array.count < 24{

                while i < (24-size){

                    array.append("0")

                    i += 1

                }

            }

            i = 0

            while i < array.count{

                var sixbit = ""

                for _ in 0...5{

                    sixbit = sixbit + String(array[i])

                    i += 1

                }

                bit_Array.append(Int(sixbit) ?? 0)

            }

            for i in bit_Array{

                var n = i

                var r : Int = 0

                var power = 1

                var decimal : Int = 0

                while n > 0 {

                    r = n % 10

                    decimal = decimal + (r * power)

                    power *= 2

                    n = n / 10

                }

                base_Array.append(decimal)

            }

            bit_Array = []

        }

        if count == 2{

            base_Array.removeLast()

        }else if count == 1{

            base_Array.removeLast()

            base_Array.removeLast()

        }

        let base64Table : [Character] = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/")

        var string2 : String = ""

        for i in base_Array{

            string2 += String(base64Table[i])

        }

        if count == 2{

            string2 += "="

        }else if count == 1{

            string2 += "=="

        }

        return string2

    }

    // Base64 Decode

    func base64Decode(_str1 : String) -> String{

        var str  = Array(_str1)

        while !str.isEmpty && str[str.count-1] == "=" {
            str.removeLast()
        }

        let base64Table : [Character] = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/")

        var baseArray : [Int] = []

        var bit_Array : [Int] = []

        var deci_Array : [Int] = []

        for i in str{

            let index = base64Table.firstIndex(of:i) ?? -1

            baseArray.append(index)

        }

        var bin_String : String = ""

        for i in baseArray{

            var n = i

            var r : Int = 0

            var binary : String = ""

            while n > 0 {

                r = n % 2

                binary = binary + String(r)

                n = n / 2

            }

            if binary.count < 6{

                binary += String(repeating: "0", count: 6-binary.count)

            }

            bin_String += String(binary.reversed())

        }

        var i = 0

        let j = bin_String.count % 8

        while i < (bin_String.count - j){

            let arr : [Character] = Array(bin_String)

            var eightbit = ""

            for _ in 0...7{

                eightbit = eightbit + String(arr[i])

                i += 1

            }

            bit_Array.append(Int(eightbit) ?? 0)

        }

        for i in bit_Array{

            var n = i

            var r : Int = 0

            var power = 1

            var decimal : Int = 0

            while n > 0 {

                r = n % 10

                decimal = decimal + (r * power)

                power *= 2

                n = n / 10

            }

            deci_Array.append(decimal)

        }

        var decode = ""

        for i in deci_Array{

            decode += String(Unicode.Scalar(i)!)

        }

        return decode

    }

}
