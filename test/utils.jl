# default relative tolerance for comparisons with Rmath
function _default_rtol(params, X::AbstractArray)
    # has to take into account `params` as well since otherwise e.g. `X::Array{<:Rational}`
    # always uses a tolerance based on `eps(one(Float64))` even when parameters are of type
    # Float32
    return _default_rtol(float(promote_type(Base.promote_typeof(params...), eltype(X))))
end

# We use less sharp tolerances for Float16 and Float32 since the proportion of significant
# digits that are equal when evaluating Rmath and StatsFuns is smaller
# eps^(7//8) means requiring equality of about 7/8 of the significant digits, etc.
_default_rtol(::Type{Float64}) = eps(Float64)^(7 // 8) # ~2.0e-14
_default_rtol(::Type{Float32}) = eps(Float32)^(3 // 4) # ~6.4e-6
_default_rtol(::Type{Float16}) = eps(Float16)^(2 // 3) # ~9.9e-3

# Functions that throw an `UnavailableFunctionError`, because upstream StatsFuns
# implements them through Rmath
const UNAVAILABLE_FUNCTIONS = (
    :betainvlogccdf,
    :betainvlogcdf,
    :binominvccdf,
    :binominvcdf,
    :binominvlogccdf,
    :binominvlogcdf,
    :gammainvlogccdf,
    :gammainvlogcdf,
    :hyperccdf,
    :hypercdf,
    :hyperinvccdf,
    :hyperinvcdf,
    :hyperinvlogccdf,
    :hyperinvlogcdf,
    :hyperlogccdf,
    :hyperlogcdf,
    :hyperlogpdf,
    :hyperpdf,
    :nbetaccdf,
    :nbetacdf,
    :nbetainvccdf,
    :nbetainvcdf,
    :nbetainvlogccdf,
    :nbetainvlogcdf,
    :nbetalogccdf,
    :nbetalogcdf,
    :nbetalogpdf,
    :nbetapdf,
    :nbinominvccdf,
    :nbinominvcdf,
    :nbinominvlogccdf,
    :nbinominvlogcdf,
    :nchisqccdf,
    :nchisqcdf,
    :nchisqinvccdf,
    :nchisqinvcdf,
    :nchisqinvlogccdf,
    :nchisqinvlogcdf,
    :nchisqlogccdf,
    :nchisqlogcdf,
    :nchisqlogpdf,
    :nchisqpdf,
    :nfdistccdf,
    :nfdistcdf,
    :nfdistinvccdf,
    :nfdistinvcdf,
    :nfdistinvlogccdf,
    :nfdistinvlogcdf,
    :nfdistlogccdf,
    :nfdistlogcdf,
    :nfdistlogpdf,
    :nfdistpdf,
    :ntdistccdf,
    :ntdistcdf,
    :ntdistinvccdf,
    :ntdistinvcdf,
    :ntdistinvlogccdf,
    :ntdistinvlogcdf,
    :ntdistlogccdf,
    :ntdistlogcdf,
    :ntdistlogpdf,
    :ntdistpdf,
    :poisinvccdf,
    :poisinvcdf,
    :poisinvlogccdf,
    :poisinvlogcdf,
    :srdistccdf,
    :srdistcdf,
    :srdistinvccdf,
    :srdistinvcdf,
    :srdistinvlogccdf,
    :srdistinvlogcdf,
    :srdistlogccdf,
    :srdistlogcdf,
)

# Functions implemented in pure Julia on top of one of `UNAVAILABLE_FUNCTIONS`, as
# `name => (arguments, unavailable function the call reaches)`
const INDIRECTLY_UNAVAILABLE_FUNCTIONS = (
    :chisqinvlogccdf => ((2, log(0.5)), :gammainvlogccdf),
    :chisqinvlogcdf => ((2, log(0.5)), :gammainvlogcdf),
    :fdistinvlogccdf => ((2, 3, log(0.5)), :betainvlogccdf),
    :fdistinvlogcdf => ((2, 3, log(0.5)), :betainvlogcdf),
    :tdistinvlogccdf => ((2, log(0.25)), :betainvlogccdf),
    :tdistinvlogcdf => ((2, log(0.25)), :betainvlogccdf),
)

function is_available(f)
    name = nameof(f)
    return !(name in UNAVAILABLE_FUNCTIONS) && !(name in first.(INDIRECTLY_UNAVAILABLE_FUNCTIONS))
end
