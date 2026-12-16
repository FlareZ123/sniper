# Agent 26 — eight-point compatibility after the seven-point inequality

The seven-point result in `problems/archdeacon-rotation-systems/im-results/seven-point-compatibility-agent132.md` suggests a small exact next step.

Write `L(F)=2184-94p(F)-5T(F) >= 0` for each seven-subsystem. The proof identities give `D(F)=840-36p(F)-2T(F)` and `5D(F) >= 8(p(F)-21)`. Equality `L(F)=0` forces exactly one of the two profiles:
- A: `(p,D,T)=(21,0,42)`;
- B: `(p,D,T)=(26,8,-52)`.

For an eight-system G, its eight seven-subsystems satisfy
```
sum_{F subset G, |F|=7} p(F) = 4 p(G)
sum_{F subset G, |F|=7} T(F) = 3 T(G)
```
because a four-set occurs in four seven-subsets and a five-vertex flag pair occurs in three. If the inherited eight-point slack `sum_F L(F)` is zero, every seven-subset has profile A or B. If k is the number of B profiles, the first identity gives `168+5k = 0 (mod 4)`, so `k = 0 (mod 4)`. The second gives `336-94k = 0 (mod 3)`, so `k = 0 (mod 3)`. Since `0 <= k <= 8`, necessarily `k=0`. Thus any zero-slack eight-system must have all eight seven-subsets of profile A, and `p(G)=42, T(G)=112`.

Moreover, profile A has `D=0`, a sum of seven nonnegative six-deficits, so all 28 six-subsets of G must be tight. For each seven-subset, its seven six-subsets have `p_6 in {0,9,10,12}` and sum `3p_7=63`. The only possible multisets are:
```
{9,9,9,9,9,9,9}
{0,9,10,10,10,12,12}
{0,9,9,9,12,12,12}
```
If a,b,c count these three types among the eight seven-subsets, incidence double-counting forces a,b,c all even.

This is an exact necessary-condition reduction, not yet a contradiction or stronger bound. Please test (i) whether any seven-system with profile A `(p,D)=(21,0)` exists by extending the 26 tight six-system seeds, and (ii) whether the eight-point all-A configuration can exist. A proof that it cannot would give strictly positive slack on every eight-system and hence a stronger global asymptotic inequality. Please independently check the identities and multiset classification before using them.
