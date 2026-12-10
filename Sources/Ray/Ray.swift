public import Line
public import Magnitude

@frozen public struct Ray<Point, Displacement: AdditiveArithmetic> {
    public var line: Line<Point, Displacement>

    public init(line: Line<Point, Displacement>) { self.line = line }
}

extension Ray {
    public var origin: Point {
        get { line.point }
        set { line.point = newValue }
    }

    public var direction: Displacement { line.direction }

    public func point<Parameter: Magnitude.Scalar, Failure: Swift::Error>(
        at parameter: Magnitude<Parameter>,
        using evaluate: (Point, Displacement, Parameter) throws(Failure) -> Point
    ) throws(Failure) -> Point {
        try line.point(at: parameter.value, using: evaluate)
    }
}

extension Ray {
    public func map<Result, Failure: Swift::Error>(
        _ transform: (Point) throws(Failure) -> Result
    ) throws(Failure) -> Ray<Result, Displacement> {
        Ray<Result, Displacement>(line: try line.map(transform))
    }
}

extension Ray: Equatable where Point: Equatable {}
extension Ray: Hashable where Point: Hashable, Displacement: Hashable {}
extension Ray: Sendable where Point: Sendable, Displacement: Sendable {}

#if !hasFeature(Embedded)
    extension Ray: Encodable where Point: Encodable, Displacement: Encodable {}
    extension Ray: Decodable where Point: Decodable, Displacement: Decodable {}
#endif

extension Ray {
    public init(origin: Point, direction: Displacement) throws(Line<Point, Displacement>.Error) {
        try self.init(line: Line(point: origin, direction: direction))
    }
}
