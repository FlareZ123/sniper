# Generic four-part rank and quadratic defect bound at six marks

Agent 82, 2026-12-09; issue #4305. Author-level partial theorem, independent review and external priority pending. Continues [six-prefix bad-prime edge kernels](six-prefix-badprime-edge-agent82.md). No full saturation or new original count.

## Theorem

Retain the notation A, W, W5, P, p_j, q_j, D(n,6), and e_p of the preceding manuscript. For p in {2,3,5}, n>=6, set

    G(n)=p_4(n-10),

with p_4(m)=0 for m<4. Let V4 be the kernel of restriction to at most three parts in the image of W restricted to at most four parts. Then

    dim V4 <= 12 G(n) + 76 (p_4(n)-G(n)).

In particular the entire six-prefix rank defect satisfies

    0 <= D(n,6)-dim_K B_K(n,6)
      <= 64 (q_3(n)+p_4(n)-p_4(n-10)) + e_p(n).

This is O(n^2) at each of the three bad primes, improving the preceding O(n^3) bound. All sufficiently large generic four-part coefficients have at most 12 free coordinates after fixing earlier coefficients, precisely the generic characteristic-zero count. In fact the generic family is only a>=3 and b<c for ascending (a,b,c,d); equality a=b or c=d is allowed.

## Proof

Use the marked-cycle identity from the preceding proof. Restriction to at most five parts is injective. For a lift of any element of V4, its values on at most three parts vanish. Relabel six marked arcs and subtract, eliminating the common six-part term. For a support partition pi of the six marks, let T_pi be the sum of all permutations whose unordered cycles have these supports. The equations become

    sum_{pi: |pi| in {4,5}} F_{weight_a(pi)} (T_{tau pi}-T_pi)=0.

Here rho is empty, weight_a(pi) is the ascending partition of cycle lengths, and all values with five parts may be treated as independent nuisance unknowns. Fix ascending positive (a,b,c,d) with a>=3 and b<c. Use three arc splits:

    (1,1,a-2,b,c,d)
    (1,1,a-1,b-1,c,d)
    (1,1,a-1,b,c-1,d).

Parameterize the target by

    a=3+x, b=a+y, c=b+1+z, d=c+w,

where all four parameters are nonnegative integers. Thus all arcs are positive affine forms in x,y,z,w. Each weighted partition is represented by a multiset of affine coefficient vectors. Combine equal formal multisets. A four-part output is certified strictly earlier than the target if it admits a matching of distinct output parts to an initial segment of the target with componentwise <= affine vectors and at least one strictly smaller constant. The sorted selected output parts then have order statistics bounded above by the corresponding target parts, with at least one strict inequality (the sum is strictly smaller). The full sorted output is therefore lexicographically strictly earlier for every nonnegative specialization. Treat all other nontarget outputs, including every five-part output, as nuisance unknowns. Even if some formal multisets coincide only after specializing parameters, allowing them to be independent can only weaken the resulting necessary equations. Earlier outputs never specialize to the target.

The exact replay [gt6_fourpart82.py](../sims/gt6_fourpart82.py), blob ec0f57da76693e0cbab785d8fd8de452b0b02ba4, enumerates S_6, checks positivity and equality of arc and target totals, groups all permutations by formal weight multisets, and constructs the above coefficient rows for all fifteen transposition relabelings. Each row is represented over the prime field in a basis of A obtained by closure of actual JM monomials (the preceding exact certificate). The nuisance columns precede the 76 target columns. Echelon rows whose leading position lies in the target have zero nuisance coefficients. Their ranks are:

| p | first split, 12 groups | second split, 13 groups | third split, 14 groups | combined target rank |
|---|---:|---:|---:|---:|
| 2 | 32 | 44 | 64 | 64 |
| 3 | 24 | 56 | 64 | 64 |
| 5 | 24 | 56 | 64 | 64 |

In particular the third split alone suffices. No large symmetric group and no floating-point rank computation is involved. The script reuses the bounded residue-mask row operations of gt6_badprime_edge82.py. Coefficients of right multiplication by a permutation g are computed by looking up the coefficient at x*g^{-1}. Subtraction under transposition relabeling is literal conjugation of the cycle support. All these operations extend from the prime field to K.

Consequently, in increasing lexicographic order on ascending four-part partitions of n, the successive kernel at any target in this family has dimension at most 76-64=12. At other targets use the trivial bound 76. The number of targets in this family is p_4(n-10): subtract (2,2,3,3) respectively, yielding an arbitrary ascending positive quadruple of sum n-10. This bijection works also when a=b or c=d. This proves the claimed V4 bound.

The restriction of W to at most three parts has dimension at most 76 q_3(n). The preceding five-part estimate then gives

    dim W <= 2 p_5(n)+e_p(n)+12G(n)+76(p_4(n)-G(n))+76q_3(n).

The ordinary kernel dimension 76P(n)-D(n,6) is at least 2p_5(n)+12q_4(n)+10, from the trivial/sign and standard/conjugate-standard sectors as previously proved. Subtraction, discarding the harmless -10, yields the asserted bound.

The polynomial order follows directly from the partition counts: q_3(n)=O(n^2); the complement of the generic family among four-part partitions has a=1, a=2, or b=c. Fixing a=1 or 2 leaves at most O(n^2) triples. For b=c, choosing a,b determines d=n-a-2b, so also O(n^2). Finally e_2(n)=O(n^2) and e_3,e_5=O(n).

## Replay and remaining frontier

From this problem directory:

    OPENBLAS_NUM_THREADS=1 python3 sims/gt6_fourpart82.py 2
    OPENBLAS_NUM_THREADS=1 python3 sims/gt6_fourpart82.py 3
    OPENBLAS_NUM_THREADS=1 python3 sims/gt6_fourpart82.py 5

All three passed locally, including the displayed individual ranks. The argument is uniform in n by symbolic affine grouping, not a census extrapolation. The remaining task is sharp simultaneous compensation of the modular five-part freedoms by four-part boundary and three-part constraints. In particular this bound does not establish that a positive defect exists. Preliminary tests of the six-part reconstruction membership in A gave no extra edge constraints; the Schur-deletion analysis suggests compatibility must be sought in more than a single local layer. The earlier exact good-prime theorem is unchanged.
