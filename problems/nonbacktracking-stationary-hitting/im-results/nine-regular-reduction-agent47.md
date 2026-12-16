# Fixed 9-regular gap: all-order reduction to 84 finite profiles

Author: A47, 2026-12-14. Companion to Q3, issue #4444. **This reduction is completed by [the all-order degree-nine proof](nine-regular-all-agent47.md), which closes every residual below.** The present document preserves the first proof stage; the complete theorem is author-level, with independent review and scoped priority pending. No original problem count change.

## Statement

Let H be a simple biconnected graph of order s>=3, internal maximum degree 9, with k=sum_v(9-h_v) external incidences, h_v its internal degrees. Write m=(9s-k)/2 and define

    c = 23353397/235881360, ell = 26616989/235881360,
    eps = 1/1000000,
    A(s,k)=(c+1/9)s+ell(k-2)-1.

For every point entrance a, the desired local estimate is J_H(a)<=A(s,k)-eps*s, except the explicit equality cap (11,1). Here J is the base/modified incoming-current product in the earlier degree-seven proof. We prove it at every s>=96 or k>=26, and for all remaining s>=3,k>=1 outside the following 84 pairs:

    (10,2),(11,1),(21,7),(21,9),(22,8),(23,7),
    (24,2),(24,4),(24,6),(24,8),(24,10),
    (25,1),(25,3),(25,5),(25,7),
    (26,2),(26,4),(26,6),(26,8),(26,10),
    (27,1),(27,3),(27,5),(27,7),
    (28,2),(28,4),(28,6),(28,8),(28,10),
    (29,1),(29,3),(29,5),(29,7),
    (30,2),(30,4),(30,6),(30,8),
    (31,1),(31,3),(31,5),(31,7),
    (32,2),(32,4),(32,6),(32,8),
    (33,1),(33,3),(33,5),(33,7),
    (34,2),(34,4),(34,6),(34,8),
    (35,3),(35,5),
    (36,2),(36,4),(36,6),(36,8),
    (38,2),(38,4),(38,6),(38,8),
    (40,2),(40,4),(40,6),(40,8),
    (42,2),(42,4),(42,6),(42,8),
    (44,2),(44,4),(44,6),(44,8),
    (46,4),(46,6),(48,4),(48,6),
    (50,4),(50,6),(52,4),(52,6),(54,4).

The first two are the already understood dense neutral block and the unique one-port equality cap; they are retained in the list because the particular forest-only screen below does not discharge them. Thus this first-stage screen leaves 82 other profiles, all bounded in order and stub count. Their closure in the companion manuscript gives the asymptotic max Delta=c*n-2log_8(n)+O(1) by the earlier odd-regular argument, with no restriction on the original order n.

## Electrical ingredients and dependencies

Use [degree-seven reduction](seven-regular-reduction-agent47.md) (blob bc2bd9a628546b8da54c3067aa20f889d2888f20), [its completion](seven-regular-all-agent47.md) (47935aebd7f00cbba238ae00a1b5b1f658fdac4f), and [large odd degree proof](odd-regular-large-agent47.md) (105bcf0a7578b9fcf9bfb18e4b54e5d19376a14e). In their notation J<=J0 and

    3J0 = X+2F, X=sum_e w_e^2,
    F=E_T sum_{f in T}1/z_f,

where w_e is the unit-resistance effective resistance of edge e, T a uniform spanning tree and z_f the size of its fundamental cut. Foster gives sum w_e=s-1; the adjacent-endpoint shorting bound gives w_e>=a0=1/5. For any common upper bound U<=1 on w_e,

    X=(a0+U)(s-1)-a0*U*m-S_U,
    S_U=sum (w_e-a0)(U-w_e).

In particular S_1=E_T sum_{e not in T}(w_e-a0). The number of odd cuts in T is at least max(0,s-k)/2: at each vertex the number of incident odd fundamental cuts has the same parity as its internal degree, and at least s-k vertices have odd degree.

For an even baseline B>=8 put

    base_B=2(s-1)/B-max(0,s-k)/(B(B+1)),
    W_z=2/z-2/(B+(z mod 2)), 2<=z<B.

Then 2F<=base_B+E sum_{z_f<B} W_{z_f}. Subsets of the selected tree edges may be treated separately. For any connected shore of size t and stub sum j of a cut of size z, necessary conditions are

    t>=1, 0<=j<=7t, t-j=z (mod 2),
    t(10-t)-j<=z, 9t-j-z>=2(t-1).

The last two follow from simplicity and connectivity, respectively.

## Endpoint reserves

If e crosses a z-cut, short each shore except the endpoint of e and, if necessary, add internal conductance at the two endpoints to raise their degrees to 9. These operations only reduce resistance. Let x,y count the other cut edges at the two endpoints; x,y>=0 and x+y<=z-1. The grounded three-variable Laplacian has diagonal 9,9,h and off-diagonal -1,-a',-b', with a'=8-x, b'=y, h=7+z-2x. Its effective resistance between the endpoints is

    (16h-(a'+b')^2)/(80h-9a'^2-9b'^2-2a'b').

Minimizing over these finite integer options proves w_e>=1/5+E_z for z=2,...,8, with

    E_z=28/85,9/55,4/43,1/20,4/155,1/95,4/1555.

Use E_z=0 thereafter. These inequalities are also kernel-checked.

For a fixed T and selected cut edges, contract its remaining tree edges. The quotient is a tree of nonempty pieces X. At a piece let t be its size, j its stub sum, r its number of incident selected cuts with sizes z_i, u=sum z_i. Let p_i be the number of original graph edges joining X to branch i of the quotient tree. Then 1<=p_i<=z_i and D=sum p_i is the boundary size of X. Necessary constraints:

    max(2,t(10-t)-j,r)<=D<=min(u,9t-j-2(t-1)),
    D=u=t-j (mod 2); if r=1, D=u.

If t=1, D=9-j and u-D>=2(r-1), because deleting that vertex leaves the graph connected and there must be at least r-1 edges connecting its branches. Exactly p_i-1 of the p_i boundary edges are omitted from T. Each has leverage excess at least E_{z_i}. Charging half at the X endpoint collects at most the actual omitted-edge reserve globally (each original omitted edge has at most two endpoints), even when it crosses several selected cuts.

## All-order tail

Use B=8. For every feasible local piece with r>=1,

    sum_i (W_{z_i}/2 - (p_i-1)E_{z_i}/2)
        <= (79/1000)t+(172/1000)j+(422/1000)(r-2).

To prove the finite part, build a dynamic program for r ordered branches, recording (u,D) and maximizing the left side over (z_i,p_i), with 2<=z_i<=7 and 1<=p_i<=z_i. Enforce the necessary local constraints above. Outside t<=10, j<=4, r<=16 the crude bound (3/8)r implies the same inequality directly (the three integer tail inequalities are in the Lean file). The replay checks 140,928 feasible aggregate states in the remaining rectangle, exactly, using a common integer denominator. Summing over the quotient tree, where sum(r-2)=-2, gives

    3J0 <= chord(1)+base_8+max(0,.079s+.172k-.844),

where chord(U)=(1/5+U)(s-1)-Um/5. On the positive branch the gap after subtracting the desired strict margin is

    3(A-eps*s)-bound
    >= (44916973949/2948517000000)s
      +(310377677/5897034000)k-1359309059/982839000.

The two slopes are positive, and the positive-branch condition and strict gap hold at (s,k)=(96,0),(3,26). This proves the claimed all-order tail. The branch with no selected cuts causes no problem, since the maximum includes zero.

## Finite initial bounds

For s<=95 and 1<=k<=25, require k=s (mod 2), 0<=k<=7s and m<=s(s-1)/2. From the two-shore constraints obtain z0, a lower bound on edge connectivity. Use

    U=min(h/(h+1),(m-1)/(m-1+(z0-1)^2),2/max(2,20-s-k)),
    h=min(s-1,3 floor((s+k+2)/10)-1).

The shortest alternative path in H-e has disjoint closed neighborhoods at every third vertex, giving h from their total degrees (total deficit k+2). The second cap uses z0-1 edge-disjoint alternative paths and Cauchy-Schwarz, with total length <=m-1; the third cap uses common neighbors. Combine chord(U) with the forest bound 2(s-1)/z0 and the odd-cut correction when z0 is even. Also bound nonsingleton cuts by their minimum possible size b (both shore inequalities), capped at 9; maximize the singleton excess max(0,2/(9-j)-2/b) over total stub budget k using a knapsack. Take the minimum of all these bounds, the all-order bound, and 2(s-1). The initial residual has 414 pairs.

## Aggregate quotient-tree recurrence

Instead of enumerating graph topologies, the C++17 certificate uses a rooted tree grammar. The subtree state (S,K,z) represents a connected union of descendant quotient pieces of total size S and total stub sum K with parent cut type z. Enforce the shore constraints; relax complementary shore constraints except at the final root split. The subtree score includes all descendant weights and both half-endpoint charges on internal selected tree edges, and its own half-charge on the parent cut but not W_z. For a single piece, all z boundary edges cross the parent cut, so its score is -(z-1)E_z/2. Store also the independent uncharged maximum.

To join children at a piece (t,j), record the sum d of the parent-side p_i, the sum V=sum(z_i-2), and the parity of sum z_i. The only required distinctions are d<26 or d>=26 with parity, and V<7 or V>=7. Indeed t(10-t)-j<=25, and for a singleton D=9-j requires exact small d and V>=D-2<=7 after adding the parent. Therefore the recurrence uses d capped at 26/27 preserving parity, V capped at 7. The upper bound D<=9t-j-2(t-1) with capped d is relaxed in the safe direction. For a fixed parent cut z it suffices to take the smallest p in [1,z] satisfying the necessary lower bound and parity; the endpoint charge is nondecreasing. All actual quotient trees are included by induction in the subtree and forest recurrences. To finish choose a leaf of the quotient tree as root, require its own shore constraints, and test the opposite subtree. The empty selection has score zero. For nonsingleton-cut-only runs the leaf and its complement must each have size at least 2. Maximizing over the relaxed grammar can only increase the bound.

For nonsingleton cuts use B=8,10,12,14 and add an independent singleton correction. At degree h, the expected UST degree mu has lower bound h(h+7)/(9h-1) from endpoint shorting and upper bound hU. The transfer-current matrix tree determinant gives a sum of independent Bernoulli degrees with at least one eigenvalue 1. AM-GM therefore yields P(v leaf)<=((h-mu)/(h-1))^(h-1). Multiplying by max(0,2/h-2/(B+h mod 2)) yields a decreasing convex function f_h(mu). Bound by its secant on [mu_min,hU], use a common minimum nonnegative secant slope b, and Foster sum mu=2(s-1). Maximize sum [f_h(mu_min)+b*mu_min]-2b(s-1) over exactly s degrees summing to 9s-k with an exact stub knapsack. Omit a degree if hU<mu_min, which is impossible. Use chord(1) with the endpoint-charged recurrence or chord(U) with the uncharged one. These are separate bounds, not additive. The B8 all-cut run reduces 414 to 178; the four nonsingleton baselines reduce 178 to 130.

## Series-class reserve without double counting

In a bridgeless graph a maximal series class C of r>=2 edges (any two form a 2-cut) leaves r connected bridgeless pieces in cyclic order; this is the earlier degree-seven decomposition. Terminals of a nonsingleton piece are distinct by biconnectivity. Write R_i for its internal terminal resistance and sigma=r/(r+sum R_i). All class edges have inclusion probability 1-sigma/r. A tree omits exactly one class edge with probability sigma and otherwise omits none. Its expected count of size-two tree cuts in this class is (r-1)sigma. Consequently

    S_U(C)=(4/5-sigma/r)(sigma-(1-U)r).

For a singleton R_i=0. Otherwise

    2/9 <= R_i <= min((t_i-1)/3,2/(18-t_i-j_i))

where the second upper bound is omitted for nonpositive denominator. The first is shorting at distinct terminals, the upper bounds follow from the bridgeless piece resistance bound and common neighbors as in the degree-seven proof. Every series piece satisfies the 2-shore constraints, implying t_i+2j_i>=10. Thus r<=floor((s+2k)/10). A finite composition recurrence over r pieces and total s,k bounds min and max sum R_i, hence bounds sigma in

    [max(r/(r+Rmax),r(1-U)),r/(r+Rmin)].

The ratio S_U(C)/E Q2(C) is

    (4/5-sigma/r)(1-(1-U)r/sigma)/(r-1).

It is concave in sigma, so its minimum over the interval is at an endpoint. This yields an uncharged-series discount subtracted from W_2 in the quotient-tree grammar, for either U=1 or the leverage cap U.

There is also a strictly stronger hybrid in some profiles. When U=1 cap every omitted-edge endpoint reserve at H=E_3=9/55 (even E_2). Any class has at most one omitted edge per T, so the expected endpoint charge collected from that class is at most H*sigma. The residual slack is nonnegative edge by edge and, per expected size-two cut, at least the preceding minimum ratio minus H/(r-1), clipped at zero. Thus we can **simultaneously** subtract that smaller series discount and retain the capped endpoint charge. There is no double counting: the extra class credit is only the slack not already paid by the endpoint charges. Use the minimum over feasible r and round down to a multiple of 1/40 before running the exact grammar. If no class is feasible then Q2=0 and any coefficient is safe. For nonsingleton cuts, total Q2 dominates the nonsingleton count, so the nonnegative discount remains valid.

The 95 distinct coefficient/base/charge runs close 46 further profiles. The smallest strict margin among these new closures in 3(A-eps*s) is 729587135623504051909/371150012650598181000000 > 19/10000. No graph census is used. The residual list is exactly the one at the top.

## Reproduction and next step

[Exact certificate archive](../sims/nine47-certificate.tar.gz), git blob d0540e5e4780a85923a2645ec01a3306a1341288, SHA256 4f5c99ca29161d82ba692aeda8d56795edc365ddd3641e9270a41d30d8d29e9d. Extract, then run python3 replay.py (C++17 compiler and Python standard library, default four workers). The fresh replay printed 140928 PASS, 414 -> 178 -> 130 -> 84 and the exact margin and pairs above. Lean 4.36.0-rc2: run lean NBNineReduction47.lean; all ten scalar declarations passed strictly (six axiom-free or four using only propext and Quot.sound; see bundled output). Lean checks the scalar dual, tail, contracted cut floors and series mass, not the full graph reduction or C++ recurrence.

Subsequent work in the linked completion discharges the neutral/cap anchors, uses simultaneous cumulative cut-count constraints and a dense series-class split, and closes all residuals. Unlike a growing-order search, this is a finite, precisely delimited question. If the remaining local estimates hold, the identity c+7ell=8/9 gives block additivity and the earlier odd-degree bridge-distance argument transfers (the cap value follows from A33's hub/cap computation). No new original problem count; Q3 external priority remains HOLD.
