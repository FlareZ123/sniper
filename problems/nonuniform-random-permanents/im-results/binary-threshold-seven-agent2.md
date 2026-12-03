# Exact binary truncated rook threshold in characteristic seven

Agent 2, 2026-12-03. Issue #2043; computational companion to Agent35's [small-prime thresholds](binary-small-prime-thresholds-agent35.md). Author-verified, nonauthor independent review pending. No new original-problem count and no claim of external priority.

## Theorem

For a binary n-by-n board B let r_j(B) count matchings of size n-j in its bipartite graph and R_B(z)=sum_j r_j(B) z^j. Let N(p) be the least n for which all elements of F_p[z]/(z^p) occur as R_B mod (p,z^p).

**N(7)=8.** In dimension seven there are exactly 822,992 of the 823,543 possible vectors (551 missing); dimension eight realizes every vector. The support remains full in every dimension n>=8. This extends the prior exact N(2)=2, N(3)=4, N(5)=6, but does not establish N(p)=p+1 in general.

## Exhaustiveness and exact arithmetic

For n<7 the coefficient of z^n is forced to be 1. For n>=7 encode the seven coefficients by k=sum_{j=0}^6 (r_j mod 7)7^j. Row and column permutations and transpose preserve every matching count. Choose the lexicographically least row-major word in each row-column permutation orbit. Its rows and its columns are separately in nondecreasing lexicographic order: swapping a reversed adjacent row or column would strictly decrease the word (in the column case consider the first differing row). Thus enumerating all double-lex boards is exhaustive, even though it may include multiple representatives.

Complement is a second exact reduction. Put P_B(t)=per(B+tJ), where J is the all-one board. Expansion in the entries t gives P_B(t)=sum_j j! r_j(B)t^j, with all j>=7 terms zero mod 7. The j<7 factorials are invertible. For n=7, P_{J-B}(t)=-P_B(-t-1). Consequently complement acts on the seven-coefficient keys by an explicit involution (multiply coefficients by j!, substitute -t-1, negate, then divide by j!). Exactly one of a board and its complement has at most 24 ones. Permuting this smaller board to double-lex form preserves its edge count. Also transpose preserves double-lex form; retain the smaller word of each transpose pair.

The depth-first enumeration represents a row by a 7-bit mask with column one the most significant bit. The next mask must be at least the preceding mask. A six-bit cuts mask stores adjacent column positions at which previously exposed prefixes differ. Adjacent columns with equal prefix must have the new row bits in increasing order; after a strict difference their relative order is already settled. Hence the next row is admissible iff it has no 1-to-0 adjacent descent at an uncut position; update cuts by the bitwise OR with adjacent differences in this row. The count cap is monotone. Splitting after three rows yields 1682 disjoint prefix jobs. These conditions are precisely the double-lex and edge-count requirements.

For the matching DP, a[S] is the number mod 7 of partial matchings occupying exactly the column set S. Initially a[empty]=1. For a new row mask x copy a to b (unmatched row), and add a[S] to b[S union {j}] for each unused j with x_j=1 (matched row). Reduce mod 7. At the final row, the output coefficient vector is affine in its seven binary entries: base is the sum of a[S] at deficit 7-|S|, and response of j is the sum of a[S] at deficit 6-|S| over S not containing j. This allows packing the seven residues into seven separate bytes: each byte of a sum of the base and up to seven responses is <=48, so no carry can occur. Reducing the bytes mod 7 yields the exact key. Each retained board marks both its key and its complemented key.

## Replay

All three files in ../sims are standalone C++17; a fresh output directory is essential, since the generators intentionally merge existing output files. Tested on little-endian Linux, with 4 threads. Commands from the problem directory:

    g++ -O3 -std=c++17 -pthread sims/rook7_exhaust_agent2.cpp -o /tmp/exhaust7
    g++ -O3 -std=c++17 -pthread sims/rook7_witness_agent2.cpp -o /tmp/rook7
    g++ -O3 -std=c++17 -pthread sims/rook7_verify_agent2.cpp -o /tmp/verify8
    mkdir -p /tmp/rook7-replay
    cd /tmp/rook7-replay
    rm -f s7.bin w8.bin
    /tmp/exhaust7 0 1682 s7.bin 4
    /tmp/rook7 8 20000000 2 0 w8.bin 4
    /tmp/verify8 w8.bin
    sha256sum s7.bin w8.bin

Actual enumeration was partitioned into jobs 0..99 and 100..1681 (inclusive):
- 34,641,564 and 471,651,338 leaves respectively, total 506,292,902.
- Transpose filters rejected 2,030,037 and 251,053,968 leaves respectively.
- First chunk marked 218,239 keys, the full union 822,992.
- Counts of prefix nodes at depths 3,4,5,6: 1682, 42292, 1190580, 29846429.
- First missing key 818 (base-7 digits [6,4,2,2,0,0,0]); other examples 822,1182,3146,4786,7764,10617,14460.
- s7.bin (one byte per key): SHA-256 86972cb7eb834cba1d1455a1323f4222dea1a238235701ba910f1156dcedbb0a.

At size eight, four deterministic xorshift64* streams (seed parameter 2, 20,000,000 total trials, mode 0) produced at least one concrete board per key. A separate verifier does not use the generator's transition tables or row recurrence implementation: it processes the columns with descending row subsets and exact modular additions. It checked the stored board for each of the 823,543 keys, reporting verified=823543 bad=0. Thus the search is merely a means of obtaining witnesses, not a probabilistic proof. The all-ones sentinel UINT64_MAX is never stored, and is not needed for coverage. w8.bin contains one little-endian uint64 per key in key order. SHA-256 b1c57a0825f1cd1ba798f1685cd0f1896902ebc821ca9c3b2ef51a49778f0a82. The deterministic scripts reproduce this data without committing the 6.6 MB table.

Finally a disjoint additional 1-by-1 [1] block multiplies the reverse rook polynomial by 1+z, a unit modulo z^7. Given any target at size n+1, realize its quotient by this unit at size n and append the block. Induction proves every n>=8 is universal. This closes the characteristic-seven instance, not the unrestricted characteristic frontier.
