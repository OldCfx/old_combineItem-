Config = {}
Config.Combinations = {
    ["baggy_weed"] = {
        needs = "rolling_paper",
        result = {
            { name = "joint", amount = 1 }
        },
        parameters = { message = "rouler un joint", duration = 5000 }
    },

    ["tabac"] = {                                                          -- Item 1
        needs = "rolling_paper",                                           -- Item 2
        result = {
            { name = "cigarette", amount = 1 }                             -- Item apres combination
        },
        parameters = { message = "rouler une cigarette", duration = 2500 } -- Message a afficher durant le timer / duration = temps de craft
    },

}
