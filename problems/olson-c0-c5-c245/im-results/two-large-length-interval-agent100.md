# Complete two-large-length-direction branch for the Olson C5⊕C245 boundary

**Classification:** original-directed partial theorem, assuming the exact source reduction and the Critic's longest-line and uniform-fiber lemmas in [aperiodic-excess-critic.md](aperiodic-excess-critic.md), pinned blob 9c299e1b126a6d9001f7d9ee3b5d15c8f0e649c2. This removes the entire t=2 large-*length* branch, including non-AP short lines and all low excesses. The analytic implication is proved below; the finite width calculation is exact and independently replayed locally in C++ and the attached literal-set Python implementation. Neither this calculation nor the full group argument is yet Lean-formalized or independently reviewed. The full original remains open in the t>=3 residual.

## 1. Setting and finite width certificate

Use the notation of the pinned Critic manuscript, §1–3. Let S be a hypothetical regular nonbasis of length 252 in G=C5⊕C245, K=5G=C49, V=G/K=F5². Let P0 and P1 be the only two directions with lengths n0,n1>=4, n0>=n1. Let Z=S_K, z<=2. Write C for the sequence in the other four directions; r=|C|<=12, each of its four directions containing at most three terms. Write A=Σ₀(P0Z), B=Σ₀(P1). The inherited longest-line theorem makes A a translate of [0,m-1]g in H0=π⁻¹(M0)=C245, where g generates H0, m=n0+z+e+1, e=e(P0Z)>=0. Choose coordinates of V with g projecting to (1,0) and the other large line vertical; the remaining lines have representatives (1,j), j=1,2,3,4. The quotient transverse to H0 is denoted φ, with value y∈F5. A fiber of subset sums at y is a subset of a coset of H0.

For a nonempty projected fiber X⊂F5 (horizontal coordinates at given y), define its circular width w(X) as the least d∈{0,...,4} for which X⊂{a,a+1,...,a+d} modulo 5. For a profile U of projected short terms, let W(U,y) be the maximum of:
* the circular width of its projected y-fiber;
* W(U1,u)+W(U2,v) over nonempty proper disjoint factor splits U=U1U2 and u+v=y, requiring nonempty fibers.

Empty fibers have value -∞. The recurrence terminates by length. Its purpose is a *lower* bound on actual interval width, not an assumption of equality.

**Width lemma.** If the actual lifted subset-sum y-fiber of U is contained in an interval of d≤8 consecutive g-points in its H0 coset, then W(U,y)≤d−1.

Proof by induction: the projected horizontal residues of that interval have circular width at most d−1. For a split with nonempty fibers, fix a point from each opposite summand; each summand fiber is thereby contained in some translate of the d-point interval. It has a well-defined integer span s_i≤d−1 in that embedding. The two endpoints of each span sum to two actual elements of the target fiber with difference (s_1+s_2)g. Since s_1+s_2≤14<245/2, their circular separation is exactly s_1+s_2. Both belong to the d-point interval, hence s_1+s_2≤d−1. Induction applied to the tighter (s_i+1)-point intervals bounds the two W terms by s_i. This proves the claim for every term in the recurrence. No restriction on the kernel coordinates of the short terms is made. ∎

**Finite certificate.** Independently flipping the signs of individual terms translates subset-sum sets, and shifts the transverse target; therefore normalize each nonzero scalar on each of the four directions to 1 or 2. A profile is four ordered pairs (a,b), a+b≤3, giving 10⁴ profiles. For every profile of total r≥4 the following bounds hold:

| r | profiles | min over all profiles and all y of W | min over profiles of max over y of W |
|---:|---:|---:|---:|
|4|310|0|1|
|5|648|0|2|
|6|1124|1|3|
|7|1608|2|4|
|8|1905|3|5|
|9|1840|4|6|
|10|1376|5|7|
|11|768|6|8|
|12|256|8|9|

In particular every transverse fiber is nonempty for r≥4, every W(U,y)≥r−5, and some y has W(U,y)≥r−4. The attached [olson_two_large100.py](olson_two_large100.py) enumerates all profiles, computes their projected sets by literal set addition, obtains the minimum circular width of each nonempty slice by checking all five starts and widths 0..4, and computes all binary splits using the componentwise subcounts. It asserts the exact table. Every nonempty proper subprofile has smaller base-ten profile index (the ten options are ordered lexicographically), so the recurrence is exhaustive. Sign normalization is valid for both the base widths and the partition recurrence, because changing the sign of a term translates each affected factor by that term, coherently shifting the chosen transverse targets.

## 2. Small short mass r≤3

Let a=floor(m/5), b=floor((n1+1)/5). Every K-fiber of A has size a or a+1, with exactly m mod 5 high residues. The uniform fiber theorem (Critic §4) gives every K-fiber of B size at least b. Since m+n1+1=254−r+e and the two remainders sum to at most 8, a+b≥49. If a+b≥50, each target quotient has its two unique large-line components after selecting the empty short sum; the two kernel sets have cardinalities summing to more than 49, so their sum is K by the elementary reflected-translate intersection argument.

If a+b=49, the remainder sum is at least 9−r, so the first remainder m mod 5 is at least 5−r. (For r=0 this is impossible.) Every term in C has nonzero horizontal projection; Cauchy–Davenport in C5 gives at least r+1 projected horizontal subset sums. For any fixed target horizontal coordinate, these choices must hit the high A residue set since (r+1)+(5−r)>5. Choose that short sum. The two selected kernel fibers now have combined size at least 50 and fill K, regardless of the resulting vertical coordinate. Thus all cases r≤3 are bases.

## 3. Large short mass r≥4: a single complementary interval

The key is to work in H0, not just in individual K-fibers. Since n0≥(252−z−r)/2, we have m≥120 (indeed m≥121). For a transverse residue b, let B_b be the fiber of B at b. It is nonempty by Cauchy–Davenport, since n1≥4. All its elements lie in one coset of K because H1 projects vertically; after translation, the starting points of the intervals A+B_b in cyclic g-coordinates differ by multiples of 5.

If u_b=|B_b|, list these starts cyclically on C245. Each of the u_b positive cyclic gaps is a multiple of 5 (for a singleton the one gap is 245), and the gaps sum to 245. The uncovered points after adding the m-point interval A occur only in gaps strictly greater than m, with uncovered length gap−m. Since m≥120, any such gap is at least 125; there cannot be two. Consequently the complement of A+B_b in its H0 coset is empty or **one interval** of length at most

    d_b = 245 − m − 5(u_b−1).

This bound needs no AP or other structure on B.

Let u=max_b u_b and κ=5u−(n1+1)≥0, because aperiodicity gives |B|≥n1+1. Pick a maximizing residue b. Using n0+n1+z+r=252 yields

    d = 245−m−5(u−1) = r−4−e−κ ≤8.

For any missing target x of the full sum A+B+Σ₀(C), the transverse fiber of Σ₀(C) at y=φ(x)−b must lie in x−(the complement of A+B_b). If d≤0, the complement is empty, contradicting nonemptiness of that short fiber. Otherwise this forces that fiber into an interval of at most d consecutive g-points, and by the width lemma W(C,y)≤d−1.

If e+κ≥1, the certificate gives W(C,y)≥r−5≥d, a contradiction. If e+κ=0, then e=κ=0, and all five B_b have size u: their total is at least n1+1=5u and none exceeds u. We are free to choose b so that y is a short fiber with W(C,y)≥r−4=d, which again contradicts the width lemma. This completes r≥4 and hence t=2. ∎

## 4. Consequences and remaining obligations

Combined with the pinned Critic theorem, a hypothetical nonbasis must have at least three large-length directions, must violate E_act+16≥4t+r, and still satisfies the longest-line and protected-excess reductions. The previously conditional A82 t=2 result is subsumed. This does not resolve the low-excess multi-direction cases. The new width certificate is reusable in cases where a large-direction interval has a small complement after summing other kernel fibers, including potential t>=3 extensions. The proof has not received independent persistent-identity review, and no new original solution count or novelty claim is made.
