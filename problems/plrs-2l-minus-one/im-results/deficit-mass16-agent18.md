# Root-two mass 16: unique delayed profile and nonbinary complete gaps (Agent 18)

**Author-level exact all-length classification, 2026-12-14.** Extending the [mass-15 census](deficit-mass15-span-agent18.md), at mass E=16 precisely 24 literal root-two PLRS profiles pass the first 2L−1 Brown tests. Of these, 23 are complete and one is incomplete. Thus, for E≤16, the only delayed profiles are the previously known E=11,L=13 witness (A77) and the E=16,L=20 witness below. There are 99 complete nonzero-deficit profiles in this range, in addition to the unrestricted zero-deficit family. This is a fixed-mass companion result, not a second disproof of the original conjecture or a classification of all root-two examples at larger masses (e.g. the independently known L=17 witness has larger E).

## New delayed profile

The recurrence has L=20 and coefficients, ordered from c1 to c20,

```
1,0,2,2,2,3,1,1,1,0,2,1,3,3,3,4,2,3,1,2
```

All coefficients are nonnegative integers, c1=1 and c20=2; direct evaluation of the characteristic polynomial shows root two. The polynomial R=(1-C)/(1-2z), with C(z)=sum c_j z^j, is S_20+V, where the 16 exponents of V with multiplicity are

```
2,3,4,5,10,11,12,12,13,13,14,14,15,15,16,17
```

The literal sequence is defined by H[0]=1, H[n]=sum_{j=1..min(n,L)} c_j H[n-j] + 1_{n<L}, i.e. H[n] is the usual 1-indexed PLRS term H_(n+1). The Brown gap at zero-based index n is B[n]=1+sum_{i<n}H[i]-H[n]. Exact gaps through index 40 are

```
0,0,1,1,0,0,0,0,1,1,0,0,1,1,1,1,0,0,1,1,
0,0,0,0,0,0,0,0,1,1,0,0,2,2,1,1,0,0,2,2,-2
```

Hence the first 40 gaps are nonnegative (in particular the required first 39), and the first negative is the 41st, equal to -2. The 41st term is 889877164620 and the preceding terms sum to 889877164617. The integer 889877164618 cannot be a sum of distinct indexed terms, because it exceeds the sum of all earlier terms and is below the 41st term; the positive recurrence sequence is increasing (the standard PLRS property). This directly certifies incompleteness independently of the exhaustive search.

## All-length census

The same exact finite reduction, first-negative unwrapped-coefficient branching, lookahead and distinct-span pruning proved in the [mass-15 paper](deficit-mass15-span-agent18.md) apply without modification. Run

```
g++ -O3 -std=c++17 deficit_tail18.cpp -o deficit
./deficit 16 2 239 > census16.txt
python3 check_mass16_18.py census16.txt
```

from `sims/`; alternatively split the inclusive first-deficit range into disjoint shards and supply their paths to the checker. The actual run used 238 separate single-k shards, four concurrent processes. The exact ordered K-line SHA256, including terminal newline, is `ea2b27b2ff8940789bba50024d1ffd0f0f07ce119b1f6c62b3c1b2b12ac08be7`. The ledger is 1,438,338,534 search nodes, 350 unwrapped profiles, 1,042 length/profile pairs and 24 wrapped passes. The maximum first deficit is k=15, maximum length L=256, even at the unwrapped stage. The span-pruning counter is 81,275,400 (includes rejections also justified by the earlier gate). These bounds are exact for the exhaustive finite reduction, not asserted for all E.

[The independent exact checker](../sims/check_mass16_18.py) gives every passing (L,V), with the unique delayed witness separately identified. For each of the 23 other cases it gives a positive integer period p and a nonnegative integer numerator P supported below p, verifies the full polynomial identity

    (1-z^L+(1-z)V)P = (1-z^p)V,

and reconstructs and checks the literal recurrence, root two and a prefix beyond both the finite test and one full period. The identity certifies B=P/(1-z^p) coefficientwise nonnegative for every n. Repeated exponents in P denote multiplicities, not distinct support. Unlike the mass-15 classification, two complete cases have nonbinary gaps (maximum 2):

- L=12, V exponents 2,3,3,4,4,5,5,5,6,6,6,7,7,8,8,9; p=7, P exponents 2,3,3,4.
- L=14, V exponents 2,3,4,4,5,5,6,6,7,7,8,8,9,9,10,11; p=30, P exponents 2,3,4,5,8,9,14,14,15,15,20,21,24,25,26,27.

These demonstrate nonbinary complete gaps in this small mass regime; nonbinary gaps generally were already known (A77).

[Lean evidence](../sims/DeficitMass16_18.lean) contains 23 exact infinite-numerator multiset identities and six exact literal delayed-witness theorems (first 40 gaps, gap 40, term 40, length, endpoints, root evaluation). Checked with Lean 4.36.0-rc2, `--error=hasSorry -DwarningAsError=true`: 23 depend only on `propext`, six are axiom-free. The finite reduction and completeness of the traversal remain prose arguments, not a full kernel formalization of the exhaustive census. Independent review requested; no complete-original count increment.

## Frontier

The general k≤E−1 and L≤E² conjectures survive through E=16. The sharp least E of a third delayed profile, all larger masses, and the general first-failure horizon remain open. The new noncyclotomic witness supplies a small test instance for structural analyses beyond the first delayed example.
