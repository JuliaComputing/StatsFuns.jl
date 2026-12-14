# functions related to noncentral T distribution

# Not available without Rmath
ntdistpdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:ntdistpdf))
ntdistlogpdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:ntdistlogpdf))

ntdistcdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:ntdistcdf))
ntdistccdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:ntdistccdf))
ntdistlogcdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:ntdistlogcdf))
ntdistlogccdf(k::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:ntdistlogccdf))

ntdistinvcdf(k::Real, λ::Real, q::Real) = throw(UnavailableFunctionError(:ntdistinvcdf))
ntdistinvccdf(k::Real, λ::Real, q::Real) = throw(UnavailableFunctionError(:ntdistinvccdf))
ntdistinvlogcdf(k::Real, λ::Real, lq::Real) = throw(UnavailableFunctionError(:ntdistinvlogcdf))
ntdistinvlogccdf(k::Real, λ::Real, lq::Real) = throw(UnavailableFunctionError(:ntdistinvlogccdf))
