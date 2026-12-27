# The quiz desk

## Set up

1. Open https://github.com/welica-app/quiz-show-buzzer , choose Code, then Download ZIP, and unpack it.
2. Install Icarus Verilog. It is free and needs no account.
   - **Windows:** get the newest x64 installer from https://bleyer.org/icarus/ . In the installer, tick the box that adds it to PATH.
   - **Mac with an Apple chip:** install Homebrew from https://brew.sh , then type `brew install icarus-verilog`. On an older Intel Mac, use the browser.
   - **Linux:** `sudo apt install iverilog`
3. Open the unpacked folder in an editor such as Visual Studio Code. Choose Terminal, New Terminal.
4. Type `iverilog -V`. The first line must begin with "Icarus Verilog version". You are ready.

**In the browser instead:** open https://colab.research.google.com/github/welica-app/quiz-show-buzzer/blob/main/Buzzer.ipynb and follow the notebook. You need a Google account. In most countries you can have one from 13, in some from 14, 15 or 16.

## The commands

Run the test. The first line builds it, and the second runs it:

```
iverilog -o quiz buzzer.v test.v
vvp quiz
```

Save your files before you run it. Always type both lines, or you see the old result.

In part 3, run the 80 cases:

```
iverilog -o cases buzzer.v part_3/check.v
vvp cases
```

If the first line prints an error, it names the file and the line number. Look there and one line above. A missing `;` is the most common reason.

Leave the folders `part_2` and `part_3` closed until those parts.
