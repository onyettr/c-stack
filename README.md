# ANSI C Programming Exercises  - Stack

# Introduction
Simple stack implementation. 

It uses dynamic memory allocation
for the Stack_t type called from an exposed StackCreate() function call. 

### 📦 Core Implementation & Build
This section contains the fundamental source code and the build script.

* **`stack.c`**: **Core Stack Implementation.** Defines the data structure and operations (push, pop, etc.).
* **`stack.h`**: Header file with function prototypes and definitions for the stack.
* `main.c`: Entry point that launches the test harness.
* `makefile`: The build script used to compile and link the project.

### 🛡️ Error Handling
These utilities manage error states and trapping.

* `trap.c`: Source code for the global **error trap handler**.
* `trap.h`: Header file for the error handler.

### 🧪 Test Harness & Suites
These files are dedicated to verifying the correctness of the stack implementation.

* `test.h`: Common header file for all test modules (macros, definitions).
* `stack_check.ts`: Script for the `check` testing tool for automated verification.
* **Individual Test Files**: Dedicated modules for specific functions:
    * `test_empty.c`
    * `test_pop.c`
    * `test_push.c`
    * `test_size.c`
    * `test_swap.c`
    * `test_top.c`

### 🚀 Building and Running
Two methods to build either old fashioned Makefile or with CMake

#### Makefile

<code>

$ make all

</code>

Running `make` without a target builds the default `all` target. On Windows,
the makefile uses Cygwin GCC from `C:\cygwin64` unless `CYGWIN_ROOT` is
overridden. The VS Code workspace defaults new terminals to Cygwin Bash.

##### CMake

<code>

$ mkdir build

$ cd build

$ cmake ..

$ make

</code>

### VS Code on Windows with Cygwin

The workspace tasks use Cygwin installed at `C:\cygwin64`. If Cygwin is
installed elsewhere, update the Bash executable path in `.vscode/tasks.json`.

* Press `Ctrl+Shift+B` to build `stack.exe`.
* Open **Terminal > Run Task** and select **Run stack.exe (Cygwin)** to build
  and run it in the VS Code terminal.
* To run it in a separate Cygwin window, open that window, change to the
  project directory, and run `./stack.exe`.

This executable is built by Cygwin GCC and uses the Cygwin runtime; run it
from Cygwin Bash rather than a plain Windows command prompt.
If you launch it from PowerShell, add the Cygwin runtime directory to `PATH`
first:

```powershell
$env:PATH = "C:\cygwin64\bin;$env:PATH"
.\stack.exe
```

## 🧪 Test Coverage

The project includes dedicated test files for all major stack operations:

* **`test_push.c`**: Verifies correct element insertion.
* **`test_pop.c`**: Checks correct element removal and stack state change.
* **`test_top.c`**: Ensures the top element is correctly retrieved without removal.
* **`test_empty.c`**: Tests if the stack's emptiness state is correctly reported.
* **`test_size.c`**: Verifies the stack's current size is maintained accurately.
* **`test_swap.c`**: Tests the utility function to swap the top two elements (if implemented).

---

### Prerequisites

To build and run this project, you will need:

* A C compiler (e.g., GCC)
* The `make` utility
* CMake
