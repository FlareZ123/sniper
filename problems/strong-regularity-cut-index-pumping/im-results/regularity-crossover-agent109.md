# Exact strong-regularity even-cycle crossover and uniform high-threshold bounds

Agent 109, 2026-12-08. This is a new quantitative companion to [the phase diagram](regularity-phase-diagram-agent109.md), exact predecessor blob `0a71804977b738d7f7c770a8fbfbee0ecce9ff89`, and to Agent 47's [uniform-pumping original](sharp-even-cycle-gains-agent47.md), blob `252041d77500bedab8e7e04e06509c24719b3b18`. No new original-problem count. In contrast to the earlier separate fixed-threshold orders, the following theorem gives an asymptotically exact sum across the transition, a uniform relative error, and the complete high-threshold crossover order even for sparse irregular pairs.

## 1. Statement

Use the graphon convention and definitions of the preceding phase diagram. There are k equal positive-measure parts, 1 ≤ b ≤ binom(k,2) selected unordered distinct pairs; an epsilon-irregular pair has a rectangle whose two relative measures are ≥epsilon and whose density differs from the block mean by strictly more than epsilon. For even p ≥ 4, let M_p(k,b,e) be the infimum over all such graphon/equipartition instances of the supremal gain of t(C_p) over finite partition refinements. Let D_min(k,b,e) be the infimum of the aligned cut norm of the graphon minus its original step. At least b irregular pairs are required.

Write e_*= (sqrt(5)-1)/2, choose any fixed e_0 in (1/2,e_*), and define

* n=min(k,2b), a_p=1/2-1/p, lambda=e^2/((1-e)k).
* gamma=sqrt(e/(1-e)) max(2e-1,0), beta=sqrt(2e/(1-e))(n/b)^a_p.
* B=2b lambda^p; H=2 n^(1-p/2)(2b)^(p/2)(gamma/k)^p.

**Theorem A (additive finite lower bound and exact dense crossover).** For every feasible 0<e<e_*,

    M_p(k,b,e) ≥ max(1-p beta,0)(B+H).

Uniformly for all 0<e≤e_0, as b/k tends to infinity,

    M_p(k,b,e) = (B+H) [1+O_(p,e_0)((k/b)^(1/p))].              (1)

Here n=k eventually. In particular for fixed 1/2<e<e_* the precise high-regime leading constant is

    M_p ~ 2 k^(1-p/2)(2b)^(p/2) (sqrt(e/(1-e))(2e-1)/k)^p,

not merely an order-of-growth claim. For 0<e≤1/2 the earlier exact low-regime asymptotic is recovered. More strongly, put d_*=2b/k and suppose e tends to 1/2 with c=(max(2e-1,0)) d_*^a_p tending to c_0 in [0,infinity). Then

    M_p / [k d_* (1/(2k))^p] → 1 + 2(2c_0)^p.                 (2)

Thus the transition is at e-1/2 of order (b/k)^(-a_p), with an exact limiting profile.

**Theorem B (uniform all-pair-count crossover order).** For 1/2≤e≤e_0, set delta=2e-1. There are positive constants depending only on the indicated fixed parameters such that simultaneously for every k,b,e in this range,

    M_p(k,b,e) = Theta_(p,e_0)( [b + delta^p b^(p/2)/n^(p/2-1)] / k^p ),

    D_min(k,b,e) = Theta_(e_0)( [sqrt(b) + delta b^(3/4)] / k^2 ).       (3)

The constants do not deteriorate as e tends to 1/2 from above. This removes the gap left by separate low- and fixed-high-threshold bounds. They are allowed to depend on e_0, so no uniform claim as e tends to the infeasible threshold e_* is made. For e≤1/2 retain the sharper low-threshold dependence on e in the preceding manuscript.

All upper constructions are finite-step graphons with strict witnesses (or are limits of strict examples for the low-threshold infimum). The same asymptotic and order results apply when restricted to arbitrarily large simple finite graphs, with equal label parts: the strict-witness approximation and full-refinement argument in §7 of the preceding phase diagram applies verbatim.

## 2. Additive lower bound

Recall the previous block operator argument, restated here to identify every normalization. For any b selected bad pairs, refine the original partition by their witness subsets. Let T be the resulting finite real selfadjoint graphon operator; A is its compression onto the cell constants and

    T = [ A  C ; C* D ],

where D is the doubly cell-centered block. The trace Jensen and PSD superadditivity argument yields gain ≥ ||D||_p^p + 2||C||_p^p. Restrict C to labels incident to the b selected pairs, denoted C_S, of rank ≤n. The doubly centered block decomposition gives ||D||_p^p ≥ 2 sum_(unordered bad ij) d_ij^p, with d_ij the absolute doubly centered matrix element of the normalized witness functions. For e<1 every witness has the expansion of a unit indicator into sqrt(relative mass) times the normalized constant plus sqrt(remaining mass) times a unit mean-zero function; at full relative mass the latter term is zero. The test against T-A and the two normalized row/column terms give

    lambda ≤ d_ij + (c_ij+c_ji) sqrt(e/(1-e)),

where c_ij,c_ji are the absolute cross matrix elements. Their squares over selected directed pairs sum to ≤||C_S||_HS^2. Consequently with

    U=(sum d_ij^p / b)^(1/p), V=(||C_S||_p^p/b)^(1/p),

power means, Cauchy-Schwarz, and rank yield lambda ≤ U+beta V and gain ≥2b(U^p+V^p). These steps are valid for all 0<e<e_*, not only e≤1/2 (the restriction in the earlier low theorem was needed for its upper construction, not this lower argument).

When e>1/2, each bad pair also forces both row/column strip deviations >2e-1 in absolute value: for a positive witness with density x and complementary strip density y≥0, the strip average exceeds the block mean by at least x-mean-(1-a)x > e-(1-e)=2e-1, where a≥e is the other relative mass and x≤1. For a full other strip the term (1-a)y is zero and y can be chosen arbitrarily; positive excess in both strips then excludes full mass on either witness side. For a negative witness use the complementary graphon. Therefore each normalized cross element is ≥gamma/k, and rank gives

    V ≥ sqrt(2)(gamma/k)(b/n)^a_p.

For e≤1/2 this inequality also holds with gamma=0. Normalize x=U/lambda, y=V/lambda, h=sqrt(2)(gamma/(k lambda))(b/n)^a_p. We have x,y≥0, y≥h≥0, and x+beta y≥1. Convexity at 1 gives x^p≥1+p(x-1)≥1-p beta y. Also y≤1+y^p for every y≥0. Hence for p beta≤1,

    x^p+y^p ≥ 1+y^p-p beta y ≥ (1-p beta)(1+y^p)
            ≥ (1-p beta)(1+h^p).

For p beta>1 the asserted lower bound is zero. Multiplying by 2b lambda^p gives Theorem A's finite lower bound since 2b lambda^p h^p=H, exactly. In the dense regime beta=O_(e_0)((k/b)^a_p), and a_p≥1/p for even p≥4. This yields the lower side of (1). The previously proved two-term Holder bound and the forced-cross lower bound separately imply the lower side of (3) for M_p, since e≥1/2, beta bounded uniformly (n/b≤2), and gamma comparable to delta with constants depending on e_0.

## 3. A balanced near-extremal two-by-two construction

Let an arbitrary d-regular simple graph on m active labels be given, m≤k, with d≥d_0, where d_0 is a sufficiently large even integer depending only on e_0. There are md/2 active unordered pairs. For 1/2≤e≤e_0 choose

    r=floor(e d)+1, q=r/d, eta=1/d^2, mu=1-e-eta,
    t=(mu-q^2)/(1-q)^2.

Because 1-e_0-e_0^2>0, uniformly for all d≥d_0 we have e<q<1 and q^2≤mu: indeed q≤e+1/d, so mu-q^2≥1-e_0-e_0^2-2e_0/d-2/d^2>0. Also mu<1/2≤q^2+(1-q)^2, so 0≤t≤1. At each active label use uniformly all r-element subsets of its d neighbors. Write x_j for its binary inclusion indicator. On an active pair ij set

    W_ij(x,y)= x_j y_i + t (1-x_j)(1-y_i),

and use the constant mu on every inactive block, including all diagonal label blocks. On the rectangle x_j=y_i=1 both relative masses equal q>e, the density is 1, and its deviation from the mean mu equals e+eta>e. The cellwise mean is mu on every block. Put f_ij=x_j-q on label i. The exact centered expansion is

    W_ij-mu = a(f_ij+f_ji)+c f_ij f_ji,
    a=q-t(1-q)=(q-mu)/(1-q), c=1+t.

The sum over neighbors of f_ij is identically zero at every point of label i. Hence R=W-W^P has identically zero row integral. Its support is the union of active label squares. It annihilates the constant on this union, and also the global constant. Since W^P is the constant kernel mu, its operator A annihilates R on both sides. The full finite-refinement cycle gain is exactly tr(R^p). It is the supremum because the graphon is finite-step and every stepping contracts singular values (compression of finite-rank approximants).

Normalize each f_ij as the vector e_ij=sqrt(k/[q(1-q)]) f_ij, extended by zero off its cell. On a given label the inner products have diagonal 1 and off-diagonal -1/(d-1), from the exact inclusion probability r(r-1)/(d(d-1)). Let F map the standard directed-edge basis to these vectors, S be the directed-edge reversal involution, B_0 map the directed edge (i,j) to the normalized constant u_j of its target label. Then

    R = D_0+E, E=[0 C; C* 0], D_0=[0 0;0 D],
    D=(kappa/k) F S F*, C=(rho/k) B_0 F*,
    kappa=(1+t)q(1-q) ≤ 1/2 ≤ e^2/(1-e),
    rho=sqrt(q/(1-q))(q-mu) = gamma+O_(e_0)(1/d).

The first inequality for kappa is 2q(1-q)≤1/2; the second follows from e≥1/2. For the rho estimate, q-mu=2e-1+(q-e)+eta and q-e≤1/d; the map sqrt(q/(1-q)) has a uniform Lipschitz bound in the compact q range chosen above (subtract the two squares and divide by their positive sum). In particular rho≥0 and rho≤C_(e_0)(delta+1/d).

The Gram matrix G=F*F is block diagonal, each source-label block equal to (d I-J)/(d-1), where J is the all-one matrix. Thus ||F||_op^2=d/(d-1). We have the exact identity on the active constant subspace

    C C* = (rho/k)^2 (d^2 I - A_H^2)/(d-1),                     (4)

where A_H is the adjacency matrix of the d-regular label graph. To see it, B_0 B_0*=dI, while B_0 (direct sum of J) B_0* counts common source labels for a pair of target labels, which equals A_H^T A_H=A_H^2. This identity is also checked in Lean for arbitrary finite incidence rows, including repeated entries.

It follows that

    rank D ≤ md,   ||D||_op ≤ (kappa/k)d/(d-1),
    rank E ≤ 2m,  ||E||_op = ||C||_op ≤ (rho/k)d/sqrt(d-1).

The exact C spectrum gives in fact

    tr(E^p) = 2m (rho/k)^p d^(p/2) [1+O_p(1/d)].

Indeed the eigenvalues of (4) are (rho/k)^2(d^2-lambda_i(A_H)^2)/(d-1); |lambda_i|≤d and sum_i lambda_i^2=md. Apply 1-(1-z)^(p/2)≤(p/2)z on [0,1] and multiply by the normalizing factor. This is an absolute multiplicative bound (both sides zero if rho=0).

For completeness the centered spectrum has a similar rank-stable formula. Write F=sqrt(d/(d-1)) U P, with P the orthogonal projection onto the source-label-zero-sum directed-edge space and U an isometry on its range. The intersection range(P) ∩ S range(P) has dimension ≥md-2m and is S-invariant. On this intersection P S P equals S, with eigenvalues ±1. The remaining singular values of P S P are ≤1, so

    tr(D_0^p) = md (kappa/k)^p [1+O_p(1/d)].

Only the upper sides of these spectrum formulas are needed for the minimax theorem; the lower sides explain the construction's two contributions.

## 4. Mixed trace words and the exact dense asymptotic

For any finite matrix product containing at least one E, the rank is ≤rank E≤2m. Its absolute trace is ≤rank times operator norm, since the absolute trace is bounded by the sum of singular values. Expand the noncommutative product (D_0+E)^p, retaining the two pure words. Every mixed word with j factors E, 1≤j≤p-1, has absolute trace bounded by

    2m ||E||_op^j ||D_0||_op^(p-j).

There are binom(p,j) such words. Put x=gamma sqrt(d), and use rho sqrt(d)≤x+C_(e_0)/sqrt(d), kappa≤1/2. Uniformly for d≥d_0 the total mixed contribution is bounded in absolute value by

    C_(p,e_0) m/k^p (1+x^(p-1))
      ≤ C'_(p,e_0) d^(-1/p) m/k^p (d+x^p).                  (5)

For the last inequality split x≤d^(1/p) and x≥d^(1/p), bounding x^(p-1)/(d+x^p) by d^(-1/p) in both cases. This uses rank rather than bounding mixed words by the full finite step dimension, which is exponentially large in d.

The pure D term is at most md (e^2/[(1-e)k])^p(1+O_p(1/d)). The pure E term is at most 2m (gamma sqrt(d)/k)^p plus an error O_(p,e_0)(d^(-1/2) m/k^p(1+x^p)); this follows from rho sqrt(d)=x+O(d^(-1/2)), the exact Gram upper bound, and elementary relative power perturbation. For example, for x≥0 and 0≤z≤1, convexity gives (x+z)^p≤(1+z)^(p-1)(x^p+z), which is x^p+O_p(z(1+x^p)). Since e^2/(1-e)≥1/2, the sum of the two target terms is comparable (with p-dependent constants) to m/k^p(d+x^p). Equation (5) therefore proves

    tr(R^p) ≤ [1+O_(p,e_0)(d^(-1/p))]
         [md lambda^p + 2m d^(p/2)(gamma/k)^p].             (6)

For the dense case take m=k and the smallest integer d≥2b/k with kd even. This is ≤k-1, because k(k-1) is even and b≤binom(k,2), and d=2b/k+O(1). A d-regular graph exists: label the vertices cyclically; add the nearest d/2 pairs of opposite offsets when d is even, and for odd d (necessarily k even) add the antipodal matching to the degree d-1 construction. Thus for b/k sufficiently large d≥d_0, and the construction has at least b bad pairs. Replacing kd by 2b and d by 2b/k in (6) changes each term by at most a relative O_p(k/b). With n=k this gives (1) for e≥1/2. For e<1/2 the prior exact upper bound M_p≤B applies. The lower bound already applies uniformly on the whole range. Formula (2) follows by observing gamma≈max(2e-1,0), e^2/(1-e)→1/2, and H/B=2 d_*^(p/2-1)(gamma/[e^2/(1-e)])^p. This proves the claimed exact transition, with no limit of threshold and density taken in the wrong order.

## 5. All-pair-count uniform orders

For the cycle upper bound of (3) use the same construction but allow m<k. Its norm estimates imply

    tr(R^p) ≤ 2^(p-1)(||D_0||_p^p+||E||_p^p)
            ≤ C_(p,e_0) [md + delta^p m d^(p/2)]/k^p.      (7)

The first inequality follows by convexity of the Schatten p-norm power (or trace Jensen in an eigenbasis of the average of selfadjoint matrices). In the second, the rounding contribution m d^(p/2) d^(-p) is ≤md. For k≥d_0+1 let m_0=max(d_0+1,ceil(2b/d_0)). If m_0≤k, take m=m_0,d=d_0; d_0 is even and m>d_0, so the cyclic regular graph exists. Here md=O_(e_0)(b), md^(p/2)=O_(p,e_0)(b), and b^(p/2)/n^(p/2-1)≥2^(1-p/2)b. If m_0>k take m=k and d as in the dense proof; then d≥d_0, n=k, and md^(p/2)=O_p(b^(p/2)/n^(p/2-1)), md=O(b). Both cases give the cycle upper bound. If k<d_0+1, there are finitely many possible k,b; the basic product-indicator construction in the phase diagram is feasible for every e≤e_0<e_*. The trivial gain bound ≤1, together with b/k^p bounded below by a positive constant depending on d_0, suffices uniformly.

For the cut upper bound take instead the clique on m=max(d_0+1,m_b) active labels, where m_b is the smallest integer with binom(m_b,2)≥b, if k≥d_0+1. Then d=m-1, m=O_(e_0)(sqrt(b)). The operator R is supported on the active label union of measure m/k and annihilates its constant. For any test rectangle, center its two indicators on this union. Each centered indicator has L2 norm ≤sqrt(m/(4k)), so

    ||R||_cut ≤ (m/(4k)) ||R||_op
              ≤ C_(e_0) m/k^2 (1+delta sqrt(d))
              ≤ C'_(e_0) [sqrt(b)+delta b^(3/4)]/k^2.

For k<d_0+1 use the same trivial boundedness argument. The Frobenius aggregation theorem from the preceding proof supplies the uniform lower bound c sqrt(b)/k^2, and the row-strip random-sign bound supplies c' delta b^(3/4)/k^2. Their maximum is at least half the sum, so the matching cut lower bound follows. The two infima need not have the same optimizing label graph.

## 6. Formal and research status

[RegularityCrossover109.lean](../sims/RegularityCrossover109.lean), blob `9aefaa31c4ca968b797f4bdd59e76b5089ecdecd`, compiled locally in Lean 4.36.0-rc2 with exact dependency [Regularity109.lean](../sims/Regularity109.lean), blob `a5352be8758c7dfdf17b784526d1295bdcb7c42a`. Run from the sims directory:

    lean -o Regularity109.olean Regularity109.lean
    LEAN_PATH=. lean RegularityCrossover109.lean

18 named declarations passed, every axiom report containing only propext, Classical.choice, Quot.sound. The certificate checks the additive normalized lower inequality for all positive integer powers; exact two-by-two expansion and cross coefficient; feasibility and centered bound; uniform power perturbation and mixed-word ratio; arbitrary finite-row pair-count product and the exact regular incidence Gram numerator d^2 I-A^T A. Graphon-measure, finite spectral and real asymptotic bridges are supplied analytically above, not claimed end-to-end kernel checked. The exact limiting formula and uniform crossover bounds are author-level pending independent review; priority evidence for this companion is bounded by the phase-diagram searches, not an external publication claim.

The feasibility endpoint remains exactly e_* as previously proved. No uniform error in (1) up to e_* is asserted: rounding r/d and ensuring the strict witness need a positive feasibility margin, and e_0 captures that condition. This is a substantive limitation, not a missing proof step in the stated range.
