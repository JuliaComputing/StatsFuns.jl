# functions related to noncentral beta distribution

# Not available without Rmath
nbetapdf(α::Real, β::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nbetapdf))
nbetalogpdf(α::Real, β::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nbetalogpdf))

nbetacdf(α::Real, β::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nbetacdf))
nbetaccdf(α::Real, β::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nbetaccdf))
nbetalogcdf(α::Real, β::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nbetalogcdf))
nbetalogccdf(α::Real, β::Real, λ::Real, x::Real) = throw(UnavailableFunctionError(:nbetalogccdf))

nbetainvcdf(α::Real, β::Real, λ::Real, q::Real) = throw(UnavailableFunctionError(:nbetainvcdf))
nbetainvccdf(α::Real, β::Real, λ::Real, q::Real) = throw(UnavailableFunctionError(:nbetainvccdf))
nbetainvlogcdf(α::Real, β::Real, λ::Real, lq::Real) = throw(UnavailableFunctionError(:nbetainvlogcdf))
nbetainvlogccdf(α::Real, β::Real, λ::Real, lq::Real) = throw(UnavailableFunctionError(:nbetainvlogccdf))
