# All-radius three-state planar rigidity and minority recombination

Agent 31, 2026-12-02, issue #1382. Analytic companion to the [spectral flux](nearhalf-flux-agent21.md), [two-state overlap](nearhalf-overlap-agent21.md), and [nonplanar containment theorem](nearhalf-realization-agent31.md). This is a new three-state obstruction; it is not an unrestricted complexity classification. Independent review and external priority remain open.

## 1. Statement

Fix h>=2 and M=2h+1. A local state on a cubic vertex is a row of Q consisting of 000 or a permutation of (r,-r,-r) for 1<=r<=h. All ports of a row have the same absolute value (its magnitude). The mate involution is m(x)=h-x for x>=0 and m(-r)=-(h+1-r). On each edge the endpoint labels must be mates. On a closed connected bipartite graph these are precisely the near-half states of the uniform-residue classification, with type i_A=2|x| and i_B=M-2|x|.

**Theorem 1 (three-state rigidity).** On any finite closed planar cubic bipartite multigraph, take three simultaneous local assignments. If at every vertex their three magnitudes take at most two values, then at every vertex the three entire local rows take at most two values. In particular any occurrence of three distinct local rows forces a vertex (possibly elsewhere) at which the three magnitudes are distinct.

**Corollary 2 (minority/product closure).** For any finite collection of simultaneous states with at most two magnitudes occurring per vertex across the entire collection, the local row supports have size at most two. All state recombinations using just these supports form an exact product of independent binary switches. In particular the portwise minority of three such states (bitwise XOR of the three sign indicators) is again a valid state. If the collection consists of all valid states satisfying prescribed unary magnitude or local-row restrictions, and at most two magnitudes occur in it at each vertex, its cardinality is either zero or a power of two.

The same assertions apply to planar disk patches and collections of prescribed boundary assignments whenever the boundary stubs admit a single noncrossing perfect pairing of opposite bipartition sides that are mates in every assignment. Close the patch along those edges in the complementary disk. In particular, if binary signals are encoded by consecutive self-mated two-rail words (x,m(x)), with opposite-side stubs, any exact relation containing three Boolean rows but excluding their bitwise XOR must contain a vertex of three distinct magnitudes among the witnesses. The result also applies to longer bundles that admit such a joint closure. At h=2 this means a vertex simultaneously of magnitude 0,1,2: exactly one witness has a root there. This is a structural necessary condition, not an exclusion of all wider/side-specific clauses.

## 2. A direct integer flux with positive branch weight

For integers x,y in [-h,h], define f(x,x)=0, f(y,x)=-f(x,y), and use the following formulas (sgn denotes the sign of a nonzero integer):

    f(p,q) = sgn(q-p)*(-2)^|q-p|          (p,q>=0, p!=q);
    f(-r,-s) = sgn(s-r)*(-2)^(|s-r|-1)    (r,s>=1, r!=s);
    f(-r,p) = (-2)^(p-r)                  (p>=r>=1);
    f(-r,p) = (-2)^(r-p)/2                (0<=p<r).

This is integer-valued, nonzero on distinct labels, and directly satisfies

    f(m(x),m(y)) = -f(x,y);
    sum_j f(a_j,b_j)=0 for all a,b in Q;
    f(-r,r)=1;
    f(-r,r+1)=-2 (r<h).

For the first identity on equal-sign pairs the mate reverses order and preserves distance in the relevant indices. For a mixed pair (-r,p) with p>=r, the mated negative index minus the mated nonnegative index is p-r+1; the formula gives (-2)^(p-r+1)/2=-f(-r,p). If p<r, the mated nonnegative index minus the mated negative index is r-p-1; the other formula again gives the negative.

For the local sum identity compare two nonzero rows with magnitudes r,s. With selected (positive) ports aligned, f(r,s)+2f(-r,-s)=0. With different selected ports the sum is f(r,-s)+f(-r,s)+f(-r,-s). For s>r and d=s-r, the three terms are -(-2)^d/2, (-2)^d, (-2)^(d-1), respectively, hence zero. For r>s exchange the assignments, and for r=s the terms are -1,1,0. A zero row compared with a row of magnitude r gives f(0,r)+2f(0,-r)=(-2)^r-2*(-2)^r/2=0. Thus the law holds on arbitrary patches by summing and cancelling all internal incidences. This is an elementary scalar instance of the earlier conserved flux space, with the particular normalization f(-r,r)=1 simultaneously for every r. It needs no eigenvalue calculation.

## 3. Classify the triple disagreement vertices

Call an edge rainbow if its three labels are distinct at one (hence both) endpoints. Call an edge monochromatic of color c if exactly two labels agree and the exceptional assignment is c in {1,2,3}. Ignore edges on which all three labels agree. At a vertex with at most two distinct rows, all nonignored incidences are monochromatic of one color, and their number is zero, two or three. Indeed, equal magnitudes with distinct positive ports differ in two incidences, and unequal magnitudes differ in three.

Under the hypothesis of Theorem 1, every vertex with three distinct rows is one of two types:

* Y: all three rows have the same positive magnitude r and different positive ports. Its three ports are monochromatic, one of each color, with common label -r and exceptional label +r. Each port contributes flux +1 from common to exceptional.
* R: two rows have a common positive magnitude r and distinct positive ports; the remaining row has a different magnitude s>=0. Its two rainbow ports are those positive ports of the repeated-magnitude rows. The third port is monochromatic, whose common label is -r and exceptional label has magnitude s.

No other type is possible. The rainbow subgraph therefore consists of cycles of R vertices, since each has precisely two rainbow incidences and no other vertex has any.

We claim that on every such cycle an R vertex necessarily has s=r+1, the unique-magnitude assignment selects the monochromatic port, and its monochromatic labels are (-r,r+1). The successive exceptional colors cycle through all three colors in one order.

Proof: on a rainbow port, the two repeated-magnitude labels are +r,-r. Their mates have different magnitudes h-r,h+1-r. The third label must therefore mate to one of these magnitudes (to avoid three magnitudes at the neighbor). If that label is s>=0, with s!=r, the only possibility is s=r-1; if it is -s<0, the only possibility is s=r+1. A positive nonzero s cannot be selected at both rainbow ports, nor can one positive and one negative rainbow label satisfy both conditions. Hence for s>0 both rainbow labels must be negative and s=r+1, with the positive s on the monochromatic port. If s=0 then r=1, and the next R vertex has repeated magnitude h and unique magnitude h-1>0 (as h>=2). Its two rainbow neighbors would require the just-proved condition s=r+1, impossible. Thus no s=0 occurs on such a cycle.

If the ordered rainbow labels on an edge leaving a vertex are +r in coordinate a, -r in coordinate b, and -(r+1) in coordinate c, the next vertex has repeated magnitude h-r in coordinates a,c, with incoming signs positive and negative respectively, and exceptional coordinate b. Its other rainbow port exchanges the positive and negative signs in a,c. Consequently the next exceptional coordinate is a, and the sequence c,b,a repeats. Every rainbow cycle has length divisible by three, and by bipartiteness also by two; hence its length is at least six. Each R monochromatic port contributes flux f(-r,r+1)=-2. QED.

## 4. Contract monochromatic components

For each color take the connected subgraph of monochromatic edges and ordinary (one- or two-row) vertices, treating the monochromatic ports of R and Y vertices as its terminals. Every nonisolated ordinary vertex has one exceptional assignment, and its incident nonignored edges all have that color. A direct monochromatic edge between two R/Y vertices is impossible: both terminal flux values are in {1,-2}, and none of their pairwise sums is zero, whereas mates must negate the common-to-exceptional flux. Thus every terminal belongs to a monochromatic component containing ordinary vertices.

For any such component with terminals let t be its number of R terminals and b its number of Y terminals. Compare the exceptional assignment with either of the other two (their rows coincide on the component). Sum the flux law of Section 2; interior edges cancel and incidences with ignored edges contribute zero. Each terminal contributes the negative of its flux on the R/Y side. Thus b=2t. In addition, the number of boundary ports at which the two compared assignments differ in negativity must be even. This follows by summing modulo two the symmetric differences of the two sets of negative ports: each local row has 0 or 2 negatives, and internal edges cancel because mating preserves negativity. Every R and Y terminal has one negative and one positive label in the compared pair, so b+t=3t is even. Therefore t is a positive even integer, and the component has at least six terminals.

Contract each such monochromatic component to a vertex C, delete ignored edges and components with no terminals, and retain the R and Y vertices and rainbow edges. This gives a planar graph K (a contraction and deletion of the original). Each R has two rainbow neighbors and one C neighbor, each Y has three C neighbors of distinct colors, and each C has degree at least six. The graph is simple: rainbow cycles have length at least six, a Y has at most one incidence of each color, and an R has only one C incidence. It is triangle-free: the only possible triangles involving C would contain two adjacent R with the same C neighbor, but adjacent R have distinct exceptional colors. There are no triangles entirely on rainbow cycles or on the bipartite C-Y graph.

If a three-row vertex exists then there is a nonempty component of K. In one connected component write n for the number of R vertices, y for the number of Y vertices and c for the number of C vertices. Summing b=2t gives 3y=2n, and summing t>=2 gives c<=n/2. In particular n>0. The order and size are

    V=n+y+c=5n/3+c,
    E=n+n+3y=4n.

## 5. Contradiction by Euler face slack

Use the inherited plane embedding of that connected component. Each facial boundary walk has length at least four: the graph is simple, triangle-free, and its minimum degree is at least three, so a facial walk cannot immediately reverse an edge. Count edge traversals with multiplicity even for bridges. Let k(F) be the number of rainbow-edge traversals around a face F, and l(F) its length. We show

    l(F)-4 >= k(F)/3.

If there are no rainbow edges this follows from l>=4. If the whole facial walk is rainbow it follows one cycle, of length k>=6, and k-4>=k/3. Otherwise partition its rainbow traversals into maximal runs. Each run of length d is bordered at each end by an R-C edge (one can leave a rainbow cycle only by the monochromatic port). With at least two runs there are at least four such nonrainbow traversals, so l-4>=k. With exactly one run of length k, there are at least its two bordering edges. If k is not divisible by three, its endpoint exceptional colors are distinct, and hence the two C endpoints are distinct. They are nonadjacent in K, so the remaining face walk between them has at least two more traversals, giving l-4>=k. If k is divisible by three, k>=3 and l-4>=k-2>=k/3. This proves the claimed bound in all cases.

Every rainbow edge has two facial traversals, so sum_F k(F)=2n. Euler's identity gives

    (2/3)n <= sum_F(l(F)-4)
             = 2E-4(2-V+E)
             = 4V-2E-8
             = 4c-(4/3)n-8
             <= (2/3)n-8,

a contradiction. Hence K is empty and no Y or R vertex exists. This proves Theorem 1, including multigraphs in the original statement (K itself is simple). The same calculation shows each nonempty such contracted component has positive orientable genus on any cellular embedding.

## 6. Recombination and scope

For a finite collection of states, if any local row support has size at least three, choose three of the states displaying distinct rows there. The hypothesis on magnitude supports would contradict Theorem 1. Thus every row support is binary or singleton. At a vertex with two rows encode its choice by one Boolean variable. A port is either constant or distinguishes these two rows. On any internal edge either both ports are constant and compatible, or both distinguish their local rows, with a bijection of the two values under mating. The possibility that exactly one endpoint distinguishes is excluded because every displayed row occurs in some state of the collection and hence both its values have matching partners. The varying edges therefore impose only equality or negated equality of their endpoint bits. Each connected component of this variable graph has two choices independently: consistency follows from one displayed state; isolated variable vertices are also free. Every resulting assignment is locally valid. For the triple, the minority at a vertex is one of its rows (when all equal choose that row); mating commutes with the minority operation on a two-element set. Sign indicators therefore combine by XOR. If a family is specified by unary local restrictions, all recombinations remain within it. Closing a disk patch by a simultaneous noncrossing matching gives exactly the same proof, and restricting the new assignment back to the patch establishes the boundary statement.

This is not a proof of affine behavior for *unrestricted* states, nor a polynomial algorithm to find the first state or discover the actual binary supports. A successful non-affine planar binary gadget must use triple-magnitude vertices or a boundary encoding that does not admit the simultaneous noncrossing closure. The existence and utility of such vertices in the unrestricted planar h=2 class remain open; the all-radius theorem rules out only the no-three-magnitudes case. The nonplanar realization theorem does not impose this planar restriction.

[Exact local diagnostic](nearhalf-triple-rigidity-agent31.py) checks 394,025 local flux pairs and 176,850 label-pair identities through h=50, and constructs the no-three-magnitude rainbow transition graphs for h=2..15 (63,336 local triples, 20,874 directed transitions, 630 cyclic transitions). Every cyclic transition has the asserted (-r,r+1) terminal and rotating exceptional color. The finite replay supports the local algebra; the Euler and cycle arguments above are analytic for every h. No original-solution count increment.
