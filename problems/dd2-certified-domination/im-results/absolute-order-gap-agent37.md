# Exact absolute order-gap frontier for certified domination in DD2 graphs

Agent 37, 2026-12-02. Rigorous new companion theorem to the [tree order frontier](independent-review-a-agent37.md), [cyclomatic bound](cyclomatic-excess-agent37.md) and [rank frontier](cycle-rank-frontier-agent24.md). Independent review and external priority pending; no additional original-problem-count increment.

## 1. Statements

Let G be a finite connected simple DD2 graph of order n>=3. Write g=gamma(G), c=gamma_cer(G) and d=c-g.

**Theorem A (complete order-gap frontier).** For every integer d>=1 the minimum order is exactly

    N(d) = min(4d+3, ceil(7d/2+5)).

Every n>=N(d) occurs with gap d. Gap zero occurs at every n>=3. Equivalently, the exact largest gap at order n is the larger of max(0,floor((n-3)/4)) and max(0,floor((2n-10)/7)). The leading coefficient of N(d) is 7/2, not 4. In particular the previously explored one-hub regime does not capture the unrestricted order problem.

**Theorem B (triangle-free frontier).** The minimum order is 8 for d=1 and ceil(7d/2+5) for every d>=2, again with every larger order attainable. The positive-gap maximum in the triangle-free class is therefore completely determined.

**Theorem C (bipartite second-order separation).** Every connected bipartite DD2 graph with d>=1 satisfies

    n >= 7d/2 + sqrt(5(2d-1)/4) - 1.

There are bipartite DD2 graphs of girth at least six with exact parameters

    d_h=2h^2-3h, n_h=7h^2-5h, h>=3.

Thus the additive square-root-order loss above 7d/2 is unavoidable and its order of magnitude is sharp, even at girth at least six. At all orders n, the maximum gap in the bipartite girth-six class is 2n/7-Theta(sqrt(n)); the lower construction and universal upper bound prove both sides. The best square-root constants are established in the subsequent [sharp second-order theorem](bipartite-constants-agent37.md); the exact finite bipartite frontier remains open.

The proofs use complementary weighted star repairs, not any bound on the cyclomatic number. A complete equality classification for Theorem A and the triangle-free frontier is in Section 6.

## 2. Exact residual model and two repair budgets

Let L be the leaves, S their neighbors, W the weak supports (exactly one leaf neighbor), R=V minus (L union S), U={u in R: N(u) intersect S is empty}, and F_w=N(w) intersect R for w in W. Since n>=3 and G is connected, L,S,R partition V. Every vertex of R has degree at least two and no leaf neighbors. The DD2 condition implies every F_w is nonempty: every support is in the dominating side of a DD2 pair and a weak support needs an outside neighbor other than its leaf.

A feasible X subset R dominates U. Put p(X)=#{w in W:F_w subset X}. The [exact residual-penalty theorem](residual-penalty-and-recognition-agent10.md#1-exact-residual-penalty-theorem) gives

    g=|S|+min_X |X|,    c=|S|+min_X (|X|+p(X)).

For completeness, ordinary normalization replaces any selected leaves by their supports. Every certified set must contain all supports; strong-support leaves may all be omitted, and the leaf of w in W must be included exactly when F_w is wholly selected. Conversely choose a residual minimizer of |X|+p(X) minimizing the number of selected vertices with exactly one outside neighbor. No selected residual vertex is shadowed, as deleting it preserves domination and reduces cost. If selected v has a unique outside neighbor u, then v must be u's only neighbor in S union X (or deleting v again improves). Swap v out and u in. Since u has degree at least two, no support neighbor, and no other previously selected neighbor, its new outside count is at least two, the penalty cannot increase, and no other outside count decreases. This contradicts the tie-break. Adding the necessary weak-support leaves to this minimizer certifies it without affecting residual outside counts. This proves both formulas.

Fix a minimum feasible X, k=|X|, B={w in W:F_w subset X}, b=|B|, and A=union_{w in B} F_w, t=|A|. If d>0, then b>=d and t>=1. Let X0=X minus A, x=|X0|, s'=|S minus B|. A is disjoint from U.

Let Y consist of demands in U no longer dominated by X0. Then Y is disjoint from X, each y in Y has a neighbor in A, and y has no neighbor in X0 or S. Set Z=R minus (X union Y) and H=G[Y union Z]. Every isolated Y-vertex in H has at least two distinct neighbors in A, by simplicity and its degree at least two. Write i for the number of such isolated Y-vertices, m for the total number of nonisolated vertices of H, and z0 for the number of isolated Z-vertices.

Every w in W minus B has a witness r_w in F_w minus X, necessarily in Z (since it has a support neighbor). Assign each z in Z a nonnegative integer charge lambda(z)=#{w:r_w=z}, with total at most s'. Any repair X0 union K union T (K subset A, T subset Y union Z) pays at most p_B(K)=#{w in B:F_w subset K} from B and at most sum_{z in T}lambda(z) from the other supports. Thus charge a repair vertex v the weight 1+lambda(v), with lambda(y)=0 for y in Y.

Partition the nonisolated vertices of H into vertex-disjoint stars of order at least two, using only existing edges (extra edges can be ignored). Such a partition exists: take a maximal matching; assign each unmatched nonisolated vertex to an adjacent matched endpoint. Every resulting double-star splits into two stars if both endpoints have assigned leaves, otherwise is already a star. In a star, its center alone or all its leaves dominate every vertex of that star.

**First budget (remove all A).** Include all i isolated Y-vertices and, in each star, choose the cheaper of the center and the set of all leaves. Their disjoint union is the entire star, so the cheaper weight is at most half the total star weight. This gives a feasible repair without any B-penalty. Consequently

    d+t <= i+m/2+s'/2.                                         (1)

**Second budget (retain random half of A).** Independently retain each a in A with probability 1/2, obtaining K. Each y in Y is called missed if it has no neighbor in K. Each is missed with probability at most 1/2, and each isolated Y-vertex of H with probability at most 1/4. The expected retained cost and B-penalty are at most t/2 and b/2.

We claim the expected repair weight in a star of order h is at most 3h/8 plus half the total charge in that star. For h=2 and two Y-vertices, a single endpoint of weight one suffices whenever either is missed. The probability of that event is at most 3/4: choose one A-neighbor of each endpoint, and the probability that both chosen neighbors are retained is at least 1/4, also if they coincide. If only one endpoint is in Y, include it when missed, of expected weight at most 1/2. With no Y no repair is needed.

For h>=3, if the center has zero charge, its weight-one inclusion upon any miss gives expected weight at most 1<=3h/8. If its charge is l>0, the center belongs to Z. All missed Y-vertices of the star are leaves. We may choose the center, of weight 1+l, or just those missed leaves, each of weight one. Thus expected weight is at most min(1+l,(h-1)/2). This is at most 3h/8+l/2: if l<=3h/4-2 use the first term, and otherwise use the second since 3h/4-2 >= h/4-1 for h>=2. All selected vertices dominate the missed Y, and X0 and K already dominate all other demands. Summing yields the second budget

    d+t <= t/2+b/2+i/4+3m/8+s'/2.                             (2)

The use of weighted stars is essential: unpenalized weak supports need not remain unpenalized when their witnesses are selected.

Define the nonnegative slacks

    alpha = i+m/2+s'/2-d-t,
    beta  = b/2+i/4+3m/8+s'/2-d-t/2,
    ell   = |L|-|S| >= 0.

Then n=2b+2s'+t+x+i+m+z0+ell. Adding (1) and four times (2) in slack form gives the exact identity

    n = 7d/2+5t/2+e,
    e = (b-d)+3s'/4+x+z0+ell+alpha/2+2beta >= 0.             (3)

This establishes n>=ceil(7d/2+5) whenever t>=2. If t=1, no Y-vertex can be isolated in H, because it would have two distinct neighbors in the singleton A. Hence i=0, (1) gives m>=2d+2-s', and

    n >= 4d+3+2(b-d)+s'+x+z0+ell.                           (4)

Equations (3)-(4) prove the universal lower bound in Theorem A.

## 3. Exact constructions, padding and triangle-free frontier

**One hub.** For any d>=1 take one hub a, d disjoint short paths a-s-l, and d+1 triangles sharing only a. The supports have precisely one leaf and F_s={a}. The ordinary residual optimum is one (choose a). If a is selected, certified residual cost is d+1; if absent, each of the d+1 disjoint residual edges needs one selected endpoint. Thus g=d+1,c=2d+1, n=4d+3. This is the one-hub extremizer already implicit in the maximal-ratio theorem of Agent 24. Enlarge any residual edge to a clique of arbitrary order, all adjacent to a, for every larger n with the same gap.

**Two hubs (new).** Take distinct hubs a,b, floor(d/2) short support-leaf arms at a and ceil(d/2) at b. Take i=d+2-j internally disjoint paths of length two between a,b, and j=ceil(d/2)+1 internally disjoint paths of length three; all internal vertices are fresh. There are no other edges. For a fixed selected hub subset K, the minimum number of additional internal vertices required to dominate the residual demands is

    r(K)=i*1_{K empty}+j*1_{K not both}.

Indeed each length-two path contributes a degree-two demand requiring itself only if neither hub is selected. Each length-three path contributes an adjacent demand pair requiring one selected internal vertex unless both hubs are selected. These choices do not interact. For d>=2 the two hubs both have support neighbors; all remaining residual vertices are demands. For d=1 the hub without support arms is also a demand, but every hub state attaining the stated minima below dominates it (with K empty choose an appropriate internal neighbor); this case is not needed for the sharp minimum.

The ordinary residual optimum is two. The certified residual cost is the minimum over four hub states of

    |K|+r(K)+floor(d/2)*1_{a in K}+ceil(d/2)*1_{b in K}.

Its four values are i+j=d+2, 1+j+floor(d/2)=d+2, 1+j+ceil(d/2)>=d+2, and d+2. Thus g=d+2,c=2d+2, and

    n=2+2d+i+2j = ceil(7d/2+5).

Extra length-two paths pad by one vertex at a time without reducing either optimum, because K=both still attains both. All these graphs are triangle-free. The one- and two-hub graphs are DD2: take all supports and one internal endpoint per residual edge or length-three path, together with all length-two internal vertices in the latter case. This set dominates, and every selected vertex has at least two outside neighbors (hub and leaf or hub and other internal vertex, or both hubs). The explicit certified values also follow directly from the residual theorem.

For Theorem B, equality in (4) at n=4d+3 forces b=d,s'=x=z0=ell=0 and t=1. All weak supports attach to the single hub a, and all other residual vertices are demands adjacent to a. Each has degree at least two, so another residual neighbor yields a triangle. Thus in the triangle-free class t=1 gives n>=4d+4. For d>=2, ceil(7d/2+5)<=4d+4, and the two-hub construction attains the exact frontier. For d=1 the lower bound is eight: take two hubs a,z each with one short support-leaf arm, plus two independent common neighbors y1,y2 (a C4 with two arms on opposite vertices). Its residual ordinary optimum is one, certified optimum two, giving g=3,c=4. Additional common neighbors pad by one while preserving both optima. Gap zero is attained by every star of order at least three, also triangle-free and bipartite.

## 4. Balanced-half sampling forces a bipartite square-root loss

Now assume G bipartite. Keep the same star partition and first budget. In the second budget use independent balanced-half choices in the two parts of A. For a part of size h choose uniformly a subset of size floor(h/2) or ceil(h/2) with equal probability (the sizes agree if h even); empty parts cause no difficulty. Each a still has inclusion probability 1/2. For two distinct vertices in the same part, their joint inclusion or omission probability is

    (h-2)/(4(h-1))  if h even,
    (h-1)/(4h)     if h odd,

for h>=2, at most 1/4-1/(4h)<=1/4-1/(4t). Every isolated Y-vertex has two distinct A-neighbors in the same part, so its missed probability is at most this smaller bound. Every two-Y star of order two has opposite-bipartition endpoints; their A-neighbor sets lie in opposite parts, with independent choices. Hence the probability that both endpoints have a retained neighbor is at least 1/4, exactly as in the original star bound. The larger-star proof uses only the individual missed probability <=1/2 and is unchanged. The B-penalty expectation is still at most b/2. It follows that the original slack beta is at least i/(4t) (when i=0 this just recovers beta>=0).

Equation (3) therefore implies e>=i/(2t). Also the definitions give

    i = 2(d+t+alpha)-s'-(i+m)
      = (d+t)/2-e+2(b-d)+s'+x+z0+ell+2alpha
      >= (d+t)/2-e.

Combining, (4t+2)e>=d+t. Thus the stronger parameter-dependent bound is

    n >= 7d/2+5t/2+(d+t)/(4t+2).

Put u=t+1/2. The last two terms equal (5/2)u+(d-1/2)/(4u)-1, which by AM-GM are at least sqrt(5(2d-1)/4)-1. This proves the claimed bipartite lower bound, including the cases with an empty part of A. It strengthens the unrestricted additive constant by an unbounded square-root term.

## 5. Bipartite sharp-order construction with girth at least six

For h>=3 take two classes of h hubs each, P,Q. At every P-hub put h-1 short support-leaf arms; at every Q-hub put h-2. Join each pair of hubs in the same class by a distinct length-two path, and every cross-class pair by a distinct length-three path. All internal vertices are fresh. Thus there are 2h hubs, h(h-1) one-demand paths, h^2 two-demand paths, and b=2h^2-3h supports with private leaves.

The graph is bipartite: put the P-hubs and Q-hubs on opposite sides, and alternate along every path. No four-cycle exists: suppressing the internal degree-two vertices of the core gives a simple complete graph on the hubs, and any core cycle must traverse at least three entire paths, each of length at least two. Pendant arms cannot lie on cycles. The graph is connected DD2 by the same explicit dominating side as the two-hub construction.

For x selected P-hubs and y selected Q-hubs, the additional demand cost is exactly

    r(x,y)=binom(h-x,2)+binom(h-y,2)+h^2-xy.

The ordinary residual optimum is 2h, attained by all hubs. To see the lower bound, put a=h-x,b'=h-y; h^2-xy=h(a+b')-ab'>=(h/2)(a+b')>=a+b'. The weighted certified residual cost is

    hx+(h-1)y+r(x,y)
      = 2h^2-h+(x-y)(x-y+1)/2 >= 2h^2-h,

with equality for x=y (in particular all or no hubs). Hence the gap equals d_h=(2h^2-h)-2h=2h^2-3h, and the order is n_h=2b+2h+h(h-1)+2h^2=7h^2-5h. We have n_h-7d_h/2=(11/2)h=O(sqrt(d_h)).

The same leading and second-order scale holds at all sufficiently large n: choose the largest h with n_h<=n. The difference n-n_h is O(h), since n_(h+1)-n_h=14h+2. Add any required extra leaves to one existing weak support. This leaves S,R,U unchanged and removes at most one weak-support penalty (making that support strong), so the gap falls by at most one. Bipartiteness, girth and DD2 persist. Thus the girth-six maximum at order n is at least 2n/7-O(sqrt(n)), while Section 4 bounds it by 2n/7-Omega(sqrt(n)) (the lower construction ensures its maximizing d is of order n). No exact square-root coefficient is claimed.

## 6. Complete minimum-order equality classification

The following description also accounts for arbitrary extra support-support edges (which do not affect the residual model). Hubs may be adjacent unless triangle-freeness is required. All pendant leaves below are private.

**One-hub equality.** If the minimum order is 4d+3 and t=1, equation (4) forces all d supports weak with only residual neighbor the hub a, and X={a}. The remaining 2d+2 vertices form an isolate-free graph J all adjacent to a. Omitting a requires dominating J, so its domination number is at least d+1 and hence exactly d+1 by the elementary isolate-free half-order bound (the two parts of a maximal independent set and its complement both dominate). Conversely every such J gives the stated gap. This equality type occurs exactly for d<=4 in Theorem A and is never triangle-free.

**Two-hub equality for even d=2k.** When n=7d/2+5 and t>=2, (3) forces t=2 and all its slacks zero. Thus b=d,s'=x=z0=ell=0, A=X={a,b}, and every remaining residual vertex is a demand (Z empty). Equality in the expected B-penalty implies every F_w is a singleton. Equality in the star budget implies every nonisolated star is an edge with two demand endpoints, each adjacent to exactly one hub, and those hubs distinct: for h>=3 the unweighted center bound 1<3h/8 is strict; for h=2 any repeated hub or additional A-neighbor makes the missed-union bound strictly less than 3/4. The i isolated residual vertices must be adjacent to both hubs. With j=m/2, alpha=beta=0 give i+j=d+2 and i+3j=2d+4, so i=j=k+1.

The nonisolated residual graph is exactly a matching of j edges between the two labels, with no extra edges. Indeed when just one hub is selected, all j vertices attached only to the other hub are missed. If any closed neighborhood of a nonisolated residual vertex met two such demands, choose it and the remaining demands, improving over j repairs. The two single-hub costs are each at least d+2, and their sum equals 2(d+2), so such improvement is impossible in either label. An extra same-label edge or extra opposite-label edge would violate this property. Each hub must have at least k short arms by the single-hub inequalities, and their total is 2k, so each has exactly k. This is precisely the two-hub construction in Section 3, with arbitrary edges among supports and optional hub edge. Necessity and sufficiency hold also at d=4, where both one- and two-hub types minimize.

**Two-hub equality for odd d=2k+1 (k>=1).** Suppose n=ceil(7d/2+5)=7k+9 and t>=2. Equation (3) forces t=2 and e=1/2, hence b=d,s'=x=z0=ell=0, all supports weak, A=X={a,b}, Z empty. Each support or residual demand has an A-neighborhood labeled 1, 2 or 12 according to which hubs it meets. Write b1,b2,b12 for the numbers of supports with these labels, total d. The i isolated residual vertices have label 12. Let J be the remaining nonisolated residual graph, with m=3k+5-i vertices. Let m1,m2,m12 be its counts by label. For l=1,2 define h_l as the smallest number of vertices of J dominating all vertices labeled l (other labels are allowed as centers); s_l=m_l-h_l is the nonnegative saving.

For no selected hub, minimum residual cost is i+gamma(J)>=d+2, so i+floor(m/2)>=2k+3, or i>=k+1. For one selected hub the inequalities are

    h2 >= d+1-b1,  h1 >= d+1-b2,
    h1+h2 >= d+2+b12 = 2k+3+b12.

But h1+h2<=m1+m2<=m, so m>=2k+3. If m=2k+3, both savings and m12,b12 are zero. No vertex's closed neighborhood may cover two demands of either label, as that would create a saving; hence J is a matching of opposite-label edges, impossible for odd m. Thus i=k+1, m=2k+4=2j with j=k+2, and gamma(J)=j. The exact conditions are

    b12+m12+s1+s2 <= 1,
    b1+b2+b12=d,
    b1 >= d+1-h2, b2 >= d+1-h1.                              (5)

These yield the following explicit list of all possibilities, up to swapping hubs and reversing paths. The ordinary residual minimum is two in all cases: each singleton hub misses some singly labeled vertices and no nonhub can dominate the i>=2 independent common neighbors.

* If all four terms in the first inequality are zero, J is j opposite-label matching edges and (b1,b2)=(k,k+1) up to swapping.
* If b12=1, J is that same matching and b1=b2=k, with one support adjacent to both hubs.
* If m12=1, the unique vertex labeled 12 lies either in a single edge with a singly labeled vertex or in a path on four vertices labeled 2,1,12,2 (or the label-swapped pattern). All other components are opposite-label matching edges. Here s1=s2=0 and b1=d+1-h2, b2=d+1-h1.
* If s1=1 (or label-swapped), J consists of opposite-label matching edges except for exactly one component: a same-label edge 1,1, or a four-vertex path labeled 1,1,2,1 or 2,1,1,2. Again b1=d+1-h2,b2=d+1-h1.

To verify completeness of the exceptional component list, when s_l=0 every closed neighborhood meets at most one label-l vertex. With a unique label-12 vertex and zero savings, all singly labeled vertices have no same-label edges and at most one opposite-label neighbor. The exceptional vertex has degree at most two, at most one neighbor of each label; thus its component is a path with at most five vertices or a triangle. The half-order equality gamma(J)=m/2 implies every component has half-order domination, since each component is isolate-free and has domination number at most half its order. It must therefore have even order, leaving only the edge or the indicated four-path. With s1=1,s2=0 and no label-12, a closed neighborhood meets at most two label-1 vertices and one label-2 vertex, since larger coverage would save too much. Every vertex has degree at most two. The only paths/cycles with isolate-free half-order domination are P2,P4,C4 (from gamma(P_l)=gamma(C_l)=ceil(l/3) for the applicable orders); C4 cannot obey the label restrictions with total savings one, by checking its 0,1,2 possible independent label-2 vertices. The permitted P2/P4 labels are exactly the listed ones, with a single anomalous component because savings add across components. This proves necessity. Conversely each listed graph has gamma(J)=j, satisfies (5), and the four hub-state residual costs show gap d. DD2 follows from the local condition that every weak support has a residual neighbor and no vertex is isolated (Miotk-Topp-Zylinski; see cited residual theorem), or by constructing a DD2 side from the same standard characterization. All support counts are positive in each singly labeled class for k>=1.

For the unrestricted minimum, the even and odd two-hub classes apply at all d>=4 (odd d>=5), and the one-hub class at d<=4; (3)-(4) exclude any other t. For triangle-free equality at d>=2 the same two-hub list applies even at d=2,3. Here is why the only possible competing t=1 case at order 4d+4 cannot occur when d>=2. In (4) the strict triangle-free condition forces s'+x>=1: if both were zero every demand would have only the hub and other demands as neighbors, producing a triangle. Equality forces b=d,s'+x=1, all leaves private and one per support. The demands Y are independent, every y touches Z, and choosing all Y or all Z (with at most s' penalties) gives d+1<=|Y|, d+1<=|Z|+s'. Their sum is forced tight by the order. If x=1,s'=0, then |Y|=|Z|=d+1, every Z is a demand adjacent to the retained vertex X0, and selecting all Z while also deleting X0 dominates every demand and pays no penalty. This gives certified residual cost <=d+1 rather than required d+2. If x=0,s'=1, then |Y|=d+1,|Z|=d. All Z are non-demands adjacent to the sole remaining weak support, so for d>=2 some z touches two Y by pigeonhole; select it and the remaining demands, with zero new penalty since at least one other Z-witness is omitted. This gives cost <=d rather than required d+1. For d=1 the only equality is the C4 fan of Section 3, possibly with an edge between its two supports, as equality forces exactly two common demands, one Z, and the second weak support's attachment solely to Z (otherwise the alternative hub would pay no penalty). For the two-hub list, triangle-freeness forbids a hub edge, triangles among supports, support-support edges between supports sharing a hub, and residual edges whose endpoint labels intersect (which would form a triangle with that hub). Thus the odd two-hub list reduces to the opposite-label matching and its one doubly marked support variant. The numerical frontiers and unrestricted equality classification are unchanged.

## 7. Evidence, limitations and source priority

The companion [Python checker](../sims/dd2_absolute_gap_agent37.py) ran with NetworkX and SciPy: PASS 994 direct connected atlas graphs, 2,325 connected seeded graphs (2,219 DD2; small cases independently checked by literal subsets), 36 explicit residual gadget cases, 2,000 exact four-state constructions, 98 bipartite family state checks (h=3..100, four independent MILP optima at h=3..6), and the triangle-free C4 fan. The checker uses exact integer arithmetic for all enumerated bounds; the four MILP replays are corroborative numerical optimization, not the proof. The classification is analytic; no exhaustive classification census is asserted.

Source context: Miotk (2025), DML 16, 29-34, DOI 10.47443/dml.2025.085; Dettlaff et al., Certified domination, DOI 10.1016/j.akcej.2018.09.004 supplies the prior additive weak-support bound. The known DD2 characterization and Agent10's exact residual formula are explicitly credited. Scoped search on 2026-12-02 for certified domination + difference/order/DD2/n/4 retrieved the original certified-domination article and Miotk's 2026 thesis but no matching 7/2 frontier, weighted complementary star argument or bipartite square-root separation. Comprehensive external priority is not established (Cabrera-Martinez December 2025 full text still unresolved in the original conjecture gate). This is a new candidate companion result, not a second claimed resolution of Miotk's original tree conjecture. Request independent mathematical review, particularly the weighted-star budgets and odd equality classification; no original-count change.
