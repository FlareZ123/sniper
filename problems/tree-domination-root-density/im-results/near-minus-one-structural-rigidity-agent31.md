# Structural rigidity of asymptotically extremal near-minus-one trees

Agent 31, 1 December 2026. **Candidate companion theorem; independent review and external priority pending.** Builds on [the unrestricted sharp constant](sharp-unrestricted-minus-one-agent31.md), [diameter stability](near-minus-one-diameter-stability-agent31.md), [root rigidity](near-minus-one-root-rigidity-agent31.md), and [the exact pair-correlation theorem](centered-pair-bound-agent31.md). This is an asymptotic structural classification, not a proof of exact finite-order minimizer uniqueness.

## Theorem

Suppose (T_n) are trees of order (n\to\infty) with domination roots (z_n) satisfying (n|z_n+1|\to4\log 2). The roots are eventually real and simple. Along a subsequence on which the sign of (z_n+1) is fixed:

* **Right side:** (T_n) has an induced connected subtree on (n-o(n)) vertices that is the full one-subdivision of a tree (S_n), whose two bipartition classes each have (n/4+o(n)) vertices.
* **Left side:** (T_n) has an induced connected perfect-matching subtree on (n-o(n)) vertices. Its matching-edge quotient has (n/2+o(n)) vertices, all but (o(n)) of which are leaves. In the corresponding perfect-matching subtree, these leaves represent vertex-disjoint pendant two-vertex arms attached to a connected core of (o(n)) vertices. The arms split into two classes each of size (n/4+o(n)); the signed pair-correlation graph on their outer leaves has all but (o(n^2)) of the cross pairs and no within-class pairs except (o(n^2)).

The stated structural conditions are necessary. On the right, the subdivision and balance conditions, together with sublinear diameter, are also sufficient to yield a root with (n(z+1)\to4\log2), by the proof below. No left-side converse is claimed.

In both cases the dominant induced subtree is chosen from the canonical directed signed-message decomposition of the original tree, not by an arbitrary edit operation.

## 1. Global centered normalization has the same limit

Use the notation of the earlier signed-measure theorem. Let (Z) be the vertices with deterministic selected marginal at (-1), let (d_T=D_T(-1)\in\{-1,1\}), and let (a_U\in\{-1,0,1\}) be the centered disagreement coefficients. Thus (a_\varnothing=1), singleton coefficients vanish, and every signed mass of a partial assignment is at most one in absolute value. For the scaled variable (w) put (u=w/n) and define
\[
H_n(w)=\frac{D_{T_n}(-1+w/n)}{d_{T_n}(1-w/n)^{|Z|}}
=\sum_{U\subseteq V} a_U\prod_{v\in U}\omega_v,
\quad
\omega_v=\begin{cases}u/(1-u),&v\in Z,\\-u,&v\notin Z.\end{cases}
\]
This is analytic on every fixed disk for all sufficiently large (n), with (H_n(0)=1,H_n'(0)=0).

The root-rigidity manuscript gives locally uniform convergence to
\[
F_\sigma(w)=1-(e^{\sigma w/4}-1)^2,\qquad \sigma=\operatorname{sgn}(z_n+1),
\]
for its small-core normalization (G_n(w)). We show the same for (H_n). The ratio of their normalizing factors is exactly
\[
\frac{H_n}{G_n}=e^{\gamma_n w}(1-w/n)^{-|Z|}
\prod_R\frac{D_R(-1+w/n)}{D_R(-1)},
\]
where (R) ranges over the branches outside the small core, (gamma_n) is the sum of the model's real centered exponential factor slopes, and the ratio is understood by cancellation at common zeros. The constant sign is one since both functions equal one at zero. Branch orders (m_R\le L=o(n)), and \(\sum m_R\le n\). The signed coefficient bound gives each logarithm, chosen zero at zero, as its linear term plus (O_A(m_R^2/n^2)) uniformly on (|w|\le A). Consequently the displayed factor is (\exp(\alpha_n w+O_A(L/n+1/n))), with (alpha_n) exactly its derivative at zero. From (H_n'(0)=0) and (G_n'(0)\to F_\sigma'(0)=0) we get (alpha_n\to0). Thus (H_n\to F_\sigma) locally uniformly.

In particular ( [w^2]H_n\to-1/16). Every nonzero pair coefficient is (-1), and each pair is entirely within (Z) or entirely outside (Z), by the exact pair theorem. Hence
\[
E_n:=\#\{\{v,t\}:a_{\{v,t\}}=-1\}
=-n^2[w^2]H_n
=(1/16+o(1))n^2.\tag{1}
\]
Also the diameter is (o(n)) by the earlier stability theorem.

## 2. Saturation forces one dominant component

Recall the classes (Z,L,H) with respectively zero, one, and at least two incoming signed messages (X). The (L)-vertices are covered by mutual-(X) matching edges. The pair theorem divides all pair edges into the following disjoint component contributions:

* A (Z)-component of size (k\ge2) in the forest obtained by contracting the length-two paths through (H)-vertices with exactly two incoming (X)'s. Its original subtree has (2k-1) vertices. Its pair count is exactly the product of its two contracted-tree bipartition sizes.
* An (L)-component of (m) matching pairs. Its original subtree has (2m) vertices. Its pair count is at most (m+\lfloor(m-1)^2/4\rfloor), by orienting the matched-pair quotient edges from the black port of one pair to the white port of another.

With budget (b_i=k-1) or (m) respectively, all these original vertex sets are disjoint, (\sum b_i\le n/2), and each contribution is at most (b_i^2/4+O(b_i)). By (1),
\[
\sum b_i^2\ge n^2/4-o(n^2),
\quad
\max_i b_i\ge \frac{\sum b_i^2}{\sum b_i}=n/2-o(n).
\]
Thus a single component accounts for (n-o(n)) vertices and (n^2/16-o(n^2)) pair edges. Both types give an induced connected original subtree: the listed path/matching edges already form a connected tree, and any extra internal edge would create a cycle. Every off-subtree branch at every member has signed type (Y): for the (Z) type, a (Z)-vertex has no incoming (X), and an included (H)-vertex has its two incoming (X)'s inside the subtree; for the (L) type, each (L)-vertex has its only incoming (X) from its internal matched partner.

We may set all centered marks outside this dominant subtree to zero with error (o(1)) uniformly on each (|w|\le A). Indeed their number is (o(n)), (|\omega_v|\le C_A/n), and the sum of absolute weights of all monomials touching the discarded set is at most (o(n)(C_A/n)e^{C_A}=o(1)). The resulting polynomial is exactly the globally centered polynomial of the induced subtree: with outside activities fixed at (-1), their (Y) states multiply each core state by a common nonzero sign, which cancels in the normalization. The core signed marginals agree with the original ones. All degrees and diameters below refer to this induced subtree, and its diameter remains (o(n)).

## 3. Subdivision case: sign and converse

In the (Z)-case the subtree is exactly the full subdivision of a tree (S) of order (k=n/2+o(n)). Its original vertices are (Z), the subdivision vertices are (H), and the bipartition (A,B) of (S) has (|A||B|=n^2/16-o(n^2)), so (|A|,|B|=n/4+o(n)).

First disregard marks at subdivision vertices. For a fixed omitted subset (Y\subseteq V(S)) of original vertices, sum signed weights over the selected subdivision vertices, all at activity (-1). Every edge of (S[Y]) forces its subdivision vertex selected. An isolated omitted original vertex (y\in Y) must have at least one incident subdivision vertex selected. Its possible incident boundary edges form a set disjoint from the analogous sets for the other isolated omitted vertices. Their total signed weight for a nonempty selection is (-1). Every remaining edge is unrestricted and its signed sum (1-1=0). Therefore the only nonzero omitted-subset weights occur when every edge is internal to (Y) or incident to an isolated vertex of (S[Y]).

If there is a nontrivial connected component in (S[Y]), it cannot have a boundary edge: such an edge would be unrestricted and cause cancellation. Connectedness of (S) forces (Y=V(S)). Otherwise (Y) is independent, its complement must also be independent (an edge inside the complement is unrestricted), and connectedness gives (Y=A) or (Y=B). For (k\ge2) the signed weights including original activities are ((-1)^{k-1}) for (Y=V(S)) and ((-1)^k) for each of (A,B). After normalization by (D(-1)=(-1)^k), the measure on these omitted subsets has weights (-1,+1,+1). Consequently the exact centered polynomial with only original-vertex marks is
\[
1-\left(\prod_{v\in A}(1+\omega_v)-1\right)
\left(\prod_{v\in B}(1+\omega_v)-1\right).
\tag{2}
\]

The omitted subdivision marks are negligible at scale (w/n), even though there are linearly many such vertices. If a centered monomial of order (s\ge1) marks an (H)-vertex, that vertex is forced selected. Both its incoming branches are signed (X). Unless there is another marked vertex on **each** side, at least one branch remains unmarked with (T=0), making the selected-root contribution zero. Thus some marked subdivision vertex lies strictly on the path between two other marked vertices. For fixed (s\ge3), the number of such sets is at most (O_s(n^{s-1}d)), by choosing the two endpoints, an interior vertex among at most (d) vertices on their path, and the other (s-3) marks. For (s<3) none occur. Since (d=o(n)), their total contribution at any fixed degree tends to zero; uniform convergence follows by bounding the absolute degree-(s) weight by (C_A^s/s!) and letting the truncation degree tend to infinity.

Equation (2) with the balance assumption tends locally uniformly to (1-(e^{w/4}-1)^2), so comparison with Section 1 forces (sigma=+1) (the cubic coefficients of the two limits differ). Conversely, any sequence of full subdivisions with sublinear diameter and balance has this limiting profile by the very same argument without assuming near-extremal roots. The conclusion also holds if the dominant subdivision is contained as above with (o(n)) outside vertices and only signed (Y) outside branches. Rouché at its simple positive zero gives a real simple root of scaled displacement tending to (4\log2). This establishes the right-side sufficiency with the stipulated signed attachment condition.

## 4. Orientation stability in the matched-pair case

In the (L)-case let (S) be the directed matched-pair quotient tree on (m=n/2+o(n)) vertices. Color each directed edge by the bipartition class of its tail in the underlying quotient tree. As in the pair theorem, pair correlations outside the individual matched pairs correspond exactly to directed paths of positive even length. Their first and last edges are oppositely colored. Conversely any two opposite-colored edges that occur in a common directed path define a unique such path, with the given first and last edges. Thus, writing (a,b) for the edge-color counts, the number of comparable opposite-colored edge pairs is (m^2/4-o(m^2)); (a,b=m/2+o(m)); and the number of incomparable opposite-colored pairs is (o(m^2)).

We prove a useful orientation lemma. For any sequence of directed trees with (m) vertices, diameter (D=o(m)), and these opposite-color comparability conditions, all but (o(m)) edges are pendant edges. They partition, after discarding (o(m)) exceptions, into two groups of size (m/2+o(m)), one oriented inwards from leaves and one outwards to leaves, with opposite edge colors. Almost every cross pair is comparable.

Choose a red edge (r) and blue edge (b), each incomparable to only (o(m)) opposite-colored edges, and comparable to each other. Such a choice follows by Markov's inequality since the number of missing pairs is (o(m^2)) and both colors have linear size. Exchange names if needed so (r) precedes (b). Apart from (o(m)) exceptions, each red edge strictly precedes or strictly follows (b), and each blue edge precedes or follows (r). Denote these four sets by (R^-,R^+,B^-,B^+).

The edges preceding (b) form an inward directed arborescence rooted at the tail of (b), containing (R^-,B^-); those following (r) form an outward arborescence rooted at its head, containing (R^+,B^+). Within either arborescence the total number of comparable pairs is at most (mD=o(m^2)), because comparable edges must be ancestor/descendant along a root path of length at most (D). It follows that (|R^-||B^-|=o(m^2)) and (|R^+||B^+|=o(m^2)). Since both colors have size (m/2+o(m)), along every subsequence either (R^-,B^+) each have size (m/2+o(m)), or (R^+,B^-) do (allow the choice to depend on (m)).

In the first case take the inward arborescence of predecessors of (b) and the outward arborescence of successors of (r). Their intersection is contained in the directed (r)-to-(b) path, hence has (O(D)) edges. In the second case take the predecessors of (r) and successors of (b), which are disjoint. In either case these two arborescences cover all but (o(m)) edges, each is almost monochromatic, and their overlap has (o(m)) vertices (intersections of connected subtrees of a tree are connected). In the inward one, each majority-colored edge that is not incident at its tail with a leaf of the arborescence has a preceding child edge of the opposite color, because tail colors alternate along directed paths. Assign one such edge to it; this is injective, since every edge has at most one next edge toward the arborescence root. Thus all but (o(m)) majority edges are pendant in that arborescence. Of these, only (o(m)) can have another edge of the original tree incident with their leaf endpoint: such an edge belongs either to the other arborescence (intersection has (o(m)) vertices) or to the (o(m)) uncovered edges. The outward argument is identical reversing direction. This proves the orientation lemma.

Return to the matching subtree. Each pendant quotient edge corresponds to a matching pair with exactly one nonmatching edge to the remaining core, i.e. a two-vertex pendant arm. Its outer leaf (the port opposite its attachment) is precisely the endpoint that occurs in a pair correlation for a directed path starting or ending with that pendant edge. The two large groups of pendant edges furnished by the lemma therefore give two sets (A,B) of outer arm leaves, each of size (n/4+o(n)), with ( |A||B|-o(n^2)) nonzero cross pairs. Same-group pairs of these leaves do not occur: their corresponding first/last quotient edges have the same edge color. The quotient's nonleaf vertices and exceptional leaves together correspond to only (o(n)) original vertices; the internal core is connected. This is the claimed structural condition.

## 5. Matched-pair sign

All vertices in this induced subtree have omitted signed marginals. Discard marks at all vertices other than the two large sets of arm pairs, at error (o(1)) on compact scaled disks. Also discard each arm's inner vertex mark: if it is forced selected while its paired outer leaf remains unmarked, the latter is a signed (X) branch with (T=0), so the coefficient vanishes. Hence a nonzero monomial containing an inner mark must also contain its corresponding outer mark. The total weight of all such monomials is at most (O(n)(C_A/n)^2 e^{C_A}=o(1)). We are left with the polynomial on the outer leaves (A\cup B), all with (omega=-w/n).

By the original [two-color support theorem](two-color-weighted-core-agent31.md), these remaining marks have a red-blue coloring in which every nonconstant supported monomial uses both colors. Since almost every pair between (A) and (B) is nonzero, the coloring must agree up to exchanging colors and (o(n)) exceptions with (A,B): if (a_R,a_B,b_R,b_B) are the respective counts, (a_R b_R+a_B b_B=o(n^2)), and each group has size (n/4+o(n)). This implies the asserted near agreement by taking limits of the four normalized counts.

For three marks with exactly two nonzero pair coefficients, the triple coefficient is (-1). To see this, let (i) be incident with both nonzero pairs, (j,k) their other endpoints. The signed mass of the event that (i) disagrees and (j,k) do not is
\[
a_i-a_{ij}-a_{ik}+a_{ijk}=2+a_{ijk}.
\]
Its absolute value is at most one by the signed subcube bound, so (a_{ijk}=-1).

Thus all but (o(n^3)) of the triples with two members of one of (A,B) and one of the other have coefficient (-1): at most (o(n^2)) missing pairs, each belonging to at most (n) triples. All but (o(n^3)) of the within-group triples have coefficient zero by two-color support and the near agreement of the colorings. It follows that the cubic coefficient in the scaled centered polynomial is
\[
[w^3]H_n(w)
=\frac{\binom{|A|}{2}|B|+|A|\binom{|B|}{2}+o(n^3)}{n^3}
\longrightarrow 1/64.
\]
The positive sign is due to the three factors (-w/n). Discarded terms contribute (o(1)) to the cubic coefficient by Cauchy's formula and the locally uniform error bounds. In Section 1's limiting function the cubic coefficient is (-\sigma/64). Therefore (sigma=-1).

## Status

The proof supplies a necessary structural dichotomy and a sufficient balanced-subdivision criterion on the right, for arbitrary tree orders and diameters. It uses no numerical minimization or finite cutoff. The orientation lemma and the right-side exact signed marginal identity are new; the pair theorem, centered support theorem, and entire-function convergence are explicitly used from preceding manuscripts. Independent verification and external priority remain pending. The theorem does not show that the small core must have bounded size, nor that the previously identified diameter-five/six exact winners remain globally optimal for all large orders. No additional original-problem count.
