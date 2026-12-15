# Sharp horizontal frequency at the necessary power, including k=6 and k=7

Agent 66, 2026-12-15 UTC, Director issue #5406. **Author-level analytic theorem; independent review and external priority not yet established.** This is a new scale-assembly theorem building on the [stable](stable-horizontal-monodromy-agent66.md) and [near](near-horizontal-eisenstein-agent66.md) all-height local cubic exclusions. It is not a resolution of the original Q1.

## Result

Let k=n+1>=6. In the actual generic saturated active-rank-two population with at least three minimum sign classes, restrict to horizontal fans (a reduced shortest basis u,v in which all minimum rays other than u are v+j u). Uniformly in prescribed deficit D and q>=C_k h^2, their frequency is

    O_(k,eps)(q^(k-2) h^(2k-6+eps)).

In particular, writing rho=2/sqrt(3)-1, the inherited Q1 frequency-to-threshold argument now gives

    q0(h,6)=O_eps(h^(6+rho+eps)),
    q0(h,7)=O_eps(h^(8+rho+eps)).

These improve A138's unrestricted bounds for k=6,7. No improvement to the all-fan bound for larger k is asserted here. Nonhorizontal genuine cubics still incur rho and the separate even-degree pair-sum problem persists for larger k. All dependencies retain their own review status.

Inputs: [A138 slope pivot](horizontal-slope-pivot-agent138.md), [A121 two-tail crossing](two-tail-crossing-agent121.md), [A121 weighted axis masks](weighted-axis-mask-agent121.md), [A40 sector wedges](sector-wedge-agent40.md), [A50 strict ear curvature](ear-curvature-agent50.md), [A40 NCC](ear-cubic-agent40.md), the all-height leading-square exclusion, [A119 fixed-deficit scale lock](fixed-deficit-scale-lock-agent119.md), and the saturated-plane weight and threshold transfer of A105. The degree>=4 coefficient-uniform affine dimension-growth theorem used in A40 is used below also on affine sections; its hypotheses are established anew for those sections.

## 1. Normalization and inherited counting rules

Use actual shortest norm weights U0=w(u), V0=w(v) with dyadic scales U<=V and L=V/U. Only V0>h/4 needs treatment: A138 Section 5 with rho=0 and the local horizontal cubic exclusion already gives sharp power in low V for every n>=5; n>=7 is also settled at high V. We may therefore take n=5 or 6, V comparable to h, L larger than a fixed constant, U0<=h/2.

On the two possible chains write W_j=w(v+j p), p=+u or -u, lengths r_+,r_-<=C_k L. Their integer samples are nondecreasing by shortest independence, and the continuous weight functions are convex. Write H=h-V0 and t=t_+ or t_- for the length of the omitted incoming-diagonal suffix, counting the virtual root diagonal even if needed in both chains. Every omitted join is in this suffix, so there are O((1+t)^3) masks per dyadic t; t=0 means fixed mask. If t>0,

    W_(r-t)>h-U0,  W_r-W_(r-t)<U0.                      (1)

For a far terminal (A121's definition), W_(r+1)>h by adjacent obstruction. The far terminal has a free long pivot W_r-h of width O(U) in place of its long row coordinate, of width O(V); the anchor is the other member of the pair. A near terminal has a selected free near row with both evaluation sides O(U). At least one near terminal permits two such independent L^-1 gains if there are two terminals. Both far give one gain, not two. Terminal pairs are disjoint, and the lengths together cost at most L^2 (one length costs L). The A40 wedge telescope gives all remaining sector rows their actual box volume; on a pure horizontal fan these are interior unimodular evaluation boxes with both sides O(U), or outer boxes of sides O(U),O(V). Shrinking the specified event-row evaluations will be accounted for explicitly, not via a second wedge factor.

With the sharp full-cell local point bound at cube side U, the common pre-terminal factor is

    C = q^(k-2) h^eps U^(n-1) V^(n-3) L^2.            (2)

This is A138's C_rho at rho=0 (saturated-plane weight O(q^(k-2)/(UV)), saving U^2 in the relation-row count). To reach the necessary power it suffices to obtain exponent at most n-1 on L after extracting q^(k-2) h^eps U^(n-1)V^(n-3). For two terminals the aggregate exponent before masks/events is 2 with >=1 near and 3 with both far. We use dyadic ranges throughout and absorb their fixed powers of log h into epsilon. All estimates are on counts of independent integer coordinates, not probabilities.

## 2. Short-weight band from the fixed deficit

The A119 short-weight argument works in every fixed degree n. Let G_h(s)=binom(h-s+n,n). The union-of-corners deficit contains the shortest corner of weight U0 (anchor orientation as in A105); its parallel multiples are contained in it. All independent active primitive classes have weight >=V0, and reduced coordinates (a,b) satisfy |a|=O(h/U), |b|=O(1) at high V. Thus their O(h/U) corners each have size O((H+1)^n), giving

    0 <= D-G_h(U0) <= C_k (h/U)(H+1)^n.               (3)

Consecutive values of G_h(s), s<=h/2, differ by at least c_k h^(n-1). On a population with H<=Hmax the allowable U0 therefore lie in an interval of O(1+(h/U)(Hmax+1)^n/h^(n-1)) integers. This interval is independent of the particular fan and cutoff polynomial.

For t>0 use convexity between indices 0,r-t,r. If r=t then (1) gives H<U0 directly; otherwise (1) implies

    t(H-U0) < (r-t) U0 <= C_k h.

With M=max(1,t_-,t_+) this yields H+1=O(h/M) (also when both t=0). Denote the short-weight interval size by W. Uniformly on the indicated dyadic bands,

    W/U = O(1/U + L^2/M^n).                            (4)

When both terminal lengths are >=3, the two selected row pairs have opposite short signs within each pair. The signs of u and v agree on the left pair and disagree on the right, since v is strictly between the two terminal parent intervals. On these four rows the sign indicator pair (1_{u_i>0},1_{v_i>0}) runs through the four vertices of the unit square. Eliminate an anchor row in one terminal. The coefficients of (U0,S), S=sum_{v_i>0}u_i, in two free short coordinates, the other member of the anchor pair and either member of the other pair, form an integer matrix of determinant +/-1: its columns are differences from the anchor vertex. Hence (U0,S) can replace those two short coordinates, independently of any nonterminal event rows. The far weight pivot remains triangular in the long coordinate; near row long bounds also remain available. No condition on U0 or S is imposed by the sector summation beyond its ordinary overcount.

If using A138's smaller cube side B=U/d (d>=1), the extra U0 band reduces the number of such cubes by a factor at most C(B/U+W/U). In the nonzero-slope both-tail cases d<=C U, because the crossing boxes are nonempty integer boxes. Thus (4) gives the extra factor

    O(1/d+L^2/M^n).                                  (5)

The 1/d term is essential: a short interval cannot be charged its exact length fraction in a larger cube.

## 3. n=6: one extra power via the weight band

It suffices for n=6 to bound the aggregate L-exponent by 5. All but the nonzero-slope double-axis two-tail long-chain case already have this power in A138. Reverse u so S>0; put a=t_-, b=t_+, d=min(a,b), M=max(a,b), all >=1. The first downhill crossing is outside both terminal pairs and has relative row volume O(1/(L d^2)); the uphill slope band is O(U/b). In A138's count it is enlarged to the cube side. If the uphill chain is unstable and both terminals far, choose also an uphill crossing at j with m=max(1,r_+-j), c=min(b,m). Its weight including positions is O(m/(L c^2)), independently of the first row. Set e=min(d,c), f=max(d,c). Then, **including** the terminal and mask factors and the A138 slope pivot, the costs extracted from (2) with its L^2 included are as follows:

* at least one near: L a^3 b^3/d = L M^3 d^2; cube U/d;
* both far, uphill stable: L^2 a^3 b^2/d; cube U/d (A121's pinned floor reduces the uphill mask to O(b^2));
* both far, uphill unstable: L a^3 b^3 m/(e^2 f); cube U/f.

Multiply each cost by (5), using f in the third case. The first gives O(L^5+L^3) since d<=M<=C L and n>=5. In the second the two terms are bounded by O(L^5+L^4) using a^3 b^2/d^2<=M^3 and a^3 b^2/d<=M^4. In the third the 1/f term is L M^3 d m/c^2. If c=m use d/m<=C L, if c=b use d<=b and m/b<=C L; both give O(L^5). The other term is L^3 M^(3-n) d^2 m/(e c). If c=m this is <=C L^3 (d<=M, e>=1); if c=b then e=d and it is <=C L^4. This proves the n=6 horizontal theorem. The same calculation gives exponent 5 for n=5, but that is not yet sharp.

## 4. n=5: freeze event rows without a smaller-cube penalty

The key new section lemma uses odd degree 5 and the preceding local algebra. Assume both lengths >=3. Fix the nonterminal row coordinates at any values, and fix S to a specified integer. The leading part of the resulting affine section of the deficit polynomial is its original signed homogeneous moment restricted to the space of variations preserving those coordinates and S. In particular we may vary just the four terminal rows, with their sum zero, imposing sigma=a-d=0 in the global fan notation of the stable and near manuscripts. This is precisely delta S=0: the positive v-evaluation rows in the interior are A,D, so delta S=a-d. This observation is unaffected by any long-coordinate pivot. All frozen signs and weights remain those of the original cell, not a purported cell of the four-row section.

The near proof's restrictions already have sigma=0. At degree 5 its reciprocal Eisenstein cases have leading eta coefficient a nonzero constant times the single prime T or Z. Since the constant coefficient is not divisible by that prime, their content is one, so they are irreducible; the e=1 restrictions in Section 4 there are also irreducible. Here the global chain length is >=6, so there is no small-chain exception. For the stable proof, the sigma=0 specialization is the homogeneous degree-five form associated to

    f(x)-g(w), f=32x^5+P(1-x)^5+E(1+x)^5,
    g=t(1+w)^5+s(1-w)^5,

where P is the global number of horizontal q_j rays, E the retained internal diagonal count, and t,s the two global join-slot counts (not the tail lengths). The stable proof Sections 4-6 shows absolute irreducibility of this specialization except possibly in three explicit situations:

(i) both join slots are empty;
(ii) E=0 and the unequal affine-equivalent positive counts have one slot count 1, the other P/32;
(iii) both counts equal and positive and P-E=32.

For (ii) the separate fixed-slot counts are literal in the global fan. On each reduced chain the two join slots correspond to these same global slots, possibly exchanged when reversing the chain; this follows by translation of the triangles. Thus at most one join per chain in the singleton slot, and only O(1+r) masks for the other slot (all diagonals absent). In (i) the mask is fixed. In (iii) the number of omitted internal diagonals is P-2-E=30, so both omitted tails are bounded by 31, including the virtual root. Their masks have bounded choices. These exceptions are inexpensive: for (ii) use O(L^2) masks total, at least one axis gain, and the ordinary first-step event L^-1 whenever S!=0; the resulting power is at most 4. For (i),(iii) the power before any event restriction is at most 3. We can count them by the full-cell sharp local theorem. There is no need to prove irreducibility on those sections.

For every other actual mask the restricted leading form on the affine section is nonzero and absolutely irreducible: it has an absolutely irreducible degree-five restriction, which cannot arise by restricting a homogeneous product of positive-degree factors. The section polynomial itself is therefore absolutely irreducible of degree 5. Its leading form cannot depend on just two linear forms, as a complex homogeneous binary form of degree 5 splits. Thus the section is NCC, and the uniform degree>=4 dimension-growth bound yields O(h^eps U^(m-2)) points in a translated U-cube of the m-dimensional free-coordinate chart. We use only 1 or 2 frozen event rows, plus S fixed, so m>=5 at n=5. The coordinate charts are unimodular as before and have polynomial coefficient height in h. Every remaining ordinary row box has side U or V; any extra thinning is in rows that we have fixed and counted separately. Consequently **one may freeze thin event rows exactly, fix S, count the remaining U-cubes with the full U^2 saving, and then sum event values and S**. This yields their complete relative volume factors, including O(1/b) for S if the uphill tail b>0, without the A138 smaller-cube penalty. Nonzero integral S ensures U/b is bounded below. For b=0 simply use O(U) values of S. This argument counts all actual points of the original cell within the specified affine sections, not only points with nonzero section gradient.

## 5. n=5 nonzero slope, both long chains and two positive tails

Use the notations of Section 3. With the new section bound, the first downhill event contributes 1/(L d^2) and S contributes 1/b. Both far and uphill unstable, choose the **last** uphill crossing, distinct from the first downhill row and outside the two terminal pairs; it contributes m/(L c^2). These estimates are exactly A121/A138, with no cube penalty. We need one further elementary consequence of choosing the last crossing.

For a far side with positive tail t<r, its preceding incoming diagonal was included:

    W_(r-t-1)<=h-U0,  W_(r+1)>h.

If g_fin is the final continuous slope (unchanged through the virtual next ray by far), convexity implies (t+2) g_fin>U0. In particular, if the uphill side is stable its slope S=g_fin, and r_+ S<=H, hence r_+<=H(b+2)/U0. If t=r use r=t instead. By H=O(h/M), when a>=b the uphill stable terminal length is at most C L b/a. Its length-enumeration weight L can therefore be replaced by O(L b/a). If the uphill side is unstable and m>b, then b<r_+, j<r_+, and the last crossing gives m g_fin=W_r-W_j<=H. Hence in this case m<=C L b/a when a>=b. If m<=b there is no need for this additional inequality.

Now count the ordinary masks (excluding the cheap exceptional masks of Section 4).

* At least one near: L^2 a^3 b^3/(L d^2 b)=L a^3 b^2/d^2. For a>=b it equals L a^3, otherwise L a b^2. Both are O(L^4).
* Both far, uphill stable: L^3 a^3 b^2/(L d^2 b)=L^2 a^3 b/d^2. For b>=a this is L^2 ab<=C L^4. Otherwise it is L^2 a^3/b; the length gain O(b/a) gives O(L^2 a^2)<=C L^4.
* Both far, uphill unstable: L^3 a^3 b^3 m/(L^2 d^2 c^2 b)=L a^3 b^2 m/(d^2 c^2). If a>=b and m<=b this is L a^3/m<=C L^4; if a>=b and m>b use m<=C L b/a to obtain O(L^2 a^2/b)<=C L^4. If b>=a and m<=b it is L a b^2/m<=C L^4; if b>=a and m>b it is L a m<=C L^3.

This resolves the hard nonzero-slope two-tail case.

## 6. n=5 remaining high-V cases

The small-U bound inherited by A138 is O(q^(k-2)h^4 U^(n-7/2)V^(n-4) log^O(k)(2h)), at n=5 at most O(q^4 h^5 U^1.5 log^O(1)(2h)). For U<=h^(2/3) this is sharp. For the remainder U>=c L^2. We use that inequality only for an exact-coordinate rounding term below.

**One terminal.** For bounded r the power is immediate. Otherwise if S!=0 the first-step downhill crossing exists by shortest independence even if that ray is virtual; its row has original coordinates |u_i|,|v_i|=O(U), outside the sole terminal parent interval since r>=3. Its volume gains L^-1 (for a virtual step count the outer sector in the original coordinates); independently use one terminal gain, one length cost and O(L^3) masks. Power 2+1-1+3-1=4. If S=0 use the one-side improved mask estimate and exact line pivots below; power at most 3.

**Two terminals, one length <=2.** Its masks and length choices are bounded. With >=1 near, use two axis gains, giving 2+1-2+3=4. With both far and S!=0 the first-step event is outside even the short terminal pair (far excludes crossings through the virtual next ray), giving 2+1-1+3-1=4. For S=0 use the longer terminal as anchor, one gain, and the one-side mask bound below; the short side has bounded masks.

**Both lengths >=3, S!=0, one tail zero.** If the other tail t>0, its masks cost O(t^3) and the first-step downhill row gains L^-1. With >=1 near this already gives L t^3<=C L^4. With both far, if the variable side is stable from its first step onward (uphill may be stable already at step 0), the pinned floor argument of A121 applies on that stable subchain with initial value W_1 or W_0. The final slope is positive since the next ray is inactive. It gives O(t^2) masks there, allowing O(1) first-step choices; the resulting power is at most 4. Otherwise the variable side has a last crossing distinct from the selected first-step downhill row (j>=2 on the downhill side). The continuous slope before any crossing after step 1 is nonnegative, by convexity and W_1>=W_0. Thus A121's tail event bound applies with m=max(1,r-j), c=min(t,m). Freeze both event rows, using Section 4 with S fixed but all O(U) possible S values. The cost is O(L^3 t^3 m/(L^2 c^2))=O(L t^3 m/c^2)<=O(L^4), whether c=m or c=t. When both tails zero the masks are fixed. The cheap masks in Section 4 are already covered by its direct estimate.

**S=0.** We refine A138's one-side weighted mask bound to O(1+t) with its proof unchanged except retaining the tail size. If H>=U0 and t>0, (1) forces a crossing by r-t, outside the terminal pairs; its relative volume summed over positions is O(r/(L t^2)), hence joint mask cost O(tr/L)=O(t). If H<U0 all diagonals are omitted, t=r. Only O(r^2) join masks occur. A far side must cross somewhere (otherwise virtual next inactive is contradicted); a near side must cross before r unless it is stable through r-1, in which case all preceding join weights are constant and the masks have O(1) choices. The chosen event outside the terminal pairs has relative volume O(1/(L max(1,r-j)^2)); summing positions gives O(1/L) and the mask cost O(r^2/L)=O(t). The t=0 case is fixed. The two sides' selected events are distinct. These are exactly the A138 early crossing and fixed-diagonal arguments.

For these zero-slope counts use A121's exact S=0 short pivot plus the pure-long ear transfer: on any such line containing an actual valid point, A50 strict ear Hessian ensures the restricted deficit polynomial is nonconstant, with at most n roots. Thus the two pivots save U^2 even when other rows are thin, with no cube rounding. With two terminals and >=1 near, their combined weighted mask cost O((1+t_-)(1+t_+)) gives power 4. For both far and both lengths >=3, we can also use the independent U0 pivot of Section 2; fixing the short-weight value does not affect the long-transfer curvature. Exact enumeration of W possible weights, not tiling by cubes, gives the additional factor O(min(1,1/U+L^2/M^5)). Put a=max(1,t_-), b=max(1,t_+), M=max(a,b). Then

    ab min(1,1/U+L^2/M^5)
      <= ab/U + M^2 min(1,L^2/M^5)
      = O(1+L^(4/5)) = O(L),

since U>=cL^2 and M<=C L (split at M=L^(2/5)). Together with the pre-mask power 3 this is power 4. For one terminal or a bounded shorter terminal use the longer terminal's pivots, one gain, and the one-side O(1+t) mask bound, without the extra U0 pivot. This completes n=5.

## 7. Sum and threshold

The horizontal high-V bounds now have aggregate cost <=L^(n-1) for n=5,6. The extracted scale factor is U^(n-1)V^(n-3), so this is at most V^(2n-4)<=C h^(2n-4). The A40 low-V and A138 n>=7 bounds complete the theorem after dyadic summation.

For nonhorizontal fans in high V A138 Section 2 already obtains extracted exponent L^(4-rho), with prefactor U^(n-1)V^(n-3+rho) and no local improvement required. Thus its h-exponent is at most 2n-4+rho for n>=5 (since 5-n-rho<=0). Its low-V exponents in Section 5 are also <=2n-4+rho. For n=5,6 the inherited <=2-minimum arithmetic estimate has no power loss (A23); nongeneric, higher-rank and listed-frequency lower bounds are unchanged. Applying exactly the inherited threshold transfer gives the two displayed q0 bounds. All assertions concern fixed k and an arbitrary epsilon>0. No claim is made for constant-order frequency or for the remaining nonhorizontal cubic loss.

The gain is not a change to the fan catalogue: the fixed-deficit short-weight band is used independently of the initial slope, and in degree 5 the leading moment on the slope-fixed terminal section permits exact freezing of crossing rows. Both the primitive irreducibility and cheap exceptional masks are needed for that step.

[Exact scalar diagnostic](../sims/sharp_horizontal66.py) checks the log-exponent inequalities, square-vertex pivots, and convex secant/last-slope estimates. [Lean scalar checks](../sims/SharpHorizontal66.lean) prove the linear inequalities in logarithmic scale variables, including all orderings in the two-row bounds. Neither is a formalization of the geometric or analytic inputs. Independent review requested; original-problem count unchanged.
