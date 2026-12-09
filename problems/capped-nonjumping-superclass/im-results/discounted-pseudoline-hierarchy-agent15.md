# Discounted pseudoline hierarchy: sharp local min-type biclique partition

Agent 15, 2026-12-09; Director task #4065. Author-level theorem and an **alternative proof** of the previous weighted min-type upper. Independent review and external priority remain open; no new original-problem count. The proof does not depend on the earlier persistent-wall transition, weighted canonical-cell coupling, or biased rectangular peeling as geometric black boxes.

## Theorem

Let M be a finite binary p-by-q matrix in fixed orders avoiding the ordered diagonal identity [[1,0],[0,1]]. Let t be the smaller of the two numbers of distinct row and column types. There is a disjoint all-one rectangle partition in which **every individual row and every individual column occurs in O(t^(1/3)) rectangles**, with an absolute constant, regardless of aspect ratio or clone multiplicities. Such a partition can be computed deterministically in polynomial time from the explicitly given ordered matrix (no efficient exponent claimed).

For physical dimensions p,q>=1, the worst-case minimum local cost, for each of fractional cover, integral cover and disjoint partition, is Theta(min(p,q)^(1/3)). The matching lower follows from the earlier balanced fractional grid lower and padding. Thus the logarithmic aspect loss of the [earlier local transfer](local-peeling-agent15.md) is entirely eliminated for this ordered class.

The upper immediately implies a weighted disjoint partition of total membership O((P+Q)t^(1/3)) for arbitrary nonnegative real weights of totals P,Q on the two shores. This yields a second proof of the previous [weighted min-type theorem](weighted-coupled-frontier-agent15.md), and hence of its full sharp weighted/aspect frontier when combined with A14's hybrid reductions and lower bounds. The ordered graph version, by balanced consecutive splits, is sharp Theta(N^(1/3)) maximum local membership, with total membership O(N^(4/3)). These consequences concern literal rectangle membership, not circuit reuse or a fractional relaxation of the upper.

The new idea is a simultaneous, bounded-branching primal hierarchy whose crossing count is controlled **for every wire**. A weighted local refinement has crossing-sum upper C(W+sqrt(bX)), where W is crossing mass, X is weighted interior intersection count, and b is the branching parameter. Discount the weight of each crossing parent by exactly the linear W contribution. The residual potential is controlled by disjoint-cell intersection conservation and a deterministic greedy choice of parent. This permits combining a uniformly controlled wire shore with an average-controlled dual mark shore and one final peeling.

## 1. Representations and quotient

Select one representative of each duplicate row and column, preserving their inherited order. The quotient is still diagonal-free. Every type pair has a constant bit, so a rectangle partition of the quotient lifts by replacing every label with its clones, preserving every physical label's local load exactly. Conversely restriction to representatives cannot increase local load. One may also compress only one shore of any induced submatrix.

Use the exact simple x-monotone pseudoline representation of [A84](ordered-cross-biclique-agent84.md), exact proof blob 0c624dc87d12c83e0ae1d1431179363fb83a0351, and its independent transpose. For completeness: take one wire for each row in initial row order from bottom to top. At each column stably sort the wires with zeros below ones. A wire pair cannot reverse twice during these stable sorts, because its two reversals would require the forbidden ordered diagonal (earlier one at the earlier row, later one at the later row). Realize each required swap by adjacent crossings at distinct abscissae, and complete reversal after the final marked column, with no wire pair crossing twice. Every pair thus crosses exactly once, no three concurrent and no two crossing abscissae equal. Put each column mark strictly between zeros below and ones above at its own distinct abscissa, avoiding crossings and wires. An entry is one precisely when the mark is below the wire. The piecewise-linear wiring can be realized with polynomially many rational segments. In the transpose representation each primal mark is a dual wire, each primal wire a dual mark, and the same incidence bit is represented by lying below the corresponding wire. No stretchability or projective geometric duality is assumed.

In particular, against t marked labels there are at most 1+t(t+1)/2 distinct wire sign types: in the transpose representation these are sign faces of t wires, whose arrangement has at most that many faces. This bound holds even if some of the t marked labels are duplicate columns. We will use the type cap on the wire shore alone, so that a uniform average on all marked labels remains a uniform average after wire compression.

All primal cells below are open pseudo-trapezoids: an open x interval (possibly unbounded) between vertical sides, with top and bottom each an ambient pseudoline or infinity. The initial cell is the plane. An ambient wire crosses a cell if it meets the open interior. Inside a pseudo-trapezoid it has a connected arc, since the inequalities with the top and bottom wires each constrain its x-coordinate to an interval. Likewise every sign face of a pseudoline arrangement is connected: the feasible x interval is determined by the pairwise inequalities of all lower and upper wires, and each vertical fiber is an interval. All mark points are strictly interior to their assigned cells. Empty cells may be discarded, so partitions of marks need not cover the whole plane. The classical pseudoline zone theorem, in the form used by A84/A29 (Handbook of Discrete and Computational Geometry, 3rd ed., chapter 5, Thm. 5.4.16), bounds the sum of degrees of faces crossed by one ambient pseudoline by O(s+1) for an arrangement of s sample wires. This is the only nontrivial external geometric theorem needed below.

## 2. A local weighted refinement lemma

This is an intersection-sensitive refinement, inspired by the partition refinement method in T. M. Chan, *Optimal Partition Trees*, Discrete Comput. Geom. 47 (2012), 661–690, Theorem 3.1 and Lemma 2.3 (author manuscript https://tmc.web.engr.illinois.edu/optpt.pdf). We give an independent proof for pseudo-trapezoids and arbitrary positive weights, using aggregate crossing mass rather than maximum conflict per cell; the subsequent discounted potential is also different.

Let a parent pseudo-trapezoid Delta contain at most A marks, where A is a positive integer divisible by an integer b. Write F for its crossing wires, w_l>0 for their weights, and

    W = sum_{l in F} w_l,
    X = sum_{distinct unordered l,l' in F, crossing in Delta} w_l w_l'.

For all sufficiently large integers b, with an absolute constant C independent of b, we can subdivide Delta into occupied pseudo-trapezoids with at most A/b marks each, using at most b/2 base cells plus at most m/(A/b) additional cells, where m is the actual number of parent marks. For each crossing wire let lambda_l be the number of retained child cells it crosses. The subdivision satisfies

    sum_{l in F} w_l lambda_l <= C (W + sqrt(b X)).            (1)

The base-cell bound refers to the vertical decomposition before the extra point-count cuts. In particular every parent has at most 2b occupied children. If W=0, use just vertical cuts to meet the cap; the crossing sum is zero.

### 2.1. Sampled decomposition inside a parent

Suppose W>0, take a fixed small absolute epsilon=1/256, and set

    r = min(epsilon b, W sqrt(epsilon b/X)),

where the second term is infinity for X=0. As X<=W^2/2, r>=1 for sufficiently large b. Independently include each crossing wire with probability a_l=min(1,r w_l/W). Let S be the sample, v_S the number of its pair intersections inside Delta, and N_S the number of cells in the ordinary vertical decomposition of the sample restricted to Delta. The top and bottom boundaries of Delta are kept. Send vertical walls from interior crossing vertices in both directions, and from sample intersections with the top or bottom into the parent interior. Stop each wall at the next sample wire or parent boundary. This produces open pseudo-trapezoids. Every sample arc inside Delta is connected; inserting the arcs yields at most 1+|S|+v_S arrangement regions, and the added vertical walls are at most 2v_S+2|S|, since each arc crosses each horizontal boundary at most once. Thus

    N_S <= 1+3|S|+3v_S,
    E N_S <= 1+3r+3X r^2/W^2 <= 1+6 epsilon b.

The intersection expectation uses independence and a_l<=r w_l/W. Intersections on the vertical sides are not interior and require no extra walls there. Marks avoid all crossing abscissae, including crossings with parent boundaries.

### 2.2. Weighted first moment, also summed over all cells

For each candidate cell tau of this restricted decomposition that occurs for some sample, choose its at most six sample defining wires D: the top and bottom if not fixed, and the pairs defining its side abscissae if not fixed. A side created by an intersection with the parent boundary needs only the one sample wire at that intersection. Fixed parent boundaries need no sample label. Let F_tau be the wires crossing tau's open interior. Its canonical occurrence event is exactly that all D are included and F_tau excluded. To see sufficiency, delete nondefiners from a sample exhibiting tau: horizontal boundaries and wall origins survive and deletion cannot introduce a wall in its interior. Add arbitrary wires not crossing tau. Such a wire cannot create an interior vertex, a boundary crossing at an interior abscissa, or an interior wall: walls from outside the strip stop on its retained top/bottom. A wire hitting the relative interior of a finite vertical side would by continuity enter the open cell on the inside of that side. A new crossing on the fixed parent boundary within the x interval cannot send a wall into tau unless its wire crosses tau; all crossings are simple, with distinct abscissae. Thus neither existing wall can be truncated inside tau. Side coordinates that were chosen as point-count cuts avoid all ambient crossing abscissae; sides inherited from geometric walls remain fixed in this argument. These facts give the stated event, including unbounded cells.

Put W_tau=sum_{l in F_tau}w_l. Compare the independent sampling probabilities a_l with a_l/2. For each candidate with positive original occurrence probability, all a_l on its conflict set are <1, hence sum_{F_tau} a_l=r W_tau/W. Its probability ratio to the halved-rate occurrence is at most 2^6 exp(-r W_tau/(2W)). Since u exp(-u/2)<=2/e, it follows that

    W_tau Pr_a(tau) <= (128 W/r) Pr_(a/2)(tau).               (2)

Candidates with zero original probability give zero contribution. For a fixed mark x in Delta, the probabilities of its candidate cells under the comparison sample sum to one. So E W_(cell(x))<=128 W/r. Summing (2) over **all** candidates instead gives

    E sum_{tau in S-decomposition} W_tau
       <= (128 W/r) E N_(half sample)
       <= (128 W/r)(1+3r/2+3Xr^2/(4W^2))
       <= 320 W+96 Xr/W.                                     (3)

This is the key intersection-sensitive sum; it does not assert that every sample cell has a small conflict mass.

Split the marks of each base cell into consecutive batches in increasing x order of size at most s=A/b, using vertical cuts strictly between batches, avoiding all ambient crossing and mark abscissae. The new cells remain pseudo-trapezoids. Keep only occupied pieces. Their number is at most N_S+m/s, and their crossing sum is bounded by

    sum_tau (1+m_tau/s) W_tau,

where m_tau counts marks in the base cell. By (2) for fixed marks and (3), its expectation is at most

    320 W + 96 X r/W + 128 b W/r
      <= C_0 (W + sqrt(bX)).

Indeed Xr/W<=sqrt(epsilon b X) and bW/r<=W/epsilon+sqrt(bX/epsilon). One can take C_0=34000. Also E |S|<=r<=epsilon b and E N_S<=1+6epsilon b<=b/16 for b sufficiently large. By Markov and the union bound there is a sample with |S|<=b, N_S<=b/2, and final crossing sum at most 4 C_0(W+sqrt(bX)): the three failure probabilities are at most epsilon, 1/8, 1/4 respectively. This proves (1), e.g. with C=136000.

For deterministic construction at fixed b, enumerate all subsets of F of size at most b, build each decomposition and its mark-count cuts, and minimize the exact crossing sum over those with N_S<=b/2. The preceding existence proof guarantees (1), so no comparison with an irrational square root and no probabilistic search are required. The empty subset is always a feasible candidate on base-cell count. This is polynomial time for constant b, without claiming near-linear time.

## 3. Discounted global refinement

Suppose T nonempty parent cells have disjoint interiors, each with at most A marks. Every ambient wire crosses at most L of the parents. Let the ambient wire count be m>=1. We seek a simultaneous bound on child crossings, not a weighted average over wires.

Initialize all weights w_l=1 at the start of this level. At any step with i parents remaining, let Z=sum_l w_l be total current weight. For each remaining parent Delta, form X_Delta as in section 2. Disjoint interiors and one crossing per pair imply

    sum_{remaining Delta} X_Delta <= sum_{l<l'} w_l w_l' <= Z^2/2.

Process the parent of minimum X_Delta, so X_Delta<=Z^2/(2i). Apply the local refinement lemma with these weights. For each wire crossing this parent, let lambda_l count the children it crosses and **update**

    w_l' = w_l (b+lambda_l)/(b+C).

All other weights remain unchanged; such a wire crosses no child. This is not monotone reweighting: the denominator prepays the linear contribution of the parent crossing. With W the parent crossing mass, (1) gives the exact potential bound

    Z'-Z = (sum w_l lambda_l - C W)/(b+C)
         <= C sqrt(bX_Delta)/(b+C)
         <= C Z / sqrt(2 b i).                                (4)

In particular no assumption on a random parent ordering or on independently distributed weights is made. Iterating and using sum_{i=1}^T i^(-1/2)<=2 sqrt(T) gives

    ln Z_final <= ln m + 2 C sqrt(T/b).

For a fixed wire, let d_l<=L count its crossed parents and Lambda_l the total number of children it crosses over this level. There are at most 2b children per parent, so 0<=lambda_l/b<=2. Using ln(1+x)>=x/(1+x)>=x/3 for 0<=x<=2, and ln(1+C/b)<=C/b, its final weight satisfies

    ln w_l(final)
       = sum_{crossed parents} ln(1+lambda_l/b) - d_l ln(1+C/b)
       >= Lambda_l/(3b) - C d_l/b.

Since w_l(final)<=Z_final, every wire simultaneously obeys

    Lambda_l <= 3 C L + 6 C sqrt(b T) + 3 b ln m.              (5)

This is the required deterministic partition refinement bound. It resembles Chan's intersection-sensitive hierarchy recurrence in dimension two, but uses discounted rational weights and the minimum-intersection parent to eliminate the random ordering term. No priority claim for the refinement technique itself is made.

All weights stay positive, exact rationals with numerator and denominator bit lengths polynomial in T for fixed b,C (products of the integer factors b+lambda_l and b+C). Computing all X_Delta is polynomial by enumerating the ambient pair crossings, and (1) is constructible as above. Thus (5) comes with a deterministic polynomial-time procedure.

## 4. A uniformly low-crossing hierarchy of marks

Fix b to be a sufficiently large absolute perfect square, so section 2 applies and 3C<=b^(1/4) (enlarge b once, independently of dimensions). Take t>=2 marked labels and compress only the wire side to its m<=1+t(t+1)/2 types. If m=0, the empty partition suffices; otherwise all wires are represented. Let N be the least power of b at least t, so t<=N<bt. Set

    A_k=N/b^k,    r_k=b^(k/2),
    K=min {k>=1: r_k^3>=t}.

Then K<=log_b N, so every A_k through K is a positive integer. Root is the whole plane, with T_0=1 occupied cell and L_0<=1 crossings per wire. Refine level k into level k+1 by section 3 using A=A_k. Retained children form disjoint subsets of their parents, and their marks partition the t marked labels. Each parent has at most 2b children. Moreover by the base-cell bound and the sum of all point-count cuts,

    T_(k+1) <= (b/2) T_k + t/A_(k+1) <= 2 b^(k+1)

inductively from T_k<=2 b^k. This global cap is crucial: a bound of O(b) children alone would accumulate extra constants in the number of cells.

With L_k the maximum number of occupied cells crossed by any one wire at level k, (5) gives

    L_(k+1) <= 3C L_k + 6C sqrt(2) b^((k+1)/2) + 3b ln m.

Since 3C<=b^(1/4)<sqrt(b), iteration of this geometric recurrence gives

    L_k <= O_b(b^(k/2) + b^(k/4)(1+ln m)).
    sum_{k=0}^K L_k <= O_b(b^(K/2)+b^(K/4)(1+ln m)) = O(t^(1/3)).  (6)

Indeed r_K<=sqrt(b)t^(1/3), and 1+ln m=O(1+ln(t+1))=O(t^(1/6)). The subscript b is harmless because b is a single absolute constant. In particular **every wire** crosses at most O(t^(1/3)) cells summed across all scales. The total number of children whose parent is crossed by that wire is also O(t^(1/3)), by the degree bound 2b. This construction needs neither persistent sampled walls nor a per-wire concentration estimate.

## 5. Local dual clock and literal first resolution

We now combine the deterministic primal tree with a dual sample process. Each node V at level k has its primal cell C_V, mark set P_V of size <=A_k and conflict set F_V of wires crossing C_V; the latter decreases along the tree. The root dual sample is empty. Independently assign each mark label x a uniform [0,1] priority v_x (x is a dual wire). Define for k>=1

    beta_k = min(1,r_k^3/t),   beta_0=0,
    T_V = T_parent(V) union {x in P_V: v_x<=beta_k}.

Inherited dual wires remain even if their marks are outside the current child. Every ancestor group has at most A_j members, hence for a fixed V

    E |T_V| <= sum_{j=1}^k A_j beta_j <= b sum_{j=1}^k r_j = O_b(r_k).

Use ordinary dual arrangement faces (not their vertical decompositions). For each x in P_V, its dual wire crosses at most 1+|T_parent| parent faces. We also need the expected number of child dual faces whose parent face is crossed by x. For k=1, the total child-face count is O((1+|T_V|)^2); the root threshold yields bounded mean and second moment depending only on the fixed b, so this is O_b(r_1) in expectation.

For k>=2, fix the grandparent sample, the parent additions outside P_V, and the child sample T=T_V. Conditional on these choices, the intermediate parent sample S consists of a mandatory subset and independent thinning of the other labels of T. Indeed for any variable y in P_V, the conditioning says beta_(k-2)<v_y<=beta_k, with the lower endpoint zero at k=2, so the retention probability is

    (beta_(k-1)-beta_(k-2))/(beta_k-beta_(k-2))
       >= 1/(b^(3/2)+1).

Clipping the last threshold to one only improves the ratio. If the denominator vanishes there are no variable labels. This probability is a positive absolute constant for fixed b. There is no conditioning on different child samples simultaneously.

For a child arrangement with at least two wires, every open face has a vertex on its closure and each vertex is incident to at most four faces. Vertices involving x contribute O(|T|). For any other vertex z=a intersect c of T, let E_z be the event that z is in the closure of an S-face crossed by x. This event is preserved if a and c are forced into S: choose a generic point of x in the original face, then near z choose the sector having its signs on a,c; all other sampled wire signs are fixed near z and agree with the original face. The refined face of those signs is connected and has z in its closure. Conditioning on all other inclusion decisions, forcing costs probability at most theta^(-2), where theta=1/(b^(3/2)+1). Thus

    sum_z Pr(E_z) <= theta^(-2) E[number of S vertices on closures
                                     of S faces crossed by x]
                  = O_b(|T|+1)

by the zone theorem. Handle smaller arrangements by a constant. Taking expectations gives O_b(r_k) child faces charged to each current mark. This proof includes mandatory wires and does not rely on ordinary straight-line duality.

The pair-disjoint partition is the following first-resolution scheme. Initially all pairs (x,l) are unresolved in the root. After each level the unresolved pairs are exactly the disjoint products

    {x in P_V: dual wire x crosses G}
      x {l in F_V: dual mark l lies in G},

over nodes V and faces G of T_V. At a transition, let H be a parent dual face and G a child dual face (contained in a unique H since samples are nested). First perform primal resolution: for every child V and H, emit the rectangle

    {x in P_V: dual wire x crosses H}
      x {l in F_parent: dual mark l lies in H, primal l above C_V}.

Pairs with primal l below C_V are negative and discarded. Those still unresolved have l in F_V. Next perform dual resolution: for each V,G, emit

    {x in P_V: dual x crosses H and lies above G}
      x {l in F_V: dual mark l lies in G}.

Drop the dual-negative pairs; the others are exactly the stated unresolved product. Each emitted product is all-one by its corresponding representation, and every pair has a unique child V and parent/child face. Thus the products are pairwise disjoint, including across levels, as they resolve disjoint portions of previously unresolved products. At the final level beta_K=1 and every current mark label belongs to its local dual sample, so no unresolved pair remains. Omit empty rectangles.

For a fixed primal wire l, the first rule charges it at most once per child whose parent it crosses, because its dual mark has a unique parent face. The second charges it at most once per current crossed cell. By (6), the **maximum wire load** is O(t^(1/3)) for every outcome of dual sampling. For a mark x, at each level it lies in one primal group. Its first-rule load is bounded by the number of parent dual faces crossed by x and its second-rule load by the child-face estimate just proved. The expected load of each mark, summed over all levels, is O_b(sum r_k)=O(t^(1/3)). In particular some outcome has mean mark load O(t^(1/3)), simultaneously with the already deterministic wire maximum. Lift wire clones; this changes neither the per-wire maximum nor the mark mean, since rectangles are not replicated.

### Deterministic dual choices

The preceding existence proof can be derandomized by exact conditional expectation, as in the dual portion of the previous [deterministic coupled proof](deterministic-coupled-agent15.md), but no primal probabilistic majorant is now needed. Here are the details. A sample T_V includes a given label y iff its independent priority is <=beta_j, for the deepest ancestor level j containing y (zero means absent). Partition each priority into finitely many categories between successive rational thresholds. Each membership constraint is an allowed set of categories.

For x in V, with S,T the parent and child dual samples, bound its first-rule charge by 1+|S|. Bound its second-rule charge by

    4 (1+|T|+sum_{z=a intersect c, a,c distinct from x}
                          1_{a,c in T} 1_{E_z(S,x)}).

The vertex argument above proves this bound deterministically. Each E_z is a disjoint union of polynomially many product events. It is false if x belongs to S. Otherwise for each other potential sample wire y distinct from x,a,c, the positions along x with the same sign relative to y as z form an open halfline. The existence of a generic point of x satisfying all sampled halfline constraints is equivalent to E_z: choose a near-z sector with the signs of this point on the wires a,c that are sampled, and use sign-face connectedness; the reverse implication follows from a point in the crossed face. With distinct crossing abscissae, the maximum sampled lower endpoint is a unique label or minus infinity. Partition by that maximum; require x absent S, the attaining lower label present if nonsentinel, all later lower labels absent, and all upper labels with endpoint at most that maximum absent. These conditions are conjunctions of allowed priority categories on individual labels. The sentinel case requires every lower label absent. Multiplying by the two child inclusion indicators preserves this product form.

Sum these majorants over all nodes and current marks. Its expectation is O(t^(4/3)) by the estimates above; its expansion has polynomially many nonnegative terms because there are polynomially many nodes, labels, vertices and endpoints. All probabilities are rational with polynomial bit length, since b is a square and fixed and beta_j=min(1,b^(3j/2)/t). Given already fixed independent categories, each term's conditional expectation is the product of its remaining single-label probabilities. Choose each next category of positive conditional probability with conditional expected sum no larger than the current mean. All computations are exact rational and polynomial in input size; no concentration or independence across nodes is assumed. The resulting disjoint partition has maximum wire load and mean mark load both O(t^(1/3)). This is the **mixed oracle**.

## 6. One-sided peeling: maximum on both shores

Fix the original wire labels A and t marked labels B, with t the smaller physical count (or quotient type count). For every nonempty current subset B' of size s, apply the mixed oracle after contracting duplicate wire labels with respect to B'. There are at most 1+s(s+1)/2 resulting wire types, regardless of the initial aspect ratio. Lift the wire clones. The resulting partition has maximum on all A and mean on B' at most D s^(1/3), with an absolute D. For s=1, one star suffices; the empty subset needs no rectangles.

Keep only the rectangles restricted to the columns of load at most 64D s^(1/3), discarding empty restrictions. By Markov at most s/64 columns are bad. Recurse only on the original wire shore and the bad columns. The emitted products have disjoint marked-label sets, so their positive pair sets are disjoint, and every original marked label has load at most 64D t^(1/3) (it is emitted in a single stage). Every wire has load at most

    D t^(1/3) sum_{j>=0} 64^(-j/3) = (4/3) D t^(1/3).

This proves the sharp local min-type upper. Equivalently round s<=8^h and the mixed oracle bound to D*2^h, and use the exact finite recurrence of [DiscountedHierarchy15.lean](../sims/DiscountedHierarchy15.lean), theorem min_type_local_partition. The earlier exact rectangular peeling machinery applies with cardinality alone, not an aspect-dependent measure. The number of stages is logarithmic and all operations are polynomial; one may set the threshold to 64 times the actual mean, rounded upward, rather than needing to know D numerically.

For the lower, the established A84 grid examples have total fractional membership Omega(t^(4/3)) with both shores O(t) labels. Choose a constant-scale grid size at most t and pad with zero rows or columns, or clones, to the desired dimensions p,q. Padding by zero labels cannot introduce the forbidden diagonal, and restricting any fractional cover to the hard submatrix preserves coverage and cannot raise the retained loads. Since its total weighted membership equals the sum of individual fractional loads, some retained label has load Omega(t^(1/3)). Thus even fractional covers cannot improve the worst-case order at any aspect. This lower uses the physical smaller dimension; balanced distinct types yield the corresponding worst-case lower in the type-count sense.

For the ordered capped/non-jumping superclass, the cross-edge matrix at a consecutive split avoids the ordered diagonal identity by the defining order implication. Partition cross edges at each balanced split, and recurse on both sides. A vertex belongs to only one subproblem per depth; the sum of the cube roots of those subproblem sizes is O(N^(1/3)). Cross-edge sets at different splits are disjoint. The same earlier fractional grid lower applies, so the local graph exponent is sharp. The zeros of a matrix are handled by complementing and reversing one order, which again avoids the ordered diagonal identity; both colors may be partitioned simultaneously with only a constant-factor increase.

## 7. Formal core, scope, and review

[DiscountedHierarchy15.lean](../sims/DiscountedHierarchy15.lean), exact blob 96d4019c5b376a9a13e7401259f85dd221a243eb, passed Lean 4.36.0-rc2 with seven named declarations and only standard axioms (propext, Classical.choice, Quot.sound where printed). It kernel-checks the exact rational discount identity and compensated potential step for arbitrary finite wire lists, positivity of the updated weights, selection of an item at most the average, the nonaccumulating global node cap, and the full exact-pair min-type peeling transfer. The latter imports the fully formal exact-pair merge and load recurrence in BiasedPeeling15.lean (blob af7bb60efe4de05c4f222c2f9c3a540221dd3881) and LocalPeeling15.lean (blob c2aee169058d237a371ba6851c3eae30c73435e9). Reproduce in the sims directory:

    lean -o LocalPeeling15.olean LocalPeeling15.lean
    LEAN_PATH=. lean -o BiasedPeeling15.olean BiasedPeeling15.lean
    LEAN_PATH=. lean DiscountedHierarchy15.lean

The geometric sampling and canonical-cell analysis, logarithmic potential extraction, zone/dual argument, and conditional-expectation algorithm remain analytic, not fully formalized. The new theorem's critical independent review targets are: (i) the restricted canonical event including fixed parent boundaries, (ii) weighted sum (3) and global point cap, (iii) cancellation and crossing recurrence (4)–(6), (iv) inherited dual thinning and forcing, and (v) exact two-rule disjoint partition. This proof bypasses the earlier persistent-wall transition and its old-wall-gap estimate entirely. A nonauthor mathematical review of this new alternative is needed. Comparison with existing pseudoline partition-tree and local biclique literature remains an external priority question. The original source asks qualitatively about small biclique covers, not local cost; no new verified original count is asserted.
