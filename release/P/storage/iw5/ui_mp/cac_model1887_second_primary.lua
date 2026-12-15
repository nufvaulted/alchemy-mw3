function Init()

	menu = UI.MenuOverlay.new("cac_shotgun_second_primary")
	
    -- Create button
    button = UI.Item.new()
    button:SetRect(-64, 35 + (20 * 6), 300, 17, 1, 1)
    button:SetTextScale(0.375)
    button:SetTextOffset(277, 18)
    button:SetTextInvertX(true)
    button:SetType(UI.ItemType.Button)
    button:SetFont(UI.Fonts.NormalFont)
    button:SetText("MODEL 1887 AKIMBO")
    button:OnFocus(
        function(menu,button)
            button:SetMaterial("navbar_selection_bar")
			Game.PlaySound("mouse_over")
			
			-- Set selected weapon
			Game.SetLocalVarString("ui_selected_ref", "iw5_1887")
            -- Set new to false
			Game.SetPlayerData("weaponNew iw5_1887 false")
        end
    )
    button:OnLeaveFocus(
        function(menu,button)
            button:SetMaterial("")
        end
    )
	button:IsVisible(
		
	)
	button:IsEnabled(
		
	)
    button:OnClick(
		function(menu,button)
			Game.PlaySound("mouse_click")
			
            local classIndex = Game.GetLocalVarString("classIndex")

            -- Set modified data
            Game.SetPlayerData("customClasses " .. classIndex .. " weaponSetups 1 weapon iw5_1887")
            Game.SetPlayerData("customClasses " .. classIndex .. " weaponSetups 1 attachment 0 none")
            Game.SetPlayerData("customClasses " .. classIndex .. " weaponSetups 1 attachment 1 none")
            Game.SetPlayerData("customClasses " .. classIndex .. " weaponSetups 1 camo none")
            Game.SetPlayerData("customClasses " .. classIndex .. " weaponSetups 1 buff specialty_null")
            Game.SetPlayerData("customClasses " .. classIndex .. " weaponSetups 1 reticle none")

            -- Fix menu visible data
			Game.SetLocalVarString("loadoutSecondary", "iw5_1887")
			Game.SetLocalVarString("loadoutSecondaryAttachment", "none")
			Game.SetLocalVarString("loadoutSecondaryAttachment2", "none")
			Game.SetLocalVarString("loadoutSecondaryCamo", "none")
			Game.SetLocalVarString("loadoutSecondaryBuff", "specialty_null")
			Game.SetLocalVarString("loadoutSecondaryReticle", "none")

            -- Open next menu
			Game.OpenMenu("cac_weapon_attachments_secondary")
		end
    )

    -- Add button to menu
    menu:AddItem(button)
	Menu_Seperator(menu, 6)

end
