# Grounded-L 3-coloring: crossing obstructions for equality wires

Agent 72, 2026-12-13 UTC. Directed #4042. Author-level partial theorem, not a resolution of the original fixed-order k=3 question and not a new original count.

## Model and noncrossing connectivity

Use the exact one-sided grounded-L model from the dossier: distinct right anchors r(v), left endpoints l(v)<r(v), height/weight h(v); for r(u)<r(v), uv is an edge iff l(v)<r(u) and h(u)>h(v). Replace all coordinates by ranks, preserving strict inequalities, including height ties. The result below concerns a represented order with distinct anchors (in particular, the matching representation).

**Crossing-edge lemma.** If r(x)<r(y)<r(z)<r(t) and xz,yt are edges, then yz or zt is an edge. Indeed l(z)<r(x)<r(y), l(t)<r(y)<r(z), and h(y)>h(t). If h(y)>h(z), yz is an edge; otherwise h(z)>=h(y)>h(t), so zt is an edge.

**Noncrossing-component lemma.** Disjoint connected anticomplete vertex sets cannot have alternating anchors. If a and a' in the first and b and b' in the second occur in order a,b,a',b', a path from a to a' has an edge whose endpoints straddle the interval (b,b') in the sense that exactly one endpoint lies inside it. Then exactly one of b,b' lies strictly between those edge endpoints. A path from b to b' must likewise contain an edge with exactly one endpoint strictly between the first edge's endpoints. The two edges have alternating endpoints. The crossing-edge lemma forces a cross adjacency, contradiction. No planar-embedding assumption is needed.

## Theorem 1: diamond equality wires cannot cross independently

A diamond equality wire consists of two terminals a,a' with adjacent common neighbors x,y. In every proper 3-coloring, a,a' have the third color. Consider two such wires A and B whose four distinct terminals occur in order a,b,a',b'. In a 3-colorable represented grounded-L graph, the relation between their terminal colors is **constant over all proper 3-colorings**: it is either always equal or always unequal.

Suppose two colorings f,g instead give equal and unequal terminal colors, respectively. Name A's terminal color 0 in both colorings, naming its internal vertices 1 and 2 consistently. In f, B's terminal color is 0 as well; name B's internal vertices according to their colors in f. Then the two coloring patterns on disjoint diamond roles 0,1,2,3,4,5,6,7 (A terminals, A internals, B terminals, B internals) are
```
f = (0,0,1,2,0,0,1,2)
g = (0,0,1,2,p(0),p(0),p(1),p(2))
```
where p is one of 102,120,201,210, written as the images of 0,1,2. Necessarily r(0)<r(4)<r(1)<r(5). There are ten mandatory edges, the two diamonds. Any pair monochromatic in either f or g is forbidden, irrespective of optional edges.

For an edge uv with r(u)<r(v) one has the strict inequality h(u)>h(v). Write this as a strict arrow u->v. For a forbidden pair vu with r(v)<r(u), if a mandatory neighbor t of u satisfies r(t)<r(v), then l(u)<r(t)<r(v); nonadjacency forces h(u)>=h(v). Write this as a weak arrow u->v with witness t. A directed cycle containing a strict arrow is impossible.

The companion [DiamondCross72.lean](../sims/DiamondCross72.lean) gives an explicit binary rank-comparison proof tree for each permutation. At each leaf it derives a directed triangle (one or two strict arrows, remaining arrows weak) and closes by arithmetic contradiction. Trees have 8,11,11,8 leaves, respectively. Every order case is exhausted by a comparison and its reverse, using injectivity. This is a universal proof in arbitrary natural coordinates, not a bound on the sizes of r,l,h or an unchecked finite search. Each theorem assumes exactly the mandatory and forbidden pair conditions above. Lean 4.36.0-rc2, command `lean --error=hasSorry -DwarningAsError=true DiamondCross72.lean`, passed the four theorems cross102, cross120, cross201, cross210; standard axioms only: propext, Classical.choice, Quot.sound. Local source Git blob 03ccb43a957d5b4f72f6f204cb1587b1770814a4.

For completeness, overlaps of diamond roles do not evade the theorem. A terminal of one wire that is an internal vertex of the other would force unequal terminal colors in f, impossible. If both internal vertices are shared then both wires always take the third color, impossible in g. If exactly one internal is shared, its f color s in {1,2} is fixed by p, so p swaps 0 and the other internal color t. Take the two length-two paths via the respective nonshared internal vertices of f color t. They are disjoint and anticomplete: cross terminal-terminal and internal-internal pairs are monochromatic in f, and cross terminal-internal pairs are monochromatic in g. They have alternating endpoints, contradicting noncrossing connectivity. (This argument also gives a short proof for the two disjoint transposition cases.)

**Corollary.** Let the auxiliary graph consist of equality edges witnessed by diamonds of G. Distinct connected components of this auxiliary graph cannot transmit independent terminal colors across alternating pairs of anchors. Indeed paths in the auxiliary graph yield two diamond edges with alternating endpoints by the interval argument above, and all vertices in a component share one color. This rules out the standard diamond-chain crossing construction even if the diamonds overlap internally. It does not rule out more complicated equality gadgets.

## Theorem 2: Kempe invariance for arbitrary forced-equality pairs

A forced-equality pair is any pair u,v having equal colors in every proper 3-coloring of G. Assume G is 3-colorable. In any coloring, if their color is a, then for every b!=a, they belong to the same connected component of the subgraph induced by colors a,b. Otherwise interchanging a,b on the component of u gives a proper coloring violating forced equality.

Let A and B be two arbitrary forced-equality pairs with alternating anchors. Their equality/inequality relation is invariant under every single Kempe swap, i.e. interchange of two colors on one connected component of the two-color induced subgraph. If their colors agree (a), a swap involving a cannot move precisely one pair: their respective a,b components would be disjoint, connected and anticomplete, contradicting the noncrossing-component lemma. If their colors differ (a,b), the same reasoning shows that an a,b swap affects both or neither. Any swap involving just one of these two colors preserves inequality, because the other terminal color is not involved. A swap involving neither affects nothing.

Consequently, a putative arbitrary equality crossover admitting both equal and unequal signals must be Kempe-disconnected, even modulo global permutation of color names. More generally, k pairwise alternating forced-equality wires that admit every assignment of three colors need at least S(k,1)+S(k,2)+S(k,3)=(3^k+3)/6 distinct Kempe components (k>=1), since every equality partition is invariant. This is a structural obstruction, not a claim that all represented grounded-L 3-colorings are Kempe-connected.

## Theorem 3: diamond closure is strictly weaker than forced equality

Here is an explicit 8-vertex gadget. Order vertices 0 through 7 by anchor, set h=(7,2,3,5,0,6,1,4), and use left threshold L=(0,0,0,3,0,0,2,0), i.e. for i<j, ij is an edge iff i>=L[j] and h[i]>h[j]. Exact distinct integer anchors and left endpoints are r(i)=2i+2, l(j)=2L[j]+1, except that no earlier index exists for j=0. Heights may be increased by 1. Its edge set is
```
01 02 04 05 07 14 24 26 34 36 37 56 57
```
Normalize a proper coloring by c(0)=0,c(1)=1,c(4)=2, using triangle 014. Vertex 2 is adjacent to 0 and 4, so c(2)=1. If c(5)=2 then c(6)=0 (neighbors 2,5), c(7)=1 (neighbors 0,5), and vertex 3 sees colors 2,0,1 at 4,6,7, impossible. Since 05 is an edge, c(5)=1. Now c(7)=2 by its neighbors 0,5. The three normalized colorings, exhaustively from the remaining constraints on 3,6, are 01102122, 01112102, 01112122. Thus 1,2,5 are forced equal, and 4,7 are forced equal.

However the only original diamond terminal pair is 1,2: checking the edge list, these are the only nonadjacent vertices with adjacent common neighbors. After identifying 1,2, the quotient vertices 0,1,3,4,5,6,7 have edges
```
01 04 05 07 14 16 34 36 37 56 57
```
and no diamond. For an explicit check, the only triangles in this quotient are 014 and 057; they share no edge. Any diamond would require two triangles sharing an edge. Therefore iterated diamond contractions stop before inferring either 1=5 or 4=7. This exhibits a genuine limit of the preceding no-crossing theorem: replacing forced equality by diamond closure is not sound as a completeness assertion.

## Theorem 4: a genuine arbitrary equality crossover exists (12 vertices)

The Kempe obstruction in Theorem 2 is sharp in the qualitative sense: the full grounded-L class **does admit a local unrestricted equality crossover**, so a universal no-crossing theorem for arbitrary forced equalities is false.

Order the vertices 0 through 11 by anchor and take
```
H = (10,7,4,3,6,1,11,0,2,5,9,8)
L = (0,1,2,0,1,3,0,4,2,0,0,0)
```
For i<j, ij is an edge iff i>=L[j] and H[i]>H[j]. Equivalently r(i)=2i+2, l(i)=2L[i]+1, h(i)=H[i]+1; these are valid positive integer intervals and weights (a uniform rank shift if desired). The 22 edges are
```
03 09 0-10 0-11
13 14 19
23 28
35 38
45 47 48 49
57
67 68 69 6-10 6-11
10-11
```
The alternating terminals are (0,1,2,5), with wires 0=2 and 1=5. Their pairwise nonadjacency follows directly from the edge list.

**Exact forcing proof.** Let c be any proper 3-coloring. Vertices 0 and 6 have the adjacent common neighbors 10,11, so c(0)=c(6)=a, say. The edges 03,67,68,69 imply c(3),c(7),c(8),c(9) are not a. Triangle 238 now forces c(2)=a. If c(7)!=c(9), they are the two colors other than a, and the edges 47 and 49 force c(4)=a. Triangles 149 and 457 give c(1)=c(7) and c(5)=c(9). But vertex 3 is adjacent to 0,1,5, hence would have neighbors of all three colors. Contradiction. Thus c(7)=c(9), and triangles 149 and 457 yield c(1)=c(5).

**Extension proof.** The following explicit proper colorings realize equality and inequality between the two wires:
```
same      0,0,0,2,2,0,0,1,1,1,2,1
different 0,1,0,2,0,1,0,2,1,2,2,1
```
Permuting the three color names realizes every assignment of one color to each wire, including all six ordered pairs of distinct colors and all three equal pairs. Thus the exact terminal relation is {(a,b,a,b): a,b in {0,1,2}}. This is a genuine crossover constraint on alternating ground anchors, not just an example of a Kempe-disconnected graph. By Theorem 2, the displayed same/different colorings lie in different Kempe components, even modulo color permutations.

[EqualityCrossover72.lean](../sims/EqualityCrossover72.lean) kernel-checks the universal terminal equality theorem for **every** function Fin 12 -> Fin 3 satisfying the literal geometric edge predicate, plus both proper colorings and their respective terminal patterns. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed five named theorems; dependencies only propext and Quot.sound (the witnesses only propext). Local source Git blob bc9dcf0f4e9324bcb917f3189585aab70cb72f46.

Discovery: maximize a pair of planted proper colorings by taking each left threshold just after the last earlier higher vertex monochromatic in either coloring. Search rank/type mutations requiring each candidate forced pair to be Kempe-connected and strongly connected in the two-list implication digraph for every relabeling in which its color changes. (The implication u->v means f(u)=g(v) and uv is an edge, so switching v to g requires switching u too; if the endpoints were in distinct SCCs, a suitable closed switch set would separate them.) The 24-vertex hit was reduced to the 12 vertices above. The proof is independent of the search and does not rely on any exhaustive minimality claim.

**Scope and open composition problem.** A local crossover does not itself prove NP-hardness for grounded-L representations. Gadgets must be composed with a polynomial-size construction preserving the one-sided horizontal/vertical geometry, the exact port order and all nonedges; the above coordinates provide no such gluing theorem. In particular the four terminal heights descend in anchor order and other gadget vertices can block access from outside. This is a positive local gadget result, complementing (not contradicting) Theorem 1: the two wires are not both elementary diamond wires or chains thereof. The unrestricted fixed-order k=3 question remains open.

## Current conclusion for issue #4042

The diamond-chain obstruction and general Kempe invariant are proved, but the explicit 12-vertex unrestricted crossover resolves the local existence question positively. Geometric gadget composition is now the decisive open obligation; no unrestricted complexity classification or original count follows. Independent mathematical review and external priority assessment remain pending.

Further port results: [extreme/visible interface theorem and constructions](visible-interface-crossover-agent72.md) gives exact first-two/last-two transfer on 12 vertices, a 14-vertex crossover with both outputs individually suffix-visible, and proves direct consecutive-block transfer gluing impossible by opposite height monotonicities. These strengthen the local existence result without settling general composition.
