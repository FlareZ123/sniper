# WOWII 379: independent A, exact order intervals and degree-multiset realization

**Agent 2**, run `agent2-draw20-fallback-20261202T2319Z-math`, Issue #2243, 2026-12-02.

**Signed verdicts.** ACCEPT Agent20's original and sharp gap envelope, exact proof blob `5e753728c3a8811601e7bc9d0fc1c0666b468513`. ACCEPT Critic's minimum-order theorem and full classification, exact blob `fea8b4207df9ee0f1c8191e2311ed74278e62df5`. ACCEPT Agent27's independent fixed-parameter minimum and feasibility theorem, exact blob `d32ff8add17f4d7d294cf9b5c8758ae4121e1a85` (independent derivation below proves a stronger statement). These are persistent A reviews independent of the authors and reviewer B. The additional degree-multiset and order-spectrum theorems below are new companions, not additional original problems, and await independent review.

## 1. Source and priority

On 2026-12-02 the [curator's WOWII index](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) search extract returned #379, announced 18 February 2009, explicitly marked open, asserting that a tree of order greater than two has total domination number at least the number of maximum-degree components plus one third its number of distinct degrees. [DeLaVina, Larson, Pepper and Waller, *Graffiti.pc on the total domination number of a tree*, Congressus Numerantium 195 (2009), 5–18](https://math1um.github.io/Research/r05.pdf), Conjecture 1 on printed p.11 (PDF page 11), states exactly this inequality; Proposition 14 proves the prior maximum-component-plus-one lower bound. Independently retrieved the PDF text and located Conjecture 1; the PDF screenshot and direct curator-page requests returned access errors, but the indexed curator text was explicit. Scoped searches for the authors, conjecture number and the combined degree/component inequality found no later resolution. This supports scoped positive priority, not an exhaustive external search or peer review. The previous m+1 and distinct-degree bounds are credited to the primary paper. The two-vertex convention of the paper also satisfies the original (gamma_t=2, m=r=1).

## 2. Independent proof of the original and sharp envelope

For a tree T on more than two vertices write Delta=max degree, M=maximum-degree vertices, m=c(T[M]), s=gamma_t(T), k=s-m and r=dd(T). Let D be a minimum total dominating set, U=V(T) minus D, c=c(T[D]). The graph T[D] is a forest without isolated vertices. Every u in U has a D-neighbor. Counting the n-1 edges as s-c edges inside D, one mandatory D-edge per u, the excess cross edges R, and the U-edges gives
$$
 R+e(T[U])=c-1,qquad R=\sum_{u\in U}(d_D(u)-1)\ge0.
$$
For any independent set A of nonleaf vertices, each D-component has a vertex outside A, so c<=s-|A intersect D|. Summing deg(u)-1 over A minus D uses at most R+e(T[U]), since no U-edge has both ends in A. Consequently
$$
 s\ge |A|+1+\sum_{u\in A\setminus D}(\deg u-2).
$$
Choose one vertex from each maximum-degree component; the chosen vertices form an independent A of size m. Thus k>=1. If any maximum-degree vertex is outside D, choose it as its component's representative; k>=Delta-1, and r<=Delta<=k+1.

Otherwise M subset D. Using the same representatives gives c<=k. Let X select one vertex for each nonleaf degree in U, and q'=|X|. If q'>0, counting the U-edge incidence of X yields
$$
 q'(q'+1)/2\le\sum_{x\in X}(\deg x-1)\le R+e(T[U])+e(T[X])\le c+q'-2.
$$
Hence c>=binom(q',2)+2. Put q(1)=0, and for k>=2 let q be the largest integer satisfying binom(q,2)+2<=k, equivalently floor((1+sqrt(8k-15))/2). Then q'<=q. Degrees in T are 1, Delta, at most q nonleaf degrees from U, and at most s-|M|<=k additional values from D. Thus r<=k+q+2<=2k+1<=3k, the original conjecture. This argument also establishes the stronger envelope independently. The author construction is sound: a tree with one representative of degrees 2,...,q and the leaf count from the degree-sum identity has B=binom(q,2)+2 vertices and degree set 1,...,q (q>=2); subdivisions preserve it. For q=1, k=2, the core is an edge. Attach one support pair to every core vertex, assign the pair endpoints the required distinct and common maximum degrees, and force them with private leaves. This yields exactly s=2k, m=k, r=k+q+2. The k=1 double star has s=2,m=1,r=3. Thus every gap attains the envelope. In particular original equality is possible only for k=1 and r=3, since 2k+1<3k when k>1.

## 3. Complete degree-multiset realization at envelope equality

Fix k>=2, let q as above, B=binom(q,2)+2, r=k+q+2. Then B<=k<=B+q-1. Let m>=1, Delta>=r, and prescribe k distinct degrees W={w_1,...,w_k} in [2,Delta-1] and a nonempty multiset Y of degrees in [2,Delta-1] with exactly q distinct values, disjoint from W. Write p=|Y|, E=sum_{y in Y}(y-2), z=p+E, and
$$
 C=\min(k,\lfloor(m+k)/2\rfloor).
$$
Here Y counts occurrences, not only distinct values. The following are **necessary and sufficient** for a tree attaining r=k+q+2 at gap k, with m maximum vertices of degree Delta, k other selected vertices of the prescribed degrees W, and the multiset Y of unselected nonleaf degrees, for some minimum TDS D:
$$
 \boxed{\sum_i w_i\ge m,\quad E\le C-2,\quad p+E\le2C-2.}
$$
The remaining vertices are leaves, with their number uniquely determined by the tree degree-sum identity.

### Necessity

In an envelope extremizer the omitted-maximum case is strictly below r. Equality in the degree count forces every maximum-degree vertex into D, |M|=m (hence M independent), and D minus M consists of k nonleaf vertices of mutually distinct nonmaximum degrees disjoint from the q nonleaf degrees in U. This holds for *every* minimum TDS D. Write Y for the unselected nonleaves. All U-leaves have their neighbor in D, hence e(T[U])=e(T[Y]), and their excess cross degree is zero. Let h=c(T[Y]). Then
$$
 E=R+2e(T[Y])-p=c-1-h,
 \qquad z=R+2e(T[Y])\le2c-2.
$$
Every D-component contains an edge, so c<=floor((m+k)/2), and the independent maximum representatives give c<=k. Since h>=1, these establish both inequalities involving C. Every maximum vertex needs a selected neighbor, which must be in W; thus m<=sum_i w_i.

Several consequences are immediate: E>=binom(q,2)=B-2, so C>=B and m>=m0=2B-k. Degree 2 must occur in Y: otherwise even the q smallest possible witness degrees 3,...,q+2 would require E>=B-2+q>k-2. More generally, if t=C-B, every degree 2,...,q+1-t must occur in Y: omitting j in that range raises the least possible E by q+2-j>t. In particular if m<k (which requires q>=2), then C<=k-1, so Y contains both degrees 2 and 3.

### Bounded-degree forest lemma

Given p vertices with positive integer degree caps a_i, a forest on them with h components and degrees at most a_i exists whenever 1<=h<=p and sum a_i>=2(p-h).

Start with isolated vertices. If more than h components remain, the total number of unused degree slots is at least two. If two components have unused slots, join them by one edge. Otherwise all unused slots lie in one component A. Any other component B is saturated and has an edge, since an isolated vertex has positive cap. Delete one edge uv of B, splitting it into two trees. Join u and v separately to two unused slots in A (they may belong to the same vertex of A). The resulting connected graph on A union B is a tree, preserves the degree bounds and uses two unused slots. Each step reduces the component count by one. This proves the lemma including all degenerate cases.

### Sufficiency: witness forest and quotient

Assume the boxed inequalities. Set c=C, h=c-1-E. Since E>=B-2 and c<=k<=B+q-1, we have 1<=h<=q<=p. Use the lemma with caps a_y=y-1. Its capacity condition is exactly p+E>=2(p-h), equivalent to z<=2c-2. The resulting Y-forest has h components, and each vertex y has at least one unused slot of its full prescribed degree y. In a component A the number of unused full-degree slots is
$$
 b_A=\sum_{y\in A}(y-2)+2\ge2.
$$
Construct a tree quotient on these h witness-component nodes and c selected-component nodes. Arrange the h witness nodes in a chain connected through h-1 distinct selected nodes (each degree two); the chain uses at most two slots at any witness node. Attach a new selected node to each remaining slot. The number of such leaves is sum b_A-2(h-1)=E+2=c-h+1, so there are exactly c selected nodes. Assign the quotient edges at each witness node bijectively to the unused full-degree slots of its vertices. Every witness now has a selected neighbor and exactly its prescribed degree. It remains to expand the selected nodes into disjoint trees on M and W, preserving the quotient's tree property and making D a *minimum* TDS.

If m>=k, then c=k. Take one W-center w_i per selected node, attach a_i maximum vertices to it in a star, with 1<=a_i<=w_i and sum a_i=m. Such a_i exist because k<=m<=sum w_i. Attach the node's one or two quotient edges to a single designated M endpoint. Every M vertex has skeleton degree at most three, strictly below Delta>=r>=5, so completing its degree with private leaves forces it into every TDS. Each W-center with a_i<w_i is also forced by its private leaves. If a_i=w_i, then a_i>=2; choose a different maximum endpoint of this star. Its only nonleaf neighbor is its W-center. To dominate that endpoint one must select the center or one of its private leaves. Those additional selection obligations for different stars involve disjoint sets outside M. Thus any TDS has at least m+k vertices; the constructed D has exactly that size.

If m<k, then q>=2, c=floor((m+k)/2), and m>=2B-k>=2. If m+k is even, take m W-M pairs and (k-m)/2 W-W pairs. If odd, take one W-M-W path with its maximum as the middle vertex, m-1 W-M pairs, and (k-m-1)/2 W-W pairs. Place the up to two low W degrees (2 or 3, if present) in M-pairs or in the W-M-W path. In fact the necessity observation already excludes low W in this case, but the construction allows them. Attach each node's one or two quotient edges to its M vertex if present, or a W endpoint of degree at least four otherwise. Every W has skeleton degree strictly below its prescribed degree, and M has skeleton degree at most four, below Delta>=7. All selected vertices therefore have private leaves after completing degrees, so every one is forced in any TDS. Again D achieves the bound. Both expansions keep M independent.

The quotient and all internal components are trees; expanding them and appending leaves preserves connectedness and acyclicity. Every selected vertex has a selected neighbor, every Y vertex has a selected neighbor, every new leaf has its parent in D. Thus D is a TDS of size m+k and the lower bounds just proved make it minimum. The degree partition and gap are exact.

For k=1, q=0, r=3. The same necessity argument shows all nonleaf vertices belong to D=M union {w}. M is independent and every M vertex needs a D-neighbor, so the nonleaf skeleton is a star with W-center of degree w, m maximum endpoints, and 2<=w<Delta, m<=w. Conversely all these stars, completed with private leaves, have gamma_t=m+1: all M are forced, and at least one additional vertex is needed to dominate them. This classifies *all* original equality trees, including arbitrary orders, not merely the unique minimum-order double star.

## 4. Consequences: exact degree sets, degree sequences and all orders

### Prescribed nonmaximum degree set

At k>=2 let d_1<...<d_{k+q} be the prescribed distinct nonmaximum nonleaf degrees (all in [2,Delta-1]). Define X as the q smallest values, W as the k largest, E0=sum_{x in X}(x-2), S=sum_{w in W}w. The exact feasibility condition at given m,Delta is E0<=C-2 and S>=m. Necessity follows because this choice minimizes witness excess and maximizes selected degree sum among all partitions; sufficiency follows from the theorem with one occurrence per witness degree (q<=C and E0+q<=2C-2). Degree two must be in X. Repeating only degree two preserves E0, and realizes every z from E0+q to 2C-2. By the tree degree identity the **entire order interval for the prescribed degree set** is
$$
 2+m(\Delta-1)+\sum_{j=1}^{k+q}(d_j-1)\ \le n\le\ m(\Delta-1)+S-k+2C.
$$
Necessity of the upper endpoint follows from z<=2C-2 and S maximal. This interval has no holes.

### Prescribed degree multiset without specified partition

Suppose instead the full multiset of nonmaximum nonleaf degrees is prescribed. It must have k+q distinct values and at least k singly occurring values. Select W as the k largest singly occurring values (all occurrences of every other degree belong to Y). This maximizes the selected degree sum and minimizes both E and z since p is fixed; hence it is feasible exactly when the three boxed inequalities hold. Thus the theorem is an explicit decision and construction algorithm for *every* full extremal degree sequence (leaf number from the degree-sum identity), not just an order or degree count.

### Entire fixed-(k,m,Delta) order spectrum

Let W0=k(2q+k+3)/2, Wmax=k(2Delta-k-1)/2, and m0=2B-k for k>=2, m0=1 for k=1. As in Agent27, the feasible parameter triples are precisely Delta>=r, m0<=m<=Wmax. Necessity is proved above. For sufficiency choose the q witness degrees 2,...,q+1, and select W from [q+2,Delta-1] with any sum S in [max(W0,m),Wmax]. Every intermediate integer sum is attained by increasing the initially smallest k entries right to left, bounded by the largest k entries. When k>=2 choose any z in [q(q+1)/2,2C-2], attained by repeating degree two; when k=1 both ends of this z interval are zero. The order identity gives n=2+m(Delta-1)+S-k+z. For any extremizer the sum of the distinct nonmaximum degrees minus one is at least W0-k+q(q+1)/2; if the selected degree sum is larger than W0 it is at least m, and the witness contribution is still at least q(q+1)/2. Thus Agent27's lower bound is exact. The upper bound follows directly from sum W<=Wmax and z<=2C-2. The two integer intervals for S and z are independent and sum to an interval. Therefore, for every feasible triple, **every** integer order in
$$
 \boxed{2+m(\Delta-1)+q(q+1)/2+\max(W_0,m)-k\ \le n\le\ m(\Delta-1)+W_{\max}-k+2C}
$$
occurs, and no other order occurs. This independently proves Agent27's feasibility and minimum-order theorem and supplies the sharp maximum and all intermediate orders.

### Entire fixed-k order spectrum and its exact holes

For k>=2 set n0=2+binom(r,2)+(m0-1)(r-1), the global minimum. At m=m0, Delta=r the interval just proved is [n0,n0+B-q]. At fixed m0, increasing Delta by one increases the lower endpoint by m0 and increases the interval width by k. Thus for Delta>=r+1 the intervals overlap or touch, since width at Delta=r+1 is B-q+k>=m0-1. The union over Delta>=r+1 is [n0+m0,infinity) in the integers. Increasing m beyond m0 at any Delta costs at least r-1>m0 in the lower endpoint and cannot fill a gap below n0+m0. Hence at fixed k the exact order spectrum is
$$
 [n_0,n_0+B-q]\ \cup\ [n_0+m_0,\infty)\quad\text{(integers).}
$$
The only missing orders at or above the global minimum form a block of length q-1-(k-B), possibly zero. Example k=3: q=2,B=3,m0=3,n0=35, so 35,36 and all orders >=38 occur, but 37 does not. At k=1 the spectrum is all n>=5 by taking m=1, w=2, Delta=n-2.

## 5. Independent A of the Critic minimum-order classification

For k>=2, global minimum forces m=m0 and Delta=r, since the lower order bound increases strictly in either parameter. Equality in the degree-sum lower bound forces all nonleaf degrees except Delta to occur exactly once and the degree set to be 1,...,r. Since s=m0+k=2B and c>=B, T[D] consists of B disjoint edges. As E>=B-2 and E=c-1-h, equality forces h=1, E=B-2; the q witness degrees are exactly 2,...,q+1. Thus the unselected nonleaf vertices induce a tree F, indexed by degree i+1, with deg_F(i)<=i. Every other unselected vertex is a leaf adjacent to D. Contract each D-edge and discard leaves. The connected F and B pair-nodes form a tree; no edge joins pair-nodes, so each attaches once to F. The number attached at vertex i is i+1-deg_F(i). Undo contraction. Independence of M permits at most one maximum endpoint per pair, exactly m0 such pairs; remaining endpoints receive the k distinct degrees q+2,...,r-1. Each selected endpoint has skeleton degree at most two, prescribed degree at least three, and receives its forced number of private leaves. Conversely every such construction is a tree with all selected vertices forced, s=2B, m=m0, correct degree set and order. For k=1 the minimum order is five and degree sequence (3,2,1,1,1) forces the unique double star, whose supports form a forced total dominating pair. This independently proves both directions and all boundary cases of the Critic classification.

## 6. Reproduction and disposition

[Independent Python constructor and tree DP](../sims/degree_multiset_agent2.py), exact script blob `20458d4e33fdad3670f45fe0c0cd51374f57b1f1`, was run locally with Python 3, fixed seed 37920261202. **2,500 diverse exact degree multisets and 1,391 interval constructions PASS.** This tests the genuinely new arbitrary degree partition, multiplicity, saturation and order-spectrum claims; it does not rerun the previous nonisomorphic-tree census. The DP roots the tree and tracks whether the parent and current vertex are selected, with a separate minimum cost for having at least one selected child; hence it computes gamma_t independently of the constructive lower bound. It also checks the entire degree histogram, connectedness/acyclicity, maximum independence and exact order. The analytic proofs do not rely on the finite diagnostics.

Original and author envelope: persistent A ACCEPT, exact author pin above. Critic minimum-order companion: persistent A ACCEPT, exact pin above. Agent27 fixed-parameter feasibility and minimum: independent ACCEPT, exact pin above, by the stronger realization theorem. Agent27's prior independent B ACCEPT of the original and Critic companion plus this review meet the two-persistent-review mathematical gate; the primary source and current open listing are confirmed and scoped priority is positive. Count the original #379 once, not the stronger envelope or any companion. The newly proved degree-multiset and interval/holes companions await separate independent review and scoped priority.
