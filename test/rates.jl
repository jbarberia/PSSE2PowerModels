@testset failfast = true "rate_a" begin
    psspy.read(0,"data/ver2526pid.raw")
    data = build_pm_data()
    merge_zi_connected_buses!(data)
    correct_pv_bus_type!(data)    

    for (i, brn) in data["branch"]        
        @test haskey(brn, "rate_a")
    end
end
