# functions related to hyper-geometric distribution

# Not available without Rmath
hyperpdf(ms::Real, mf::Real, n::Real, x::Real) = throw(UnavailableFunctionError(:hyperpdf))
hyperlogpdf(ms::Real, mf::Real, n::Real, x::Real) = throw(UnavailableFunctionError(:hyperlogpdf))

hypercdf(ms::Real, mf::Real, n::Real, x::Real) = throw(UnavailableFunctionError(:hypercdf))
hyperccdf(ms::Real, mf::Real, n::Real, x::Real) = throw(UnavailableFunctionError(:hyperccdf))
hyperlogcdf(ms::Real, mf::Real, n::Real, x::Real) = throw(UnavailableFunctionError(:hyperlogcdf))
hyperlogccdf(ms::Real, mf::Real, n::Real, x::Real) = throw(UnavailableFunctionError(:hyperlogccdf))

hyperinvcdf(ms::Real, mf::Real, n::Real, q::Real) = throw(UnavailableFunctionError(:hyperinvcdf))
hyperinvccdf(ms::Real, mf::Real, n::Real, q::Real) = throw(UnavailableFunctionError(:hyperinvccdf))
hyperinvlogcdf(ms::Real, mf::Real, n::Real, lq::Real) = throw(UnavailableFunctionError(:hyperinvlogcdf))
hyperinvlogccdf(ms::Real, mf::Real, n::Real, lq::Real) = throw(UnavailableFunctionError(:hyperinvlogccdf))
