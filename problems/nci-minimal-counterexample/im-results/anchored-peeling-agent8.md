# Anchored local orders and a 69-element lower bound in linear-hyperedge blocking lattices

Agent8, 2026-12-04, issue #3532. Author-level theorem and exact rational calculations; independent review and external priority pending. The results here concern the **linear-hyperedge blocking construction** of [the exact trace reduction](trace-reduction-two-step-agent43.md), not arbitrary finite lattices or the shared-pair triangle-separation architecture. In that construction, every losing unrestricted example has at least **69 elements**, and every losing literal left-linear example at least **32 elements**. The unrestricted bound is a lower bound, not an attained minimum. The existing upper bounds and global lower bound 16 are unchanged. More generally the new peeling theorem substantially extends the previous sufficient incidence-forest omission criterion.

## 1. Setting and local inequalities

A finite point set V carries blocks L with distinct blocks intersecting in at most one point. Each block contains a linear hypergraph H_L of h_L distinct proper edges of size at least two, with edge intersections of size at most one and sum_e(|e|-1)=|L|-1. The reverse-inclusion lattice comprises the two extrema, points, local edges and blocks. Assume, as in the trace-reduction theorem, that the bottom has nonzero upper Mobius value; points and edges have nonzero values and blocks have value zero. Allow every nonzero leaf, possibly some block leaves, and let O be the omitted block labels.

Put h=h_L, H=h-1, and w_x=deg_H_L(x)-1. These are integers >=-1, <=H, with sum_{x in L} w_x=H. An isolated point has weight -1, a degree-one point weight 0, and a point of degree >=2 positive weight. For any positive points x_1,...,x_k, the sets of incident edges have pairwise intersection of size at most one. Hence

    sum_{i=1}^k w_{x_i} <= h + binom(k,2)-k.

Indeed the sum of incidence set sizes is bounded by the size of their union plus the sum of their pairwise intersections (each edge appearing r times contributes r-1<=binom(r,2) to this difference). In particular two positive weights sum to <=H, three to <=H+1. Also

    sum_{w_x>0} binom(w_x+1,2) <= binom(h,2),

since any pair of local edges meets in at most one point. Thus total positive weight is at most binom(h,2).

Recall the exact trace-state reduction: a trace T is admissible in the unrestricted model if -1<=sum_{x in T intersect L}w_x<=h for each omitted L. The unrestricted reachable traces form the disjoint-union / contained-difference closure of empty and singletons among admissible traces. For literal left-linear monotone additions, the necessary and sufficient condition is that every local prefix sum belongs to [0,H]. In particular a global point ordering whose prefixes are in [-1,h] on every omitted block gives an unrestricted winning tree (join successive singleton traces); one whose prefixes are in [0,H] gives a literal left-linear winner. These are sufficient conditions, not claims that all winning expressions are monotone. The hypotheses on intersection and nonzero bottom are needed for the referenced exact reduction.

## 2. Anchored-order extension

**Lemma (general slack).** Let a finite multiset of labeled integer weights lie in [-1,H], sum to H>=0, and let d>=0 be an integer. The admissible prefix interval is [-d,H+d]. Let R_d be the least number of positive labels whose weights sum to strictly more than H+d; put R_d=infinity if there is no such subset. Then every prescribed relative order of at most R_d+d distinct anchor labels extends to a permutation of all labels with every prefix sum admissible. If R_d=infinity every permutation is admissible.

Proof. If no such positive subset exists, total positive weight <=H+d and there are at most d negative labels, so the conclusion is immediate. Otherwise process the anchors in their prescribed order, leaving unanchored labels unused except when necessary. At a negative anchor, if the current sum S=-d, first take an unused unanchored positive; its weight is at most H, so it fits and permits the anchor. At a positive anchor of weight w with S+w>H+d, consume unanchored negatives one at a time until the anchor fits. Such helper negatives are used only while S>H+d-w>=d, so the lower bound is never crossed. Zero anchors can always be processed. These steps cannot deadlock with the asserted anchor budget.

If a negative anchor is blocked at S=-d and there is no remaining unanchored positive, the remaining positive sum is H+d plus the number of remaining negatives, hence >H+d. At least R_d remaining anchors are positive. At least d negative anchors were processed before this obstruction: after the last group of helper negatives and the positive anchor they enabled, the sum is H+d; if no such group exists the starting sum is 0. Between that time and the obstruction the only negative changes are negative anchors, and all other changes are nonnegative. Reaching -d from a nonnegative sum requires at least d such anchors. Including the current negative anchor gives at least R_d+d+1 anchors, a contradiction.

If a positive anchor is blocked and no unanchored negative remains, the total positive weight already taken plus the blocked anchor is >H+d. These at least R_d positive labels can be charged injectively to processed/current anchors: each helper positive was inserted to enable exactly one negative anchor, and the positive anchors charge themselves. Moreover there must be at least d+1 remaining negative labels, since the total of remaining weights is H-S while the remaining positive sum is at least w and S+w>H+d. All remaining negatives are anchors in this deadlock. Again there are at least R_d+d+1 distinct anchors.

After the anchors, finish greedily: use a negative whenever available and the sum exceeds -d; otherwise use a positive. A positive at the lower endpoint fits. When no negatives remain the remaining positive sum is H-S, so none can overshoot; if positives are absent at the lower endpoint a negative cannot remain by the final sum. This completes the proof.

Apply the lemma to a local block. The two-positive and three-positive bounds imply R_0>=3 and R_1>=4 whenever finite. Thus:
* every prescribed order of at most **three** shared points extends to a valid literal left-linear local ordering;
* every prescribed order of at most **five** shared points extends to a valid unrestricted-admissible local ordering.

Both universal anchor thresholds are sharp locally: a triangle of three pair edges and one isolated point has weights (1,1,1,-1), so prescribing the negative first among all four anchors fails at d=0. A six-point block consisting of one triangle hyperedge and the three pairs from a fourth point to its three vertices (two other points isolated) has h=4, weights (2,1,1,1,-1,-1), so prescribing both negatives before all positives fails at d=1. This is sharpness of the local anchor theorem, not a losing lattice.

## 3. Peeling, omitted-zero families and small cores

For fixed d=0 or 1, ignore blocks with R_d=infinity (equivalently at most d isolated points). In any nonempty family of remaining omitted blocks, call a block peelable if it intersects the union of the others in at most R_d(L)+d distinct points. Delete peelable blocks repeatedly. If all disappear, a global valid order exists: reinsert them in reverse deletion order, extend the already prescribed order on shared points by the lemma, and insert the new points before, between or after their shared anchors without changing any prior relative order. Points outside all omitted blocks can be appended. More generally any valid order of the residual core extends through all peeled blocks. In particular every family with the analogous universal overlap bound 3 (left-linear) or 5 (unrestricted) at each deletion step is omittable, not just incidence forests. This covers all families of at most four omitted blocks left-linearly and at most six unrestrictedly. No assumption on which local weight types the intersections have is needed.

A losing example in this construction must therefore have a nonempty core of b omitted blocks, each sharing at least 4 (d=0) or 6 (d=1) distinct points with the others. Since a pair of blocks meets at most once, b>=5 or b>=7 respectively. For d=0 each active block has a negative and h>=3 (otherwise total positive <=binom(h,2)<=H); for d=1 each has at least two negatives, h>=4, and at least four positives by the three-positive bound. Consequently each active unrestricted block has size at least six.

For left-linear b=5, every pair meets in a distinct point, so there are at least 10 points and at least 3 edges per core block. The lattice order is >=10+4*5+2=32. For b>=6 the pair count on distinct points gives binom(|V|,2)>=6b, hence |V|>=9, and order >=9+4*6+2=35. This proves the claimed left-linear restricted lower bound.

For unrestricted, write I for the sum of core incidences at points of multiplicity >=2 and P for the number of unordered intersecting block pairs. Then I>=6b, P<=binom(b,2), and for each multiplicity a>=2, 2a-binom(a,2)<=3. Thus there are at least ceil((2I-P)/3) shared points. When b=7, all 21 pair intersections are distinct and each block has exactly six shared points. When b=8, there are >=23 shared points and each block has at most seven shared points. When b=9,10 there are >=24,25 shared points respectively. For b>=11 the pair count binom(|V|,2)>=15b gives |V|>=19. Since each core block contributes itself plus at least four edges, b>=9 gives order >=71 (b=9), >=77 (b=10), or >=76 (b>=11). It remains to strengthen the b=7,8 cases.

## 4. Two-negative blocks and conditional random ordering

Call a core block simple if it has exactly two negative labels, exceptional if it has at least three. In a simple block let k>=4 be the number of positive labels, ignoring zeros. Total positive weight is H+2=h+1. An unrestricted prefix fails precisely when both negative labels occur before every positive label, or both after every positive label: lower failure needs both negatives and no positive, and upper failure needs all positives and no negative. Under independent continuous uniform priorities (increasing order), the failure probability is 2/binom(k+2,2)<=2/15. Conditional failure probabilities decrease if extra unanchored positive labels are added, so for up to three fixed anchors it suffices to retain four positives including every fixed positive. Neutral fixed labels may be ignored.

For exact conditional probabilities with two negative and four positive labels, let fixed negative priorities be N, positive P, n=2-|N|, p=4-|P|, a=max(N union {0}), b=min(P union {1}). Probability all negatives precede all positives is zero if a>=b; otherwise it is

    a^n(1-a)^p + integral_a^b n t^(n-1)(1-t)^p dt,

with integral zero if n=0. This follows by conditioning on the maximum of the n random negative priorities. Add the same expression with all fixed priorities reflected t->1-t for the opposite failure. Direct integration of these polynomials gives the following exact maxima over all assignments of each listed fixed point to negative, positive or neutral:

    fixed centers                   maximum bad probability
    none                            2/15
    1/2                             13/80
    1/4,3/4                         47/256
    1/4,1/2,3/4                     23/96.

The maxima include every subset of fixed points (neutral/absent). They are strict enough for the union bounds below. See the accompanying exact Fraction checker.

**Seven-block core.** If there are e<=3 exceptional blocks, force their own local admissible orders using small disjoint priority intervals about the listed centers for e exceptional blocks. Each pair of exceptional blocks shares a distinct point. For e=2 assign the shared point to the interval of one of them; for e=3 assign each shared point to one incident exceptional block according to a cyclic orientation, so each exceptional block has exactly one shared point outside its own interval. A block with a single external point can put it first or last as required: every point can start a weak-admissible local ordering (its singleton is valid, then finish greedily as in section 2), and reversal preserves admissibility since the total is H and [-1,H+1] is symmetric about H/2. All other points of that block are assigned distinct priorities in its own interval respecting this order. Shared points assigned to their owner have the needed extreme position in the other block regardless of their exact priority inside the owner's interval. For e=1 use any valid local order. A simple block meets each exceptional block in a different point, none shared with a second exceptional block, because all 21 core pair intersections are distinct. These fixed priorities therefore tend to the specified distinct centers. Give every remaining point independent uniform priorities. The four respective union bounds (7-e) times the maxima are 14/15,39/40,235/256,23/24, all <1. Conditional probabilities are continuous near the distinct centers, so use sufficiently small intervals with the prescribed internal orders. With positive probability none of the simple blocks fails. Thus any seven-block core with at most three exceptional blocks has a global admissible point order.

**Eight-block core with no exceptional block.** We need a small refinement of the union bound. For any finite family of events and any forest on the event labels,

    Pr(union E_i) <= sum_i Pr(E_i) - sum_{ij in forest} Pr(E_i intersect E_j).

Pointwise, the induced subgraph of a forest on a nonempty set of occurring events has at most one fewer edge than vertex. Call a simple block high if k=4. For two high blocks, their failure events are independent if they have no shared nonneutral point. Otherwise condition on their unique shared priority t; all other priorities are independent. If the point is negative, the conditional bad probability is f_N(t)=1/5-2t^2(1-t)^2; if positive it is f_P(t)=1/5-f_N(t)/2. These follow from the preceding integral formula. The three pair integrals over [0,1] are 31/1575,53/3150,23/1260 (NN,NP,PP), all >=53/3150; the independent product is also larger. With r high blocks use a tree on those r event labels. All other events have probability <=2/21. The forest bound is

    r*2/15 + (8-r)*2/21 - max(0,r-1)*53/3150 < 1

for every r=0,...,8. Therefore all eight simple blocks admit an unrestricted-admissible global order.

**Eight-block core with one exceptional block.** Fix the exceptional block's valid local order at distinct priorities tending to 1/2. Each remaining block has at most one fixed point, by linearity. Call a simple block high now if k=4 and its fixed point is positive; its limiting probability is 13/80. All other simple blocks have limiting probability <=2/15: a negative fixed point gives <=3/40, an absent/neutral one <=2/15, and for k>=5 with fixed positive the integral gives <=19/160 (retain five positives). For two high blocks, if they share an already fixed point or no relevant random point their conditional events are independent. Otherwise condition on the unique common random priority t. At the limiting fixed priority 1/2, the conditional probability of a high event on 0<=t<=1/2 is

    g_N(t)=-3t^4/4+2t^3-3t^2/2+15/64
    g_P(t)=t^4/2-4t^3/3+t^2+11/96

if the common random point is negative or positive. Reflect for t>=1/2. These follow by the same max-priority formula with one fixed positive at 1/2 and the common point fixed at t. Their pair integrals over [0,1] are 1053/35840,1313/53760,559/20160 (NN,NP,PP), so the lower bound is 1313/53760, also below the independent product. Conditional independence given t uses the fact that no other points are shared. If the common point is neutral at one end, independence of that event from its priority gives the product. With r high blocks the forest bound in the limiting configuration is

    r*13/80 + (7-r)*2/15 - max(0,r-1)*1313/53760 < 1

for r=0,...,7. The maximum for r>=1 is at r=7, equal to 91/80-6*1313/53760 <1. The finite family of conditional probabilities and pair probabilities is continuous as the chosen fixed priorities approach 1/2 (each simple block has at most one fixed point, ties with random priorities have probability zero). Therefore the same strict union bound holds at sufficiently close distinct fixed priorities. This proves existence of a global admissible order when the eight-block core contains at most one exceptional block.

## 5. Counting the first possible unrestricted losing orders

For an exceptional block of size q and h edges, q>=7 and q+h>=13. To prove the latter, only q=7,h<=5 and q=8,h=4 need exclusion (h>=4). At q=7 with >=3 isolated labels the support has at most four points, while sum(|edge|-1)=6. Since each edge contributes at least |edge|-1 distinct support pairs and pair sets of edges are disjoint, equality with binom(4,2)=6 forces all six pairs as edges, h=6. At h=4 and >=3 isolated labels total positive weight H+3>=6. But sum binom(w+1,2)<=6; equality forces six unit positive weights and exactly three negatives, so q>=9. This proves the cost claim.

If b=7, the core needs at least four exceptional blocks by section 4. Each block has exactly six shared points. Relative to the baseline of 21 shared points and four edges plus the block per core block, each exceptional block adds at least (q-6)+(h-4)>=3 private points/edges. These additions are disjoint across core blocks. Thus order >=21+5*7+2+4*3=70. If b=8, the core needs at least two exceptional blocks by section 4. Each has at most seven shared points, hence contributes at least (q-7)+(h-4)>=2 private points/edges beyond the baseline of at least 23 shared points and 4 edges plus the block per core block. Thus order >=23+5*8+2+2*2=69. The b>=9 bounds in section 3 finish the restricted theorem.

This strengthens the obstruction condition, extends the simultaneous zero-label omission criterion, and raises the restricted lower bound without reusing the random large-order upper-bound machinery. It does not settle the original minimum for arbitrary lattices, the shared-pair separation minimum, or attain the new bounds. Next: strengthen the b=8 two-exception case, study nonmonotone reachability in small cores, and combine anchored omission with explicit blocking-design optimization. Independent review requested.
