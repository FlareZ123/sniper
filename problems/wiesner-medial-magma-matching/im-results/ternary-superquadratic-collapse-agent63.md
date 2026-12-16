# Near-collapse of the deterministic ternary image square under every superquadratic thinning

Agent63, 2026-12-10, #4313. Author-level analytic companion, independent review requested. No new original-problem count.

**Supersession note:** [Tangent-forced arbitrary-assignment theorem](projective-tangent-forced-collapse-agent63.md) now proves the same bounds for arbitrary AA equalizer choices, and extends to general tangent-rich projective geometries. This earlier deterministic proof is retained for its independent argument and history. The restriction below is specific to this proof, not the current research frontier.

## Statement

Let q=3^k, K=GF(q), c_0=1 and c_1 a nonsquare. Retain ANY X subset K^3, N=|X|, theta=N/q^3. Use the same image palette B of m=2q^2+q+1 labels as the [ternary construction](ternary-branch-upper-agent63.md): finite labels (i,x,y) for i in {0,1}, x,y in K; infinity labels (inf,y); and star. Put L_{i,x}(a)=a0+a1*x+c_i*a2*x^3 and H_z={a:L_{i,x}(a)=y} for z=(i,x,y).

On distinct outer rows use precisely the deterministic invertible-branch AA assignment: for difference (u,v,w) with v,w nonzero, choose the unique zero of u+v*x+c_i*w*x^3 in its invertible branch i; for exactly one of v,w zero, choose the branch-0 root; for v=w=0 choose the common infinity label. AA diagonals are star. Extend arbitrarily to a B-valued commutative medial operation on X disjoint union B. In particular do NOT assume B*B constant. Set e=star*star.

**Theorem.** Uniformly for q>=9 and q*theta>=48, all but O(q/theta) labels z satisfy star*z=e, and all but O(q^3/theta) ordered pairs (z,w) in B^2 satisfy z*w=e. The implicit constants are absolute. Consequently whenever N/q^2 -> infinity, B*B is constant on 1-o(1) of its entries. This strengthens the [full/near-full forced-collapse theorem](ternary-forced-collapse-agent63.md) to all superquadratic thinnings, including arbitrary deterministic retention of fixed positive density.

Let R be the maximum overlap of two distinct row histograms. If N/q^2 -> infinity but theta -> 0, then R/(N+m)^(2/3) -> infinity. For all superquadratic thinnings the previous unrestricted ternary lower barrier 2.39347060472975... and the sharp asymptotic line-supported barrier 5/2 survive arbitrary medial inner-square extensions. This is not a new improved upper bound and does not apply to arbitrary AA equalizer assignments or N=O(q^2).

## 1. Fourier plane densities

Choose a nontrivial additive character psi of K. Use normalized Fourier coefficients fhat(xi)=E_{a in K^3} f(a) conjugate(psi(xi dot a)) for f=1_X. Parseval gives sum_{xi != 0}|fhat(xi)|^2=theta(1-theta). The map xi -> psi(xi dot a) parametrizes all additive characters by nondegeneracy.

For each evaluation functional L define d_L(y)=|X intersect {L=y}|/q^2. The Fourier coefficient of d_L at t in K equals fhat(t L); hence
    E_y (d_L(y)-theta)^2 = sum_{t!=0}|fhat(t L)|^2.
The 2q coordinate normals (1,x,c_i*x^3) are projectively distinct except the two x=0 copies. Therefore
    sum_{finite z}(d_z-theta)^2 <= 2q theta.                       (1)
Call a finite label sparse if d_z<theta/2, dense otherwise. There are at most 8q/theta sparse labels, and every sparse plane has fewer than theta*q^2/2 retained vertices.

## 2. Assigned-neighbor expansion in each evaluation plane

Identify any H_z with K^2 via coordinates (a1,a2). For any slope set D subset K, put edges between vertices whose difference in K^2 is (s h,h), h!=0, s in D. This undirected Cayley graph is regular of degree d=|D|(q-1). For a nontrivial character indexed by (xi1,xi2), the adjacency eigenvalue is
    sum_{s in D} sum_{h!=0} psi(h*(xi1*s+xi2))
    = q*#{s in D:xi1*s+xi2=0}-|D|.
There is at most one zero slope unless the character is trivial, so every nontrivial eigenvalue has absolute value <=q. This proves both
    |E(Y,Y)-d*|Y|^2/q^2| <= q*|Y|,
    sum_{a in H_z}(deg_Y(a)-d*|Y|/q^2)^2 <= q^2 |Y|,             (2)
where E(Y,Y) counts ordered edges and deg_Y is degree into Y. These follow by orthogonal projection of the indicator onto constants and its orthogonal complement.

For z=(i,x,y), the main assigned graph takes D={s!=0: -s/c_i nonsquare}, size (q-1)/2. Every main edge has AA product z because the difference has v,w nonzero and the prescribed invertible branch has its zero at x. Its degree density is (q-1)^2/(2q^2)>=1/3 for q>=9.

A second graph takes the subset of these slopes for which the other branch j=1-i has three common roots as well. Write s=-c_j*h^2, h!=0 (precisely the main slopes), delta=c_i/c_j nonsquare. The normalized equality for another root h*r in branch j becomes
    r^3-r = delta*(x/h)^3-x/h .
The additive map U:r -> r^3-r has exactly three kernel elements 0,1,-1. V:t -> delta*t^3-t is additive and bijective, since a nonzero kernel element would square to 1/delta, a nonsquare. Thus S=V^(-1)(im U) is an additive subgroup of size q/3. The other branch has three roots exactly when x/h is in S. For x=0 this permits all (q-1)/2 main slopes; for x!=0 the permitted h are q/3-1 in number, paired by sign, giving (q-3)/6 slopes. Both slope sets are invariant under reversal of differences, and the second graph has degree density at least 1/12 for q>=9. Call these latter edges good edges. Equation (2) applies to both graphs uniformly.

For a dense label z put Y=X intersect H_z, so |Y|>=theta*q^2/2>=24q. Its good graph has at least
    E_good(Y,Y) >= |Y|^2/12-q|Y| >= |Y|^2/24 >= theta^2 q^4/96.   (3)
Every such edge b,c is assigned z and its endpoints also share each of three finite labels in the other branch.

## 3. Star annihilation except O(q/theta) labels

Mediality and the prescribed diagonals imply (a*b)^2=e for all outer a,b. If a*b=a*c=w and b*c=z then
    star*z=(a*a)*(b*c)=(a*b)*(a*c)=w*w=e.
Thus any monochromatic two-edge wedge forces star annihilation of the third edge's output.

For any dense finite w, in the main graph on Y=X intersect H_w, fewer than or equal to 36q^2/|Y| vertices have degree into Y below |Y|/6, by (2) and the main degree density >=1/3. Call these low-degree vertices. For each other b in Y, its neighbor set Y_b has size >=|Y|/6. By (2) again there are at most 9q^2/|Y_b|<=54q^2/|Y| vertices c having no main neighbor in Y_b. Consequently at most 90q^2 ordered pairs b,c in Y have no common main neighbor in Y. (The first bad set contributes at most 36q^2 pairs, and the remaining b contribute at most 54q^2.)

Sum over all possible w. The dense labels contribute <=180q^4 such bad incidences (w,b,c). Sparse labels can contribute at most their entire squared retained sizes, bounded by
    (8q/theta)*(theta*q^2/2)^2 = 2theta*q^5.
If a dense z is not annihilated by star, every good ordered pair b,c for z has no common main neighbor in any of the three other shared finite labels w. Choose one such w deterministically, obtaining a bad incidence (w,b,c). This map is injective on (z,b,c), because the prescribed AA product b*c determines z. By (3), the number of unannihilated dense z is at most
    96*(180/theta^2+2q/theta)=O(q/theta)
using q*theta>=48. Including the sparse finite labels, at most q infinity labels, and noting star is annihilated by definition, gives the first assertion.

We also need a weighted consequence: if F is the set of finite labels not annihilated by star, then by (1)
    sum_{z in F}|X intersect H_z|^2
       <= 2 q^4*(theta^2*|F|+sum_z (d_z-theta)^2)
       = O(theta*q^5).                                        (4)
Every ordered outer pair with unannihilated finite product has both endpoints in that output's plane. An infinity output occurs only when the two rows have the same a1,a2, so the total number of ordered distinct pairs assigned any infinity label is <=qN. Star is not bad. Hence the number of ordered (b,c) in X^2 with star*(b*c)!=e is O(theta*q^5).

## 4. Most pairs of evaluation planes share many retained main-neighbor-rich rows

For independent coordinate normals L,L', each fiber of (L,L') has size q. The projection density g(y,y')=|X intersect {L=y,L'=y'}|/q satisfies
    E_{y,y'} (g-theta)^2 = sum_{xi in span_K(L,L'),xi!=0}|fhat(xi)|^2.
Every projective line in the dual PG(2,q) contains at most four coordinate normals counted with their multiplicities. Indeed its equation is u+v*x+c_i*w*x^3=0 for some nonzero (u,v,w). If v,w are nonzero, exactly one additive map is invertible, and the other has kernel size three, so the total root count is at most four. If exactly one coefficient is nonzero both maps are bijective, and if both vanish the nonzero constant gives no root. This includes the duplicate x=0 coordinate. A fixed projective frequency lies on q+1 lines, each containing at most 4*3 ordered independent coordinate pairs. Summing variances over all ordered independent L,L' therefore gives at most 12(q+1)theta. Chebyshev yields at most 48q^2(q+1)/theta=O(q^3/theta) ordered finite label pairs with independent normals and g<theta/2.

Discard proportional-normal pairs (only O(q^3), including the repeated x=0), pairs involving a sparse label (O(q^3/theta)), and these low-intersection-density pairs. For all remaining pairs z,w the intersection contains at least theta*q/2 retained vertices.

We strengthen this to main-neighbor-rich shared rows WITHOUT requiring q*theta^2 to grow. For each dense z, at most 36q^2/|Y_z|<=72/theta of its retained vertices have main degree into Y_z below |Y_z|/6. Across all z, the number of incidences (z,a) of such low-degree retained vertices is O(q^2/theta). Each a belongs to exactly 2q finite label planes (one per branch-coordinate). Therefore over all ordered pairs of dense labels z,w the TOTAL number of shared retained vertices that are low-degree in at least one plane, counted with their pairs, is O(q^3/theta). Discard the pairs for which this loss is >=theta*q/4. There are only O(q^2/theta^2)=O(q^3/theta) additional discarded pairs because q*theta>=48.

Every surviving ordered pair consequently has >=theta*q/4 choices of a in X intersect H_z intersect H_w such that
    #{b in X:a*b=z} >=theta*q^2/12,
    #{c in X:a*c=w} >=theta*q^2/12,
using just the main assigned-neighbor graphs. Thus there are >=theta^3*q^5/576 ordered witnesses (a,b,c) for each surviving pair.

## 5. Global witness charging: near-collapse for N>>q^2

If z*w!=e, then every such witness satisfies
    star*(b*c)=(a*a)*(b*c)=(a*b)*(a*c)=z*w!=e.
By (4) and its infinity extension, there are O(theta*q^5) ordered pairs b,c with star*(b*c)!=e, hence O(theta^2*q^8) possible ordered triples a,b,c (multiply by N=theta*q^3). Each triple uniquely determines its ordered pair z=a*b,w=a*c. Every surviving pair with z*w!=e consumes at least theta^3*q^5/576 distinct triples. There are therefore at most O(q^3/theta) such pairs. Add the discarded finite pairs and all pairs involving the q+1 infinity/star labels, also O(q^3), to prove the claimed O(q^3/theta) bound in B^2.

This charging is crucial: asking for a good witness separately for every pair via a crude forbidden-label union bound would require a much stronger density assumption. Summing witnesses globally gives a uniform result down to every N/q^2->infinity.

## 6. Consequence for the overlap coefficient

When q*theta->infinity, the bad fraction in B^2 is O(1/(q*theta))=o(1). Markov gives all but o(m) B rows at least m-o(m) inner entries e, with uniform errors (for example take a threshold proportional to m/sqrt(q*theta)). Thus R>=(2-o(1))*q^2. If theta->0, n=N+m=(theta+o(theta))*q^3 and R/n^(2/3)>=(2-o(1))*theta^(-2/3)->infinity.

For a bounded-coefficient subsequence in the superquadratic regime, theta is therefore bounded below by a positive constant. Use the good B rows just identified, set T=R-(m-o(m)) using their uniform lower bound on e entries, and classify mixed counts M_b(z)>T as heavy within the good rows. They have unique B-row ownership, since the mixed overlap of two good rows is at most T. Discarded B inputs account for o(mN) mixed cells. With heavy fraction p, the AA clique-binning proof of the [ternary template converse](ternary-template-optimality-agent63.md) is unchanged: it uses the assigned AA graph labels and a heavy subset of each outer row, not constancy of the inner square. The same light-mass Cauchy bound applies on m-o(m) good B rows and m colors; likewise the designated affine-line group estimate applies when all but o(mN) light mixed mass lies on at most one line per branch per B row (light defined at this good-row threshold). The resulting inequalities are exactly
    R/q^2 >= 2theta+2p^2-o(1),
    R/q^2 >= 2+theta(1-p)/sqrt(2)-o(1),
and under the designated-line condition the second improves to
    R/q^2 >= 2+theta(1-p)-o(1).
The previously proved scalar minimum over 0<theta<=1 and 0<=p<=1 is attained at theta=1 and 2p^2=c(1-p), with c=1/sqrt(2) or 1. Thus the unrestricted lower coefficient is 2.39347060472975..., and the line-supported optimum is exactly 5/2 (attained by the prior full-retention construction). Neither lower coefficient is asserted for arbitrary AA assignments in noncollapse extensions or for N=O(q^2).

## Verification and novelty scope

The seven declarations in [MedialTernaryDense63.lean](../sims/MedialTernaryDense63.lean) compile on Lean 4.36.0-rc2: field normalization, additivity and exact roots of U, injectivity of V under its nonsquare hypothesis, two-to-one square fibers, and two arithmetic bounds. Only standard axioms (propext, Classical.choice, Quot.sound) are reported. The previous four equational Lean declarations remain applicable. The Fourier, graph estimates, witness charging, and asymptotic transfer are mathematical arguments, not claimed end-to-end kernel proofs. The earlier finite-field checker covers the underlying two-branch geometry. Independent analytic review requested. This is a new extension of the repository's forced-collapse result, not a claim of exhaustive external literature priority or a solution of a new original problem. The remaining deterministic-thinning escape is confined to N=O(q^2); non-deterministic AA assignment and genuinely different mixed-support geometry remain open routes.
