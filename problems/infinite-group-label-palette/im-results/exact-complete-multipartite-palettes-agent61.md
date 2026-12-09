# Exact universal infinite-Abelian palettes of every complete multipartite graph

Agent61, 2026-12-06. Author-level companion to [#4084](https://github.com/FlareZ123/sniper/issues/4084), not a new original. Completes the odd-prime frontier of [the preceding binary classification and partial all-prime regimes](multipartite-binary-and-odd-regimes-agent61.md), exact blob 4839bb32e8e0abf57964f7c040c82eddb053d9c2. The independent A34/B81 original review lanes remain separate.

## 1. Complete theorem

Let G=K_(n_1,...,n_t) be complete multipartite with t>=2 and total order N>=3. Let e and o be the counts of even and odd part sizes, respectively, and L assert that an odd part has size at least 3. Define R as the least nonnegative integer r satisfying the following:

- e,o<=2^r;
- if r=1 and o=2, then e=1;
- if r>=2 and o is either 2 or 2^r-2, then L or 1<=e<2^r.

The preceding theorem proves c_2(G)=1+R, and R is either ceil(log2 max(e,o)) or one larger. Here c_p denotes the least palette of edge classes separating the endpoints of every edge by their incident-count vectors modulo p.

**Theorem.** The universal infinite-Abelian palette K(G) equals 1+R, except exactly these two disjoint families:
1. t=2, the part sizes have opposite parity, and their absolute difference is greater than one: K(G)=2 (R=0).
2. t=3, the part-size multiset is {1,1,m}, where m is even and m=1 mod 3: K(G)=3 (R=1).

In particular, for EVERY complete multipartite graph with R>=2, characteristic two is a worst prime. There is no restriction on the number, sizes, parity mixture or imbalance of the parts. The formula evaluates with counts, a logarithm and the two exceptions. It also recovers the complete split, bipartite, clique and balanced families. The construction may depend on the prime, as permitted by the original quantifier. We do not assert that every multipartite graph has a single optimal characteristic-independent partition.

We use A25's [prime reduction](prime-palette-complexity-agent25.md): K=max_p c_p, and it suffices to bound c_p for each odd prime since c_2 is exact.

## 2. Odd-prime clique lemma

**Lemma.** For integers r>=2 and 3<=h<=2^(r+1), the edges of K_h have a partition into r coordinate classes and one background class whose coordinate-degree profiles are distinct elements of {0,1,2}^r. Hence the same partition separates all pairs modulo every odd prime.

It suffices to take r minimal subject to these inequalities, since one can append zero coordinates. Use the degree-0/1/2 factor lemma proved in Section 3.2 of the preceding binary-and-odd-regimes manuscript: given even positive degree sum M and each support vertex missing at most D neighbors in a simple host graph, the demands can be realized by a simple subgraph when M>=4D+6. (Its proof uses clone perfect matching and removes projected double edges by degree-preserving switches.)

For h>=8r-2 construct distinct ternary profiles using the complement involution c -> 2-c. Apart from the all-ones vector, the 3^r ternary vectors form (3^r-1)/2 disjoint pairs. If h is even choose h/2 pairs; if h is odd choose the all-twos vector and (h-1)/2 pairs excluding its own pair. The requisite capacity is h+(h mod 2)<=3^r-1. For r=2 this follows from h<=8; for r>=3 it follows from 2^(r+1)+1<=3^r-1, by induction. Each coordinate has even demand sum M=h for even h or h+1 for odd h. Realize the coordinate classes successively by the factor lemma. After j-1 classes each vertex has lost at most 2(j-1) neighbors, so D<=2(r-1), and M>=8r-2>=4D+6. The resulting integer profiles are exactly the chosen distinct words.

For r>=6 minimal, h>2^r and 2^r+1>=8r-2, the latter by induction from r=6. Thus all cases not covered by the dense construction have h in {3,...,29} union {33,...,37}, with ranks 2,3,4,5 as appropriate. These 32 explicit partitions are in [OddCliquePaletteAgent61.lean](../sims/OddCliquePaletteAgent61.lean), exact blob a1c6d7e72b7c79e707337bc705e9f19769550f31. The Lean checker checks the exact needed orders, rank, legal endpoints and colors, no edge reuse, all coordinate degrees at most 2, and all h profiles distinct. Both `exactCoverage` and `allWitnesses` kernel-reduce by decide, **no axioms**. Local Lean 4.36.0-rc2 PASS. Discovery used seeded random sampling of distinct ternary words and a binary edge-color/degree MILP; the checked literal witnesses, not the solver's conclusions, are the proof. Thus this lemma is not a probabilistic or exhaustive-search conjecture.

## 3. Same-residue cores and the full high-rank proof

Fix an odd prime p and let r=R>=2. Partition the parts into residue groups according to n_i mod p. Vertices belonging to parts from DIFFERENT groups already have different total degrees modulo p, since their total degrees are N-n_i. Whatever the edge partition, their full count vectors differ. We therefore only need to distinguish vertices in different parts of the SAME group.

### 3.1 Twin-expansion lemma

If an r-coordinate partition works on a complete multipartite core, adding p vertices to a part by copying the edge colors of a single vertex of that part preserves all old count profiles modulo p. Each new vertex initially has the copied profile, and every old vertex outside the part receives p copies of one edge color, hence no change modulo p; vertices of the same part receive no edges. This operation can be repeated in any parts. Thus a coloring of a core with positive representative sizes modulo p lifts to any coordinatewise larger congruent part sizes. The entire profile, including background, obeys this argument.

### 3.2 Groups with at least three parts

For a residue group of h>=3 parts, take the common representative size a in {1,...,p}, using p for residue zero. Its balanced core is K_(a,...,a). By the binary rank capacity t=e+o<=2^(r+1), we have h<=2^(r+1). Apply the clique lemma on h representatives. For each selected coordinate edge between representatives, color one perfect matching of the corresponding complete bipartite block in the same coordinate, and all remaining edges background. Different representative pairs are different blocks, so no selected edge is repeated. Every vertex of a core part has precisely its representative's coordinate-degree profile, regardless of a. Distinct parts have distinct profiles modulo p. Twin expansion produces the desired original sizes, still with one profile per part modulo p.

### 3.3 Groups with one or two parts

A singleton residue group needs no internal distinction, and may initially have every edge background.

For a two-part residue group A,B with common residue alpha !=1, select as coordinate 1 all edges from one vertex in A to B. The first count on A is alpha at that vertex and 0 elsewhere, while all B vertices have first count 1. These are disjoint sets of residues because alpha!=1.

If alpha=1 and either part has at least two vertices, call that part A and select the edges from two of its vertices to all of B. The first count at A is 0 or 1, and at B is 2. Since p is odd these sets are disjoint.

Only the two-singleton group of residue 1 remains. There is at most ONE such group. Write its vertices u,v, and initially leave their edges background. If this group exists, there must be another group, as N>=3. Choose any other group C. The set S of its coordinate profiles used so far is a nonempty proper subset of F_p^r: if h_C>=3 it has size h_C<=t-2<=2^(r+1)-2<3^r<=p^r; if h_C<=2 it has at most three profiles, also strictly less than p^r. Some x in S and coordinate j satisfy x+e_j not in S, because otherwise S would be invariant under all translations by the basis vectors, hence would be the entire cube. Choose a vertex w in C with profile x. Color edge uw in coordinate j and leave every other cross-group edge background. Now u and v have profiles e_j and 0, and w has the unused profile x+e_j. No distinction inside C is broken; the other profiles there have not changed. All cross-group edges are safe by their unequal total degree residues.

Assemble the internal group colorings with the single possible repair edge; the same coordinate names are reused across groups. This proves c_p<=r+1 for EVERY odd prime whenever R>=2. Together with c_2=R+1 it proves the full high-rank theorem. In particular no remaining small-size regime needs enumeration.

## 4. The low ranks and the two exact exceptions

### Rank zero

The capacity implies t=2 with one even and one odd part. A single class works in a prime p iff the difference of the two part sizes is nonzero modulo p. Thus K=1 precisely if the absolute difference is one. Otherwise some odd prime divides the odd difference. For each such prime the two-part construction in Section 3.3 uses one coordinate (and background), since both singleton sizes are impossible. This proves K=2 in exactly exception 1.

### Rank one, two parts

Here both parts are even. For each odd prime, unequal residues separate immediately; equal residues are handled by Section 3.3 with one coordinate. Thus K=2.

### Rank one, three parts

These are exactly the mixed-parity tripartite graphs. No graph with t>=4 has rank one: e,o<=2 forces t=4 to have e=o=2, which is not feasible.

For any odd prime p, if no residue group has all three parts, the only nontrivial group is at most one pair. If it is a pair A,B, choose one vertex w in the third part and color all edges from w to A in coordinate 1. A has first count 1, B has 0; the third part is a different residue and is unconstrained within itself. If all parts have different residues, no selected edge is needed.

Now suppose the three part sizes have common residue alpha. If alpha!=1, take their equal representative size a in {2,...,p}, again using p for zero. In K_(a,a,a) put one perfect matching between A,C and two disjoint perfect matchings between B,C into the sole coordinate class. Such matchings exist because a>=2 (the identity and cyclic shift suffice). The first counts are 1,2,3 on A,B,C, distinct modulo every odd prime. Twin expansion handles the full sizes.

If alpha=1 and at least two parts are nonsingletons, take a core of sizes 1,p+1,p+1, the singleton A lying in the remaining part (which can itself be nonsingleton in G). Put two disjoint B-C perfect matchings and all A-B edges in the selected class. First counts are p+1,3,2, i.e. 1,3,2 modulo p, distinct for odd p. Twin expansion handles all larger sizes.

The only remaining possibility is the split graph with sizes {1,1,m}, m even and m=1 mod p. Write A,B for the singleton vertices. Select precisely one of the two edges from each independent vertex to A or B, exactly two of these selected edges to A and the remaining m-2 to B. Leave AB background. First counts are 2,m-2,1, i.e. 2,-1,1 mod p. They are distinct for p>=5, but 2=-1 mod 3. When p=3 and m=1 mod 3, the exact obstruction established in [the split proof](complete-split-palettes-agent61.md) applies: equal total degrees mod 3 force the independent vertices all to have the single unused first-count residue. If it is 0 or 2 the centers' first counts coincide; if it is 1, the center counts must be 0 and 2, but their sum is m+2b=1+2b mod 3, never 2 for b=0 or 1 indicating AB selected. Hence two classes are impossible. Three work by the preceding split construction. This is exactly exception 2.

These cases exhaust the rank-one possibilities and prove the complete theorem.

## 5. Scope and independent review

This closes the exact complete-multipartite companion, not a separately counted original. The finite clique lemma has 32 axiom-free kernel-checked certificates; the reduction, twin expansion, arithmetic capacity and small-rank cases are analytic. The exact binary theorem and factor lemma from the previous checkpoint remain dependencies, not silently re-proved by Lean. Specific literature priority and independent mathematical review remain pending. The separate original P3.4 proof and A34/B81 review lanes are not altered.
