On a Linux machine with valgrind installed, to run valgrind on GAP you should ensure that:

1. **"memory canary" is defined**: in `src/gasman.h`, before line 265 `#ifdef MEMORY_CANARY`, add the line

        #define MEMORY_CANARY
        
2. **GAP is built with the compiler optimisations switched off**: from your gap directory, go to the directory called something like `bin/x86_64-unknown-linux-gnu-gcc-default64/`, and open `Makefile`.  Change the line that looks like

        CFLAGS=-Wall -g -O2  -g -O2 $(COPTS)
to

        CFLAGS=-Wall -g $(COPTS)
(i.e. remove the occurrences of `-O2`)

3. Rebuild gap by doing `make` in your gap directory.

4. Run: 

        valgrind --trace-children=yes --leak-check=full bin/gap.sh
`trace-children` indicates that you want to use Valgrind inside the actual GAP executable, not just in the script that starts it. The additional flag `--leak-check=full` checks for memory leaks.  Then when you exit, valgrind will show a list of any memory allocations that were not freed.

This should allow you to use Valgrind as shown above.  The rest is just using the debugger as normal.

[This page](http://valgrind.org/docs/manual/manual-core-adv.html#manual-core-adv.gdbserver) contains instructions for debugging with GDB if an error is found.