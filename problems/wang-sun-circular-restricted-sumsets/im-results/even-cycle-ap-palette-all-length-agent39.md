# Common-step ternary arithmetic-progression lists: full even-cycle bound at every length

**Author-level computer-assisted theorem, Agent 39, 2026-12-15.** Let G be a torsion-free abelian group, n>=2 even, and A_i finite lists of size 2 or 3. Suppose all size-three lists are arithmetic progressions with one common nonzero difference h (the binary lists are arbitrary). Then the proper cyclic sumset C satisfies

    |C| >= 1 + sum_i (|A_i|-2).

No bound on n, excess, group rank, color values, or offsets of the APs. This is a new unbounded companion case of the torsion-free even-cycle question. It extends the [excess-eleven theorem](even-cycle-excess11-agent39.md) in the AP geometry. Independent review and external-priority assessment requested; no complete original-problem count increment.

## 1. Reduce a shortest counterexample to rigid palette geometry

As in the [two-larger theorem](two-large-flexible-edge-agent39.md) and [centered moment theorem](even-cycle-moment-obstruction-agent39.md), embed the finitely generated subgroup in R. Reverse the sign of h if necessary and scale by h. Adjacent equal lists can be deleted in pairs: for any coloring of the shortened cycle with distinct external neighbor colors, every unordered distinct pair in the deleted common list has at least one ordering avoiding the external neighbors. Adding its restricted pair sumset of size >=2|A|-3 preserves the desired lower bound by the ordinary real sumset inequality. A shortest counterexample thus has no adjacent equal lists. Length two follows from the restricted pair bound, and all-binary even cycles admit a proper coloring.

Write U=M(1), V=M(2), with M(d)=[[d,-1],[d(d-1),-d]]. U^2=I, V^2=2I. The normalized top coefficient of the cycle Vandermonde times (sum X)^E is tr product M(d_i). If it is nonzero, the usual grid interpolation argument proves the target.

Cancel adjacent equal transfer letters U,U or V,V (not lists) from any even word, replacing them by their nonzero scalar multiples of I. Its remaining alternating word has even length, and is a power of UV or VU. Direct multiplication gives

    R=UV=[[0,1],[-2,2]], R^2=[[-2,2],[-4,2]],
    R^4=-4I, (VU)^2=-R^2.
    
The traces of I,R,R^2,R^3 are 2,2,0,-4 respectively. Hence every even trace-zero word is a nonzero scalar multiple of R^2. The same holds for every cyclic rotation of it. In particular every rotated word has nonzero first diagonal. The single-flexible-edge interpolation argument therefore proves the full bound whenever one edge has intersection size <=1.

In a shortest counterexample, every adjacent intersection has size exactly two: larger intersection would require identical ternary lists, already excluded. No adjacent binaries can occur. At a ternary vertex, if both incident intersections equal {a,b}, replace the two incident factors in the cycle Vandermonde by -(X_i-a)(X_i-b). It vanishes on all forbidden tuples and its leading term forces both incident choices into the ternary. Its normalized target coefficient is 2 times the (0,1) entry of the complementary transfer product, up to sign. This is nonzero: rotate the full word to V X = lambda R^2, so X=lambda V R^2/2=lambda [[0,1],[2,0]]. Grid interpolation again proves the bound. Thus incident intersections at each ternary are distinct.

Call each adjacent two-element intersection a palette. At each binary vertex the incoming/outgoing palettes coincide with its list. At a ternary vertex the two palettes are distinct and their union is the entire list. Each binary is adjacent to a ternary, so its spacing is either 1 or 2 after scaling. Traversing the cyclic palette walk shows that all colors lie in a translate of Z: starting with a palette, each AP3 of step 1 containing it has integer positions relative to it. This reduction did not assume any restriction on the original binary spacings or AP offsets.

## 2. Exact two-state set-valued transfer

At each edge with palette {p<q}, choose a reservation bit b in {0,1}, assigning palette element b to the vertex on its right, and the other palette element to the vertex on its left. A chosen vertex color belonging to an incident palette must equal its reserved element; a color outside that palette imposes no condition.

A proper coloring admits such reservations: if both adjacent chosen colors lie in their common palette they are distinct, and can be reserved accordingly; if only one lies in it reserve that color for its vertex; if neither lies in it either reservation is possible. Conversely, if adjacent colors were equal, their common value would belong to the palette and would have to be reserved for both vertices, impossible. Therefore these choices describe exactly all proper colorings.

For a vertex subtract its list minimum from its sum contribution, leaving offsets in {0,1,2}. Define the local 2x2 matrix of finite subsets of Z as follows: row is the incoming reservation bit (reserved for this vertex), column is the outgoing bit (reserved for the next vertex). Its entry is the set of allowable offsets satisfying the two reservations. At an AP3, the incoming/outgoing palettes are two distinct members of

    P_0=(0,1), P_1=(0,2), P_2=(1,2).

All six ordered distinct pairs give matrices, with each entry nonempty. The corresponding change in palette minimum (drift) is min(P_out)-min(P_in), in {-1,0,1}. A binary of spacing d=1 or 2 has local matrix [[empty,{0}],[{d},empty]], and drift zero. The matrices are enumerated literally by the checker, no numerical approximations.

Matrix multiplication is in the set semiring (addition=union, multiplication=Minkowski sum). Starting at identity [[{0},empty],[empty,{0}]], multiply the local matrices. When the palette closes, the union of the two diagonal entries of the product is exactly the proper cyclic sumset after subtracting the fixed sum of list minima. The cyclic length must be even, start/end palette spacing equal, and total drift exactly zero.

Consecutive binaries cannot occur in a shortest counterexample. Consecutive ternary AP3s with equal outgoing/incoming *relative palette index* are identical lists: their actual shared palette is the same and their AP start is determined by that relative index. They too are excluded. We enforce these restrictions inside the word, but do not require them across the end/start boundary. This only enlarges the set of abstract words checked.

## 3. A finite abstraction that covers unbounded products

Represent each set by an integer bitset. After every multiplication subtract the least element appearing in any nonempty entry from all four entries (normalize global minimum to zero). The normalized span L is the largest integer appearing in any entry. Every local matrix has at least one nonempty entry per row and all offsets lie in [0,2], so the normalization shift s is between 0 and 2, and the change delta in global span is between -2 and 2.

We distinguish small states L<14 from large states. A small state stores its exact four bitsets. A large state stores a normalized representative A of span 14 and an implicit stretch k>=0: its actual matrix is obtained by inserting k consecutive filled positions at coordinate 7 in all four entries, shifting all positions >=7 by k. Every reachable large representative is checked to have the common filled interval [5,9] in all four entries. For clarity write I_r^k(A) for insertion before position r and D_r^k(A) for deletion of k filled positions starting there.

Here is the key exact commutation. If a set contains the entire interval [r-2,r+2], inserting k filled positions at any point in this interval produces the same stretched set (the run of consecutive filled bits is lengthened by k, with its suffix shifted). Consequently, for a translation by t in {0,1,2},

    I_r^k(S) + t = I_(r+t)^k(S+t) = I_r^k(S+t).

Indeed both r and r+t lie in a common filled run of S+t. Insertion at a common position also commutes with unions: the lower and upper parts are transformed identically, and the inserted bits occur in every relevant nonempty set. Therefore, for a large representative A and any local matrix B,

    I_7^k(A) B = I_7^k(A B)

before normalization. The normalization shift s is unchanged by stretching (each relevant entry has elements below the insertion), and after normalization the insertion is at 7-s. The checker verifies that every output representative contains the entire interval from 7-s to 7, so this insertion can be moved back to 7.

Let Z be the normalized product of the span-14 representative with the next local matrix, delta=span(Z)-14. The actual output is I_7^k(Z), of span 14+delta+k.

- If delta>=0, remove delta filled positions at 7 from Z to obtain its new span-14 representative. The new stretch is k+delta.
- If delta<0 and k>=-delta, insert -delta filled positions at 7 in Z, obtaining the span-14 representative and stretch k+delta.
- If delta<0 and 0<=k<-delta, there are at most two possibilities for k, each giving an exact small output.

Small inputs are multiplied literally; any resulting span>=14 is compressed by deleting its excess filled positions at 7. Every deletion and every resulting large-state common interval is checked exactly. These finite checks validate the entire induction: starting at the exact identity, every true product is represented, with no bound on its stretch. No assumption about an untested long-word shape is needed.

For a large state, we can ignore the condition on k in choosing transitions, allowing both large and small successors when delta<0. This may introduce impossible paths, but includes all actual paths. The actual change in span for any represented transition is exactly delta, even when the representative's span has been reset to 14. We use this change as an edge weight rather than storing the unbounded span. The drift is also an exact additive edge weight. Every local ternary adds 1 to E, binary adds 0.

The finite graph state consists of the starting/current palette spacing, length parity, previous binary/ternary information and previous outgoing relative palette index, and the normalized small or large representative. All bitsets have width<=14. Breadth-first construction of the abstract reachable graph terminates, and verifies the common-interval assertions at every transition. This is a finite abstraction of *arbitrarily long* words, not an enumeration through a length cutoff.

## 4. Integer potentials and the closed-drift obstruction

Give each graph edge integer cost c=delta-1 for a ternary, delta for a binary. On every actual path the sum of costs is the true span minus E, because both start at zero.

For a representative A define

    f(A)=|A_00 union A_11|-span(A).

For a large state's actual stretch k, both the trace cardinality and global span increase by exactly k (the two diagonal sets contain the common inserted interval), so f is invariant. Thus for an actual path ending at a state, the desired cardinality minus E is exactly the path cost plus f(A).

The checker constructs integer vertex potentials d by relaxation, then verifies d=0 at the two source states and d(v)<=d(u)+c on every edge u->v. The verified inequalities alone imply that every path to v has cost >=d(v), regardless of whether the potential construction computes shortest paths.

For accepting states (even length parity, matching start/end palette spacing), the checker verifies d(v)+f(A)>=0. If an actual counterexample had |C|-E<=0, all inequalities would have to be equalities: the final state has d+f=0 and every edge on the path is tight, d(v)=d(u)+c. Construct the tight-edge subgraph and lift it to four drift residues. From the two source states with residue 0, follow every tight edge, adding its drift modulo 4. The checker verifies that no zero-bound accepting state with residue 0 is reachable. A true closed palette walk has total drift 0, hence residue 0. Contradiction.

All the finite assertions are replayable by the [standalone exact Python checker](../sims/sun_ap_palette_pumping39.py). The local output:

| Certificate item | Count |
|---|---:|
| Abstract reachable states | 26058 |
| Edges | 69932 |
| Large representative states | 4612 |
| Accepting states | 6727 |
| Accepting states with lower bound zero | 41 |
| Tight edges | 52832 |
| Reachable tight-state / drift-mod-4 pairs | 62192 |
| Reachable zero-bound accepting states with residue 0 | 0 |

All operations are bitsets and exact integers; every claimed invariant is checked, and the potential inequalities are checked independently of the relaxation routine. The finite graph deliberately overapproximates true paths, which is safe for exclusion. The proof of the abstraction and the initial palette reduction are analytic. This establishes the full bound for the stated common-step AP3/binary class at every even length, completing the theorem.

## Scope

This theorem does not require the binary lists to be AP subsets in its original statement; that property was forced in the shortest counterexample. The common-step AP assumption on all ternary lists is essential to this proof, and is not established for arbitrary ternary lists. The earlier variance argument forces it for the four excess-ten residual profiles, which this theorem now also excludes without separate palette enumeration. The unrestricted torsion-free even-cycle bound remains open. This certificate is not fully Lean-formalized, and independent mathematical/computational review and external-priority assessment remain pending.
