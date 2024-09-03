---
title: Assignment -1: Getting Started
author: Lars van den Haak <l.b.v.d.haak@tue.nl> & Huub de Beer <h.t.d.beer@tue.nl>
updated: 2024-08-30
---

# Assignment -1: Getting Started

Follow the steps below to get started with Haskell programming for the
assignments. At the end of this assignment you upload proof of a working
Haskell development environment to Canvas in the form of a screenshot.

During the assignments, we expect you to work like a software developer and
document and test your code. For each assignment, like this one, we have
created a Git repository with a Cabal project. Like similar build tools for
other programming languages, you use Cabal to generate your documentation,
test your code, build your project, and run your application.

0.  Make sure you have installed [Git](https://git-scm.com/).

1.  You should have installed a Haskell development environment that includes

    - the [Glasgow Haskell compiler](https://www.haskell.org/ghc/) (GHC), 
    - the [Cabal](https://www.haskell.org/cabal/) build and packaging tool, 
    - the [Haskell language
      server](https://github.com/haskell/haskell-language-server), and
    - the [Visual Studio Code](https://code.visualstudio.com/) editor (VSCode) 

    when you followed the tutorial [Set Up Your Haskell Environment for
    2IPH0](https://gitlab.tue.nl/study-material-2iph0/haskell-study-guide-2iph0-2024-2025/-/blob/main/setup_your_Haskell_environment.md).

2.  If you did not do so before, clone this Gitlab repository. Open a
    command prompt and run the following commands:

    ```bash
    cd your-2IPH0-directory
    git clone git@gitlab.tue.nl:study-material-2iph0/gettingstarted.git
    cd gettingstarted
    ```

    If the `git@…` URL does not work, try the https variant
    `https://gitlab.tue.nl/study-material-2iph0/gettingstarted.git`
    instead.

   **Note**: Do not clone your repositories into a cloud-managed folder (e.g. OneDrive), a folder structure that contains spaces (' ') or is too long (>128 characters). This will cause problems with the Haskell build tool, especially on Windows machines. I.e. do not do something like 'C:/OneDrive/Documents/Courses/Bachelor/Computer Science/Year 2/Additional/Long/Folder/Structure/That/Does/Not/Make/Sense/gettingstarted'.

3.  Start VSCode. If this is the first time you start VSCode, you will see the
    *Welcome screen*:

    ![VSCode's Welcome screen](screenshots/vscode-welcome.png)

    Otherwise, you will likely see the files and directories you have opened
    last.

4.  Open the directory `gettingstarted` via
    menu *File* → *Open Folder…*. This directory is a Cabal project.  If you
    expand the subdirectories `src` and `test`, your VSCode window looks like:

    ![Directory `gettingstarted` opened in VSCode](screenshots/vscode-getting-started.png)

5.  Open a terminal in VSCode via menu *Terminal* → *New Terminal*. Notice the
    keyboard shortcut for the next time you want to switch to the terminal.
    On a wide screen, putting the terminal (1) to the right side of VSCode
    might be more comfortable. Right-click on the *Terminal* tab, and select
    the option *Move Panel Right*.

    Your VSCode window looks like:

    ![Terminal opened in VSCode](screenshots/vscode-terminal.png)

6.  Run the test suite for this Cabal project by entering the following
    command in the terminal:

    ```
    cabal test
    ```

    If this is the first time running Cabal in this directory, Cabal has to install some packages. 

    The test fails (2).

    ![Running `cabal test` for the first time](screenshots/vscode-first-test.png)

    If you look in the file explorer (1), you see that Cabal has created the
    directory `dist-newstyle`. You can ignore this directory.

    **Note** On Windows you might get some obscure error like:

    ```
    ...
    realgcc.exe: error: C:\long\path\gettingstarted\dist-newstyle\build\x86_64-windows\ghc-8.10.7\gettingstarted-0.0.0.1\t\gettingstarted-test\build\gettingstarted-test\gettingstarted-test-tmp\Main.o: No such file or directory
    `gcc.exe' failed in phase `Linker'. (Exit code: 1)
    ...
    ```

    The likely cause of this error is too long a path to this repository. To
    resolve this, move the repository to `C:\` and try again.

7.  Fix the function `sayHelloTo` in the module `Hello` in the file
    `src/Hello.hs`. Double-click on `Hello.hs` in the file explorer (1). VSCode
    opens the file in the editor pane (2).

    While fixing this module, you might want to explore what the function
    `sayHelloTo` is doing. You can load and run functions from modules in the
    REPL (3). Switch to the terminal (use the keyboard shortcut) and run the
    command:

    ```
    cabal repl
    ```

    You will see the following output in the terminal:

    ![Running the Haskell REPL in the VSCode terminal](screenshots/vscode-repl.png)

    You see that Cabal has loaded the library `gettingstarted-0.1.0.0` in
    [GHCi](https://downloads.haskell.org/ghc/latest/docs/html/users_guide/ghci.html).
    This library is defined in the file `gettingstarted.cabal` and contains
    only the `src/Hello.hs` module. In other words, the `src/Hello.hs` module
    is loaded automatically in GHCi. 

    When you enter `sayHelloTo "the teacher"` at this GHCi prompt, it responds with:

    ```
    "the teacher"
    ```

    This means that at the moment `sayHelloTo` echos the argument you supply
    it. However, it should have responded with `Hello, the teacher!`. 

8.  Change the function `sayHelloTo` in `src/Hello.hs` to fix this issue. If you
    want to try your changes, save the file, switch to the terminal, and
    enter `:reload` at the GHCi prompt. This will reload the module and you
    can try the updated version in the REPL.

9.  When you think you fixed `sayHelloTo`, save the file `src/Hello.hs`, switch to
    the terminal, and quit GHCi by entering `:quit`. Now rerun the test suite.

10. If the test succeeds, make a screenshot of VSCode that shows your solution
    (3), name, and student ID in the editor (2) and the passing test in the
    terminal (1). Upload this screenshot to Assignment -1 on Canvas.

    For example, for me, this looks like:

    ![Proof of a working Haskell development
    environment](screenshots/working_Haskell_programming_environment.png)

    Of course, I've blurred the actual solution I came up with!
