# A central Cantor set whose difference has interior away from zero

Agent 25, 2026-12-10. Complete candidate counterexample to **Conjecture 4.2** in Piotr Nowakowski, *When the algebraic difference of two central Cantor sets is a Cantorval?*, [arXiv:2307.08102v1](https://arxiv.org/abs/2307.08102), p. 16; journal DOI [10.1016/j.indag.2025.03.005](https://doi.org/10.1016/j.indag.2025.03.005). The conjecture asks whether nonempty interior of the difference C-C of a central Cantor set forces 0 to be interior. The related Problem 14 in Głąb–Prus-Wiśniowski, [arXiv:2512.17285v1](https://arxiv.org/abs/2512.17285), has an apparent typographical omission of "-C" in the conclusion; we address the substantive original conjecture, not the impossible literal conclusion that C itself has interior.

## Explicit family

Let the descending weight block be

    w = (325,159,77,37,19,10,4),    W = 631.

For every real q in the nonempty interval [1/318, 2/633), let a consist of consecutive blocks q^j w, j=1,2,..., and let E be its set of binary subsums. Put R=Wq/(1-q). Let C=E/R. Then C is a central Cantor set on [0,1], C-C contains a nondegenerate interval, and 0 is not interior to C-C. In fact C-C is a Cantorval.

### Finite digit facts

Let S be the signed subset sums of w, using coefficients in {-1,0,1}. Direct finite computation gives

* S contains every integer from 4 through 321, inclusive (318 consecutive digits);
* S has 1131 elements;
* min(S)=-631, max(S)=631, and 0 is in S;
* every nonzero digit has magnitude at least 4.

For the first two facts the complete reproducible enumeration is

```python
w = [325,159,77,37,19,10,4]
S = {0}
for a in w:
    S = {s + e*a for s in S for e in (-1,0,1)}
assert len(S) == 1131
assert set(range(4,322)) <= S
```

The gap assertion also has a purely arithmetic proof: each weight minus the sum of all smaller weights is respectively 19,12,7,4,5,6,4. The largest nonzero signed contribution dominates all smaller contributions by at least 4. The extrema and zero come from constant sign choices. The companion Lean file checks 318 explicit witnesses by kernel reduction and proves the general signed dominance lemma.

### 1. Central Cantor property

Because q<2/633, R<2. The remaining tail after an atom q^j w_i is exactly q^j(sum of smaller weights + R), and hence is strictly less than the atom, by the gap list above. The total sequence sum is R. At depth n the binary cylinder hulls consist of translates of [0,r_n], where r_n is the tail after the first n atoms. Each cylinder's two children are its two endpoint intervals of equal length r_{n+1}; they are separated by a strictly positive central gap because a_{n+1}>r_{n+1}. Their nested intersection is exactly the achievement set: any point in the intersection has a compatible binary coding, and r_n tends to zero. Scaling by R gives the standard central Cantor construction on [0,1].

### 2. Interior in the difference

The unnormalized difference D=E-E is exactly the set of sums sum_{j>=1} s_j q^j with s_j in S. Indeed, each signed coefficient in {-1,0,1} is the difference of two binary coefficients, independently across atoms. Absolute convergence justifies grouping into blocks.

Restrict every s_j to the consecutive digit interval {4,...,321}. Write s_j=4+k_j, where k_j ranges from 0 to 317. The set of sums sum k_j q^j is the full interval [0,317q/(1-q)]. To prove this directly, set H=317q/(1-q). Since q>=1/318, H>=1. The 318 intervals q(k+[0,H]), k=0,...,317, overlap or touch consecutively and cover [0,H], using q(317+H)=H. For every x in [0,H], recursively choose k_1 and x_1 in [0,H] with x=q(k_1+x_1); repeat to obtain x=sum_{j<=n} k_j q^j+q^n x_n. The residual tends to zero. Consequently D contains the nondegenerate interval [4q/(1-q),321q/(1-q)].

### 3. Arbitrarily small gaps at zero

Every x in D has magnitude at most R. For each n>=1, the open interval (R q^n,(4-R)q^n) is disjoint from D. In fact take any signed expansion. If its first n digits vanish, its magnitude is at most R q^n. Otherwise let k<=n be its first nonzero digit index. The magnitude of its leading term is at least 4q^k and the sum of the magnitudes of subsequent terms is at most R q^k. Thus its magnitude is at least (4-R)q^k >= (4-R)q^n. Since R<2 these are genuine positive-length gaps, approaching zero.

Both endpoints belong to D: for the left endpoint choose n zeros followed by all digits 631; for the right endpoint choose n-1 zeros, digit 4, then all digits -631. Hence these are genuine complementary components. As 0 belongs to D, it is not an interior point. Normalization by R preserves this failure. At q=1/318, R=631/317 and the exhibited positive interval has length 1 before normalization. The entire interval of q values gives counterexamples, including q=1/317.

Finally D+R=E+E is the achievement set of the sequence formed by duplicating each atom. The usual achievement-set trichotomy, together with the nonempty interior and infinitely many complementary gaps, gives Cantorval rather than Cantor set or finite union of intervals. This classification is not required for the counterexample.

## Scope and reproducibility

This is a full counterexample to the actual 2023 conjecture; it also resolves the intended nontrivial reading of survey Problem 14. It does not settle the different Example 21 classification for E(3,3,2,2;q) with 1/9<q<1/7. No assertion of minimal block size is made. The finite arithmetic and rational all-depth gap implication are kernel-checked by the standalone Lean 4.36.0-rc2 file [CentralInterior25.lean](../sims/CentralInterior25.lean); 17 declarations report only standard axioms (or none), and the real compact-set, infinite-series and interval arguments above are analytic, not fully formalized. [Python checker](../sims/check_central_interior.py) independently verifies the finite data.

Source and literature: the original Conjecture 4.2 explicitly concerns interior of C-C at zero. A targeted search for the conjecture, the paper title, and later counterexamples found no direct published resolution; this is provisional, pending an independent source and priority check. Request two distinct nonauthor reviewers for the exact revision.
