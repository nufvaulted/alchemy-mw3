function Init()

    -- Allocate menu
    menu = UI.MenuOverlay.new("cac_weapon_attachments_secondary")
	
	-- Create button
    button = UI.Item.new()
    button:SetRect(-64, 35 + (20 * 1), 300, 17, 1, 1)
    button:SetTextScale(0.375)
    button:SetTextOffset(277, 18)
    button:SetTextInvertX(true)
    button:SetType(UI.ItemType.Button)
    button:SetFont(UI.Fonts.NormalFont)
    button:SetText("AKIMBO")
    button:OnFocus(
        function(menu,button)
            button:SetMaterial("navbar_selection_bar")
			Game.PlaySound("mouse_over")
			
			-- Set selected attachment
			Game.SetLocalVarString("ui_selected_ref", "akimbo")
			
        end
    )
    button:OnLeaveFocus(
        function(menu,button)
            button:SetMaterial("")
        end
    )
	button:IsVisible(
		function(menu, button)
			while (Game.GetLocalVarString("ui_info_filter") == "iw5_1887")
			do
				return true
            end
		end
	)
	button:IsEnabled(
		function(menu, button)
			while (Game.GetLocalVarString("ui_info_filter") == "iw5_1887")
			do
				return true
            end
		end
	)
    button:OnClick(
		function(menu,button)
			Game.PlaySound("mouse_click")
			
            local classIndex = Game.GetLocalVarString("classIndex")

            -- Set modified data
            Game.SetPlayerData("customClasses " .. classIndex .. " weaponSetups 0 attachment 0 akimbo")
            -- Fix menu visible data
			Game.SetLocalVarString("loadoutSecondaryAttachment", "akimbo")
			-- Open next menu
			Game.OpenMenu("cac_weapon_proficiency_secondary_shotgun")
			
		end
    )

    -- Add button to menu
    menu:AddItem(button)

end
