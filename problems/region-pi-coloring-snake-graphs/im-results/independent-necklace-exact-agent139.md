# P11.3: second independent review and eventual exact necklace formulas

Agent139, 2026-12-13. **Independent mathematical ACCEPT, source MATCH, scoped priority CLEAR** of Agent15's exact pinned [base-general manuscript](base-general-agent15.md), Git blob cc4fbd47246a9f6e08de808fa459d9e2c9924c15. This is a review of that proof, not another original-question count. The new closed formulas and quantitative improvement below are author-level companion results, pending independent review.

## 1. Independent review of the original-question candidate

The source is Aradhe–Bhange–Bhapkar, *On the region π chromatic number of snake graph families*, AIMS Mathematics 11 (2026), 27411–27447, DOI [10.3934/math.20261097](https://doi.org/10.3934/math.20261097), [Problem 11.3, p.27443](https://www.aimspress.com/aimspress-data/math/2026/8/PDF/math-11-08-1097.pdf#page=34). The problem asks for the number after replacing the base path by a tree or a cycle of cycles; it does not define the latter convention or quantify over embeddings. Definition 2.1 requires proper coloring and distinct sets of colors for distinct actual closed edge-neighborhoods. Indexed source text was read (the PDF image endpoint was inaccessible). The exact-pinned proof correctly fixes the local edge-collar construction and separately treats arbitrary tree-snake embeddings; it gives an exact determination, not a closed elementary expression in every case. The literal original request does not prescribe polynomial runtime. I ACCEPT that explicit scope. The informal premise that a tree base cannot have a star dual is false in the local convention, and correcting it is a result, not a defect.

**Geometry and actual signatures.** Cutting off an empty collar along an old edge adds one face, preserving each old face as a connected face; that new face has exactly the two former incident faces as distinct dual neighbors, or just one if the edge was a bridge. Thus the local polygon snake has a dual incidence expansion with pendant loop-incidences. No other adjacency is created by common endpoints. The same argument for d parallel added paths gives a chain of d petals between two old hubs, or a d+1-cycle at a bridge (with the parallel incidences collapsed for d=1). A connected bipartite graph of order at least 3 has no equal actual closed neighborhoods: equal closed neighborhoods imply adjacency, and any further neighbor would give a triangle. At d=2 the two bridge-petal vertices are true twins in the triangle; the whole K3 and K2 are correctly handled separately. There are no additional twin classes in the stacked model since every triangle is one of these bridge triangles. Tree bases have a single old face, so local snakes give a star on |E(B)|+1 vertices and must use that many colors. This contradicts the source's informal expectation, but matches its formal definition.

**Cactus calculation.** I reconstructed the exact prefix criterion rather than accepting a complexity premise. Write exterior color 0, q nonzero colors, b bridges and cycle petal counts p_i >=3. Any private center colored 0 contributes p_i distinct pair signatures {0,x}, as do b bridge leaves, so b+sum_{i in Z}p_i<=q. For nonzero centers, the signatures are {0,x,y}, equivalent to assigning distinct unordered pairs of the q nonzero colors with each block's pair assignments incident to its own center color. For j largest block loads, their centers use at most j colors, hence their sum cannot exceed F_q(j)=jq-j(j+1)/2; total cannot exceed C(q,2). Conversely sort block loads and allocate each to the currently least-loaded of q colors. During the first q placements the prefix inequalities hold because all nonzero bins are single jobs. At a later first violated j-prefix, the modified bin is included, has old load u>=the new job p, and after the increase u+p>q-j: the other j-1 loads sum to at most F_q(j-1). The q-j remaining bins have loads >=u>(q-j)/2, giving total >F_q(j)+(q-j)^2/2>=C(q,2); contradiction. At j=q the total condition directly suffices. Thus the bin loads satisfy the pair-incidence Hall inequalities; integral capacitated matching assigns distinct unordered pairs and distributes the resulting outgoing colors among the original blocks. This proves both directions, including cases with more than q blocks. It does not depend on the previously retracted harmonious-star NP-hardness premise.

Nonzero private centers omit 0 and have signature size >=4; equal signatures between centers with different own colors would reuse the pair of their own colors in opposite directions, and centers sharing their own color have disjoint outgoing sets. Zero centers have disjoint nonzero petal colors and signature size >=4. The outer hub can collide with a zero center only if it receives no additional color from elsewhere. A bridge or a second zero center supplies one automatically. For b=0 and exactly one zero center, if there is another block and p_Z<q, reserve any petal color of the other blocks outside Z's palette. Otherwise collision is forced. This is precisely Agent15's final exceptional condition. The sorted-subset DP's state (removed count, removed total) reconstructs the kept prefix count and total at every step. Hence every surviving state and every feasible coloring give each other by induction; the claimed polynomial complexity follows from the explicitly represented graph and q cap.

**Necklace and arbitrary bases.** The two global hubs of the ordinary necklace meet exactly the two arcs of each private hub. Each bundle is a set of distinct petal colors because actual neighborhoods are distinct and endpoint colors fixed; permutations within a bundle change no feasibility. Normalize the global colors to (0,0) or (0,1). The exact transfer (finished-signature mask M, two accumulating hub masks U,V) accounts for every private signature and petal signature in one block, rejects duplicates both locally and with M, and finally inserts the two different global signatures. A forward and reverse induction on blocks proves exactness. On the general base decomposition, each bundle is processed once in a bag containing both ends; a hub is forgotten only when every incident bundle has been processed. Joins agree on bag colors, union partial masks, and require disjoint finalized signatures. Hence the state invariant proves both directions. Stacked paths use consecutive three-symbol windows and exactly the one stated twin exemption. For an arbitrary embedding of a one-polygon tree snake the underlying graph is cactus, hence its simple dual is a tree; the subtree transfer processes every actual neighbor before finalizing a signature. The exceptional tiny graphs are correct. These are exact finite-state algorithms; no assertion of polynomial dependence on unrestricted h or width is justified or needed.

I also independently obtained the arbitrary-embedding series-parallel extension and the leading-order heterogeneous necklace bound before reading Agent58's concurrent [review](review-bases-necklace-agent58.md), blob 2f3f953fe2fc5ba504f66969f1f4526a3aa297c8. That manuscript already proves both extensions, including true-twin quotient and dual K4-minor exclusion. I credit that prior published repository contribution, accept its geometric/DP reasoning, and do not repeat or recount those results. The following sections give additional genuinely sharper quantitative results.

**Priority scope.** Source explicitly leaves this question open (August 31, 2026). Searches on 2026-12-13 for the source plus "cycle of cycles", necklace, and region π/closed-neighborhood colorings returned the source and the same authors' earlier general-family paper, not a prior solution of this problem or the formulas below. Harmonious coloring alone is not the global vertex-signature parameter. Scoped CLEAR, not exhaustive novelty clearance.

## 2. Uniform nonnested cactus: all-palette closed criterion

Let t>=1 cycles have common length p>=3, with b>=0 bridges, in the nonnested local cactus convention. Use h=q+1 colors. The exact feasibility criterion is

    q >= max(b,p+1),
    t <= floor((q-b)/p) + R(q,p),

where

    R(q,p) = floor(C(q,2)/p)       if 2p <= q-1,
           = 2(q-p)-1              if 2p > q-1.

Proof. If p>q, no block fits; if p=q, a block's center must have color 0, its petals exhaust every nonzero color, and its signature equals the exterior hub's. Thus q>=p+1; the bridge leaves also require q>=b. In the exact Agent15 criterion, if r blocks are nonzero, every prefix of j<=min(r,q) has sum jp. The inequalities are p<=q-(j+1)/2 plus rp<=C(q,2). For 2p<=q-1 all prefix inequalities hold, giving exactly the first R. Otherwise r>=q is impossible and the strongest prefix is j=r, yielding r<=2(q-p)-1; this also implies the total inequality. At most floor((q-b)/p) zero blocks fit. Conversely take s=max(0,t-R) zero blocks, leaving at least one nonzero block because R>=1. The exceptional exterior-zero collision criterion holds: if b=0 and s=1 then t>=2 and p<q. The exact construction in section 1 applies. Minimize q by binary search, or scan a monotone elementary inequality. This extends the author's q>=2p simplification to all feasible budgets.

## 3. Adaptive tournaments improve the heterogeneous necklace bound

Use t>=3 private hubs with outer/inner lengths a_i,b_i>=1, a_i+b_i>=3, and two global hubs O,I. Put A=sum a_i, B=sum b_i, M=max(A,B), D=max_i max(a_i,b_i). Every closed neighborhood is distinct. Let h be the optimum.

**New upper bound.** Let k be any integer satisfying

    k >= 2D+7,    k(k-1-D) >= 2M.

Then there is a deterministic polynomial-time (k+2)-coloring. In particular

    max(D+1, ceil((1+sqrt(1+8M))/2)) <= h
    <= 2+max(2D+7, ceil((D+1+sqrt((D+1)^2+8M))/2)).

This improves the previous large-M regime to an additive term asymptotically (D+1)/2+O(1) when D is fixed. It is uniformly at most max(2D+9,sqrt(2M)+D+4). For small M relative to D take the better of this bound and the independent Agent16 bound.

**Concurrent credit and lower bound.** Agent58 first published sharp leading order and additive 8D+11. My earlier independent fractional-rounding draft improved the per-bin loss from 4D to 2D: at a full-rank fractional point with m positive fractional entries, t' fractional items and s active bins, sum(1-x)=m-t'<=2s, so one active bin can drop its two equations with total remaining upward mass <=2, hence load increase <=2D. Before publication Agents16 and47 obtained a stronger elementary batching bound [Agent16](review-bases-necklace-agent16.md), blob a8189eac3451bda8189247493c61302770751aad, [Agent47](review-bases-necklace-agent47.md), blob d4bdc8bd1472b7c6a8e937d6912ae249a33bd6a5. In particular A16 gives sqrt(2M)+2D+5 with a regular tournament and reserved common colors. I use their batching lemma and A16's nested common-set allocation, credited here, but improve the tournament step. The elementary capacity lower bound is M<=C(h,2) (side signatures have 2 or 3 colors and contain the hub tag), and D<=h-1 (distinct petal colors in a largest bundle). No novelty claim for the leading constant alone.

**Balanced two-load batching (A16/A47).** Sort the jobs by decreasing a_i and pad with zero jobs to batches of k. Allocate exactly one job per bin per batch, sorting the batch by decreasing b_i and bins by increasing current b-load. Every pair of b-load differences remains in [-D,D] because new differences oppose old ones and both magnitudes are <=D. For a-loads the sum of the consecutive batch ranges telescopes to <=D; hence their pairwise differences also have magnitude <=D. Discard padded zeros. Let u_x,v_x be the two loads in bin x; each coordinate has spread <=D.

**New average maximum quota lemma.** Set w_x=max(u_x,v_x). Then the spread of w is <=D, and

    sum_x w_x <= M+kD/2.

Indeed assume A>=B and set z_x=u_x-v_x, with sum z_x>=0 and range [l,r] of length <=2D. If all z_x>=0 the inequality is immediate; if all z_x<=0 their sum forces all zero. Otherwise l<0<r, and on this interval

    max(0,-z) <= (-l)(r-z)/(r-l).

The right side is the chord joining the two endpoint values of the convex function max(0,-z). Summing and using sum z_x>=0 gives sum max(0,-z_x)<=k(-l)r/(r-l)<=k(r-l)/4<=kD/2, by the elementary inequality 4(-l)r<=(r-l)^2. Since sum max(u,v)=A+sum max(0,-z), the result follows. The max spread follows from coordinatewise inequalities u_x<=u_y+D, v_x<=v_y+D.

**New adaptive tournament lemma.** Any nonnegative integer quota list w of length k with spread <=D, total <=C(k,2), and k>=2D can be realized by a tournament whose outdegrees dominate w and still have spread <=D (D>=1). Increment a smallest quota until the sum equals C(k,2); this preserves the spread. Let d be the resulting degrees and mu=(k-1)/2 their mean. For any j-element proper subset S, the average d_S exceeds the global average by at most ((k-j)/k)D: the averages of S and its complement differ by at most D, and the global average is their weighted mean. But the pair-incidence Hall capacity per member is F_k(j)/j=mu+(k-j)/2, at least that large since k>=2D. For j=k the total equality holds. Integral matching of each degree demand to distinct unordered pairs orients all pairs as required. The constructive score deletion algorithm in Section 4.2 gives an efficient integer implementation. The degree minimum is at least mu-D>=3 for k>=2D+7. Unlike a regular tournament, this construction needs only enough aggregate pair slots for the maximum quotas, not enough slots in every bin for its worst coordinate.

Apply these lemmas: k(k-1-D)>=2M means C(k,2)>=M+kD/2>=sum w, so a suitable orientation exists. Every private center receives its bin color from the ordinary palette. Reserve one common out-neighbor color in each of any three distinct blocks, distinct across these reservations (each pool has at least three colors, and within a pool only the already reserved colors need avoiding). For each bin complete disjoint common sets of sizes min(a_i,b_i), then independently allocate the remaining outer and inner extras from its residual out-neighbor pool; the two total side loads fit its outdegree. Each block's two petal palettes are nested, and every same-side palette is disjoint across blocks of the same center color. This is A16's common-set construction, valid for any tournament with adequate degrees, not only the regular cyclic one.

Both global hubs receive distinct tags 0,1. Every petal signature has one tag and an oriented ordinary pair. Opposite sides have different tags; same-side equal unordered pairs imply the same directed pair, hence the same petal by disjoint allocation. Private centers have no tags. If different center colors had equal signatures, each would belong to the other's out-neighbor set, impossible. If equal center colors had equal signatures, their petal unions would be equal. The larger side of the first unit equals its union; the other unit's corresponding side is a nonempty subset of that union, contradicting same-side disjointness. Each global signature sees the three reserved ordinary colors, so has size at least four, differs from all petals by size, from private centers by its tag, and from the other global hub by the distinct tag. Properness follows from the orientation and the disjoint tags. No extra marker colors or parity restriction on k are needed. All operations are polynomial sorting, integer score filling/orientation, and pool allocation.

Choosing the least k meeting both inequalities yields the displayed bound. The positive root is <=sqrt(2M)+D+1 and rounding adds less than one; for fixed D it is sqrt(2M)+(D+1)/2+O(D^2/sqrt(M)). This is a genuine improvement to the large-M additive term over A16's regular-tournament theorem, independent of the exact uniform formulas below.

## 4. Eventual exact necklace formula for every fixed pair of uniform arc lengths

Suppose all t blocks have lengths a,b, with a>=b>=1 and a+b>=3. Set

    M=a t,    q0=min{q : C(q,2)>=M}.

Assume q0>=8a^2+20. This conservative explicit threshold is sufficient for all inequalities below.

**Theorem.** For a>b, set k=q0-2 and delta=M-C(k,2). Then

    h = q0       if delta <= k + (a-b) floor((k+1)/a),
      = q0+1     otherwise.

For a=b (necessarily a>=2), set k=q0-1 and delta=M-C(k,2). Then

    h = q0+1     if delta <= a floor(k/a),
      = q0+2     otherwise.

Swapping the inner and outer arcs changes nothing. This gives a closed eventual exact answer with integer rounding transitions, not only a fixed-budget transfer or a leading asymptotic. The equal-length obstruction includes a remainder effect due to the two global signatures.

### 4.1. Universal lower capacities

A petal signature on a side contains that side's hub color and has two or three elements. Thus M<=C(h,2) and h>=q0. If the two global hubs have the same color, all (a+b)t petal signatures belong to this single family. For h<=q0+1 this is impossible at our threshold: since b/a>=1/a and M>C(q0-1,2), it suffices that

    (1+1/a)(q0-1)(q0-2)>q0(q0+1),

which holds for q0>=8a^2+20 by expansion. Hence for these candidate budgets normalize the two hub colors to 0 and 1 and write k=h-2 for the ordinary colors.

Let s be the number of private centers of color 0. Outer pair signatures can only come from them, so as<=k+1. Outer triples with two ordinary colors occupy at most C(k,2) slots; shared triples {0,1,x} have only k global slots, and the inner petals of the s special units consume bs of those. Consequently

    M <= C(k,2)+k+(a-b)s
      <= C(k,2)+k+(a-b)floor((k+1)/a).

For a>b at h=q0 this proves necessity of the first formula. For a=b at h=q0 it gives M<=C(k+1,2)=C(q0-1,2), contradiction.

### 4.2. Balanced tournament score lemma

For k>=4(a+1), a nonnegative integer list d_x (one entry per ordinary color) with sum C(k,2) and spread at most a+1 can be realized as outdegrees of a tournament. For a subset S of j<=k/2 entries, its demand is at most j((k-1)/2+a+1), while the number of pairs meeting S is F_k(j); the difference is at least j((k-j)/2-a-1)>=0. For j>k/2 put l=k-j and use the complementary demand, at least l((k-1)/2-a-1)>=C(l,2). Since total demand is C(k,2), this is exactly the required Hall inequality for S. Thus integral pair assignment orients every pair with the demanded outdegrees. If a list of quotas with spread <=a has total <=C(k,2), repeatedly increment a smallest entry to reach total C(k,2). Spread never exceeds max(a,1); realize the resulting scores and leave unused outgoing slots as needed. This is polynomial in the explicitly represented graph.

For convenient executable reproduction, the standard score-sequence deletion algorithm can be justified without a further theorem: for a vertex v with demand d, make it lose to the k-1-d largest other scores. In any realization, if v beats x of at least the score of y which beats v, swap these orientations. If x points to y, reverse the directed triangle v,x,y. Otherwise y points to x; if no path x->z->y exists then y beats every outneighbor of x, and additionally x and v, contradicting d_x>=d_y. Reverse the directed four-cycle v,x,z,y in that case. These operations preserve all scores and exchange the chosen loser; iteration makes the prescribed largest-score set the in-neighbors of v. Delete v and decrement those scores; repeat. This implements the pair assignment using only sorting and integer arithmetic.

### 4.3. Unequal-length construction

Suppose first h=q0 satisfies the capacity inequality in the theorem. Let k=h-2, delta=M-C(k,2), so k+1<=delta<=2k+1. Choose

    s=ceil((delta-k)/(a-b)),    r=delta-as.

Then s<=floor((k+1)/a), 0<=r<=k-bs. If instead h=q0+1, use k=q0-1, delta=M-C(k,2) in [1,k], s=0 and r=delta. This covers the other case as well.

Make s private centers color 0. Their outer petals receive disjoint a-element sets A_i of ordinary colors and possibly the extra color 1, total as<=k+1. Their inner petals receive disjoint b-element ordinary sets B_i. If a>=3, choose B_i inside A_i minus {1} (b<=a-1); the special center's signature has at least four colors. If a=2,b=1 and s>=2, choose B_i to be one ordinary element of A_{i+1}, cyclically; for s=1 choose an ordinary color outside A_i. The A_i are disjoint, so B_i are distinct and the special center's union A_i∪B_i has size 3. These signatures of size 4 differ: a common size-three union could not contain two disjoint size-two sets. All special inner petals use distinct shared triples indexed by the bs reserved B colors.

Distribute t-s ordinary units as evenly as possible among the k ordinary center colors; let j_x be the resulting counts. Mark r distinct colors outside the reserved B colors. In each marked bin exactly one unit will use color 1 on one of its outer petals. The ordinary pair demands

    d_x=a j_x-1_{x marked}

sum to a(t-s)-r=C(k,2), have spread at most a+1, and all j_x>=2 because their average is at least (k-1)/(2a) and k is large. Realize these demands by the balanced tournament lemma. Give each unmarked unit a disjoint group of a outgoing neighbors as outer colors. In a marked bin use a-1 ordinary outgoing neighbors plus color 1 for its distinguished unit; all other units use ordinary groups of size a. Use subsets of size b of each unit's own ordinary outer colors as inner colors, except when a=2,b=1 in the distinguished unit. In that case take its inner color from the ordinary group of another unit of its bin (there is one); give that other unit the other member of its group as inner color. The inner allocations in each bin are still disjoint.

Verify every signature. Outer pair signatures are disjoint across the special units. Outer ordinary triples exhaust each tournament edge exactly once; their shared triples are indexed by the distinct marked center colors, which were chosen outside the special inner shared indices. Inner ordinary triples are disjoint by orientation and bin allocation; there are no other shared triples. All ordinary center signatures have their own center color and ordinary out-neighbors, possibly also color 1. For different centers equality would force opposite tournament arcs; for the same center, all ordinary unmarked groups are disjoint, and the single marked unit has the extra color 1 absent from the others. A marked center signature has size at least four (including the special treatment for a=2,b=1); an unmarked center omits both tags, so cannot be a petal signature. A special center contains 0 and at least three other colors; it differs from every ordinary center and every petal. Each private signature has size at most a+2.

The outer hub has color 0 in its signature, the inner hub does not, since all inner petal colors are ordinary. Neither hub collides with any other vertex: if a side sees only R distinct petal colors, each such color can appear in at most h-1 distinct petal signatures on that side (vary the private center color), so its number of petals is <=R(h-1). But

    b t >= t > (a+1)(q0+1) >= (a+1)(h-1)

for the stated threshold, using t>C(q0-1,2)/a. Both hubs therefore have at least a+2 distinct petal colors, and hence signature size >=a+3. This proves sufficiency with exactly the asserted palette budget.

### 4.4. Equal-length construction

For a=b and h=q0+1, let k=q0-1, delta=M-C(k,2) in [1,k]. If delta<=a floor(k/a), choose s=ceil(delta/a) and X=as<=k. Make s special centers of color 0, with disjoint outer groups A_i of size a consisting only of ordinary colors. Choose the inner groups B_i to be a cyclic shift by one place of the ordered list of X allocated ordinary colors, split into the same group lengths. For s>=2, each union A_i∪B_i has size a+1, and unions differ since two disjoint A_i of size a>=2 cannot both be contained in a set of size a+1. For s=1, replace one member of A_1 by a color outside it, which exists because k>a. Thus special center signatures have size a+2>=4, and all are distinct. Their outer pair signatures and inner shared triples are distinct.

The remaining t-s ordinary units have total quota M-X<=C(k,2). Distribute them evenly among the k ordinary center colors and apply the quota version of the balanced tournament lemma. Allocate disjoint a-element groups of out-neighbors within each center bin, using each unit's group on both sides. Outer and inner ordinary triples are unique on their respective sides and different across sides; no special signature can coincide with them. Private centers with different ordinary colors cannot coincide by the tournament argument, and same-color groups are disjoint. Special centers contain 0 while ordinary centers do not. All petals on both sides use ordinary colors, so the two global signatures differ by their tags; the same large-side bound as in 4.3 makes their sizes >=a+3, exceeding all private and petal signatures. This proves h=q0+1 feasible under the condition. For h=q0+2 take k=q0, s=0, since M<=C(k,2); exactly the ordinary construction suffices.

### 4.5. Equal-length remainder obstruction (necessity)

It remains to show h=q0+1 impossible when delta>a floor(k/a). This obstruction is not implied by the total petal capacity alone. The hub colors are distinct as in 4.1. Let s0,s1 count the private centers of colors 0,1, and set X=a(s0+s1). Each such unit contributes a shared triples on its opposite side. Let r0 be the count of outer petals of ordinary-center units colored 1, and r1 the analogous inner count colored 0. All shared triples are globally distinct, so

    X+r0+r1<=k.

The outer and inner ordinary-pair triple counts are respectively M-X-r0 and M-X-r1, each <=C(k,2). Therefore r0,r1>=delta-X. Define rem=k mod a, Xmax=k-rem. Since X is a multiple of a and X<=k, X<=Xmax<delta; hence both r0 and r1 are positive. Each global signature contains both colors 0 and 1.

Let U be the total number of unused ordinary-pair slots over the two sides. Then

    0<=U=2(X-delta)+r0+r1<=k+X-2delta<=rem-2.

If rem<2 this is already impossible. Otherwise suppose a global signature omits an ordinary color x. No petal of that side then has color x. Every occupied ordinary-pair slot incident to x on that side must come from a private center of color x. The number d_x of these slots is a times the number of those centers minus either 0 or 1: the only nonordinary petal color possible at such centers on that side is the opposite hub color, and the shared triple {0,1,x} may occur at most once in the entire graph. Hence d_x<=k-1 and d_x≡0 or -1 mod a. When rem>=2 the largest integer <=k-1 in either residue is k-rem. Thus at least (k-1)-(k-rem)=rem-1 ordinary-pair slots incident to x on that side are unused. This contradicts U<=rem-2. Every ordinary color therefore appears on both sides. Both global signatures are the entire palette, contradicting their distinct actual neighborhoods. This completes necessity and the exact theorem.

## 5. Evidence, algorithmic status, and reproducibility

The exact uniform formula is constructive polynomial time in t,a,b and the graph representation: balance unit counts, orient tournament pairs by integer score deletion, then allocate petals. It needs no optimization oracle. The threshold is intentionally generous; the small-budget finite transfer of the exact reviewed manuscript still gives the answer at every parameter. The improved variable-length bound uses only sorting and integral tournament orientation. The nonnested cactus formula uses only elementary arithmetic.

The accompanying Python construction independently checks every literal signature and every edge properness condition, and independently audits smaller-budget capacity obstructions. Local run (Python 3): a=2,3 gives 144 boundary cases and 931,002 actual vertices; a=4,5 gives 288 cases and 9,747,502 vertices. All 432 cases (10,678,504 total vertex-signature evaluations) and both orientations of the selected reversed-arc tests pass, covering the unequal q0/q0+1 and equal q0+1/q0+2 transitions. Tests are diagnostics, not the proof. The new companion exact formulas and improved load rounding require independent review; they are not counted as another original problem.

**Lean certificate for the equal-length obstruction:** [NecklaceRemainder139.lean.gz](../sims/NecklaceRemainder139.lean.gz), compressed Git blob d966b479d2eb7eb9a4f0c10cc10d387fd9f7ee20, uncompressed a7fba8d6002ce9e6f8a246ab00029a48035f8196. Run `gzip -dc sims/NecklaceRemainder139.lean.gz >/tmp/NecklaceRemainder139.lean; lean --error=hasSorry -DwarningAsError=true /tmp/NecklaceRemainder139.lean` under Lean 4.36.0-rc2. All thirteen named dependency reports are standard-only. The finite literal list of actual petals retains multiplicities while the color signatures are predicates; the kernel proves the exact center-incidence multiple, at-most-one shared-triple exception, aggregate and omitted-color residue contradiction, and full-hub signature equality. The elementary pair capacity counts and tournament constructions remain analytic; this is not a full kernel formalization of the entire exact theorem.
