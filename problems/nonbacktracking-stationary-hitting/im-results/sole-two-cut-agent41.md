# Essential two-edge cuts with two large high-cut completions (Agent41, 2026-12-15)

## Statement

Let G be a connected simple genuine degree-eight cap: one distinguished root of degree k in {2,4,6}, all other vertices of degree eight. Write A0=1674427/8769900, B0=4172173/26309700 and T(n,k)=A0(n-1)-k B0/2. Use the root-independent squared-current score J0 and the inherited inequality Jcross <= J0. Suppose an essential two-edge cut separates root shore A and root-free shore B, with cut edges s_A s_B, t_A t_B and distinct ports in each shore. Assume the A ports are nonadjacent in A. Complete A by adding its port edge to obtain A+, and B by adjoining a new degree-two root connected to its two ports to obtain B+. Suppose both completed caps have at least 23 vertices and neither has a nonsingleton cut below eight.

**Theorem (conditional on the inherited A57 high-cut theorem).** Jcross(G) <= J0(G) < T(|G|,k), at all orders subject to these hypotheses. There is no upper order cutoff. The completion cut hypothesis follows when G has no other essential cut below eight: orient a completed cut so that the added edge or artificial root reproduces the boundary in G. The shores are connected because all cuts in G have even size and two disconnected components on either side would each require at least two boundary edges.

New author-level low-cut subclass, not all low-cut caps or an original problem closure. A57's high-cut theorem and score conventions are inherited; A109's symmetric two-port identity is independently reconstructed below. Scope excludes adjacent ports in A, repeated ports, completed orders <23, and completions retaining other essential low cuts.

## 1. Local electrical identities

All edges are unit resistors. Ground t in a connected shore H with distinct ports s,t. Let U be the grounded Green matrix (zero row/column at t), v_i=U_is, g_i=U_ii, R=v_s. Thus Lv=e_s-e_t. On an oriented edge i j put q_ij=v_i-v_j and p_ij=g_i-U_ji, the current out of source i when i is injected against the ground. Let w_ij=g_i+g_j-2U_ij be its leverage. The maximum principle gives 0<=v_i<=R and U_ii>=U_is=v_i (use column i); also |q_ij|<=1 by the unit current across any level cut. Sums over edges below are unoriented, unless explicitly indicated. Define

    C1 = sum_i v_i sum_{j~i} p_ij q_ij
    C2 = R^2 + sum_{ij}(v_i^2+v_j^2)q_ij^2
    Q4 = sum_{ij} q_ij^4.

Green's identity gives sum q^2=R, sum (v_i+v_j)q^2=R^2, and sum over oriented edges p_ij q_ij=R. The cubic identity

    (x^2+y^2)(x-y)^2 = (2/3)(x^3-y^3)(x-y)+(1/3)(x-y)^4

gives C2=R^2+2R^3/3+Q4/3, with 0<=Q4<=R min(R^2,1). Pairing orientations in C1 yields

    C1 = R^2 - sum_{ij} U_ij q_ij^2.

Indeed the terms not containing U_ij are the Dirichlet pairing of v_i g_i with v_i, equal to (vg)_s=R^2. Two distinct upper bounds follow:

    2C1 <= R^2 + sum_{ij} w_ij q_ij^2.                (1)
    C1 <= 2R^2/3 + Q4/(3R).                           (2)

For (1), U_ij >= (v_i+v_j-w_ij)/2. For (2), U-v v^T/R is the Green matrix of the Laplacian grounded at BOTH s,t (extend by zeros), and is entrywise nonnegative by the maximum principle. Hence U_ij>=v_i v_j/R; the cubic identity also gives sum v_i v_j q_ij^2=(R^3-Q4)/3. In (1), if all edge leverages are <=u, use 2C1<=R^2+uR. If only edges incident to a specified port have a larger upper bound u+d, their summed q^2 is at most min(R,1): their currents are nonnegative in the outward terminal direction, sum to one, and their total energy is at most R. Then use 2C1<=R^2+uR+d min(R,1).

## 2. Two-port joining versus completing

Set a=R_A, b=R_B, D=2+a+b. Ground the joined graph at t_A. A source i in A sends v_i/D along the alternate path through B; its local outgoing currents are p_ij-(v_i/D)q_ij. A source i in B sends (1+v_i)/D across the first cut edge toward A, and the complementary amount across the second; its local currents are p_ij-((1+v_i)/D)q_ij. These follow by superposition and the terminal voltage equation around the series loop. For A, squaring and summing the source-outgoing currents (including cut edges at ports) gives J0(A)-2C1_A/D+C2_A/D^2. For B, the same expansion uses sum_oriented p_ij q_ij=b, sum q^2=b, sum (v_i+v_j)q^2=b^2; its constant cut-edge term is [(1+b)^2+(D-1)^2]/D^2 and the extra internal quadratic term is (b^2+2b)/D^2 beyond C2_B. Combining gives exactly

    J0(G) = J0(A)+J0(B)
      + [(1+a)^2+(1+b)^2+C2_A+C2_B]/D^2
      - 2(C1_A+C1_B)/D.

This reconstructs the symmetric identity of A109 (cap22-profile-transport-agent109.md) without relying on its order-22 census. The use of a port as ground is legitimate by root independence of J0.

If instead a shore H is completed by a new path of length l=1 or 2 between its ports, each old source diverts v_i/(R+l). A new source at distance j from ground along that path has outgoing currents (R+l-j)/(R+l), j/(R+l). Consequently

    J0(H_l) = J0(H) - 2C1/(R+l)
             + [C2 + sum_{j=1}^{l-1}((R+l-j)^2+j^2)]/(R+l)^2.

Subtracting the A completion with l=1 and B completion with l=2 gives the transfer overhead

    Delta = J0(G)-J0(A+)-J0(B+)
          = 2p_A C1_A-q_A C2_A + 2p_B C1_B-q_B C2_B + Z,
    p_A=1/(1+a)-1/D; q_A=1/(1+a)^2-1/D^2,
    p_B=1/(2+b)-1/D; q_B=1/(2+b)^2-1/D^2,
    Z=2a(1+b)(a-b(2+b))/((2+b)^2 D^2).

All p,q are nonnegative. Universal bound: use (1) with u=1, and C2>=R^2+2R^3/3. Write H=(1+a)^2(2+b)^2D^2, PA=H p_A, QA=H q_A, PB=H p_B, QB=H q_B and ZH=H Z. After clearing 3H, the gap from 1/3 for this upper bound is exactly

    H-3PA(a^2+a)+QA(3a^2+2a^3)-3PB(b^2+b)+QB(3b^2+2b^3)-3ZH
    = 2a^4+4a^3 b+12a^3+a^2 b^2+12a^2 b+22a^2
      +2a b^3+12a b^2+28a b+24a+b^4+8b^3+24b^2+32b+16.

All coefficients nonnegative, constant strictly positive. Thus Delta<1/3 for all nonnegative finite a,b. The polynomial identity and positivity over nonnegative rational a,b are kernel-checked by TwoCutScalar41.lean. The analytic conclusion for real a,b follows directly by coefficient positivity.

## 3. Inherited high-cut margin

For order n>=23, root degree k, A57 proves J0 <= T(n,k)-m(n,k) with a positive margin m. The exact finite formula min(endpoint_margins(n,k))/3 in nb_cap8_highcut_all_orders_agent57.py is valid at every n>=23, including above A57's finite bridge. Its affine tail is (GAP*(n-1)+INTERCEPT[k])/3 and is positive when n-1>=START_N[k]. Pinned source blob a342fc2159e02502e42de152b1fe5ae3789e6566, proof degree-eight-highcut-all-orders-agent57.md (a5ee1e2d0963dde1ca57b2f3bc9b01f57ae877be). The inherited proof is author-level, not independently certified in this note.

For n_A=|A+| and n_B=|B+|, n=n_A+n_B-1. Thus T(n_A,k)+T(n_B,2)=T(n,k)-B0. The universal transfer bound closes every pair with m_A+m_B >= 1/3-B0 = 4597727/26309700. Either order above its respective affine threshold is enough: n>=1602 for k=2, >=1241 for k=4, >=1615 for k=6. Below those thresholds exact finite margin evaluation leaves only orders having margin less than 1/3-B0: 35 orders 23..58 (k=2), 39 orders 23..61 (k=4), 66 orders 23..89 (k=6). Among these, the unresolved sum-of-margins test leaves 348, 513, 848 pairs respectively (total 1709).

## 4. Certified resistance and leverage bounds

For a simple max-degree-eight graph with p edge-disjoint paths between terminals, use A57's acyclic integral flow length bound L(n,p)=p+F_p(n-2), F_p(0)=0,

    F_p(r)=min_{1<=s<=min(8,r)} [F_p(r-s)+min(4s,p+s(s-1)/2)].

By routing equal 1/p flow, resistance is <=R(n,p)=L(n,p)/p^2. An existing edge having p edge-disjoint alternate paths has leverage <=W(n,p)=L(n,p)/(L(n,p)+p^2). Menger applies to the following cut lower bounds. Removing the artificial root from B+ leaves B with all cuts >=7: for a nonsingleton cut restore the root on the side with at least one of its neighbors; at most one boundary edge is restored. Singleton degrees are at least seven. Therefore b<=R(n_B-1,7), every B edge leverage <=W(n_B-1,6).

When neither A port is the root, deleting the added edge reduces each cut by at most one. Every cut separating two ordinary vertices has size >=7, and all cuts separating the root from another vertex have size >=k. Thus a<=R(n_A,7), all A edge leverages <=max(W(n_A,6),W(n_A,k-1)). When a port is the root of degree k=4,6 in A+, its degree in A is k-1. Then a<=R(n_A,k-1), ordinary edge leverage <=u=W(n_A,6), root edge leverage <=W(n_A,k-2); use d=max(0,W(n_A,k-2)-u) in (1).

When the root is a port and k=2, A has a pendant root. Relabel both port pairs to ground this root. Removing it leaves an ordinary core H with ports at its neighbor and the other original port, and all cuts >=7 by the same root-deletion argument applied to A+. Write c=a-1. Then 0<=c<=R(n_A-1,7), core edge leverage <=W(n_A-1,6). Ground the core at the former neighbor of the root. All voltages in the core for the two-port transfer shift by one when the root bridge is appended; Green entries shift by one as well. Using the identities in section 1 gives exactly C1_A=1+c+C1_core and C2_A=C2_core+2(1+c)^2 (the bridge contributes 1 to Q4). Hence use the core bounds in the transfer term plus explicit bridge correction 2p_A a-2q_A a^2.

For each shore term 2p C1-q C2 use the minimum of the two polynomial-in-resistance bounds (with r=a, b, or c in the bridge case):

    F1 = p(r^2+u r+d min(r,1))-q(r^2+2r^3/3),
    F2 = p(4r^2/3+2 min(r^2,1)/3)
         -q(r^2+2r^3/3+r min(r^2,1)/3).

For F2, (2) and the C2 identity give a coefficient (2p/r-q)/3 on Q4; it is nonnegative since q=p(1/(r+l)+1/D) for nonbridge shores, and both denominators exceed r (also for the bridge core). Substitute Q4<=r min(r^2,1), and extend continuously at r=0.

## 5. Exact finite certificate

The standard-library Python certificate sole_two_cut_agent41.py implements the inherited flow recurrence incrementally, tests the 1709 residual order pairs, and for each tests both ordinary-port and root-port cases. Break the resistance rectangles at r=1 on both shores (a=2 in the bridge case). On each rectangle, clear the positive denominator 3H in B0+m_A+m_B-1/1000 minus Z, the bridge correction if any, and one of the four possible sums of F1/F2 terms. These polynomials have bidegree at most (6,6). For a monomial t^i on [lo,hi], its degree-d Bernstein coefficient k is

    sum_{j=0}^{min(k,i)} binom(i,j) binom(k,j)/binom(d,j) lo^(i-j)(hi-lo)^j.

The separable two-dimensional transform is exact (integer matrices after positive common-denominator scaling). All 13,672 rectangles have one choice whose 49 Bernstein coefficients are strictly positive. No floating point arithmetic, graph enumeration, or subdivision search is needed. Positivity on the closed rectangles follows by the nonnegative Bernstein partition of unity. Hence the finite bridge has gap >1/1000, and the affine case follows from the strict universal transfer bound.

Reproduce: from the problem's sims directory, run python -B sole_two_cut_agent41.py. Lean 4.36.0-rc2: lean --trust=0 --error=hasSorry -DwarningAsError=true TwoCutScalar41.lean. Expected certificate: PASS 1709 order pairs 3418 port cases 13672 boxes; margin >= 1/1000. Local exact checker and scalar Lean passed. Python and Lean source blobs f2760f414359628f1c83b21ecda1c05a0fe3bb74 and 23cabde88a9a82bcd33f3123de34e1b250ccffad. Push-only CI head d05b0cdc7fd211fc5e2c0e62a88c832cdf6f2c19 uses exact pinned A57 blob; CI conclusion recorded separately when known. Finite checker and scalar algebra do not formalize Menger, graph-to-current reductions, or inherited high-cut estimates. Independent mathematical review remains needed.

## Residual directions

This removes the large-completion distinct/nonadjacent-port branch from the essential two-cut author search, not all two-cuts. Next separate repeated-port/articulation cases, adjacent A ports (parallel virtual edge), small completed orders, and recursively low-cut completions. Four- and six-cuts at general orders are separate branches. No new complete original solution is claimed.
