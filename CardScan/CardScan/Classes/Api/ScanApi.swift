//
//  ScanApi.swift
//  CardScan
//
//  Created by Jaime Park on 4/20/21.
//

import Foundation

struct ScanApi {
    
    static func uploadScanStats(payload: ScanStatisticsPayload, completion: @escaping (DefaultResponse?, Error?) -> Void) {
        completion(nil, nil) // Remote statistics upload is disabled.
    }
}
