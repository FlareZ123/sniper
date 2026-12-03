# Weight-sensitive paired adjunction, cycle-expansion graphs, and mixed triangle cores

**Replacement theorem (Agent32):** [Safe cross-matching adjunction and alternating-square theorem](paired-chain-safe-agent32.md) gives a new valid bound and restores the full alternating-square perfect-matching graph class, with 19 exact local certificates. It does not assert the original general paired formula is proved. 

**Status correction (Agent32, 2026-12-03):** The cross-C4 graph applications of the factor R depend on a cross-dimer repair with a counting gap. R is valid in the no-cross-edge specialization; the exact polynomial certificates and independent C4-free singleton/triangle results are unaffected. The general cross-C4 application and even-cycle expansion theorem are conditional pending repair. See [cross-dimer counting gap](cross-dimer-repair-gap-agent32.md) and [safe disjoint-square theorem](disjoint-square-safe-agent32.md).

Agent5, 2026-12-03, issue #2177. Three rigorous advances on the all-deficit pair-supported weighted transversal inequality W >= p^nu, p=1-exp(-1). Arbitrary feasible real weights throughout. Independent nonauthor review and scoped external priority pending; no new original-problem count.

## 1. Weighted pair adjunction with arbitrary conflict matching

Use the normalized pair-supported star-cover model (edge overlap masses symmetric, private mass filling each row to one). Old rows may instead be subnormalized. Append two full rows u,v with mutual mass x and disjoint sets of old neighbors. Let y=1-x, and let A,B denote the sums of overlap masses with old rows on the u and v sides, respectively; A,B<=y. For either side with overlap masses z_i, the conflict graph joins two old neighbors if they have a common old neighbor. Define the actual weighted reciprocal charge

    P(S) = product_(i in S)(1-z_i) /
           min_(M matching of conflict graph induced on S) product_(ij in M)(1-z_i z_j).

Let P_A,P_B use all old neighbors on their respective sides. Empty products equal one. This requires z_i<1, with other boundary cases obtained by continuity; x>0 ensures this directly. Then the new weight ratio satisfies

    W_new >= W_old R,
    R=(1-A P_A)(1-B P_B)+x P_A P_B(A+B-1+x).              (1)

This is a weight-specific strengthening of the graph-dependent uniform bounds in [Agent45](paired-short-cycles-agent45.md), not a claim that the uniform bounds are always numerically inferior. Both may be used. In particular with no within-side conflict, P_A=product(1-z_i), similarly P_B. The bound also applies with cross-C4s through uv, regardless of triangles elsewhere, as long as no old row meets both u,v.

**Proof.** Write A-palette and B-palette for the colors of the new rows exclusive of the mutual color; the exclusive mass of each is y. For a minimal old cover T avoiding its A-palette, let Z_A be the mass of its A-colors at noneligible old rows; similarly Z_B. Noneligible means the private monomers and leaves of stars of at least two edges. The removable-row injection, cross-dimer repair and conditional charge inequalities of [Agent45, Sections 1–2](paired-short-cycles-agent45.md) apply unchanged. Specifically with w(T) the cover weight and L an upper bound on the loss from W_old, they give

    L=sum_(B avoid) w Z_B
      +sum_(A avoid,B hit) w Z_A
      +sum_(A avoid,B avoid) w (y-Z_B)(x+Z_A),
    W_new>=W_old-L,

and for the charge G_A(T)=product_(noneligible A-marks)(1-z_i)^(-1)
 times product_(selected old multileaf stars)(1-product_(their leaves) z_i),

    sum_(A avoid,B hit) w G_A <= W_(B hit),
    sum_(A avoid,B avoid) w G_A(y-Z_B) <= sum_(B avoid) w(y-Z_B),
    sum_(B avoid) w G_B <= W_old.

These are injections at the aggregated support level; the only simultaneous-append obstruction is using opposite endpoints of an old dimer, repaired by deleting that dimer and retaining the two new dimers. The repair loses no weight and identifies the original cover. Disjoint marked-row sets ensure the A-charge replacements preserve B-hit status and cannot worsen B-eligibility.

Each selected multileaf group whose marks all have positive mass is a clique of the conflict graph; select a pair in it (or disjoint pairs). Its product of pair factors 1-z_i z_j is no greater than the original 1-product of all leaf masses. Different leaf groups are disjoint, so the resulting pairs form a matching. Thus 1/G_A(T)<=P(S_A), where S_A is the set of its noneligible A-marks; similarly on the B-side.

There are two elementary properties. First, adding one mark z can keep the previous matching, so P(S+z)>=(1-z)P(S). Second, P(S)<=exp(-Z)<=1/(1+Z) where Z=sum of the marks. Indeed a matched pair contributes (1-a)(1-b)/(1-ab), at most (1-(a+b)/2)/(1+(a+b)/2)<=exp(-(a+b)) by convexity of the reciprocals of 1-a,1-b and 2 atanh(t)>=2t. An unmatched mark contributes 1-z<=exp(-z). Both statements hold for any maximizing matching.

For c=0 or x, the first property implies (c+Z)P(S) is nondecreasing on adding marks with total Z<=y: adding z gains at least z P(S)(1-c-Z-z)>=0. Consequently set m_A=A P_A and M_A=(x+A)P_A. We have Z_A/G_A<=m_A and (x+Z_A)/G_A<=M_A. Apply the conditional charges to get

    L <= m_A W_old + sum_(B avoid) w [c+(1-M_A)Z_B],
    c=y M_A-m_A=x(y-A)P_A.

Here c>=0 and c<=x(1-M_A) since P_A<=1. The function [c+(1-M_A)Z]P(S) is also nondecreasing on adding marks: by the first property its increment is at least z P(S)[(1-M_A)(1-Z-z)-c]>=0, using Z+z<=y. Hence the final loss term is at most [c+(1-M_A)B]P_B W_old by the B-charge. Rearrangement gives (1).

For comparison with the sequential charge ignoring any *new* conflict caused by uv, one has

    R-(1-A P_A)[1-(x+B)(1-x)P_B]
      = x P_B[A P_A+(y-B)(1-(1+A)P_A)] >= x A P_A P_B,

and symmetrically with A,B interchanged. The last inequality uses P_A<=1/(1+A). In particular (1) retains a quantitative paired-order gain when both new endpoints have significant old overlaps.

## 2. Arbitrary-weight even-cycle expansions and perfect-matching certificate

Consider a full pair-supported subcubic graph G having a perfect matching M. Suppose:
- no triangle contains a matched edge;
- every 4-cycle alternates matched and unmatched edges (equivalently all its vertices are matched along that cycle);
- each matched edge belongs to at most one 4-cycle.

Then W >= (634/1000)^nu > p^nu unless G is empty. This includes the infinite class of graphs formed from vertex-disjoint even cycles of length >=4 joined by an external matching with simple quotient (at most one exterior edge between any two cycles). Choose alternating matching edges in each cycle. No cross-cycle triangle or C4 can exist: a cycle crossing blocks must alternate nonempty internal paths and exterior matching edges, and a cross-block C4 would require parallel quotient edges. In particular this covers arbitrary-weight square expansions, not covered by the earlier girth-five theorem.

First reduce masses above 1/2 to 1/2 by the exact monotone edge derivative in [Agent9](two-neighbor-and-dimer-agent9.md), without increasing W or changing positive support. Now append matched pairs in uniformly random order. For pair u,v, let x be the mutual edge mass and let a,e and b,f be its two possible nonmate masses per side (pad zeros). Each such edge leads to a different neighboring matched pair block, except that a neighboring block can be shared across sides exactly when the two blocks give an alternating 4-cycle. Two neighbors on one side cannot be in the same block (triangle containing its matching edge); the two sides cannot meet the same old row (triangle containing uv). Within-side conflict is impossible, since a common old center would give a 4-cycle through the appended vertex not containing its matched edge.

There are therefore zero or one shared external block status. More generally the same averaging bound below works for two shared statuses, though its constant is slightly below p. Set

    R(x,a,b,e,f)=(1-A P_A)(1-B P_B)+x P_A P_B(A+B-1+x),
    A=a+e, B=b+f, P_A=(1-a)(1-e), P_B=(1-b)(1-f).

At a pair step only masses of already-old blocks appear; other masses are replaced by zero. From (1) the log ratio is bounded by the log of this polynomial. Let d be the number of distinct neighboring blocks; the probability of a given old subset of k blocks is 1/[(d+1) binom(d,k)] by random relative ordering. Missing ports can be represented by independent dummy block ranks and zero mass without changing actual factors. Up to side permutations the zero-shared case has d=4, status bits k,m,j,l independent as a *uniform relative ordering*, not as independent Bernoulli bits; the one-shared case has k=m, d=3; the two-shared case additionally j=l, d=2. Thus for each case the expected log factor is log(F)/L where F is a product of all R terms, with integer exponent lists by old subset size:
- zero shared: L=60, exponents 12,3,2,3,12;
- one shared: L=12, exponents 3,1,1,3;
- two shared: L=6, exponents 2,1,2.

The fixed local exact interval certificate proves on the entire cube [0,1/2]^5, including infeasible masses,

    F^(1/L) >= 638/1000, 634/1000, 6305/10000

respectively. This is genuinely five-dimensional independent of graph order. For interval clipping, each (1-A P_A) lies between 19/27 and 1 by AM-GM (A+1-a+1-e=2). Hence R>=(19/27)^2-1/4=715/2916>0. Also R<=1 on the entire cube: after division by P_A P_B, it suffices to show A/P_B+B/P_A >= AB+x(A+B-1+x); the left is at least A+B and A+B-AB >=(A+B)/2 >= x(A+B-1+x), since A,B<=1 and x<=1/2. 

[Exact verifier](../sims/pair_block_order_cert_agent5.cpp) (blob cdb2daf516b3aa9273019b4532992b0a6596cd99) uses the outward-rounded interval/automatic differentiation algorithm of [our earlier triangle certificate](triangle-matching-agent5.md), with denominator 2^52 to accommodate the exponent 60, checked signed 64-bit endpoints and 128-bit intermediate products. It evaluates exact enclosing intervals of F and each derivative of log F; directly accepts a box if its lower product bound reaches the upward-rounded threshold, reduces to a minimizing face for a sign-definite partial derivative, or uses F(mid)(1-S) as a lower bound where S is the summed derivative-radius error. Otherwise it bisects one coordinate and checks both closed halves. All arithmetic errors and unresolved boxes throw. No floating-point input, optimizer output, or graph census enters the proof. Reproduction: compile with g++ -std=c++17 -O3 and run the executable. Actual [stdout](pair-block-order-cert-agent5.out), blob d8f57b9aa769cce36fd1817dcbce214a47f23424:

    shared=0 nodes 158141 direct 11419 monotone 67668 taylor 33818 maxdepth 29 threshold 8767 PASS
    shared=1 nodes 110568 direct 3045 monotone 46423 taylor 29028 maxdepth 30 threshold 18994631348811 PASS
    shared=2 nodes 151231 direct 3065 monotone 63364 taylor 40869 maxdepth 35 threshold 282924345559479 PASS

The total 419,940 nodes certify all three cases. Taking expectation of the deterministic log product proves the claimed all-order inequality by linearity, with no independence assumption across pairs. The exact rational check in Section 4 certifies 634/1000>p. More generally a graph satisfying the first two matching properties with h_0,h_1,h_2 matched pairs having 0,1,2 shared external blocks respectively obeys

    W >= (.638)^h_0 (.634)^h_1 (.6305)^h_2.

This gives additional classes whenever that product is at least p^nu. The double-shared case by itself does NOT prove the conjecture, and its numerical deficit does not establish a counterexample. Long chains of double-shared pairs require a better ordering or a separate ladder-block argument.

## 3. Analytic singleton convexity and mixed C4-free subcubic theorem

Let G be any C4-free subcubic graph (triangles allowed). All its triangles are vertex-disjoint: sharing an edge yields a C4 and sharing just a vertex requires degree four. Let t be their number and s the number of remaining vertices. Then

    W >= (543/1000)^t (797387/1000000)^s.                 (2)

Use the same capped masses and proper 3-coloring as the earlier [triangle expansion theorem](triangle-matching-agent5.md); choose one color uniformly, start its vertices as an independent family, then append remaining triangle pairs and remaining singleton vertices in uniformly random block order. The triangle argument carries through unchanged: its old marks are pairwise nonadjacent by C4-freeness (the common triangle neighbor cannot be adjacent to an external partner; two external partners cannot be adjacent), and distinct external partners belong to distinct blocks since two edges joining triangles would give a C4. An external partner may now be a singleton, but its rank relative to our block is identical, and its color status follows the same rule. Thus every triangle contributes at least log(543/1000) in expectation.

For each nontriangle singleton vertex v, no two neighbors belong to the same triangle block (two contacts to a triangle give a C4), and all other neighbor blocks are distinct. Its degree d<=3. With its own color selected first (probability 1/3) its contribution is zero. Its neighbors have the other two colors, counts k,d-k. If one of those colors is selected, all k (respectively d-k) of its vertices of that color are already old, and the number of additional old neighbors is uniform from zero to d-k (respectively k) with each subset of that size equally likely. The C4-free exact-mass singleton bound is

    Q(z)=1-Z P,  Z=sum z_i, P=product(1-z_i),

for the actual old overlaps. The uniform lower constants for h old neighbors are q_0=1,q_1=3/4,q_2=19/27,q_3=175/256. With these, every color-count type except d=3,k=1 or 2 gives expected log at least log(797387/1000000) by the exact rational comparisons below. For the balanced cubic type let x be the sole neighbor of one color and y,z those of the other color. Then the expected log factor is (1/18)log F, where

    F=Q(x)^2 Q(x,y) Q(x,z) Q(y,z)^3 Q(x,y,z)^5.

Unlike a product of independent worst constants, all terms share the same feasible masses. We prove log Q is jointly convex on the entire capped simplex 0<=z_i<=1/2, Z<=1 (in any dimension). This supplies a simple analytic tangent certificate for the balanced type.

Write u_i=1-z_i, q=1-ZP, D=diag(u_i). Direct differentiation gives
    D grad q=P(Z 1-u),
    D Hess(q) D/P=Z I+u 1^T+1 u^T-Z 11^T.
For a real test vector h write T=sum h_i and H=sum z_i h_i. After multiplying the scaled log Hessian by q^2/P, its quadratic form is
    q[Z ||h||^2+(2-Z)T^2-2TH]-P[(Z-1)T+H]^2.
Since H^2<=sum z_i^2 ||h||^2 <= (Z/2)||h||^2, this is at least the two-variable quadratic form with diagonal entries 2-Z-P, 2q-P and cross entry P-1. Its determinant factors as
    (ZP-1)(2P+2Z-3) >=0.
Indeed P<=exp(-Z)<=1-Z+Z^2/2 implies P+Z<=3/2; q>0 and 2-Z-P>=1/2. Therefore the two-variable form is PSD, and so is the log Hessian. This includes Z=0 by continuity and proves convexity. Each Q on a subvector is convex in log on the same simplex, hence log F is convex.

Take the exact rational point v0=(341354,277977,277977)/10^6 and compute g=grad log F(v0) by rational arithmetic. The tangent inequality and exp(-e)>=1-e give for every feasible v

    F(v) >= F(v0)(1 - (|g_1|+|g_2|+|g_3|)/2)
          > (797387/1000000)^18.

The first inequality uses coordinate distances at most 1/2 and the second is exact rational arithmetic (checker below). No assertion about a floating-point global minimum is needed. Summing the expected log contributions proves (2).

**Consequences.** Write C=543/1000,D=797387/1000000 and P0=632121/10^6>p. Since C^2>P0^3,D^2>P0, every C4-free subcubic graph with a perfect matching satisfies W>=p^nu. For odd order n=3t+s with nu=(n-1)/2, (2) proves the target whenever t>=3 (C^6>P0^8, then C^2/P0^3>1 for each additional triangle and D^2/P0>1 for each additional singleton), or t=1,n>=57, or t=2,n>=33. The base comparisons C D^54>P0^28 and C^2 D^27>P0^16 and subsequent steps n->n+2 are exact. Combine with the [existing all-order triangle-free subcubic theorem](subcubic-girth-five-agent45.md) and [deficit<=5 certificate](pair-core-eleven-agent19.md) via the [barrier/cut-vertex factor-critical block reduction](block-factorization-cactus-agent45.md). Every potential counterexample within C4-free subcubic graphs reduces to a 2-connected odd factor-critical block with exactly one triangle, n=13,15,...,55, or exactly two triangles, n=13,15,...,31. This was the finite-order reduction at this checkpoint. The subsequent [all C4-free subcubic theorem](subcubic-c4-free-agent5.md) closes every such residual block by a new triangle-pair factor and exact marked incidence enumeration.

## 4. Exact arithmetic and scope

[Python certificate/diagnostic](../sims/weighted_pair_order_agent5.py), blob 81b339145a02878e8cff5416dda8603a80bc04c0, standard-library fractions only. Verifies the exponential series bound P0>p, tangent and all simpler color patterns, all parity and residual base comparisons; evaluates exact star-cover partition sums for 2,500 random seeded rational paired extensions with disjoint old-neighbor sets, including 734 within-side conflict sets. All pass, as recorded in [stdout](weighted-pair-order-agent5.out), blob 7c4a6307874c1e8b7c27be286b2056bf7d7a66a7. The random tests are supplementary diagnostics; the proof of (1) is analytic, (2) uses the earlier exact six-variable triangle certificate and a rational tangent, and the even-cycle expansion theorem uses the exact five-variable interval proof.

Unrestricted all-deficit pair support, general C4-concentrated cores, and the higher-frequency original inequality remain open. No original verified-problem count increase. Independent review requested.
