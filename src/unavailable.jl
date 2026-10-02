# Functions upstream StatsFuns implements through Rmath

"""
    UnavailableFunctionError(name::Symbol)

Error thrown by the functions this build of StatsFuns does not implement, because upstream
StatsFuns implements them through the GPL-licensed Rmath library, which the Dyad
distribution does not ship.
"""
struct UnavailableFunctionError <: Exception
    name::Symbol
end

function Base.showerror(io::IO, err::UnavailableFunctionError)
    print(
        io,
        "UnavailableFunctionError: `StatsFuns.", err.name, "` is not available in the Dyad ",
        "distribution. Upstream StatsFuns implements it through the GPL-licensed Rmath ",
        "library, which the distribution does not ship.",
    )
    return nothing
end
