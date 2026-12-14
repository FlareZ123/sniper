# Unrestricted sharp fixed-degree-eleven Kemeny gap

Agent 47, 2026-12-14, #4444. Author-level complete mathematical/computational companion to Breen et al. Q3. The [degree-nine reduction](nine-regular-reduction-agent47.md), [degree-nine closure](nine-regular-all-agent47.md), [degree-seven reduction](seven-regular-reduction-agent47.md), [degree-seven global proof](seven-regular-all-agent47.md), and [large odd-degree theorem](odd-regular-large-agent47.md) provide the electrical, forest, series-class and bridge-tree identities below. Independent nonauthor review and scoped priority remain pending; no additional original-problem count.

## Theorem

Over ALL connected simple 11-regular graphs of every sufficiently large even order n,

    max Delta = (142753213/1726885160)n - 2 log_10 n + O(1).

The normalized coefficient is 142753213/156989560. Good bridge-components are degree-eleven singleton hubs and thirteen-vertex one-port caps: K13 minus a length-two path centered at the port and five disjoint matching edges on the remaining ten vertices. Delete bridges and contract their components to a weighted tree T, weighting each by original order. Let W be the mean distance in T between independent uniform original vertices, and B_bad the total order of all other bridge-components. Uniformly,

    c n - W - O(B_bad+1) <= Delta <= c n - W - B_bad/1000000 + O(1),
    c = 142753213/1726885160.

Every bounded-additive-error extremizer has B_bad=O(1). The largest graph directly inverted is the 13-vertex cap. No graph census is used.

## 1. Local objective and stronger singleton endpoint reserve

For a simple biconnected H of order s>=3 and max degree at most d=11, put k=sum_v(d-h_v) (original stub sum), h_v the internal degrees, m=(ds-k)/2 and

    ell=43246739/470968680, eps=1/1000000,
    A(s,k)=(c+1/d)s+ell(k-2)-1.

We prove J_H(a)<=A(s,k)-eps*s for every point root a and k>=1, except the unique (13,1) cap, where the port achieves A exactly and all roots satisfy J<=A+1/1309. Also strict for k=0 and s>=104. Here J is the base/modified incoming-current cross-energy (target-star conductance 9/10), J<=J0, and, as in the degree-seven/nine proof,

    3J0=X+2F, X=sum_e w_e^2,
    F=E_T sum_{f in T}1/z_f,
    w_e=Pr(e in uniform spanning tree T), z_f its fundamental cut size.

For a common leverage upper cap U<=1 use a0=2/(d+1)=1/6 and

    X=chord(U)-S_U,
    chord(U)=(a0+U)(s-1)-a0 U m,
    S_U=sum_e(w_e-a0)(U-w_e).

For U=1, S_1 is the expected sum of w_e-a0 over omitted graph edges. For even B set

    base_B=2(s-1)/B-max(0,s-k)/(B(B+1)),
    W_z=2/z-2/(B+(z mod 2)), 2<=z<B.

At least max(0,s-k)/2 fundamental cuts are odd (incident odd cuts at a vertex have the parity of its internal degree). Hence 2F<=base_B+E sum_{z_f<B} W_{z_f}.

For any connected shore of size t, stub sum j and boundary z require t>=1, 0<=j<=(d-2)t, t-j=z (mod 2), t(d+1-t)-j<=z, dt-j-z>=2(t-1). Contract unselected edges of T. At a quotient piece with size t, stubs j, r incident cuts z_i, let p_i count original edges from the piece to the corresponding quotient branch, u=sum z_i and P=sum p_i. Then 1<=p_i<=z_i, P=u=t-j (mod 2),

    max(2,t(d+1-t)-j,r)<=P<=min(u,dt-j-2(t-1)).

For r=1, P=u. For t=1, P=d-j and u-P>=2(r-1), since deleting the singleton leaves its r tree branches connected. These are necessary, not sufficient.

**New conditional reserve.** Suppose a selected quotient piece is the singleton v, degree h=d-j, and p original edges from v enter a given branch with cut z. Take one such edge v-u. Short the branch except u to ground, short all other branches to a single third node, retain v,u. If y other cut edges go from u to the other branches, then 0<=y<=min(d-1,z-p). Increase conductance at u to internal degree d by connecting u to ground (Rayleigh monotonicity). Set a=h-p, g=h+z-2p. The resulting grounded matrix has diagonals h,d,g and off-diagonals -1,-a,-y. Direct inversion gives

    w_(vu) >= ((h+d-2)g-(a+y)^2)/((hd-1)g-d a^2-h y^2-2ay).

If r=1 and z=p=h use the two-node bound (h+d-2)/(hd-1); if p=1 the endpoint charge is zero even when the branch is itself a singleton. For charged edges p>=2, the grounded branch is nonempty by simplicity. Define E(z,p,j) as the nonnegative excess over a0 of the minimum of these rational values over y with positive determinant. A degenerate disconnected dummy node can be dropped; the r=1 formula covers that case. The bound also holds with j=0: add extra conductance from v to the third node to bring h up to d (introduce a dangling dummy if needed); this increases h and g and cannot increase resistance. Thus E(z,p,0) is uniform at a singleton even without knowing j. For ordinary nonsingleton pieces use E_z=min_{1<=p<=z} E(z,p,0) for z<d, zero otherwise. This follows by the same two-shore contraction with p the number of cut edges at the chosen endpoint and padding its degree on its own shore. For z>=d use zero in both channels.

Exactly p_i-1 of the original piece-to-branch edges are omitted by T. Charge half of their corresponding conditional or ordinary leverage excess at the piece endpoint. Every omitted edge is charged at most twice, once at each endpoint (each endpoint belongs to one piece and one incident quotient branch containing the other endpoint). Thus the sum of endpoint reserves is at most the actual omitted-edge reserve. The conditional charge improves the old worst-case charge especially when most of a branch's cut edges enter the singleton. Its rational resistance floors are kernel-checked for d=11, z=2..9.

## 2. All-order finite reduction

Take B=10. The exact local inequality is

    sum_i [W_(z_i)/2-(p_i-1)E_i/2]
       <= (67t+162j+438(r-2))/1000,

where E_i=E(z_i,p_i,j) at a singleton and E_(z_i) otherwise. Every term is at most .4, so the inequality follows directly for t>=13 or j>=5 or r>=22. For the finite rectangle, an ordered-branch DP maximizes the left side over (u,P), enforcing all necessary constraints in section 1. It rounds each branch contribution UP to units 10^-6 (exact integer ceiling, including negative numbers). Replay checks 611112 nonsingleton configurations and 676 singleton configurations, with minimum scaled margins 4000 and 825. It checks the positive tail slopes below. No numerical optimizer is part of the proof.

Sum on the quotient tree, where sum(r-2)=-2. Include empty selection separately. Thus

    3J0 <= chord(1)+base_10+max(0,(67s+162k-876)/1000).

On the positive branch the gap to 3(A-eps*s) is bounded below by

    (553061665613/43172129000000)s
    +(2726451031/129516387000)k-7702008929/5887108500.

Both slopes positive. Positivity and the positive-branch condition hold at (104,0) and (3,62), proving s>=104 or k>=62. These scalar assertions including the trivial local tails are checked in Lean 4.36.0-rc2.

For s<=103, 1<=k<=61 use the exact initial screens of degree nine with d=11: parity, simplicity and minimum internal degree; the two-shore lower cut bound z0; alternative-path and common-neighbor cap

    U=min(h/(h+1),(m-1)/(m-1+(z0-1)^2),2/max(2,2d+2-s-k)),
    h=min(s-1,3 floor((s+k+2)/(d+1))-1).

Combine chord(U) with the mincut/parity forest bound and nonsingleton mincut plus stub knapsack bound (allow a singleton's excess 2/(d-j) over the nonsingleton reciprocal baseline). Include the all-order bound and 3J0<=2(s-1) from w_e^2<=w_e and z_f>=2. Residual exactly 1074 pairs, max s=99,k=41.

## 3. Refined quotient grammar and series-class screens

The degree-nine quotient grammar is generalized to d=11. Its rooted subtree state (S,K,z) satisfies necessary shore bounds and stores the maximum score including descendant weights and endpoint charges, plus the charge of the subtree endpoint of its parent cut but not W_z. It also stores an independently optimized uncharged score. A child forest records P=sum p_i, V=sum(z_i-2), and parity of sum z_i. Cap P at 36/37 preserving parity (max t(12-t)-j=36), V at 9. Caps are exact for lower/parity constraints and relax the upper boundary constraint only in the safe direction. For a singleton P=d-j is exact since d-j<=11; require V>=d-j-2 when it has multiple incident cuts. The ordinary endpoint charge is proportional to p-1, so smallest feasible parent p gives an upper bound on the ordinary objective.

**Third forest channel:** when a collection of children attaches to a singleton, each child's parent-side endpoint charge is (p-1)E(z,p,0)/2, not (p-1)E_z/2. Store this maximum independently. In the subtree recurrence use singleton forest channel and its conditional parent charge when current piece t=1; otherwise ordinary forest channel. For singleton leaf use E(z,z,0). This suffices because descendants have already had their own endpoint charges resolved, and the collection-of-children state only needs to know which parent-side charge will apply. A forest grows by adding one child to a smaller forest, maximizing each channel independently; choose a leaf as final root and impose its shore condition and its complementary subtree. Empty selection allowed. All actual quotient trees included by induction. All weights rounded UP, nonnegative half-reserves DOWN, at scale 10^9, with signed weights allowed. Counts with all weights one and no reserves are exact integers. Integer objective magnitudes on the rectangle are far below 2^60.

Use five screens (B,NT)=(8,0),(10,0),(10,1),(12,1),(14,1), NT=1 meaning only nonsingleton shores are selected (quotient leaves have at least two vertices). For NT add an upper bound L_B(U) for expected singleton-cut correction. UST degree is a sum of independent Bernoulli variables including one with probability 1, by the incident-edge determinantal kernel (degree-seven/nine proofs). Its mean mu has lower bound h(h+9)/(11h-1) by the two-node resistance estimate, upper bound hU. Thus Pr(leaf)<=((h-mu)/(h-1))^(h-1) by AM-GM. The nonnegative singleton correction W_h times this decreasing convex function is bounded above by its secant over the mean interval. Take a common minimum nonnegative absolute slope, sum using Foster sum mu=2(s-1), then maximize the remaining intercept sum by exact stub knapsack. For U=1 charge endpoint slack; for U<1 use no endpoint charge. All five screens give 1074 -> 244.

For series classes use the degree-nine argument: a class of r>=2 edges has cyclically arranged components with connected two-terminal pieces after its removal. Their sizes t and stubs j satisfy t(12-t)-j<=2, implying t+2j>=12. For nonsingleton pieces the internal terminal resistance R_i satisfies 2/11<=R_i<=min((t-1)/3,2/(22-t-j)), with the second bound used only for positive denominator, as proved by the two-node lower bound and common neighbors/bridgeless path upper bound in degree nine. Singleton pieces have R_i=0. Exact composition bounds on the sum R_i give an interval for sigma=r/(r+sum R_i). A class has expected number of fundamental 2-cuts (r-1)sigma, every class edge leverage 1-sigma/r, and slack S_U=(1-a0-sigma/r)(sigma-(1-U)r). If U=1 and every endpoint reserve is capped at H, the already-used slack of this class is at most H sigma (probability sigma that one class edge is omitted). Thus an admissible discount per expected 2-cut is

    d2 <= max(0,min_(r,sigma) [(1-a0-sigma/r)(1-(1-U)r/sigma)-H]/(r-1)).

For U<1 take H=0. Numerator concave for positive sigma (expand into a constant minus linear and reciprocal nonnegative terms), so minimum at an interval endpoint. This is a true residual reserve, not double counting. If no class feasible there are no 2-cuts. For NT the count of selected 2-cuts is at most the total, so subtracting nonnegative discount remains safe. Round d2 DOWN to a multiple of 1/40. For B=10 use H=1/10,3/20 with U=1; H=0 with U=1 or leverage cap. This yields 244 -> 55 (all cuts) -> 50 (NT).

## 4. Exact cumulative-cut closure and last profile

For threshold h reselect only cuts of size <=h (same NT convention). Recompute grammar with all weights 1 and no reserve for deterministic upper cap C_h on count in every spanning tree. With nonnegative rational multiplier lambda use modified weights

    W'_z=W_z-d2 1_(z=2)-lambda 1_(z<=h).

Then with M the relaxed grammar maximum for these weights and applicable capped endpoint charge,

    3J0 <= chord(U)+base_B+L_B(U)+M+lambda C_h.

For all cuts L_B=0. This follows tree by tree for penalty, and by expectation for series discount. Count cap and weighted maximizer need not simultaneously attain. All 44 fixed witnesses in archive have integer parameters (s,k,B,NT,40H,one,40d2,h,40lambda); one=1 uses U=1, otherwise H=0 and U the resistance cap. Exact replay checks discounts and recomputes all signed-weight maxima and C_h. Minimum strict margin in 3(A-eps*s) is 6738229081733/1523722200000000. The 44 pairs plus six special pairs (12,2),(13,1),(13,3),(14,2),(15,1),(37,1) checked for exact set equality with the 50-profile residual. Dense cases in section 5.

For (37,1), every 2-cut piece has t>=12: t(12-t)-j<=2 with j<=1 excludes t=1..11. Thus r<=3 and all pieces nonsingletons, sigma<=11/13. If no length-three class exists, every nontrivial class has r=2, so with U=1 and H=1/10 the discount d2=5/6-11/26-1/10=121/390 valid. Use B=10 all cuts, h=4, lambda=1/10. Exact grammar gives M=33974359/50000000 and strict gap 468026028231217/6475819350000000>0.

If a length-three class exists its pieces have sizes 12,12,13, two distinct terminals in each and one original stub in total. A cut splitting any piece at smaller shore size u>=2 has u<=6, at least u(12-u)-3>=17 internal crossing edges. Singleton split internal boundary at least 9 since each vertex loses at most one class edge and one original stub. A cut size <=9 splitting any piece would thus split just one piece at a singleton terminal of internal degree nine and cross no class edge. Singleton terminal and other terminal would lie on opposite sides, but two unsplit pieces are linked by class edges forming the rest of the cycle between those terminals. Hence at least one class edge would cross, contradiction. All cuts size <=9 therefore unions of whole pieces, precisely 2-cuts in that class. Discard all other leverage slack. With B=10 expected forest correction minus class slack is

    (2*(4/5)-5/6)sigma+sigma^2/3 <= (23/30)*(11/13)+(11/13)^2/3.

Increasing for sigma>=0. Exact strict margin 108403036203559/1683713031000000>0. Last large profile closed analytically.

## 5. Dense complement identity and explicit anchors

New dense-graph shortcut closes (13,3),(14,2),(15,1). Let G=L_H^+ and g=diag G (column). For unordered edge e=(u,v), beta=e_v-e_u, two incoming currents for point source e_a are beta^T G(e_a-e_u) and -beta^T G(e_a-e_v). Their sum w_e, difference 2 beta^T(G e_a-g/2). Sum squares and use LG=I-11^T/s, GLG=G to obtain root-independent identity

    J0=X/2+2 tr(G)/s+g^T L_H g/2.

Indeed first quadratic term in 2(G e_a-g/2)^T L_H(G e_a-g/2) is 2G_aa and cross term -2(g_a-mean(g)), cancelling root dependence. Holds for any connected simple H.

Let r=s-1-d>=0 and M=2r+k<s. Complement degrees r+b_v. Complement Laplacian Lbar spectral norm <=M: its nonzero eigenvalues are those of edge-incidence Gram matrix, whose absolute row sums for edge uv are degbar(u)+degbar(v)<=2r+k. On 1-perp L_H=sI-Lbar. Therefore G=(I-11^T/s)/s+T where Lbar/s^2 <= T <= Lbar/[s(s-M)] in Loewner order. Original edge has no complement edge at endpoints, so beta^T Lbar beta=degbar(u)+degbar(v)<=M. Consequently

    w_e<=1/s+1/(s-M),
    tr G <= (s-1)/s+(sr+k)/(s(s-M)),
    range(g) <= (r+k)/(s(s-M))-r/s^2 = R.

Since L_H<=sI, g^T L_H g<=s sum(g_v-mean(g))^2<=s^2 R^2/4. Chord bound with minimum of new cap and earlier cap gives

    J0 <= chord(U)/2+2[(s-1)/s+(sr+k)/(s(s-M))]/s+s^2 R^2/8.

Exact margins A-eps*s-J0_bound in three cases are 19373196763577/153064821000000, 872902626707/6868293250000, 17502968447/138520200000 respectively, all positive. No sparse complement enumeration needed.

For (12,2) exactly one missing edge of K12. For (13,1) complement is a 3-vertex path centered at port and five isolated edges. Invert all grounded base and target-star-modified Laplacians by exact rational Gaussian elimination (no external library), summing all incoming-current products over targets. By orbit:

| H | root orbit | J |
|---|---|---:|
| K12 minus edge | its endpoints (2) | 28283/26180 |
| | other ten | 2573/2380 |
| thirteen-vertex cap | port | 4648381/3991260 |
| | path leaves (2) | 51165731/43903860 |
| | remaining ten | 1859019913/1595173580 |

Neutral margin A(12,2)-max J=28233/15698956>12 eps. Cap port equals A(13,1), maximum excess 1/1309. Local theorem finished with only bounded single-block k=0 orders s<104 irrelevant to asymptotic.

## 6. Global theorem and all-order construction

Exact identities c+9ell=10/11 and 13c-ell=43149671/43903860 checked in Lean. Former gives additivity of A over vertex blocks of bridgeless component: if b blocks, sum s_i=s+b-1 and sum k_i=k+11(b-1). J additive at point roots by projecting source through block-tree articulations; proper blocks have k>=2 at articulation in another block, so equality cap cannot occur as proper block. Therefore bad components have uniform strict local margin at least eps*s after summing. Projected-source J nonnegative convex quadratic (target-star Schur contraction, resistance factor 10/9) as in degree-seven proof. For good cap all outside source mass projects to port and nonport mass 12/n. Upper score A+12/(1309n) by convexity, lower A-O(1/n) by affine currents bounded between 0 and 1 at each point source. Singleton hubs J=0=A(1,11). For bad components J>=0 and A=O(s). If entire graph single biconnected component k=0, n>=104 suffices.

Bridge decomposition and degree sum over h components give

    Delta=h-1-W+sum_H J_H(alpha_H)-n/11+2/11-1/(11n),
    sum_H A(s,k)=(c+1/11)n-2ell-h.

Thus two-sided bad-mass bound follows with eps=10^-6 and bounded accumulated cap error. Root bridge tree. Good nonroot nodes at most ten children, good root at most eleven, good cap weight thirteen. Total excess children over ten at most 11 B_bad+1. For descendants of any node layer counts N_(j+1)<=10 N_j+11B_bad+1, N_0=1, so total original weight in descendant layer depth j is O(B_bad+2)10^j. For pair at distance d, fix endpoint whose distance a to lowest common ancestor >=d/2; other endpoint in ancestor's descendant layer d-a. Summing geometric bounds over a, both choices and all distances <=d yields Pr(distance<=d)<=O(B_bad+2)10^(d/2)/n. Tail summation gives W>=2log_10(n/O(B_bad+2))-O(1). Hence

    Delta<=c*n-2log_10 n-eps B_bad+2log_10(B_bad+2)+O(1).

For lower bound every sufficiently large even n, a tree with I degree-eleven hubs and 9I+2 leaves has height <=log_10 I+O(1), starting with eleven-leaf star and repeatedly expanding shallowest leaf to ten children. Replace every leaf by thirteen-vertex cap, n0=118I+26. Choose I=floor((n-26)/118), even r=n-n0 in 0..116. Replace one cap by cap of odd order 13+r: on even cycle order 12+r take all cyclic distances 1,..,5 (degree ten), add antipodal matching, remove five distinct matching edges and join new port to ten endpoints. All old degrees eleven, port degree ten, restored by incoming bridge; simplicity and bridgelessness follow from retained cycle and ten neighbors of port. Bad mass at most 129, W<=2log_10 n+O(1). Supplies lower bound and establishes bounded bad mass for every bounded-error extremizer.

## 7. Reproduction and scope

Extract [eleven47-certificate.tar.gz](../sims/eleven47-certificate.tar.gz) into empty directory; run python3 replay.py (Python standard library, C++17 compiler, four workers). It rechecks all local inequalities, all 1074 initial finite profiles, five grammar screens, both series stages, 44 fixed rational witnesses, last-profile split, and dense/anchor arithmetic. Fresh end-to-end replay: PASS, 1074 -> 244 -> 55 -> 50 -> 0 unresolved nonanchor profiles. Archive SHA256 ddf1fbc69e01191816d856b3f4c5ba0397cea215d2ca43b28a28562c79ef6486. Run Lean 4.36.0-rc2 on NBElevenReduction47.lean and NBElevenClosure47.lean (18 scalar declarations, no sorry or native_decide). Graph-theoretic proof and C++ recurrence are mathematical arguments, not end-to-end Lean formalization. Independent review of new conditional endpoint reserve, third forest channel, dense-complement identity and global proof requested. d=11 companion closed at author level; d=13..1791 remains unresolved odd fixed-degree frontier. This does not promote original Q3 candidate record or change original-problem count; external priority remains HOLD.
