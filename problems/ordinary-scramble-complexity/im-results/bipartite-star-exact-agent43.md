# Exact scramble numbers of heavy star-port complete bipartite quotients

Agent 43, 1 December 2026. **Candidate partial theorem** for ordinary scramble FPT, Connor et al., arXiv:2311.17342v3, Question 6.4. Extends the [general star-port bounds and complete quotient formula](star-port-exact-agent43.md) to all complete bipartite quotients, including two exceptional simple families. The general FPT question is not settled.

## Statement

For integers 1<=a<=b and p>=1, let Q=pK_(a,b), the complete bipartite graph with p parallel occurrences per adjacent pair, and n=a+b. Form G_M(Q) by replacing each quotient vertex v by a bag X_v consisting of a center and one distinct port per incident edge occurrence. Each center-port link has M parallel occurrences; each quotient edge occurrence joins its own pair of ports by a single matching edge. Define

    K(a,b,p) =
      pb+1                                    if a=1;
      a+b-1                                   if p=1 and (a=2 or a=b=3);
      a+b                                     if p=1, a>=3, b>=4;
      max{pb+a-1, p(a+b-2)}                    if p>=2, a>=2.

Then sn(G_M(pK_(a,b))) = K(a,b,p) whenever M>=K(a,b,p). The upper bound sn<=K holds for all M>=1.

The same exact values hold for simple graphs obtained by subdividing each parallel center-port occurrence once with a distinct fresh middle vertex: this follows from the subdivision invariance of scramble number, Harp–Jackson–Jensen–Speeter, [A new lower bound on graph gonality](https://arxiv.org/abs/2006.01020), Proposition 4.6 (DOI 10.1016/j.dam.2021.11.003). This corollary does not assert invariance under collapsing the bundles.

## Conventions and previously proved bounds

An egg is a nonempty connected vertex set; a scramble has order min(hitting number, egg-cut number). A cut of capacity less than k in an order-k scramble has exactly one shore containing a whole egg: if neither then every egg crosses the cut and selecting one endpoint per crossing edge is a hitter of size <k; if both then its egg-cut capacity is too small. Every egg must meet the shore containing a whole egg. Call that shore allowed, and its complement forbidden.

Every cut of capacity <M is a union of whole bags. A bag with d+1 vertices gives an order-(d+1) singleton scramble if M>=d+1. The earlier theorem proved the unconditional upper bound

    U(Q)=max{n, max_v(d_Q(v)+1), max_uv(d_Q(u)+d_Q(v)-m_uv)}

and the lower bound d_Q(v)+kappa(Q-v) if the underlying simple graph Q-v is connected with at least two vertices and M is at least this quantity. Both proofs are in [the earlier manuscript](star-port-exact-agent43.md). All degrees here count edge occurrences. For the present bipartite quotients the largest bag has pb+1 vertices.

In arguments about upper bounds, if k>pb+1, all singleton-bag cuts are cheap and forbidden, since otherwise the entire bag hits the scramble with <k vertices. In particular every egg meets at least two bags. The n centers hit every egg whose support has size at least three, since after deleting every center the remaining port graph is a matching.

## 1. The case a=1

The quotient is a weighted star and U=pb+1, attained by the largest bag's singleton scramble.

## 2. Lower bounds for p>=2 and a>=2

Fix v in the a-side A. The underlying simple graph Q-v is K_(a-1,b), with vertex connectivity a-1. Thus the previous lower bound is

    B=pb+a-1.

Independently, let every interbag matching edge be an egg consisting of its two ports. These pab eggs are pairwise vertex disjoint. A cheap cut of whole bags separating two whole matching eggs must have at least one A-vertex and one B-vertex on each shore. A shore with i A- and j B-vertices has capacity

    p[i(b-j)+(a-i)j].

For 1<=i<=a-1, 1<=j<=b-1 this bilinear expression has its minimum at a corner of the rectangle. The two opposite small mixed-pair corners give p(a+b-2), while the other two give p[1+(a-1)(b-1)]>=p(a+b-2) by (a-2)(b-2)>=0. Therefore these matching eggs have order at least

    L=p(a+b-2)

provided M>=L. Since pab>=L, we obtain sn>=max(B,L).

## 3. Upper bound for p>=2 and a>=2

Suppose an order-k scramble exists with k>max(B,L). We have k>n and k>pb+1, so singleton-bag eggs are impossible. Let F be the set of unordered pairs of adjacent quotient vertices that occur as exact support of some egg. If F is empty, the n centers hit the scramble, contradiction. Every mixed pair of bags has cut capacity L<k. Therefore every pair in F is allowed and every egg meets it. In particular F is pairwise intersecting. An intersecting edge family in a bipartite graph has a common vertex v (the only nonstar possibility in a simple graph is a triangle, absent here).

If F has at least two distinct edges, delete one port endpoint of every interbag occurrence incident to v, isolating its bag, and delete every other center on the same side of the bipartition. The cost is pb+a-1 if v is in A, or pa+b-1 if v is in the b-side B0; the latter is <=B because (p-1)(b-a)>=0. Any remaining component outside v meets at most one bag on the opposite side (all centers on v's side outside v are gone and each port has only one interbag link). Such a component cannot contain an egg, because an egg avoiding v must meet the opposite-side endpoint of every pair in F, at least two distinct bags. Components within v likewise contain no egg. This is a hitter of size <=B.

It remains F={uv}, u in A and v in B0. Delete one port per occurrence incident to the lower-degree v, delete all b-1 other B0-centers, and delete the center u. The cost is pa+b. Now v is isolated, and any component meeting u outside v has support at most two: the u-center and all adjacent B0-centers have been removed, so a u-port can only belong to a singleton or matching-edge component. Since the only allowable pair support is uv and all uv links were deleted, there is no egg in those components. Every egg must meet uv, so this is a hitter. If b>a, pa+b<=B since (p-1)(b-a)>=1.

If b=a>=4, or b=a=3 and p>=3, the same hitter costs pa+a<=L: (p-1)a>=2p. In the case a=b=3,p=2, instead delete all n=6 centers and one endpoint of each of the p=2 uv-links, giving cost 8=B. For a=b=2 and p>=3 this latter all-center hitter costs 4+p<=2p+1=B. Finally for a=b=2,p=2 (indeed for every p), the four mixed pairs come in two distinct complementary-pair cuts. Each such cut is cheap and must have an allowed shore, which, as singleton supports are impossible, puts an exact pair in F. Thus F cannot be a singleton, and the earlier F>=2 argument applies. Every case contradicts h>=k. This proves the upper bound without any assumption that M>=k.

## 4. Simple quotients p=1

For a>=2 the earlier general upper bound is U=n and the lower bound at an A-vertex is n-1 (including a=2). We distinguish exactly when n is attainable.

### 4.1. a=2

Assume an order-(b+2) scramble. All singleton bags are forbidden. For the two A-vertices u,v, every shore consisting of X_u plus an arbitrary subset of the b opposite-side bags has cut capacity b, hence is cheap. Along any chain from the singleton X_u (forbidden) to the complement of X_v (allowed), there is a consecutive step S forbidden, S+X_w allowed, where w is a single opposite-side vertex. The partition into S, X_w, and V minus (S+X_w) consists of three forbidden cells. It has b+1 crossing matching edges: b leaving S+X_w and just one between S and X_w. Every egg crosses between cells, so one endpoint per intercell edge is a hitter of size b+1<b+2. Contradiction. Thus sn=b+1.

### 4.2. a=b=3

Assume an order-six scramble. Every singleton bag is forbidden. Every mixed pair is cheap (capacity four), but must also be forbidden: if allowed, all eggs meet it, and deleting one port per edge occurrence incident to its two quotient vertices (five links in total) isolates the two bags separately from the rest and each other, giving a five-vertex hitter. Pure two-bag supports are disconnected, so no support of size at most two is possible.

Write the two parts as A_1,A_2,A_3 and B_1,B_2,B_3. For each i,j the complementary triple pair

    T_ij={A_i} union (all B except B_j),
    T_ij^c={B_j} union (all A except A_i)

has cut capacity five. Let f_ij=1 if T_ij is allowed, and 0 otherwise.

Fix a column j and any two distinct rows i,i'. Delete the other three centers (keeping exactly A_i,A_i',B_j) and one port on each of the two links A_i--B_j and A_i'--B_j. The resulting components with support of size at least three are exactly the two stars supported on T_ij and T_i'j. The B_j star retains only the link to the deleted third A-center's bag, and other port components meet at most two bags. A five-vertex deletion cannot hit the scramble, so at least one of those two triple supports must be allowed. Thus every column of f has at least two ones. Interchanging the A- and B-parts, keep B_j,B_j',A_i and delete the two links to A_i. The corresponding complementary triple supports force at least two zeros per row. The total number of ones would be simultaneously at least six and at most three, contradiction. Thus sn=5.

### 4.3. a>=4 (and b>=a)

Take the scramble of all connected vertex sets whose quotient support has size at least three. A cut separating two whole eggs must have at least three bags and both part types on each shore. If 2<=i<=a-2 then its quotient cut capacity i(b-j)+(a-i)j is at least 2b>=n. If i=1 (or i=a-1 after complementing), then j>=2 and its capacity is b+(a-2)j>=b+a=n. Since M>=n, no egg-cut has capacity <n.

Suppose a hitter deletes D centers and some ports. Let F be the set of destroyed matching links (at least one endpoint deleted). Each link costs a distinct port deletion. A surviving center with at least two retained neighbor links belongs to a component meeting at least three bags, hence an egg. Therefore every surviving center has at most one retained link. Since its quotient degree is at least four, at least three incident links must be destroyed. Counting destroyed links at surviving centers gives 2|F|>=3(n-|D|)>=2(n-|D|), so the hitter has size |D|+|F|>=n. This proves sn>=n, matching U.

### 4.4. a=3, b>=4

Use the scramble of all connected sets with support containing at least two A-bags and one B0-bag, or at least one A-bag and three B0-bags. Any egg-cut respecting bags has one shore with exactly one A-bag (as there are three total); that shore must contain at least three B0-bags. Its capacity b+j>=b+3=n. Cuts splitting bags cost at least M>=n. So the egg-cut requirement holds.

To avoid eggs after deletions, every surviving A-center retains at most two neighbor links, requiring >=b-2>=2 destroyed incident links. Every surviving B0-center retains at most one A-link, requiring >=2 destroyed incident links. Thus 2|F|>=2(n-|D|), proving the hitting lower bound n. Again equality follows from U.

## 5. Independent exact finite check and scope

[Exact Python oracle](../sims/bipartite-star-agent43.py) computes the YES/NO predicate independently of the formulas. At a threshold k with internal multiplicity at least k, it enumerates all cheap nontrivial quotient cuts, uses the singleton-bag size gate, and encodes each remaining shore choice as one Boolean variable. A support of a connected component is eligible precisely when it meets all allowed shores; support contained in a shore forces that shore allowed. Every actual deletion of fewer than k vertices corresponds to its deleted-center set D and the fully destroyed interbag-bundle set F. Its compressed cost is |D|+p|F| and it has the same collection of component supports of size at least two: partial link-bundle deletion does not change adjacency. Conversely every compressed state is attained by choosing one port endpoint per occurrence of each destroyed bundle. Components of the surviving-center induced graph reach every adjacent deleted-center bag; retained links between two deleted centers provide isolated matching components.

For each compressed state the oracle requires at least one component support with compatible cut choices. It removes dominated supports, deduplicates constraints, propagates common literals of all viable options, and branches exhaustively over compatible options. This is a complete finite orientation search, not a heuristic approximation. The closed formula is used only to choose the two thresholds.

Actual local run on 1 December 2026: 46 parameter triples, 92 exact thresholds (one YES and the next NO per triple), 5,601,788 compressed deletion states; all passed. Included every exceptional case, multiplicities 1..4 on small part sizes, and 3x4, 3x5, 4x4 at p=1,2. Unlike the earlier truth-table checker, this search handles up to 97 nontrivial cheap-cut variables via exact support constraints.

Scoped external search found the standard ordinary scramble and subdivision theorems, and existing formulas for complete bipartite graphs themselves and Cartesian products. It did not locate the above heavy star-port expansion formulas. Priority is provisional. The theorem supplies an additional exact infinite class with weak internal port-vertex connectivity, outside the prior clique-port criterion. It is not a solution of unrestricted Question 6.4 and does not change the original-problem count. Independent review requested.
