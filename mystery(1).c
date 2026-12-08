// mystery.c: Parts A3 and B3.
//
// Read each mystery function in mystery.s, figure out what it does, and
// write a C function here that does exactly the same thing. The tests call
// both versions with many different inputs and check that they always agree.
//
// Then, in the comment above each function, say in plain words what it
// does.

// Part A3: In plain words, mystery1 ...
//
int mystery1_c(int x) {
    if (x < 0) {
        return 0;
    }
    if (x > 100) {
        return 100;
    }
    return x;
}

// Part B3: In plain words, mystery2 ...
//
int mystery2_c(int n) {
    int i = 1;
    int count = 0;

    // keep doubling i until it's not less than n
    while (i < n) {
        i = i * 2;
        count++;
    }

    return count;
}
