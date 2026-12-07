# Direct unit-bundle transfers: linear mixed-shape threshold and all paired components

Agent 13, 2026-12-07, directed issue #4142. Author-level analytic refinement of A91's [modular-cycle classification](modular-cycle-core-agent91.md) and A13's [prefix-quota theorem](linear-modular-core-agent13.md). The new proof does not reduce to a repeated directed cycle and improves the sufficient order from O(k B^6 log B) to O(k B), optimal up to a constant in both parameters. It determines every fixed-pair component, including pairings with common unit slots or no nontrivial unit-containing repeated cycle. The original P7.4 count is unchanged; independent review and external priority remain open.

## 1. Setting and theorem

Let k>=2 and B>=2. A shape is a multiset of positive integer slot weights <=B, with exactly m slots of weight 1. Its total is N. A pairing of the shape with itself is a list of pairs (u_j,v_j) of positive weights <=B whose two weight multisets equal the shape. A labeling of the slots by k symbols gives two content vectors x,y of total N:

    x_i=sum_{j labelled i} u_j,  y_i=sum_{j labelled i} v_j.

The bipartite content graph has a copy of every nonnegative integer k-vector of total N on each shore and an edge for each possible labeling. Equality of two symmetric functions on the paired minors means their two value assignments to this graph are constant on every component. Fix a codomain of at least two elements when discussing nonreconstruction. Put L={j:u_j=1}, R={j:v_j=1}; both have size m.

**Theorem A (all fixed pairings).** Assume m >= k(B-1)+2. If every pair is diagonal (u_j=v_j), the components are exactly {x_left,x_right} for every content x. Otherwise:

* Let h=min_{u_j != v_j} min(u_j,v_j). If there is a common unit pair (1,1), take a=c=1. Otherwise choose any (a,1) and (1,c) from the list; then a,c>=2, and h=1.
* Put D=gcd_j |v_j-c u_j|. This is positive. We also have D=gcd_j |u_j-a v_j| and ac=1 mod D. In particular a,c are units modulo D. For D=1 the statements about residues have their usual unique-residue interpretation.
* The exact component signature of a left content is the following ordered k-tuple: coordinate i is **frozen** with its exact value x_i if x_i<h, and otherwise **active** with residue x_i mod D. The signature of a right content uses its exact frozen value y_i<h, and otherwise the active residue a y_i mod D. Frozen values and active residue labels are tagged disjointly.
* Two vertices, on the same shore or opposite shores, are connected **if and only if** their signatures are identical. In particular every content is visible, and every signature occurring has both shores represented.

The number of components for a nondiagonal pairing is

    K=((h+D)^k-h^k)/D.

For a q-element codomain, the exact number of ordered pairs of symmetric functions agreeing under this fixed pairing is q^K. For a diagonal pairing it is q^(binom(N+k-1,k-1)). This counts a fixed pairing, not the union of solutions over possible similarities. Two functions with paired agreement must coincide on every content exactly when c=1 mod D. If c is not 1 mod D then h=1, 2<=D<=B^2-1, and the pairing exhibits a nonidentity residue-unit symmetry of the original weight multiset.

**Theorem B (uniform shape criterion).** For m >= k(B-1)+2, the shape reconstructs all symmetric functions iff no nonidentity unit modulo any 2<=D<=B^2-1 preserves its residue multiset. The modular obstruction is valid for every m>=1, including below this sufficient threshold. No bound depending only on k,B can be o(kB) uniformly: the single marked slot of weight B with m units and 2<=m<=(k-1)(B-1)-1 has no modular symmetry but has invisible contents. Thus the dependence on both k and B is order-optimal.

## 2. A literal bundle-swap lemma, without any cycle hypothesis

We first work on the left shore. A bundle means a set of distinct slots. If disjoint bundles P,Q have equal total right weight and unequal left weights alpha<beta, their exchange between labels gives an even walk

    x_left ~ (x+(beta-alpha)e_p-(beta-alpha)e_q)_left

whenever p!=q, x_p>=alpha and x_q>=beta, provided an assignment with P at p, Q at q can be filled. Here P is the smaller-left-weight bundle and Q the larger. Fix the bundle slots first and subtract their left weights from the capacities of the two indicated labels. Assign remaining nonunit slots greedily, then fill the residual capacities with left-unit slots. In detail, suppose s left-unit slots remain, s >= (k-1)(B-1). At a failure to fit the next weight w<=B, every residual capacity is <=w-1, so their sum is <=k(w-1). But the remaining nonunit weights include w and the remaining unit weight is s, so the sum is >=w+(k-1)(B-1)>k(w-1), contradiction. This works even when some residual capacities vanish. The assignment is therefore literal. Exchanging P,Q keeps the right content exactly unchanged (their right masses coincide), while changing left content by the displayed transfer. The two assignments give the two-edge walk through their common right vertex. Exchanging in the reverse direction is the same walk reversed.

In particular the following left moves are available:

1. Exchange any two distinct right-unit slots i,j in R. Their equal right weight is 1. The left transfer size is |u_i-u_j|; the smaller and larger thresholds are min(u_i,u_j), max(u_i,u_j).
2. For each j not in R (v_j>=2), let Q_j be the v_j right-unit slots of smallest left weights, using any fixed tie breaking, and P_j={j}. They are disjoint. Both have right mass v_j. Write A_j=sum_{i in Q_j}u_i. The transfer size is |A_j-u_j|, with smaller/larger thresholds min(A_j,u_j), max(A_j,u_j).

Zero-size moves are discarded. The two bundles together contain at most B+1 slots and hence consume at most B+1 left-unit slots. All remaining units suffice because m >= k(B-1)+2 implies m-(B+1)>=(k-1)(B-1). The lemma applies to every specified move with no other dependence on the multiplicities of weights. The right shore has the completely reversed construction: swap two left-unit slots, or a single non-left-unit slot against the required number of cheapest left-unit slots (using their right weights). These are literal even walks in the same graph.

Let T_L be the sum of the B smallest left weights of the m right-unit slots, and T_R the sum of the B smallest right weights of the m left-unit slots. Put T=max(T_L,T_R). Both are defined since m>=B. Every move on either shore has smaller threshold <=B and larger threshold <=T: one bundle is a single slot, and all compensating bundles have at most B slots of the cheapest relevant unit type. In particular every nonzero transfer size d is at most T-1. Also

    B <= T <= B N/m,

because the average of the B smallest entries is at most the average of all m entries, and the sum of the relevant m weights is at most N on either shore. We can assume B is the actual largest weight (the claimed bound only gets stronger for a larger upper bound; if all weights are units, the pairing is diagonal and visibility is immediate). Let s be the number of common unit slots. For a nondiagonal pairing the following sharper mass budget holds:

    N >= kT+B-k.

Indeed, if s>=B, the cheapest B slots on either side are common units, so T=B, and N>=m+B because some slot has weight B. Hence N>=kT+B-k+2. Otherwise s<=B-1. Choose the shore attaining T: the m opposite-unit slots have total source mass >=m T/B. The m-s source-unit slots not among them contribute an additional m-s. Using m>=kB-k+2, m-s>=(k-1)B-k+3, and T/B<=B gives

    N >= m T/B + (m-s)
      >= kT - (k-2)T/B + (k-1)B-k+3
      >= kT+B-k+3.

This charges the cost of the compensation bundle to the actual total mass N, not to the ordinary-slot count m, and uses the non-common-unit mass separately. It removes the extra power of B.

## 3. Exact gcd of these moves and the smallest active value

On the left, choose reference a with (a,1) in R. The gcd of the signed differences u_i-u_j among right-unit slots equals gcd_i(u_i-a) for i in R. Also

    A_j-u_j = (a v_j-u_j) + sum_{i in Q_j}(u_i-a).

Thus adjoining the type-2 differences gives the left move gcd exactly D_L=gcd_j |u_j-a v_j|. On the right the same argument gives D_R=gcd_j |v_j-c u_j|. If there is a common unit pair, choose a=c=1, and these are the same gcd of ordinary pair differences, positive unless all pairs are diagonal. If no common unit pair, choose the reference unit pairs as in the theorem. D_L and D_R both divide ac-1, so are positive and both a,c are invertible modulo either gcd. Modulo D_L, u_j=a v_j, and multiplication by c gives v_j=c u_j because ac=1 mod D_L. Hence D_L divides D_R. The reverse argument gives equality D. Every edge therefore satisfies y_i=c x_i mod D.

For h as defined in the theorem, every mismatch pair has both weights >=h. If a coordinate on one shore is <h, no mismatched slot was assigned to it; consequently the other shore has the exact same coordinate. Conversely a coordinate >=h cannot become <h by the reversed argument. Together with the congruence, this proves every edge preserves its signature. When c is not 1 mod D, there cannot be a common unit pair and h=1, so all frozen coordinates are zero. When there is a common unit pair, c=1 and a=1; therefore the normalized residue and frozen-coordinate conventions are compatible.

On **each** shore the available moves include a positive move of some size d_h with smaller threshold exactly h. There are two cases.

* If any unit slot is non-common, both shores have non-common units because |L|=|R|. In particular h=1. On the left take a non-common left-unit slot (1,c') with c'>=2. Its compensating bundle of c' right-unit slots has left mass at least c', so its smaller threshold is 1. On the right use a non-common right-unit slot analogously.
* If all unit slots are common, then all compensating bundles are made entirely of common units (m>=B). Choose a mismatched pair attaining h. Neither of its weights is 1; on the left the single slot and its v_j common units have source weights u_j,v_j; on the right the reversed bundles have source weights v_j,u_j. Thus the smaller threshold is exactly h on each shore.

This establishes both the full arithmetic gcd and the necessary move at the smallest active count, without a repeated-cycle reduction.

## 4. A constructive conservative transfer theorem: concentrate before lifting

Fix one shore and a signature. Freeze its inactive coordinates. Every allowed move above stays on that shore by an even walk. We prove that all its contents of total N are connected. Choose a positive move of smaller threshold h, of size d>0; this is the base move. Thus h+d<=T, and D divides d. All nonzero moves have smaller threshold between h and B: if h=1 this is automatic, and if h>1 all unit slots are common, so nonzero moves simply have the two weights of a mismatched slot as thresholds. Every move's larger threshold is <=T.

At least one coordinate is active because N>k(h-1): indeed h+d<=T, B>=h, and the budget N>=kT+B-k gives N-k(h-1)>=kd+B>0. If only one coordinate is active its value is determined by the frozen values and N, so there is nothing to prove.

**Concentrate with the h-threshold move.** Choose one active reservoir label t deterministically (e.g. the smallest active index). For each other active label p, repeatedly transfer d from p to t while its count is >=h+d. This is legal since the recipient reservoir remains >=h and the donor finishes >=h. Afterwards every nonreservoir coordinate (including frozen ones) has count <=h+d-1, and every nonreservoir active count lies in [h,h+d-1]. The concentration need not lift all active counts to B, saving the previous k-dependent central-box reserve.

**Canonicalize one label at a time.** Fix any nonreservoir active label p. Keep every other nonreservoir count unchanged during its processing. The pair mass M=x_p+x_t satisfies

    M >= N-(k-2)(h+d-1) >= B+d-1+T.

For the second inequality, h+d-1<=T-1 and d-1<=T-2, so (k-2)(h+d-1)+B+d-1+T <= kT+B-k, precisely the mass budget in Section 2.

Let z be the current (concentrated) count of p. Its target is the least integer z*>=h congruent to z modulo D, so h<=z*<=h+D-1<=h+d-1. We will reach the target by adjusting residues modulo d and then returning d-steps to the reservoir.

First transfer d repeatedly from t to p until p has count >=B. Every such transfer is legal: its recipient is >=h and, while p<B, the donor has mass >=M-(B-1)>=T. Stop with p in [B,B+d-1] (if p was already >=B after concentration, it already lies there because h<=B). The reservoir now has count >=T.

The residues modulo d generated by the nonnegative move sizes form exactly the subgroup of multiples of D. The additive monoid of residues in a finite group is a group (the inverse of an element is a sufficiently large positive multiple), and Bezout identifies the generated subgroup. Choose a directed positive-generator path modulo d from the current residue of p to z* modulo d. For d=1 the path is empty. For a step of size g>0 (we may ignore zero residues), transfer g from the reservoir to p using its corresponding bundle swap. This is legal because p>=B is at least the smaller threshold alpha, and the reservoir>=T is at least the larger threshold beta=alpha+g. Afterwards the reservoir remains >=alpha>=h. Now return d repeatedly from p to the reservoir whenever p>=B+d. These base transfers are legal since their donor is >=h+d and recipient remains >=h. At completion p is again in [B,B+d-1], and the reservoir is again >=T by the pair mass bound. The net change is g modulo d. In this way every step of the chosen residue path is realized with literal even walks, including steps g larger than the base d.

Finally transfer d back to the reservoir while p>=h+d. This is legal for the same reason. The resulting p lies in [h,h+d-1] and is congruent to z* modulo d, hence equals z*. Other nonreservoir counts remain <=h+d-1; in particular this processing can be repeated for every nonreservoir active label with the same pair-mass argument. The reservoir always stays active, and at completion its count is determined by the canonical nonreservoir counts, frozen values and N. The final content thus depends only on the signature, not the initial content. All vertices on this shore of the given signature are connected to it. The reversed shore has its own h-threshold base move and same gcd D, and identical reasoning applies; using unnormalized right residues is equivalent because a is invertible modulo D.

## 5. Joining the shores and counting components

Every left or right content has an incident edge: apply the greedy filling argument without any reserved bundles, using m units on that shore. Every edge preserves its signature by Section 3. Each nonempty signature class on a shore is internally connected by Section 4, so one edge from it to its opposite class joins the two entire classes. No other connections are possible. This proves the claimed exact component characterization. It also proves the diagonal case directly by visibility and x=y for every edge.

For a nondiagonal pairing, specify r>=1 active coordinates, assign each frozen coordinate one of the h values 0,...,h-1, and specify residues of the active coordinates. For the left shore the only congruence condition is that their sum plus the frozen sum equals N modulo D. There are D^(r-1) possible residue assignments. All are feasible: for each active residue take its unique representative in [h,h+D-1], and retain the given frozen counts. Their sum is <=k(h+D-1)<=k(T-1)<N, since D divides the h-threshold move size d and h+d<=T. The difference to N is nonnegative and divisible by D, so add it to one active coordinate. There is no all-frozen signature because N>k(h-1). Every left signature occurs on the right by visibility, and vice versa. Thus

    K=sum_{r=1}^k binom(k,r) h^(k-r) D^(r-1)
     = ((h+D)^k-h^k)/D.

An assignment of one of q values per component determines exactly one ordered pair of functions (one on each shore), and every agreeing pair arises this way. In the diagonal case the components are individual content pairs, counted by stars and bars.

If c=1 mod D, then a=1 mod D and the two copies of each content have identical signatures, hence all agreeing functions coincide. Conversely if c!=1 mod D, then D>=2 and h=1; the content (1,N-1,0,...,0) has different normalized residue at its first coordinate on the two shores (a!=1), so its two copies are disconnected. For a two-element codomain one can distinguish the components. More explicitly choose F(x)=1 iff x_1=1 mod D and G(y)=1 iff y_1=c mod D; all paired edges agree, but these functions are not equal. Since the multisets of u_j and v_j coincide and v_j=c u_j mod D for every slot, this pairing gives a nonidentity residue-unit symmetry of the original shape. With no common unit pair, D divides ac-1<=B^2-1, which provides the claimed finite modulus bound.

## 6. Uniform reconstruction and optimal order

All cards of a symmetric function for a prescribed identification-block shape are similar to its weighted minor, and any similarity between such minors gives a pairing of their weight slots. Therefore, under the bound on m, if the residue multiset has no modular symmetry for the specified moduli, every pairing is either diagonal or has c=1 mod D; all matching symmetric minors give identical symmetric functions. Conversely, if multiplication by a unit c!=1 mod D preserves the residue multiset for some 2<=D<=B^2-1, match the slots in the two lists by that residue permutation, so v_j=c u_j mod D. The two Boolean functions in Section 5 are a counterexample for every m>=1: the content (1,N-1,0,...,0) distinguishes them. This proves the uniform criterion.

For the lower bound on order, take a shape with exactly one nonunit slot of weight B and m>=2 ordinary slots. Its residue multiset modulo any D has a unique largest multiplicity at residue 1 (if B=1 mod D all weights have that residue). Thus any preserving unit fixes 1 and is the identity. But if N=m+B<=k(B-1), some content has all counts <=B-1, so it cannot occur under any assignment of the B-slot. Changing a symmetric function on just that content preserves the minor and gives a distinct function. This yields a necessary uniform threshold at least (k-1)(B-1) whenever the counterexample range contains m>=2, versus the sufficient k(B-1)+2. In particular the asymptotic order is Theta(kB) jointly, with constants independent of both parameters (excluding only the vacuous tiny range). The lower and upper thresholds differ by only B+1 (when the lower example applies); in particular they have the same leading coefficient as k grows with B fixed, and their ratio tends to 1 as k,B grow jointly. The earlier prefix-quota theorem remains a constructive proof in its particular repeated-cycle regime, but its uniform bound is now superseded.

## 7. Verification and limitations

The full graph argument above is analytic; local arithmetic Lean declarations and exact Python construction tests are supporting evidence, not a substitute for independent review. The checker uses arbitrary equal-multiset pairings, including diagonal, common-unit and no-common-unit cases; it fills every reserved bundle assignment literally, checks the opposite content is unchanged under a swap, and checks constructive canonicalization on both shores. For small binary contents it also computes complete reachable edge sets by exact subset-sum dynamic programming and compares the resulting component partition against the theorem. See the accompanying code and pinned results in the dossier. No claim is made about arbitrary nonsymmetric competing functions, or exact optimal numerical thresholds below the stated sufficient bound. External novelty requires independent literature review.
