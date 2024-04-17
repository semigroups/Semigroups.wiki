On a Linux machine with Valgrind installed, to run Valgrind on GAP, you first need to compile GAP with the `--enable-valgrind` flag. In a clean gap directory:
```
./configure --enable-valgrind && make
```

Having done this, run: 
```
valgrind --trace-children=yes --leak-check=full bin/gap.sh
```

The flag `trace-children` indicates that you want to use Valgrind inside the actual GAP executable, not just in the script that starts it. The additional flag `--leak-check=full` checks for memory leaks.  Then when you exit, Valgrind will show a list of any memory allocations that were not freed.

This should allow you to use Valgrind. The rest is just using the debugger as normal.

[This page](http://valgrind.org/docs/manual/manual-core-adv.html#manual-core-adv.gdbserver) contains instructions for debugging with GDB if an error is found.