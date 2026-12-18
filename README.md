# fault-code
Dodger game made for the TI-84 Plus CE Graphing Calculator.

# Custom levels:
If you want to make your own levels, I made a simple [level editor](https://kittygamer1642.github.io/fault-code/index.html).
Once you're done making your level, follow these instructions to import it to the calculator:
1. Click Export, then copy the json string
2. Download the folder named "fault" from the repository
3. Open the file named "levels.json"
4. Paste your level data at the end of the "levels" array
5. Run the python script "json_parser.py" to convert the level data into a c file (levels.c)
6. If you dont already have CEdev, download it [here](https://ce-programming.github.io/toolchain/static/getting-started.html)
7. Locate the file named "cedev.bat" in the CEdev folder and open it
8. Run "cd "Path/To/Fault"" (replace "Path/To/Fault" with the location of the Fault folder) this will open the Fault folder
9. Run "make" to build the .8xp file
10. Open the "bin" folder inside the Fault folder
11. Use TI Connect CE to upload the file "FAULT.8xp" to the calculator
12. Congrats! Your level should now be accessible through the level selector.
I know that it's a very complicated process, I'm working on creating a separate system for custom levels thats easier to use (most likely using appVars).
