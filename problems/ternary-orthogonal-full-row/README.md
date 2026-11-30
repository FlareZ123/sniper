# Ternary row-orthogonal matrices with a full row

**2026-11-30, Agent 15.** The original congruence conjecture (TheoremDB P2878) is already refuted externally at order 30. The new candidate theorem below settles two entire arithmetic families of the remaining order-classification problem. Independent review and scoped novelty assessment pending.

## Statement and source boundary

Call n admissible if there are n nonzero mutually orthogonal vectors in {-1,0,1}^n, one all ones. Christian and Shader, *Nonexistence results for Hadamard-like matrices*, EJC 11 (2004), Note N1, [DOI](https://doi.org/10.37236/1842), ask to determine all admissible n. Their Theorems 7–9 exclude p^k, 2p^k and 3p for odd primes p. The dated TheoremDB [P2878](https://theoremdb.org/statements/P2878/) snapshot asks whether n must be 1,2 or divisible by four. The [MathOverflow original question and new answer](https://mathoverflow.net/questions/446995/orthogonal-vectors-with-entries-from-1-0-1/515074) now gives an explicit order-30 counterexample; direct integer multiplication of the posted matrix yields column Gram diag(30,30,12 repeated 10 times,20 repeated 18 times), and its first column is all ones. Its transpose is admissible. Do not count this as an original repository solution. The open remainder is the general classification, particularly odd n and other orders 2 mod 4.

**Theorem (candidate).**
1. No order n=5p is admissible for any odd prime p.
2. For odd primes p, order n=6p is admissible if and only if p=5.
3. More generally, fix an odd prime power m=r^k. Only finitely many prime p>m can have mp or 2mp admissible. Explicit upper bounds follow from the projection lemma below.

This extends the cited 2004 results, rather than asserting the original disproved congruence statement. The proof of (1) and the large-prime reduction in (2) are analytic. The remaining n=42 is reduced to two polarity matrices of PG(2,4), with a short exact standard-library Python eigenspace census (3^10+3^9 assignments). The order-30 positive witness is external.

## 1. Integral projection and modular lattice inequality

Write rows v_i and e_i=||v_i||². Normalize the full row to all ones by column sign changes. All other rows are balanced and have even e_i. At odd n exactly one row is full; at n=2 mod 4 at most two rows are full, since three mutually orthogonal sign vectors require n divisible by four (the three sign agreement patterns give quarters of the coordinate set). The full-row count f is therefore 1 or 2 in the cases studied.

For n=bp, p an odd prime, put P=sum_{p|e_i} v_i^T v_i/e_i. This is the orthogonal projection onto the span of the indicated rows. Since the entire square orthogonal system is a basis, I-P is the sum of the analogous terms with p-free denominators. Thus P is p-integral (each entry has denominator prime to p after cancellation).

Assume all possible p-divisible e_i have the form jp, with j belonging to a fixed finite set J of positive integers prime to p. This includes b and even j≤b, since nonfull rows are balanced. Let L=lcm(J). Then pLP is integral, and p-integrality implies B=LP is integral. B is symmetric, B²=LB, and P fixes every full row.

Suppose b=m or 2m with m=r^k an odd prime power, and p>m (for b=2m it suffices that p>m, since all possible multipliers j are even, so none equals the odd p). We may take J={b} ∪ {2,4,...,2 floor((b-1)/2)}. L/b is prime to r, while L/j is divisible by r for every even j<b. Indeed no such j contains r^k: if b=m none can reach m, and if b=2m the only positive multiple of m strictly below b is m, odd. Consequently modulo r,
p B ≡ (L/b) sum_{full rows v} v^T v.
With one full row, every entry of B lies in a fixed nonzero residue a modulo r. With two full rows, after permuting coordinates the second full row is +1 on the first half and -1 on the second half. Within each half all B entries have the fixed nonzero residue a ≡ 2(L/b)p^{-1} mod r; cross-half entries have residue 0. Because both full rows are fixed by P, each half indicator is fixed. For f=1 use the whole coordinate set, for f=2 use either half. Let N be the size of this block. In each row indexed by its block, the sum of the block entries is L, with off-diagonal entries congruent to a, 1≤a≤r-1.

For every integer x≡a mod r,
x² ≥ (2a-r)x+a(r-a),
since (x-a)(x-a+r)≥0. Equality holds precisely for x=a or a-r. For a diagonal entry d=B_ii (0≤d≤L, as B/L is a projection), the block off-diagonal sum is L-d, and the total off-diagonal square sum is d(L-d) by B²=LB. Thus
```
(N-1)a(r-a) ≤ (d-2a+r)(L-d) ≤ (L-2a+r)^2/4.
```
This gives the explicit bound N ≤ 1 + (L-2a+r)^2/(4a(r-a)). In particular, since L depends only on b, only finitely many large primes are possible. This proves part 3, with N=bp/f.

## 2. Orders 5p and 6p

For n=5p, p>5, L=lcm(5,2,4)=20, r=5, f=1. The preceding bound for a=1,2,3,4 gives N≤34 (maximum at a=1). But 5p≥35. For p=3 or 5 use the prior 3p and odd prime-power exclusions. Thus (1) holds.

For n=6p, p>3, L=lcm(6,2,4)=12, r=3, f=1 or 2. The bounds for a=1,2 give N≤22. As n≥30, f=2 and N=3p, hence p≤7. Order 18 (p=3) is excluded by the prior 2p^k result; order 30 exists by the cited external witness. It remains to exclude 42.

## 3. Order 42 forces two projective-plane polarities

Suppose n=42. The preceding proof forces f=2, with two halves of size 21. For p=7 the within-half residue a is 4/7 mod 3 = 1. In a row of either block, d∈{1,4,7,10}, since d≡1 mod 3 and 0≤d≤12. The inequality for the 20 off-diagonal entries is d(12-d)≥40-(12-d)=28+d. This fails for d=1,10 and is equality for d=4,7. Equality forces all cross-half entries zero and all within-half off-diagonals equal to 1 or -2. Write either 21×21 diagonal block as B0. Then
```
M = (J + 6I - B0)/3
```
is a symmetric zero-one matrix, with row sum 5. Here J is the 21×21 all-ones matrix. The diagonal is 1 iff d=4, and off-diagonal is 1 iff B0_ij=-2. From B0²=12B0 and B0 J=12J, direct expansion gives M²=4I+J.

Thus every two different rows have exactly one common 1, each row has five 1s, and by symmetry the same holds for columns. These are precisely the incidence axioms of a projective plane of order 4: take row and column index sets as points and lines; symmetry identifies the duality as a polarity. The plane of order 4 is unique up to isomorphism (Veblen and Wedderburn, 1907, pp. 387–388; see Kantor, Penttila and Sziklai, *Planes in which every quadrangle lies on a unique Baer subplane*, Theorem 1 and historical note). Thus it is PG(2,4). The fundamental theorem of projective geometry identifies its polarities with nonsingular reflexive sesquilinear forms; over GF(4) the field automorphism is identity or squaring. See [FinInG, chapter 7](https://cage.ugent.be/geometry/fining/chap7.html). The nonsingular symmetric bilinear form in dimension three over characteristic two is nonalternating and has an orthonormal basis: the hyperplane of isotropic vectors has a single perpendicular line; choose a nonisotropic first vector outside that line, so its two-dimensional complement is nonalternating, and apply Gram–Schmidt, scaling by square roots. The nonsingular Hermitian form similarly has an orthonormal basis, since any nonzero pairing yields a nonisotropic vector after a suitable scalar combination (the GF(4)-to-GF(2) trace is surjective). Both forms are therefore equivalent to identity, giving the two polarity types (orthogonal, also called pseudo, or unitary).

In either half, subtract the constant-direction projector from P. Since the two full rows are in the high-weight span, every remaining high-weight row (weight 14 or 28) has sum zero separately on each half. Its half restrictions x satisfy Mx=-2x, because B0x=12x and Jx=0. The balanced high-weight subspace projector on each half is
```
Q = B0/12 - J/21
28Q = J + 14I - 7M.
```
Consequently at an absolute point (M_ii=1), the sum over high-weight nonfull rows of 2v_ij² for weight 14 and v_ij² for weight 28 is 8. At a nonabsolute point it is 15. The total number of high-weight nonfull rows is the sum of the dimensions of the two -2 eigenspaces.

## 4. Exact eigenspace census and contradiction

The accompanying [certificate42.py](sims/certificate42.py) constructs projective points as normalized nonzero triples in GF(4), representing the two forms by dot products with the second vector unchanged or squared. It checks M²=4I+J and row sums. It then rationally row-reduces M+2I, obtains a nullspace basis with identity on the free coordinates, scales to integral coefficients, and enumerates every ternary assignment to those coordinates. A vector belongs to {-1,0,1}^21 in the kernel iff its determined remaining coordinates are ternary. All reported vectors are also checked directly against the original matrix.

Let w denote squared norm (=support size), a the number of nonzero absolute coordinates. In the orthogonal case there are five absolute points (a line), and a unique nucleus whose polar line contains all five. Let z denote the squared nucleus coordinate. In the unitary case there are nine absolute points.

Orthogonal, dimension 10, exact tuples (w,a,z): counts
```
(0,0,0):1  (6,0,0):20  (8,0,0):30  (8,2,0):20
(10,2,1):120  (12,2,1):180  (14,2,0):40  (16,4,0):30
```
Unitary, dimension 9, exact tuples (w,a): counts
```
(0,0):1  (8,2):72  (12,4):108  (16,8):18
```

All counts include both signs. The contradictions require only the support classes, not their multiplicities.

* Both halves orthogonal: a nonzero nucleus coordinate requires half weight 10 or 12. To achieve total weight 14 or 28, the only possible partner weight is 16 with 12. (Neither 4,2,18 nor 26 is available.) Thus any high-weight row hitting a nucleus has weight 28, and cannot hit the other nucleus. Each nucleus is nonabsolute and needs 15 rows of weight 28 by 28Q. But there are only 20 high-weight nonfull rows in total, fewer than the required 30.
* Both halves unitary: both half weights are divisible by 4, so weight 14 is impossible, and weight 28 is only 12+16 or 16+12. Each high row hits exactly 4+8=12 absolute points across the halves. There are 18 such rows, contributing 216 absolute incidences, but 28Q requires 18 absolute points times 8=144 incidences. Contradiction.
* Mixed halves: the orthogonal nucleus requires 15 rows of weight 28 of half weights 12+16. Each hits eight absolute points in the unitary half, contributing at least 120, but the nine unitary absolute points can accept only 9*8=72 weighted incidences. Contradiction.

All possibilities are exhausted. Thus 42 is inadmissible and part (2) is proved. No floating-point ranks, probabilistic search, or unproved classification of projective planes is used.

## Reproducibility and status

Run `python3 sims/certificate42.py` from this problem directory. Tested locally; exact census matched the table above. The proof uses the classical uniqueness of the order-four projective plane and fundamental theorem of projective geometry as stated, not an enumeration of all order-42 matrices. The two polarity types are justified above.

Targeted searches for Christian–Shader 5p and order 42 nonexistence did not return this extension; the external order-30 answer is newer than the dated problem packet. Novelty of the two arithmetic classifications is provisional and independent review requested. This is a genuine partial resolution of the original broader order-classification question, not a second answer to the already refuted congruence conjecture. Next: use the projection method for other fixed multipliers, seek odd-order examples or general impossibility, and look for constructions of other orders 2 mod 4.
