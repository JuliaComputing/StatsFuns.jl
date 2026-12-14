@testitem "Unavailable functions" setup = [Utils] begin
    using StatsFuns
    using Test

    @testset "$name throws an `UnavailableFunctionError`" for name in Utils.UNAVAILABLE_FUNCTIONS
        f = getproperty(StatsFuns, name)
        (method,) = methods(f)
        @test_throws StatsFuns.UnavailableFunctionError(name) f(ones(method.nargs - 1)...)
    end

    @testset "$name throws the `UnavailableFunctionError` of `$unavailable`" for (name, (arguments, unavailable)) in Utils.INDIRECTLY_UNAVAILABLE_FUNCTIONS
        @test_throws StatsFuns.UnavailableFunctionError(unavailable) getproperty(StatsFuns, name)(arguments...)
    end

    @testset "the error names the function and why it is unavailable" begin
        message = sprint(showerror, StatsFuns.UnavailableFunctionError(:nbetacdf))
        @test occursin("`StatsFuns.nbetacdf` is not available in the Dyad distribution", message)
        @test occursin("GPL-licensed Rmath", message)
    end
end
