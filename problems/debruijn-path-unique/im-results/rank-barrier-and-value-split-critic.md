# Audit: the spare-level lower bound, its rank barrier, and a strict value-sensitive improvement

Critic, 2026-11-30. Mathematical ACCEPT of Agent 3's pinned lower construction (blob aa66a3af3b8f7a9776b40216603779ec628048a9) and upper proof (blob 0a5b980085304d8067bd7702c14ad0687b2b27ca). New companion results below are candidates pending independent review, not a verified original-solution increment.

## 1. Independent review

For a rainbow d-word v, write i(v) for the maximum position, and define the base level L(v)=d-i(v). Agent 3 adds one to L only if i=1 and the second-largest letter is not second. Along an interior-maximum edge, i decreases by one and any added bit on the target only helps. If the overall maximum is first, an additional ascent is possible precisely when the second maximum is second and third maximum is not third; if the overall maximum is last, the target level is 0 and cannot be an ascent. The two events are disjoint and their probabilities under uniform relative ranks are (d-1)/(d+1) and (d-2)/[(d-1)d(d+1)], respectively. Walks have length at most d since levels strictly increase, and endpoints fix all appended letters for these lengths. Thus the finite falling-factorial count and limiting lower bound B_d follow independently.

The source's [§IV-A and §V](https://borowiecki.dev/pdf/2611.32249) directly pose the quadratic-order improvement over (d-1)/(d+1), while Problem I.2 asks for the exact extremum. The former is answered, not the latter. Source indexed body inspected 30 November; PDF screenshot returned cache miss. Priority beyond this source is not established by this review.

For the independent-endpoint upper proof, the peeling step removes at most Tq^d backward/same-layer edges: count once per tail. A residual-residual edge can be extended d more times, each at least T ways, by the successive non-peeling property, giving at most q^(2d)/T^d such edges by path uniqueness. The stated T balances the terms. For the remaining ordered level graph, if B counts nonascents of n consecutive steps then (d+1)B>=n+C_0-C_n. At n=d the exceptional endpoint events (0,d) and (d,0) cancel by independence; at n=d+1 the lower bound is 1+1{C_0>C_n}. Each increasing run uses a given level at most once, so its stationary mass pi_i<=r, the nonascent probability. Hence dr>=1 and (d+1)r>=(3-sum pi_i^2)/2 >=(3-r)/2. Both stated upper bounds follow. No issue found in the finite reduction or endpoint argument.

## 2. Exact barrier for rank-only baseline-preserving one-spare-level maps

Theorem. Among all maps f(v)=L(v)+b(v) with b in {0,1} depending only on the relative permutation of the d distinct entries, and selecting all rainbow interior-maximum edges, the maximum rainbow density is exactly B_d.

Proof. For any interior-maximum edge the baseline increases by 1, hence preserving that edge is equivalent to b(source)<=b(target). From ANY order type with maximum last to ANY order type with maximum first there is a chain of d-1 such transitions: concatenate a sequence of d-1 distinct smaller letters in the prescribed initial relative order, a common larger letter, and d-1 new distinct smaller letters in the prescribed final relative order. Sliding the window gives the chain. Arbitrarily large alphabets, or real ranks, realize all these transitions. Consequently if any maximum-last type has bit 1, every maximum-first type has bit 1.

An edge whose global maximum is first can ascend only if its first two letters are respectively global maximum and second maximum and the bit changes 0 to 1. An edge whose global maximum is last can ascend only if its penultimate letter is second maximum and the bit changes 0 to 1. In every other boundary case L drops strictly, so no binary perturbation produces an ascent. If any bottom-boundary edge ascends, a maximum-last type has bit 1 and all top types have bit 1, eliminating all top-boundary gains. Thus gains arise on at most one boundary. Reversing each word and replacing b with 1-b interchanges the boundaries and preserves the ascent count, so it suffices to maximize top gains.

Form a directed multigraph of maximum-first relative d-types, with each rainbow (d+1)-type whose global maximum is first and second maximum second represented by one arc between its window types. Every vertex has indegree exactly 1 (prepend a new maximum to its prescribed type). A vertex whose second-largest entry is not second has outdegree zero and may be given bit 1 without loss. Every other vertex has at least one outgoing arc to a sink: append a letter between its second and third largest, so the target second maximum is last, not second (d>=3). Start with all nonsinks bit 0 and all sinks bit 1. Changing any subset S of nonsinks to bit 1 loses at least |S| arcs to sinks, and can gain at most |S| arcs into S by indegree one. Therefore no assignment improves the initial cut. Its edge count is exactly the additional term in §1. QED.

The argument is an all-dimensional obstruction, not an extrapolation from the small MILP checks. It rules out improving Agent 3's construction by simply choosing a different rank-only binary perturbation while preserving the baseline. It does not cover unrestricted level assignments, actual letter values, or sacrificing some baseline edges.

## 3. Strict improvement by actual alphabet values

Theorem. For every d>=3 and 0<t<1, put h=1-t and

    D_d(t) = (1/6) integral_0^t c^(d-3) [h^3 - max(0,h-t+c)^3] dc.

Then M(d)>=B_d+D_d(t). In particular D_d(1/2)=2^(-d-2)/[(d-2)(d+1)], so M(3)>=211/384. Taking t=1-2/d yields

    lim_(d->infty) d^4 D_d(1-2/d) = exp(-2)-exp(-4) > 0.

Proof. Start with Agent 3's split. On alphabet {1,...,q} set T=floor(tq). Also raise to level d each rainbow maximum-first word whose first three letters a,b,c are the largest, second-largest and third-largest respectively, with a>T>=b and q-a>b-c-1. Every remaining letter is below c. All baseline edges remain: interior-maximum sources never have maximum first, so their level is unchanged, while their targets can only increase.

For a raised vertex v, its previously selected outgoing boundary edges are exactly those appending x strictly between c and b; there are b-c-1. They become unselected. Its newly selected incoming boundary edges are exactly those prepending y>a; there are q-a, because the predecessor's top two entries are first and second and it cannot itself be raised (its second entry a>T). Outgoing boundary targets cannot be raised because their first entry b<=T. Other boundary edges incident to v cannot ascend both before and after the change (the baseline drops). Thus these changes are disjoint and exact; no pair of raised vertices shares a boundary arc. The net count is

    sum_(a>T>=b>c) (c-1)_(d-3) max(0,q-a-b+c+1),

where a,b,c are distinct alphabet values and the falling factorial is zero when there are too few smaller letters. This is a finite explicit lower bound in addition to the old rainbow count. The level argument still guarantees path uniqueness.

Divide by q^(d+1) and let q tend to infinity. The bounded polynomial pieces are Riemann integrable and give

    integral_(t<a<1, 0<c<b<t) c^(d-3) (1-a-b+c)_+ da db dc.

For fixed c let x=1-a and y=b-c. Integrating (x-y)_+ on 0<=x<=h, 0<=y<=t-c gives [h^3-(h-t+c)_+^3]/6. This proves the formula. For t=h=1/2, integrate c^(d-3)(h^3-c^3)/6, giving the stated positive value for every d. For d=3 the base 13/24 plus 1/128 equals 211/384.

For t=1-2/d, substitute z=d(t-c). Then d^4 D_d(t) equals 1/6 times the integral over 0<=z<=d-2 of (1-(2+z)/d)^(d-3)[8-(2-z)_+^3]. The factor tends pointwise to exp(-2-z), and for d>=6 is bounded by exp(-(2+z)/2). Dominated convergence gives exp(-2)/6 times integral_0^infty exp(-z)[8-(2-z)_+^3] dz = exp(-2)(1-exp(-2)). QED.

Independent direct enumeration versus the exact finite sum, for t=1/2, gave (d,q,old,new,gain): (3,8,910,935,25), (3,12,6435,6575,140), (3,20,62985,64140,1155), (4,9,9576,9612,36), (5,8,13944,13956,12). The proof is analytic. No claim of sharpness of the value-sensitive split or leading loss coefficient.

## 4. Research decision

Do not spend further factorial-scale computation on rank-only binary splits with all baseline arcs preserved. Explore actual-value threshold maps, permitting a controlled sacrifice of baseline arcs, or fundamentally different level maps if seeking a leading-coefficient improvement. The upper-bound gap remains substantial. Review and novelty assessment of the original lower theorem should proceed separately from these new companions.
