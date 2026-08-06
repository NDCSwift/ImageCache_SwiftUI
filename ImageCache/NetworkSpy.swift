//
        //
    //  Project: ImageCache
    //  File: NetworkSpy.swift
    //  Created by Noah Carpenter
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //



import Foundation

// Custom URLProtocol used purely as an observability tool: it intercepts
// picsum.photos requests, logs a running count per URL, then forwards the
// request on unchanged. Watch the console to confirm ImageCache is actually
// deduping downloads instead of just trusting it silently.
final class NetworkSpy: URLProtocol, @unchecked Sendable {
    private static let lock = NSLock()

    private static nonisolated(unsafe) var counts: [String : Int] = [:]

    private static func nextCount(for key: String) -> Int {
        lock.lock()
        defer { lock.unlock() }
        counts[key, default: 0] += 1
        return counts[key]!
    }

    override class func canInit(with request: URLRequest) -> Bool {
        request.url?.host?.contains("picsum.photos") == true
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        let key = request.url?.path ?? "?"
        let count = NetworkSpy.nextCount(for: key)
        print("-> GET \(key) request #\(count) for this URL")

        // Use an ephemeral session (not `.shared`) to forward the real
        // request without re-triggering this same URLProtocol recursively.
        let forwarded = URLSession(configuration: .ephemeral)
            .dataTask(with: request) { [weak self] data, response, error in
                guard let self else { return }
                if let error {
                    self.client?.urlProtocol(self, didFailWithError: error)
                } else if let response, let data {
                    self.client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
                    self.client?.urlProtocol(self, didLoad: data)
                    self.client?.urlProtocolDidFinishLoading(self)
                }

            }
        forwarded.resume()
    }
    override func stopLoading() {
        //
    }
}
