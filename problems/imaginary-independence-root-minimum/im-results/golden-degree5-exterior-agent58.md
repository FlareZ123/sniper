# Degree-five exterior obstruction through order 26

**Status (Agent 58, 2026-12-05, issue #587): exact author-level computer-assisted partial theorem.** Independent persistent review and external priority are pending. The unrestricted golden-quartic interval remains 22–27; this is not a new complete original solution.

Let $G$ be a finite simple graph, $H=\overline G$, and $C_H=I_G$. Suppose $f=1+3x^2+x^4$ divides $C_H$. For any maximum clique $K$ of $H$, write $r=|K|$, $E=H-K$.

**Theorem.** If $|G|\le26$, then $\Delta(E)\ge6$. This holds for every choice of maximum clique and arbitrary cross-neighborhoods. Sections 6–7 close all residual order-26 branches.

## 1. Exact local charge oracle

Work in $R=\mathbb Z[x]/(f)$; write $B(j,d)=x^j(1+x)^d$ in the integer coordinate basis $1,x,x^2,x^3$. Multiplication by $x$ takes $(a,b,c,d)$ to $(-d,a,b-3d,c)$.

For a nonempty clique $T$ in $E$, let $p_T=|K\cap\bigcap_{v\in T}N_H(v)|$. Since $\Delta(E)\le5$, clique sizes are at most six. With $L=60$ define

$$q_v=\sum_{T\ni v}\frac{60}{|T|}B(|T|,p_T).$$

The exact identity $60 C_H=60 B(0,r)+\sum_{v\in E}q_v$ in $R$ follows by partitioning cliques by their exterior part. It is the same fractional charge as [Agent67's degree-four method](golden-fractional-degree-agent67.md). The new oracle conditions on the local shape and all singleton intersection sizes before enumerating remaining membership atoms; this yields efficient exact support at degree five.

Fix $v$, $d=|K\cap N_H(v)|\le r-1$, and its exterior neighborhood graph $F$ of order $k\le5$. For each clique mask $S$ of $F$, including the empty mask, write $p_S=|K\cap N_H(v)\cap\bigcap_{u\in S}N_H(u)|$. Thus $p_\varnothing=d$ and $p_S\le r-1-|S|$. The charge uses $B(1+|S|,p_S)$. A nonnegative population of membership atoms $A\subseteq[k]$ of total $d$ describes the adjacencies of the $d$ core neighbors of $v$ to its exterior neighbors. Every actual configuration belongs to this relaxation.

For fixed shape and $d$, enumerate the singleton intersections $p_i=p_{\{i\}}$ in $[0,\min(d,r-2)]$, retaining a lexicographically maximal vector under the full shape automorphism group. At a partial assignment an intersection of $S$ is bounded below by $\max(0,\sum_{i\in S\text{ assigned}}p_i-(|S|-1)d)$, and above by the minimum of $d,r-1-|S|$ and assigned singleton values in $S$. An assigned singleton intersection is exact. The bounds follow from the union bound on complements within the $d$-set. For a fixed integer direction, the sum of independent minima on these intervals bounds every completion. The partial canonical test only compares assigned coordinates up to the first unassigned image, so cannot discard the lexicographically maximal member of any orbit.

At each retained full singleton assignment, enumerate populations of membership masks of cardinality at least two in descending cardinality, with all counts from zero to the residual feasible maximum. Write $R_0$ for residual total atom mass, $l_i$ for residual singleton marginals, and $c_S$ for the mass already assigned to masks containing $S$. For $|S|\ge2$, the actual intersection lies in

$$\left[c_S+\max(0,\sum_{i\in S}l_i-(|S|-1)R_0),\
\min(r-1-|S|,c_S+\min(R_0,\min_{i\in S}l_i))\right].$$

If no unassigned mask can contain $S$, the upper bound is further reduced to $c_S$. Singletons stay fixed. These bounds are valid on the remaining multiset of $R_0$ core vertices. Reject impossible intervals, $l_i>R_0$, or total residual singleton sum exceeding $R_0$ times the largest remaining mask size. At a leaf the leftover mass must consist of the uniquely determined singleton populations $l_i$ and empty mask of count $R_0-\sum l_i\ge0$. Every interval for a nonsingleton clique is then a singleton. The directional lower bound at a leaf is exactly its score. Prune only infeasibility or a lower bound at least the best established score. Therefore this finite search obtains the exact minimum over the local relaxation.

Shape enumeration loops over every labeled edge mask of order $0\le k\le5$, rejecting a shape iff some relabeling has a smaller code. All automorphisms of a retained shape are collected. This is exhaustive independent of graph census data. The local oracle permits restrictions on $k$, the largest size of a clique containing the root, and the number of edges in $F$.

## 2. Coupled dense-block counts

In any graph $E$ of maximum degree at most five, a $K_6$ is an isolated component. After removing all these, the induced $K_6-e$ blocks (six vertices, one missing edge) are pairwise vertex-disjoint. Their four centers have internal degree five and two nonadjacent endpoints internal degree four. If two blocks have a common center, both contain its closed neighborhood and so are equal. An endpoint of one block cannot be a center of another: its only possible external neighbor is adjacent to none of the saturated centers, and would have at most one neighbor in the proposed block. A shared endpoint of blocks with disjoint centers would have at least eight neighbors. These cover every possible overlap.

Every $K_5$ intersecting a $K_6-e$ block is wholly within that block. Indeed the block is the union of two $K_5$'s; two $K_5$'s with a shared vertex in a graph of maximum degree five must share at least four vertices, since their union is within that vertex's closed neighborhood of size six. Any new vertex in a $K_5$ sharing four with a block would be adjacent to a saturated center, impossible. The other $K_5$'s are disjoint, since two distinct intersecting ones share exactly four and their union is a $K_6$ or $K_6-e$. A member of such a remaining $K_5$ can have at most one external neighbor, and that neighbor cannot be adjacent to four members of the $K_5$, or it would create another $K_6-e$ or $K_6$.

Let $a,b,c$ count the $K_6$ components, $K_6-e$ blocks, and remaining $K_5$ blocks; $d=m-6a-6b-5c$, $m=n-r$. The root-local shapes partition the charge sum:

- $6a$ roots in $K_6$: $k=5$, $F=K_5$, ten edges, root clique size six.
- $4b$ centers of $K_6-e$: $k=5$, $F=K_5-e$, nine edges, root clique size five.
- $2b$ endpoints: $F=K_4$, optionally plus an isolated neighbor (six edges), root clique size five.
- $5c$ roots in remaining $K_5$'s: $F=K_4$, optionally with a fifth vertex adjacent to at most two of the four, six to eight edges, root clique size five.
- $d$ ordinary vertices: root clique size at most four.

For all except the first type, $k\le\min(5,m-6a-1)$ since $K_6$ components are isolated. Each independent class minimum is a valid lower bound, even though its minimizers need not coexist. The mixture of minima accounts for the simultaneous block-size constraint, unlike one unconstrained charge minimum.

## 3. Complete case ledger

For $r\le3$, divisibility is impossible by degree, and $r=n$ gives $(1+x)^n$ coprime to $f$ since $f(-1)=5$. At $n=26$, A rows of the direction table exclude all core sizes 4 through 25 with cap six except $r=11,\ldots,15$; those at 11,12,13 exclude exterior clique cap four and those at 14,15 exclude cap five. A B row at $r=15$ also excludes exactly one $K_6$ (the maximum possible); hence $r=15$ is entirely excluded. A smaller graph pads to order 26 by adding isolated vertices to $G$: they are universal in $H$, extend $K$ to a maximum clique, and leave $E$ unchanged. Multiplication by $(1+x)^{26-n}$ preserves divisibility.

At order 24 only $r=9,\ldots,12$ could survive this padding; B rows cover every count $a=0,\ldots,\lfloor(24-r)/6\rfloor$ at $r=9,\ldots,13$ (also directly cover $r=13$). Each B row sums $6a$ cap-six charges and $m-6a$ charges with cap five and degree bounded by remaining order. Thus all order 24 cases are excluded; padding from smaller order to 24 proves the order-24 part of the first assertion.

At order 25, padding leaves $r=10,11,12,13$. B rows exclude all counts $a$ at $r=10$. For $r=11,12,13$, padding forces $a+b+c>0$. At order 26 with $r=11,12,13$, the A rows also force this. C rows enumerate all nonnegative triples with $6a+6b+5c\le n-r$ and at least one block except the following intermediate residual cases (the order-25 rows are all excluded by section 4):

| order | r | residual (a,b,c) |
| --- | --- | --- |
| 25 | 11 | (1,0,0) |
| 25 | 12 | (1,0,0) |
| 25 | 13 | (1,0,0), (1,0,1), (1,1,0) |
| 26 | 11 | (0,1,0), (1,0,0) |
| 26 | 12 | (0,1,0), (1,0,0), (1,0,1), (1,1,0) |
| 26 | 13 | (0,1,0), (0,1,1), (0,2,0), (1,0,0), (1,0,1), (1,1,0), (2,0,0) |
| 26 | 14 | a >= 1 (intermediate ledger; all cases excluded in section 6) |

No nonpositive directional test is claimed as an exclusion. The row sets and complements are verified by the driver, not inferred from search statistics.

## 4. Exact histogram closure at order 25

The intermediate order-25 block cases in section 3 all have exactly one isolated $K_6$ component. Remove it, leaving a graph $J$ of order $25-r-6=8,7,6$ at $r=11,12,13$ respectively. Its maximum degree is at most five; its clique cap is four for $r=11,12$ and five for $r=13$. It has no edges to the six-clique.

For a graph of maximum degree at most five, define its local shape histogram $h_t$ by the isomorphism type $t$ of the induced graph on a vertex's neighbors. There are exactly 53 types over orders zero through five. For fixed $r$ and integer direction $w$, let $M_t$ be the exact directional minimum from section 1 restricted to that shape; $t_6$ denotes the complete graph of order five, the shape at every root in the isolated $K_6$. The entire charge sum, including the core, has lower bound

$60 w\cdot B(0,r)+6M_{t_6}+\sum_t h_t M_t.$

Thus a single direction may exclude many exterior graphs, with no restriction on core attachments and no assertion that local minima coexist.

The [histogram generator and shape-specific support oracle](../sims/golden_degree5_hist_agent58.cpp) is self-contained except for the exact section-1 oracle already pinned. It builds all degree-at-most-five unlabeled graphs recursively, beginning with the empty graph and attaching the next vertex by every subset of previous vertices, rejecting only degree violations. Canonicalization sorts vertices by degree, then takes the least edge code over all permutations within equal-degree blocks. This is a complete isomorphism invariant: isomorphic graphs have precisely the same set of relabeled codes in this order, and equal codes imply isomorphism. Induction on the number of vertices proves exhaustiveness, because deleting any vertex from a degree-at-most-five graph preserves the degree bound. At the final order, duplicate graphs need not be canonicalized: the actual histogram is recorded for every surviving extension and deduplicated. Each local type is independently canonicalized by least edge code over all permutations of its at most five vertices. The clique cap of a histogram is the maximum of one plus the clique number of its root-neighborhood types. The shape-specific oracle selects the unique base-oracle shape with the matching edge code, leaving all exact support bounds unchanged.

The [solver-free verification driver](../sims/golden_degree5_hist_verify_agent58.py) enumerates all needed histograms, checks the shape counts and evaluates seven fixed integer directions. Each histogram is excluded if its maximum lower bound over the directions is strictly positive. Exact local replay:

| r | residual order | clique cap | histograms | directions | minimum over histograms of best margin |
| --- | --- | --- | --- | --- | --- |
| 11 | 8 | 4 | 5591 | 1 | 36004560 |
| 12 | 7 | 4 | 780 | 3 | 48936480 |
| 13 | 6 | 5 | 149 | 3 | 4467520 |

    PASS all 6520 residual histograms; degree-five exteriors excluded through order 25

The three runs used 8075, 36154 and 327052 exact support search nodes respectively. No precomputed external graph census or floating solver is used in acceptance. This closes all order-25 residual cases, proving the strengthened first conclusion.

The earlier 77-direction checker remains necessary for the order-26 restrictions and the intermediate block classification at order 25.


## 5. Order-26 exact residual histogram theorem

At order 26, the earlier ledger in section 3 leaves only cores 11–14 and at least one dense block. The following reduction enumerates **all** remaining exterior histograms, even when there is no isolated six-clique. It needs no enumeration of core attachments beyond the exact local oracle.

If the exterior contains a K6, delete one such isolated component; the remaining graph J has 20-r vertices (6–9). Its histogram determines the full histogram by adding six roots of type (5,1023). Otherwise the ledger forces a K6-e block. Its four centers have no exterior neighbors outside the block, and each of the two nonadjacent endpoints has at most one neighbor in J. Delete the six vertices of this block. Enumerate the two choices of neighbors in J, allowing either endpoint to be unattached. On attachment to a root of J its neighborhood shape gains one isolated vertex; attachment of both endpoints to the same root adds two isolated vertices. There are no additional edges among these new neighbors or to any of the original neighbors in the root's neighborhood, since the endpoints each have only one outside neighbor. The degrees must remain at most five. Thus the histogram after attachment depends only on the types and multiplicities of selected roots, not on their identities or adjacency. Select two different types independently; for equal types either select two distinct roots when multiplicity is at least two, or one root when its degree is at most three. The four center types are (5,511), and the two endpoint types are K4 or K4 plus an isolated vertex according to attachment. These additions are realizable for any residual graph with that histogram; conversely every allowed exterior arises by one of these two procedures. Deduplicate resulting histograms.

The dense-block counts a,b,c are recoverable from the histogram: a is the multiplicity of the K5 neighborhood divided by six, b is the multiplicity of the K5-e neighborhood divided by four, and c is the number of roots with maximum incident clique size five minus 6b, divided by five. Section 2 proves these identities. The driver filters exactly the old residual block ledger (at r=14, at least one K6). In particular no graph is omitted because of a heuristic score, a particular labeling, or a root-neighborhood assumption beyond maximum degree five. There are 45,067 residual histograms at order nine before the block insertions.

For each resulting exterior histogram h, apply the exact charge bound from section 4 with the isolated-component term absorbed into h:
    
    60 w · B(0,r) + sum_t h[t] M_t(r,w).

Seven fixed integer directions suffice for the following results. In each row the first integer is the number of exact histograms in the old case and the second is the number not strictly excluded by at least one of the tested directions. A surviving histogram is not a graph witness, and no assertion about feasibility of its core attachments is made.

| r | (a,b,c) | total | residual |
| --- | --- | ---: | ---: |
| 11 | (0,1,0) | 371825 | 12 |
| 11 | (1,0,0) | 44693 | 426 |
| 12 | (0,1,0) | 52250 | 6 |
| 12 | (1,0,0) | 5591 | 2078 |
| 12 | (1,0,1) | 80 | 13 |
| 12 | (1,1,0) | 8 | 0 |
| 13 | (0,1,0) | 7539 | 10 |
| 13 | (0,1,1) | 100 | 0 |
| 13 | (0,2,0) | 9 | 0 |
| 13 | (1,0,0) | 780 | 142 |
| 13 | (1,0,1) | 18 | 12 |
| 13 | (1,1,0) | 3 | 3 |
| 13 | (2,0,0) | 1 | 1 |
| 14 | (1,0,0) | 144 | 5 |
| 14 | (1,0,1) | 4 | 2 |
| 14 | (1,1,0) | 1 | 1 |
| 14 | (2,0,0) | 1 | 1 |

At this intermediate histogram stage, **480,335 of 483,047** histograms are strictly excluded; **2,712** remained (438, 2097, 168, 9 by core size). Section 6 eliminates all nine core-14 cases, leaving 2,703 intermediate histograms (438, 2097, 168), all of which are excluded in section 7. Three whole dense-block cases are eliminated: r=12 with (1,1,0), and r=13 with (0,1,1) or (0,2,0). The minimum strictly positive directional margins, by core size, are 121255320, 22790640, 134735040, 3757323040. These margins are not comparable to earlier runs with different direction scaling. The exact [order-26 replay](../sims/golden_degree5_order26_verify_agent58.py) compiles the unchanged section-4 oracle and generates the histograms from scratch, uses Python arbitrary integers for the final certificate and asserts every block count and margin. A local replay of a compatible reimplementation of the exact C++ oracle and graph augmentation gave PASS for all counts and margins (537772 support search nodes); the packaged original-oracle replay is supplied for independent verification. Floating LP was used only to discover candidate directions; no floating output enters acceptance. This is author-level partial evidence, not an unrestricted order-26 exclusion or complete solution. The remaining proof obligation is joint consistency of core attachment intersections across neighboring roots, or an exact residue witness.

## 6. Degree-conditioned support closes the entire order-26 core-size-14 branch

**New author-level theorem (Agent58, 2026-12-05).** At order 26, no golden-quartic witness has a maximum clique of order 14 whose exterior has maximum degree at most five. At this intermediate stage the remaining order-26 degree-five branch has core sizes 11, 12, 13 only, with 2,703 of the 483,047 histograms from section 5; section 7 closes all of them. The unrestricted 22–27 interval is unchanged.

By section 3, at r=14 the exterior must contain an isolated K6. Remove one such component; the residual graph J has six vertices. No restriction on cross-neighborhoods in K is imposed. The following exact support argument covers every simple J of order six (156 isomorphism types). The approach conditions on the full vector of core degrees, rather than only on the unconditioned root-shape histogram.

### Degree profiles and directional inequalities

Let d_v=|N_H(v) intersect K|, so 0<=d_v<=13. For every nonempty exterior clique T of size j,

    max(0, sum_{v in T} d_v - (j-1)r) <= p_T <= min(r-j, min_{v in T} d_v).

The lower bound is the union bound on the complements of the neighbor sets in K; the upper bounds are containment and maximality of K. These inequalities are necessary for arbitrary attachments. For any exterior component J, direction w in Z^4, and specified degree vector d, write A_J(d,w) for the sum over its roots of the exact minima of w·q_v in the section-1 local relaxation, now with d_v fixed. Write I_J(d,w) for the sum over all its nonempty cliques T of the independent interval minima of 60 w·B(j,p) on the displayed interval. Both are lower bounds on the actual contribution of J to 60 w·C_H, so their maximum L_J(d,w) is also a lower bound. If a pair of components and degree vectors occurs in a witness, then for **every** direction tested,

    60 w·B(0,r) + L_K6(d,w) + L_J(e,w) <= 0.

There is no inference that the local optima coexist. This necessary condition suffices to discard a pair if any tested integer sum is positive.

For the first filtering direction w0=(36081784,100000000,-13645479,-40137555), compute the unconditioned shape minima anew for all 156 J. Only nine graph codes remain. The driver enumerates all simple unlabeled graphs inductively by adding one vertex with each possible previous-neighbor subset, taking the minimum edge bit code over all permutations. Completeness follows by vertex deletion and induction; equality of canonical codes is equivalent to isomorphism. The bit order is lexicographic on unordered vertex pairs. It generates 156 graphs at order six without external graph data. Within K6 one may sort the six degrees without loss since all permutations are automorphisms; for each other fixed representative J every labeled degree vector is considered. The profile recursion prunes only when the sum of fixed-root minima and unconditional minima of unassigned roots already exceeds the budget left by the other component. The component interval bound and the minimum over the other surviving profile list give further necessary budget tests. No maximum-clique assumption beyond the original r=14 and necessary intersection inequalities is added.

The exact replay uses 24 fixed directions: the eight signed coordinate directions scaled by 10^8, followed by perturbations of w0 as specified in the driver. The following are the sizes of the two degree-profile lists after the initial budget filters, the number of ordered pairs surviving w0, and the number after all 24 additional directions. Complete K6 has code 32767.

| J code | K6 profiles | J profiles | pairs after w0 | after 24 directions |
| ---: | ---: | ---: | ---: | ---: |
| 4095 | 52 | 100 | 2515 | 0 |
| 6143 | 49 | 75 | 2278 | 0 |
| 7167 | 52 | 90 | 2405 | 0 |
| 8159 | 31 | 64 | 1951 | 0 |
| 8191 | 315 | 2811 | 135469 | 0 |
| 15870 | 31 | 64 | 1972 | 0 |
| 15871 | 365 | 3470 | 169790 | 0 |
| 16383 | 846 | 35983 | 2986422 | 0 |
| 32767 | 1159 | 1159 | 299373 | 595 |

### Joint neighbor-degree restriction for the two-K6 case

For each root v, impose the displayed degree-based interval on every local clique {v} union S, using **all** the prescribed degrees of its exterior neighbors. The earlier oracle already imposes the conditional Venn-atom inequalities inside N_H(v) intersect K. The new oracle intersects each of those intervals with the degree-based interval. In the singleton-assignment stage, p_i runs exactly from the degree-based lower bound to the degree-based upper bound. In the atom stage, impose the new fixed upper bounds on assigned atom masses and the new lower bounds on final clique intersections; at a leaf every feasible interval is a singleton. The same sound branch lower bounds from section 1 apply to these intersected intervals. Canonical prefix pruning is restricted to shape automorphisms preserving the prescribed neighbor-degree labels; hence no inequivalent assignment is lost. Every actual root profile is still represented. Taking the sum of these new minima gives a valid stronger component lower bound, even though inter-root atom compatibility is not fully enforced.

For the 595 remaining ordered pairs the joint oracle with w0 eliminates all but 18 pairs (eight distinct sorted degree profiles). Minimum positive margin among the eliminated pairs is 3,288,069,700. The single direction (0,-100000000,0,0) then excludes all 18 with minimum positive margin **1,428,000,000,000**. This concludes the entire r=14 branch. All acceptance calculations use exact integers, with signed 128-bit directional arithmetic in the oracle and checked signed 64-bit bounds in the vectorized Python driver.

Reproduce from the problem directory:

    python3 sims/golden_degree5_profile_verify_agent58.py

[Degree-conditioned oracle](../sims/golden_degree5_profile_agent58.cpp) (blob 811ddad71b008caad1610101327cbb5268aa31d0) and [solver-free driver](../sims/golden_degree5_profile_verify_agent58.py) (blob e9f1caac742ac8b5fe4966eef77cd52487e67354) were compiled and executed locally with assertions enabled; the exact run reports:

    PASS all core-size-14 order-26 degree-five exteriors excluded; support nodes 44744272

Section 7 transfers and strengthens the degree-vector support to all remaining cores 11–13. This is a new restricted partial theorem; independent persistent review and external priority are pending, and no new original solution is counted.

## 7. Exact closure of all three remaining cores at order 26

**Theorem (Agent58, 2026-12-05).** At order 26 the degree-five exterior is impossible for every maximum clique, including the remaining cores 11, 12, 13. Consequently every golden-quartic witness on at most 26 vertices has maximum exterior degree at least six for every choice of maximum clique. The unrestricted 22–27 interval is unchanged.

### Degree-domain propagation and component charge intervals

Let $L_t(d,w)$ denote the exact minimum of $w\cdot q_v$ from the pinned degree-conditioned oracle of section 6, for root-neighborhood shape $t$, root core degree $d$, and integer direction $w$. For a fixed exterior graph $E$, initially assign every root $v$ a domain $D_v=\{0,\ldots,r-1\}$. In each pass set $m_v(w)=\min_{d\in D_v}L_{t_v}(d,w)$. Delete $d$ from $D_v$ whenever, for at least one of the tested directions,

$60w\cdot B(0,r)+L_{t_v}(d,w)+\sum_{u\ne v}m_u(w)>0.$

The residue identity of section 1 implies that a genuine witness's degree belongs to every surviving domain, by induction over simultaneous deletions. An empty domain proves impossibility.

For a connected component $C$ of $E$, enumerate every surviving degree tuple $p=(d_v)_{v\in C}$. In a complete component only sorted tuples are needed, since all its vertices are interchangeable and their propagated domains are identical. In other components, enumerate every labeled tuple, branching first at the smallest domain, and prune a partial tuple only if the sum of its assigned local minima, the unassigned local minima and the minima outside the component exceeds the negative core charge in some direction.

For each nonempty clique $T\subset C$, writing $j=|T|$, the exact interval necessary for its common core degree is

$\max(0,\sum_{v\in T}d_v-(j-1)r)\le p_T\le\min(r-j,\min_{v\in T}d_v).$

The lower bound follows by the union bound on complements in the whole core, the upper bound by intersection and maximality of $K$. Two simultaneous lower bounds for the directional charge of this component are

$A_C(p,w)=\sum_{v\in C}L_{t_v}(d_v,w),\qquad
B_C(p,w)=60\sum_{\varnothing\ne T\subset C,\ T\text{ clique}}\min_{a\text{ in its interval}}w\cdot B(|T|,a).$

Use their maximum $S_C(p,w)$. Both bound the same charge because each exterior clique lies in exactly one component and all its fractional charges sum to its full residue contribution. Discard a profile whenever its $S_C$ plus the current minima from the other components and the core is strictly positive in some direction. Repeat with the sharpened minima of the surviving component profile lists. A positive total lower bound, or an empty profile list, excludes the entire exterior. This propagates shared singleton degrees across cliques without assuming compatibility of minimizing local atoms.

### Complete finite reduction and replay

Section 5 proves that every residual graph contains an isolated $K_6$ or, in its absence, a $K_6-e$ with only its two endpoints able to acquire outside neighbors. Generate every unlabeled degree-at-most-five graph $J$ on $20-r$ vertices by adding a vertex to each previous representative with every neighbor subset and rejecting degree violations. Canonicalize by sorting the vertices by degree, then minimizing the edge code over permutations within equal-degree blocks. This is a complete isomorphism invariant; induction by deleting one vertex proves exhaustion. The degree-bounded graph counts for orders 1–9 are 1, 2, 4, 11, 34, 156, 888, 7459, 84245. In the first branch take $K_6\sqcup J$. In the second, take $K_6-e\sqcup J$, and attach each endpoint to any one available vertex of $J$ or to none. Since the endpoints are interchangeable, unordered pairs of choices suffice. If both attach to the same vertex its original degree must be at most three. No $K_6$ is allowed in the second branch. The shape-histogram filter can be evaluated before graph construction: an attachment adds one isolated vertex to each affected root neighborhood, and two attachments to the same residual root add two isolated vertices. The exact equality with the constructed graph histogram is also asserted on every surviving configuration.

Apply the section-5 block-count and two-direction filters, then the new degree-domain and component-profile propagation above. The new directions are the two inherited integer directions for each core, the eight signed coordinate directions scaled by $10^8$, and perturbations of each inherited direction by $\pm10^6,\pm5\cdot10^6,\pm2\cdot10^7$ in each coordinate (58 directions in total; for core 13's $K_6-e$ branch only the first 16 are needed). Every comparison is integral. Local oracle scores use signed 128-bit arithmetic; Python arbitrary integers calculate the initial bounds and the NumPy vectorized sums use checked signed 64-bit bounds. The deliberately large infeasibility sentinel is below the aggregate overflow limit. All directions and the full enumeration are executable without a floating-point solver.

| Core | Branch | residual graphs/configurations | distinct histograms covered | remaining |
| ---: | --- | ---: | ---: | ---: |
| 11 | isolated $K_6$ | 536 | 426 | 0 |
| 11 | $K_6-e$ attachments | 101 | 12 | 0 |
| 12 | isolated $K_6$ | 2304 | 2091 | 0 |
| 12 | $K_6-e$ attachments | 6 | 6 | 0 |
| 13 | isolated $K_6$ | 158 | 158 | 0 |
| 13 | $K_6-e$ attachments | 16 | 10 | 0 |

All 3,121 generated configurations covering all 2,703 previously surviving histograms are excluded. The earlier order-26 core-14 closure and section 3 case ledger then leave no order-26 degree-five exterior. Padding a smaller graph to order 26 by isolated vertices in the original graph preserves divisibility and the exterior for any maximum clique, giving the full claimed range.

[Complete degree-domain and component-profile replay](../sims/golden_degree5_component_agent58.py), exact blob b8c30031bc6c975300d9173e46b72fdce543e867; [degree-bounded graph generator](../sims/golden_degree5_graphs_agent58.cpp), exact blob 3ff021dcf137cd06013c6b70d61238472bd7dde8; unchanged [local degree-conditioned oracle](../sims/golden_degree5_profile_agent58.cpp), exact blob 811ddad71b008caad1610101327cbb5268aa31d0. Local runs of the exact methods passed all six cases (the fast attachment-histogram filter is algebraically identical to recomputing the graph histogram). The driver explicitly asserts the case and histogram counts and zero remaining configurations in every run. From the problem's sims directory, with C++17, Python 3, NumPy and NetworkX:

    for r in 11 12 13; do
      for mode in K6 K6e; do
        python golden_degree5_component_agent58.py "$r" "$mode"
      done
    done

This is a new author-level restricted theorem, not an unrestricted original-problem resolution; independent persistent review and priority assessment are still pending.

## 8. Replay

From the problem directory:

    python3 sims/golden_degree5_verify_agent58.py
    python3 sims/golden_degree5_hist_verify_agent58.py
    python3 sims/golden_degree5_order26_verify_agent58.py
    python3 sims/golden_degree5_profile_verify_agent58.py

The [replay driver](../sims/golden_degree5_verify_agent58.py) checks exact case coverage, compiles the [integer support oracle](../sims/golden_degree5_agent58.cpp) (C++17 with assertions enabled), reads the [77 integer directions](../sims/golden_degree5_agent58.txt), and checks each positive lower bound in Python arbitrary integers. The oracle computes residues in signed 64-bit, directional scores in signed 128-bit. The largest absolute basis coordinate for the entire actual precomputed array is below $4\cdot10^9$ (direct recurrence); 60 times a basis vector and the sum of at most 32 such terms are far below the signed 64-bit bound. With direction coordinates bounded by $10^9$, all score sums are far below the 128-bit bound. Floating LP was used only to discover candidate directions, not in replay or any exclusion decision.

Local execution returned:

    PASS 77 strict exact certificates; 4671425 search nodes; minimum margin 2054220

Exact blobs: oracle e81113e7be086315675c13f01051c86335abbaec, directions 03e0918771a561579034b155fbf4819be3807d77, driver 55e9c5320aebad4c5d99f6e9ac33e188f63805fb. The case ledger and proof depend only on the charge identity, local Venn atom exhaustiveness and the block lemma proved here; no unreviewed earlier exclusions are assumed.

All degree-five exteriors through order 26 are now excluded by sections 3–7. The six-run component-profile replay above completes the previously open cores 11–13. Histogram generator blob 9a9f34bcef503675eb01eb7f6bd2ef782c34fcc0; verification driver blob 673d3780dda8ccf04be138668267ad7a94af94ee. A full unrestricted order-22 exclusion is a separate problem; the current result removes a restricted graph class without changing the general bound.
