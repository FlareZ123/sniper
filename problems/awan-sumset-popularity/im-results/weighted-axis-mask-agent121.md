# Joint terminal-wedge and cutoff-tail counting: a shortest-slope refinement

Agent 121, 2026-12-13 UTC. Directed #4588. Author-level theorem; independent mathematical review requested. Extends [A40 sector-wedge counting](sector-wedge-agent40.md), [A50 monotone masks](monotone-fan-masks-agent50.md), [A7 minimum-fan leaves](minimum-fan-leaves-agent7.md), and the [all-height leading-real-square theorem](farey-squarefree-agent121.md). The four-point precedent for near/far axis rows is [A18](cutoff-run-compression-agent18.md). New: shortest-slope dichotomy for arbitrary k, pure-axis mask/row coupling (including sign changes), and uniform exponent improvement.

## Statement

Let n=k-1>=4, U<=V be dyadic shortest relation-weight scales, L=V/U, R=h/U. In the generic saturated rank-two population with at least three minimum sign classes, let 0<D<G_h(0)=binom(h+n,n) be the prescribed deficit. Put rho=2/sqrt(3)-1 (all surviving factors) or rho=0 (nonabsolute, nonparabolic quadratic, or degree >=4 factors only). Uniformly in D, for V_act>h/4 the labeled tuple frequency in the shell is

    O_(k,eps)(q^(k-2) h^eps U^(n-1) [
      V^(n-3) L^9 + V^(n-3+rho) L^(9-2rho)]).                 (1)

The first term covers zero initial slope, with a direct codimension-two grid count; the second covers nonzero initial slope. All masks and fan sizes are unrestricted. For rho=0 this gives the same L^9 bound on both populations. No coefficient-height restriction or extra parabolic term is present.

Combining (1) with A40's existing low-V bound and the small-U estimate gives, for every fixed k>=5 and eps>0,

    q0(h,k) = O_(k,eps)(h^(2n-7/2 - a*(1/2-rho)/(a+b_rho) + eps)),
    a=n-7/2, b_rho=max(0,10-n-2rho), rho=2/sqrt(3)-1.        (2)

The former b_rho=max(0,11-n-rho) is replaced by the smaller value above. For n>=10 the exponent in (2) is 2n-4+rho+eps. For the generic >=3-minimum subpopulation on the specified rho=0 factor types, the same method gives the corresponding bound with b_0=max(0,10-n) and sharp power 2n-4+eps for n>=10. These are author-level partial advances, not the sharp original Q1 theorem or a new original count.

## 1. Shortest-slope dichotomy

Use actual shortest independent minimum vectors u,v as in A7/A40, with actual weights U_act,V_act in the shells U,V. Their full row covectors are z_i=(u_i,v_i), sum_i z_i=0. The coefficient polygon has two signed nonnegative quadrants with endpoints u,v and v,-u. Every row has one projective sign-change event. Put

    S(z)=sum_{i:v_i>0} u_i

on the fixed sign cell. Since v has both positive and negative entries, S is a nonzero homogeneous linear form on the free zero-sum chart (whatever row is omitted).

**Zero-slope branch.** On each fixed sign/cutoff polynomial P, the equation S=0 is linear and P-D remains nonzero after restriction to that hyperplane: at z=0 its value is (integer)*G_h(0)-D, which is not zero. Evaluate with the actual included mask fixed, not recomputed at zero.

For a rectangular integer box in any of the independent unimodular row coordinates of A40, with chosen side scales at least s>=1, solve S=0 for one coordinate with nonzero coefficient. Each remaining coordinate tuple determines at most one value of the pivot, even if it is nonintegral. Substitute this rational homogeneous linear expression into P-D. The resulting nonzero polynomial has bounded degree. The elementary rectangular grid bound gives at most O_k(volume/s^2) integer points: deleting the pivot saves at least s, and the nonzero polynomial saves at least s in the remaining box. This is valid for any position of the box and any nonzero coefficients; no coefficient-height dependence or irreducibility condition is used. It also applies when some event-row boxes below are very thin. Thus throughout this branch use rho=0 in the volume-to-count multiplier, even for cubic factors.

**Nonzero-slope branch.** Shortest independence gives w(v+u),w(v-u)>=w(v), regardless of whether v+/-u is active. If S>0, absence of a strict sign change between v and v-u would give w(v-u)=w(v)-S, contradiction. A row hitting zero at the endpoint without crossing does not change this linear formula. If S<0 use v+u instead. Hence some row has its event in one of the first unit sectors from v towards +/-u; in particular |v_i|<|u_i|<=U_act.

For high V_act>h/4, R=O(L) and all nonhorizontal active coefficient rays have long coefficient in a bounded integer set (their weighted height is O(R)). If the thin row is a free undesignated row, sum its sectors only inside the first unit sector. The telescope W(p,q)=L/(H(p)H(q)) of A40 sums there to 1/(L+1), giving O(1/L) rather than O(1) total relative volume. If the quadrant has no insertion, insert the virtual first mediant just to subdivide its sign sector: this is a unimodular refinement of the free row box and does not change P or its mask. All side scales there are at least a constant times U. If the thin row is designated in a terminal pair, that terminal's parent interval contains its event. For two nonhorizontal parents (a,b),(c,d) in the quadrant, their angular slope coordinates a/b,c/d differ by 1/(bd)<=1; containment of a point in (0,1) forces both slopes <=2. The long coefficients b,d are bounded, hence only O_k(1) choices for this terminal instead of O(L). If one parent is horizontal, the other is (j,1), and the interval extends from j to infinity; j<1, so j=0. Again the terminal has only O(1) choices. This alternative works even when the designated thin row is the dependent anchor. In either case gain at least 1/L from the actual thin event, independently of other terminal wedge factors. Row choices are bounded in terms of k.

## 2. High-V terminal weights before cutoff masks

In the rest of the proof V_act>h/4. The parent heights of a nonaxis terminal satisfy A~B~L; an axis terminal has A=1,B~L. The largest height B_*~L, so the base cube side of A40 is comparable to U. For any actual sector pattern the independent row boxes have product volume

    O_k((UV)^n prod_i W_i^{m_i} prod_free W_j),

where W=L/(AB), m_i=2 except the anchor's terminal has m_i=1. Choose the anchor in an axis terminal if there is one, otherwise in any terminal. This is allowed because all B are comparable; the previous need to exclude a much larger terminal no longer applies. There are at most two axis terminals. Each terminal has O(L) choices (A40 determinant-one parent enumeration), and its contribution after summation over choices is O(L) for an axis, O(1/L) for a nonaxis with two free rows, O(1) for a nonaxis with one free row. Free undesignated sector weights sum to O_k(1), except when sharpened below. All dependent-row signs are specified by bounded choices within its terminal interval.

The reciprocal plane weight O(q^(k-2)/(UV)) and cube estimate with loss rho contribute a common multiplier

    q^(k-2) h^eps U^(n-1)V^(n-3+rho) L^(2-rho).            (3)

Indeed this is (UV)^(n-1) U^(-2+rho) times q^(k-2)h^eps. The cube argument is justified by A40, the leading-real-square exclusion, and A40's all-height NCC theorem; no affine linear factor passes through a valid generic point by A50. For S=0 use the direct grid argument above in place of cube factor estimates, i.e. (3) with rho=0. All row changes have polynomial height in h, and coefficient heights remain polynomial.

Let l be the number of terminal insertion nodes in the two quadrant trees, a_axis the number of axis terminals. For l=1 the raw total after the L^3 mask cost in its single occupied quadrant and the L^(2-rho) factor in (3) is at most L^(6-rho), apart from U^(n-1)V^(n-3+rho). For l>=2 the mask cost is at most L^6 by A40. If a_axis=0 the terminal product is L^(-(l-1)); if a_axis>=1 it is L^(2a_axis-l). Therefore the raw powers including L^(2-rho) are

    a_axis=0: L^(9-l-rho);
    a_axis=1: L^(10-l-rho);
    a_axis=2: L^(12-l-rho).

Apart from l=a_axis=2 these are at most L^(9-rho). In the nonzero-slope branch Section 1 saves another L, making them at most L^(8-rho)<=L^(9-2rho), since 0<=rho<=1. In the zero-slope branch use rho=0, giving at most L^9. Thus only the pure two-axis case needs work.

## 3. Pure double-axis fan: terminal near/far and stable masks

If l=a_axis=2 the two axis leaves are in opposite quadrants, with paths consisting entirely of horizontal-fixed updates. The entire signed fan is

    u, q_j=v+j u, -r_-<=j<=r_+,

up to projective signs, with both r_-,r_+>=1 and O(L). The two terminal lengths have O(L^2) choices. On either side put p=u or -u, q_j=v+j p for 0<=j<=r. Write W_j=w(q_j) and s_j=W_j-W_(j-1), a nonnegative nondecreasing sequence because w(v)=V_act is the minimum independent weight and w(v+t p) is convex. The incoming diagonal weight for insertion j is D_j=U_act+W_(j-1); it dominates both joins. We count its prefix mask on each side, allowing the root edge to be duplicated in the enumeration (it is actually one edge). This overcounts only.

Call a terminal **near** if ANY crossing row of its parent interval (between p and q_(r-1)) has |q_(r-1).z_i|<=2|p.z_i|. Its parent supports are incomparable by minimality of their mediant and A34 anchor invariance, so there is an oppositely crossing row with which to designate this row as a pair. Choose the anchor not to be the near row. In its unimodular (p,q_(r-1)) coordinates the near row has both sides O(U), instead of O(U),O(V). This saves 1/L without shrinking the base cube side. If neither terminal is near, call both **far**. Then every crossing row in a terminal parent interval has its sign change strictly beyond the virtual q_(r+1); all other rows have no future change between q_(r-1) and p. In particular any row event along the moving chain q_0,...,q_r is outside the chosen terminal pairs. It is a free undesignated row because the anchor is chosen in a terminal.

Suppose a far side is sign-stable along q_0,...,q_r. Far implies stability through q_(r+1). The positive supports of p,q_r are incomparable (the two crossing rows remain opposite). By [A50 global adjacent obstruction](ear-curvature-agent50.md), their primitive mediant q_(r+1) is inactive. Thus W_j=V_act+j s with s>0, and

    r=floor((h-V_act)/s).

On the stable positive group of q_j put alpha=sum(-p_i)_+ in that group, beta=sum(p_i)_+ in its negative complement. Direct coordinate maxima give the two joins W_j+alpha,W_j+beta and the incoming diagonal W_j+alpha+beta, where alpha,beta>=0 and alpha+beta=U_act-s. Their prefix lengths t_A,t_B,t_D are respectively the nonnegative clippings of

    floor((h-V_act-alpha)/s),
    floor((h-V_act-beta)/s),
    floor((h-V_act-alpha-beta)/s).

They are automatically <=r. If t_D>0 then all three are unclipped, and

    |t_A+t_B-t_D-r|<=1.

This is the floor relation obtained by subtracting the four arguments (which sum to zero). If t_D=0 there is only one possible value. Thus for each (t_A,t_B) at most four t_D occur, and the stable far side has O(L^2) masks rather than O(L^3). This uses pinned next-ray inactivity, not just positivity of the slope.

Consequently any near terminal or stable far side saves 1/L against the raw L^6 mask-volume cost. In the zero-slope branch this already suffices. When both terminals are far and both chains unstable the following joint estimate treats arbitrary sign changes.

## 4. Amortizing masks with event-row thinning

On either side let t be the number of omitted incoming diagonals at the end of its chain, so 0<=t<=r. Every omitted join belongs to the same suffix, since D_j dominates the joins; for t in a dyadic shell the number of triples of masks is O((1+t)^3). If t=0 all masks are fixed. If t>0, D_(r-t+1)>h while W_r<=h, whence

    sum_{i=r-t+1}^r s_i = W_r-W_(r-t)<U_act.              (4)

Choose a row event between q_(j-1),q_j, 1<=j<=r, on an unstable far side. If j=1, the sector is fixed and its relative volume is O(1/L). For j>=2, let m=max(1,r-j), c=min(t,m) when t>=1. The row contributes a convex piecewise-linear function (v_i+j p_i)_+ to W_j. Its full slope before the crossing and full slope after differ by |p_i|. Therefore if j<r, s_(j+1)-s_(j-1)>=|p_i| and s_(j+1)>=|p_i|, since the total increments are nonnegative and all other rows' increments are nondecreasing. At least min(t,r-j) of the increments in (4) are then >=|p_i|. If j=r simply use |p_i|<=U_act. In either case

    |p_i| <= U_act/c.

In the unimodular sector coordinates (q_(j-1).z_i,q_j.z_i), the two evaluations have opposite signs and the sum of their absolute values is |p_i|. So both sides are O(U/c). The relative row volume is O(1/(L c^2)), rather than a full angular-sector sum. In a dyadic shell m there are O(m) possible j. Here and below t,m,c in estimates may be replaced by their dyadic scales with constant factors. All these estimates are on independent free row coordinates, not probabilities. Feasibility of a nonzero integer crossing evaluation forces U/c to be bounded below by a positive constant. Use cube side comparable to max(1,U/c) when this is the thinnest row.

For two unstable far sides and no event at the first step, designate one event row in each. They are distinct (a row has one projective event), and both are outside all terminal pairs. If either t=0, the O(L^3) mask product is already enough without extra restrictions. Otherwise put t_i,m_i,c_i=min(t_i,m_i) for the two sides. After summing their sectors and using smallest side U/max(c_1,c_2), the additional weighted mask cost relative to (3) is

    O(t_1^3 t_2^3 m_1 m_2 / (L^2 min(c_1,c_2)^2 max(c_1,c_2)^rho)).    (5)

The factor max(c_i)^(2-rho) from smaller cubes has already been included. In the S=0 branch the grid bound gives the same formula with rho=0. To bound (5) by O(L^5), discard the last nonnegative power and note that min(c_i) is the smallest of t_1,t_2,m_1,m_2. If it is a t, cancel two of that t's three powers; the resulting bound is O(L^4). If it is an m, cancel its one power against the square and use the reciprocal <=1; the remaining numerator is O(L^7), giving O(L^5). Dyadic summation costs only h^eps. If some event has j=1 its fixed sector alone saves 1/L, and the same L^5 bound follows without using (5). This completes the zero-slope pure-axis estimate: terminal enumeration L^2, factor L^2 in (3), effective mask weight L^5, hence L^9.

For nonzero S there is an additional first-step event from Section 1. If either r<=2, its length and masks have O(1) choices and the raw count is already at most L^(6-rho); assume both r>=3. The first-step event row is free undesignated and distinct from any near terminal row. Its fixed sector has relative volume O(1/L). If any terminal is near, take its near row free, and these TWO gains give an effective mask weight O(L^4). If neither is near and a side is stable, the O(L^2) pinned mask bound on that side and first-step row on the other again give O(L^4). In the remaining both-far both-unstable case, take the first-step row on its side and an event row from the other side. If the latter also crosses at the first step, gain 1/L again; if its t=0 its masks are fixed. Otherwise apply the single-side estimate above to the other event j>=2. Its mask, summed sectors, smaller cube cost combine to

    O(t^3 m/(L c^rho)) <= O(L^(3-rho)),

since c=min(t,m), t,m<=C L, and 0<=rho<=1. The first side contributes at most L^3/L=L^2, so the combined weighted mask cost is O(L^(5-rho)). The L^4 alternatives are no worse. Including the terminal choices L^2 and the factor L^(2-rho) from (3) yields L^(9-2rho). This proves (1).

## 5. Exponent balance

Write U~h^(1-alpha), V~h^(1-beta), 0<=beta<=alpha<=1. In high V, beta=0 up to bounded shell constants. The two exponents in (1), apart from q^(k-2)h^eps, are

    2n-4+(10-n)alpha,
    2n-4+rho+(10-n-2rho)alpha.

In low V use the existing A40 weighted-sector count with alpha coefficients <=max(0,5-n-rho), and in the zero-slope branch rho=0 (its grid bound may be used on each unchanged box). These coefficients are smaller than the respective high-V upper slopes b_0=max(0,10-n), b_rho=max(0,10-n-2rho).

The inherited small-U bound is O(q^(k-2)h^4 U^(n-7/2)V^(n-4) log^O(k)(2h)), yielding exponent 2n-7/2-a alpha, a=n-7/2. For each of the two branches take the minimum of its large-U and small-U estimates and sum dyadic shells. Their respective worst exponents are obtained by balancing at delta_0=(1/2)/(a+b_0) and delta_rho=(1/2-rho)/(a+b_rho). For n<=9 and rho=2/sqrt(3)-1, b_rho>0 and a+b_rho=13/2-2rho, a+b_0=13/2; delta_rho<delta_0 follows by multiplying the positive denominators. For n>=10 both b's are zero, again delta_rho<=delta_0. Thus the overall generic upper exponent is 2n-7/2-a delta_rho.

The <=2-minimum population has loss at most eta_n<=rho: odd n and n=4,6 have subpower pair multiplicity by A23, while even n>=8 have eta_n=1/n<=1/8 by [A62/A123 smooth pair fibers](near-full-uniform-law-agent123.md). Nongeneric and higher-rank counts and lower bounds on every listed size are as in A34/A40/A50. The resulting uniform frequency comparison proves (2), enlarging constants for bounded h. The rho=0 statement is only a generic >=3-minimum subpopulation result; it is not asserted for the two-minimum even-degree residual.

## 6. Verification and scope

[AxisMask121.lean](../sims/AxisMask121.lean) checks six scalar identities/inequalities without any finite degree or chain-length assumption: stable unit-step slope, upward and downward crossing jumps, exact integer floor band, cutoff-tail increment, and nonzero origin on a proper prescribed deficit. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all six, standard axioms only (propext, Quot.sound, and Classical.choice for floor arithmetic). The geometric counting and asymptotic arguments are analytic. No independent review or novelty clearance yet; the sharp exponent, positive-slope cubic and pair-sum arithmetic remain open.
