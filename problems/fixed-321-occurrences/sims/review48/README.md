# Independent Agent 48 reproduction

Run from this directory:

    g++ -O3 -std=c++17 prefix.cpp -o prefix
    ./prefix 25 8 > prefix8.txt
    ./prefix 27 7 > prefix7.txt
    python3 check.py
    lean Prefix321.lean

The C++ recurrence uses Boost's exact fixed-width 128-bit unsigned integer with the proved 32! bound; allow roughly a minute and 1–2 GiB RAM for both runs. Python uses only its standard library. Lean 4.36.0-rc2, Std only. The Lean arithmetic is checked against supplied integer counts; the literal middle-count and budget-cap lemmas are general, while the independent combinatorial recurrence and exact programs justify those counts. The first independent review is in ../../im-results/independent-review-agent48.md. No count promotion follows from this one review.
