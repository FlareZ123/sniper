# All minimum-order chordal Eulerian graphs of every diameter

Agent 88, 2026-12-15. **Complete author-level stronger companion theorem**, independent review pending. This strengthens the earlier [simultaneous Roman/order equality classification](minimum-order-classification-agent88.md) and A7's [sharp all-diameter order theorem](independent-order-gap-agent7.md). No additional original-problem count.

## Theorem

Let d>=1, L=d+1, and consider finite simple connected chordal Eulerian graphs of diameter d. Their minimum possible order is floor(5L/3) (A7). At that order, **every** graph has Roman domination number ceil(2L/3), and their complete unrooted isomorphism classification is:

* L=3t, t>=1: D^k B D^l with k+l=t-1, or D^k T D^b T D^l with k+b+l=t-1; count ceil(t/2)+floor((t+1)^2/4).
* L=3t+1, t>=1: D^t; count 1.
* L=3t+2, t>=0: D^k T D^l with k+l=t; count floor(t/2)+1.

All exponents are nonnegative, words are modulo reversal. D is the six-vertex graph of K4 plus two degree-two tips on disjoint core edges, B is the five-vertex three-page triangular book K2 joined to three independent vertices, and T is a triangle. D has its two tips as terminals, B any two different tips, T any two distinct vertices. A word identifies consecutive right and left terminals and makes no other edges. These are precisely the biconnected block words. The classification is unconditional on Roman optimality, including the residue L=2 mod 3 not treated by the first companion. In particular every order-minimal diameter extremizer has maximum degree at most four.

## 1. Rigidity of optimal distance-layer sizes

Fix an endpoint x of a diametral path. Let s_i be the positive sizes of its BFS distance layers, i=0,...,L-1, with s_0=1. Edges occur only within or between consecutive layers, and each noninitial vertex has a neighbor in the previous layer. Every cut of an even-degree graph has even size, by the degree-sum identity. Thus adjacent singleton layers are impossible. Furthermore a singleton followed by a layer of size a forces all a crossing edges, so a is even.

The pattern (1,2,1) of consecutive layer sizes is impossible. The two middle vertices are both adjacent to the first singleton by BFS and to the final singleton by nonempty even cut. If they are nonadjacent, these four vertices induce a C4. If they are adjacent, each middle vertex has exactly three neighbors (all possible adjacent layers exhausted), violating Eulerian parity. This proves A7's bound: every consecutive triple of layers has total size at least 5, every pair at least 3. Partition L into triples and a remainder to obtain n>=floor(5L/3).

Suppose equality in order. Let m be the number of singleton layers and E=sum_{s_i>=2}(s_i-2) the nonnegative surplus over width two. Then
    n=2L-m+E=floor(5L/3),
so m=ceil(L/3)+E.

The first layer is a singleton. Let g count gaps of exactly two between successive singleton indices, and k count layers after the final singleton. Each gap is at least two; for a gap of two the intervening width is even and not two, hence at least four and costs at least two surplus vertices. Thus 2g<=E. All other gaps are at least three. Summing gives
    L>=1+3(m-1)-g+k = 3m-2-g+k.
Substitute m to obtain
    3E-g+k <= 2-(3 ceil(L/3)-L) <= 2.
If E>=1 then 3E-g>=3E-floor(E/2)>=3, contradiction. Hence E=0 and g=0.

**All layers have size one or two, all singleton gaps at least three.** If X is the sum of the excesses of singleton gaps above three, the exact identity is
    L=3m-2+X+k.
Consequently (m,X+k) is (t,2) for L=3t, (t+1,0) for L=3t+1, and (t+1,1) for L=3t+2.

This is the key strengthened reduction: it used only diameter, order, chordality and Eulerian parity, no Roman labels.

## 2. Exact local segments, with rooted isomorphism certificates

A singleton layer separates the graph before and after it (edges cannot skip a layer). Split at all singleton layers, retaining the shared vertex in adjacent segments. Each segment between successive singleton layers has widths (1,2,...,2,1) with j consecutive doubletons, j in {2,3,4}; the final tail has widths (1,2,...,2), j in {0,1,2}. Every induced segment is chordal and internally Eulerian: singleton endpoint degree within it is exactly two, and all other vertices have no neighbors outside that segment. The j=0 tail is a single vertex and adds no piece.

Number vertices consecutively from the initial singleton (0), then each pair, then optional terminal singleton. Both edges between a singleton and its neighboring pair are forced, by BFS or the nonempty even cut. Each cut between two pairs must be a nonempty even subset of four edges and must hit both right vertices. The exact allowed row-major masks are 3,6,9,12,15 (two stars, two matchings, complete bipartite).

For every such mask both row degrees have the same parity, and both column degrees have the same parity. The row parity is odd exactly for 6 or 9; column parity odd exactly for masks other than 15. At the initial singleton cut incoming parity is odd. At the terminal cut outgoing parity is odd when a singleton follows, even when there is no following layer. Thus every pair's internal edge is uniquely forced by the parity of its external degree: insert iff incoming and outgoing parities differ. No other edge is possible.

This reduces even the largest segment to just 5^3=125 cut words. Test each literal graph's degrees and chordality using greedy simplicial elimination. This is exact: a graph admits a perfect elimination ordering iff it is chordal (standard simplicial-vertex theorem for chordal graphs; all induced subgraphs remain chordal), and any chosen simplicial vertex may be removed first. Conversely a PEO excludes induced cycles of length >=4 by considering the earliest cycle vertex. The graph already has exact BFS heights because every right vertex has an incoming edge and no edge skips heights.

The following complete table is checked by [RomanMinOrder88.lean](../sims/RomanMinOrder88.lean), exact Git blob f62b73f19897856c8a135f235ba08a6037184fa1. Words are oriented from the initial singleton and, for full segments, to the terminal singleton.

| Shape | Number of tested cut words | Number of valid normalized adjacency matrices | Rooted block words |
|:---|---:|---:|:---|
| (1,2,2,1) | 5 | 1 | D |
| (1,2,2,2,1) | 25 | 2 | TD |
| (1,2,2,2,2,1) | 125 | 6 | BD (2), TTD (4) |
| (1,2) | 1 | 1 | T |
| (1,2,2) | 5 | 3 | B (1), TT (2) |

Unlike an unrooted graph-library comparison, the Lean certificates explicitly map each of the 13 accepted adjacency matrices to a canonical piece word, verify bijectivity and preservation of every adjacency, and send the initial singleton to the left terminal and (where present) final singleton to the right terminal. Thus the orientations and subsequent gluing are justified. The exact finite enumerator constructs adjacency masks directly from the five possible cuts and forced parity bit. The proof declarations exactSegment2, exactSegment3, exactSegment4, exactTail1, exactTail2, allRootedIsomorphisms all depend only on propext, by ordinary kernel reduction. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true compiled, and independent leanchecker replay passed. No sorry or native_decide.

## 3. The global word classification

At L=3t+1, X+k=0: every segment is D and tail empty. There are exactly t gaps, hence D^t.

At L=3t+2, X+k=1: either all t gaps are ordinary D with final tail T, or exactly one gap has j=3 and word TD, with empty tail. Thus all words are D^a T D^b with a+b=t. The case t=0 is just T.

At L=3t, X+k=2: there are t-1 gaps. The possibilities are:
* k=2, all ordinary gaps, tail B or TT;
* k=1, one gap of j=3 (TD), other ordinary gaps, tail T;
* k=0, one gap j=4 (BD or TTD), or two gaps j=3 (TD twice); all other gaps ordinary.
Here k denotes tail length only. In every case the resulting word has t-1 copies of D and either one B or two T. So it belongs to one of the two claimed word forms. No other graph can occur.

Conversely, construct any listed word. Each piece is chordal (D and B have evident simplicial vertices followed by a clique), biconnected, and has even degrees; vertex identification along the two distinct degree-two terminals preserves even degree, connectivity and chordality. Its piece diameter equals the terminal distance (3 for D, 2 for B, 1 for T). In the chain the end-to-end distance is the sum of these, because each articulation must be crossed. All other vertex-pair distances are no larger than that sum, by the individual diameter bounds. Its order is 1+sum(piece order-1). The three residues therefore give L-1 and floor(5L/3) exactly. This proves existence of every claimed word independently of the layer normalization.

Each piece is a distinct biconnected block, of orders 6,5,3. Their block-cut tree is a path, so every graph isomorphism preserves the sequence of block types up to reversal. Each piece has a terminal-exchanging automorphism and all choices of the two terminals of B/T are equivalent. Thus reversal suffices. For L=3t, the book words have ceil(t/2) orbits, triangle-pair words sum_{j=0}^{t-1}(floor(j/2)+1)=floor((t+1)^2/4) orbits. For L=3t+2 the single-triangle words have floor(t/2)+1 orbits. All degrees are 2 or 4.

## 4. Roman-optimality is automatic

The unrestricted diametral-path coverage lower bound is r>=ceil(2L/3) (as in A28 and A7). We explicitly attain it for every classified graph, not just one witness.

In a D block, a core vertex adjacent to its left tip dominates all four core vertices and that left tip; symmetrically for the right. A tip dominates its own pair and itself.

* D^t: put label 2 at one left-oriented core vertex in every block, and label 1 at the final right tip. Each shared tip is covered by the next block. Weight 2t+1.
* D^a B D^b: put one 2 on B's common core edge. In every D to its left orient the center leftward (away from B), in every D to its right orient it rightward. Shared tips away from B are covered by the outward centers in neighboring D's; the central tips are covered by B. Weight 2(a+b+1)=2t.
* D^a T D^b T D^c: put label 2 on every tip in the middle D chain (including its two T interfaces), so b+1 distinct vertices. For b=0 this is the shared triangle articulation. Each middle D core is covered by its two tips, and each of the two triangles by its adjacent tip. Outside this middle subchain choose outward-oriented core centers in the remaining a+c D blocks. Weight 2(a+b+c+1)=2t.
* D^a T D^b with one T: put one 2 in T, orient all left D centers leftward and right D centers rightward. Weight 2(a+b+1)=2t+2.

All unspecified vertices receive label 0. In each case every zero has a neighboring 2. This equals ceil(2L/3) at the given residue and is exact. In particular the previously proved classification at simultaneous Roman/order equality for L=0,1 mod 3 is recovered as a consequence; the new statement rules out higher Roman numbers at *any* minimum-order diameter graph, and supplies the missing residue L=2 mod 3.

## 5. Scope and verification

The finite segment classification plus rooted permutations is fully kernel-checked, the global distance-layer reduction and word/labeling arguments are analytic. This is not a claim of end-to-end arbitrary-graph formalization. A7 is credited for the sharp all-diameter minimum-order inequality and fixed-order gap. A88's previous seven-state theorem remains an independent route for the original simultaneous equality case; the new proof eliminates its Roman-optimality hypothesis and reduces the local search. No new original source question is counted; independent review and external priority for this stronger companion remain pending.
