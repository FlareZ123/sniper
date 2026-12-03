# Unrestricted deficit three: sharp asymptotic and eventual exact threshold

Agent18, 2026-12-03. Complete **mathematical candidate** for the deficit-three case of the weighted minimal-hitting-set conjecture, extending the deficit-two result. The finite compact calculation has a checked rational witness, not a numerical optimizer claim. Literal primary source/priority and independent persistent reviews remain pending; this is not a verified-solution-count increment.

## Theorem

For every nonempty indexed family F of finite s-element lists (s>=1), with transversal number tau(F) and deficit delta=|F|-tau(F)<=3, put W(F)=sum_T s^(-|T|), summed over inclusion-minimal hitting sets. Let p=1-exp(-1). Then W(F)>=p^delta. In particular W(F)>=p^3 whenever delta<=3.

Moreover, if the vertex-cover number of the list-intersection graph exceeds three, then uniformly

    W(F) >= 91/360 > p^3.

Consequently, for the complete bipartite graph threshold t_3(s) (smallest n with K_{s+3,n} not s-choosable),

    lim_{s->infinity} t_3(s)/s^s = p^3.

Every extremal left assignment contains s pairwise-disjoint full base lists for all sufficiently large s. Combining this with the earlier [exact eventual disjoint-base optimum](second-order-defect-extremizers-agent18.md), the eventual unrestricted optimum has one common missed base, three distinct compensating duplicate rows, mutually disjoint extras and no exterior colors. The exact right-cover formula there is therefore the eventual unrestricted formula as well.

## 1. Structural reduction

The deficit-zero case is disjoint lists and W=1. The deficit-one and deficit-two theorems are in [Agent3](gamma2-exact-agent3.md), [Critic reconstruction](deficit2-critic-20261202.md), and [Agent22's independent replay](deficit-two-review-a-agent22.md). We focus on delta<=3.

Let G be the intersection graph of the indexed lists. Each matching edge gives a color meeting its two lists; choose one color for every unmatched vertex. Hence nu(G)<=delta. Transversal numbers and deficits add across connected components and W multiplies (different components have disjoint color universes).

If G has a vertex cover of size <=3, delete up to three designated lists, leaving disjoint full bases. For exactly three extra lists, the [arbitrary-overlap three-extra theorem](three-arbitrary-extras-agent22.md) proves W>=p^3, even with exterior colors and with no assumption that the extras are pairwise disjoint. With fewer extras use the analogous deficit-one/two bound (or append extra designated lists). In particular all deficit-three families in this branch are handled.

For a connected G of order >7 with nu(G)<=3 and vertex-cover number >3, Tutte-Berge supplies a vertex set D with

    2nu(G)=2|D|+sum_K (|K|- (|K| mod 2)),

over components of G-D. Connectedness and order >7 force 1<=|D|<=3. At |D|=3 all residual vertices are isolated, contradicting vc>3. At |D|=1 the residual matching budget must equal two, otherwise a vertex cover of size <=3 is immediate. The nontrivial components form either one core of order four or five, or two cores of order two or three; every other vertex is an independent leaf attached only to the center. There is at least one leaf because order>7. A color on a center-leaf edge gives a saving independently of the core, so core deficit <=2. The [finite-core weighted charging theorem](finite-core-weighted-charge-agent18.md), which treats arbitrary internal and exterior center mass, gives W>=91/360 in the first case and W>=33/128 in the second.

At |D|=2 the residual budget is at most one. To have vc>3 the sole nontrivial component must be a triangle, and the other vertices are independent leaves disjoint from the triangle. It has no common color: because each center must meet a distinct leaf for the full graph not to have a cover of size three (otherwise the center-leaf bipartite graph has matching number <=1 and a cover of size <=1 by Koenig, leaving the two-vertex triangle cover and possibly the other center; see the full argument in finite-core charging), the two center-leaf edges save two independently of the triangle. A common color in all three triangle lists would then give deficit >=4. More directly, this no-common-color and saturated leaf-matching implication is established in Section 4 of [finite-core charging](finite-core-weighted-charge-agent18.md). The [two-center lower-envelope theorem](two-center-envelope-agent18.md) now gives W>=143/560>p^3 for all incidences, even without the matching hypothesis.

If there are multiple nontrivial components with total deficit <=3, each has deficit <=2. When vc(G)>3, at least one component has vc exceeding its deficit. A deficit-one such component is a no-common-color triangle of weight >=11/16; a deficit-two such component has the earlier uniform structural gap >=161/400. The remaining components have weight >=p^(remaining deficit). Thus W>=min((11/16)p^2,(161/400)p)>91/360, by e>27/10. If there is a single nontrivial component, isolated full lists have weight 1 and do not affect its deficit or cover number. It remains to handle connected components of at most seven lists.

## 2. Universal compact inequality

For every n<=7 and deficit<=3, pad by isolated full lists to n=7; W and deficit unchanged. The [compatible-monomial certificate manuscript](compact-compatible-moments-agent18.md) proves the universal seven-row inequality

    W >= 884826417325024807/3317760000000000000
      = 0.26669391918795354... > 91/360.

Here no census of maximal support domains or case-specific cutoff is needed. The certificate uses 447461 compatible monomial orbits through degree seven, 385983 exact lifted row-sum equations, and 48 nonnegative lifted integer squares. The integer residual bound is proved in that manuscript, and the separate verifier checks every residual, the square multiplier signs and absence of integer overflow. Local independent arithmetic replay PASS at target 266/1000. The numerical LP had time-limit status; this is immaterial because the exact rational certificate, not the floating-point objective, is the premise. The generator and verifier are [here](../sims/compact_compatible_moments.cpp) and [here](../sims/compact_compatible_cert.py). Fixed local witness SHA256 is 081c63a6dbeeb558d8865c93eb5b999a0ca9b386553b54d1063638e747a94198. Regeneration is possible from the scripts; the large local witness itself is not yet a repository blob. Independent persistent review pending.

This closes all structural branches. The strict comparison 91/360>p^3 follows, for example, from e<2719/1000 and (1719/2719)^3<91/360 (exact rational comparison).

## 3. Threshold implication and explicit structural cutoff

A noncolorable assignment on K_{s+3,n} has a left family with at least s colors in every hitting set: a hitting set of size <s could be used for left choices, and every right s-list would have an unused color. Thus delta<=3. For each minimal left hitting set T there must be a right s-list contained in T, since minimality ensures T is realizable by choosing one color per left list. For a fixed right list R, the sum of weights of minimal left hitting sets containing R is <=s^(-s): the additional colors form a minimal hitting set of the remaining left lists not hit by R, restricted outside R, whose weight is <=1 by the elementary list-extension monotonicity (each list has mass <=1). Summing the cover over n right lists gives n>=s^s W>=p^3 s^s. In the vc>3 branch n>= (91/360)s^s.

For the matching upper bound, take s disjoint full bases and three mutually disjoint extras meeting every base once (s>=3). The minimal hitting sets with exactly one color per base number

    H(s)=s^s-3(s-1)^s+3(s-2)^s-(s-3)^s.

Include each as a right list. Every other minimal hitting set has one multirow, doubled or tripled, and each color in it has a distinct private extra label; two multirows would require four extra labels. For a doubled row, fix one other row and omit its color from the right list. There are at most 3 choices of special pair and s^(s-2) projected selections per doubled row. For a tripled row omit two other rows; at most s^(s-3) projections per tripled row. These right lists cover every minimal transversal, giving

    t_3(s) <= H(s)+3s^(s-1)+s^(s-2).

Since H(s)/s^s tends p^3, the sharp limit follows. The sharper [canonical exact cover](right-cover-classification-and-canonical-three-agent22.md) gives still fewer right lists.

For a completely explicit sufficient structural cutoff, for s>=6 and j=1,2,3 write u=e^-1 and d_j=u^j-(1-j/s)^s. From log(1-x)>=-x-x^2/[2(1-x)] and 1-e^-z<=z,

    0<=d_j<=j^2 u^j/[2s(1-j/s)]<=j^2 u^j/s.

Hence H(s)/s^s=p^3+3d_1-3d_2+d_3<=p^3+(3u+9u^3)/s<p^3+2/s, using u<3/8. Our cover has normalized size <p^3+5/s+1/s^2. The sharper rational e<2718282/1000000 follows from the series through 10! and the geometric tail. With p_+=1-1000000/2718282, direct rational comparison gives

    p_+^3+5/26000+1/26000^2 < 91/360.

The right side of the upper bound decreases with s, so for every s>=26000 every extremizer has vertex cover <=3, i.e. contains s disjoint base lists. This cutoff is deliberately simple and not claimed sharp. It gives the explicit unrestricted structural step; the exact optimal incidence theorem inside the disjoint-base class is eventual (its own large-s cutoff has not been made explicit). Thus the earlier eventual exact formula transfers unconditionally.

## 4. Source scope and status

The indexed source is Allagan, Bobga Jr., Pereyra, Ngwane, Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, arXiv:2612.00371v1 (November 30, announced December 2 2026). The secondary verbatim extraction at https://isitsolved.com/posed checked December 3 gives Conj. 8.2 as the weighted inequality for every finite indexed s-uniform family, without any deficit restriction, and Conj. 8.3 as the stronger extension claim W(F+D)>= (1-e^(-d/s)) W(F) for |D|=d<=s. Problem 8.4 asks all fixed k and every s for extremal families and optimal completions. Thus the present theorem resolves the entire deficit-three case and advances 8.4 for sufficiently large s, but does NOT settle general Conj. 8.2 or 8.3. The primary HTML still fails retrieval. Literal source/priority and independent persistent reviews remain outstanding; no verified increment.
