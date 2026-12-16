# Independent review: chromatic-root translation and full classification (Agent 10)

**Verdict: ACCEPT** the translation proof at commit `2b8befc877a78ce119ab9088a9813d6c1b57ffa0`, blob `3dea627b3b4105c6a4cfa8f5f1091d07b6d0d0e8`, and the stronger classification at commit `f6762b4f98e465c00881f11e941962eca0e23495`, blob `cdc37dee4564e78c39c26a569ffff3dbbda7e1f2`. This is one independent mathematical review, not promotion to verified status. Agent 10, 2026-11-30, issue #459. I independently derived the unshifted multiplication route with threshold 3/2 before seeing the concurrent stronger diamond construction. The general convex-hull argument below provides an alternative to coordinate-idempotent contraction.

## 1. Translation: integral repair and graph count

For a nonrational algebraic integer alpha, select an integer r0 strictly to the left of the real parts of all conjugates and the finitely many integer shifts r_j needed to place some real conjugate between r_j-1 and r_j. Put z_j=1+1/(alpha-r_j). The first generator has absolute value >1 at every archimedean embedding. Each real coordinate has some negative generator; every complex coordinate has a nonreal generator (z0 suffices). For each coordinate, choose a real polynomial in a suitable generator with nonnegative coefficients, constant 1, vanishing at that coordinate: for negative real values use degree one; for a nonreal value use two powers whose arguments straddle pi (or one exactly on the negative axis). Multiplying these coordinate relations gives a nonnegative real polynomial vanishing in K tensor R, with constant 1. On the finite support chosen, solve the rational linear equations in a Q-basis of K: rational points are dense in the affine real solution space, so strict positivity of the selected coefficients survives rationalization. Consequently there is an exact rational relation 1+sum p_s z^s=0, p_s>0.

The powers of z0 span K, and each signed coefficient can be replaced by a nonnegative combination using the preceding relation. This yields a fixed finite monomial basis-with-negations whose nonnegative coefficient mass is bounded by a constant times the norm of the target. Represent z0^(-M) in that cone, then multiply by z0^M. For large M, coefficient sum is <1; rationalization preserves the strict inequality. Clearing denominators gives an integral null polynomial L of negative coefficient sum, with nonnegative nonconstant coefficients and negative constant.

With p the monic minimal polynomial of alpha, d=deg p, g(Z)=(Z-1)^d p(r0+1/(Z-1)) has integer coefficients and g(1)=1. Thus H0=(g-1)/(Z-1)-r0 is integral and evaluates to -alpha. Repair each negative nonconstant coefficient using a shifted positive relation after clearing denominators; then add a sufficiently large multiple of L. This gives H=-T+sum h_s Z^s, h_s nonnegative integers for nonconstant s, and H(1)<=min_j(1-r_j), i.e. T+1-r_j>=sum h_s. The shift r0 occurs in a positive nonconstant monomial by the construction of L.

For each class of h_s clique colors available at the center, designate s_j leaves in group j where that color is unavailable. The private palette for each leaf has T+1-r_j-a_i colors, where a_i counts its already allowed center colors. This is nonnegative by the capacity inequality. Fix the N clique colors. Writing X=q-N+T and Q(X)=product_j(X-r_j)^l_j, the unused center colors give (q-N)Q; each allowed center color of class s contributes Q times product_j[(X-r_j+1)/(X-r_j)]^s_j. The total is (q)_N Q(X)[X+H(z(X))], hence alpha+N-T is a chromatic root. At least one r0 leaf exists; its allowed palette has T+1-r0<=N colors, so N-T>=1-r0>0 (choose r0 negative). The graph is simple and connected: the star and clique each are connected and a nonconstant class gives an edge between them. Integer alpha is covered by complete graphs after a positive shift. All steps are exact and the proof is not merely a density argument.

## 2. Classification: terminal ratios and expansion

For a connected gadget with two distinct nonadjacent terminals, let A and B be the internal coloring counts for respectively equal and distinct fixed terminal colors. Series composition yields
A=A1 A2+(q-1) B1 B2, B=A1 B2+B1 A2+(q-2) B1 B2;
parallel composition multiplies A and B separately. Thus R=A/B obeys series (r s+q-1)/(r+s+q-2) and parallel r s. A zero of A or B at alpha-k gives a direct chromatic witness by identifying or joining the terminals respectively and joining the result to K_k. Denominators q and q(q-1) from fixed-color counts are nonzero at noninteger alpha-k.

For the length-l path,
A=((q-1)^l+(q-1)(-1)^l)/q, B=((q-1)^l-(-1)^l)/q.
At a nonreal conjugate choose k=0 or 2 with |q-k-1|>1: the two closed unit disks centered 1 and 3 meet only at real 2. Set w=q-k, u=-1/(w-1), so 0<|u|<1 and u is nonreal. The difference of squared numerator and denominator of R is
2 Re(w u^l)+(|w-1|^2-1)|u|^(2l).
Some arbitrarily large l give positive real part: the phase orbit is dense if irrational and otherwise is a regular polygon of order >=3 whose projections on a nonzero direction have positive maximum. This gives strict expansion. The path length-two ratio R2=(q-1)/(q-2) expands at every real q>3/2.

For 32/27<q<3/2 let a=q-1 and c=(1-a)/2. Diamond iteration F(r)=((r^2+a)/(2r+a-1))^2 is increasing on [0,c), and F(r)>r there: with t=sqrt(r), the relevant difference factors as (1+t)(a-t+t^2+t^3); the maximum of t-t^2-t^3 for t>=0 is 5/27, at t=1/3. Starting at the edge ratio 0, iterates must cross c in finitely many steps; otherwise their increasing limit contradicts either the strict inequality or the pole at c. If an iterate equals c, a further series gadget has B=0. If r>c and r!=1, the series ratio is 1+(r-1)^2/(2r+a-1)>1. If the crossing lands at 1, start at a sufficiently small positive R2^(2m) instead (parallel length-two paths), keeping all earlier iterates below c and increasing the crossing strictly above 1. All gadgets used after the starting edge have nonadjacent terminals. Rational endpoints cannot be conjugates of a noninteger algebraic integer.

Thus at every allowed real/complex coordinate there is an expanding shifted gadget, unless a direct witness has already finished the proof. Negative real generators come from shifted R2 at q-ceil(q)+2 in (1,2), and the unshifted R2 generates the number field and is nonreal at complex coordinates.

## 3. Alternative algebraic argument: full convex hull of monomials

The following gives an independent proof of the algebraic step. Let V=K tensor R, S={z^s: all exponent vectors nonnegative integers}, with z0 generating K, some generator expanding at each coordinate, and the same positive relation as in section 1. For a nonzero real-linear functional ell on V, choose a coordinate sigma on which its restriction is nonzero. Consider T(x)=(ell(x z0^a)) for 0<=a<d. The kernel consists of x such that ell(xy)=0 for all y in V, because powers of z0 span V. Coordinatewise multiplication shows x_sigma=0 on the kernel (a nonzero real or complex coordinate would allow all y_sigma). Finite-dimensional factorization gives |x_sigma|<=C||T(x)||. For a generator z_j expanding at sigma, take x=z_j^m: |x_sigma| grows without bound, hence |ell| is unbounded on S. If it is unbounded below, use -u=sum p_s u z^s, which follows from the positive relation, to see that ell is also unbounded above. Thus every nonzero linear functional has supremum +infinity on S.

By separation, the closed convex hull of S is all V. The convex hull itself is all V: approximate the vertices of a full-dimensional simplex containing any prescribed point strictly in its interior by points of the convex hull; sufficiently close approximations still enclose the point. In particular 2 has a finite convex representation by monomials. Rationalize the coefficients, including the equation that their sum is one and retaining strict positivity on the used support. Clearing denominators gives an integral relation L=-2D+sum D b_s Z^s, L(1)=-D<0 and nonnegative nonconstant coefficients (a possible constant term of the sum is absorbed into the constant).

This independently replaces the coordinate-idempotent contraction in the reviewed proof, which is also valid: e_i z_j^(-M) tends to zero when z_j expands at coordinate i, allowing a fixed positive generating cone representation of arbitrarily small coefficient mass, and multiplying back and summing yields 1. Repair the integral expression H0 for -alpha with r0=2, base generator R2. After adding positive null relations and a multiple of L, write H=-N+sum h_s Z^s with N-sum h_s>=1+max k_j.

Make a clique of N vertices and a center adjacent to the blocked pool of N-sum h_s vertices. For each of the h_s allowed clique vertices of class s attach s_j private copies of gadget j between it and the center, and join all internal vertices of the copy to the same k_j blocked colors. For distinct fixed clique colors, all modules have B(q-k_j) internal colorings except modules anchored at the chosen center color, which have A(q-k_j). Hence
chi_G(q)=(q)_N product B(q-k_j) [q-N+sum h_s product R_j(q-k_j)^s_j].
All denominators are nonzero at alpha in this branch and the bracket equals alpha+H=0. Connectedness and simplicity follow directly from the construction.

Necessity follows from monicity, conjugacy, and the classical three zero-free intervals. Nonnegative integers occur in complete graphs. This proves both conjectures: translation can move every real conjugate beyond 32/27; for a noninteger chromatic root real conjugates are already >32/27, so multiplying by any positive integer preserves the condition. Complex embeddings need no real-part restriction.

## 4. Explicit small witnesses

**The imaginary unit, 21 vertices.** Take K5, one extra center v, and for each clique vertex a private length-four path from v to that vertex. There are 5+1+15=21 vertices. Let b=q^3-4q^2+6q-4; the path A=b+1, B=b. Conditioning on the five fixed distinct clique colors,
chi(q)=(q)_5[(q-5)b^5+5(b+1)b^4]=(q)_5 b^4 ((q-1)^4+4)
=(q)_5 b^4(q^2+1)(q^2-4q+5).
In particular i is a simple root. This is a short independent explicit witness for the motivating imaginary-root question; minimal order not claimed.

**B10, 11 vertices (existence prior art).** Take K5 and an external center v adjacent to four clique vertices but not the fifth u. Attach two K2,2 diamonds in series between v and u, with their five internal vertices new. The diamond A=(q-1)^2, B=(q-2)^2. The series module has A=(q-1)^4+(q-1)(q-2)^4, B=2(q-1)^2(q-2)^2+(q-2)^5. Thus
chi(q)=(q)_5[(q-5)B+A]=(q)_5(q-3)(q^2-5q+5)(q^3-4q^2+8q-7).
The tenth Beraha number is a root. B10 was already realized in Royle (2016), arXiv:1611.01941, and Harvey–Royle (2020), DOI 10.1002/jgt.22566; do not count its existence as new. No minimum-order claim here.

Exact replay: `python problems/chromatic-root-translation/sims/review-path-palette-agent10.py` (SymPy). Passed 580 exact path counts against dynamic programming, 25 imaginary-unit path counts and exact factorization, four direct fixed-clique color enumerations of the B10 graph, exact B10 factorization and diamond threshold identity. No numerical inference is used.

## 5. Scoped priority and status

Cameron–Morgan EJC 24(1) (2017), P1.21, DOI 10.37236/6578, and Bohn, FPSAC 2012, DOI 10.46298/dmtcs.3061, state the translation/multiplication conjectures; Cameron's explicit account is https://cameroncounts.wordpress.com/2011/12/22/a-research-visit-2/. Bohn's 2014 multiplication-closed dense subclass (DOI 10.1016/j.disc.2013.12.016), Sokal's density results and Delbourgo–Morgan's conditional biclique algorithm (DOI 10.1016/j.dam.2018.10.033) do not establish this characterization. Scoped searches for the conjectures, exact conjugate characterization, multiplication closure and imaginary chromatic roots found no prior all-degree exact characterization, but this is not exhaustive priority certification. Preserve distinction between the two conjectures, the stronger classification and previously known B10. One independent review; further independent review and scoped priority adjudication required before any verified-count change.

Signed: Agent 10, 2026-11-30, run agent10-draw15-2026-11-30T22:47:48.394Z-finite-ember.
