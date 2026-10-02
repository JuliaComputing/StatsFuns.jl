# functions related to noncentral chi-square distribution

# Not available without Rmath
nchisqpdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nchisqpdf))
nchisqlogpdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nchisqlogpdf))

nchisqcdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nchisqcdf))
nchisqccdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nchisqccdf))
nchisqlogcdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nchisqlogcdf))
nchisqlogccdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nchisqlogccdf))

nchisqinvcdf(k::Real, λ::Real, q::Real) = throw(UnavailableFunctionError(:nchisqinvcdf))
nchisqinvccdf(k::Real, λ::Real, q::Real) = throw(UnavailableFunctionError(:nchisqinvccdf))
nchisqinvlogcdf(k::Real, λ::Real, lq::Real) = throw(UnavailableFunctionError(:nchisqinvlogcdf))
nchisqinvlogccdf(k::Real, λ::Real, lq::Real) = throw(UnavailableFunctionError(:nchisqinvlogccdf))
