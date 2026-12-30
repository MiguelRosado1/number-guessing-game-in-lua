#!/usr/bin/env lua

--[[Advanced number guessing game 
By: geetWUCKK1]]

attempts = 0
difficulty = "easy"
i = 1


local function cls()
    return os.execute("clear")
end

cls()

--made by claude only this
local codes = {
  reset = "\27[0m",
  bold = "\27[1m",
  dim = "\27[2m",
  underline = "\27[4m",
  red = "\27[31m",
  green = "\27[32m",
  yellow = "\27[33m",
  blue = "\27[34m",
  magenta = "\27[35m",
  cyan = "\27[36m",
  white = "\27[37m",
  orange = "\27[38;5;208m"
}

local function paint(text, ...)
  local prefix = ""
  for _, style in ipairs({...}) do
    prefix = prefix .. (codes[style] or "")
  end
  return prefix .. text .. codes.reset
end
-- stoped using claude


while true do
    cls()
    if difficulty == "easy" then
        math.randomseed(os.time())
        random_number = math.random(100)
    elseif difficulty == "medium" then
        math.randomseed(os.time())
        random_number = math.random(200)
    elseif difficulty == "hard" then
        math.randomseed(os.time())
        random_number = math.random(500)
    elseif difficulty == "super hard" then
        math.randomseed(os.time())
        random_number = math.random(1000)
    elseif difficulty == "impossible" then
        math.randomseed(os.time())
        random_number = math.random(3000)
    end
    print("===================================")
    print("   Advanced number guessing game   ")
    print("===================================")
    -- print("number is: ", random_number)

    print("CURRENT DIFFICULTY:", difficulty)

    print("CHANGE DIFFICULTY       [1]")
    print("START GAME              [2]")
    print("EXIT                    [3]\n")
    io.write("$ ")
    local sett = tonumber(io.read())

    if not sett then
        cls()
        print("Numbers only, please.")
    end
    if sett == 1 then
        cls()
        print("=====================")
        print("  CHANGE DIFFICULTY  ")
        print("=====================\n")
        print(paint("Name:            description:                                    number", "bold"))
        io.write(paint("easy (default)", "green", "bold"))print("   random number between 1-100                      [1] ")
        io.write(paint("medium", "yellow", "bold"))print("           random number between 1-200                      [2] ")
        io.write(paint("hard", "orange", "bold"))print("             random number between 1-500                      [3]")
        io.write(paint("super hard", "magenta", "bold"))print("       random number between 1-1000                     [4]")
        io.write(paint("impossible", "red", "bold", "underline"))print("       random number between 1-3000                     [5]")
        print("exit                                                              [6]")
        repeat
            io.write("$ ")
            local diff = tonumber(io.read())
            if not diff then
                print("please enter a valid option")
            end
            if diff == 1 then
                i = 0
            elseif diff == 2 then
                difficulty = "medium"
                i = 0
            elseif diff == 3 then
                difficulty = "hard"
                i = 0
            elseif diff == 4 then
                difficulty = "super hard"
                i = 0
            elseif diff == 5 then
                difficulty = "impossible"
                i = 0
            elseif diff == 6 then
                i = 0
            end
        until i == 0
        
    elseif sett == 2 then
        local win = 1
        repeat
            io.write("Enter your guess ->")
            local input = io.read()

            -- io.read() returns nil on end of input (e.g. Ctrl+D)
            if not input then
                break
            end

            local guess = tonumber(input) -- asks the user what their guess is

            if not guess then
                print("Please enter a valid number!")
            elseif guess < 1 or guess > 100 then
                print("Guess must be between 1 and 100!")
            elseif guess == random_number then
                win = 0
                local p = 1
                print("You win!!")
                print("attempts: ", attempts)
                repeat
                    io.write("play again? [y/n] \n$ ")
                    local again = tostring(io.read())
                    if not again then
                        print("please enter a number!")
                    end
                    if again == "y" then
                        p = 0
                    elseif again == "n" then
                        break
                    end
                until p == 0
            elseif guess < random_number then
                print("More!")
                attempts = attempts + 1
            else
                print("Less!")
                attempts = attempts + 1
            end
        until win == 0
    elseif sett == 3 then
        break
    end
end
