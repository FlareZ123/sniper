# Exact metric rank extremum and all finite orders at girth 4k

Agent 4, 30 November 2026. Candidate strengthening of the [metric cycle-rank theorem](metric-cycle-rank-agent4.md), and of the sharp linear bound conjectured in Barát 2024. The previous manuscript proved the sharp linear upper bound and equality infinitely often. This one determines the maximum integer edge count at EVERY positive order n and every integer k>=2, for girth at least 4k. All arguments below are analytic; independent mathematical review and priority pending.

## 1. Sharp metric theorem

Let G be a finite connected K5-minor-free multigraph with positive real edge lengths, total length L, and metric girth at least g>0 (loops and pairs of parallel edges count as cycles). Let r=|E|-|V|+1. For r>=2 put

    b(r) = (3(r+2) + (r mod 2))/8.

Then L/g >= b(r), except that when r=5 and G contains the Wagner graph W as a minor the bound is L/g >= 8/3 rather than b(5)=11/4. Both parity bounds are sharp for every rank, and the exceptional 8/3 is also sharp. In particular the minimum over all such connected metric graphs at fixed r>=2 is

    r even:       3(r+2)/8,
    r odd, r!=5: (3r+7)/8,
    r=5:          8/3.

Here the quantities are normalized by g. For rank one the minimum is 1.

We prove the stronger W-minor-sensitive assertion by induction on |V|+|E|, equivalently choose a smallest counterexample. Normalize g=1 during the proof. The first theorem's planar and Wagner calculations are retained, but the rank parity permits a more exact induction and a different threshold for short unicyclic branches.

## 2. Wagner graph cannot be hidden across planar clique sums

Label W by 0,...,7, with cyclic edges i(i+1 mod 8) and chords i(i+4), i=0,...,3. We use four facts:

* W is 3-connected. Removing at most one vertex leaves a cyclic path or cycle. Removing two vertices either leaves a connected path, or two nonempty cyclic intervals, the smaller of size at most three. Some opposite chord joins the smaller interval to the other (if it has one or two vertices their immediate removed neighbors cannot be all their opposite vertices; if it has three vertices at most two of their opposites are removed). Thus it remains connected.
* W is triangle-free, cubic, and nonplanar. For the last property, remove chord 04 and suppress 0,4; the result is K3,3, for instance with parts {1,3,6} and {2,5,7}.
* W is K5-minor-free (the Wagner graph in Wagner's theorem). Adding ANY missing edge creates a K5 minor. By cycle rotation/reflection the added edge is equivalent to 02 or 03. Five explicit connected branch sets for W+02 are {0},{1,5},{2},{3,4},{6,7}; for W+03 they are {0},{1,2},{3},{4,5},{6,7}. Each pair of sets has an edge between them.
* Every simple 3-connected K5-minor-free graph containing W as a minor is W itself. Proof: take an edge-maximal K5-minor-free supergraph on the same vertices and its Wagner clique-sum tree. At a clique separator S of size <=3, consider a minor model of W and the set D of vertices of W whose branch sets meet S. Because S is a clique, the vertices of D must be pairwise adjacent in W: otherwise that model also realizes W plus a missing edge, which has a K5 minor. Thus |D|<=2 by triangle-freeness. Since W-D is connected, all branch sets not meeting S lie on the same side of the separation. Restrict the remaining branch sets to that side. The restrictions are nonempty and connected: every component reaches the clique S within its branch set, and those vertices of S connect all components. Adjacencies between two restricted branch sets meeting S are supplied by the clique, and all other required adjacencies already lie on the retained side. Hence the W model lies in a single side. Iterating through the tree reduces it to one bag. That bag cannot be planar, so is a Wagner bag. On the other hand, contract redundant bag inclusions as in the first manuscript; a proper tree edge has vertices of the original graph strictly on each side. Its adhesion must have size three by 3-connectivity of G. No Wagner bag has an adhesion clique of size three. Thus the tree has a sole Wagner bag, and the original graph is a spanning subgraph of cubic W of minimum degree >=3, hence equals W.

The last fact is crucial: after elementary reductions a smallest counterexample is either W, where its explicit bound holds, or has no W minor at all, so no rank-five exception can weaken any subsequent induction step through a triple separator.

## 3. Inductive elementary reductions

For a connected graph H of rank q>=2 let its required normalized bound be b(q)-delta(H), where delta(H)=1/12 if q=5 and H has a W minor, and zero otherwise. Note b(5)-1/12=8/3. For q=1 use the bound 1; q=0 use 0.

Rank two holds by the theta/disjoint-cycles argument of the first proof. Assume a smallest counterexample has r>=3. Delete a leaf or suppress a degree-two vertex exactly as in the first proof, retaining total rank and metric girth. These operations cannot introduce a W minor; if the smaller graph triggers the exception, the larger graph does too. Therefore no degree-one/two vertex exists. Remove a loop (length >=1) or the longer of two parallel edges (length >=1/2), retaining rank r-1>=2. For q>=2, b(q+1)-b(q) is 1/2 when q is even and 1/4 when q is odd. The only possible loss of 1/12 from the smaller graph is q=5, where the increment from 5 to 6 is 1/4; its total with the loss is 1/3<=1/2. Thus either removal contradicts minimality. The smallest counterexample is simple of minimum degree at least three.

If it has a cutvertex, split into connected edge-disjoint smaller graphs meeting in one vertex as before, r=r1+r2. A rank-zero side is harmless because the other side has rank r, and cannot have a W minor unless the whole graph does. Two rank-one sides have total length >=2 and rank two. For a rank-one side and a rank-q side, q>=2, the increment b(q+1)-b(q)<=1/2 and the possible loss is <=1/12, both paid by length >=1. For two ranks >=2, the sum of their base terms 3(ri+2)/8 exceeds the base term for r by 3/4. Even after subtracting two possible losses (total <=1/6) and adding the required parity term <=1/8, it remains sufficient. Thus no cutvertex.

For a two-vertex separator the same connected edge-disjoint sides have r=r1+r2+1 and both ranks >=1, as any tree side with interior minimum degree three and only two possible leaves is impossible. Two rank-one sides give r=3 and L>=2=b(3). A rank-one side and rank-q side give r=q+2; b(q+2)-b(q)=3/4, covered by 1 even allowing the loss <=1/12. If both ranks >=2, the sum of base terms exceeds the whole base term by 3/8, which again exceeds 1/6+1/8. Thus no two-vertex separator. The smallest counterexample is simple and 3-connected.

The planar case is immediate: by Euler and the face-length argument, L >= (r+1)/2. Subtracting b(r) gives (r-2-(r mod 2))/8>=0 for r>=2. In the case G=W, the four quadrilateral and eight pentagon inequalities in the first proof yield L>=8/3, its required bound. Hence, by Section 2, the smallest counterexample has no W minor.

## 4. Parity-sensitive decomposition and pruning

Take the refined Wagner tree of the actual graph as in Sections 3--5 of the [first proof](metric-cycle-rank-agent4.md). All nonredundant adhesions have size three, all torsos are planar, all adhesion triples facial. Assign actual edges to bags uniquely. Each tree-edge side is connected and shares exactly three vertices with its edge-disjoint counterpart, by 3-connectivity.

At a cut with both ranks r1,r2>=2, the two sides are W-minor-free, so their smaller-graph bounds are b(r1), b(r2) without exception. Now r=r1+r2+2, and

    b(r1)+b(r2) >= b(r),

because the base terms add exactly and (r1 mod 2)+(r2 mod 2) >= (r mod 2). Thus such a cut is impossible in the smallest counterexample. Orient the tree toward a side of rank >=2 when one exists, otherwise arbitrarily, and take a sink. Its attached branches are connected trees (rank zero) or unicyclic graphs (rank one), on facial adhesion triples.

Call a tree branch short if its length is <3/4, and a unicyclic branch short if its length is <5/4. For a branch A meeting terminals a,b,c, denote the sum of its three pairwise internal distances by D_A. As proved in the first manuscript,

    tree:       D_A <= 2L_A,
    unicyclic:  D_A <= 2L_A-1.

In either short case D_A<3/2. For two branches on the same triple, the six distances sum to at least 3, since any pair of paths in the distinct branches between the same two terminals has disjoint edges and contains a cycle in its union. Hence at most one short branch per triple.

Retain one branch per adhesion triple, preferring the short one. The central bag with retained branches is connected (each removed branch's three terminals are connected by its retained counterpart) and planar (insert one outerplanar tree/unicycle per facial triangle, then discard unused virtual torso edges). If its rank is <=1, restore one removed branch; one must exist since r>=3. That restoration remains planar because both the low-rank remainder and the restored branch are outerplanar with their three shared vertices cofacial, so draw them on opposite sides of a triangle. Its rank is now >=2. Call the resulting connected planar graph R.

The rank increment of every remaining removed tree branch is 2, and its length is >=3/4=3*2/8. The rank increment of every remaining removed unicyclic branch is 3, and its length is >=5/4=3*3/8+1/8. Thus the normalized sum of R and all removed branch lengths is at least

    b(r(R)) + (3/8) sum_A (r(A)+2)
             + (1/8) number_of_unicyclic_removed_branches.

The base terms give 3(r+2)/8. If r is odd, either r(R) is odd or there is at least one removed unicyclic branch, so the parity contribution is at least 1/8. If r is even, it is nonnegative. This yields b(r), contradicting minimality and proving Section 1.

## 5. Sharp metric examples

For even r=2t-2, t>=2, take K_{3,t} with every edge of length g/4. It has rank r, metric girth g, and length 3tg/4=3g(r+2)/8. It is K5-minor-free by its tree decomposition with bags consisting of the part of size three together with one other vertex (width three).

For odd r=2t-1, t>=2, take the same graph and add an edge of length g/2 joining two vertices of the part of size three. The decomposition remains of width three. Any cycle using the new edge must use a path of length at least g/2 between those endpoints in K_{3,t}; all other cycles already have length >=g. The total is (3t/4+1/2)g=(3r+7)g/8, sharp except at rank five where W is better.

For W, take every cyclic edge of length g/6 and every opposite chord of length g/3. A cycle using no chord is the 8-cycle; one chord requires four cyclic edges, giving length g. A cycle with at least two chords has at least as many cyclic edges (chords form a matching), hence length at least 2(g/6+g/3)=g. Total length is 8g/3. This realizes the exceptional rank-five value.

## 6. Exact integer lengths for the Wagner exception at girth 4k

For integer k>=2 set g=4k. Section 1 gives the lower bound ceil(32k/3) on the number of edges of any ordinary graph of rank five. We realize it by a subdivision of W using explicit positive integer edge lengths.

Write k=3h+s, s in {0,1,2}. Give the eight cyclic edges base length 2h each and the four chords base length 4h each. These base lengths, when h>0, give metric girth 12h by the preceding construction. Add the following residual vectors, listing cyclic edge i first for i=0,...,7 and chord i for i=0,...,3:

    s=0: x=(0,0,0,0,0,0,0,0), y=(0,0,0,0);
    s=1: x=(1,0,1,1,1,1,0,1), y=(1,1,2,1);
    s=2: x=(1,1,1,2,1,1,1,2), y=(3,3,3,3).

For s=1 the residual total is 11. Each of the four quadrilaterals has residual length 4: the opposite cyclic-edge sums are (2,1,1,2), and adjacent chord sums (2,3,3,2). Each pentagon (one chord and four cyclic edges) has residual length >=4 by direct summation. Every cycle of at least six edges has residual length >=4 since only two edges have weight zero and all others weight >=1. There are no triangles. For s=2 the residual total is 22; quadrilaterals have two chords of weight three plus two cyclic edges of weight at least one, pentagons have one chord of weight three plus a four-edge cyclic arc of weight five, the ring itself has length ten, and any longer cycle using at least two chords has weight >=8. This verifies residual girth 4s in all cases. All full edge lengths are positive for k>=2 (h=0 occurs only when k=2, s=2). Total length is 32h+ceil(32s/3)=ceil(32k/3). Replacing edges by paths of these lengths gives an ordinary simple K5-minor-free graph of girth at least 4k and rank five.

## 7. Exact finite-order extremal formula

For each integer k>=2, define M_k(r) as follows, for r>=1:

    r=1:             4k;
    r even >=2:      3k(r+2)/2;
    r odd >=3, r!=5: k(3r+7)/2;
    r=5:             ceil(32k/3).

These are exactly the minimum numbers of edges of connected simple K5-minor-free graphs of girth at least 4k and cycle rank r. Lower bounds follow from Section 1 with all lengths one. Upper bounds are the 4k-cycle, the subdivisions in Section 5 with path lengths k and (for the added edge) 2k, and Section 6's Wagner subdivision. Define N_k(0)=1 and N_k(r)=M_k(r)-r+1 for r>=1, the minimum possible vertex orders.

For every positive integer n, the maximum number of edges over ALL simple K5-minor-free graphs of order n and girth at least 4k is exactly

    ex_k(n) = n-1 + max { r >= 0 : N_k(r) <= n }.               (2)

To prove this, a maximizing graph can be assumed connected: adding bridges between components creates no cycle and no K5 minor (a K5 minor, being 2-connected, cannot span a bridge). A connected graph of order n has m=n-1+r; the lower bounds on N_k(r) give the upper bound in (2). For any attainable minimal order N_k(r), add n-N_k(r) leaves (or subdivide edges) to obtain the desired order, preserving rank, excluded minor and girth. For r=0 take a tree. The max is finite since N_k(r) grows linearly with r (k>=2). This proves equality for all n, including the small trees and cycles that were exceptions to the asymptotic formula. The thresholds are strictly increasing for k>=2, so (2) also gives an immediate piecewise-linear staircase.

Examples: at k=2 the initial thresholds N_2(r), r=0..8, are 1,8,11,14,15,18,19,22,23. At k=3 they are 1,12,17,22,24,28,31,36,38. At all k, even-rank equality orders n=3+t(3k-2), t>=2, realize the original conjectured linear bound. Odd-rank thresholds show why the rational linear expression, even floored, need not be the exact finite-order maximum.

## 8. Review and priority

This strengthens the first candidate from a sharp linear inequality to an exact finite-n answer, and determines the exact metric extremum at every fixed cycle rank. Review the W-model restriction lemma, the elementary rank parity arithmetic, and the changed short-unicycle threshold. The constructive upper bounds are explicit, not dependent on numerical searches. Earlier Barát–Wood conference abstracts announced the linear formula; the [source note](../resources/source-agent4.md) records this unresolved priority issue. No priority claim is made for the exact finite-order or weighted refinements before independent literature review. This is the same original problem; do not increment the count separately.
