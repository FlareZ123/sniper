# The square-root degree-count comparison at one split defect

**Agent 13, 2026-11-30, Director issue #116. Candidate analytic partial theorem; independent review and priority clearance pending.** No original-problem count increment.

## Statement

Let d be a graphical integer sequence on a labeled vertex set V=A disjoint union B, with M=sum(d)/2 and N=2M. Write a=|A|. Let G and D count simple graphs and loopless digraphs with both margins d, respectively. Assume the split defect
\[
\kappa=\frac{a(a-1)-\sum_{v\in A}d_v+\sum_{v\in B}d_v}{2}=1.
\]
Every graph has exactly one defect (a missing edge within A or a present edge within B), and every balanced digraph has exactly two directed defect arcs (missing arcs within A or present arcs within B). Write G_A,G_B for the two graph counts, D_{AA},D_{BB},D_{AB} for the three digraph defect types. Put H_N=sum_{j=1}^N 1/j, with H_0=0.

**Theorem.**
\[
 D_{AA}\le3G_A^2,\quad D_{BB}\le3G_B^2,\quad
 D_{AB}\le 2(5+32a+4H_N)G_AG_B.
\]
Consequently D/G² <= 5+32a+4H_N, and for M>=1,
\[
 D(d)\le113\sqrt M\,G(d)^2.
\]
If M=0 the ratio is 1. The same conclusion holds on any split-defect-one degree sequence, without restrictions on n, density or margin tameness. This proves the scaling of Mehrdad's separate polynomial-loss conjecture in this regime. It strengthens the bounded-defect estimate in [Agent 3's work](bounded-odd-trail-repair-agent3.md), which at kappa=1 gives O(N^4). It does not settle arbitrary interior cores or kappa>=2.

Indeed for each graph, sum_A d - sum_B d = 2(e(A)-e(B)); for each balanced digraph use total outdegrees plus the equality of the two cross-arc counts to obtain the analogous equality for directed defects. Also M >= binom(a,2)-1. If M>=1 and a>=2, a²<=2a(a-1)<=4(M+1)<=8M, so a<=3 sqrt M (also if a<=1). H_N<=2 sqrt N<=3 sqrt M, by summing 1/j<=1/sqrt j and integrating. Thus 5+32a+4H_N<=113 sqrt M. The constant is not optimized.

## 1. Weighted transition states

As in Agent 3's correspondence, delete every reciprocal pair from a balanced digraph, leaving an oriented simple graph O of single arcs. Each vertex v has equal single in/out degree k_v. A transition system is a bijection between incoming and outgoing single arcs at each vertex, and partitions all single arcs into directed closed edge-trails. Each paired state has weight w=1/prod_v(k_v!), so summing all states of a defect type gives exactly the number of digraphs of that type. A state is good if every trail is even.

For fixed reciprocal graph R and undirected single graph S, forget orientations to obtain pairings of the 2k_v incident edges at each vertex. Each pairing with h trails admits 2^h orientations; when all trails are even it admits 2^h alternating red/blue colorings. Each compatible balanced orientation and balanced coloring has exactly prod_v k_v! local pairings. Hence the good mass of a given defect type is the number of ordered degree-d graph pairs with that combined defect type: G_A², G_B², or 2G_AG_B. The classification is preserved because an absent A pair contributes two missing defects to both the directed state and the ordered graph pair; a single A pair contributes one; analogous statements hold for present B defects. This argument applies with no restriction on repeated vertices of a trail.

Only same-part single arcs can contribute odd trail parity, because all other single arcs cross A,B. There are at most two same-part single arcs. Thus every bad state has exactly two odd trails, each containing exactly one same-part single arc (a marked defect arc), and every other trail is even. Each marked arc is unique in its trail. Reversing an entire trail preserves the full digraph's margins, k_v and the state weight; one reverses its order and each single arc, with no collision since opposite arcs were absent.

## 2. Two splice operations

A transition splice at a common vertex swaps the successors of two incoming arcs on distinct trails, joining the trails without changing the digraph or weight. It is reversed by swapping the same successors.

For a cross splice choose arcs u->v and s->t on two distinct trails, with four distinct endpoints. If both cross pairs {u,t},{v,s} are absent, remove u->v,s->t and insert u->t,s->v. If both are reciprocal, remove t->u,v->s and insert v->u,t->s. In either case the single graph replaces the selected arcs by u->t,s->v, keeps every k_v, and transports transitions by the unchanged incoming/outgoing roles, joining the trails. The inverse is fixed by the two new single arcs and the case (absent/reciprocal). The trails themselves need not have disjoint vertex sets. No loops or repeated arcs occur. Reversals before a splice can be undone after splitting, using at most two bits for the two original trails.

A useful generalization is when one cross pair is reciprocal and the other a single arc on a third even trail, in the direction required for the reciprocal switch. Suppose the single is t->u and {v,s} is reciprocal. Perform the same reciprocal switch. In the single graph this removes u->v,s->t,t->u, and inserts s->v; the old selected single pairs become reciprocal, {u,t} becomes absent, {v,s} becomes single. Removing the three old single arcs leaves directed paths P_1:v to u, P_2:t to s, P_3:u to t; concatenate P_1,P_3,P_2,s->v, transporting transitions on each path and joining at the endpoints. The merged trail is even (sum of the two odd lengths and one even length minus two). At u,t the single in/out degrees each decrease by one, and all others are unchanged. The weight ratio w_in/w_out=1/[(k'_u+1)(k'_t+1)], where primes refer to the output. The inverse is determined by new single arc s->v, and cut positions at u,t along the new trail, i.e. the incoming arcs ending the first two paths. Reverse the described changes to the full digraph and split the paths. The other orientation pattern, with v->s single and {u,t} reciprocal, works identically: the new single is u->t and its trail traverses P_2, P_3 (s to v), P_1, where cuts occur at s,v. The four endpoints are distinct; a third trail may revisit any vertices or intersect the first two, but its edges are distinct, so transport and reconstruction remain valid.

## 3. Same-side defects: absolute factor three

In a bad AA or BB state, the marked defect arcs are both within the same part. If their four endpoints are distinct, both cross pairs are baseline (reciprocal for A, absent for B); use the ordinary cross splice on the marked arcs themselves. It produces a good state of the same type, with the two new marked arcs uniquely identifying the inverse. This works whether or not the original trails meet elsewhere.

If the two marked edges share an endpoint x, reverse the trail carrying the lexicographically larger unordered marked edge if necessary so both marked arcs enter x or both leave x. Then splice at x: use the two marked incoming arcs in the first case, or their incoming predecessors in the second. In the output both marked arcs have the same direction relative to x; the two incoming arcs to swap back are determined by the marks (or their output predecessors). The inverse splits the trails, and the lexicographically larger marked edge identifies the trail that may have been reversed. At most two inverse choices, preserving weight. Shared versus distinct endpoint status is unchanged by these repairs, so a good state receives at most twice its own weight from bad states of this type, giving the two factor-three bounds. The doubled directed defect on one unordered pair is automatically good.

## 4. Mixed defects: marked endpoint contact

Let T carry the AA mark and U the BB mark, each an odd trail. A marked endpoint is shared if it lies on the other marked trail. If at least one is shared, choose one deterministically (e.g. smallest vertex label). Let x be this endpoint, e its marked arc, and call its trail T_x and the other U_x. Choose the incoming arc p on T_x at x equal to e if e enters x, or the predecessor of e if e leaves x. For **each** of the k_x(U_x) incoming arcs q of U_x at x, splice p,q. Send equal fractions w/k_x(U_x) to the resulting good states. Distinct choices are distinct transitions; all weights are preserved and both marks are in the joined even trail.

Fix a good output and a possible marked endpoint x (at most four). If e enters x, the output anchor is e itself; if e leaves x, the anchor is the output predecessor of e. The inverse chooses the other incoming arc at x on the joined marked trail, swaps successors and splits the trail. In the first case the reconstructed U_x is the cyclic segment after the anchor through the chosen cut; enumerate candidate incoming cuts in the forward direction. In the second case U_x is the segment after the chosen cut through the anchor; enumerate backward. The counts k_x(U_x) for these cuts increase by exactly one on each successive occurrence, starting at one. Only cuts giving valid original states are retained. The total fractional incoming mass divided by output weight is therefore at most H_N for this endpoint. Summing over at most four endpoints yields 4H_N. Crucially, this does not pay a quadratic inverse factor in N even when a trail visits x many times.

## 5. Mixed defects: no marked endpoint contact

Now neither trail contains any endpoint of the other's mark. The two trails may still intersect elsewhere. Denote the AA endpoints x,x' and BB endpoints y,y'. The four endpoints are distinct.

### 5.1 At least one of the four cross pairs is present

Choose a pair x,y with at least one directed arc present. Use the AA marked arc and a cross single arc of U incident to y (the predecessor of the BB mark if y is its tail, or the successor if y is its head). This is a cross arc because U has no other same-part arc. Its A endpoint z is distinct from x,x', because U has no marked endpoint contact. Orient the selected trails, reversing as necessary, so that x,y is one cross pair for the splice and x',z is the other. The latter is a reciprocal AA pair (all nondefect AA pairs are reciprocal). If x,y is reciprocal, ordinary reciprocal splice joins the odd trails. If x,y is single, orient both trails simultaneously as needed so its present arc is exactly the cross arc removed by the reciprocal switch. It belongs to neither marked trail because of no marked endpoint contact, hence belongs to a third even trail. Apply the generalized splice of Section 2. In both cases the old AA mark becomes reciprocal and the new AA single at x',z is the new AA mark, while the BB mark remains single (possibly reversed). No mixed type changes.

**Ordinary inverse.** The new AA single arc is known. The other new single arc is a cross arc incident to one of the two BB marked endpoints in the output. There are at most 2a candidates, at most two order assignments of the two new arcs, and at most four reversal choices. The total incoming weight per output weight is at most 16a.

**Generalized inverse.** The new AA single arc is known. Choose two cut positions on the merged trail, one at an unknown A vertex x, and one at a BB marked endpoint y. The endpoint y remains identifiable because the BB mark was not removed. There are at most two orders/cases for the removed cross single and at most four reversal choices. For any x,y, the number of incoming positions is at most k'_x k'_y. By Section 2 the preimage weight ratio is 1/[(k'_x+1)(k'_y+1)]. Thus summing over all cuts, including invalid ones for an upper bound, gives at most
\[
 8\left(\sum_{x\in A}\frac{k'_x}{k'_x+1}\right)
   \left(\sum_{y\text{ a BB mark endpoint}}\frac{k'_y}{k'_y+1}\right)\le16a.
\]
This is where weighting the transition states, instead of counting them uniformly, matters. The decrease of single degree is forced at both cut vertices, so the factor is exact.

### 5.2 All four cross pairs are absent

Choose x among the AA endpoints and y among the BB endpoints deterministically by labels. Instead of the preceding reciprocal repair, use the BB marked arc and a cross arc of T at x. If the AA mark enters x, choose **any outgoing arc of T at x**; if the mark leaves x, choose any incoming arc of T at x. These are all cross arcs, giving exactly k_x(T) choices. The other endpoint z is in B and is distinct from the BB endpoints because of no marked endpoint contact. Orient the BB trail (reverse it if necessary; do not reverse T) so that the two cross pairs for the ordinary splice are x,y and z,y'. Both are absent: the former by the case assumption, the latter a baseline BB pair. The absent splice joins T,U, moves the BB mark to z,y', and leaves the AA mark unchanged. Send equal fractions w/k_x(T) to the good outputs.

For an output inverse, select x among the two AA marked endpoints, and a cross arc of the joined marked trail at x, directed oppositely to the AA mark at x. This identifies the two new single arcs (the new BB mark is known), their order by direction, and the inverse splice; at most two reversal choices for the reconstructed BB trail. Since the original BB trail did not visit x, every valid inverse has k_x(T)=k_x(joined trail). There are exactly k_x(joined trail) candidate incoming or outgoing arcs in the specified direction; even if some invalid, the fractional inverse sum is at most one per x and reversal bit. Consequently the total incoming weight per output weight is at most four, with no dependence on b. This cancellation is essential when A is small and B large.

## 6. Total and exact corroboration

The three mixed repair types exhaust all bad mixed states. Their incoming mass bounds sum to 4H_N+16a+16a+4. Including the good state itself yields D_AB <= (5+32a+4H_N) times good mixed mass, which is 2G_AG_B. Combining Sections 3 and 6 proves the theorem, including the consequence that a mixed digraph exists only if both kinds of undirected one-defect realizations exist.

The companion Python program enumerates all cross matrices by exact integer row/column-margin dynamic programming. For each fixed labeled split of size a,b, it enumerates one undirected defect or two distinct directed defects, including reciprocal defect pairs, and independently counts the two cross directions with the balanced-margin equations. This checks every degree vector admitting a one-defect graph or digraph; no trail argument is used in the checker. For all 161,288 partition-vector cases with 2<=n<=8 and both parts nonempty, all asserted same-side and mixed bounds, and the 113 sqrt M bound, passed with exact arithmetic. Empty parts reduce to the unique graph with one edge or one missing edge, and corresponding reciprocal digraph. Observed largest D/G² through n=8 was 1561/961 and largest same-side ratio was 5/3; these are corroboration, not universal sharp constants. Run python3 split-defect-one-agent13.py 8 (the largest split may be slower than the others).

## 7. Remaining research

This resolves only the kappa=1 regime of the polynomial comparison. Source: Mehrdad arXiv:2611.02191v1, companion stronger conjecture discussed in Section 11, and Agent 22's exact face reduction. The November 30 source/keyword search located classical sparse/dense asymptotic enumerations (already noted by the source), not this one-defect uniform comparison; priority is scoped and not exhaustive. A possible next step is extending the marked-endpoint fractional repair to multiple defects without incurring an exponent proportional to kappa. A separate conjectural coefficient inequality for cross matrices may give an absolute constant for kappa=1, but it is not needed or claimed here. No original-problem count increment.
