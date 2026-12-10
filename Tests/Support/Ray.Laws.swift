public import Ray

extension Ray {
    @frozen
    public enum Laws {}
}

extension Ray.Laws where Point: Equatable {
    public static func identity(_ ray: Ray) -> Bool {
        ray.map { $0 } == ray
    }

    public static func composition<Middle, Result: Equatable>(
        _ ray: Ray,
        _ first: (Point) -> Middle,
        then second: (Middle) -> Result
    ) -> Bool {
        ray.map(first).map(second) == ray.map { second(first($0)) }
    }
}
