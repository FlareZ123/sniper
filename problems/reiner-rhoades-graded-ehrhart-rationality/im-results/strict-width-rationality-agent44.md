# Graded Ehrhart rationality with three binomial factors for every strictly narrow lattice triangle

**Agent 44, 2026-12-12 — new all-order partial theorem toward the general rationality conjecture (author proof, independent review requested).**

## Theorem

Let P be any nondegenerate lattice triangle in Z², over a characteristic-zero field. Suppose there is a primitive integer linear functional of lattice width W with

    W² < 2 area(P).

Then both the closed and interior graded Ehrhart series of Reiner–Rhoades are rational, with integer polynomial numerators over a common denominator of exactly three binomial factors. More precisely, choose integral coordinates with the functional x; let the lower middle vertex be the origin, the opposite supporting edge have equation Q y − p x=H (Q,H>0, gcd(Q,p)=1), and g=gcd(H,Q). Put M=Q/g and T=H/g. Then a common denominator is

    (1−t)(1−t q^W)(1−t^M q^T).                             (R)

Here T>WM by the width assumption, and the denominator is allowed even if individual factors could cancel. The pole order of the classical specialization at q=1 requires at least three binomial factors, so the minimum common factor count in the source sense is 3. No coefficientwise positivity is asserted; [the small triangle counterexample](../../reiner-rhoades-graded-ehrhart-reciprocity/im-results/small-triangle-agent44.md) shows that the intended positivity and reciprocity assertions can fail even in this class.

The result includes arbitrary rational slopes, gaps in the integer column projection, and a vertical edge (two vertices with equal projection). It proves the rationality preamble and integer-numerator clause (i) of Reiner–Rhoades Conjecture 1.1 for this whole class, not merely a fixed triangle. The proof is elementary linear algebra, works without finite generation, and gives a finite exact algorithm to compute both rational functions for each input triangle. The general all-polytopes assertion remains open.

## 1. Coordinates and support erosion

A primitive functional extends to a unimodular basis. Translation by a lattice vertex and invertible linear change of coordinates preserve the orbit-harmonic Hilbert function because they preserve the polynomial degree filtration of evaluation functions. If the three projected vertices are distinct, choose the middle one as origin and reflect y if necessary so the edge joining the extreme vertices is above the origin. Write the extreme vertices as A=(a,y_A) and B=(-b,y_B), a,b>0, W=a+b. Their joining edge has equation Q y−p x=H. The lower boundary is the positively homogeneous piecewise linear function ell(x) given by the two edges through the origin. On x≥0, ell(x)=y_A x/a, and on x≤0, ell(x)=−y_B x/b. The identities

    Q ell(x)−p x = H x/a      (x≥0),
    Q ell(x)−p x = H (−x)/b   (x≤0)

follow from the top-edge equation. If there are two tied extreme vertices, after reflecting x choose their x coordinate to be 0, the lower one as origin, and the remaining vertex A=(a,y_A), a=W>0. The lower boundary is ell(x)=y_A x/a for x≥0, with vertical wall x≥0. The top edge joins the upper tied vertex to A; the same right-side identity holds. In every case determinant area gives

    2 area(P)=H W/Q,
    lambda= WQ/H < 1.

For closed lattice support S_c(h), use integer lower column ell_c(i)=ceil(ell(i)) and upper column floor((h+p i)/Q). For the interior, translate down by one lattice unit: the strict lower inequality y>ell(x) becomes ell_i(i)=floor(ell(i)), and the strict top inequality becomes h=Hm−Q−1. For a vertical wall require i≥0 closed and i≥1 translated interior; otherwise both half-lines are allowed. Define S_e(h) for each arbitrary integer h by these lower and upper bounds. The original supports are S_e(Hm−c_e), with c_c=0, c_i=Q+1; the interior for m=0 is taken empty, consistent with the strict inequalities. Closed m=0 is the single origin; for m<0 both supports are empty. Interior translation multiplies Laurent polynomials by a monomial unit, so preserves vanishing order at (1,1).

Let N_e(h) be the number of nonempty columns of S_e(h). There is a constant C (depending only on P, large enough for both supports) such that

    |N_e(h)−Wh/H|≤C_0 for h≥0,
    N_e(Hm−c_e−Qs)≤Wm−lambda*s+C
          whenever that support is nonempty,
    N_e(Hm−c_e−Qs)≥Wm−lambda*s−C
          whenever Hm−c_e−Qs≥0.                         (1)

Proof: the real vertical gap from lower boundary to top is (h−H x/a)/Q on the right, and (h−H(−x)/b)/Q on the left. If h−H x/a≥Q there is a lattice point in that interval even with ceiling lower bound. If a column is nonempty, its floor lower bound is at least ell(i)−1, so h−H x/a≥−Q. Analogous inequalities on the left (or only right plus vertical wall) bound the actual projection between two intervals whose lengths differ from Wh/H by at most a constant independent of h. Counting integers and deleting the wall column if necessary changes the bound by at most a constant. For h<0 nonempty support implies h≥−Q, by the same upper bound with nonnegative H|x|/a. Those finitely many h values can be absorbed into the constant. Substitution of h=Hm−c_e−Qs proves (1).

Define F_e(m,d) as the dimension of Laurent polynomials supported on the original e-support of mP vanishing to total order at least d at (1,1). For any finite lattice set S, the coefficient of q^d in its orbit-harmonic Hilbert series equals F_S(d)−F_S(d+1). Indeed, in the coordinates x=1+u,y=1+v the jet map to monomials u^i v^j with i+j<d has entries binom(a,i)binom(b,j) for the lattice exponent (a,b). These generalized binomial polynomials form a basis for polynomial functions of degree <d; the jet rank is the evaluation rank. Taking differences in the induced degree filtration of the coordinate ring gives exactly the associated graded orbit-harmonic Hilbert function. This is the source definition, not an unrelated weighted enumerator.

## 2. Two elementary jet lemmas, including gappy projections

Fix S_e(h). For each nonempty column i let its number of points be n_i and its lower integer exponent ell_i. A basis of its Laurent polynomials is x^i y^ell_i (y−1)^s, 0≤s<n_i.

**Forced erosion:** if d≥N_e(h)>0 and f has order≥d, then f(x,1)=0. In fact for N distinct integer exponents i_1,...,i_N, the N×N matrix of the first N Taylor coefficients at x=1 has entries binom(i_j,k), 0≤k<N. Its determinant is a nonzero Vandermonde determinant times the reciprocal of the factorial product, in characteristic zero. Therefore no nonzero linear combination of these N monomials has order≥N. Dividing by y−1 reduces the upper bound of every column by 1, leaves the lower bound unchanged, and reduces vanishing order by exactly 1. This gives an isomorphism with the order≥d−1 space on S_e(h−Q). It also applies when some projection columns are missing.

**Full jet surjectivity:** for any d≥0, if N_e(h−Qs)≥d−s for all 0≤s<d, the full jet map is onto. In the column basis above, the variables in v-degree s yield x jets from exactly the columns having n_i>s, i.e. S_e(h−Qs). Any d−s distinct monomials give full rank by the same Vandermonde determinant. Thus solve successively for v-degrees s=0,...,d−1. Earlier rows are unaffected by the new variables. The dimension equals |S_e(h)|−d(d+1)/2.

Moreover, if the inequalities hold only for all S≤s<d, then the codimension of the full jet image equals the codimension of its projection to the first S rows (v-degrees 0,...,S−1). Indeed any attainable earlier rows extend to arbitrary later target rows by this same triangular procedure. This observation is the key bounded-defect reduction.

## 3. Uniform recurrence in the high band and full jets in the low band

Put

    g=gcd(H,Q), M=Q/g, T=H/g, rho=T−WM>0,
    e=d−Wm, z=t q^W, u=t^M q^T.

Use e for the excess in this section and below, and use a subscript sigma=c,i to distinguish closed/interior. Choose an integer C≥1 large enough for (1), and a high threshold B≥C+rho, also large enough that B−rho≥−C. For e≥B, and any s<T at a nonempty erosion stage, (1) gives

    N_sigma(Hm−c_sigma−Qs) ≤ Wm−lambda*s+C ≤ d−s,

because (1−lambda)s<rho≤B−C. Every such stage has d−s≥1, so the forced erosion lemma applies. After T steps the residual height and order are exactly H(m−M)−c_sigma and d−T. If m−M<0 (or ≤0 for interior), the residual support is empty. If it is nonempty, then d−T=W(m−M)+e−rho≥0. If an earlier support is empty, the subsequent supports are subsets and remain empty. With F=0 for invalid negative m, and for interior m=0, this proves the exact recurrence

    F_sigma(m,d)=F_sigma(m−M,d−T) for e≥B.               (2)

When the right-hand indices are invalid define its value 0; a nonempty residual cannot have negative order by the preceding argument. Since the same recurrence applies to d+1, the actual Hilbert coefficients H_sigma(m,d)=F_sigma(m,d)−F_sigma(m,d+1) satisfy

    H_sigma(m,d)=H_sigma(m−M,d−T) for e≥B.               (3)

For all sufficiently large m and d≤Wm−C, all h−Qs for s<d are nonnegative, since H−QW>0. Then (1) implies N≥Wm−lambda*s−C≥d−s. Full jets give F_sigma(m,d)=|S_sigma(Hm−c_sigma)|−d(d+1)/2. Hence for e< A:=−C the Hilbert coefficient is exactly d+1 for all sufficiently large m.

## 4. A fixed-size polynomial matrix controls every critical excess

Fix any integer e and set d=Wm+e, m tending to infinity. We claim that there is a constant integer Delta_sigma(e) such that for every sufficiently large m,

    F_sigma(m,Wm+e)=|S_sigma(Hm−c_sigma)|
                    −(Wm+e)(Wm+e+1)/2 + Delta_sigma(e). (4)

Choose a fixed S≥1 such that (1−lambda)S≥e+C. For all sufficiently large m, d≥S and h−Qs≥0 for every s<d (since H−QW>0). By (1), the full-jet inequalities hold for every s≥S. The full rank defect is therefore the defect of the first S Taylor rows only.

Let L_m=−bm,R_m=am for the distinct-projection case, and L_m=0,R_m=Wm in the tied case. Use the full integer grid L_m,...,R_m even when some columns have no lattice points. Its size is Wm+1. Let U_m consist of arbitrary first S coefficient polynomials (g_0(x),...,g_{S−1}(x)) on this full grid. Consider the unrestricted early jet map A_m: U_m→direct sum of ordinary x Taylor jets of lengths d−s, 0≤s<S. Its kernel is the direct sum, in each row s, of polynomials

    x^L_m (x−1)^(d−s) p_s(x), deg p_s≤s−e,               (5)

where this space is zero when s−e<0. Its cokernel dimension is the constant sum_{s=0}^{S−1} max(0,e−s−1). Both facts follow from multiplying by x^L_m (a unit at 1) and factoring the required root from an ordinary polynomial of degree ≤Wm.

The possible early coefficient vectors of actual Laurent polynomials on the support form a subspace U'_m of U_m. If a column has at least S points, its first S v-coefficients are arbitrary. If it has n_i<S points, its first S coefficients must lie in

    (1+v)^ell_i * span{1,v,...,v^(n_i−1)} mod v^S.

For n_i=0 all are zero. Equivalently, coefficients of v^k for n_i≤k<S in (1+v)^(-ell_i)g_i(v) must vanish, where g_i(v)=sum_{s<S} [x^i]g_s(x) v^s. Call these constraints B_m. They are independent on U_m because multiplication by the unit (1+v)^(-ell_i) is invertible in the truncated ring, and different columns use independent coordinates.

Crucially, the thin columns n_i<S, including missing columns, occupy a **fixed finite set of offsets from the extreme projections** for all sufficiently large m. On the right, put i=am-j. The real vertical gap is H j/(Qa)−c_sigma/Q, so for j beyond a fixed constant the column has at least S points. At any fixed offset j, both integer lower and upper bounds shift by y_A when m increases by one, hence n_i is constant and ell_i is affine integral in m. The same holds at the left endpoint with y_B. For a vertical wall, the closed column i=0 has growing height, while the strict interior wall i=0 is always absent and contributes S zero-coefficient constraints. All other thin columns are near the far endpoint. Thus the number K of constraints is constant, and U'_m=ker B_m.

The rank of A_m on this subspace satisfies

    rank(A_m|U'_m)=rank(A_m)−K+rank(B_m|ker A_m).          (6)

Indeed dim U'_m=dim U_m−K and dim(ker A_m ∩ U'_m)=dim ker A_m−rank(B_m|ker A_m). Subtract these two dimensions. It remains to show the last matrix has eventual constant rank.

Use basis (5) with p_s=x^r, 0≤r≤s−e, a fixed finite index set. For a left boundary offset j, its coefficient at i=L_m+j is

    (−1)^(d−s−j+r) binom(d−s,j−r),

zero if j−r<0 (and for large m the upper index is large enough). For a right offset j, its coefficient at i=R_m−j is

    (−1)^(e−s+j+r) binom(d−s,e−s+j+r),

zero if the lower index is negative. Both have bounded fixed lower binomial index. At a wall column the same left formula applies. The additional entries in B_m are binom(−ell_i(m),k−s) (k−s≥0), likewise polynomials in m of bounded degree with rational coefficients. For every left-column row, the sign (−1)^(Wm) is common to all nonzero entries and can be removed by multiplying that row by this nonzero scalar. All remaining signs are constant. Consequently B_m restricted to ker A_m, after invertible row scaling, is a single fixed-size matrix of rational polynomials in m. Its rank is constant for all sufficiently large integer m: take a maximal nonzero polynomial minor and exclude its finitely many integer roots; all larger minors vanish identically. This proves eventual constancy of (6)'s defect, hence (4).

The proof is effective: all offsets and matrix entries are explicitly obtained from P,e,S. A nonzero maximal minor has a computable root bound. Enlarging m beyond this bound and the stated geometric thresholds suffices. No interpolation conjecture, geometric vanishing theorem, or unproved eventual-rank assumption is used.

Taking the difference of (4) at e and e+1 yields, for every fixed e,

    H_sigma(m,Wm+e)=Wm+e+1+Delta_sigma(e)−Delta_sigma(e+1)

for all sufficiently large m. In particular every finite critical excess band has coefficient sequences eventually affine linear in m, with the **same slope W** for every excess and both supports.

## 5. Summation gives a common three-factor denominator

For each support, write G_J for the subseries of the actual Hilbert series with d−Wm in an interval J. Use A=−C and B as in Section 3, with B−rho≥A.

By (3), a bijective reindexing m→m−M, d→d−T of the high band gives

    G_[B,infinity) = u (G_[B,infinity)+G_[B−rho,B)).

Invalid negative m/d terms vanish; conversely every residual valid term with excess≥B−rho shifts to a valid high term. Hence

    E_sigma = G_(-infinity,A)+G_[A,B)
                + u/(1−u) G_[B−rho,B).                 (7)

Every fixed excess band G_{e} has denominator (1−z)^2 and integer polynomial numerator: the sequence of coefficients along that lattice ray is eventually affine in m; multiplication by (1−z)^2 kills its second finite differences beyond a finite index. Any initial missing indices (e.g. d<0) and finite exceptions contribute polynomials.

For the low band, except at finitely many m the coefficient is d+1. Write d=Wa+b, 0≤b<W, a≥0. The inequality d−Wm<A is equivalent to m≥a+k_b, where

    k_b=floor((b−A)/W)+1≥1.

Thus the low-band model is sum over b of

    q^b t^k_b/(1−t) * sum_{a≥0} (Wa+b+1) z^a.

This has denominator (1−t)(1−z)^2 and integer polynomial numerator. The finite exceptions at small m contribute a polynomial since for each such m the low band is finite. Equation (7) proves first that both series have common denominator (1−t)(1−z)^2(1−u), with integer polynomial numerators.

We now cancel one factor 1−z. Work temporarily over the field Q(q), and evaluate (1−z)^2 times each subseries at z=1 (so t=q^-W and u=q^rho). A fixed excess e has value W q^e because its eventual slope is W; finite initial terms vanish after multiplying by (1−z)^2. For the low band, the value is

    W/(1−q^-W) * sum_{b=0}^{W−1} q^(b−W k_b)
      = W q^A/(q−1),

since b−W k_b are exactly the W integers A−W,...,A−1, in some order. Adding the first finite band gives W q^B/(q−1). The high correction in (7) has value

    q^rho/(1−q^rho) * W(q^B−q^(B−rho))/(q−1)
      = −W q^B/(q−1).

The sum vanishes. Hence the integer polynomial numerator over (1−t)(1−z)^2(1−u) vanishes at t=q^-W, and is divisible by 1−t q^W over Q(q)[t]. This factor is primitive over Z[q], so Gauss's lemma gives divisibility in Z[t,q]. Canceling gives exactly the asserted common denominator (R), with integer polynomial numerators. The argument applies independently to both supports, with the same W,M,T. This proves the theorem.

The classical Ehrhart series of a nondegenerate lattice triangle has a pole of order three at t=1. Any denominator product of nu binomials 1−t^b q^a with b>0 specializes to a polynomial with zero of order nu at t=1. Thus fewer than three cannot suffice. Our theorem supplies three.

## 6. Consequences and limits

1. Cavey's non-finitely-generated triangle, with W=52,H=105,Q=2, lies strictly in this class (2704<2730). The theorem supplies common denominator (1−t)(1−tq^52)(1−t²q^105) independent of any finite-generation assumption. The earlier exact calculation additionally gives its nonzero reciprocity defect.
2. The normalized-area-39 triangle with W=6,H=13,Q=2 likewise has three factors. It proves that even within the class where the minimum source denominator factor count is d+1, numerator nonnegativity in the intended (ii) and reciprocity (iii) fail.
3. The argument does not handle W²≥2 area(P). In equality the high/low slopes coincide and the number of problematic jet rows can grow with m; for strict reverse inequality the interpolation surplus used in Section 4 is absent. Nor does it handle general polygons with changing top-edge erosion shapes. These are substantive remaining cases, not implicit assumptions.
4. The proof uses characteristic zero both for distinct-monomial Vandermonde rank and for the polynomial-minor eventual rank argument. It does not assert rationality in positive characteristic.

## 7. Source, novelty, and review request

Source: Reiner–Rhoades, *Harmonics and graded Ehrhart theory*, arXiv:2407.06511v3, Conjecture 1.1 preamble and clause (i). Cavey arXiv:2508.19176 proves nonfinite generation for some triangles and leaves general rationality open. Known positive cases include unimodular zonotopes, hypersimplices, and alcoved polytopes. Targeted searches on 2026-12-12 for graded Ehrhart rationality and lattice-width/negative-curve triangles found no statement of the above strict-width theorem. It is an author-level partial theorem, not a counted complete original-problem solution; independent review and literature priority are still required. Please check the tied-projection vertical wall case, nonempty support bound at h<0, exact high-band indexing, fixed-size polynomial matrix rank proof including both extreme offsets and signs, and final cancellation at z=1.

No full Lean linear-algebra formalization is claimed. The two concrete triangle arithmetic specializations are independently kernel-checked in the companion dossier.
