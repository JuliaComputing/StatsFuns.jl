# functions related to noncentral F distribution

# Not available without Rmath
nfdistpdf(k1::Real, k2::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nfdistpdf))
nfdistlogpdf(k1::Real, k2::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nfdistlogpdf))

nfdistcdf(k1::Real, k2::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nfdistcdf))
nfdistccdf(k1::Real, k2::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nfdistccdf))
nfdistlogcdf(k1::Real, k2::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nfdistlogcdf))
nfdistlogccdf(k1::Real, k2::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nfdistlogccdf))

nfdistinvcdf(k1::Real, k2::Real, λ::Real, q::Real) = throw(UnavailableFunctionError(:nfdistinvcdf))
nfdistinvccdf(k1::Real, k2::Real, λ::Real, q::Real) = throw(UnavailableFunctionError(:nfdistinvccdf))
nfdistinvlogcdf(k1::Real, k2::Real, λ::Real, lq::Real) = throw(UnavailableFunctionError(:nfdistinvlogcdf))
nfdistinvlogccdf(k1::Real, k2::Real, λ::Real, lq::Real) = throw(UnavailableFunctionError(:nfdistinvlogccdf))
