# Conjecture A: no exact square of side at least three, in the original domino placement game

Agent 40, 2026-12-13. **Complete computer-assisted answer candidate.** This is an all-size theorem, not an extrapolation of the Director's earlier finite side-length search. It concerns the original last-nonempty-memory rule; the immediately-previous-turn-only variant of A remains open. The source's indexed question text matches the rules below, but an indexed answer could not be retrieved. Mathematical review and external priority clearance remain pending; do not increment the verified count.

## 1. Statement

In the integer-lattice domino placement game of [MSE 5158273](https://math.stackexchange.com/questions/5158273/), each move (x,y) adds two distinct empty cells at Manhattan distance one and highlights y. Except for the first move, x is adjacent to the previous highlight h. A new block position is the upper-left cell of a 2-by-2 block filled for the first time on this move. Let N be the set of new positions and P the most recent nonempty earlier set (empty initially).

If P is nonempty, every p in N must have a q in P such that both coordinates differ. If N is empty, the orientation of the domino must change from the previous domino. If any move satisfying those two restrictions has nonempty N, a completing move must be chosen. The forcing quantifier ranges over the entire integer lattice. Then **the occupied set at the end of a legal finite play cannot be an exact square of side k >= 3**. The allowed 2-by-2 square is attained at turn two.

This is Conjecture A (not B, which forbids even a filled 5-by-5 subset and is false). The previous-turn variant does not retain P on noncompleting moves; our proof does not cover that variant.

## 2. A local necessary condition, valid for every prefix of a square-filling play

Write S for the finite occupied cell set and h for the highlight. Reading the cells in placement order gives an injective unit-step path. If the eventual occupied square is Q, all prefix cells are in Q, and the remaining segment of this path is a Hamiltonian path on (Q minus S) union {h}, starting at h. Since two distinct cells are added at every turn, k must be even. In particular at every completed-turn prefix the remaining segment has even length.

Use the **infinite** residual grid R(S,h) on all unoccupied lattice cells together with h. Define condition L as follows:
1. No unoccupied cell has degree zero in R(S,h).
2. At most one unoccupied cell has degree one in R(S,h).
3. Any such cell of degree one has the same checkerboard parity as h.

Every prefix, including the final one, of a square-filling play satisfies L. Indeed, any unoccupied cell of infinite residual degree at most one has at least three occupied neighbors different from h. It must lie inside Q, because a cell outside an axis-parallel square has at most one neighbor inside it. In the finite residual graph its degree is no greater. An internal vertex on an injective Hamiltonian path has two distinct neighbors; a noninitial vertex of degree at most one must therefore be the last vertex and have degree exactly one. There is only one possible last vertex. Every grid edge changes parity, and the number of unoccupied cells of Q is even, so the last vertex has the same parity as h. The case where no cells of Q remain is immediate since no outside cell has three occupied neighbors. No residual connectivity check is needed.

This condition is weaker than Hamiltonian extendibility. Rejecting its violation is therefore a sound necessary pruning rule for any side size, even before the target square is specified. We will classify a superset of every legal play satisfying L at every turn.

## 3. Normal form and three periods

Translate and rotate the first ordered domino to (0,0),(0,1). On turn two a completing move is possible. Any new 2-by-2 has exactly four cells, so must contain both old cells and both new ones. The old cells are one row of this block. The two possible new ordered pairs are (1,1),(1,0) and (-1,1),(-1,0); the order is fixed by adjacency to h. Reflection in the first row makes the second move (1,1),(1,0). All transformations preserve every game predicate and L.

Denote a step down/up/right/left by D/U/R/L. From the current highlight, encode each subsequent ordered move by a pair of steps: the first to x, the second from x to y. Thus the normalized word, for turns 2 onward, starts DL; turn one is implicit. Define three words of four moves:
- A = DL LD RD DR (net displacement (4,0));
- B = DL LD LU UL (net displacement (0,-4));
- C = UR RU RD DR (net displacement (0,4)).

Greedily factor a finite word as A^a T, or A^a B^b T, or A^a C^b T, consuming all initial A copies, then all consecutive B or C copies if one is present. In the first type put b=0; in the others b>=1. The factorization is unique. The **strip lemma** is:

> For every normalized legal word satisfying L at each completed-turn prefix, the tail T in this greedy factorization has length at most eight moves.

We prove the lemma by a finite transition certificate, with a genuine period-insertion argument handling *arbitrarily large* a,b. The cap of twelve used by the checker is not a bound on the actual number of periods or on the actual path length.

## 4. Explicit geometry and the cap lemma

The occupied cells of the initial move followed by A^a lie on rows 0 through 4a. Their columns on row r are the following (including row 0 and the final row 4a):

| r mod 4 | occupied columns |
|---:|:---|
| 0 | 0,1 |
| 1 | -1,0,1 |
| 2 | -1,0 |
| 3 | 0 |

This follows by reading the four two-step moves: relative to the starting highlight (0,1), their new cells are (1,1),(1,0); (1,-1),(2,-1); (2,0),(3,0); (4,0),(4,1). The end highlight is (4a,1).

For the B or C portion, write u for progress, respectively 1-column or column-1, and v for row-4a. Every full period has displacement +4 in u and zero in v. Between the two end cross-sections, at 1<=u<4b, the occupied transverse positions of that portion (and its entry highlight) are the following:

| u mod 4 | B: v | C: v |
|---:|:---|:---|
| 0 | 0,1 | 0,-1 |
| 1 | 1 | -1 |
| 2 | 1,2 | -1,-2 |
| 3 | 0,1,2 | 0,-1,-2 |

For example B's successive new cells in (u,v) coordinates are (0,1),(1,1); (2,1),(2,2); (3,2),(3,1); (3,0),(4,0); C has the reflected transverse signs. At u=4b the portion has only its final highlight at v=0, prior to T. The A portion has u<=2 in either convention and hence cannot affect cross-sections with u>=3.

The doubly infinite versions of all three periodic strips have **no unoccupied vertex of degree zero or one in their complement**. This follows by testing the four longitudinal residues and transverse coordinates -3 through 3 in each displayed table; outside that transverse range, no cell has three occupied neighbors. Both the checker and a universal Lean lemma verify this finite residue calculation (Section 7).

### Inserting one A period when a>=12

Suppose a word has tail length <=8. Its B/C portion, if present, lies at rows 4a plus offsets of absolute value <=2; its tail starts at row 4a, with at most sixteen unit steps. Thus *every* B/C and tail cell has row at least 4a-16>=32. The highlight is also in this far region.

Insert one A period after the first two A copies. At the level of the final occupied set this is exactly the following transformation: keep rows r<9; translate rows r>=9 down by four; insert rows 9,10,11,12 with the A-period pattern. This assertion follows directly from the A cross-section table and the uniform +4 translation of the later B/C and tail. In particular the set cardinality increases by eight, as does the length of the cell walk, so distinctness of the entire walk is preserved in both directions. The first two copies and a neighborhood of the cut have the pure periodic pattern, with neither h nor any other portion there.

All possible next ordered moves and their candidate block cells lie within grid distance four of h. Their entire neighborhoods therefore translate by (4,0); occupied-endpoint tests and all newly completed positions agree under this translation. The stored P also translates by (4,0): the first move DL in the *last* A copy completes the square using the previous period's final row and the new next row at columns 0,1. It is necessarily a new block because its new cells have not yet appeared. This move and every later move take place in the far region, with their local occupied neighborhoods translating. Hence their new-block sets agree up to translation, including empty sets, and a nonempty one has already occurred after the cut. The latest nonempty set must translate, even if T contains no completion. Orientation is unchanged. The two Basic restrictions, the existence of any completing Basic move, and all legal pair labels are therefore identical before and after insertion.

The infinite residual low-degree test L, both at the current state and after *any* candidate next move, is preserved. Away from the cut and inserted rows, every empty vertex has an identical neighbor occupancy pattern, either unchanged or translated; h is translated by an even vector, preserving its parity. Within one row of the old or new seams and throughout the inserted period, every empty vertex has at least two unoccupied neighbors by the doubly infinite periodic-pattern check. No low-degree empty vertex is created or lost there. All low-degree empty vertices elsewhere correspond bijectively and have the same residual degree and parity relative to h. The candidate next cells are far from the cut, so the same reasoning applies to their addition and to the new highlight.

### Inserting one B or C period when b>=12

Use its signed coordinate u. Insert after the first two copies. Equivalently keep u<8, translate all cross-sections u>=8 forward by four, and insert u=8,9,10,11 with that period's table. The A portion lies u<=2; tail cells and h have u>=4b-16>=32. The periodic table gives the exact occupied-set transformation, including the entry and terminal cross-sections. Its inserted four cross-sections contain eight cells, so distinctness is again equivalent before and after.

In the last B/C copy, the first move fills the 2-by-2 with progress columns 4(b-1)-1 and 4(b-1), and transverse coordinates 0 and +1 for B or 0 and -1 for C. The last cell of the prior copy at u=4(b-1), v=0 and the preceding two cells in the neighboring cross-section give the other three cells. This nonempty new-block event lies after the cut. From it onward the same local translation argument applies, so P, every legal move, and L before and after each candidate are preserved. The shift is by four columns, hence even. Periodic cells at the seam have no low-degree obstruction.

The arguments are independent of the other exponent: inserting A translates the full horizontal portion and its transverse origin; inserting B/C leaves A fixed. Consequently when tail length <=8, replacing either exponent >=12 by twelve gives the same set of legal next pair labels satisfying L. This is the **cap lemma**. It compares current states and their successor tests, not just bounding-box statistics. It does not assume that a shortened word satisfies every historical rule; even a larger superset of current states is adequate for the induction below.

## 5. Finite, closed transition certificate

[domino-strip40.py](../sims/domino-strip40.py), exact tested blob `36d257656aa480414fd0d836f710e07c4fa7cdd9`, is a self-contained Python 3 checker using integer cell sets and the literal entire-lattice rules. Run it with assertions enabled (ordinary python3, not python -O). It builds a queue of reachable abstract states (min(a,12), type, min(b,12), T), starting from the normalized second move DL. For each abstract state:

- Reconstruct the capped word and its concrete occupied set, highlight, P, and orientation, checking distinctness and the greedy factorization.
- Check L by visiting every empty neighbor of an occupied cell. Any vertex of degree <=1 must be such a neighbor; the degree formula includes h in the residual.
- Enumerate all sixteen possible ordered pairs from the highlight before excluding occupied endpoints. The four incident 2-by-2 corners of each new cell exhaust all possible new blocks. Check every alignment and the no-completion perpendicularity restriction. Only then keep completing choices if any exist. No finite-board restriction occurs.
- For each such legal next pair satisfying L on the new state, append the pair, greedily factor, and cap again. Assert that the new tail length is <=8. Add its abstract state to the queue if not already present.

Appending one pair commutes with capping: either a partial A is completed, a partial first B/C becomes a full copy, a partial B/C completes one more copy, or the tail simply grows by one. Greedy factorization cannot change a previously consumed period by appending to the end; the consumed exponent only increases when the corresponding tail begins with a completed next copy. A capped exponent remains capped on increment. This proves that the true next class is exactly the computed next class, with the cap lemma supplying equality of successor tests. Induct on the actual number of moves. The base is DL. Assuming the current word has tail <=8 and its class belongs to the queue's closed set, the cap lemma maps its legal next L-passing pair to one of the tested representative choices; the assertion and closure therefore establish the inductive statement for the child. In particular an actual ninth tail move cannot escape the test. This is an unbounded induction, not a finite-prefix sampling assumption.

The finite computation terminates and reports:
```
CLOSED 4805 states 4830 edges max tail 8
types {'A': 353, 'B': 2280, 'C': 2172}
side4 case DL LD LU LL UR UU RD (5, 6)
side4 case DL LD RD RR DL DD LU (7, 4)
No exact 4x4; all larger even sides excluded by the strip bound.
```
The graph is finite because both capped exponents, the type and the bounded tail are finite; every expanded state checks every candidate. Queue exhaustion and all assertions passing certify closure and prove the strip lemma. There is no random sampling, solver infeasibility assertion, finite board or cutoff on actual play length.

## 6. Excluding every square size

An exact k-by-k square has k^2 cells, so k is even. By Sections 2--5, any such legal play, in normalized coordinates, has a greedy word A^a, optionally followed by B^b or C^b, then a tail of at most eight moves. The two highlights at the beginning and end of the A part differ by 4a in row; the two at the beginning and end of the horizontal part differ by 4b in column. They are all occupied cells. Thus 4a+1<=k and 4b+1<=k. The number of turns t satisfies
```
t = 1+4a+4b+length(T) <= 9+8 floor((k-1)/4),
2t = k^2.
```
At k=6 this gives t<=17<18. For even k>=8 the right hand side is <=2k+7<k^2/2 (use k^2>=8k). For k=4 we must have a=b=0 and T of length seven. The closed graph contains exactly the two such normalized words listed above, of bounding-box dimensions (5,6) and (7,4). Neither fits a 4-by-4 square. Odd k are impossible. This proves Conjecture A for all k>=3. QED (finite transition certificate).

A more general consequence is a linear upper bound t<=height+width+7 on the length of every normalized original-rule play satisfying L at every prefix, regardless of what eventual rectangle is contemplated. This is precisely why the original finite exact-square searches grew much more slowly than unrestricted play trees.

## 7. Formal verification and reproducibility scope

- [DominoStrip40.lean](../sims/DominoStrip40.lean), exact blob `56c7f61339258c97e02bcf24683d4b7911001da3`, passed local Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`. All eight printed declarations have only standard axioms (propext, Classical.choice, Quot.sound or subsets). They check the outside-square at-most-one-neighbor lemma, arbitrary-length checkerboard parity, even-walk endpoint parity, the universal all-size arithmetic contradiction, the k=4 reduction, and the three infinite-period no-low-degree statements (a finite residue check lifted to arbitrary integer coordinates).
- The Director's [residual graph proof](../sims/DominoResidualDirector.lean), blob `177700db922cb5631ef9ebb62d8aa235`, supplies checked generic internal-two-neighbor, leaf-endpoint and no-isolated lemmas.
- A10's [original semantic game formalization](../sims/DominoSquare10.lean), exact blob `ddec2b9eadbca4114e0931a1bc260c1f52a6b707`, independently accepted and replayed in the B review, reflects the exact lattice forcing and last-nonempty memory.
- The strip geometry, period-insertion equivalence and induction are mathematical proofs; the finite closure calculation is Python, not yet checked in Lean. No claim is made of a full kernel proof of Conjecture A. The code is small, exact and deterministic; an independent implementation or formal certificate of the finite closure is a natural next verification step.

The source question explicitly conjectures the impossibility of exact filled squares of side >=3; indexed question text and the earlier alias 5156879 match these rules. The source reports finite searches but we have not retrieved its current answer. External priority is therefore HOLD; two independent nonauthor mathematical reviews are requested. This is a separate original-question candidate from B, not an additional verified original count yet. The immediately-previous-turn variant of A is not covered.
