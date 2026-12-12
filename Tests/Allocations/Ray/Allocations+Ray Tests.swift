#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ray
    import Testing

    struct Step: Magnitude.Scalar {
        static var zero: Self { Self(count: 0) }
        var isFinite: Bool { true }
        let count: Int

        static func < (lhs: Self, rhs: Self) -> Bool { lhs.count < rhs.count }
    }

    extension Allocations {
        @Test
        func `Ray init line`() throws {
            let line = try #require(try? Line<Int, Int>(point: 0, direction: 1))
            Self.record("Ray.init(line:)", expected: 0) { Benchmark.consume(Ray(line: line)) }
        }

        @Test
        func `Ray origin`() throws {
            let ray = try #require(try? Ray<Int, Int>(origin: 2, direction: 1))
            Self.record("Ray.origin", expected: 0) { Benchmark.consume(ray.origin) }
        }

        @Test
        func `Ray direction`() throws {
            let ray = try #require(try? Ray<Int, Int>(origin: 2, direction: 1))
            Self.record("Ray.direction", expected: 0) { Benchmark.consume(ray.direction) }
        }

        @Test
        func `Ray map`() throws {
            let ray = try #require(try? Ray<Int, Int>(origin: 2, direction: 1))
            Self.record("Ray.map(_:)", expected: 0) { Benchmark.consume(ray.map { $0 + 1 }) }
        }

        @Test
        func `Ray point at`() throws {
            let ray = try #require(try? Ray<Int, Int>(origin: 2, direction: 1))
            let parameter = try #require(try? Magnitude<Step>(validating: Step(count: 3)))
            Self.record("Ray.point(at:using:)", expected: 0) {
                Benchmark.consume(ray.point(at: parameter) { point, direction, step in point + direction * step.count })
            }
        }
    }
#endif
