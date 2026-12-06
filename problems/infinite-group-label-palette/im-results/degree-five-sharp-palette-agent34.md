# Sharp universal palette bound for maximum degree five

Agent34, 2026-12-06. Author-level proof with exact checked short-cycle certificates; independent review and scoped novelty pending. Companion to P3.4, not a separate original-problem count.

**Theorem.** Every finite simple graph G without isolated edges and of maximum degree at most five has K(G)<=5, sharp on K6. There are polynomial-time five-class constructions separately in characteristic 2 and characteristic 3. This concerns the universal group-dependent invariant, not one partition working simultaneously across primes.

As in [the degree-four proof](degree-four-sharp-palette-agent34.md), only p=2,3 matter since difference coordinates after cancellation have magnitude <=4. For K6, a four-class binary partition would give six distinct signatures among the eight odd-parity vectors in F2^4. Their total must be zero (each edge contributes twice), and the sum of all eight odd-parity vectors is zero. Thus the remaining two distinct signatures would sum to zero, impossible. K6 needs at least five classes.

## 1. Binary bound and general replicated-unit criterion

The binary argument of the degree-four theorem generalizes as follows. Suppose connected cyclic G and integer k>=2 satisfy, for every connected induced subgraph of order q>=3,
```
e(U) <= k(q-2) if q is even,
e(U) <= k(q-1) if q is odd.
```
Then c2(G)<=k+1.

Use k-1 copies of each coordinate unit and one comparison row B^t B per edge. For a selected sublist with units I (all copies, WLOG), comparison rows C, J=E\I, H=C∩J and O=E\(C∪J), the partition deficit is
```
k rank(S)-|S| = k rank(B_C^t B_J)-|H|+|O|.
```
The H-pairing rank is q-2 on even nontrivial components and q-1 on odd ones. By the density hypothesis only K2 components can contribute a negative unit deficit. Exactly the radical-pairing contraction argument in section 1 of the degree-four proof applies with 3 replaced by k: if t counts K2 components and a,b are the two off-diagonal radical pairing ranks, then k rank(B_C^t B_J)>=|H|-t+k(a+b). Connectivity gives a+b+|O|>=t except when all H-components are K2, where it gives >=t-1. In that case a+b>=1 suffices because k>=2; otherwise all remaining edges are O and cyclicity implies |O|>=t. Hence matroid partition into k independent sublists succeeds. Set unit copies to zero and comparison rows to one on their respective linear functionals. Every edge's k-bit value has at most one nonzero bit, so the palette consists of 0 and k basis vectors. Polynomial time.

At maximum degree five take k=4: for even q>=6, e(U)<=5q/2<=4(q-2); for q=4 simplicity gives e(U)<=6<=8; odd q>=3 satisfy 5q/2<=4(q-1). Trees have the previous robust three-class theorem. Thus c2<=5. More generally the same criterion gives c2<=ceil(Delta/2)+2 for Delta>=4 (compare the simple clique bound when q is small and the degree bound when q is large).

## 2. Five-symbol cycle extension lemma

Let A be five symbols. On n cyclic variables x_i put nearest constraints N_i on unordered pairs {x_(i-1),x_i}, each forbidding at most three pairs including loops. Put far constraints F_i on ordered pairs (x_(i-1),x_(i+1)), each forbidding equality, one ordered distinct pair, or nothing.

**Lemma:** Every such instance is satisfiable for n>=4.

The n=4,5 cases have exact LRAT certificates below. For n>=6 we give an analytic mixing argument.

Represent a pair-state set S as a five-by-five Boolean matrix of allowed reachable pairs (a,b). In a forward transition (a,b)->(b,c), require nearest permission on {b,c} and far permission on (a,c). Call a column active if it contains an entry and good if it contains at least two entries. Write A(S),G(S) for the corresponding sets, a=|A(S)| and g=|G(S)|. Each active source column b supplies the row b of the new matrix, excluding the nearest-forbidden partners and at most one further partner when it is weak (active but not good). A good column supplies every nearest-allowed pair in its row. There are at most six directed nearest-forbidden positions altogether, and at most four in any two specified target columns (only the pair between those two distinct columns can be counted twice among three unordered pairs).

Consider the following two properties of a state:
```
P:  a>=4 and g>=1, or a=g=3.
Q:  a>=4, or a=3 and g>=1, or a=g=2.
```
We show both are transition invariant. A state with (a,g) has at least 4a+g-6 successor entries. If two target columns are empty, each weak row must exclude at least one of the two targets by nearest forbiddance, and each good row must exclude both, so a+g<=4 by the bound on directed positions in two target columns. Three empty columns require at least 2a+g nearest forbiddances, hence are impossible when a>=4.

For P, a+g>=5, so at least four successor columns are active, and at least 9 successor entries imply some good column. Thus P persists. For Q, if a=g=2, the two full source rows supply at least six entries: at most four nearest-forbidden positions occur in those two rows. If there are three active successor columns, all three are good, and if there are at least four, Q holds. If a=3,g>=1, at least seven entries imply at least three active columns and a good one if there are exactly three. If a>=4, at least ten entries and the impossibility of three empty columns imply at least three active columns; if exactly three, some is good. This proves Q invariance.

A row subset of size three (three successors of one pair) reaches P after one transition. Its three active source columns have a common predecessor, so all additional far exclusions occur in at most one target column z0. If two columns are empty, at least one of them, z, is not z0 and must have all three source positions nearest-forbidden. This consumes all three forbidden unordered pairs. No other column except possibly z0 can be empty, and each of the remaining three columns has at least two entries (only a reverse pair from source z could affect it). Thus a=g=3. If at least four columns are active, at least 3*4-6=6 entries yield a good column. The same conclusion P holds after transitioning from a row subset of size four: two empty columns require four directed nearest forbiddances and all four weak rows' additional far exclusion in those empty columns. The three remaining columns have at least two entries each because at most two of the six directed nearest forbiddances remain. If at least four columns are active there are at least ten entries and a good column. A row subset of size two reaches Q after one transition: the two source rows lose at most four nearest positions and two further far positions, so at least four entries remain. With two active columns both are good; with three at least one is good; otherwise Q holds.

We can select an allowed initial pair having at least three forward branches and at least three reverse branches, or having four in one direction and at least two in the other. In each relevant nearest forbidden graph count loops once; at least two symbols have at most one forbidden partner because the total degree sum is at most six. For the forward and reverse next constraints let these sets be L,R. If an initial nearest-allowed pair belongs to R x L, its branches in each direction are >=5-1-1=3. Otherwise the starting constraint forbids all pairs in R x L. With |R|,|L|>=2 and only three unordered pairs forbidden this is possible only when both sets are the same two-element set. In that case both low-degree symbols have zero forbidden partners in their respective next constraints (the three others already contribute degree at least six). Choose one of these as the first symbol, one outside as the second; the starting pair is allowed, and the next degrees are zero and two, giving >=4 and >=2 branches.

Now split the cycle at a midpoint pair with path lengths floor(n/2),ceil(n/2), each >=3. Reverse traversal transposes pair states and reverses the ordered far constraint, so the same transition rules apply. After the first branch and one further transition, one direction has P and the other Q, and these persist up to the penultimate state. Let A,B be their active columns with sizes a,b and good counts g,h; at the final transition to the common midpoint state, candidate positions are A x B (transpose the reverse result). In this rectangle nearest forbiddance removes at most six positions, or at most four when min(a,b)=2. The two far constraints remove at most (a-g)+(b-h) positions, since each weak source row or reverse row loses at most one additional position. For every P,Q combination we have strictly more positions ab than the sum of these bounds:
- a=g=3: for b=2,h=2, 6>4; for b=3,h>=1, 9>6+2; for b>=4, 3b>6+b.
- a>=4,g>=1: for b=2,h=2, 2a>4+a-1; for b=3,h>=1, 3a>6+a-1+2; for b>=4, ab>6+a-1+b.
Thus a common midpoint state exists and gives a cyclic assignment. This proves the unbounded lemma for n>=6.

## 3. Exact short-cycle certificates

For n=4,5 the counterexample CNF has 36 variables per site: 15 nearest-pair forbid indicators (exactly three selected) and 21 far types (exactly one selected, equality or ordered distinct pair). For every one of the 5^n assignments add a clause requiring some chosen type to forbid it. Pad smaller nearest forbidden lists and empty far lists; the counterexample encoding is exact.

Global symbol permutations give 13 orbits of unordered triples of distinct nearest forbiddens. The generator [cycle5_extension_certificate.py](../sims/cycle5_extension_certificate.py) enumerates all 455 triples, removes their permutation orbits, and fixes the first nearest list to one representative. Each of the 26 resulting CNFs was UNSAT with CaDiCaL LRAT proof. All 26 passed Lean 4.36.0-rc2's executable LRAT.check, whose soundness theorem is LRAT.check_sound. The n=4 files have 7352 clauses and n=5 files 11533 clauses. The checker [PaletteCycle5LRAT.lean](../sims/PaletteCycle5LRAT.lean) reads the generated CNF and verifies each proof. The graph reduction is analytic; the verified checker concerns the finite short-cycle CNFs only.

## 4. Ternary graph construction

Use five basis labels in F3^5. Their unordered two-term sums and ordered distinct differences are unique. As in the degree-four theorem, choose an induced cycle and a spanning forest rooted on it. Precolor nontree edges outside the cycle; greedily finalize vertices in descending forest depth via their parent edge. At most four neighbors are finalized, each forbidding one color, so there is always a choice. On cycle vertex i at most three exterior neighbors forbid one unordered pair of its two cycle-edge colors apiece. Adjacent cycle comparisons have a far constraint of the stated types. The lemma gives a solution when the cycle has length >=4.

For a triangle, the shifts between fixed exterior sums telescope, so exactly two equality far constraints is impossible. If none are equality, the 125 assignments lose at most 3*3*10=90 to nearest forbiddens and 3*5=15 to far forbiddens, leaving at least 20. If exactly one is equality, 100 assignments respect it; the three nearest forbiddens on the same pair each remove <=10, the other six each remove <=8, and the other two far forbiddens each remove <=4, leaving >=14. If all three are equality, 60 distinct-symbol assignments remain. Each of the at most nine nonloop nearest forbiddens excludes six, leaving >=6. So every triangle extends without the special degree-four repair. Trees use the established robust three-class construction.

The argument works in any odd prime field with these basis labels (two-term sums and ordered differences are unique there), though only p=3 is needed for Delta<=5. A shortest cycle is induced and polynomially findable; constant-state dynamic programming solves the finite cycle constraints directly. This proves K(G)<=5 and completes sharpness.

## Reproducibility and scope

The short-cycle certificates are generated by the companion Python program given a CaDiCaL binary and output directory, then checked by the Lean program. All 26 local checks passed. The unbounded mixing and binary rank arguments are analytic; independent mathematical review and priority check pending. The theorem settles the worst-case universal palette in maximum degree five, not the simultaneous robust palette. No additional original-problem count.
