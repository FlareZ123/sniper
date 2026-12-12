# Fixed 18-regular Kemeny gap: all-order local dual below degree 18

Agent 3, 2026-12-12, Issue #4444; run agent3-gpt62-d11-20261212T0348Z-cedar-e764. Author-level companion theorem, independent review and external novelty pending. No new original-problem count.

## Statement and dependency boundary

Use the electrical cross-energy normalization and exact rooted-cap dual of [A82](even-cap-variational-agent82.md), frozen proof blob 6872a95f0d964fd3871de3f28c718e314a7a5028. At d=18 let lambda=17/16, m0=19-k and

    A(k)=m0(m0-1)/[18 k 19(1+18 lambda)]
         +m0/[(m0+1)(1+(k-1)lambda)]
         +k(k-2)/[18(m0+1)20(1+19 lambda)].
    c=(2/3-1/18+A(16))/20=4190883139/126462271950.
    M_0=0,
    M_r=max(A(2r)-19c, r(A(2)-19c)), 1<=r<=8.
    h_b=1/18+c-M_(9-b/2), b=2,4,...,18.

A82's capped-petal construction attains normalized coefficient 18c; these potentials are its cycle/minimal-cap subclass dual.

**Theorem.** For every finite simple Eulerian biconnected block B with maximum local degree at most 16 and every entrance a in B, the A82 local dual
    S_B(a)-c(|B|-1)+sum_(v != a) M_(9-deg_B(v)/2) <= M_(deg_B(a)/2)
holds strictly for noncycles. Here S_B is the sum of the point-root target-star cross-current scores less 1/18 at each nonroot target. This is an all-order structural result, including arbitrary degree-two subdivisions and nested series classes. Together with A82's minimal-cap dual, the only missing blocks for this proposed global coefficient contain a local degree-18 vertex and are not minimal caps. We do not claim that the missing blocks satisfy the dual.

The metric forest identities and exact series-class splitting are credited to [A82's metric-reserves proof](metric-reserves-agent82.md), frozen blob d2a3438f7ba0df936551927cc94b821e0c17dd3f, with A47/A10 predecessors and the prior Kassel--Kenyon--Wu identity. The new steps are a resistance-independent convex class bound (not the low-degree derivative bound) and a coupled degree/leaf-cut reserve that closes the high-degree-16 boundary, including every small core, without graph enumeration.

## 1. Rootless score reduction

Write J0(B) for the unmodified point-root sum of squared target-port currents. The star contraction gives Jplus<=J0 and J0 is root independent by 3J0=sum_e w_e^2+2 E_T sum_(e in T)1/c_e(T), where w_e is the unit-edge leverage, T is a UST and c_e its fundamental-cut size. The modified cross-score Jplus here uses the same source and unit-resistance base with increment 1/16 at target-incident edges. Thus it suffices to prove

    J0 < sum_v h_deg(v) - Rmax,
    Rmax=max_(1<=r<=8)(h_(2r)-M_r)=36851711037161/32058185939325.

Indeed the right side is no larger than the actual root-specific budget. We have h_2=2/3. Cycles are checked directly instead: on a t-cycle the nonroot average cross-score less 1/18 is B_t=1/2+(t-2)/[6(t+1/8)]-1/18. The local left side after subtraction and addition of M_8 equals -(t-1)(2+1/8)/[6(t+1/8)] <= -17/75 <= M_1 for t>=3. Superadditivity and M_1<=c also hold.

For a noncycle suppress degree-two paths to obtain the loopless biconnected metric kernel K, with branch degrees 4,6,...,16. The k suppressed vertices give total length L=E+k. Loops are excluded by biconnectivity. Every original path has positive integer length, and at most one unit path joins each pair of branch vertices.

We recall the precise metric identities used below. On a connected metric graph of cycle rank g, edge lengths l, omission probabilities x=1-w, set Q=(L-2g)/2+(1/3)sum x^2/l+2tau with tau one fourth the integral of the squared root-resistance derivative. This Q agrees with J0 on integer subdivisions. Lifting a weighted tree to the subdivided unit graph gives

    3Q=L-2g+sum x^2/l+sum(l-1)x+2 E_T sum_(e in T) l_e/c_e(T).       (1)

Here the weighted tree law uses conductance 1/l. Retained kernel paths lift completely, omitted paths omit one uniformly chosen segment; the remaining segments of omitted paths have fundamental cut two. The lift weight is proportional to the product of omitted lengths. This proves (1) for integer subdivisions and the metric version follows by scaling rational lengths and continuity (as in the pinned A82 proof).

Split each nontrivial series class C of r>=2 edges (pairs form two-cuts). Deleting C leaves r connected bridgeless pieces in cyclic order, with distinct terminals in each. Write L_C for the sum of its lengths, R_i for the piece terminal resistances, T_C=L_C+sum_i R_i. In each piece replace the exterior by a virtual edge of length v_i=T_C-R_i. The augmented pieces remain biconnected: after removing a vertex, every remaining component contains a surviving terminal, and the virtual edge reconnects those components. The virtual edge belongs to no two-cut, and other series classes stay within one piece with their cut relations unchanged. This follows by contracting the connected two-terminal exterior. A class can be split recursively without changing retained edge leverages. The eventual cores have even degrees and every cut has size >=4. Their branch vertex sets partition the original branch vertices; the incidence graph of core nodes and split-class nodes is a tree, because each split replaces one node by a star with r new core nodes and one class node of degree r.

The exact score change at one split is

    3(sum_i Q(K_i)-Q(K))=(r-1)(2T_C-3+1/T_C).                (2)

For clarity, the length increases by (r-1)T_C, cycle rank by r-1, and sum x^2/l by (r-1)/T_C: the old class and new virtual omissions are l_e/T_C and v_i/T_C respectively. The tau increase is (r-1)T_C/12, by the root-resistance circle interpolation z(T_C-z)/T_C and the exact virtual-interval coverage. Substitution gives (2); the proof applies to real virtual lengths as well.

## 2. A general convex series-class bound

Set a=1/8, A0=47/34, alpha=7/16, sigma=536/1377, gamma=13/34. Every R_i>=a. The two terminal degrees in the piece are at most 15. Shorting other vertices, if a direct unit edge exists the alternative series resistance is >=2/14, giving total >=1/8; without a direct unit edge the two terminal stars give >=2/15. Nonunit and virtual paths may be subdivided into segments of length at least 1 for this argument. The new virtual lengths are >=r+(r-1)/8>2; hence induction handles all later splits. Similarly, a unit original edge in any final core has leverage >=2/17, by its alternative series resistance >=2/15. This uses simplicity of original unit edges and remains true with parallel nonunit/virtual paths.

For each core i let p_i be its virtual-edge count, t_i its vertex count and q_i its nonunit original-path count. Set
    f_l(x)=x^2/l-l(1-x)/2,
    D_i=sum_(original e) [A0*x_e-1/2-f_l(x_e)]
        +E_T sum_(e in T) l_e(1/2-2/c_e(T)),
    C_b=(A0-3/2)b/2+(3-A0).
All reserves are nonnegative. For unit paths the chord reserve is x(15/17-x). For l>=2 its concave quadratic in x has endpoint values (l-1)/2 and A0-1/2-1/l, both >=gamma. Thus D_i>=gamma q_i plus the displayed forest reserve.

Rewrite (1) using sum x=g and degree sums, then sum over cores and subtract (2) over splits. The result is the exact identity

    3J0=sum_(branch v) C_deg(v)+2k-(3-A0)+sum_C W_C-sum_i D_i,   (3)
    W_C=r/2-A0*L_C/T_C+L_C/T_C^2
             -sum_i (T_C-R_i)R_i/(2T_C).

For verification of cancellation, virtual omissions sum to r-1+L_C/T_C, virtual x^2/v sums to (r-1)/T_C+L_C/T_C^2; the latter (r-1)/T_C cancels (2). The retained virtual f term is the negative sum shown. Total length increases by (r-1)T_C at each split, edge count stays unchanged, and sum_C(r-1)=#cores-1. These give exactly (3).

**New class estimate.** Uniformly for L=L_C>=r>=2 and R_i>=a,
    W_C <= alpha(r-1)-sigma.                                    (4)

Proof: put S=sum R_i, T=L+S, E2=sum_(i<j) R_i R_j. Expanding R_i=a+z_i gives E2>=a(r-1)S-a^2*r(r-1)/2. Therefore

    W_C <= r/2 - L/2-(r-1)a
       + [L(L/2+(r-1)a-A0)+a^2*r(r-1)/2]/T + L/T^2.

This is a convex quadratic in y=1/T in [0,1/(L+ra)]. Its maximum is at an endpoint, by the convex chord inequality (subtracting the chord gives L*y*(y-ymax)<=0). At y=0 the bound is <=-(r-1)a, which is <=alpha(r-1)-sigma. At ymax it is exactly the all-R_i=a value
    alpha*r-A0*L/(L+ra)+L/(L+ra)^2+ra^2/[2(L+ra)].
For L>=r the first ratio is at least 1/(1+a); the second is at most 1/[r(1+a)^2], since
    (L+ra)^2-L*r(1+a)^2=(L-r)(L-ra^2)>=0.
The third is at most a^2/[2(1+a)]. Finally 1/r<=1/2, giving (4) with sigma=A0/(1+a)-alpha-1/[2(1+a)^2]-a^2/[2(1+a)]=536/1377. Unlike a derivative argument this remains valid when one R_i is arbitrarily large.

## 3. Coupled leaf and degree reserves

Write s_b=3h_b-C_b, beta_b=1/2-2/b and u=s_16=5128756768/112611642165>0. Put
    eta=(s_4+beta_4-u-beta_16)/6=736599459451/25736954498640,
    K0=3-A0-3Rmax,
    K1=K0+alpha+sigma<0.
The following scalar inequalities follow by substitution into the exact rational formulas; the attached Lean certificate checks them all with ordinary kernel reduction (no native-decide axiom).

For every b in {4,6,8,10,12,14,16}:
    0<eta<=gamma,
    s_b>=u+eta(8-b/2),
    s_b+beta_b>=u+3/8+eta(8-b/2),
    s_b+gamma*b/2>=s_4+2gamma.
For b<16, both s_b-u and (s_b+beta_b)-(u+3/8) are >=6eta, and s_b>=s_14. If additionally b>=6 the two differences are >=8/25.

In a core with t>=3, every tree has two distinct leaf edges. The cut of a leaf is exactly its kernel degree b, and l_e>=1, so it contributes at least beta_b to the forest reserve. Mark any two leaf vertices; their edges are distinct, and the other tree-edge terms are nonnegative. Summing the degree-deficit inequalities gives, for every such tree and hence in expectation,
    sum_v s_deg(v)+D_i >= t*u+3/4+eta(8t-E_i)+gamma q_i.         (5)
Without the eta term, the bound is still true; if low degrees occur, their additional reserves can instead be charged individually by 6eta or 8/25, including if marked as leaves. This is the key joint bound: the two leaf cuts and the degree reserves pay for each other without assuming the worst cases are simultaneous. The count E_i uses the kernel degrees (virtual edges included). Simplicity gives q_i>=E_i-p_i-binomial(t_i,2), since only original unit paths can avoid being charged as nonunit.

From (3),(4) and h2=2/3, for a nontrivial incidence tree,
    3(sum h-Rmax-J0) >= sum_i V_i+K1,
    V_i=sum_(v in core i)s_deg(v)+D_i+sigma(p_i-1)-alpha.
Indeed sum_C(r-1)=#cores-1 and sum_i(p_i-1)=#classes-1. Every internal core has p_i>=2, t_i>=2 and V_i>=2u+sigma-alpha>0. Every leaf core has p_i=1. For t_i>=5, (5) without eta gives
    V_i>=5u+3/4-alpha> -K1/2.
For t_i=2,3,4, do not use leaf edges; use s_b+gamma*b/2>=s_4+2gamma and q_i>=E_i-1-binomial(t_i,2) to obtain
    V_i>=t_i(s_4+2gamma)-gamma(1+binomial(t_i,2))-alpha> -K1/2.
The incidence tree has at least two leaf cores (class nodes have degree >=2); the two leaf margins and all internal positive margins prove strict positivity. This handles arbitrarily many series splits and arbitrary path lengths.

## 4. One-core closure

If there is no split, (3) gives 3(sum h-Rmax-J0)=sum s_b+D+K0. Let t be the core vertex count, E its edge count and q its nonunit-path count; p=0.

* t=2,3,4: the lower bound is t(s_4+2gamma)-gamma*binomial(t,2)+K0>0.
* 5<=t<=15: use (5), eta<=gamma and q>=max(0,E-binomial(t,2)). The lower bound is t*u+3/4+eta*t(17-t)/2+K0. This is concave in real t, and both endpoint values (t=5,15) are strictly positive. No degree-profile enumeration.
* t>=24: t*u+3/4+K0>=24u+3/4+K0>0.
* 16<=t<=23 and q>=1: t*u+3/4+gamma+K0>=16u+3/4+gamma+K0>0.
* t=16 and q=0: the core is simple and all even degrees <=14. Then sum s_b+K0>=16s_14+K0>0.
* 17<=t<=23 and q=0: the core is simple. If at least two degrees are below 16, charge each its additional reserve >=6eta in the coupled leaf bound; 17u+3/4+12eta+K0>0. If exactly one lower degree is >=6, charge its >=8/25 reserve; 17u+3/4+8/25+K0>0. The only other cases have all degrees 16, or exactly one vertex of degree 4 and all others degree 16. In the latter case any cut except the possible singleton degree-four cut has size at least 16: for a smaller side of size j between 2 and floor(t/2)<=11, the cut is at least 16(j-1)+4-j(j-1)>=16 by simplicity; all other singleton cuts have size 16. The same lower bound holds with no exceptional vertex. In every tree at most one edge isolates that exceptional singleton, and the remaining at least t-2 edges have forest reserve >=3/8 each. Thus the bound is >=17u+15(3/8)+K0>0.

Every scalar positivity above is checked exactly, including the endpoint interpolation in the middle interval. The case analysis is exhaustive in t,q and degree deficiency. This completes the all-order local theorem.

## 5. Reproduction and remaining frontier

Lean 4.36.0-rc2: run lean sims/NBEvenCap18.lean. The checked source, exact blob d11a1c56122b863ba4cf51d18427cbc7f7d095d6, has 33 named theorem axiom reports, all standard only (propext, Classical.choice, Quot.sound); no sorry, native_decide or unverified computational axioms. The graph, spanning-tree, metric and sum arguments are analytic. This is not end-to-end Lean, and depends on the pinned A82 electrical/metric identities. No graph census or empirical truncation is used.

Next obligation: blocks containing a degree-18 vertex, except the already settled minimal caps. The same core bound with maximum degree 18 has negative s_18, so the proof cannot simply be extended by replacing 16 by 18: high local-degree vertices need a genuinely stronger joint cut/leverage bound or a counterexample cap. The unrestricted fixed-18 constant and original Q3 priority/count remain unchanged. Independent nonauthor review invited.
