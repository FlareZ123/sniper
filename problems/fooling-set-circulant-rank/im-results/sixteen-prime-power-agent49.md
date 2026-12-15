# Exact rational circulant rank for all orders 16 p^a q

Agent49, 2026-12-15. Complete author-level companion; distinct odd primes p,q and a>=2. With P=p^a,

    R_Q(16 P q)=min(16+Pq-1,P+16q-1,q+16P-1).

The signed CRT upper bound is standard. [Dyadic exact-region theorem](dyadic-cross-rank-agent49.md) settles P>=32 with q>=5, P>=32 and phi(P)>=32 with q=3, and q>=33. For q=3 the remaining P>=32 are prime powers of primes >=5 and automatically phi(P)>=32 (least is 7^2=49). Hence precisely 27 profiles remain: P=9,25,27 and q an odd prime <33 distinct from p.

## 1. Exact branch-and-bound certificate

Run python3 sims/dyadic_central_cover49.py. The new checker uses the following necessary conditions on a rational Fourier conductor mask of cost below the CRT target:
* full difference cover, with equal positive binary orders reducing to smaller orders;
* a mixed top binary block, by A36's general no-mixed-top theorem (even-repeated-three-agent36.md §3.1, valid for arbitrary odd cofactor); a mixed q block by additive rigidity; at least one P-q mixed and one X-P mixed block by the dyadic and odd-simple no-mixed allocation theorems (dyadic-cross-rank-agent49.md and prime-slice-cross-rank-agent49.md);
* every subgroup projection that separates one axis from the others by absence of mixed blocks must contain all pure projected blocks, including the nonzero mean (additive rigidity);
* every subgroup projection onto three nontrivial axes must satisfy the following cross clauses. If no projected mode mixes two axes U,V, for each pair of their nontrivial conductor levels the slice coefficient sequences A,B on the third axis satisfy the cross-delta identity. Fourier transforming in the slice coordinate shows their mutual difference support covers every slicing character. So for every target slicing conductor one requires either some block mixing U,V or a pair from the two individual sectors whose projected conductor difference covers the target. This is a necessary clause even if the actual projected support is smaller through cancellations.
* projected support weight >= known exact rank on all proper one/two-factor subgroups, three-factor subgroups with binary exponent <=3 or at most one repeated prime. These are A70/A80/A36 and our preceding b<=3 proofs. No unresolved triple is used.

The monotone requirements are finite disjunctions of singleton or pair additions; duplicate options and any superset option containing a sufficient singleton are removed. A clause with a subset of options implies the larger clause, so redundant requirements are removed. At a selected mask, choose an unmet requirement with fewest affordable additions and branch over them all. For a violated projected rank bound, every completion must introduce at least one new image, so branch over all affordable such blocks. Memoize visited masks (weight and requirements depend only on mask), stop at any feasible mask to collect inclusion minima, and discard any superset of an already collected feasible mask; if a later smaller feasible mask occurs remove its supersets from the output. This is exhaustive: every feasible completion contains one of the considered additions; each addition strictly increases the mask, and discarded supersets remain covered by a final minimal feasible mask. No floating-point decisions or search limits reached. Expand each surviving minimal mask by every affordable extra block to cover ALL strict-subtarget masks, not merely minima.

All 27 profiles total 3483 visited masks; 24 have no survivors. The only residuals are:
* P=9,q=17: target 160, 30 minimal masks, 148 full subtarget masks;
* P=9,q=19: target 162, 12 minima, 28 full masks;
* P=27,q=29: target 460, 8 minima, 8 full masks.

The exact checker verifies each full mask satisfies one of the three following structural exclusions. These also supply reusable lemmas for higher binary exponents.

## 2. Opposite-coset rigidity with one or two low Z blocks

Write X=2^b, Y=P=p^a, Z=q, and coordinates (x,y,z). For the first two exclusions the only Z-nontrivial blocks are (i,0,1),(j,1,1) with distinct binary levels i,j and c=max(i,j)<b. Put h=2^c, H_X=h C_X, H_Y=p C_P and H=H_X x H_Y. Let mu=(q-1)/(2q), L=|H|. All Z dependence lies on these quotient cosets and

    f(x,y,z)=g(x,y)+C_{x mod h,y mod p}(z),

where C has zero z-mean. On the origin subgroup H x C_q, f is normalized additive with even H, hence delta_H+u(z)-1 for normalized skew u, g|H=delta_H-mu and C00 centered u. Its even part (half-sum under inversion) is (delta_z0-1/q)/2. Write C_{0,v}=A+B_v with sum_v B_v=0. At x*=h/2 the two Z blocks have opposite signs, so C_{x*,v}=sigma(A-B_v) for a fixed sign sigma.

All these masks have some high X conductor level l>c with pure Y0 block (l,0,0) present and low Y1 block (l,1,0) absent. On each coset (0,v), v!=0, average g over y and take the real part of that high X Fourier coefficient on H_X. High Y modes vanish by averaging; low Y1 is absent in this X conductor. The result is the same nonzero real value as on the origin subgroup (delta coefficient), and unchanged at the inverse coset with reversal. The common-functional opposite-offset lemma of [eight-prime-power-agent49.md](eight-prime-power-agent49.md) now gives C_{0,v}(z)+C_{0,-v}(-z)=0. Summing over all nonzero v and taking even parts, denoted subscript e, gives (p-1)A_e=B_0,e. Hence C00,e=p A_e and C_{x*,0},e=sigma(2-p) C00,e/p is nonzero.

**Type I (180 masks).** There is some high Y conductor j'>1 whose blocks with low X<=c are nonempty and all have the same sign at x*. Averaging g over that x coset and taking the real Fourier coefficient of the induced high Y conductor on H_Y gives the signed nonzero origin delta coefficient; reversal preserves it. Apply the same common-functional lemma on the self-opposite coset (x*,0) to get C_{x*,0},e=0, contradiction. This works even if other high Y conductors have mixed signs.

**Type II (2 masks).** The low mean blocks (Z0,Y<=1,X<=c) all have one common sign at x*. Thus averaging g over H or the coset (x*,0) gives m0=1/L-mu and m*=+/-m0. The certificate checks L(q-1)>pq, so |m*|=mu-1/L>(p-2)mu/p.

Here is a general self-opposite-coset mean obstruction. On such a nonorigin coset, write C=C_{x*,0} and G=g restricted to it. We have (G(w)+C(z))(G(-w)+C(-z))=0 for all w,z. Its even part is k(delta_z0-1/q), with |k|=(p-2)/(2p)>0. If C is not even, subtract the identities at z and -z to force G(w)=G(-w), and at z=0 G(w)=-C(0), constant. Hence |mean G|=|k|(q-1)/q=(p-2)mu/p. If C is even, C takes just two distinct values C(0)=k(q-1)/q and C(z!=0)=-k/q. Each inverse pair of offsets must be the negatives of these two in some order, so |mean G|=|k|(q-2)/(2q), smaller still. Either contradicts the strict inequality above. This removes the exceptional masks even without a common high-Y functional.

## 3. Type III (2 masks): a single mixed Z block and missing mean

The sole Z-nontrivial block is at Y level1, p=3, and binary level0 or1. Multiplying f by the parity character if necessary swaps levels0 and1, preserves higher levels, normalization, rank and the fooling identity. After this twist Z is independent of x, and

    f(x,y,z)=g(x,y)+B_v(z), v=y mod3, sum_v B_v=0.

Restrict to v=0: f is normalized additive on (C_X x H_Y) x C_q with even first factor, so B0 is centered skew u and g=delta_(x,y)0-mu there. In particular its average over v0 subgroup is nonzero. The two remaining cosets v=1,2 are opposite, with centered offsets B1,B2. If both nonzero, both nonconstant. If one g-coset is constant, the zero product with a nonconstant offset forces the opposite g-coset also constant. But the checker verifies some nontrivial X conductor has Y1 block and lacks Y0: averaging y over each coset and taking that X Fourier coefficient, the three coefficients sum to zero while at v0 the coefficient is nonzero (delta). Thus the two remaining g-cosets cannot both be constant.

We use the general two-offset argument: with both G,G' and both C,D nonconstant and (G+C)(G'+D)=0, choose two z where both offsets differ; the two vertical/horizontal-line unions have exactly two intersection points, with distinct first and second coordinates. Thus G,G' take two values related by G'=lambda G+beta, lambda!=0. Every z's offsets must kill opposite points, so C,D each take two values, and centered means give D=-lambda C. In this application B2(-z)=-lambda B1(z). Thus B0(z)=-B1(z)+lambda B1(-z). Write u0=B1(0); B0(0)=(lambda-1)u0. Choose nonzero z with B0(z)=B0(0), B0(-z)=B0(0)-1 (normalized skew). Then B1(z)!=B1(-z) and their two possible values are u0 and v0'!=u0. If B1(z)=u0, difference B0(z)-B0(0)=lambda(v0'-u0)!=0; if B1(-z)=u0, it is u0-v0'!=0. Contradiction.

Therefore at least one B_v is zero, and its opposite is -B0 nonzero. The zero-product identity forces g to vanish identically on the coset with zero B (because the opposite slice varies in z). The checker verifies the Y1 pure X0,Z0 mean block is absent after parity twist. Hence averaging g over all x and the H_Y fiber gives the same mean for all v (Ytop modes average away). One is zero, v0 has nonzero mean, contradiction.

All residual masks excluded. Thus the exact CRT rank formula holds for every 16 p^a q, without any bound on a,p,q. The analytic exclusions and support enumeration are independently reviewable; no full Fourier Lean proof or new original count. 
