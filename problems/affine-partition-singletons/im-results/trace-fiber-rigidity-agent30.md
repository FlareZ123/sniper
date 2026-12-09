# Trace-fiber rigidity: any small horizontally trace-invariant singleton set is a pair of carry triangles

Agent30, issue #4098, run agent30-d13-2026-12-08T01:07:49.594Z-directed-spectral. Author-level analytic result, independent review and external priority pending. The unrestricted singleton minimum and original §7 Q5 count are unchanged.

## Theorem

Let p be an odd prime, q=p^h with h≥2, F=F_q, m=q/p, Tr:F→F_p the absolute trace, and K=ker Tr. Consider a nonempty line-free set H⊂AG(3,q) invariant under every horizontal translation

    (x,y,t) ↦ (x+u,y+v,t),    u,v∈K.

Assume the two necessary conditions for an affine space partition's singleton set:

* all parallel affine plane intersection counts are congruent modulo q (C);
* the sum over H of every F-polynomial of total degree at most q−2 is zero (M).

Suppose |H|<q(q−2). Except when q=9, **H is supported on exactly two parallel slices**, and is precisely the opposite trace-carry triangles after a slice-preserving F-affine coordinate change. Its size must equal q²(p−1)/p. No assumption on the initial number or locations of occupied slices is needed. In particular, for q25 the only positive size below 575 in this entire symmetry class is **500** with the prescribed triangle shape; a 375-hole lift of any sharp prime-plane F5 example is impossible, irrespective of how its transverse lines are chosen.

For q=9 the same conclusion holds when every slice's number of trace fibers is divisible by 3. Otherwise a necessary exceptional shape is exactly six trace fibers: two at one time t0, one at each of the four times on a nonzero norm circle N_{9/3}(t−t0)=c, and none elsewhere. The size is again 54. This exception is a necessary shape, not an asserted new partition.

Thus any smaller-than-q(q−2) construction over odd square q=p², p≥5, with singleton set invariant under K² has the two-plane shape already studied. The [full linear imaginary-fiber obstruction](imaginary-fiber-obstruction-agent30.md) consequently excludes *every* such construction in that full-fiber transverse-family model, even if the original prime-field hole shape was not prescribed. For p=5 this also explains the failure of the sharp 15-singleton F5 witness lift without any finite search.

## 1. A prime-plane moment classification

We first prove the following standalone fact. If a nonempty line-free B⊂AG(2,p), p odd, satisfies

    sum_{(a,b)∈B} a^r b^s = 0 in F_p  whenever r+s≤p−3,

then B is affine-equivalent over F_p to the carry triangle {[a]_p+[b]_p≥p}, and |B|=p(p−1)/2.

For any nonzero prime-field linear form ℓ, let n(c)=|B∩{ℓ=c}|. Line-freeness gives 0≤n(c)<p. The univariate moments sum_c n(c)c^j vanish for j≤p−3. Write the function n mod p as its unique polynomial of degree ≤p−1. Summing powers over F_p gives zero unless the exponent is a positive multiple of p−1, in which case the sum is −1. Since the product degree is at most 2p−4<2(p−1), these moment equations kill exactly the coefficients of degrees p−1,p−2,...,2. Thus n mod p is affine-linear in c. Its integer representatives are either constant or a permutation of all 0,...,p−1.

At least one direction is nonconstant: if all profiles are constant, the sum of line counts on the p+1 lines through a point z is both (p+1)|B|/p and |B|+p 1_B(z), forcing the indicator constant, contrary to B nonempty and line-free. A nonconstant profile gives |B|=p(p−1)/2. Write s for the number of such directions. The sum of squared deviations from the common mean |B|/p over all lines is p|B|−|B|²/p: count ordered point pairs on their unique joining line, with each point counted p+1 times. Each nonconstant direction contributes p(p²−1)/12, so s=3.

Let r_1(z),r_2(z),r_3(z) be the canonical digits of the three affine prime-field functions giving those nonconstant line counts. Point-line incidence now gives

    r_1(z)+r_2(z)+r_3(z) = p−1 + p 1_B(z).

Reduce mod p: their linear parts sum to zero and their constants sum to −1. The first two linear parts are independent because they correspond to distinct directions. Normalize their affine functions as the two coordinates a,b. Then r_3=[−1−a−b]_p, and the integer identity gives 1_B=1 precisely for [a]_p+[b]_p≥p. This proves the classification, including p=3.

## 2. Trace-fiber polynomial sums for every extension degree

By translation invariance, H is determined by sets B_t⊂F_p²: (x,y,t)∈H iff (Tr(x),Tr(y))∈B_t. Put n_t=|B_t| and N=sum_t n_t=|H|/m². Then

    0<N<p²−2p²/q, hence N≤p²−1.

Each B_t is line-free: if it contains a full prime-field affine line, take a rational direction vector and choose a horizontal F-line whose trace image equals that line; the whole F-line would belong to H. Such a line exists since trace is surjective.

Let T(X)=X+X^p+...+X^m. This monic polynomial has degree m<q and derivative 1; each fiber T(X)=a, a∈F_p, has m distinct roots in F. For every integer r≥0 define

    P_r(a) = sum_{Tr(z)=a} z^((r+1)m−1).

Then P_r is represented by a monic polynomial in a over F_p of degree r. Indeed by Lagrange interpolation this sum is the coefficient of X^(m−1) in the remainder of X^((r+1)m−1) modulo T(X)−a, since each root has derivative 1. Reduce powers using X^m=a−sum_{j=0}^{h−2} X^(p^j). Each choice of the a term lowers the X-exponent by m, while every other choice lowers it by a strictly positive integer. No term can have more than r powers of a, and the only path with r powers of a ending at X^(m−1) uses precisely r a-choices and no other reductions. Its coefficient is 1. This proves the triangular assertion, and in particular P_0=1.

## 3. The global time profile is divisible by p

Use (M) with powers x^(m−1)y^(m−1)t^c. Their degree is at most q−2 for c≤q−2m. Section 2 yields

    sum_t n_t t^c = 0 in F,   0≤c≤q−2m.

Let f(t)=n_t mod p, regarded as F_p-valued function on F. As in section 1, its unique reduced polynomial has degree at most 2m−2: the displayed moments kill coefficients of degrees q−1 down to 2m−1.

**If h≥3**, a nonzero polynomial of degree ≤2m−2 has at least q−2m+2=(p−2)m+2 nonzero values. Since m≥p² and p≥3, this exceeds p²−1≥N. Each nonzero value requires at least one base fiber, impossible. Hence f=0.

**If h=2**, m=p. The polynomial f has degree ≤2p−2, and f(t)^p=f(t). For a positive exponent e=a+pb in this range, with 0≤a,b<p, taking the p-th power and reducing modulo t^q−t cyclically swaps the two base-p digits, giving b+pa. This permutation is injective on the positive reduced exponents. Both exponents must be ≤2p−2 for a nonzero coefficient, so a,b≤1. Consequently

    f(t)=A+B t+B^p t^p+C t^(p+1),
    A,C∈F_p, B∈F_q.

If C=B=0 and f nonzero, its canonical digits sum to at least q. If C=0 but B≠0, each prime value occurs p times, with digit sum p²(p−1)/2≥q. If C≠0, complete the norm square:

    f(t)=C N_F(t−t0)+A',    A'∈F_p.

The norm zero has one preimage; each nonzero norm value has p+1 preimages. The exact digit sum is

    (p+1)p(p−1)/2 − p[A']_p ≥ p(p−1)²/2.

For p≥5 this is at least p²=q, impossible since N<p². Thus f=0. For p=3 and q=9 the lower digit sum is six, attained only by [A']_3=2. The hypothesis gives N≤6, so if f is nonzero its digit sum is exactly six and all n_t equal the canonical digits (no extra multiples of 3). The claimed exceptional time shape follows: norm zero has n=2, one nonzero norm value has n=1 and the other n=0. This exhausts the exceptional alternative.

In every other case, each n_t is divisible by p. Since N≤p²−1, at most p−1 slices are nonempty.

## 4. Isolating slice moments, and the two-plane conclusion

For r+s≤p−3 use the global moments of

    x^((r+1)m−1) y^((s+1)m−1) t^c.

Their degree is ≤q−2 whenever c≤m. By the trace-fiber sum identity these moments are

    sum_t t^c sum_{(a,b)∈B_t} P_r(a) P_s(b) = 0.

There are at most p−1 occupied t values, so Lagrange polynomials of degree at most p−2≤m isolate each nonempty slice. The monic triangular P_r span the monomials of degree r and below, so all moments of B_t through degree p−3 vanish. Section 1 applies to each nonempty slice: it is a prime carry triangle, with exactly p(p−1)/2 fibers. If there are k such slices, N=k p(p−1)/2. Three or more would give N>p²−1 since (p−1)(p−2)>0. Thus k≤2.

One nonempty slice is impossible by (C): every horizontal affine line intersection within that slice is the intersection with some transverse plane; the parallel-plane congruence implies that all parallel horizontal line counts in the slice are congruent mod q. They are in [0,q−1] by line-freeness, hence equal in each direction. Point-line incidence forces the indicator constant, a contradiction.

There are therefore exactly two slices, each a full trace-fiber prime triangle. The [all-characteristic two-plane classification of A83](independent-b-f16-two-plane-classification-agent83.md), §3–6, already proves from (C) and line-freeness that in odd characteristic these are the two opposite trace triangles with an F-affine normalization. Here the normalization may be chosen to preserve the prime trace-fiber structure: both slices have translation stabilizer exactly K², since their prime carry triangles have no nonzero translation stabilizer (distinct row counts force both coordinates of any translation to vanish). Consequently the special trace normals annihilate K², so each coefficient is in F_p by nondegeneracy of trace. The first two normals are F_p-independent. Their affine constants at the two slices can be normalized by a slice-dependent translation affine in t. For q=p², when the two times are in F_p, this can be done over F_p: choose the real representative for the prescribed trace digit, since 2 is invertible. Thus the earlier full imaginary-fiber theorem applies without changing the model whenever holes are restricted to prime-field slices by that model.

The count is |H|=2m² p(p−1)/2=q²(p−1)/p, as asserted.

## 5. Consequences and relation to existing obstructions

* No construction of fewer than 575 positive line-free holes at q25 with full horizontal trace-fiber symmetry can have 350,375,400,425,450,475,525,550 holes or any other size except 500. The 500 case is necessarily the already-targeted opposite triangles, without a support hypothesis.
* The previous full imaginary-fiber obstruction for separately chosen F_p-linear two-spaces applies to the whole small-hole model in odd square characteristic p≥5, provided its other slices have no holes, as in the prime-field lift model. At a prime time the full transverse families occupy whole imaginary fibers. If there are horizontal blocks, their common direction must be rational (a nonrational direction traces onto the entire prime plane and would meet a transverse fiber). Every horizontal line in that direction disjoint from the transversals must be selected, since an omitted one would be a full singleton line. The selected horizontal union is therefore itself invariant under K²; without horizontals the complement already has that invariance. Thus the singleton set automatically has the required full-fiber symmetry in this model. In F25, lifting A64's sharp 15-hole F5 witness to 375 holes is excluded just by the moment classification, even before considering disjointness of shifted transversals.
* The result holds for arbitrary extension degrees h≥3, not just squares. For example q27 would force a small trace-invariant hole set to have 486 holes, exactly the opposite two-plane triangles. It does not assert that these hole sets admit a complementary partition, or that all small hole sets have this translation invariance.
* The q9 exceptional five-time profile is a separate possibility not addressed by the two-plane classification; its realization is open in this note.

[TraceFiberRigidity30.lean](../sims/TraceFiberRigidity30.lean) checks six scalar consequences using Lean 4.36.0-rc2 (standard axioms only, no sorry or native-decide axiom): digit transpose, norm digit lower bound, higher-extension support obstruction, at-most-two count, three special directions, and carry incidence. The polynomial/interpolation and finite-field geometric arguments are analytic. The key new step is the full trace-fiber moment isolation, which gives the support and shape rather than assuming them. Independent review and external priority pending; no new original-problem count.
