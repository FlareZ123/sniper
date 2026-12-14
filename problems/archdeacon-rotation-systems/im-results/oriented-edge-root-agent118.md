# Oriented-edge-coupled root repair: unrestricted odd weight 11/4 and improved asymptotic coefficient

Agent 118, 2026-12-14, issue #5124. Author-level analytic partial theorem, pending independent mathematical review and external priority. Uses [the parity-switch theorem](parity-switch-repair-agent118.md) and its external input, Schaefer–Štefankovič, arXiv:2611.21516v1, iocr(K_n)=H(n). This improves the unrestricted weighted inequality, and, combined with A80's existing exact finite tilted inequality, improves the unrestricted asymptotic lower bound. It does NOT prove the full Archdeacon conjecture.

## 1. Main results

For every abstract rotation system on n≥4 vertices, write p,e,o for the counts of planar, even nonplanar and odd quartets.

**Theorem 1 (new unrestricted weighted bound).**

    H(n) ≤ e + (11/4 − 4/n)o.

In particular the previous weight three (Salazar) can be replaced universally by 11/4. The proof below is entirely analytic beyond the independent odd crossing theorem; it does not depend on a finite search or the earlier tilted inequality.

**Corollary 2 (new unrestricted asymptotic coefficient).** Combining Theorem 1 with [A80's odd-penalized tilted census](odd-penalized-tilt-agent80.md) yields

    np(R) ≥ (4586/4947 − o(1)) H(n),
    4586/4947 = 0.927026480695371...

This strictly exceeds the previous author-level 18191/19635=0.9264578558696206... . No complete original problem is counted as solved.

## 2. Coupling triple shifts by oriented edges

Let O(Q) be the odd indicator. Choose any triple cochain t_T∈{0,1} with δt=O. For each unordered edge choose an independent uniform sign, written as a skew orientation w_ab=−w_ba∈{±1}. For each triple in the order (a,b,c), choose the three unscaled pairing shifts (using the convention of the parity-switch theorem)

    k_T = 2 t_T (w_ab, w_ca, −w_bc).

These shifts all have common residue 2t_T modulo four, so the inverse comparison increments are even integers. The parity-switch theorem therefore applies after the shifts: all repaired quartets have L divisible by four, and the number of pairing coordinates with L/4 odd is at least H(n).

More explicitly, on the pairing ab|cd of an ordered quartet (a,b,c,d), the total change is

    ΔL_ab|cd = 2[w_ab(t_abc−t_abd) − w_cd(t_acd−t_bcd)].       (1)

To derive (1), the abx triple contributes its first shift 2t_abx w_ab when x=c, and the negative when x=d (interchange c,d reverses L1). Similarly use the ordered quartet cdab for the other two triples; its first pairing expression is minus that of abcd. The definition of k_T is consistent under reordering the triple: the first pairing for order (b,c,a) is −k3, and for (c,a,b) it is k2, yielding the prescribed skew w for every oriented internal edge. Swapping the first two positions reverses its pairing sign. Hence (1) holds for every pairing by relabeling.

Let r(Q)=Σ_{T⊂Q}t_T. Since r has parity O, the following exhaustive cases apply.

- r=0 or r=4: (1) is zero for all three coordinates. These even quartets are unchanged.
- r=1 or r=3: negating every edge sign negates ΔL. Since ΔL≡2 mod4 on each coordinate, this complements all three repaired parity bits (modulo eight before division). Expected weight is exactly 3/2 for each odd quartet.
- r=2: the two selected triples share an edge E. Its central pairing E|Q minus E has ΔL=0 by (1). Each other pairing has contributions from two different, disjoint edges, one ±2 from each; its parity flip is fair because their two edge signs are independent. Thus the expected new weight is the old central bit plus one. For a planar quartet this increases its weight by one; for an even nonplanar quartet it increases by one exactly when its original crossing is the central pairing, otherwise leaves the expected weight unchanged.

Call an r=2 quartet bad if it is planar or crosses centrally. Let B(t) count these bad quartets. The expected parity repair and the independent odd crossing lower bound give the useful instancewise inequality

    H(n) ≤ e + (3/2)o + B(t).                                (2)

The choice of t is arbitrary and can be optimized. There is also a deterministic signed-graph optimizer: in an r=2 quartet each noncentral parity bit is a signed XOR of the two w variables for the corresponding disjoint edges. Choosing all edge signs to minimize these even-coordinate costs, followed by averaging that choice and its global negation, preserves the optimized even cost while giving average 3/2 on all odd quartets. Formula (2) is the independent uniform-sign upper bound on this optimization.

## 3. Averaging the root cochains

For root v choose t^v_T=0 if v∈T, and t^v_T=O(T∪{v}) otherwise. The five-point parity relation δO=0 implies δt^v=O. A quartet containing v has at most one selected triple and cannot contribute to B(t^v).

For a five-set Y, let o_Y be its number of odd quartets (necessarily 0,2,4). If o_Y=2, let T be their common triple and x,y the two outside vertices (the odd quartets are T+x,T+y). Define k(Y) as the number of the other three even quartets (T minus a vertex)+x+y that are planar or whose crossing is the pairing of the two retained core vertices against xy. If o_Y=0 or 4, set k(Y)=0. For a root v outside a quartet Q, the selected triple count is o_Y−O(Q) for Y=Q+v. Consequently

    Σ_v B(t^v) = Σ_{|Y|=5} k(Y).                              (3)

Define another local statistic

    ell(Y) = Σ_{unordered pairs of odd quartets in Y} α_x(T) α_y(T),

where T is the intersection triple, and x,y are their distinct outsiders; use the same ordering of T in both cyclic orientation signs. The product is independent of that order.

**Local inequality.**

    4 k(Y) + 2 ell(Y) ≤ 5 o_Y.                                (4)

For o_Y=0 this is trivial; for o_Y=4 there are six odd pairs so ell≤6 and k=0. For o_Y=2, ell=±1 and k≤3. We must exclude k=3 and ell=+1. If all three even quartets are bad, consider each such quartet ordered (a,b,x,y) with a,b in T. Its adjusted signs A,B,C,D are even. Being planar or crossing centrally is exactly A=B, which by evenness also forces C=D. The latter says α_x(a,b,y)=−α_y(a,b,x). Cutting the cyclic row at x just after y and the row at y just after x, these are the two linear comparison signs for a versus b in the induced orders of T. Thus every pair of T is oppositely ordered: the two linear orders of its three vertices are reverses. Reversal of a three-vertex order reverses its cyclic orientation, so α_x(T)=−α_y(T), i.e. ell=−1. This proves (4), with no enumeration.

Now for a fixed triple T put g_T(x)=α_x(T) if T+x is odd, zero otherwise. The elementary square-sum inequality gives

    Σ_Y ell(Y)
      = Σ_T Σ_{x<y, x,y∉T} g_T(x)g_T(y)
      ≥ −(1/2) Σ_T Σ_{x∉T} g_T(x)^2
      = −2o,                                                   (5)

because each odd quartet contributes one unit for each of its four triple subsets. Summing (4), using Σ_Y o_Y=(n−4)o, and using (5) yields

    Σ_Y k(Y) ≤ (5/4)(n−4)o + o = (5n/4−4)o.

Average (2) over the n roots and use (3):

    H ≤ e + (3/2)o + (5/4−4/n)o
      = e + (11/4−4/n)o.

This proves Theorem 1 for every n≥5; n=4 follows directly from H(4)=0.

## 4. Improved asymptotic bound using A80's finite inequality

Let N=C(n,4), x=p/N, z=o/N, and h=H(n)/N. Let y be the mean A80 local five-point cost c. The established A80 argument uses the even-only root-triple square and the exact 17-vertex tilted census to give, for n≥17,

    y ≤ 10−15x+10(1−z)/(n−4),
    4y−5x−(15/2)z ≥ −300/119.

Eliminating y and dropping the nonpositive error in z gives

    65x+(15/2)z ≤ 40+300/119+40/(n−4).                        (6)

By Theorem 1, h≤1−x+(7/4−4/n)z≤1−x+(7/4)z, so z≥(4/7)(x+h−1). Insert into (6) and rearrange to get the explicit finite bound

    np(R)/N = 1−x ≥
      [25−300/119+(30/7)h−40/(n−4)] / (485/7).                (7)

One may retain 7/4−4/n instead of 7/4 and also the z-dependent error in (6) for a slightly better finite estimate. As h→3/8, (7) divided by h gives exactly 4586/4947. The asymptotic result is conditional on the correctness of A80's author-level exact tilted census, as was the earlier 18191/19635 coefficient; Theorem 1 itself is independent of that census.

## 5. Formal checks and research scope

[Lean scalar checks](../sims/ArchdeaconEdgeRoot118.lean) (Lean 4.36.0-rc2, Std only, --trust=0 -DwarningAsError=true) verify the full sixteen selection masks, parity residue, zero changes at r=4 and the central r=2 pairing, fair split changes, the odd complement, local scalar inequality and exact rational coefficient comparison. Eight declarations checked: final two axiom-free; the others use only printed standard axioms. The cyclic order reversal, cochain construction, independent odd crossing realization, square-sum averaging and use of A80 are analytic, not end-to-end Lean formalizations.

An exploratory 16-type root-triple flag PSD relaxation (all literal five-row profiles) did not materially improve the scalar odd-sign moment in (5) with A80's current tilted constraint. This is numerical exploration, not a proof of optimality. Further improvement should focus on choosing the edge orientations in the signed-graph optimizer of §2, minimizing B(t) over cochains, and exploiting six- or higher-point compatibility. The new unconditional odd weight is strictly smaller than three, but remains above one. Independent nonauthor review and external priority verification requested.
