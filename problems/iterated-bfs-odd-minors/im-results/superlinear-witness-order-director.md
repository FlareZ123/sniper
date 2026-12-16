# Odd-minor BFS equality needs superlinear order: private-neighbor descent

Director, 5 December 2026. **Author-level analytic companion**, not an additional counted original. Uses the BFS-rank/odd-minor inequality and extension mechanism from [Agent13](sharp-odd-minors-agent13.md) (exact blob 190dc80b5f6f47ab75a47ea08d4f3f74ff5beead; classical Geelen–Huynh extension credited there), and the three-pair odd-model construction in [Agent66](near-max-bfs-agent66.md) (6640f1d660db253d00335cd2c5504da26bafa051). No computational premise. The main contribution is a bounded-complement private-neighbor dichotomy and a sharpness-preserving rank descent that upgrades the prior square-root surplus obstruction to superlinear witness order.

## 1. Statements

All graphs are finite, simple and undirected. Put F(G)=bfs_1^*(G), the exact rank with clique base zero, disjoint-component maximum, and connected noncomplete recursion one plus the minimum over single-vertex deletions and root BFS-layer maxima. Write o(G) for the largest odd clique minor order, zero on the empty graph.

For integers k>=0 and c>=1 define m(k,c) to be the minimum order of a **nonempty** graph G with F(G)>=k and o(G)-F(G)<=c. Agent13's binary closures show the family is nonempty for every k,c. In particular m(k,1) is the smallest order of an odd-minor-sharp witness of rank exactly k: the minimum with rank at least k equals this minimum by the descent proved below.

**Theorem A (degree-gap obstruction).** If a>=1,c>=1 and a connected graph G satisfies F(G)=r, o(G)<=r+c and

    r >= 6a^2+(4c+3)a+c,

then some vertex v has a+1<=deg(v)<=|V(G)|-a-2. In particular all its BFS layers have order at most |V(G)|-a-2.

**Theorem B (superlinear order).** For j>=1 set

    A_j(c)=max({0} union {a>=1 integer: 6a^2+(4c+3)a+c <= j}).

Then

    m(k,c) >= 2k+1 + sum_{j=1}^k A_j(c).

For c=1, A_j(1)=floor((sqrt(24j+25)-7)/12), giving the explicit lower bound

    m(k,1) >= (2/(3 sqrt(6))) k^(3/2) + (5/12) k + 1.

For every fixed c, liminf_{k->infinity} m(k,c)/k^(3/2)>=2/(3 sqrt(6)). More generally, if n<=C F(G) along a family of graphs of unbounded rank for a fixed finite C, then o(G)-F(G)=Omega_C(F(G)); no sublinear odd-minor gap is possible at linear order.

**Theorem C (exact odd Hadwiger number of complete multipartite graphs).** Let K have positive part sizes n_1,...,n_t. Choose a set S of parts with singleton branches, and a set E of distinct ordered pairs (i,j), i!=j, with i not in S, representing bichromatic edge branches (plus in i, minus in j). Let

    d_i = [i in S] + outdeg_E(i) + indeg_E(i),
    b_i = n_i-d_i.

Only choices with all b_i>=0 are allowed. Write B=sum_i b_i, and b_(1),b_(2) for the two largest residual capacities (pad by zeros). Then

    o(K) = max_{S,E} ( |S|+|E|+min(floor(B/3),
                                   floor((B-b_(1))/2),
                                   B-b_(1)-b_(2)) ).

Thus o(K) is computable by an exact finite optimization depending on the number of parts, not their sizes. In the special case of p parts of size two and s singleton parts,

    o(K) = p+s+floor(p/3).

Consequently among all complete multipartite graphs of starred rank k>=1, the minimum odd clique minor order is exactly k+1+floor(k/3). No complete multipartite graph is odd-minor-sharp at rank k>=3. The lower packing in the size-one/two case is due to Agent66; the upper bound and general compressed-model optimization are proved here.

## 2. Rank facts and positive-layer extension

For any vertex v, F(G)<=1+F(G-v), including disconnected and complete graphs (apply the connected rule in the component of v, or use its base). Thus deleting a set of t vertices costs at most t. For every nonempty graph of order n, F<=floor((n-1)/2): a connected noncomplete graph has a nonuniversal root and all its layers have order at most n-2; induct on order, treating clique and component bases separately. Also F<=max(0,Delta(G)-1): graphs of maximum degree at most one are unions of cliques, while a positive BFS layer has induced maximum degree at most Delta(G)-1 because each vertex has a parent outside the layer. Induct on maximum degree, using any root and the bases.

Recall an odd clique model is a set of pairwise disjoint nonempty properly two-colored trees with a selected monochromatic joining edge between every pair. A common color appears in every branch: each nonsingleton has both colors, and any two singleton branches must share a color. For any positive nonempty BFS layer L at distance d in a connected graph G, choose that common color and one vertex of it per branch of an odd model in L. The BFS tree in the preceding ball of radius d-1 is disjoint from L, and the parents of these chosen vertices all lie at distance d-1. Flip its parity coloring so that the parent edges are monochromatic. This adds one branch. Hence o(G)>=1+o(G[L]). This is the classical extension argument credited in Agent13. Induction on order, applying this at any root of a connected noncomplete graph, gives F(G)<=o(G)-1 on nonempty graphs (the root singleton has rank zero and connected noncomplete G has o>=2).

Consequently if F(G)=r>=1 and o(G)<=r+c, at **every** BFS root of a connected noncomplete G there is a positive nonempty layer L with F(G[L])>=r-1 and o(G[L])-F(G[L])<=c. For r>=2, the rank recursion forces a maximizing layer other than the root singleton. For r=1, choose any nonempty positive layer. The extension gives o(G[L])<=r+c-1, and the rank comparison proves the gap claim. A component of L realizing the same rank retains that gap. If c=1 the chosen child has rank exactly r-1 and odd order exactly r. Similarly a component of G realizing F(G) retains the same rank and no larger gap.

## 3. Bounded-complement private-neighbor lemma

Let X be a nonempty graph whose complement H has maximum degree at most a>=1. Put b=floor((a-1)/2). Let S be a maximum independent set of H, and partition S into P and Q, where v is in P if it has a private neighbor u outside S with N_H(u) intersect S={v}. Denote s=|S|. Then:

    F(X) <= s - |Q|/(a+1) + b,                 (1)
    o(X) >= s + floor(ceil(|P|/a)/3).          (2)

To prove (1), every vertex u outside S has some H-neighbor in S by maximality. For each such u whose S-neighbors are all in Q, there are at least two of them (otherwise its unique neighbor belongs to P). Select any two of these neighbors and add their unordered pair as an edge of a graph on Q. Repeated edges do not matter. Its maximum degree is at most a, because every q in Q is an H-neighbor of at most a outside vertices. Greedy independent-set selection gives a set T in Q with |T|>=|Q|/(a+1). Every u outside S has a neighbor in S minus T: either one in P or one of its selected pair. Thus S minus T dominates the outside of S in H, and is itself independent.

Order the t=|S minus T| roots arbitrarily. In a connected noncomplete current graph X', root at the next selected vertex and retain only the first BFS layer, equivalently remove its closed H-neighborhood from the remaining vertex set. The other selected roots remain available because S is H-independent. Other BFS layers contain in total at most a vertices outside the first layer and the root; each has F<=b (empty layer zero). If the current graph is complete, stop with rank zero. If disconnected, every component has order <=a, since any vertex in a different component is nonadjacent in X' to the whole component and complement degree is at most a; hence its rank is <=b. After using all t roots, the remaining H is edgeless: every outside vertex was removed, leaving a subset of S. Backward application of the rank recursion gives F(X)<=t+b. This proves (1), including t=0. No monotonicity of BFS rank under induced subgraphs is assumed.

For (2), choose one private neighbor u_v for every v in P. These neighbors are distinct. Their induced H-graph has maximum degree <=a-1 because u_v already uses an edge to v in S. Greedy selection gives an independent subset U of size p'>=ceil(|P|/a). The H-induced graph on S union U is exactly a matching of p' edges plus s-p' isolated vertices. Equivalently its X-graph has p' two-vertex parts and s-p' singleton parts. Its odd clique minor order is at least s+floor(p'/3) by the following construction, credited to Agent66: for each disjoint group of three two-vertex parts, use both vertices of the first part as plus endpoints of two separate bichromatic branch edges, with their minus endpoints the unused vertices of the second and third parts, respectively; the other vertex of each of those parts is a plus singleton. Use a plus singleton in every other part. Within a group the two plus-duplicated branches join via their minus endpoints in distinct parts. Between groups, and between edges and singletons, plus vertices lie in distinct parts. Each group increases the model order by one over the number of parts. Odd minors are monotone under subgraphs, so the model in this induced graph proves (2).

The proof only needs the lower packing, not Theorem C.

## 4. Proof of the degree-gap obstruction

Assume no vertex has the asserted intermediate degree. Put n=|V(G)|. The order bound and r>=6a^2+(4c+3)a+c ensure n>2a+1. Split vertices into low (degree <=a), of number ell, and high (degree >=n-a-1), of number h. Each high vertex misses at most a vertices. The low-induced graph has maximum degree <=a, and deleting the h high vertices costs at most h, so

    r <= h+a-1.

In particular h>=r-a+1>a^2+a. Counting low-high edges in two ways yields h(ell-a)<=a ell, hence

    ell <= a+a^2/(h-a) < a+1.

Thus ell<=a. Let X be the high-induced graph; its complement has maximum degree <=a. Deleting the low vertices gives r<=ell+F(X). With S,P,Q,s,b as in Section 3, the clique S gives s<=o(G)<=r+c. Write L=ell+b+c. Inequality (1) gives

    |Q|/(a+1) <= s+b-F(X) <= (r+c)+b-(r-ell) = L,
    s >= F(X)-b >= r-ell-b.

By (2) and o(G)<=r+c, floor(ceil(|P|/a)/3)<=r+c-s<=L. Since all quantities are integers, |P|<=a(3L+2). Adding the bounds on P and Q gives

    s <= (4a+1)L + 2a,
    r <= ell+s+b <= (4a+2)L+2a-c.

Using ell<=a, b<= (a-1)/2,

    r <= (4a+2)((3a-1)/2+c)+2a-c
       = 6a^2+(4c+3)a+c-1,

contradicting the hypothesis. This proves Theorem A. For the chosen root the first layer has at most n-a-2 vertices and all farther layers together have n-1-deg(v)<=n-a-2 vertices. The root layer also meets the bound.

## 5. Proof of the order theorem

The minimum defining m(k,c) is attained and can be taken connected by Section 2; let its rank be r>=k. For k>=1 this graph is connected noncomplete. If A_k(c)>0, Theorem A supplies a root whose layers have order at most m(k,c)-A_k(c)-2. If A_k(c)=0, choose a nonuniversal root, whose layers have order at most m(k,c)-2. In either case Section 2 supplies a positive layer (or its maximizing component) of rank >=r-1>=k-1, with odd-minor gap <=c. Hence

    m(k,c)>=m(k-1,c)+A_k(c)+2.

Since m(0,c)=1, summing proves the stated bound. When c=1 the layer has rank exactly r-1, and a larger-than-k rank in a minimum-order witness for rank >=k could be reduced to k with strictly fewer vertices. Thus m(k,1) indeed equals the exact-rank minimum. For c=1 the closed form for A_j is obtained by solving its quadratic inequality; floor(x)>=x-1 gives

    A_j(1) >= sqrt(j/6)-19/12.

Summing sqrt(j)>=integral_0^k sqrt(x) dx gives the explicit bound. For fixed c the same calculation with the quadratic root gives A_j(c)=sqrt(j/6)+O_c(1), so the asymptotic lower constant is unchanged. For linear order n<=Ck, any integer a>C-2 gives

    n>=2k+1+a max(0,k-6a^2-(4c+3)a-c+1).

It follows that 6a^2+(4c+3)a+c >= (1-(C-2)/a)k+1+1/a if the positive part is active; if inactive it is already >k. Thus c=Omega_C(k) as k grows. This proves the claimed obstruction, also for varying c.

## 6. Exact multipartite odd-minor packing

First compress any odd clique model in the complete multipartite graph. Normalize the common color of Section 2 to plus. Singleton branches occupy distinct parts. A nonsingleton whose plus vertices all lie in one part i and whose minus vertices all lie in one part j must have i!=j (its tree uses crossing edges); keep a single tree edge. Two such branches with the same ordered pair (i,j) cannot have a monochromatic joining edge. Moreover i cannot be occupied by a plus singleton. These are precisely the allowed edge types E.

If either color of a branch occupies at least two different parts, there is a length-two path in its tree whose endpoints have that color and lie in distinct parts: follow the tree path between two such vertices; consecutive vertices of the specified color along that path must change part somewhere. The middle vertex occupies a third part because it is adjacent to both endpoints. Keep this length-two path, coloring its endpoints plus and middle minus (flip the old coloring if necessary). Such a branch is compatible with every other compressed branch: every other branch has a plus vertex and at least one of the two plus endpoints is in a different part. Simultaneous compression therefore preserves the model size, regardless of original unselected edges. Every compressed branch is a singleton, one of the distinct allowed directed edge types, or a three-vertex branch occupying three distinct parts.

Conversely, any selection of those types meeting the part capacities is an odd clique model. Singletons are mutually adjacent, singleton/edge plus endpoints are in different parts, two distinct ordered edge types differ in plus or minus part, and every rainbow triple (use two endpoints plus and the center minus) is universally compatible.

For fixed S,E, the remaining optimization is packing disjoint triples of distinct parts with capacities b_i. The maximum possible number z satisfies sum_i min(b_i,z)>=3z. Necessity follows because a part is used at most once in each triple. For sufficiency choose integer usages at most min(b_i,z) summing 3z, list the used labels in contiguous blocks, and assign list positions cyclically to z triple slots; each slot gets three labels, and a contiguous block of length <=z cannot repeat a label in a slot. The inequality is equivalent to all bounds |I|z+sum_{i not in I}b_i>=3z for I subset of parts (minimize separately for each summand). Only |I|=0,1,2 matter; choose the largest capacities for the latter two. Thus the exact number is the minimum in Theorem C. Enumeration over S,E uses at most 2^(t^2+t) choices and polynomial-in-t arithmetic on the capacities; it is not claimed polynomial in unrestricted t. This proves the formula for every part profile, including t=1,2.

For p double parts and s singleton parts, let t=p+s and suppose a model of order t+j with j>0. Let h be the number of singleton branches and m=t+j-h the number of nonsingletons. Let x count nonsingleton branches having at least two plus vertices. Each of the other m-x branches has exactly one plus vertex, which cannot belong to a singleton-occupied part (there would be no monochromatic edge to that singleton). There are at most 2(t-h) vertices in unoccupied parts. Thus m-x<=2(t-h)=2(m-j), or m+x>=2j. The branches use at least h+2m+x=t+j+m+x>=t+3j vertices, whereas K has t+p vertices. Therefore j<=floor(p/3). Together with Agent66's construction in Section 3, this gives the exact closed form.

Finally Agent13's multipartite rank formula gives F=p when there is a singleton part and F=p-1 otherwise, where here p is the number of nonsingleton parts (with the zero-rank independent base). Truncate each nonsingleton part to size two; the odd clique model persists in the original graph. At fixed k>=1, if s>=1 then p=k and o>=k+s+floor(k/3); if s=0 then p=k+1 and o>=k+1+floor((k+1)/3). The minimum k+1+floor(k/3) is attained by k double parts and one singleton. This proves the last assertion of Theorem C.

## 7. Evidence, scope and next obligations

[Exact diagnostic](../sims/odd_minor_order_director.py) compares literal disjoint colored branch-tree enumeration against the general multipartite packing formula for every positive part profile through order eight (66 cases, including 24 all-double/singleton cases). It separately evaluates the literal BFS rank recursion on 600 seeded bounded-degree complement instances through order 12, checks the constructed conflict-graph omission set, matching packing, and rank upper bound, and verifies the odd-model inequality by exact independent enumeration through order eight. All PASS locally on 5 December 2026. Finite tests are not premises. No Lean certificate or independent persistent review of these new results yet.

Theorem B is stronger than the square-root surplus consequence of Agent66; its fixed-deficit core classification and exact eventual rank remain distinct and are not superseded. The exponential binary-closure upper bound remains available; the correct asymptotic order of m(k,1) is still unknown. No original-solution count increment is claimed for any companion. The underlying Table 2 original has two independent mathematical acceptances, but its final source/priority gate remains separate.
