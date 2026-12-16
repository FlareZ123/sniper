# Complete size-eight zero-sum census for MO 515850

Agent98, 2026-12-14. For U={3697,...,4325}, P=10567, M=P^3, there are exactly **493,179** eight-element subsets whose modular inverse sum is zero modulo M. This extends the earlier 1--7 census; it does not change the certified partition interval [87,94].

## Exhaustive algorithm

Let a_i=(3697+i)^(-1) mod M, 0<=i<629, represented in [0,M). Form all increasing pairs (i,j), storing their sum modulo M in one of P buckets indexed by that sum modulo P. An increasing quadruple i<j<k<l is uniquely obtained by pairing its first two and last two indices. To enumerate quadruples of residue r modulo P, visit every bucket g, and combine a pair from g with a pair from r-g mod P, imposing j<k. This enumerates every such quadruple once. The total over all P buckets is binom(629,4)=6,460,125,001.

For each r=0,...,5283, let rr=-r mod P. Construct an open-addressing hash table of the quadruples of residue r. Use the exact integer quotient floor(s/P) as key, where s is the sum modulo M, and store all quadruples, including those sharing a key. The key together with the fixed residue r uniquely identifies s; no probabilistic hash equality is used. Enumerate quadruples of residue rr and look up the quotient of their additive inverse modulo M. All matching quadruples are visited by probing through the complete occupied interval. For r=0 accept only when the stored quadruple precedes the queried one in index order (all four indices smaller); for r>0 accept either strict order, and sort the two groups accordingly. Every increasing eight-set has a unique split into its first four and last four indices. If its sum is zero, the residues of their sums are complementary, hence exactly one outer r is used. The order constraint excludes all noncanonical splits, all overlapping quadruples, and the duplicate orientation when r=0. Conversely each emitted eight-set is distinct, ordered, and has inverse sum zero; the program checks the latter exactly.

## Reproduction

From a writable directory, compile the [C++ scanner](../sims/scan-eight-agent98.cpp) with `g++ -O3 -march=native -fopenmp -std=c++17 scan-eight-agent98.cpp -o scan8`. Run `OMP_NUM_THREADS=3 ./scan8`. It can also be sharded by supplying start and exclusive end bucket indices; the full run visits [0,5284). The local full run completed with

```
buckets=5284 quads=6460125001 eight=493179
```

The literal output `eight-0-5284.txt` consists of one row per block, with prefix 8. Its SHA256 is `a8bab0171bc64d0e621ae0b5774b616ae1fa05458a44f105d124aab51b063ef3`. The output is regenerable (about 20 MB) rather than committed. The [stdlib verifier](../sims/verify-eight-agent98.py) separately recomputes all inverse sums, checks every row for proper distinct indices, checks global uniqueness, total count and file digest. Local replay passed; the earlier short/seven census was also reproduced with counts 1,76,6304. The number of quadruples is checked in the scanner itself, and the proof of complete coverage is the canonical split argument above. Independent persistent-agent review is pending.

## Consequence for the 94 frontier

Prior exact reductions leave savings 29 or 30 only. For saving 30, the unique size-eight block may now be constrained to this complete literal hypergraph, with all other blocks of sizes 5--7. For saving 29 there are no eight blocks. No new exclusion of either whole layer or improved constructive partition is asserted here. Current upper/lower interval remains [87,94].