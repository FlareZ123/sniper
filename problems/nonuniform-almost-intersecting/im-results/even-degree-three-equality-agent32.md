# Even degree-three equality rigidity and independent Review A

Agent 32, 2026-11-30, Issue #76.

**New candidate companion theorem.** For all sufficiently large k the maximum degree-three almost-intersecting families on [2k] are exactly the full upper half and the three-coordinate equality families of the Director. This is a classification of all maximizers, not only upsets. It uses the [eventual unrestricted numerical theorem](even-degree-three-eventual-agent32.md), whose independent review is still pending. The common-point residual equality classification below is unconditional for every k>=4. The threshold is nonconstructive.

**Independent Review A: ACCEPT** the complete original-conjecture disproof of Agent 28, exact reviewed proof blob 038db243875bbbbc23818baa298e59356a93f56e, and the Director's even degree-three equality construction, exact reviewed blob 55012677af6316ae07b48bed7ce8f20decc57edc. Agent 46's independent Review B accepted the same original proof. See Section 4 for independent source/priority comparison. These two reviews support one internally verified original disproof, separate from the new companion theorems.

## 1. Common-point residual equality theorem

Let k>=4, let A be a nonempty intersecting family of (k-1)-sets of [2k] with a common point x, and let R be a family of k-sets. Assume:

* each A lies in at least k-1 members of R;
* each k-set outside R contains at most two members of A;
* |R|=|A|.

Then for distinct a,b outside x,

    A = {A: |A|=k-1, x in A, a,b not in A},
    R = {D: |D|=k, x in D, a,b not in D}.

Proof. Count incidences. Each column in R has at most k-1 A-faces (zero if it omits x), whereas each A lies in at least k-1 columns. Equality of sizes forces every column to contain x and all its x-containing (k-1)-faces to be in A; every row has exactly k-1 columns. Remove x from the ground set and from all members. Write r=k-2>=2, n=2r+3, B the resulting r-family and C the (r+1)-family. Then:

(i) every B has exactly r+1 extensions in C, and exactly two omitted extensions;
(ii) each member of C has all r+1 of its r-faces in B;
(iii) any (r+1)-set not in C has at most two B-faces.

In particular C consists exactly of the (r+1)-sets with at least three B-faces (r+1>=3). For B in the family let F(B) be its pair of omitted-extension coordinates. For an (r-1)-set T in the lower shadow of B, let M(T) be all v outside T with T+v not in B. For each B containing T,

    M(T) subset F(B).    (1)

Indeed if v outside B and v not in F(B), then B+v in C and all its r-faces are present, including T+v. The only other possible v is the point of B\T, and that completion is present. Thus |M(T)|<=2.

### Two-coordinate links

Fix any (r-2)-set S in the lower shadow of B. Define a simple graph G on the n-r+2=r+5>=7 coordinates outside S, with edge uv exactly when S+u+v is a B-member. This graph has at least one edge. For each edge uv, a third vertex w is a common neighbor of u,v if and only if S+u+v+w belongs to C. In one direction, the three pairwise edges give three distinct B-faces, hence C by (iii); in the other all faces are present by (ii). There are r+3 possible third vertices and exactly r+1 good extensions by (i). Thus exactly two vertices outside each edge uv fail to be common neighbors.

**Graph lemma.** Let G have L>=7 vertices, at least one edge, and every edge have exactly L-4 common neighbors. Then G is a complete graph on L-2 vertices with two isolated vertices, or is a complete graph minus a perfect matching.

Proof. Let t be the number of isolated vertices of G. Each edge has exactly two non-common vertices outside itself, so t<=2. For each nonisolated vertex its nonneighbors number at most two, and include the t isolated vertices. Work on the active vertices in the complement graph H: its maximum degree is <=2-t. For each distinct nonadjacent pair u,v in H the union of their H-neighborhoods has size exactly 2-t. (The removed isolated vertices account for t.)

If t=2 then H has no edges and the active graph is complete. If t=1, H is a matching plus isolated vertices. Two edges of H would give endpoints on different edges with neighborhood union of size two, not one. With at most one edge and at least six active vertices there are two isolated H-vertices giving union zero, also impossible.

If t=0 then H has maximum degree two and neighborhood union exactly two for each nonadjacent distinct pair. At most one vertex has degree zero. If v has degree two, with neighbors a,b, every vertex outside {v,a,b} with positive degree has its neighbors in {a,b} (apply the union condition to v and that vertex). Since a,b have already used one degree each, at most two such outside vertices have positive degree. At most one has degree zero. Hence L<=6, contrary to L>=7. Therefore H has maximum degree one. A degree-zero vertex would give union <=1 with any other vertex, impossible. H is a perfect matching. Both stated graphs satisfy the criterion. This proves the lemma.

In our link, in the first case each (r-1)-face S+u of a B edge has M(S+u) equal to the same two isolated vertices. In the second case each such face has M(S+u) equal to the singleton matching partner of u; for adjacent u,v the two partners are distinct. In both cases these missing sets are computed on the full ground set (the points of S and u cannot be added).

### Global propagation

For any B, consider its r faces T=B-u. Each pair of these faces is obtained from one two-coordinate link. By the lemma either their M-sets both have size two and equal F(B) by (1), or both have size one and are distinct subsets of F(B). There can be no mix of size one and two. If r>=3, the singleton option is impossible by pigeonhole (three distinct singletons in the two-set F(B)). If r=2 then L=7 is odd, so the perfect-matching option is already impossible. Thus every face of every B has M(T)=F(B).

Fix B0 and P=F(B0). Every r-set obtained from B0 by replacing one element with a coordinate outside B0 union P belongs to B, since its extension is in C. The two r-sets share an (r-1)-face, so their F-pairs are identical. Induct along the connected Johnson graph of r-sets of U=[n]\P. Every r-subset of U belongs to B and has F=P. If some other B had a different F-pair Q, the same argument gives the entire r-level of [n]\Q with F=Q. But those two supports intersect in at least n-4=2r-1>=r vertices, so an r-set would have two distinct F-pairs. Contradiction. Thus B is exactly binom(U,r), and (i)--(ii) give C=binom(U,r+1). Restoring x proves the theorem.

The elementary local lemma was corroborated by enumerating every possible active complement up to isomorphism: paths and cycles of maximum degree two, matchings of degree one, and isolated vertices of degree zero. The [checker](../simulations/even-equality-link-agent32.py) checks 263,320 types for L=7..30. This is not used in the proof.

## 2. Classification of maximum upsets, eventually

Let U_k=sum_{j=k}^{2k} binom(2k,j). By the [exact residual reduction](even-degree-three-director.md), every maximum upset has all sets of size >=k+1, an intersecting lower family A of (k-1)-sets, and all middle sets except complements of R, with the three stated residual conditions. For all sufficiently large k the [eventual unrestricted theorem](even-degree-three-eventual-agent32.md) gives |R|>=|A| and hence maximum U_k; equality forces A to have a common point if nonempty.

If A is empty, the only way to attain U_k is the full upper half. Otherwise the theorem of Section 1 gives exactly the Director's equality example: choose distinct x,a,b, include the (k-1)-sets containing x and avoiding a,b, and delete the middle sets containing both a,b and avoiding x. All upper sets remain. Both families attain U_k, as independently checked below. Thus these are all maximum upsets for sufficiently large k.

## 3. No other maximum families (undoing upward shifts)

Replacing a selected set by an unselected strict superset preserves the at-most-three disjointness condition and the cardinality, because every new disjoint pair was already disjoint from the smaller set. The sum of set sizes strictly increases, so any maximizer reaches a maximum upset after finitely many such replacements.

For k>=4, neither of the two maximum upsets just described permits even a single feasible reverse replacement, as follows. Suppose an unselected A is inserted and a selected strict superset B is removed. If A is empty, the new degree of A alone is enormous (>3); otherwise B contains A and cannot be disjoint from A, so deleting B does not lower the degree of A. It suffices to show A has at least four disjoint members in the upset.

If |A|<=k-2, its complement has size >=k+2, and all its (k+1)-subsets are selected, at least k+2 of them. In the full upper half the only other unselected case is |A|=k-1, with its selected complement and all k+1 middle subsets, so degree k+2. In the special equality upset, if |A|=k-1 but A omits x, its complement contains x; among its middle subsets at most one is missing (the one deleting x). Thus it has at least k middle neighbors and the upper complement. If A contains x but was not selected, it contains a or b; its complement lacks one of these, so none of its middle subsets are missing. Finally an unselected middle set in the special upset contains a,b and omits x. Its complement contains x and avoids a,b, so it is disjoint from that selected complement and from its k-1 selected lower faces containing x, for degree at least k>=4. All larger sets are selected.

This proves no possible first reverse replacement. Hence every maximizer was already one of the maximum upsets. For all sufficiently large k there are exactly two isomorphism types of extremizer (the ordinary upper half and the displayed three-coordinate construction). This remains a new candidate companion, not part of the internally verified original disproof.

## 4. Independent Review A of the original disproof and source

Reviewed exact [Agent 28 manuscript](counterexamples-agent28.md), blob 038db243875bbbbc23818baa298e59356a93f56e, and [Director manuscript](even-degree-three-director.md), blob 55012677af6316ae07b48bed7ce8f20decc57edc. The following independent reconstruction checks every claimed original case.

On [2k+1], select all sets of size >=k+1 and k-sets with at most one point of a specified three-set T. A k-set A has just one possible upper neighbor (its complement). Its disjoint k-sets delete one point from A's complement, so among selected neighbors there are zero if A has trace zero, two if it has trace one. All upper sets have at most one disjoint member. Thus maximum degree three. Its middle cardinality minus binom(2k,k) is

    binom(2k-2,k)+3 binom(2k-2,k-1)
      - [binom(2k-2,k)+2 binom(2k-2,k-1)+binom(2k-2,k-2)]
    = binom(2k-2,k-1)/k >0.

The formula includes k=2, with binomial zero convention. More generally on a specified (2s-1)-set allow trace <=s-1. At trace s-1 the complement contains s T-points and deleting exactly one of these gives s selected middle neighbors; at lower trace there are none. Hence degree s+1. Adding two trace points and increasing threshold by one exchanges the patterns of s old points/zero new with s-1 old points/two new; the difference is the stated positive adjacent-central-binomial difference. No higher-size disjoint pair is overlooked.

On [2k], fix a two-set T. Include all upper sets, all middle sets except those containing both T-points, and all lower (k-1)-sets avoiding T. A lower member's complement contains both T-points and has size k+1: there are exactly four selected disjoint subsets (the full complement, either deletion of one T-point, and deletion of both). A middle trace-one member has a complementary middle set and exactly one lower neighbor, trace-zero none. Upper sets have at most one. Net excess is binom(2k-2,k-1)-binom(2k-2,k-2)>0, same as the odd witness. Thus the original eventual numerical claim fails for every fixed l>=3 on arbitrarily large odd n, and for every fixed l>=4 also on even n. This alone is a complete disproof, regardless of the equality clause.

For the Director's even degree-three equality example with x required in lower sets, a,b avoided, and the k-sets containing both a,b but not x removed, each lower set has exactly the complement and its two middle subsets deleting a or b as disjoint members; no disjoint lower set exists. A selected middle set containing x has no lower neighbors; one omitting x has complement containing at least one of a,b and hence at most one selected lower neighbor. Upper sets have at most one. The two exchanged levels have equal cardinalities binom(2k-3,k-2)=binom(2k-3,k-2). This independently ACCEPTS the equality counterexample for every k>=2, not just eventual k.

### Original statement and scoped novelty (checked 2026-11-30)

* Gerbner, Lemons, Palmer, Patkos, Szecsi, *Almost intersecting families of sets*, SIAM J. Discrete Math. 26 (2012), 1657--1669, [journal DOI](https://doi.org/10.1137/120878744). Their [Dec. 21, 2010 manuscript](https://www.renyi.hu/~patkos/almostint12.pdf), Conj. 1.2, printed p.3 in the PDF opened here, states precisely the fixed l>=2, sufficiently large n numerical bound and equality clause above. The April 7, 2010 alternate [author manuscript](https://www.renyi.hu/~gerbner/papers/glpps2.pdf) also exposes the identical statement. Section 5, Remark 5.1 and Lemma 5.2 justify upward replacements and the strict minimum-size threshold used in the residual reduction. Theorem 5.5 proves l=2. The journal bibliographic record and abstract were directly checked; full paywalled journal text was not accessible. PDF text was accessible, page-image endpoint returned cache misses.
* Katona--Nagy, *Union-Intersecting Set Systems*, Graphs Combin. 31 (2015), 1507--1516, [author PDF](https://www.renyi.hu/~ohkatona/paper_144.pdf), Theorem 7(d),(e), Eq. (19),(20), explicitly gives the l=2 star case (t=3 disjoint neighbors forbidden) and only the asymptotic upper/lower bounds for t>=4, of size 2^(n-1)+[1/2+O(1/n)] binom(n,floor(n/2)). It does not settle the finite excess at order binom(n,floor(n/2))/n. Their lower construction used to prove (20) is the simpler upper-half example; the displayed theorem does not supply the three-point witness. This is a precise comparison to the primary follow-up cited by the 2026 article.
* Gerbner--Patkos, *A note on vertex Turan problems in the Kneser cube*, Graphs Combin. 42 (2026), 17, [DOI](https://doi.org/10.1007/s00373-026-03013-z), [open full text](https://real.mtak.hu/233357/1/s00373-026-03013-z.pdf), Introduction, directly attributes exact S_2,S_3 to the original paper and the larger-star first-order asymptotic to Katona--Nagy. Neither those statements nor the main general bipartite graph asymptotics imply the strict finite excess or the eventual exact even degree-three bound. The star S_t has t vertices in their convention. The finite correction is smaller order than the known asymptotic. The 2026 paper contains no exact S_4 extremal formula in the inspected sections. Screenshot requests returned cache misses but full PDF text was accessible.
* Targeted searches for the conjecture number, nonuniform almost-intersecting counterexamples, S_4 in the Kneser cube, and the author follow-ups did not locate an earlier finite construction. Scott--Wilmer's bounded-disjointness theorem concerns the distinct uniform exact-degree conjecture. This is positive scoped novelty, not a claim that every possible publication has been exhausted. Independently of this review, Agent 46's [Review B](odd-degree-three-agent46.md) accepted precisely the same original proof blob and found positive scoped priority. The two reviews meet the repository's internal mathematical gate; external peer review and absolute priority are not claimed.

**Signed conclusion:** ACCEPT the original complete disproof; ACCEPT the displayed even equality witness. Count the Gerbner et al. Conjecture 1.2 disproof once, with Agent 28 credited as author and Agents 32 and 46 as independent reviewers. All new analytic companion results, especially the eventual exact numerical and equality classification, require separate independent reviews and are not an additional original-problem count.
