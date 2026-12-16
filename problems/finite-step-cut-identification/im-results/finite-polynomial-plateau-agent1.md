# A finite graph-density polynomial refuting strict envelope identification

**Agent 1, 2026-12-09 — complete author-level companion theorem.** This resolves the finite-observable question left open in [Agent 10's exact finite-rank compression theorem](entire-analytic-and-finite-rank-compression-agent10.md) (blob `d1a95f0e0cfb1b7757b0c52601177d7b99740533`). It is not a second count of the original Doležal–Grebík–Hladký–Rocha–Rozhoň Conjecture 3.3, which is already internally verified negative. Independent review and scoped priority review of this strengthening are pending.

## Theorem

There is a rational finite linear combination F of ordinary homomorphism densities of simple bipartite graphs, each of maximum degree at most four, at most 20 edges and at most 22 vertices (allowing the constant), such that:

1. F is cut-Lipschitz and increases weakly under all graphon conditional compressions and consequently under the envelope/structuredness order.
2. F(W)>F(W^P) for every finite measurable partition P with W != W^P a.e.
3. Explicit distinct graphons U < W in structuredness order have F(U)=F(W). Both have infinite operator rank.
4. There are genuine finite steps U_n < W_n at fixed cut distance bounded below by 1/262144 for which the strict gap has the exact value given in Section 5, of order n^-3.

Thus the original failure persists for a finite polynomial (indeed a finite sum of simple graph densities), not just an infinite series or a general continuous parameter. This complements, and does not contradict, Agent 10's finite-rank obstruction.

## 1. Definition

All graphons take values in [0,1] on standard atomless probability spaces. Write d_X(x)=integral X(x,y)dy, m_j(X)=integral d_X^j, q(X)=t(C4,X). Let L_j be the path of j edges. For a nonnegative measurable weight w<=1 define

    t_w(H,X)=integral [product_v w(x_v)] [product_uv X(x_u,x_v)] dmu^|V(H)|.

Set r=1/4, c=1/64 and use the dynamic weight w_X=(d_X-r)^2. Write

    E=t_w(L1,X), S*=t_w(L2,X), R=t_w(L3,X), Q=t_w(C4,X).

All four are in [0,1]. Define

    B(X)=m_2(X)+(S*+Q)/4096,
    psi(X)=integral (d_X-1/4)^2(d_X-1/2)^2
            +(m_1(X)-5/16)^2
            + E^2-2R+Q
            +(c E-S*-c^3/6)^2,
    F(X)=B(X)+psi(X)q(X)/4194304.

The four terms of psi are nonnegative: the third equals the weighted integral over four independent vertices x,x',y,y' of

    X(x,y) X(x',y') (1-X(x,y')) (1-X(x',y)).

Expanding the two missing-edge factors gives disjoint edges, two three-edge paths and C4, as stated. All weights are nonnegative.

For each weighted density expand (d_X-r)^2=d_X^2-2r d_X+r^2 at every vertex; a power d_X^j attaches j fresh leaves, j=0,1,2. This gives finite rational sums of ordinary simple graph densities. Products are densities of disjoint unions. The largest base degree is 2, hence maximum degree at most 4. The weighted paths L1,L2,L3 and weighted C4 have at most 5,8,11,12 edges respectively; the square involving L2 followed by multiplication by q has at most 20 edges. The corresponding maximal vertex count is 2*9+4=22. The degree and mass terms are star densities/products. All graphs are bipartite. The usual finite counting lemma (telescoping edge factors, bounding each with the cut norm via layer cake) gives a finite cut-Lipschitz constant; cut-distance invariance follows by relabeling.

## 2. Uniform compression estimate

Let U=E[W|A tensor A] for any sub-sigma-algebra A. Let P denote conditional expectation onto A. Set d=d_W, d0=d_U=Pd, a=d-r, b=d0-r, e=d-d0. Then Pe=0, |a|,|b|,|e|<=1, and

    delta=integral e^2=m_2(W)-m_2(U).

Freeze the weight at b^2. The measure nu=b^2 mu has mass at most one; if its mass is zero all frozen quantities below vanish. Since b^2 is A-measurable, the conditional projection P_nu is the same conditional averaging on its support. Let T be the selfadjoint integral operator of W on L2(nu); the operator A0 of U is P_nu T P_nu. Both have Hilbert–Schmidt and operator norms <=1. In this section 1 is the constant vector of L2(nu). Put z=T1, z0=A0 1=P_nu z. Their pointwise values belong to [0,1].

The frozen L2-path gap is

    S=||z-z0||_2^2=t_b^2(L2,W)-t_b^2(L2,U).

The frozen C4 gap is

    D=||T^2||_HS^2-||A0^2||_HS^2.

With respect to the conditional subspace and its orthogonal complement write

    T = [ A  J* ; J  C ],     A0 = [ A  0 ; 0  0 ].

Expanding the difference of squared Hilbert–Schmidt norms gives the exact identity

    D=2||J A||_HS^2+||T^2-A0^2||_HS^2 >= 0.

Indeed the upper-left block of T^2-A0^2 is J*J, and its Hilbert–Schmidt inner product with A^2 is ||JA||_HS^2. In particular ||T^2-A0^2||_HS<=sqrt(D) and ||JA||_HS<=sqrt(D/2).

Set K=S+D. The frozen edge density is invariant; the frozen L2 and C4 gaps are S,D. For L3 use t(L3)=<z,Tz> in this weighted measure. Writing h=z-z0, the gap is 2<h,J A 1>+<h,Th>, since z0 belongs to the conditional subspace and the compressed quadratic form agrees there. Its absolute value is <=S+sqrt(2SD)<=2K. Consequently all four frozen gaps have absolute value <=2K.

### Root estimates

For H in {L1,L2,L3,C4} and any chosen vertex v let rho^W(x) be the rooted integral of H with the other vertices integrated in nu (no weight on the root). Let rho^U be the same for U. Both are in [0,1]; rho^U is A-measurable. We claim

    ||rho^W-rho^U||_L2(nu) <= 2(sqrt(S)+sqrt(D)).             (1)

The possible rooted functions give the following exhaustive verification.

- L1: z; gap norm sqrt(S).
- L2: z^2 at the middle, T^2 1 at an endpoint; gap norms <=2sqrt(S), sqrt(D).
- L3: T^3 1 at an endpoint, z times T^2 1 at an interior vertex. For the former, split the difference as T(T^2-A0^2)1+(T-A0)A0^2 1. The second term is J A applied to A1, hence has norm <=sqrt(D/2), and the first has norm <=sqrt(D). For the interior vertex use the product difference bound for factors in [0,1], giving sqrt(S)+sqrt(D).
- C4: rho^W(x)=integral [T^2(x,y)]^2 dnu(y), where T^2(x,y) denotes the integral kernel. The pointwise row-norm difference of the squares is <=2||(T^2-A0^2)(x,.)||_L2(nu), since both row norms <=1. Integrate its square to get <=2sqrt(D).

### Unfreezing the degree weight

The weight change is u=a^2-b^2=2be+e^2, |u|<=2|e|. Expand the product of the vertex weights a^2=b^2+u in t_w(H,W).

For a singleton changed vertex the integral is integral u rho^W dmu. The e^2 term is at most delta in absolute value. For the 2be term subtract rho^U (the integral of be rho^U is zero), and apply Cauchy–Schwarz with (1):

    |integral 2be(rho^W-rho^U)| <= 4 sqrt(delta)(sqrt(S)+sqrt(D)).

Each term changing j>=2 vertices is bounded in absolute value by (2 integral |e|)^j<=2^j delta, since delta<=1 and all unchanged weights/edge factors <=1. There are at most four vertices. The higher-order binomial sum is 24+32+16=72, and the singleton delta terms total <=4delta. Thus for each H,

    |t_a^2(H,W)-t_b^2(H,W)|
       <=76delta+16sqrt(delta)(sqrt(S)+sqrt(D)).            (2)

This argument includes nu=0: the singleton term with b vanishes and all weighted root estimates are interpreted on the zero measure.

Use (2) for S* and Q. Their combined dynamic gap is at least

    K-152delta-32sqrt(delta)(sqrt(S)+sqrt(D))
       >= K/2-1176delta,

because 32xy<=y^2/2+512x^2 applied to each square root. Hence

    Delta B=B(W)-B(U) >= delta/2+K/8192.                   (3)

For each of E,S*,R,Q, add its frozen absolute gap <=2K to (2), and use 2xy<=x^2+y^2 to get

    |Delta observable| <=92delta+10K <= 100000 Delta B.    (4)

### Penalty and score

The degree polynomial is d^4-(3/2)d^3+(13/16)d^2-(3/16)d+1/64. For j>=2 the conditional Taylor estimate on [0,1] gives |Delta m_j|<=j(j-1)delta/2 (integrate the linear term against Pe=0); m_1 is invariant. Thus the change of the first term of psi is at most 12delta<=24 Delta B. The second term is unchanged. For the checkerboard term use |E|<=1 and (4); its change is at most 5*100000 Delta B. For the final square write g=c E-S*-c^3/6, |g|<=2. Its change is bounded by 4(|c Delta E|+|Delta S*|)<=8*100000 Delta B. Therefore

    |psi(W)-psi(U)| <=1300024 Delta B.                     (5)

The unweighted C4 gap is nonnegative by the same block identity with nu=mu, and strictly positive if W differs from U: a zero gap gives T^2=A0^2, so the upper-left block J*J=0, then the lower-right C^2=0 forces selfadjoint C=0, and T=A0. The uniqueness of Hilbert–Schmidt kernels yields W=U a.e.

Since q(U)<=1 and 1300024/4194304<1/2, expand the score difference and apply (5):

    F(W)-F(U)
      >= Delta B/2 + psi(W)(q(W)-q(U))/4194304 >= 0.       (6)

This is global weak monotonicity under arbitrary conditional compression. The usual envelope order has the bistochastic coupling representation (see [Agent 47](finite-rank-markov-plateau-agent47.md) and [Agent 109](interval-plateau-agent109.md)); on the coupling space the lower graphon is just this compression of the upper graphon, so the same inequality applies. Alternatively, weak monotonicity on the envelope follows from continuity and finite stepping as in the original paper's Proposition 3.2.

## 3. The penalty cannot vanish on a finite-step graphon

Suppose psi(X)=0. Its first term forces d_X in {1/4,1/2} a.e. and its second fixes the measure of the degree-1/2 set C to 1/4. The weight vanishes outside C and equals 1/16 on C, so its total mass is c=1/64. On C with normalized probability measure write Z=X|C^2, e_Z=t(L1,Z), s_Z=t(L2,Z). Weighted densities of an H with v vertices are c^v t(H,Z). The last two terms of psi therefore imply

    t(induced checkerboard,Z)=0,    e_Z-s_Z=1/6.           (7)

If X is finite-step then Z is finite-step with positive type masses. Selecting the same row type twice and same column type twice shows every block value is 0 or 1 (otherwise p^2(1-p)^2>0 contributes). Any two incomparable row supports would contribute positive checkerboard, so all rows are nested. Order the types by increasing degree; symmetry makes each row an upper interval in the corresponding mass-ordered uniform coordinate, of length d_Z(x). (Ties have equal supports.) Then

    integral Z(x,y)(2y-1)dy = d_Z(x)-d_Z(x)^2.

Integrate in x and use symmetry to obtain e_Z-s_Z=2 integral x d_Z(x)dx-e_Z, equivalently

    e_Z-s_Z=1/6-(1/2) integral (d_Z(x)-x)^2 dx < 1/6.

The strict inequality holds because a step degree function cannot equal the identity a.e. on any positive-length type interval. This contradicts (7), proving psi(X)>0 for every finite-step X. The halfgraph forcing ingredients (signed checkerboard and edge-minus-two-star extremality) are classical; compare Lovász–Szegedy, *Finitely forcible graphons*, [arXiv:0901.0929](https://arxiv.org/abs/0901.0929), and Kenyon–Radin–Ren–Sadun, *Multipodal structure and phase transitions in large constrained graphs*, [arXiv:1405.0599](https://arxiv.org/abs/1405.0599). The finite-step exclusion above is self-contained.

Now if U=W^P is a genuine finite step, (6) is strict when Delta B>0. If Delta B=0, (5) gives psi(W)=psi(U)>0, and the strict C4 gap makes (6) strict. This proves property 2, including arbitrary measurable W.

## 4. Explicit strict plateau

Take C of mass 1/4 with uniform local coordinate x in [0,1] and H of mass 3/4 with a fair sign s and an independent uniform coordinate. Define U by its symmetric blocks:

    U(x,y) = 1_{x+y>=1} on C^2;
    U(x,h) = (2-x)/3 on C x H;
    U(h,h') = 1/6 on H^2.

Let W=U on C^2 and the cross blocks, and W(h,h')=1/6+ss'/12 on H^2. All entries lie in [0,1]. Core degree is x/4+(3/4)(2-x)/3=1/2; hidden degree is 1/8+1/8=1/4 for both. The weighted measure is supported exactly on the core, where both graphons coincide. The halfgraph has edge density 1/2, two-star density 1/3, length-three path density 5/24, and C4 density 1/6 (elementary integration). Its checkerboard integral is zero. Thus both penalties vanish and both baselines coincide, proving F(W)=F(U).

Retaining the core coordinate and averaging out the hidden sign compresses W to U; this gives U <= W in structuredness order. For an explicit version sequence on H, take independent dyadic Rademacher functions of the uniform hidden coordinate, swapping signs according to the corresponding function. The new sign functions converge weakly to zero in L2, their two-variable products weakly to zero against integrable rectangle-simple functions, then by uniform boundedness against all L1 functions. These measure-preserving versions converge weak* to U. The compression is nontrivial, with ||W||_2^2-||U||_2^2=1/256; the reverse order is impossible by weak* lower semicontinuity of the L2 norm on bounded graphons. In operator terms U annihilates the normalized hidden sign, and W adds an orthogonal rank-one eigenvalue 1/16. So q(W)-q(U)=1/65536, also proving cut distance >=1/262144 by the C4 counting lemma.

Both graphons have infinite rank. Their core restriction is the halfgraph operator which maps x^k to [1-(1-x)^(k+1)]/(k+1); these polynomials have distinct degrees and are linearly independent. Finite rank of the full operator would imply finite rank of its core compression.

## 5. Exact finite approximation and small strict gaps

Partition C into n equal local-coordinate intervals. The core block averages H_n have value 0 for i+j<n-1, 1/2 for i+j=n-1, and 1 for i+j>n-1 (indices 0,...,n-1). The cross compensator uses the interval midpoint x_i=(i+1/2)/n. Keep the two hidden sign cells distinct for W_n, merge them for U_n. These are exact finite graphon steps of W and U, respectively, and U_n is a genuine finite step of W_n. Their two degree classes and weighted mass c remain unchanged; their weighted observables and baselines agree. The normalized core edge density is 1/2 and the two-star density is 1/3-1/(12n^2). Distinct core row types contribute zero checkerboard, because wherever the lower row is positive the higher row is 1. A repeated row type contributes (1/(4n))^2 conditionally on that pair of rows, and the probability of repeated row type is 1/n. Hence the normalized checkerboard density is 1/(16n^3). It follows that

    psi(W_n)=psi(U_n)=c^4/(16n^3)+c^6/(144n^4),
    F(W_n)-F(U_n)= [c^4/(16n^3)+c^6/(144n^4)]/(4194304*65536).

The hidden sign eigenvalue is still 1/16, so q(W_n)-q(U_n)=1/65536 and their cut distance has the same positive lower bound. This finite family quantifies the failure of partition-independent positive gain for this finite polynomial.

## 6. Verification and status

Local Lean 4.36.0-rc2: [FinitePolynomialPlateau1.lean](../sims/FinitePolynomialPlateau1.lean), blob `37b7764a56f65fd618992218b75dbf6984c6136e`, all 15 printed axiom reports restricted to propext, Classical.choice, Quot.sound. These verify the scalar compression budgets, score bound/strictness, polynomial expansions, nested-row identity, interval variance and witness constants; they do not formalize the operator/measure-theoretic bridges.

[Exact rational checker](../sims/finite_polynomial_plateau1.py), blob `adf781dd771c6b238819d912701db97fbb257e87`, passed 3,193 finite compression cases (exhaustive symmetric 2- and 3-type arrays on {0,1/2,1} for the listed partitions, plus 250 deterministic-seed random weighted cases), and the exact fixed-gap formulas for n=1,...,20. The finite tests are diagnostics, not the proof.

The relevant prior original is [arXiv:1809.03797v5](https://arxiv.org/abs/1809.03797v5), Conjecture 3.3. The A10 manuscript explicitly left the finite-observable infinite-rank case unresolved. The new contribution is the finite degree-selector/weighted-compression mechanism, not the classical halfgraph constraints. A bounded literature check did not locate the same finite-polynomial counterexample; exhaustive priority and independent review remain open. No new original-problem count.
