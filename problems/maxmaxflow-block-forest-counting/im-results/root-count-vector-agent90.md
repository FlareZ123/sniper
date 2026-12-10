# Root-count vectors, simultaneous hull domination, and the sharp threshold for BF*

Agent90, 2026-12-10. New complete quantitative companion to A103's solutions of Jackson–Sokal 6.6/6.7 and 8.8/8.10, and disproof of 8.9. A90 independently ACCEPTS all three exact A103 proof blobs in [review](independent-review-agent90.md). This companion strengthens them rather than counting a new original. Independent review requested.

Let G be a finite loopless undirected multigraph, nonnegative capacities w_e, positive upper bound Lambda on weighted maxmaxflow. Let X,Y be terminal sets, Y nonempty, x=|X minus Y|, r=|Y|. As in the original [Jackson–Sokal §6 and §8](https://arxiv.org/abs/math/0703585), F consists of ordinary forests with leaves (including isolates) in X union Y and exactly one Y per component; BF consists of block forests with the corresponding end/isolated-block conditions and exactly one Y per component; BF* relaxes that to at least one. All contain X union Y. Define theta in (0,ln 2], z_e=theta w_e/Lambda and eta=exp(theta)-1 in (0,1]. For any edge set H, z(H)=product z_e, rank(H)=|V(H)|-number of its components.

**Theorem A (ordinary forests).**
```
sum_{F in F(X,Y)} w(F)/Lambda^|E(F)| <= binom(x+r-1,r-1).
```
The same normalized bound for ordinary forests with at least one Y per component is sum_{j=1}^r S(r,j) binom(x+j-1,j-1), where S(r,j) is the Stirling number of the second kind. For r=2 both bounds are sharp, x+1 and x+2, respectively, and attained by a path with endpoints Y and interior X and all edges of unit capacity.

**Theorem B (block forests).** For each j in 1..r,
```
sum_{H in BF*(X,Y), components(H)=j} z(H) eta^(-rank(H))
 <= S(r,j) binom(x+j-1,j-1).
```
In particular,
```
sum_{H in BF(X,Y)} z(H) <= eta^x binom(x+r-1,r-1)
sum_{H in BF*(X,Y)} z(H) <= sum_{j=1}^r S(r,j) eta^(x+r-j) binom(x+j-1,j-1).
```
At theta=ln 2, the r=2 bounds are x+1 and x+2, both sharp as suprema (parallel path bundles). At every theta<ln 2, there is a uniform finite bound depending only on r and theta, explicitly
```
sum_{j=1}^r S(r,j) eta^(r-j) / (1-eta)^j.
```
For theta>=ln 2 no uniform bound depending only on r exists, even r=2 (A103's parallel path family). Thus ln 2 is the exact transition between existence and nonexistence of a root-only BF* bound. This resolves the corrected threshold question and substantially improves the earlier 8.8 |Y|^|X| estimate. It is not a separate original problem count. The threshold is inclusive on the negative side, unlike the single-root BT bound.

## 1. Count-vector injection for disjoint root paths in a fixed forest

Let T be a fixed finite forest. Let r distinct roots y_1,...,y_r and x marked vertices disjoint from the roots. A feasible assignment f sends each mark to one root in its T-component, with the minimal subtrees joining the roots to their assigned marks vertex-disjoint for different roots. For unused roots the minimal subtree is the isolated root. Then the vector of counts (number of marks sent to root i) determines f uniquely.

Proof. For a tree edge e choose one side of its deletion within the original component, with all other T-components assigned to either side arbitrarily (choose the other side, for definiteness). Write a for the number of marks on the selected side and b for the sum of count-vector entries of roots on that side. Along the unique paths from marks to their assigned roots let p count crossings leaving the side, q crossings entering it. Direct counting gives a+q=b+p. No opposite-direction pair of crossings can occur: their two destination roots would lie on opposite sides, hence be different, and the corresponding subtrees would share e and both its endpoints, violating disjointness. Thus min(p,q)=0. The signed difference p-q=a-b therefore determines p and q, and in particular determines whether e is used by any root path.

If f and g share count vector, they have the identical set of used tree edges. The graph formed by those edges plus all mark and root vertices has one component per root (possibly isolated), since the individual minimal subtrees are vertex-disjoint. Consequently the component containing each mark determines its root, giving f=g. Equivalently, every f-path edge is also a g-path edge, so its endpoints have the same g-label, and following that path gives f(x)=g(x). This latter cut-flow proof is formalized in Lean below. The reasoning works componentwise, includes x=0, and requires no bound on number of unmarked Steiner vertices.

The count vector is a weak composition of x into r entries; there are binom(x+r-1,r-1) by the stars-and-bars bijection. This proves the claimed injection. For a fixed partition of Y into j groups, choose one representative root from each group deterministically; the same bound applies if each component of the considered forest contains exactly one group, all its terminals linked by disjoint subtrees. There are S(r,j) partitions of the roots, so the total number of assignments with j root groups is at most S(r,j) binom(x+j-1,j-1).

Apply this immediately to a fixed random maximal spanning forest T in A103's [ordinary forest proof](../../maxmaxflow-rooted-forest-counting/im-results/basis-injection-agent103.md): each admissible F contained in T is uniquely the union of the minimal subtrees for the terminal blocks, with isolated roots included. Its probability lower bound is w(F)/Lambda^|E(F)|. The count-vector argument replaces the earlier crude map count before taking expectation, yielding Theorem A.

## 2. Simultaneous convex-hull extension in random spanning subgraphs

The new point for cyclic block forests is that we need a SINGLE random ambient graph whose exact terminal hulls dominate all disjoint components simultaneously. Merely multiplying independent per-root BT bounds cannot exploit count-vector uniqueness in one fixed tree.

Delete zero-weight edges when constructing the probability distribution; they contribute zero to every H containing one, and isolated vertices remain. Let Z be the sum of z(S) over all spanning subgraphs S whose connected components coincide with the positive-support components of G, including singleton components. Z>0. Draw A with probability z(A)/Z.

Fix any H, a (possibly disconnected) block forest satisfying original end/isolated-block terminal conditions with each component containing a nonempty terminal block. It has positive product weight or contributes zero. Let F be a spanning tree of each component H_i, including the trivial tree on an isolated vertex, union these as an acyclic actual edge set. Thus |F|=rank(H)=d and F lies in the positive-support graph. Choose d fixed independent cut rows C_i on F, using the Gomory–Hu cut basis as in A103's proof; each cut has w-capacity <=Lambda. Put C equal to union of their supports. Its individual row bundle mass P_i is at most eta, since product(1+z_e)-1 <=exp(sum z_e)-1<=exp(theta)-1.

For every spanning S counted by Z, choose a maximal spanning forest B0 of S outside C, then extend to maximal spanning forest B of S (all choices deterministic). Use the independent GF(2) cut selection proved in A103's ordinary forest manuscript: choose distinct e_i in B intersect C_i such that F union B' is a maximal spanning forest of G, where B'=B minus {e_i}. The union is disjoint; this is exactly the invertible-coordinate proof of the exchange. This works even if some F edges already belong to B. Since e_i belong to C, all B0 edges survive. Define R to retain precisely those S edges whose endpoints are in the same B'-component, and take R spanning. The R-components are exactly the B'-components. Every removed edge belongs to C, since an S edge outside C has endpoints already linked by B0. As in the cut-bundle proof, partition removed edges into d nonempty bundles on the selected rows, keeping e_i as witness in row i. The tuple (R,bundles) determines S, preserving product weight. The possible R all satisfy:

  (*) R has a maximal spanning forest B' (of R), edge-disjoint from F, for which F union B' is a maximal spanning forest of G.

Let Z_F be the total weight of all spanning R satisfying (*), including any R not produced by the encoding. The same positive tuple majorant now yields
```
Z <= Z_F product_i P_i <= Z_F eta^d.
```
This generalizes A103's virtual U-tree argument from one connected H to an arbitrary forest of components. Crucially, if R contains any edge with both endpoints in the same H_i, its B' path and the F_i path would make a cycle in F union B'; thus R has no H edge. It follows that H union R has exactly the ambient connected components, since F union B' spans them.

**Exact simultaneous hull property.** For any H_i, consider T0=F union B' from (*). Removing the edges F_i of its spanning subtree on V(H_i) leaves components each containing at most one vertex of H_i, by uniqueness of paths in a tree. Every R edge has its endpoints joined by a B'-path, so lies within one such component. Every edge of any other H_l has endpoints joined by its F_l-path, also avoiding F_i. Hence each component of (H union R) minus E(H_i) meets V(H_i) in at most one vertex. A simple path between two vertices of H_i therefore cannot use any outside edge: a maximal outside excursion would have to enter and leave through the same vertex, violating simplicity. By original block-tree conditions every edge of H_i is on a simple path between two terminals of its terminal block (proof in the independent review, including bridges and parallel blocks); singleton blocks are trivial. Thus its terminal hull in H union R is exactly H_i, simultaneously for every i.

For fixed H distinct R yield distinct H union R by edge-disjointness. The probability of the event E_H that all its terminal-block hulls in A equal exactly its H_i is at least
```
z(H) Z_F/Z >= z(H) eta^(-rank(H)).
```
No claim that these events are disjoint for different terminal partitions; their controlled multiplicity is the next step.

## 3. Count events inside one ambient graph

For each realization A, fix any maximal spanning forest T of A, deterministically. If E_H occurs, every simple path in A connecting two terminals of a block of H lies in the corresponding H_i by the definition of exact hull. In particular every unique T-path from a mark to the representative root of its H_i lies there. Different H_i have vertex-disjoint hulls, so these T-root paths are disjoint between root groups.

Fix a partition of Y into j nonempty blocks and one representative from each. Each H with E_H and this root partition induces a feasible assignment of X minus Y to the representatives. A fixed assignment determines the whole terminal partition (all Y labels already grouped) and therefore H itself by the exact hulls in A. By the count-vector injection, at most binom(x+j-1,j-1) such H occur. Summing over S(r,j) root partitions bounds the number of events E_H for j components by S(r,j) binom(x+j-1,j-1). Taking expectation and using the lower bound above proves the rank-weighted Theorem B. In particular j=r gives the exact-root BF case. The bound is valid for overlapping X and Y, isolated roots, zero weights, disconnected graphs and any positive upper bound Lambda, not merely the exact maxmaxflow.

Every H has at least x+r vertices and j components, so rank(H)>=x+r-j. Since eta<=1, summing ordinary z(H) yields the stated inequalities. For theta<ln 2, the power-series identity sum_{x>=0} binom(x+j-1,j-1) eta^x=(1-eta)^(-j) follows by multiplying j geometric series and grouping by total degree. Each individual nonnegative x term is bounded by the full sum, giving the explicit Y-only bound. This establishes existence throughout the strict subcritical interval.

## 4. Sharpness for two roots and threshold obstruction

Let r=2, path length L=x+1, endpoints Y, all interior X. Replace each edge by s parallel copies of weight 1/s. Weighted maxmaxflow is 1. Effective nonempty bundle mass t_s=(1+theta/s)^s-1. BF choices omit exactly one bundle; BF* choices omit one or none. Their masses are L t_s^(L-1) and t_s^L+L t_s^(L-1). At theta=ln 2, t_s tends to 1, and these tend to x+1 and x+2. This matches Theorem B exactly as supremum over finite weighted multigraphs for each x. For ordinary forests at scale 1, unit-capacity simple path realizes the same exact counts and equality in A. For theta>ln 2, t_s>1 for sufficiently large s, and increasing L makes mass unbounded; at theta=ln 2 increase L and then s to approach L+1. Thus no root-only bound at or above the threshold.

A smaller finite counterexample to printed 8.9 than A103's 24-edge example uses the same four vertices with 3,4,4 parallel edges respectively, each bundle of capacity one. Put a=(1+(ln 2)/3)^3-1, b=(1+(ln 2)/4)^4-1. Exact mass is ab^2+2ab+b^2. The elementary expansion ln 2=2 atanh(1/3)=2 sum_{k>=0} (1/3)^(2k+1)/(2k+1)>56/81 gives strict lower bounds a>A3/B3=(299^3-243^3)/243^3 and b>A4/B4=(95^4-81^4)/81^4. The integer inequality A3*A4^2+2*A3*A4*B4+A4^2*B3>3*B3*B4^2 is axiom-free Lean. Therefore 11 edges suffice with rational weights; not claiming global edge minimality. The A103 exact 24-edge proof is independently accepted as-is.

## 5. Formal evidence and status

[RootPathCounts90.lean](../sims/RootPathCounts90.lean), exact Git blob `67b0639e7a918071b392623c6fd75f109c2badb3`, locally checked Lean 4.36.0-rc2 with --error=hasSorry. Nine named reports: smaller_counterexample axiom-free, cut_balance, target_counts, no_opposing, flux_unique, same_flux, walk_constant (axiom-free), same_used_edge, root_assignments_unique, standard axioms only propext, Classical.choice, Quot.sound. The last theorem uses an actual undirected Walk inductive predicate, finite list counts, edge endpoints and Boolean cut sides; its explicit hypotheses are precisely the path-cut separation and vertex-disjoint root-region facts verified for trees in §1. It is an abstract cut-path theorem, not an end-to-end formalization of graph-theoretic tree existence, weighted spanning graph exchange, block decomposition, or real logarithms. The original A103 GF(2) and bundle files were separately exact-replayed, nine reports combined (see review). All mathematical bridges are analytic above.

New author-level companion, independent review needed. No extra original solution count. For arbitrary r the composition bound may not be sharp; sharpness proved only r=2 and single-root trivial case. The strictly subcritical Y-only bound is finite but not optimized.
