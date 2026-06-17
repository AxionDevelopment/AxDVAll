RegisterNetEvent("axdvall:delallveh")
AddEventHandler("axdvall:delallveh", function ()
    for vehicle in EnumerateVehicles() do
        if (not IsPedAPlayer(GetPedInVehicleSeat(vehicle, -1)) and not IsPedAPlayer(GetPedInVehicleSeat(vehicle, 0)) and not IsPedAPlayer(GetPedInVehicleSeat(vehicle, 1)) and not IsPedAPlayer(GetPedInVehicleSeat(vehicle, 2)) and not IsPedAPlayer(GetPedInVehicleSeat(vehicle, 3)) and not IsPedAPlayer(GetPedInVehicleSeat(vehicle, 4)) and not IsPedAPlayer(GetPedInVehicleSeat(vehicle, 5)) and not IsPedAPlayer(GetPedInVehicleSeat(vehicle, 6))) then
            SetVehicleHasBeenOwnedByPlayer(vehicle, false)
            SetEntityAsMissionEntity(vehicle, false, false)

            DeleteVehicle(vehicle)

            if (DoesEntityExist(vehicle)) then
                DeleteVehicle(vehicle)
            end
        end
    end
end)