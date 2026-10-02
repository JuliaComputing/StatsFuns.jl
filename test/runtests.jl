tests = ["rmath", "generic", "misc", "chainrules", "inverse", "tvpack", "unavailable", "qa"]

for t in tests
    fp = "$t.jl"
    println("* running $fp")
    include(fp)
end
