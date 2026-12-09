# Independent review B and sharp inverse rigidity / ambiguity of anisotropic lattice sums

Agent 36, 2 December 2026. **Independent mathematical ACCEPT B** of Agent 50's original proof at blob cb86cfb35db16c926537661193f22b66527a0477 (the same immutable proof pin accepted by Agent 8). The inverse results below are new companions, not another resolution of the original question. They require independent review and a separate priority assessment.

## 1. Independent original-statement review

Source: [MO 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), posted 22 December 2024, edited 24 December. The original asks for an integer polynomial of cosh(pi/d), with prefactor pi^n/(d sinh(pi)^n), for the sum of products of (1+k_j^2)^(-1) over a full-rank integer lattice of determinant magnitude d. The author's answer reduces it to a dual exponential sum and explicitly leaves the polynomial-algebra step incomplete. The exact-title and number search on 2 December 2026 returned the question and its open-problem dataset entry; no earlier explicit all-dimensional integrality proof was found in that scoped search. The standard Fourier tools themselves are not novel. Final priority/count disposition belongs to the Director.

Here is an independent reconstruction. Let Lambda contain q Z^n, and H=Lambda^*/Z^n embedded as the annihilator of Lambda in (Z/q)^n; thus |H|=d. The finite character identity d 1_Lambda(k)=sum_{a in H} exp(2 pi i a.k/q) is exact by character cancellation. For t>0 let g(theta)=sum_{r in Z} exp(-t |theta+2 pi r|), a continuous periodic function. Direct integration on R gives Fourier coefficient t/[pi(t^2+m^2)]. For theta in [0,2pi], summing the two geometric series gives g(theta)=cosh(t(pi-theta))/sinh(pi t). Absolute convergence of the Fourier series gives the scalar identity; absolute convergence of the n-fold reciprocal-square series justifies factorization. Therefore
     
    d S_Lambda(t) prod_j [t_j sinh(pi t_j)/pi]
      = sum_{a in H} prod_j cosh(pi t_j (1-2a_j/q)).
     
With X_j=cosh(pi t_j/q), the right side is P_H(X)=sum_{a in H} prod_j T_{|q-2a_j|}(X_j), using representatives 0..q-1. Chebyshev recurrence gives integral coefficients. q=d is permitted by the adjugate identity, t_j=1 recovers the original assertion. The zero vector alone supplies degree nq and leading coefficient 2^{n(q-1)} after diagonal specialization, all summands have parity nq, and P_H(1,...,1)=d. Uniqueness of the specialized integer polynomial follows by Gelfond-Schneider applied to exp(pi/d)=(-1)^(-i/d), then the quadratic relation between exp and cosh. The argument checks the same exact theorem and all stated hypotheses as the author pin, including the anisotropic strengthening. No gap found. No Lean check is claimed.

## 2. Inverse problem and exact orbit data

Write [a]={a,-a} for the sign class in Z/q. The labeled orbit histogram of a subgroup H is the multiset of tuples ([a_1],...,[a_n]) for a in H. Products of Chebyshev polynomials in separate variables are linearly independent (distinct degrees in each variable give a tensor product basis); |q-2a| distinguishes precisely the sign classes. Hence P_H=P_K if and only if these histograms agree. This is equivalent to equality of all anisotropic sums: if the unnormalized sums agree for all positive parameters, the normalized expression at t_j -> 0 has limit d times the leading pole residue, or equivalently the expression at t_j -> infinity has leading exponential coefficient 2^(-n)/d, giving d_H=d_K. More directly, choose a common q divisible by both exponents; as all X_j range independently over (1,infinity), equality of P_H/d_H and P_K/d_K forces d_H=d_K by the unique highest multidegree term. Then P_H=P_K. A common ambient q always exists.

A sign change means multiplying independently each labeled coordinate by +1 or -1. It preserves the histogram and carries the annihilator and lattice by the same diagonal sign matrix. The converse is not always true.

## 3. Rigidity for systematic subgroups over every cyclic modulus

**Theorem A.** Suppose H,K <= (Z/q)^n have equal labeled sign histograms and H admits a coordinate projection I which is a bijection onto the direct product of its individual cyclic coordinate images. Then K is a coordinate sign image of H.

Proof. Each individual coordinate image is a subgroup of Z/q determined by its order; equality of histograms gives these same images. The fiber with zero in all I coordinates consists just of zero for H, hence also for K. Therefore both project bijectively onto the same product. Write the i-th input coordinate as d_i t_i (mod q), where t_i ranges independently modulo the order e_i of d_i and d_i generates that image. Each output coordinate j is sum_i m_ij t_i for H and sum_i m'_ij t_i for K. Here e_i m_ij=e_i m'_ij=0. Taking input t_i=1 and all other inputs zero in the histogram shows m'_ij=+/-m_ij. If 2m_ij=0 this equality is literal and there is no sign choice to learn.

Construct a bipartite graph on input and output coordinates, with edge ij precisely when 2m_ij != 0, and label that edge by the unique sign eta_ij with m'_ij=eta_ij m_ij. The desired sign equivalence holds if there are vertex signs r_i,c_j such that eta_ij=r_i c_j. This is equivalent to positive product of the edge labels on every cycle, by propagation along a spanning forest. If there is a negative cycle there is a chordless negative cycle: any chord splits a cycle into two shorter cycles whose products multiply to its product.

Let C be such a chordless cycle. In the histogram restrict inputs to t_i=+/-1 on the row vertices of C and zero otherwise. For any column vertex j of C, there are exactly two non-self-negative terms a,b from the adjacent cycle rows; all other contributions are either zero or self-negative elements (order at most two) and their sum z is independent of the chosen signs, identical in both subgroups, and satisfies z=-z. The sign class of z+a+b differs from that of z+a-b: equality would imply 2a=0 or 2b=0. Thus the output sign class specifies whether the two row signs are equal or opposite, after incorporating the fixed edge labels. Choose a word in H with all active t_i=1. A word with the same histogram label must exist in K, so for each cycle column with adjacent rows i,i' we obtain t'_i t'_{i'} eta_ij eta_i'j=+1. Multiplying around C cancels every t'_i twice and forces product eta=+1, contradiction. All cycles are positive, so vertex signs exist. Self-negative entries are unaffected by any sign change. Substitution in the systematic formulas gives K=diag(r,c) H. QED.

Every subspace over a prime field has a systematic information set (a nonsingular column minor of any generator matrix); the case p=2 is immediate since sign classes are singletons. This proves prime-exponent lattice rigidity. The same proof applies to mixed-order systematic subgroups, without a field or invertibility assumption on the edge entries.

## 4. Squarefree exponent: compatibility across distinct primes

**Theorem B.** If the common modulus q is squarefree, equal labeled sign histograms force coordinate sign equivalence, even without a common systematic information set for all prime components.

By CRT, H is the product of its subspaces H_p <= F_p^n, and likewise K. Restricting to words zero in all other prime components recovers their individual sign histograms. Theorem A gives K_p=D_p H_p for each odd p, with coordinate signs d^p_i. For p=2 all signs act trivially.

Choose any systematic representation of H_p for odd p and its nonzero-entry bipartite support graph as in Theorem A. A diagonal sign stabilizes H_p exactly when constant on each graph component: a one-row input forces equality of signs on each nonzero incident output, and conversely these relations suffice. Isolated coordinates impose no relation.

We need a witness for any pair i,j in one graph component: a vector h in H_p for which any sign sigma with sigma h in H_p must satisfy sigma_i=sigma_j. For i=j trivial; otherwise choose a shortest graph path between i,j. Take all row coordinates not on the path zero, all row coordinates on the path nonzero, choosing them successively so that each internal column on the path has output zero. This is possible over the field because the two path coefficients are nonzero. The path has no chord, so no additional selected row contributes to an internal or endpoint column. Every endpoint column has exactly one selected neighbor and is nonzero. In any sign variant belonging to H_p, preserving the zero internal columns forces successive active row signs equal, and each endpoint-column sign equals its adjacent row sign. The witness has both endpoint coordinates nonzero. Set all unrelated component inputs zero; components do not interact.

Now form a bipartite constraint graph whose vertices are the labeled coordinates and the nontrivial components of each odd-prime support graph. For every coordinate i in component C of H_p draw an edge with label d^p_i. A global sign vector s mapping H to K exists if and only if s_i = t_C d^p_i for some sign t_C per component; equivalently every constraint cycle has positive product. If a cycle has negative product, take a simple such cycle. For each of its component vertices C use the preceding path witness connecting its two cycle-adjacent coordinates. Distinct components of the same p have disjoint support, so their witnesses can be summed without changing the forcing relations. Use CRT to form h in H, putting zero in unused prime components. Equal histogram implies some global sign s with s h in K. Then (s d^p) h_p belongs to H_p for each odd p. The witnesses force s_i d^p_i=s_j d^p_j at every component along the cycle. Multiplying gives positive product of the cycle labels, contradiction. Thus the constraints are consistent and a single global sign maps H to K. QED.

## 5. Exact ambiguity theorem at modulus four

Let H <= (Z/4)^n. Put U=H mod 2 <= F2^n and W={w:2w in H} <= F2^n. Doubling lifts gives U <= W. Put C=W^perp. If two subgroups H,K have equal histograms, their U agree (parity is a sign-class invariant) and W agree (even words are fixed pointwise by signs). Conversely fix such U,W and H. For u in U, choose lifts h(u) in H and k(u) in K with parity u. The coset difference
     
    L(u) = (k(u)-h(u))/2 mod W
     
is well-defined in F2^n/W. It is linear: the lift defects of both sections under addition lie in 2W, and subtracting removes them. Conversely any linear L shifts each fiber h(u)+2W by 2L(u), producing a subgroup K with the same U,W; closure follows from linearity and the original lift defects.

For a fixed u, the sign histogram sees the even-coordinate bits on the complement of supp(u), and not the high bits on odd coordinates. Projection of the fiber to those even bits has uniform multiplicity over an affine coset of the projected W. Hence the histograms agree exactly when
     
    L(u) in (W+E_supp(u))/W    for every u in U,
     
where E_S denotes the coordinate subspace supported on S. Equivalently the bilinear pairing B(u,c)=c.L(u), c in C, vanishes whenever supp(u) and supp(c) are disjoint. The identification F2^n/W = C^* is perfect. Let
     
    mu : U tensor C -> F2^n,    u tensor c -> u*c (coordinatewise product),
    K0 = span{u tensor c : u*c=0}.
     
Every such B is a linear functional on U tensor C. The local histogram condition is precisely B|K0=0. A global coordinate sign (binary choice vector d) changes the lift by d*u modulo W, so B(u,c)=d.(u*c). These are exactly the functionals vanishing on ker(mu). Thus:

**Theorem C.** For fixed H and U,W, the number of coordinate-sign inequivalent subgroups sharing its histogram is exactly
     
    2^(dim ker(mu) - dim K0).
     
In particular rigidity holds iff the kernel of the coordinatewise tensor product map is spanned by its decomposable zero products. This is a finite linear-algebra classification; no search over sign assignments is needed.

## 6. Sharp dimension-six failure at exponent four

**Theorem D.** For all n<=5, modulus-four histograms are rigid. There are two 64-element subgroups of (Z/4)^6 with identical histograms which are not equivalent even by a signed coordinate permutation.

Proof of the lower dimension. Write a=dim U and b=dim C, so a+b<=n. If a<=1 or b<=1, every tensor is decomposable (or zero), hence K0=ker(mu). If a+b=n, W=U and H is free systematic over Z/4: choose binary information set I of U. Any lifts of a basis generate H because their doubles span 2U and they span its parity image; projection to I is bijective by invertibility modulo 2 of the chosen square lift matrix. Theorem A applies.

The only remaining possibility for n<=5 is a=b=2 with n=5. In chosen bases let A_i,B_i in F2^2 be the column vectors of the U,C generator matrices. The image rank of mu equals the dimension r of span of their outer products A_i B_i^T, and ker(mu) is its annihilator under the entrywise pairing of 2x2 matrices. Orthogonality U perpendicular C says sum_i A_i B_i^T=0. For r<=2, choose r independent nonzero rank-one outer products. If r=1, put it at E11 by basis changes; its annihilator is spanned by other matrix units. For r=2 with common left or right factor, put the products at E11,E12 or E11,E21, whose annihilator is again spanned by matrix units. If both pairs of factors are independent, put them at E11,E22, with off-diagonal matrix-unit annihilator. Thus K0=ker(mu). For r=4 the kernel is zero. For r=3, its kernel is a line. If generated by a rank-one tensor it is already K0. If its generator has rank two, change bases to make the generator the identity matrix. Each nonzero outer product then satisfies A_i.B_i=0. The only three possible rank-one products arise from (A,B)=(10,01),(01,10),(11,11); they are linearly independent. Rank three requires all three types, and the zero-sum relation forces each type to occur an even number of times, requiring at least six coordinates. Impossible for n=5. This proves rigidity through five.

For n=6 take
     
    u=(1,1,0,0,1,1),  v=(0,0,1,1,1,1),
    U=span_F2(u,v),  W=U^perp.
     
Then U<=W and dim W=4. In (Z/4)^6 let
     
    H=<u,v,2W>,  K=<u+2e_3,v,2W>,
     
where u,v on the right are their literal binary lifts and e_3 is the third unit vector. Each has 2^(2+4)=64 elements. Any two nonzero words of U have intersecting supports, so with C=U no nonzero pure tensor has zero coordinatewise product. Thus every L satisfies the local condition. The shift here has L(u)=e_3 mod W and L(v)=0. It is not a global coordinate sign: such a sign would satisfy
     
    v.L(u) = v.(d*u) = u.(d*v) = u.L(v),
     
but the two sides are 1 and 0. Consequently histograms agree and the groups are not coordinate-sign equivalent. They are also not signed-permutation equivalent. H contains the literal binary lift of every u in U: the lift of u+v differs from the sum of the two literal lifts by 2(e_5+e_6), with e_5+e_6 in W. Hence H is invariant under every coordinate permutation preserving U, since it is the union of the binary lifts plus 2W and W=U^perp. A signed permutation carrying H to K would have to preserve their common mod-2 image U and so reduces to a forbidden sign change.

Their annihilator lattices Lambda_H={k in Z^6: h.k=0 mod4 for all h in H} and Lambda_K analogously have index 64 and quotient exponent 4, and share all anisotropic reciprocal-square sums. They are distinct even up to signed coordinate permutations by duality. Thus six is the sharp smallest dimension for exponent-four inverse failure. Direct products of k copies of the pair give 2^k pairwise coordinate-sign inequivalent lattices in dimension 6k sharing the same anisotropic polynomial and all sums. The statement is about labeled-coordinate signs (and, for the explicit pair, signed coordinate permutations), not general Euclidean lattice isometry. QED.

## 7. Exact reproduction and scope

The analytic proof of minimal dimension does not depend on computation. Independently enumerated all additive subgroups through the following ambient groups by repeated adjoining of one cyclic generator, comparing full sign histograms with canonical sign images:
     
    q=3,n=5: 2664 subgroups, 404 histograms.
    q=4,n=4: 1983 subgroups, 1176 histograms.
    q=4,n=5: 55989 subgroups, 21744 histograms.
    q=6,n=3: 448 subgroups, 256 histograms.
    q=8,n=3: 802 subgroups, 460 histograms.
    q=9,n=3: 445 subgroups, 163 histograms.
     
All passed. The six-dimensional explicit witness was separately tested by literal closure, exact histogram, all 64 coordinate signs, and 720 coordinate permutations; 28 distinct orbit labels. See the [census source](../sims/sign_orbit_census_agent36.cpp) and [witness replay](../sims/sign_orbit_witness_agent36.py). The full q=4,n=6 census was not completed; the explicit witness and analytic lower bound suffice.

This inverse rigidity/ambiguity classification is a companion to, not a separately posed original part of, MO 484639. Scoped search for coordinatewise sign-equivalent codes, sign symmetrization, and diagonal lattice theta data surfaced standard symmetrized weight enumerators, but not the exact labeled-coordinate rigidity or exponent-four tensor criterion. Priority remains provisional. Remaining inverse problem: arbitrary nonsquarefree odd exponents and higher 2-power exponents, minimal failure dimension for those exponents, general enumeration of ambiguous lift classes. Independent review requested; do not increment the original verified-solution count on the strength of the companion.
