//
//  main.swift
//  SHA256Fileverify
//
//  Created by one on 12/14/26.
//

import Foundation
import CryptoKit

print("===== Hash validator哈希验证器 =====")
while true{
    print("input file path 输入文件路径（输入 exit 退出）：")
    if let filename = readLine(){
        if filename == "exit"{
            print("The program has exited程序已经退出")
            break
        }
            
        if let filedate = try? Data(contentsOf: URL(fileURLWithPath: filename)){
            let digest = SHA256.hash(data: filedate)
            print(digest)
        }else{
            print("File does not exist or cannot be read（Please try again） 文件不存在或无法读取（请重试）")
        }
    }else{
        print("No input read（Please try again） 没有读取到（请重试）")
    }
}
