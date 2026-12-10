import Ray
import Ray_Test_Support
import Testing

extension `Ray Tests` {
    @Suite struct `Ray map` {
        @Test func `Mapping the points keeps the rest`() throws {
            let ray = try Ray(origin: 1, direction: 2)
            let identity = Ray<Int, Int>.Laws.identity(ray)
            let composition = Ray<Int, Int>.Laws.composition(ray, { $0 + 1 }, then: { $0 * 2 })
            #expect(identity)
            #expect(composition)
        }
    }
}
