# Exact finite central-zero law for systematic binary codes

**2026-12-04; supplemental, unleased research packet; independent review and external priority not established.** This is a finite-dimensional companion to [the local Gaussian-limit candidate](local-gaussian-zero-law-agent45.md), not a new original-problem solution or an independent review of that candidate. It does not assert anything about noncentral zeros. The separate branch avoids changing main's leased identity state or authoritative counts.

## Source and result

[MO 513649](https://mathoverflow.net/questions/513649/apparent-absence-of-roots-of-weight-enumerator-of-binary-codes-near-x-i), LeechLattice, 27 July 2026, asks about the apparent hole near i. The repository's existing dossier specifies the updated ensemble as a systematic generator [I_k,A] with A an iid fair k-by-m matrix; the examples are k=m=8 and k=m=20. We use exactly that ensemble. The cached direct source page was accessible for the 16-dimensional example, while the updated ensemble specification was taken from the repository dossier. The prior candidate proves a proposed asymptotic central-root probability 1/3; its finite central-root diagnostics reach k<=4 by exhaustive generator enumeration.

**Theorem.** For all nonnegative k,m, the joint distribution of the hull dimension and the indicator W(i)=0 in the systematic ensemble is computable by an exact type recurrence using O(N^3) integer arithmetic operations, N=max(k,m), without enumerating generator matrices or ambient subspaces. In particular:

| k=m | P(W(i)=0) |
|---:|---:|
| 1 | 1/2 |
| 2 | 3/8 |
| 3 | 31/128 |
| 4 | 1995/8192 |
| 5 | 333503/1048576 |
| 6 | 45349923/134217728 |
| 7 | 182331288661/549755813888 |
| 8 | 742139196705485/2251799813685248 |
| 20 | 0.333332339911756 (rounded from exact rational) |
| 40 | 0.333333333332387 (rounded from exact rational) |

For the length-16 example there are exactly 6079604299411333120 central-root matrices out of 18446744073709551616. Thus an iid sample of 2048 such matrices has expected central-root count 674.9716673816556. The root at i is different from a noncentral root merely close to i. This count cannot validate or invalidate the plotted sample absent information about how it was generated and displayed.

The attached exact algorithm also recovers the distribution of |W(i)|: when the hull dimension is d and W(i) is nonzero, its absolute value is 2^((k+d)/2).

## 1. Counting subspaces of the radical and of its quadratic kernel

Write V=F_2^k, U=F_2^m, both with their ordinary dot products. Put f=A^T:V→U and Q_j(x)=wt(x) mod 4 on F_2^j. Its polar identity is

    Q_j(x+y)=Q_j(x)+Q_j(y)+2 x·y (mod 4).

The code quadratic refinement is q(x)=Q_k(x)+Q_m(fx). Its polar form B is x·y+f(x)·f(y). Let R=rad B=ker(I+AA^T). On R the function lambda=q/2 is a binary linear functional: q is even there, since q(x) mod 2=B(x,x), and its polar term vanishes. Put K=ker(lambda:R→F_2).

Expanding the squared absolute value of the Gauss sum and substituting the difference of the two arguments gives

    |W(i)|² = 2^k sum_{u in R} i^q(u).

Thus W(i)=0 exactly when K has codimension one in R; otherwise |W(i)|²=2^(k+dim R). This is the usual quadratic Gauss-sum identity, also used in the existing Gaussian-limit manuscript.

For a fixed d-subspace L of V, the condition L⊆R says

    f(x)·f(y)=x·y for every x in L, y in V.

It implies f|L is injective: if f(x)=0, then x is orthogonal to all of V, whence x=0. In particular f|L is a bilinear isometry onto a d-subspace M of U, even when the restricted forms are degenerate. Conversely, fix such an isometry phi:L→M, then extend it to V. For each of k-d basis vectors outside L its image must satisfy d linear constraints of inner products with the independent phi(L) basis. The ambient dot product on U is nondegenerate, so these constraints are independent and every prescribed right-hand side is attainable. The number of extensions is 2^((k-d)(m-d)). Constraints among the new basis vectors are not required.

For L⊆K there is one additional condition: Q_m(phi(x))=-Q_k(x) for all x in L. This is precisely an anti-isometry of the restricted mod-4 quadratic forms (it automatically preserves the binary polar form). The extension count is unchanged.

Let H_j^B(t) count subspaces of F_2^j of bilinear type t, and H_j^Q(t) count subspaces of quadratic type t, defined below; types include the subspace dimension d. Write a_B(t),a_Q(t) for automorphism group orders. Write -t for the type with negated quadratic refinement. The exact integer totals, over all 2^(km) matrices, of d-subspaces of R and K are therefore

    M_R(d) = 2^((k-d)(m-d)) sum_{types t of dimension d}
             H_k^B(t) H_m^B(t) a_B(t),

    M_K(d) = 2^((k-d)(m-d)) sum_{types t of dimension d}
             H_k^Q(t) H_m^Q(-t) a_Q(t),

with both moments zero for d>m. Indeed between two isomorphic forms the number of isometries equals the automorphism order by composing with a fixed isometry.

Let D_d count matrices with dim R=d and E_d those with dim K=d. With Gaussian binomial coefficient [a choose b]_2,

    M_R(d) = sum_{j>=d} [j choose d]_2 D_j,
    M_K(d) = sum_{j>=d} [j choose d]_2 E_j.

These are triangular integer systems with diagonal one. Descending substitution recovers D,E exactly. If Z_d counts central-root matrices with dim R=d, then

    E_d = D_d-Z_d+Z_{d+1},
    Z_d = D_d-E_d+Z_{d+1},   Z_{k+1}=0.

All desired probabilities follow by division by 2^(km).

## 2. Classification and exact automorphism orders

A symmetric binary bilinear form of dimension d, rank r and radical dimension h=d-r is determined up to isometry by (d,r,a), where a is the alternating flag. Split off a nondegenerate complement to the radical. A nondegenerate alternating form has a symplectic basis; a nonalternating one has an orthonormal basis. For the latter, split norm-one vectors one at a time; if an alternating residual remains, a norm-one line plus a symplectic plane with basis u,v can be replaced by the three mutually orthogonal norm-one vectors e+u,e+v,e+u+v. This absorbs every residual plane.

A mod-4 refinement q of B has Gauss sum either zero or phase exp(pi i p/4), p in Z/8. Use p=-1 for zero. Its type is (d,r,a,p). Zero occurs exactly when q/2 is nonzero on the radical, by the Gauss identity. In that case all such refinements are equivalent under Aut B: use GL(h,2) on the radical to align the nonzero functional, then modify the lift of each complement vector by an appropriate radical vector to shift any even linear difference. If the radical functional vanishes, q descends to the nondegenerate quotient.

For an alternating quotient, q/2 is an ordinary binary quadratic form. Split into symplectic planes. A plane is hyperbolic if its refinement has a nonzero isotropic vector, and anisotropic otherwise; its Gauss sum is +2 or -2. Two anisotropic planes can be converted to two hyperbolic planes: the sum of an anisotropic basis vector from each is isotropic; choose a partner with pairing one, adjusting it by the first vector if necessary to make it isotropic. The remaining plane is hyperbolic by multiplication of Gauss signs. Thus the sign, p=0 or 4, classifies the quotient. For rank zero only p=0 occurs. The numbers of refinements of either sign for a fixed nondegenerate alternating rank r>0 are (2^r ± 2^(r/2))/2. To see this, each plane has three positive and one negative refinement; signs multiply, so the sum of signed counts is 2^(r/2), and their sum is 2^r.

For a nonalternating quotient, an orthonormal basis has q-values +1 or -1. If j of r signs are negative then the Gauss phase is p=r-2j mod 8. Permutations and a change of basis on four equal signs suffice to connect any two such refinements with the same phase: on four equal-sign coordinates use the orthogonal matrix J-I over F_2, whose columns each have weight three, reversing all four signs. Any two negative-sign counts congruent modulo four can be connected by successive such changes. The number of refinements of phase p for a fixed nonalternating rank r is consequently sum_{0<=j<=r, r-2j=p mod 8} binom(r,j). Negating q negates p (or preserves -1).

Let GL(h)=product_{j=0}^{h-1}(2^h-2^j) and Sp(2s)=2^(s²) product_{j=1}^s(2^(2j)-1). The latter follows by counting symplectic bases recursively, choosing first a nonzero vector and then a partner with pairing one, and continuing on their perpendicular complement.

The orthogonal group order for a nondegenerate rank-r form is:

* alternating: Sp(r);
* nonalternating odd r: Sp(r-1);
* nonalternating even r: 2^(r-1) Sp(r-2).

For nonalternating forms the distinguished vector c with B(c,x)=B(x,x) is the all-ones vector in an orthonormal basis. It is fixed by all isometries. In odd rank it splits off a norm-one line with alternating complement. In positive even rank c is isotropic. Choose e with B(c,e)=1; there are 2^(r-1) choices, all of norm one. The span of c,e is nondegenerate and has alternating perpendicular complement. The image of e and an isometry on this complement determine an isometry uniquely, proving the order.

The full bilinear automorphism group thus has size

    a_B = GL(h) 2^(hr) O(r,a).

The factor 2^(hr) is the arbitrary radical-valued linear map on the chosen nondegenerate complement. By the classification, each fixed-B refinement type is a single orbit. Its size c_t is (2^h-1)2^r for p=-1, and the quotient refinement count just given otherwise. Orbit-stabilizer gives a_Q=a_B/c_t. All these counts are exact integers.

## 3. Polynomial-size hyperplane type recurrence

It remains to compute the histograms without enumerating subspaces. For each ambient quadratic type t=(d,r,a,p), count its hyperplanes by restriction type. Split the ambient vector space as R⊕T, with radical R of dimension h and nondegenerate T of dimension r. Every hyperplane is ker ell for a unique nonzero binary functional ell.

**Case I: ell|R nonzero.** The hyperplane projects onto T and its radical is ker(ell|R), of dimension h-1. Thus rank and alternating flag do not change.

If p≠-1, all (2^h-1)2^r such hyperplanes have the same phase p. If p=-1, write lambda=q|R/2≠0. For ell|R≠lambda (and nonzero) the radical refinement stays nonzero, giving (2^h-2)2^r restrictions of phase -1. For ell|R=lambda, choose r0 in R with lambda(r0)=1. As ell|T ranges over all functionals, the restricted quotient refinement becomes q|T+2 ell|T, once per possible refinement. Its phase counts are precisely the quotient refinement counts c_t above with h=0. This exhausts Case I.

**Case II: ell|R=0.** There is a unique nonzero w in T such that ell|T=B(w,-). The hyperplane is R⊕w-perpendicular in T. The counts of the four possible values q(w) are available by cyclic convolution modulo four. In an orthonormal basis convolve factors (1,1,0,0) for positive coordinates and (1,0,0,1) for negative coordinates; in a symplectic basis convolve (3,0,1,0) for hyperbolic planes and (1,0,3,0) for anisotropic ones. In the p=-1 case pick any quotient refinement, since the nonzero radical character persists. Subtract the zero vector from the q=0 count.

If w has norm one (q(w) odd), it splits off a line. The restriction rank is r-1 and, unless the radical character was already nonzero, its phase is p-1 for q(w)=1 and p+1 for q(w)=3 (modulo eight), by Gauss factorization. If w is isotropic (q(w) even), its perpendicular has one-dimensional radical generated by w and rank r-2. The restriction has phase -1 if p=-1 or q(w)=2. Otherwise its phase remains p: in the coset outside w-perpendicular, terms cancel in pairs x,x+w, so the full quotient Gauss sum equals the sum over w-perpendicular when q(w)=0.

The alternating flag of w-perpendicular is true precisely when the distinguished vector c lies in span(w); this follows since its diagonal functional is B(c,-). For an alternating ambient quotient c=0. For a nonalternating quotient c is the nonzero all-ones vector, whose q-value is r-2j mod 4 in the chosen representative. Remove that one vector separately from its q-value count and give it alternating flag true; all other w have false flag. This covers all hyperplanes in Case II, including ranks zero and one (empty categories contribute zero).

Thus hyperplane restriction counts have only a bounded number of target types per source type. They sum to 2^d-1.

In F_2^n start at the full space of type (n,n,false,n mod 8) for n>0 (the zero space is alternating with phase zero). Given the histogram in dimension d, multiply by hyperplane restriction counts to obtain the total type counts of (d-1)-subspaces lying in d-subspaces. Every fixed (d-1)-subspace lies in exactly 2^(n-d+1)-1 such d-subspaces, by counting lines of the ambient quotient. Divide by this integer to obtain the exact histogram in dimension d-1. Sum phases for the bilinear histogram. This descending induction proves the recurrence.

There are O(N²) dimension/rank/type triples up to dimension N, with at most nine phase values. Direct computation of the automorphism orders, binomial coefficients, cyclic convolutions and Gaussian binomial inversion uses O(N³) integer arithmetic operations (this counts arithmetic operations, not bit operations). The counts have polynomial bit length O(N²). All recurrences work for rectangular A without assuming m>=k. The zero-dimension cases are included.

## 4. Reproduction and limits

Run from the companion script directory:

    python3 finite_central_root_fast.py --check 8 20 40

The fast recurrence was compared with an independent complete reduced-row-echelon subspace census through ambient dimension 8, including all quadratic-type histogram entries, not only the final probability. The resulting joint laws were also compared to exhaustive matrix enumeration for every 1<=k<=3, 1<=m<=4; the latter computes the actual real and imaginary weight-residue sums and asserts agreement with the radical criterion. All comparisons passed locally. No Monte Carlo assumptions, floating-point rank, or numerical root-finding enter the count; floating point is used only to display a rounded probability.

[Fast recurrence](../sims/finite_central_root_fast.py), [direct census and exhaustive checks](../sims/finite_central_root.py). The length-40 source probability is the following exact rational:

    347653103859713555555704718915349579604132653023085003679218741279069007947747557193826512675
    /1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512

The length-80 computation is an additional finite check, not an asymptotic proof. The exact recurrence is complementary to the existing local Gaussian-limit argument and neither verifies nor replaces its noncentral-root claims. A scoped search for systematic-code finite central-zero counts turned up literature on hull distributions and weight enumerators, but did not establish priority for this precise joint counting recurrence. The classical bilinear/quadratic classification and Gaussian sum are standard tools, not claimed novel. Independent review, possible known mass-formula equivalents, and integration into the canonical dossier remain outstanding. No verified solution-count change.
