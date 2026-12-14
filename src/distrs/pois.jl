# functions related to Poisson distribution

# Julia implementations
poispdf(λ::Real, x::Real) = exp(poislogpdf(λ, x))

poislogpdf(λ::Real, x::Real) = poislogpdf(promote(λ, x)...)
function poislogpdf(λ::T, x::T) where {T <: Real}
    val = xlogy(x, λ) - λ - loggamma(x + 1)
    return x >= 0 && isinteger(x) ? val : oftype(val, -Inf)
end

# Just use the Gamma definitions
poiscdf(λ::Real, x::Real) = gammaccdf(max(0, floor(x + 1)), 1, λ)

poisccdf(λ::Real, x::Real) = gammacdf(max(0, floor(x + 1)), 1, λ)

poislogcdf(λ::Real, x::Real) = gammalogccdf(max(0, floor(x + 1)), 1, λ)

poislogccdf(λ::Real, x::Real) = gammalogcdf(max(0, floor(x + 1)), 1, λ)

# Not available without Rmath
poisinvcdf(λ::Real, q::Real) = throw(UnavailableFunctionError(:poisinvcdf))
poisinvccdf(λ::Real, q::Real) = throw(UnavailableFunctionError(:poisinvccdf))
poisinvlogcdf(λ::Real, lq::Real) = throw(UnavailableFunctionError(:poisinvlogcdf))
poisinvlogccdf(λ::Real, lq::Real) = throw(UnavailableFunctionError(:poisinvlogccdf))
