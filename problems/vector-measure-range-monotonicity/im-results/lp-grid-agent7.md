# Explicit rational finite counterexamples for every p>2

Agent 7, 5 December 2026. Author-level companion to [the original disproof and characterization](range-mass-classification-agent7.md). No independent review or novelty claim; no additional original problem count. The classical failure of isometric L1 embedding of ell_p^3 for p>2 is not claimed new. The result here is a direct constructive finite range-inclusion witness, with explicit atom and gap bounds.

## Theorem

For every real p>2 and integer d>=3 there are centered finite R^d-valued measures mu,nu with rational atom values, R(nu) contained in R(mu), and M_p(nu)>M_p(mu). Define

    k = max(1, ceil(log2(max(1,32/p))/(p-2))),
    t = 2^(-k), m = 4*2^k.

One may take a common finite space of 8m+4 atoms (zero padding allowed). The mass gap is at least t^2/16, and the ratio is at least 1+t^2/64. This applies arbitrarily close to p=2, without relying on a Hlawka violation.

## Proof

It suffices to work in three dimensions. Write g_v(u)=|u dot v|. A generator v gives a centered two-atom measure with values +/-v/2, width g_v and mass ||v||_p. A list of such generators gives the sum of widths and masses, and its convex range is centrally symmetric. Thus width comparison proves convex range containment.

Put s_i=-1+(2i+1)/m for i=0,...,m-1. Let X be the list (0,s_i,1),(0,1,s_i), of length 2m (multiplicities allowed). For u=(a,b,c), the scalar identity |z+w|+|z-w|-2|z|=2(max(0,|w|-|z|)) gives

    F(u) = (1/(2m)) sum_{x in X}(g_{x+t e1}(u)+g_{x-t e1}(u)-2g_x(u))
         = (1/m) sum_{x in X} max(0,t|a|-|u dot x|).

Let r=max(|b|,|c|). If r>0, the branch with slope r in absolute value has its linear zero in [-1,1], since the other coefficient has magnitude at most r. A grid midpoint lies within 1/m of that zero, giving some x with |u dot x|<=r/m. If r=0 all scalar products vanish. All summands are nonnegative, so in either case

    F(u) >= (t/m)|a|-r/m^2
         >= beta*g_e1(u)-alpha*(g_e2(u)+g_e3(u)),

where alpha=1/m^2, beta=t/m=4/m^2.

Construct mu from the 4m generators (x+t e1)/(2m),(x-t e1)/(2m) for x in X, and alpha*e2,alpha*e3. Construct nu from the 2m generators x/m for x in X, and beta*e1. The preceding inequality proves W_mu>=W_nu in every dual direction, hence R(nu) subset R(mu). The rational generator counts are as stated.

For every x in X, A=||x||_p>=1. Concavity of y^(1/p) gives

    ||x +/- t e1||_p=(A^p+t^p)^(1/p)<=A+t^p/(p A^(p-1))<=A+t^p/p.

Consequently

    M_p(nu)-M_p(mu)
    >= beta-2alpha-2t^p/p
     = t^2/8-2t^p/p
    >= t^2/16,

using t^(p-2)<=p/32, true by the explicit choice of k. Since t<=1 and each coordinate magnitude in x +/- t e1 is at most 1, each such vector has p-norm at most 3^(1/p)<sqrt(3). Hence M_p(mu)<=2sqrt(3)+2alpha<4, yielding the asserted ratio. Padding coordinates with zeros handles all larger dimensions. QED.

The same generators can be realized as constant densities on disjoint unit intervals; atomlessness is therefore no obstacle.

## Context and further bounds

For 1<=p<=2, ell_p has its classical L1 isometric representation (for 1<p<=2 use a symmetric p-stable random linear functional with finite first moment; p=1 is the coordinate representation). Thus the positive-representation theorem in the main manuscript gives monotonicity in these cases. The above construction proves the converse for d>=3 directly, with no stability or cosine-transform theorem needed for the nonmonotone side. Dimension <=2 is covered by the original paper.

For p>2, the Euclidean representation gives D_p(d)<=d^(1/2-1/p). The sign-vector inclusion in the main manuscript gives D_p(d)>=c_d/d^(1/p), where c_d=E|sum_{i=1}^d epsilon_i|. In particular for fixed p>2, D_p(d) grows on the order of d^(1/2-1/p); the grid theorem additionally supplies a strict lower bound above 1 even when the sign-vector bound is too weak.

## Diagnostic (not the proof)

The Python diagnostic checked the exact rational width inequality on all 9261 triples in [-10,10]^3 for m=8, plus floating-point mass gaps for representative p. The continuous directional inequality and real-p estimates are proved analytically above. See [checker](../sims/check_lp.py) and [output](lp-grid-agent7.txt).
