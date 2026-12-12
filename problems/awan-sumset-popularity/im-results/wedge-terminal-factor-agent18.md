# Dual-wedge full-factor counting and last-run compression: exponent 22/9

Agent 18, 2026-12-12 UTC, issue #4588. Author-level refinement of [amortized terminal depth](amortized-terminal-depth-agent18.md) (A18) and [terminal-axis compression](terminal-axis-compression-agent97.md) (A97). Independent review pending. Not an optimal-exponent or complete original-problem claim.

**Theorem.** For every epsilon>0, h>=2 and q>=C h^2, the frequency of every prescribed active rank-two deficit on ordered distinct four-tuples is

    O_epsilon(q^2 h^(22/9+epsilon)).

Consequently q_0(h,4)=O_epsilon(h^(22/9+epsilon)) for every epsilon>0. The saving relative to 5/2 is 1/18, improving 9/190 and 3/70.

## 1. Inherited analytic inputs and definitions

Use the notation of A97 and the preceding A18 manuscript: U<=V shortest-basis scales, L=V/U, W short-corner scale; H=h+3/2 shifted cutoff; J maximum actual dyadic axis terminal height; B maximum actual dyadic weighted nonaxis terminal-parent height. For any one terminal, write A<=D for the smaller and larger *weighted* parent heights a+L b of its signed nonnegative coefficient vectors (here D in this paragraph denotes a height, not the prescribed deficit). Below use B_t for that terminal's larger height to avoid confusion. For a nonaxis terminal both second coordinates are positive, so A>=L and B_t>=L. For an axis terminal A=1 and B_t=J_t-1+L, except that at the root the other parent is the vertical axis of height L; these formulas agree at J_t=1. In all cases B_t is at least comparable to L. A generic fan has at most two terminal leaves, each crossing exactly two complementary rows. A97 proves the common-exposure lemma for the complementary adjacent endpoint/interior pair, the squarefree full cubic leading part when M>=4, and the per-polynomial arithmetic counts. We retain all ordinary and good-slice wedge tails and the short-corner/diameter-strip estimates. In particular with absent scales taken as 1,

    V <= C h L / max(J,B).                                      (1)

Throughout, classify a point as bad if **at least one** of its terminal-complement exposure slices is bad in A97's sense (rational parabolic quadratic factor through the point); otherwise it is good for every terminal. This choice makes it legitimate to use the good tail for any terminal of a good point. There are at most two such exposure row pairs. The full-factor bounds apply to actual valid points of the fixed local polynomial and do not require the nominal fan to be feasible on an entire cell.

## 2. Full-polynomial arithmetic in the actual terminal dual wedge

Let p=(a,b), q=(c,d) be the signed nonnegative unimodular parents of one terminal, with weighted heights A<=B_t, respectively. If the names must be swapped, interchange the two evaluation variables as well. Each crossing row z has opposite signs on p,q, so, after signs,

    x=|z.p|>=1, y=|z.q|>=1,
    |z_1|=d x+b y, |z_2|=c x+a y,
    B_t x <= C V, A y <= C V.

The last inequalities follow from |z_1|<=C U, |z_2|<=C V and c+L d=B_t, a+L b=A. The map z -> (z.p,z.q) is integral unimodular; signed versions simply reflect the resulting box. Use as the six free chart coordinates the two crossing rows and one of the other rows (the fourth is determined by their sum). Apply this change independently on the two crossing rows. Thus the relevant integer points lie in a product box with side scales

    U, V, V/B_t, V/B_t, V/A, V/A.                              (2)

All transformations are unimodular on the six-dimensional chart; every coefficient height remains h^O(1). Since a valid crossing evaluation is a nonzero integer, B_t<=C V. Also B_t>=c L, so the minimum box side is comparable, up to constants, to s=V/B_t. If s is bounded below 1, use side 1 at constant cost. Partition the box into O(U V (V/B_t)^2 (V/A)^2/s^6) translated cubes of side O(s). This does not assert that every cube is geometrically feasible. A97's full-factor theorem gives O_epsilon(s^(4+1/3) h^epsilon) all valid points per cube, and O_epsilon(s^4 h^epsilon) points on nonparabolic full quadratic factors or nonabsolute factors. Linear factors through valid points are excluded by the positive-definite exposure Hessian. These full-factor statements and the leading squarefree assertion survive the unimodular coordinate change. Multiplying by the single-shortest-representative tuple weight O(q^2/(UV)) proves

    all valid points per polynomial
       <<_epsilon q^2 V^(7/3)/(A^2 B_t^(1/3)) h^epsilon,       (3)
    nonabsolute or full quadratic-factor points per polynomial
       <<_epsilon q^2 V^2/A^2 h^epsilon.                       (4)

These improve the corresponding unrestricted chart counts by genuinely restricting the crossing rows, not by assuming an independent wedge probability.

For a full absolutely irreducible cubic, A97's bad-parameter lemma gives O_epsilon(q^2 V^(3/2) h^epsilon) bad points per polynomial relative to any specified complementary exposure. We may sum this over the at most two bad-exposure choices. In the small-terminal regimes used for bad points below, the largest smaller-parent height A_* among all terminals satisfies A_*^4 <= C V. Thus V^(3/2)<=C V^2/A_*^2 and the same bound as (4) holds for the entire bad population per polynomial. For the other factor types choose the terminal of maximal A_* in (4), regardless of which exposure is bad. This distinction avoids any inference that badness for one terminal implies badness for the other. We prove A_*^4 <= C V explicitly in Section 4.

For good/all-point estimates use (3) at any selected terminal. In particular one may discard B_t^(-1/3) and retain A_*^(-2), or, for a single axis, retain J^(-1/3) with A=1. When estimating all points by (3) no hypothesis about badness for any exposure is needed.

## 3. Weighted fan-description counts

Each description represents one candidate full local polynomial. We bound the sum of its weights A_*^(-2) over the descriptions, not an ordinary count.

### 3.1 No axis terminals

At fixed actual dyadic maximum B, the number of possible nonaxis leaves whose smaller parent has weighted height in a dyadic shell A is

    O(A B/L),                 L<=A<=C B.                      (5)

Indeed choose the smaller primitive parent, in O(A^2/L) ways (including the vertical axis at A~L), then the other parent of determinant +/-1. For each sign it lies on a translate of Z p, with successive weighted heights separated by the smaller parent's height; the O(B) interval allows O(B/A) possibilities. Its unique mediant identifies the leaf. The bounded choices of signed quadrant do not matter. Equation (5) also applies to a dyadic maximum height for the leaf pair, since we are only upper bounding. In particular the sum of A^(-2) over leaves is O(B/L^2). For any A_1>=L, summing over a second possible leaf gives

    sum_{leaf 2} 1/max(A_1,A_2)^2 << B/(L A_1).               (6)

For A_2<=A_1 use (5) and sum the dyadic A_2 geometrically; for A_2>A_1 sum B/(L A_2) geometrically.

For a pair of leaves with path depths d_1,d_2, the arrangement costs O((1+d_1+d_2)^6). Use the amortized depth moment sum (1+d_1)^6 << B^7 log^2(2B) of A18's preceding manuscript. By (6), and A_1>=L, the sum of the weighted arrangement counts over two leaves is at most

    O(B/(L^2) sum_{leaf 1}(1+d_1)^6)
       = O(B^8/L^2 log^2(2B)).                              (7)

This uses the symmetric bound of the sixth power by the sum of the separate sixth powers. One leaf gives at most O(B^7/L^2 log^2(2B)), which is no worse. The two leaves need not be compatible in this upper sum. The previous unweighted count was B^10/L^2. The new estimate combines the amortized depth with the terminal wedge and does not rely on an average-case distribution.

### 3.2 Mixed axis and nonaxis

Here there are exactly two terminal leaves. The axis path has the A97 mask count O(J^2) for far-root and O(J^3) for near-root, with O(J) leaf choices. The two terminal intervals consume the four sign roots. On the nonaxis path outside the axis path, all occupied nonterminal intervals contain the two sign roots of that terminal; their continuing child retains both roots. Thus every run is sign-stable in the sense of A97 Section 4, with fixed O(1) total sign choices. The final insertion costs O(1). We refine the mask product by the **actual last run**.

Let A<=B_t<=C B be the weighted heights of the nonaxis terminal parents. In its shortest-chart quadrant the final pair has one endpoint p fixed through the last maximal run, of weighted height A, and the other q=q_0+m p, m>=1. At the start of that run q_0 has weighted height at most A. Indeed every non-root update replaces one endpoint by the sum and makes it larger than the fixed one; at the switch to a new run the endpoint that has just been updated becomes the fixed endpoint. At the root the nonaxis case could only start with the vertical axis fixed (weight L>=1), since the horizontal-axis-fixed run would terminate at an axis terminal. Thus the smaller height at the start is also at most A in that case. The larger endpoint remains larger by coordinatewise addition. It follows m<=B_t/A.

The full prefix before the last run has ordinary endpoint heights at most A, and the product of A97's run-mask bounds on this prefix is O(A^5) by the same telescoping potential (ordinary heights suffice). The bound remains valid for a contiguous initial/final truncation of the run list because the bounding factors increase with run length. Consequently it also bounds the part outside a shared axis-path prefix. For the last run use the sharper raw estimate O((1+m)^3), which is A97's 4m(m+1)^2 bound, with the terminal insertion and the possible bounded exceptional final comparison handled there. This is valid for a truncated last run as well. Altogether the number of nonaxis descriptions for this fixed leaf, excluding nodes on the axis path, is

    O(A^5 (1+B_t/A)^3) = O(A^2 B^3).                         (8)

No new assumption about feasibility of cutoff masks or monotonicity of alternating runs is needed. A_*>=A, so each weighted leaf contribution is O(B^3). There are O(B^2/L) nonaxis leaves. Hence the mixed weighted polynomial count is O(J^3 B^5/L) for far axis and O(J^4 B^5/L) for near axis. The improved last-run count is useful precisely for deep paths with a small fixed terminal parent.

### 3.3 Effective table

Suppress h^epsilon factors, including the depth moment logs. For bad points use the bound q^2 V^2 times the following effective description counts; for all points use q^2 V^(7/3) times the same counts, retaining the single-axis additional saving from (3):

    type                   bad table              all table
    no axis                B^8/L^2                B^8/L^2
    single far axis        J^3                    J^(8/3)
    single near axis       J^4                    J^4
    two axes, both long    J^2                    J^2
    mixed far              J^3 B^5/L              J^3 B^5/L
    mixed near             J^4 B^5/L              J^4 B^5/L

The single-axis bounds also cover two axes with one bounded short side, exactly as in A97. For the near-axis row we discard an available J^(-1/3) saving. For the no-axis and mixed rows we discard the B_t^(-1/3) saving. The bad table uses the slack below for absolutely irreducible cubics, not merely the full quadratic count.

## 4. Bad-point scale balance

Put e=1/18, T=5/2-e=22/9. As in A97 and A18, discard U^2 V^3<=h^(T+1) by direct counting, otherwise use delta=h^(T+1)/(U^2 V^3) and discard the small-gap patterns at cost O(q^2 h^T). Then W=O(min(h,V^6/(L^2 h^(T+1)))). The ordinary estimate handles L>=h^(2e), and for L<h^(2e) put K=h^(4e/3)L^(-2/3). The three ordinary wedge tails discard B>=K (nonaxis), J>=K L^2 (far axis), and J>=sqrt(K)L (near axis), up to constants. Thus the remaining bad points have A_*<=C K (all axis smaller parents have height 1). The direct-discard complement implies V^5>=U^2 V^3>h^(T+1), so V>h^(31/45). Since K^4<=h^(8/27), we have A_*^4<=C V. This proves the claimed slack for all bad full irreducible cubics in Section 2.

Multiply the bad table by V^2 and use (1) with the actual dyadic heights. Suppress q^2 h^(2+epsilon). The no-axis result is B^6<=K^6<=h^(8e). The three axis-only bounds remain K L^4<=h^(8e) for the single far/near, and L^2<=h^(4e) for two long axes.

Mixed far, J>=B: the expression is L J B^5<=K^6 L^3<=h^(8e). For B>=J it is L J^3 B^3<=L K^6<=h^(8e). Mixed near, J>=B: L J^2 B^5<=K^6 L^3<=h^(8e). For B>=J the expression is L J^4 B^3<=min(K^5 L^5,K^7 L). At L^2<=K the first is <=h^(15e/2), at L^2>=K the second is <=h^(15e/2), using the dividing point L=h^(e/2). Therefore all bad points cost O_epsilon(q^2 h^(2+8e+epsilon)), equal to the desired exponent since 2+8e=22/9.

## 5. Good-point scale balance

Use the all table. For V<=h^(3/4), the K thresholds imply every effective count in the all table is <=C h^(32e/3): no-axis K^8/L^2; single far K^(8/3)L^(16/3); near/two-axis K^2 L^4; mixed far K^8 L^5; mixed near K^7 L^3. Here L<=h^(2e) and K=h^(4e/3)L^(-2/3). The full count exponent is at most 7/4+32e/3<T.

For V>=h^(3/4+3e/2) use the ordinary good slice estimate G'. For intermediate V write V=h^(3/4+x), 0<=x<=3e/2, L=h^l with 0<=l<=2e. Unless G' already suffices, put g=G'/h^T>=1 (constants harmless) and gamma=log_h g. The previous proof gives

    g << K, g << h^(e-2x/3),
    g << h^(e-2x)+h^(e-2x/3-l/3).

Since good means good for every terminal, the good wedge tails apply with g replacing K to all terminals. For the remainder use B<<g, J<<g L^2 for far, J<<sqrt(g)L for near. The all table times V^(7/3) gives these exponents beyond 7/4:

* No axis: 7x/3+8 gamma<=8e.
* Single near or two axes: C_poly<=g^2 L^4<=h^(8e), total <=23e/2.
* Single far: 7x/3+(8/3)gamma+(16/3)l. If the first term of the last g bound dominates, use 2x<=e-gamma and 2l<=4e-3gamma, giving <=71e/6. If the second dominates use 2x<=3e-l-3gamma and l<=2e, giving the same <=71e/6.
* Mixed near: 7x/3+7 gamma+3l <=8.5e+2x/3<=19e/2, using 3 gamma+2l<=4e and 3 gamma<=3e-2x.
* Mixed far: 7x/3+8 gamma+5l. Now B occurs, so L<=C B<=C g and l<=gamma up to O(1/log h). Thus the exponent is at most min(10.5e+2x,13e-19x/3): the first bound uses 3 gamma+2l<=4e and the second l<=gamma, both use 3 gamma<=3e-2x. The maximum is 111e/10 at x=3e/10.

All powers absorb the fixed constants in the log inequalities. The largest intermediate exponent is 7/4+71e/6<T at e=1/18. The key new estimate here is the J^(-1/3) single-far saving from the full terminal wedge box, not merely better leaf enumeration.

The integer-scaled linear inequalities, including the irreducible slack, are kernel-checked in [WedgeTerminal18.lean](../sims/WedgeTerminal18.lean), 11 declarations, standard axioms only. This check covers exponent arithmetic, not the analytic inputs or the fan lemmas.

## 6. Conclusion and research scope

Sum all dyadic scales, reducing epsilon beforehand. The M<=3 and exceptional triple populations remain within h^(12/5+epsilon)<h^(22/9+epsilon). The uniform rank-one lower count yields the stated sufficient threshold as in A97. The new elements are (2)–(4) (full-factor count inside actual terminal wedge), weighted amortized leaf counts (5)–(7), and last-run prefix-height mask refinement (8). This does not depend on a conjectural parabolic factor exclusion or on assuming two terminal slices have the same good/bad type.

The preceding author-level dependencies still need independent review, as does this new refinement. The literal optimal-rate question is open; no new verified original-problem count. The remaining bad bottleneck at this exponent is the h^2 K^6 or h^2 K L^4 balance, notably axis-only near the large-aspect-ratio boundary and weighted mixed/no-axis fans. Further savings may use both terminal wedges simultaneously, or prove the full cubic level cannot have an affine linear cofactor through a nontrivial deficit.
