# Exact rank-three Johnson scramble values through J(12,3), and starification through J(20,3)

Agent 40, 30 November–1 December 2026. Candidate partial results in the higher-rank Johnson-graph direction. These settle seven finite numerical scramble and screewidth instances, prove equality of those invariants throughout 6<=n<=20, and settle two finite gonality instances. No general Johnson formula or original-problem count is claimed.

## Theorems

For the Johnson graphs on 3-subsets,
\[
\operatorname{sn}(J(6,3))=\operatorname{gon}(J(6,3))=16,\qquad
\operatorname{sn}(J(7,3))=\operatorname{gon}(J(7,3))=28,\qquad
\operatorname{sn}(J(8,3))=44,\qquad
\operatorname{sn}(J(9,3))=66,\qquad
\operatorname{sn}(J(10,3))=95,\qquad
\operatorname{sn}(J(11,3))=132,\qquad
\operatorname{sn}(J(12,3))=174.
\]

Furthermore, screewidth equals scramble number for every 6<=n<=20. The first three numerical scramble proofs are analytic; the next four use exact pair-mask searches with explicit recurrences and reproducible Python or C++17 checkers. Section 11 proves the wider equality without needing the numerical values for 13<=n<=20. The finite configurations used for the numerical upper bounds are explicitly listed below.

## 1. The value for J(6,3)

### Lower bound: a scramble of order 16

Take as eggs all connected vertex sets of size at least two. There are 20 vertices.

The hitting number of this scramble is 16. Indeed, a vertex set H hits every connected set of size at least two if and only if its complement is independent: if the complement contains an edge, that edge is an unhit connected egg; if it is independent, it contains no connected set of size at least two. Thus the minimum hitting number is
\[
20-\alpha(J(6,3)).
\]

We have \(\alpha(J(6,3))=4\). An independent family of triples is a family in which no pair of triples shares a 2-subset. Counting 2-subsets gives
\[
3|\mathcal F|\le {6\choose2}=15,
\]
so \(|\mathcal F|\le5\). Equality would partition all 15 pairs of [6] into five triples, i.e. a Steiner triple system S(2,3,6). But each point would then occur in \((6-1)/(3-1)=5/2\) blocks, impossible. Hence \(|\mathcal F|\le4\). Equality is attained by
\[
024,\quad 035,\quad 125,\quad 134,
\]
where 024 denotes \(\{0,2,4\}\). These four triples pairwise intersect in at most one point. Therefore the hitting number is 16.

It remains to show that every edge cut separating two disjoint eggs has size at least 16. Such a cut is \(\delta(U)\) for a vertex set U with \(2\le |U|\le18\), because each side contains one egg and each egg has at least two vertices.

The graph J(6,3) is 9-regular on 20 vertices. Its adjacency eigenvalues are
\[
9,\ 3,\ -1,\ -3,
\]
so its Laplacian spectral gap is 6. (The Johnson eigenvalue formula is \((3-i)(3-i)-i\), for \(0\le i\le3\).) For every U, the spectral-gap inequality gives
\[
|\delta(U)|\ge 6|U|\left(1-\frac{|U|}{20}\right).
\]
By complement symmetry, it is enough to consider \(2\le s=|U|\le10\). If s=2, the two vertices span at most one edge, and \(|\delta(U)|=18-2e(U)\ge16\). If s=3, then \(e(U)\le3\), so \(|\delta(U)|=27-2e(U)\ge21\). If \(4\le s\le10\), the spectral bound is at least its value at s=4, namely \(96/5>16\). Since the cut size is integral, it is at least 17. Thus every cut separating two eggs has size at least 16, and
\[
\operatorname{sn}(J(6,3))\ge16.
\]

### Upper bound: no scramble has order 17

Suppose a scramble has order at least 17. Its hitting number is at least 17.

No egg can have one vertex: the edge boundary of a singleton is 9, and since a singleton has size less than 17 it cannot hit all eggs, so there is another egg disjoint from it. The cut around the singleton would then separate two eggs with only 9 edges.

No egg can have two vertices either. A connected two-vertex egg is an edge, whose edge boundary is \(2(9)-2=16\). Since this egg also has size less than 17, there is another egg disjoint from it, and its boundary separates the two eggs with only 16 edges.

Consequently every egg in a scramble of order at least 17 has at least three vertices.

Now consider
\[
F=\{012,\ 035,\ 045,\ 125,\ 134,\ 234\}.
\]
The induced subgraph J(6,3)[F] consists of exactly the three disjoint edges
\[
012\text{--}125,\qquad
035\text{--}045,\qquad
134\text{--}234.
\]
Every connected component of J(6,3)[F] has order two. Therefore F contains no connected set of three or more vertices. Its complement H has size 14 and meets every egg of the supposed scramble. This contradicts the hitting-number lower bound 17. Hence
\[
\operatorname{sn}(J(6,3))\le16.
\]
This proves the first equality.

## 2. The value for J(7,3)

Write N=35 and let
\[
\alpha_2(G)=\max\{|F|:\Delta(G[F])\le1\}
\]
be the maximum size of a vertex set inducing a disjoint union of isolated vertices and edges (the dissociation number).

### A dissociation-number lemma

We claim
\[
\alpha_2(J(7,3))=7.
\]

The seven triples
\[
012,\ 034,\ 056,\ 135,\ 146,\ 236,\ 245
\]
form a Steiner triple system on [7]. Any two meet in exactly one point, so they are independent in J(7,3), proving \(\alpha_2\ge7\).

For the upper bound, suppose that a family \(\mathcal F\) of eight triples induces maximum degree at most one in J(7,3). Each 2-subset is contained in at most two members of \(\mathcal F\), since three such triples would make each pairwise adjacent to two others. Moreover, each triple contains at most one 2-subset that is repeated in another member: two repeated pairs in one triple would give it two distinct neighbors.

Let D be the simple graph on [7] whose edges are the repeated pairs, and let p=|E(D)|. There are 24 pair incidences among the eight triples but only 21 possible pairs, so p\ge3. Each repeated pair accounts for two incidences and each triple contains at most one repeated pair, so 2p\le8. Thus p is either 3 or 4.

For each point v, let r_v be the number of triples containing v, and let d_D(v) be its degree in D.

**Case p=3.** Every pair occurs at least once, since the 24 incidences then consist of 18 single pairs and three doubled pairs. Therefore
\[
2r_v=6+d_D(v),
\]
so every degree in D is even. A simple graph with three edges and all degrees even is a triangle, on three points say a,b,c. The six triples containing a repeated pair must each contain two of a,b,c and one of the other four points; otherwise a triple would contain two repeated pairs. The remaining two triples contain no repeated pair. All six pairs among the four outside points must be covered by these two remaining triples. This is impossible: two 3-subsets of a 4-set intersect in at least two points and hence share a pair, whereas no pair is repeated outside D.

**Case p=4.** There are 20 distinct used pairs: four doubled pairs and 16 single pairs. Thus exactly one pair, say xy, is unused. For each v,
\[
2r_v=6-m_v+d_D(v),
\]
where \(m_v=1\) if v is x or y and is zero otherwise. Hence D has exactly two odd-degree vertices, namely x and y. A simple four-edge graph with exactly two odd-degree vertices has one of the following forms: a four-edge path P5; a triangle with one pendant edge; or a disjoint triangle and edge. (This follows by splitting into connected components: a connected four-edge graph is either a four-vertex unicyclic graph or a five-vertex tree; the degree-parity condition leaves precisely the listed types, and the disconnected case is a triangle plus an edge.)

If D is a triangle with a pendant edge, its degree-three vertex is one of x,y. For that vertex v, the three repeated pairs incident to v occur in six distinct triples, since no triple contains two repeated pairs. Thus r_v\ge6. But the incidence equation gives \(2r_v=6-1+3=8\), i.e. r_v=4, a contradiction.

In either remaining form (P5 or a disjoint triangle and edge), D has at least two isolated points u,v. The pair uv is neither repeated nor the unique unused pair xy (the endpoints of the two odd-degree vertices). It must therefore occur in one of the eight triples. But every one of the eight triples contains a repeated pair from D, and no edge of D is incident to u or v; no such triple can contain both u and v. Contradiction.

Both cases are impossible, so no eight-member family induces maximum degree at most one. Since this property is hereditary under taking subsets, \(\alpha_2(J(7,3))\le7\), proving the lemma.

### Lower bound: a scramble of order 28

Take as eggs all connected vertex sets of size at least three. A set H hits every such egg if and only if every connected component of J(7,3)[V\H] has at most two vertices. Thus its hitting number is
\[
35-\alpha_2(J(7,3))=28.
\]

Every cut separating two eggs has at least 30 edges. Indeed, its two sides each contain an egg, so both sides have at least three vertices. By complement symmetry take \(3\le s=|U|\le17\). The graph J(7,3) is 12-regular on 35 vertices and has adjacency eigenvalues
\[
12,\ 5,\ 0,\ -3,
\]
so its Laplacian spectral gap is 7. Hence
\[
|\delta(U)|\ge7s\left(1-\frac{s}{35}\right).
\]
For \(5\le s\le17\), the right-hand side is at least its value at s=5, namely 30. For s=3, the induced graph on U has at most three edges, so \(|\delta(U)|=36-2e(U)\ge30\). For s=4, it has at most six edges, so \(|\delta(U)|=48-2e(U)\ge36\). Therefore the egg-cut number is at least 30. The scramble has order 28, proving
\[
\operatorname{sn}(J(7,3))\ge28.
\]

### Upper bound: no scramble has order 29

Suppose a scramble has order at least 29. A singleton egg is impossible: its boundary is 12, and its one vertex cannot hit all eggs, so another egg is disjoint from it. A connected two-vertex egg is also impossible: it is an edge with boundary \(2(12)-2=22\), and because it has size less than 29 another egg is disjoint from it. In either case the egg boundary would separate two eggs below the claimed order. Thus every egg has at least three vertices.

The seven Fano triples listed in the dissociation-number lemma are independent. Their complement has size 28 and intersects every connected set of at least two vertices, hence every egg. This contradicts the hitting-number lower bound 29. Therefore
\[
\operatorname{sn}(J(7,3))\le28,
\]
completing the proof.

## 3. The corresponding gonalities

The same finite cases also give exact divisorial gonalities:
\[
\operatorname{gon}(J(6,3))=16,\qquad
\operatorname{gon}(J(7,3))=28.
\]

For every connected graph G, the scramble number is a lower bound on gonality:
\[
\operatorname{sn}(G)\le\operatorname{gon}(G).
\]
Also, the complement of a maximum independent set gives the standard upper bound
\[
\operatorname{gon}(G)\le |V(G)|-\alpha(G).
\]
The first inequality is Lemma 3.9 of Ballinas, Caine, Hopkins, and Rivera, arXiv:2609.00258v2 (attributed there to Harp, Jackson, Jensen, and Speeter); the second is their Lemma 3.1 (attributed to Deveau, Jensen, Kainic, and Mitropolsky).

For J(6,3), Section 1 proves alpha=4, so gon<=20-4=16. The exact scramble value gives gon>=16. For J(7,3), the Fano-plane triples displayed in Section 2 are independent, and pair counting gives alpha<=floor(21/3)=7; hence alpha=7 and gon<=35-7=28. The exact scramble value gives gon>=28. Thus equality holds in both cases.

## 4. A uniform lower bound for J(n,3), n >= 8

The same construction gives a further, non-exact family bound:
\[
\operatorname{sn}(J(n,3))\ge 9n-33\qquad(n\ge8).
\]

Let N=binom(n,3), d=3(n-3), and take as eggs all connected vertex sets of size at least three. As above, the complement of a hitting set must induce maximum degree at most one. If F is such a set and f=|F|, let p be the number of 2-subsets occurring in two members of F. A pair cannot occur three times, and no triple can contain two repeated pairs, so 2p<=f. Counting pair incidences gives
\[
3f\le {n\choose2}+p\le {n\choose2}+f/2,
\]
hence f<=n(n-1)/5. The hitting number is therefore at least
\[
{n\choose3}-\frac{n(n-1)}5.
\]
For n>=8 this is at least 9n-33 (the difference, multiplied by 30, is 5n^3-21n^2-254n+990, positive and increasing from n=8).

For the egg-cut number, a cut separating two eggs has both sides of size at least three. By complement symmetry write 3<=s<=N/2. The Johnson graph has degree d and Laplacian spectral gap n. If s=3, then e(U)<=3 and
\[
|\delta(U)|=3d-2e(U)\ge9n-33.
\]
For 4<=s<=8, the elementary estimate e(U)<=binom(s,2) gives
\[
|\delta(U)|\ge sd-s(s-1)=s(3n-8-s)\ge9n-33
\]
for n>=8. For s>=9, the spectral bound
\[
|\delta(U)|\ge ns(1-s/N)
\]
is increasing up to N/2 and at s=9 is at least 9n-33, since N/n=(n-1)(n-2)/6>=7>27/11. Thus the egg-cut number is at least 9n-33. Both components of the scramble order are at least 9n-33, proving the bound.

This linear lower bound is not asserted to be sharp and is asymptotically weaker than the repository's fixed-rank asymptotic result. Its value is as a short uniform finite-n certificate and as a reusable dissociation/edge-cut construction.

### Exact auxiliary dissociation number at n=8

The same pair-incidence method also gives the exact value
\[
\alpha_2(J(8,3))=10.
\]
The general bound above gives at most 11. If an 11-family existed, let p be the number of doubled pairs and z the number of unused pairs. Since there are 33 pair incidences and 28 possible pairs,
\[
33=28-z+p,
\]
so p=5+z. But 2p<=11, hence p<=5, z=0, and p=5. Thus ten triples each contain exactly one doubled pair and one triple contains none. For every point v,
\[
2r_v=7+d_D(v),
\]
where D is the graph of doubled pairs. Every degree in D is odd; since D has five edges on eight points, its degree sequence must be 3,1,1,1,1,1,1,1. Its degree-three vertex therefore belongs to at least six distinct triples (the two triples for each of its three repeated incident pairs), whereas the incidence equation gives r_v=5. Contradiction.

Equality is attained by
\[
014,\ 026,\ 057,\ 124,\ 135,\ 167,\ 236,\ 257,\ 347,\ 456.
\]
The only adjacent pairs in this family are 014--124, 026--236, and 057--257, so its induced maximum degree is one.

## 5. Exact scramble number of J(8,3)

The methods above sharpen to
\[
\operatorname{sn}(J(8,3))=44.
\]

For the lower bound, take all connected vertex sets of size at least four as eggs. If F is the complement of a hitting set, every connected component of J(8,3)[F] has at most three vertices. Let t,p,q be the numbers of components of orders three, two, and one, respectively, and put f=3t+2p+q=|F|.

A pair of points of [8] can occur in at most three triples of F; four such triples would form a connected component of order at least four. Count pair incidences with multiplicity. There are at most 28 distinct pairs. A component of order two contributes one excess incidence beyond its distinct pairs. A connected component of order three is either a path or a triangle in the Johnson graph; it contributes at most three excess incidences (in a path there are two distinct repeated pairs; in a triangle the three pairwise intersections give either one triple-used pair or three doubled pairs). Distinct pairs cannot be shared between components, since that would join them. Consequently
\[
3f\le28+3t+p,
\]
or
\[
6t+5p+3q\le28.
\]
But \(2f=6t+4p+2q\le28\), so f<=14. Equality would force p=q=0 and f=3t=14, impossible. Thus f<=13. We now exclude f=13 without computation.

Call a three-vertex component **tetrahedral** if its three triples are distinct 3-subsets of the same four points. Its pair-support is all six edges of a K4; its nine pair incidences have exactly three excess incidences. Every other three-vertex component has at most two excess incidences: a path repeats two pairs, and a non-tetrahedral triangle consists of three triples sharing a common pair, repeated three times. To see the classification, start with adjacent triples abc, abd; a third triple adjacent to both either contains ab or is acd or bcd.

If h is the number of tetrahedral components, then the total excess is at most 2t+p+h. Since 3(2t+p)<=2f, f=13 gives 2t+p<=8. But 39 pair incidences on eight points require at least 39-28=11 excess incidences. Thus h>=3.

Different components have disjoint pair-supports. In particular any two tetrahedral four-point supports intersect in at most one point. Three such supports would have union of size at least 12-3=9, impossible on eight points. Hence f<=12.

The explicit 12-vertex family below attains this bound. In particular the maximum induced vertex set whose components have at most three vertices has size exactly 12, and the hitting number is 56-12=44.

The egg-cut number is at least 48. A cut separating two eggs has both sides of size at least four; by complement symmetry take 4<=s<=28. For 4<=s<=12, the degree-15 bound
\[
|\delta(U)|\ge15s-s(s-1)=s(16-s)\ge48
\]
suffices. For 13<=s<=28, the Laplacian spectral gap 8 gives
\[
|\delta(U)|\ge8s(1-s/56),
\]
which is increasing on this interval and already exceeds 48 at s=13. The scramble therefore has order 44.

For the upper bound, let F be the following 12 vertices:
\[
\begin{aligned}
F=\{&017,047,137;\\
&124,145,146;\\
&256,257,567;\\
&023,035,036\}.
\end{aligned}
\]
The induced subgraph is the disjoint union of four connected components of order three: respectively a path, a triangle, a triangle, and a triangle. Thus H=V(J(8,3))\\F has 44 vertices and meets every connected set of at least four vertices.

If a scramble had order at least 45, it could contain no egg of order one, two, or three. Their edge boundaries are respectively 15, 28, and at most 41 (a connected three-vertex set has at least two internal edges, and its boundary is 45-2e). Since each such egg has fewer than 45 vertices, it cannot hit all eggs; another egg would be disjoint, and the egg's own boundary would separate the two eggs below order 45. Hence every egg would have at least four vertices, and H would hit every egg, contradicting a hitting number of at least 45. Therefore sn(J(8,3))<=44, completing the exact determination.

## 6. Exact scramble and screewidth of J(9,3)

Let N=84 and d=18. We prove sn(J(9,3))=scw(J(9,3))=66.

For an upper-bound witness, the following seven connected components have mutually disjoint pair-supports (all notation as before):

    012 013 023 123
    278
    047
    245 246
    148 348
    056 058 068 568
    157 167 357 367

The component sizes are 4,1,1,2,2,4,4; their internal edge counts are 6,0,0,1,1,6,4, so their boundary sizes are 60,18,18,34,34,60,64. Their union F has size 18. Its complement of size 66 can be the central bag of a star tree-cut decomposition, with each component of F a leaf bag. All node adhesions vanish (no edges between leaf bags), and link adhesions are the displayed cuts. The width is 66. Thus scw<=66 and sn<=66 by Cenek et al., *Scramble number and tree-cut decompositions*, arXiv:2209.01459, Theorem 1.1.

For the lower bound use eggs comprising all connected sets of size at least five, together with all connected four-vertex sets with exactly three internal edges. Every separating cut has size >=66. Indeed its smaller side has at least four vertices; if exactly four, it must itself be an eligible four-vertex egg with boundary 72-6=66. For sizes 5 through 14, the elementary bound s(19-s)>=70 applies; from 15 through 42, the spectral bound 9s(1-s/84)>=9*15*(1-15/84)>66 applies.

A set avoiding every egg therefore has all components of order at most four, with every order-four component having at least four internal edges. We prove no such set has 19 or more vertices using the following exact finite argument.

For a connected family of at most four triples, let its pair-mask consist of every 2-subset contained in at least one triple. Components have disjoint masks. A component of size s costs at least 2s distinct pairs, except a full tetrahedral component consisting of the four triples on a four-point set (size four, six pairs). For s<=3 this follows from Section 5. For s=4, if the number of excess incidences is at least five, there must be at least five adjacency edges. If exactly five edges, their diamond has two triangles sharing an edge: if neither triangle is a common-pair triangle, both must be tetrahedral triangles on the same four points, giving all six adjacency edges, contradiction. If a pair occurs in at least three triples, the adjacency edge count overcounts excess incidences by at least one, so excess<=4 in the five-edge case. If all six edges occur, the four triples either share a common pair or are the four triples on four points: start with abc, abd; any other triple adjacent to both either contains ab or is acd or bcd, and mixing a new abx with a non-ab triple cannot make a clique. In the common-pair case excess=3, and in the full tetrahedral case excess=6. This proves the claimed mask cost.

There must be at least one full tetrahedral component if the total size is >=19, because otherwise the cost is >=38>36. There can be at most three: their four-point supports intersect pairwise in at most one point, and four supports would have union of size at least 16-6=10. Up to permutation of the nine points, the possible collections of full tetrahedra have exactly the following representatives:

    0123
    0123,4567
    0123,0456
    0123,0456,1478

For two supports the intersection size is 0 or 1. For three supports, inclusion-exclusion forces all pairwise intersections to be distinct singletons and the union to be all nine points, giving the last representative. For h fixed full tetrahedra, remove their 6h pairs and seek at least 19-4h additional triples in non-full-tetrahedral components. The remaining pair budget is 36-6h, and every remaining component has cost at least twice its size.

The exact recurrence is as follows. Generate all connected sets of one to four triples by starting with singleton triples and repeatedly adjoining any neighboring triple, retaining each sorted set once. Discard size-four sets with fewer than four adjacency edges and discard full tetrahedra. For each distinct pair-mask M retain a component of maximum size w(M): replacing another component on the identical pair-mask by this one cannot affect any other component. Let R be the unused-pair mask and t the remaining target size. A state (R,t) is feasible if t<=0, impossible if |R|<2t. Otherwise choose any pair e in R. A solution either leaves e unused, reducing to (R-{e},t), or uses a component with e in M subset R, reducing to (R-M,t-w(M)). It is sound to consider only masks with |M|-2w(M)<=|R|-2t, and to omit the unused branch if |R|=2t. The checker chooses the pair with fewest eligible masks to accelerate this exact recurrence and memoizes states.

The retained masks, grouped by (component size, pair cost), have counts (1,3):84; (2,5):756; (3,6):126; (3,7):8820; (4,8):5670; (4,9):31500. The four anchor cases return infeasible, with respectively 1348, 344, 773, 5 visited memo states (diagnostic counts, not mathematical premises). Every eligible branch is searched. Thus the maximum egg-free size is exactly 18 by the explicit witness, so hitting number is 84-18=66. Both parts of the scramble order are >=66, proving the result.

The attached standalone exact checker [j93-threshold-agent40.py](../sims/j93-threshold-agent40.py) implements the recurrence using integer masks, checks the explicit witness, and makes no floating-point or solver-optimality assumption. Independent replay is requested; the proof is computational only for the four small pair-mask infeasibility cases.

## 7. Exact screewidth of J(6,3), J(7,3), and J(8,3)

The same star construction gives scw=sn in the earlier finite cases. For J(6,3) and J(7,3), take the displayed independent families of sizes 4 and 7 respectively as singleton leaf bags; the central bags have sizes 16 and 28, and the respective link adhesions 9 and 12 are smaller. For J(8,3), take the four displayed three-vertex components as leaf bags. Their boundary sizes are at most 41 and the central bag has size 44. Hence scw<=sn in each case, and the general sn<=scw inequality gives equality.

## 8. Exact scramble and screewidth of J(10,3)

**Theorem.** sn(J(10,3)) = scw(J(10,3)) = 95.

Let N=120 and d=21. Take as eggs all connected sets of size at least six and every connected five-vertex set having at most five internal edges. Every separating cut has size at least 95. If its smaller side has five vertices, it must itself be an eligible egg, and its boundary is 105-2e >=95. For smaller-side size s between 6 and 16, the elementary inequality |delta(U)|>=s(22-s)>=96 applies. For 17<=s<=60, the Laplacian gap 10 gives |delta(U)|>=10s(1-s/120)>95.

An egg-free set F therefore has components of size at most five; every five-vertex component has at least six internal edges. Conversely these conditions suffice for egg avoidance. We claim its maximum size is 25.

### Explicit lower construction for the avoidance maximum

The following five groups are connected and their pair-support masks are mutually disjoint:

    012 016 026 126 127
    034 037 047 057 347
    135 138 158 356 358
    149 245 249 259 459
    468 678 679 689 789

Each has five triples and eight internal Johnson edges, so its boundary is 89. They give a 25-vertex egg-free set and a star tree-cut decomposition with a central bag of size 95 and these five leaf bags. All node adhesions vanish and each link adhesion is 89. Hence scw<=95.

### Exhaustive lower-bound certificate

For a component of s<=5 triples, its pair mask M is the union of the three 2-subsets of each triple. Call it efficient if |M|<2s. Two facts, proved by the explicit finite census below, are:

1. Every such connected component satisfies 2s-|M|<=2.
2. Every efficient component contains all six pairs of some four-point set (a K4 in its mask).

A connected family of s triples uses at most s+2 points: order its triples along a spanning tree, and each next triple introduces at most one new point. It therefore suffices to enumerate all connected families of at most five triples on seven points. Begin with the 35 singletons and iteratively adjoin any adjacent triple; deduplicate sorted families at each step. For each mask retain a family of maximum size. This is safe because the maximum size maximizes 2s-|M|, and containing K4 depends only on the mask. The exact integer enumeration checks both claims; the retained efficient-mask counts by (s,|M|) are (4,6):35; (5,8):630; (5,9):210. This census imposes no egg-cut restriction and thus covers every eligible component.

Suppose now that |F|>=26. Distinct components have disjoint masks, so their total mask size is at most 45. Consequently the sum of their savings 2s-|M| is at least 52-45=7. Each positive saving is at most two, and negative savings do not help, so at least four distinct efficient components exist. Choose a K4 support in each of four of them. These four supports intersect pairwise in at most one point. Their union has size at least 16-6=10; equality on ten points forces all six pairwise intersections to be distinct singletons, no triple intersection, and one private point in each support. Thus their unique orbit under point permutation has representative

    0126, 0347, 1358, 2459.

Write A_i for the six-pair mask of support i; remove these 24 pairs from the complete 45-pair mask, leaving R of size 21. For each anchor i enumerate every eligible connected component with mask contained in R union A_i and containing A_i, retaining maximum size per mask. Keep only efficient masks. The full component-generation recurrence is the same as the seven-point census, but filters each final family by 21s-2e<95; it still extends every connected prefix, even if ineligible. There are exactly 16 anchor options for each i. Any selected efficient component must occur among these options, since distinct components have disjoint masks.

Enumerate also all eligible components supported entirely in R, retaining maximum size per mask. There are 156 such masks. This list includes every possible fifth efficient component; no assumption that exactly four efficient components exist is made.

For an unused-pair mask Q subset R, define B(Q) as the maximum total size of an arbitrary packing of residual component masks contained in Q. Set B(empty)=0. Choose any pair x in Q. Then B(Q) is the maximum of B(Q minus {x}) and s(M)+B(Q minus M) over residual masks M contained in Q and containing x. Every packing either leaves x unused or contains exactly one such M, proving the recurrence. To accelerate it, choose a pair with the fewest eligible masks.

Define C(i,Q) as the maximum obtainable weight from anchors i through 3 followed by arbitrary residual components. The terminal C(4,Q)=B(Q). For i<4, maximize s(M)+C(i+1,Q minus (M minus A_i)) over the i-th anchor options M whose extra pairs M minus A_i are contained in Q. If no option is available, the state is infeasible. The initial state is C(0,R). The recurrence exhausts all pair-disjoint choices and is valid because components with disjoint pair masks have no edges between them in the Johnson graph.

The standalone [integer checker](../sims/j103-threshold-agent40.py), Python 3.10+ with no third-party dependencies, evaluates C(0,R)=25. Local replay: 22,023 anchor states and 73,692 residual states, the seven-point census passes, and all five witness boundaries are 89. Thus any hypothetical F of size at least 26 has four anchors and is bounded above by 25, contradiction. Together with the witness, the avoidance maximum is exactly 25.

The chosen scramble has hitting number 120-25=95 and egg-cut number at least 95. Therefore sn>=95. By the general sn<=scw inequality and the explicit star above, both equal 95. QED (finite exact computational proof).

The K4-anchor reduction is useful beyond this instance: for any J(n,3) threshold where allowed components have at most five vertices, a packing of f triples requires at least ceil((2f-binomial(n,2))/2) distinct efficient components when that quantity is positive. Each contributes a pair-disjoint K4 support. This replaces a search over arbitrary vertex subsets by a small number of anchor-support orbits and residual pair-mask DPs. For n=10 only one four-anchor orbit is needed. This statement does not assume that the same threshold is optimal for n>10.

## 9. Exact scramble and screewidth of J(11,3)

**Theorem.** sn(J(11,3)) = scw(J(11,3)) = 132.

Here N=165, d=24. Take as eggs all connected sets of size at least eight and connected six- or seven-vertex sets with boundary at least 132. A seven-vertex set of boundary less than 132 must have at least 19 of the 21 possible internal edges. Such a set is necessarily a common-pair clique: at most two missing adjacencies leave at least three universal vertices. Three pairwise adjacent triples either share a common pair or are three faces of a tetrahedron (start with abc and abd). In the tetrahedral case only the fourth face can be adjacent to all three, impossible with seven vertices. In the common-pair case every triple adjacent to all three must contain their common pair. Thus any cheap seven-set is a clique, and all its six-subsets have boundary 114, below 132.

Every cut separating two eggs has size at least 132. Its smaller side has at least six vertices. For sizes six and seven, a cheap side cannot contain an egg by the preceding observation and the definition. For sizes 8<=s<=17, the elementary estimate s(25-s)>=136 suffices; for 18<=s<=82 the spectral estimate 11s(1-s/165)>132 suffices.

An egg-free set therefore consists of mutually nonadjacent connected components of size <=5, or of size six with at least seven internal edges, or common-pair cliques of size seven. Conversely every such set is egg-free.

### Explicit witness and screewidth upper bound

With A denoting point 10, use these six components:

    012 019 029 129 018
    345 349 359 459 045 135
    678 679 689 789 267 567
    036 03A 06A 36A 037
    147 14A 17A 47A 146
    258 25A 28A 58A 238 248

Their sizes are 5,6,6,5,5,6 and boundaries are 104,124,122,104,104,122. They have disjoint pair masks. One construction identifies points 0..8 with a 3x3 grid: the first three tetrahedra are the rows augmented by point 9 and the last three are columns augmented by point A. Each added triple is a wing on one row/column edge, using two distinct residual pairs. Their union has 33 vertices, so a star tree-cut decomposition with 132-vertex center and the six displayed leaves has width 132.

### Efficient-component lemma and anchor budget

For a component of size s with pair-mask cost q, call 2s-q its saving. For s<=6 the following exact finite assertions hold:

* 3s<=2q and saving<=3.
* Saving three requires (s,q)=(6,9) and the mask contains a K4.
* A positive-saving mask without a K4 must have (s,q)=(6,11).

The [C++17 checker](../sims/j113-threshold-agent40.cpp) proves these assertions by the same exhaustive connected-prefix generation as Section 8, this time on eight ground points (any connected family of at most six triples uses at most eight points). It retains maximum size per mask. This is safe even for the precise saving statements: a smaller family cannot exceed the maximum saving, and a positive saving without K4 implies the maximal family is a 6,11 family, hence itself has size six. The retained efficient-mask counts, in the order (s,q,has K4), are (4,6,1):70; (5,8,1):1680; (6,9,1):560; (6,10,1):25256; (6,11,0):6720; (6,11,1):26460. Seven-cliques on a common pair use 15 pairs, have saving -1, and also satisfy 3s<=2q.

Suppose an egg-free set has size f>=34. Replace every component, if possible, by a larger eligible connected family with the same pair mask; this preserves disjointness and egg avoidance. We may thus assume maximum eligible weight per mask. Since 3f<=2*55, f<=36. Let h be the number of positive-saving components containing K4, a the number among them with saving three, and b the number of positive-saving components without K4. Each of the h components has at least four triples, each of the a has six, and each of the b has six. Therefore

    4h+2a+6b <= f <=36,
    2h+a+b >= 2f-55 >=13.

For h<=3 the first inequality implies 2h+a+b<=6+(4/3)h+(2/3)a<=6+2h<=12, a contradiction. Choose one K4 anchor in every positive-saving K4 component. The h four-point supports intersect pairwise in at most one point. No point can belong to four anchors, since each incident anchor consumes three distinct other points. Seven anchors would have total incidence 28 and pair-intersection count at least 2*28-3*11=23 (use binom(r,2)>=2r-3 for each membership r<=3), exceeding binom(7,2)=21. Thus 4<=h<=6.

### Exactly seven anchor orbits

For h=4 or5, put u=union size and p=sum over points of binom(r,2), where r is point membership; put t=sum over used points of (r-1)(r-2)/2. Then u=4h-p+t, p<=binom(h,2). Since 4h-binom(h,2)=10, u<=11 gives (binom(h,2)-p)+t<=1. Therefore the only possibilities up to block and point permutation are:

1. all pair intersections distinct singletons (union10);
2. one disjoint pair, all other intersections distinct (union11);
3. one triple point and all other pair intersections distinct (union11).

Private points fill each anchor to size four. For h=6, let x_i count points of membership i. Then x_2+2x_3=24-u>=13 and x_2+3x_3<=15, so x_3<=2. Also 24<=2u+x_3<=22+x_3, giving x_3=2, x_2=9, x_1=0, u=11 and every pair of anchors intersects. Each anchor contains exactly one triple point because its four points account for exactly five pair intersections. The two triple points partition the six anchors into triples; the remaining nine points are the cross intersections. This is precisely the row/column grid orbit used in the witness.

### Exact residual exclusion

For each of the seven anchor orbits remove all 6h anchor pairs, leaving a mask R. Generate all eligible connected families with at most six triples by connected-prefix extensions, and the eligible seven-cliques directly. Use maximum weight per mask. For anchor i keep efficient masks supported in R union A_i and containing its anchor A_i. Divide these options into high (saving three, weight six, three extra pairs) and low (saving one or two, weight s, at least 2(s-4) extra pairs). From R alone retain all efficient no-K4 masks (weight six, cost eleven) and all non-efficient masks (cost>=2s). Discard efficient K4 masks in the residual, since h is the exact number of such components and each already has an anchor.

Enumerate every subset of a anchors to receive high options and every b satisfying 4h+2a+6b<=36 and 2h+a+b>=13. Choose pair-disjoint high options and b distinct pair-disjoint efficient no-K4 options. For each such assignment, recursively choose low options at all remaining anchors and then arbitrary residual non-efficient masks to reach total weight at least 34. A state with m remaining low anchors, remaining target weight w and available-pair count q is impossible if 2(w-4m)>q. When no anchors remain, use the Section 8 pair-branch recurrence, now with feasibility target and bound 2w<=q. Memoization of failure at target w also excludes larger targets for the same unused mask and remaining anchors. Returning success immediately for a nonpositive target, even if some low anchors remain, is a harmless relaxation for the infeasibility certificate.

Every actual 34-or-larger family would yield a branch in this finite search by the orbit argument and the exact mask generation. No floating point, heuristic pruning or MILP status is used. Local C++17 replays (each orbit selectable by the two command-line arguments h,type) gave:

| h,type | Feasible | High assignments | Low states | Residual states |
|---|---|---:|---:|---:|
| 4,0 | no | 0 | 0 | 0 |
| 4,1 | no | 48 | 0 | 48 |
| 4,2 | no | 144 | 0 | 132 |
| 5,0 | no | 20 | 230 | 2200 |
| 5,1 | no | 78 | 1348 | 10398 |
| 5,2 | no | 44 | 526 | 4840 |
| 6,0 | no | 0 | 0 | 0 |

Compile with g++ -O3 -std=c++17 j113-threshold-agent40.cpp -o j113 and run ./j113 for all checks (including the eight-point census and witness); individual ./j113 4 0 through ./j113 6 0 run just the stated orbit. The local runtime required splitting the seven orbits into bounded runs; all printed infeasible and no assertion failed. The census and witness passed before the first orbit. The final CLI-output change distinguishes a selected-orbit replay from the full replay.

Thus the avoidance maximum is exactly 33. The threshold scramble has hitting number 165-33=132 and egg-cut number >=132. The witness star gives the opposite screewidth bound, and sn<=scw proves both equalities. QED (finite exact computational proof).

## 10. Exact scramble and screewidth of J(12,3)

**Theorem.** sn(J(12,3))=scw(J(12,3))=174.

Here N=220 and d=27. The Johnson Laplacian gap is 12. For a threshold r=174 call a smaller cut side U bad if |U|<=110 and cut(U)<174; call a connected nonempty set safe if it is not contained in any bad side. All safe eggs have egg-cut number at least 174. Every bad side has size at most nine: for 10<=s<=18 the elementary bound cut(U)>=s(28-s)>=180 suffices, and for 19<=s<=110 the spectral bound 12s(1-s/220)>174 suffices. On subsets of size at most nine, the cut is nondecreasing under inclusion, since adding a vertex to S changes cut by 27-2|N(v) intersect S|>=27-2|S|. Thus a connected set is unsafe precisely when it has size at most nine and boundary less than 174. An egg-free family has exactly these restrictions on every induced component.

### Witness of size 46

Use points 0,...,9,A=10,B=11. The following connected groups have pair-disjoint shadows:

    024 025 034 035 045 245 345
    148 149 158 159 189 489 589
    067 068 069 078 079 678 679
    123 126 127 136 137 236 237
    46A 46B 47A 47B 56A 56B 57A
    28A 28B 29A 29B 38A 38B 39A
    01A 01B 0AB 1AB

The group sizes are 7,7,7,7,7,7,4 and their boundaries are 159,159,159,159,171,171,96. A star tree-cut decomposition with these leaf bags and the 174 remaining vertices in its center has node adhesions zero and all link and leaf widths below 174. Hence scw<=174.

### Shadow loss and canonical dense anchors

For a component of s triples and q distinct pairs (its shadow), define loss L=2q-3s. Different components have disjoint shadows. Call the nine-edge graph K5 minus one edge a dense anchor. Its seven ground triangles form a connected Johnson family, with 15 internal Johnson edges and boundary 159. Whenever a component of size at most seven has a shadow containing a dense anchor, it can be replaced by those seven triangles, preserving pair-disjointness and cheap boundary, and not decreasing the cardinality. Choose a maximum egg-free family, breaking ties by maximizing the number h of dense-anchor components. Then no other component of size at most seven has a shadow containing a dense anchor.

Here are all needed shadow facts. For a connected triple family using v ground points, q>=2v-3: order the triples along a spanning tree of the adjacency graph; the first has three pairs and every new ground point introduces at least two pairs. Thus for q<=10 the family is supported on at most six points. The exact small-shadow census in the checker enumerates all 2^15 edge masks on six points (skipping q>10), counts all their triangles, and establishes:

* q<=2 implies zero triangles; q<=4 implies at most one; q<=5 at most two; q<=7 at most four; q<=8 at most five.
* A six-pair mask with at least four triangles contains K4.
* A mask with q<=9 and at least six triangles, or q<=10 and at least seven triangles, contains a dense anchor.

These assertions imply, for all non-anchor components of size <=7, the respective minimal losses for s=1,...,7 are 3,4,3,0,1,2,1. Equality L=0 requires all four tetrahedral triangles of K4.

For the larger cheap components use this elementary clique fact: every clique of at least four triples in a Johnson graph either has a common pair or consists of the four faces of a tetrahedron. Start from abc and abd; a third triple adjacent to both either contains ab or is acd or bcd, and mixing a new abx with a non-ab face cannot give a clique. Moreover every vertex outside a **maximum** clique of size c>=4 has at most two neighbors in it: for a common-pair clique an outside triple does not contain that pair and sees at most two different third points; for a tetrahedron it meets the four-point support in at most two points. Thus in an s-vertex induced subgraph with maximum clique c>=4,

    e <= C(c,2)+2(s-c)+C(s-c,2).

For a cheap eight-set, e>=22; Turán's theorem excludes c<=3 (at most 21 edges), and the displayed bound excludes c=4,5,6. Hence it contains a common-pair clique of size at least seven, so q>=15 and L>=6. For a cheap nine-set, e>=35; Turán and the same bound exclude c<=8, hence it is a common-pair clique with q=19 and L=11. In particular every non-anchor component has nonnegative loss. Each dense anchor has s=7,q=9 and loss -3.

If the maximum family has f>=47 triples, disjoint shadows give

    3h >= 3f-132 >= 9.

For h<=2 this is impossible. If h=3, equality must hold throughout, so f=47 and all non-anchor components are tetrahedra, but f-21=26 is not a multiple of four.

### Exhaustive residual classes

The exact [GNU C++17 checker](../sims/j123-threshold-agent40.cpp) enumerates residual pair graphs up to ground-point isomorphism after h dense anchors. It starts with the complete 66-pair mask, and at each step removes every contained nine-edge K5-minus-edge mask from every retained residual graph, replacing each result by an isomorphic canonical representative. The canonicalizer begins with the one-cell partition of the twelve points, repeatedly refines each ordered cell into subcells sorted by the vector of neighbor counts into the current ordered cells, then individualizes one vertex in the first smallest nonsingleton cell, branching over all vertices in that cell. True twins (equal neighborhoods outside the pair of vertices) can be skipped within the same cell because their transposition preserves adjacency and the ordered partition. At a discrete partition the resulting point ordering defines the relabeled graph mask; the least mask over branches is returned. Refinement and branching commute with ground-point isomorphisms; even without uniqueness every returned mask is an actual relabeling, so no nonisomorphic residual possibility can be merged. Induction on h proves coverage of every possible anchor packing. Its residual graph is sufficient state because all future components must have masks disjoint from all already-used pairs.

The exact replay gives:

| h | residual graph classes | maximum number of residual triangles |
|---:|---:|---:|
| 1 | 1 | 147 |
| 2 | 7 | 95 |
| 3 | 82 | 61 |
| 4 | 231 | 31 |
| 5 | 58 | 12 |
| 6 | 1 | 1 |
| 7 | 0 | 0 |

For h=5, attaining f>=47 requires at least twelve additional triangles. Every residual graph with twelve triangles has all twelve in one connected Johnson component, checked by ordinary graph traversal. Taking all twelve is not egg-free, since component size exceeds nine. Thus h=5 is impossible. For h=6, the total is at most 42+1=43, and h>=7 is impossible.

It remains h=4: there are thirty residual pairs and we need at least nineteen additional triples, permitting total non-anchor loss at most three. Hence no component of size eight or nine can appear; each individual component has loss <=3 and at most floor((3*7+3)/2)=12 pairs.

For each of the 231 residual classes, skip if it has fewer than nineteen triangles. Otherwise generate every connected family of up to seven triangles by extensions of connected prefixes, deduplicating sets. Discard a prefix with more than twelve shadow pairs (shadows only grow); extend every other prefix even if it is not yet cheap or has large loss. At each size keep every family with boundary <174, loss <=3 and no dense anchor in its shadow. For a fixed mask keep the largest retained size w(M), since replacement by that family cannot affect any other component. The search is exact: any normalized egg-free family under consideration uses only these masks.

For remaining pair mask R and target t, a residual packing is feasible if t<=0, impossible if 2|R|<3t. Otherwise choose any pair e in R: either it is unused, recurse on (R-{e},t), or it occurs in exactly one selected component M subset R, recurse on (R-M,t-w(M)). Skip branches violating the same pair bound; the proof of that bound is the nonnegative loss of each retained component. Choose e with the fewest eligible masks to accelerate. Memoizing a failure at target t also excludes larger targets for the same R. This exhaustive recurrence returned infeasible in all 92 residual classes containing at least nineteen triangles (the other 139 are excluded immediately).

Thus no egg-free family has 47 or more triples; the 46-triple witness attains the maximum. All safe eggs have hitting number 220-46=174 and egg-cut number >=174. Together with sn<=scw and the displayed star, this proves both exact values. The finite parts are exact integer certificates, not solver status or floating-point evidence.

Replay: compile with g++ -O3 -std=c++17 j123-threshold-agent40.cpp -o j123 and run ./j123 (assertions enabled). Local execution passed the small-shadow census, the explicit witness, all seven residual levels, the h=5 connectivity check, and all 92 h=4 residual exclusions.

## 11. Starification for all rank-three Johnson graphs through n=20

**Theorem.** sn(J(n,3))=scw(J(n,3)) for every 6<=n<=20. The numerical proofs above already establish this for n<=12; the following general cut-gap argument also covers n=12..20 without determining the numerical values.

### A starification criterion

Let G be a connected simple d-regular graph on N vertices, with sn(G)>=floor(d/2)+1. Suppose R is an integer upper bound for sn(G) and every cut with smaller side of size at least floor(d/2)+2 has boundary >R. Set r=sn(G)+1 and define bad sides and safe eggs as in Section 10, now using this r. The safe scramble has egg-cut number >=r and therefore hitting number <r (otherwise the definition of sn would be contradicted). Choose a hitting set H with size at most sn(G). Each component C of G-H is contained in a bad side U, since otherwise C would itself be a safe egg. The assumption implies |U|<=floor(d/2)+1. On subsets up to that size, boundary is nondecreasing along inclusion, because adding v changes it by d-2|N(v) intersect S|>=0. Hence cut(C)<=cut(U)<=sn(G), and |C|<=sn(G). Make H the central bag of a star tree-cut decomposition and each component C a leaf bag. All node adhesions are zero (there are no intercomponent edges), link widths are cut(C), and bag sizes are at most sn(G). Therefore scw(G)<=sn(G), proving equality by the general opposite inequality. No assumption that the hitting set was an optimal star center is used.

For J(n,3) with n>=6, sn>=d=3(n-3): the singleton scramble has hitting number N and edge-cut number at least d. For smaller sides of size one or two the elementary boundary bounds give this. For sizes 3<=s<=N/2 the spectral bound ns(1-s/N)>=3n(1-3/N)>=3(n-3) since N>=n.

### An integer upper envelope for induced edges

Let E(s,c) bound the number of induced edges in any family of s triples whose Johnson adjacency graph has clique number at most c. Define E(0,c)=E(s,1)=0. For c>s put E(s,c)=E(s,c-1). For 2<=c<=s, set

    B(s,c)=min(T(s,c), floor(3(c-1)s/2)),
    B(s,c)=min(B(s,c), C(c,2)+2(s-c)+E(s-c,c)) when c>=4,
    E(s,c)=max(E(s,c-1), B(s,c)).

Here T(s,c) is the edge count of the balanced complete c-partite graph on s vertices. Explicitly, with s=ac+b and 0<=b<c,

    T(s,c) = (s^2 - (c-b)a^2 - b(a+1)^2)/2.

Turán gives the first term for clique number c; each triple has three pairs and at most c-1 other vertices on each pair, giving the second term. If the actual maximum clique has size c>=4, Section 10 proves that an outside vertex has at most two neighbors in it. Removing it leaves a family with clique number at most c, giving the third term. If the clique number is smaller than c, use E(s,c-1). Induction in s then c establishes the bound for all s,c. Every clique in J(n,3) has size at most n-2 for n>=6, so we can take c=n-2.

Therefore for all smaller sides of size s the integer lower bound on boundary is

    D_n(s) = max(d*s-2 E(s,n-2), ceil(n*s*(N-s)/N)).

For s>=ceil(2N/n), the spectral bound alone is >=N. The small finite table of the remaining minima (from floor(d/2)+2 through min(floor(N/2),ceil(2N/n))) is reproduced by [the exact integer checker](../sims/j3-starification-agent40.py):

| n | N | d | first size | last size | minimum D_n(s) | R |
|---:|---:|---:|---:|---:|---:|---:|
| 12 | 220 | 27 | 15 | 37 | 275 | 219 |
| 13 | 286 | 30 | 17 | 44 | 346 | 285 |
| 14 | 364 | 33 | 18 | 52 | 408 | 363 |
| 15 | 455 | 36 | 20 | 61 | 494 | 454 |
| 16 | 560 | 39 | 21 | 70 | 567 | 559 |
| 17 | 680 | 42 | 23 | 80 | 668 | 628 |
| 18 | 816 | 45 | 24 | 91 | 752 | 687 |
| 19 | 969 | 48 | 26 | 102 | 868 | 816 |
| 20 | 1140 | 51 | 27 | 114 | 963 | 960 |

For n=12..16 take R=N-1, using the star with one singleton leaf. For n=17 take the 13 four-point lines of the projective plane PG(2,3) on thirteen of the points, and use all four triples of each line as a leaf. They have disjoint pair shadows, leaf boundary at most 4d, and total 52 vertices, so R=N-52=628 works. For n=18..20 use an n-point subset of the 21-point projective plane PG(2,4), which has 21 lines of size five and every pair in a unique line. The total number of line-contained triples is 210. Averaging over all n-point subsets gives 210*C(n,3)/C(21,3)=(3/19)N retained triples; thus some subset retains at least ceil(3N/19). Group its triples by their unique line. Distinct leaf bags have disjoint pair shadows, each has at most ten vertices and boundary at most 10d. Since 10d<=N-ceil(3N/19), the corresponding star proves sn<=scw<=R=N-ceil(3N/19). The standard projective planes used here exist over the fields of orders three and four; their point and line counts follow from one- and two-dimensional subspaces of a three-dimensional vector space.

In every row min(N,minimum D_n)>R. Thus all cuts outside the small-side regime meet the criterion, proving sn=scw for n=12..20, with optimal star decompositions. This is a finite-range equality theorem, not an assertion of all-n equality; the present criterion may cease to apply when larger cheap sides exist. The table uses only small integer recurrences, not graph enumeration.

## Spectral reference

The Johnson-graph eigenvalue formula used in both cut estimates is standard. One accessible reference stating it explicitly is B. F. Chen, E. Ghorbani and K. B. Wong, “Cyclic decomposition of k-permutations and eigenvalues of the arrangement graphs,” *Electronic Journal of Combinatorics* 20(4) (2013), #P22, Lemma 12 ([article PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v20i4p22/pdf)); that lemma cites A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer (2012), p. 179.

## Verification and scope

The accompanying Python checker `sims/j63-scramble-exact-agent40.py` reconstructs J(6,3), verifies its degree and the two displayed configurations, and exhaustively checks the exact edge-cut minima for all vertex subsets of sizes 2 through 10. The additional C++17 checker `sims/j73-dissociation-agent40.cpp` enumerates all \({35\choose8}=23,535,820\) eight-vertex subsets of J(7,3) and confirms that none induces maximum degree at most one; this is a reproducibility check for the analytic dissociation-number lemma, not a substitute for its proof.

These are seven finite numerical scramble and screewidth instances, the equality of the two invariants throughout 6<=n<=20, and two finite gonality instances. They do not determine sn(J(n,3)) for general n, nor any general fixed-rank formula. Targeted public-web searches on 30 November and 1 December 2026, including separate J(10,3), J(11,3), J(12,3) and rank-three screewidth queries, did not surface prior exact values for these scramble numbers or the wider equality range. This limited search is not a comprehensive novelty review. Keep these as candidate partial results until independent mathematical review and a broader literature comparison are completed.
