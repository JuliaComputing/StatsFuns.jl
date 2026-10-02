# functions related to studentized range distribution

# Not available without Rmath
srdistcdf(k::Real, ν::Real, x::Real) = throw(UnavailableFunctionError(:srdistcdf))
srdistccdf(k::Real, ν::Real, x::Real) = throw(UnavailableFunctionError(:srdistccdf))
srdistlogcdf(k::Real, ν::Real, x::Real) = throw(UnavailableFunctionError(:srdistlogcdf))
srdistlogccdf(k::Real, ν::Real, x::Real) = throw(UnavailableFunctionError(:srdistlogccdf))

srdistinvcdf(k::Real, ν::Real, q::Real) = throw(UnavailableFunctionError(:srdistinvcdf))
srdistinvccdf(k::Real, ν::Real, q::Real) = throw(UnavailableFunctionError(:srdistinvccdf))
srdistinvlogcdf(k::Real, ν::Real, lq::Real) = throw(UnavailableFunctionError(:srdistinvlogcdf))
srdistinvlogccdf(k::Real, ν::Real, lq::Real) = throw(UnavailableFunctionError(:srdistinvlogccdf))
