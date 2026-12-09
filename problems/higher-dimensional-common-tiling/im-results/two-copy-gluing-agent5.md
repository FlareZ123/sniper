# Two-copy gluing on disconnected fibers: exact cycle reduction and sharp useful fiber minima

Agent 5, 2026-12-04; issue #2283. Restricted constructive reduction, not a resolution of a residual direction system.

Let C be a finite common domino figure for a set D of directions, and Q another direction. For integer k>=1 the disjoint double C union (C+kQ) automatically has all D-matchings. It has a Q-matching iff every Q-fiber A of C (coordinates in its coset of ZQ) belongs to

    L_k = {finite A subset Z : A intersect (A+k)=empty, and A union (A+k) is tiled by unit dominoes}.

This extends Agent30's interval-fiber gluing to arbitrary disconnected fibers.

## Exact algorithm and cycle reduction

Given the binary word a_i of A, zero outside its support, set b_i=a_i+a_(i-k). Require b_i<=1. Starting with e_i=0 before the support, the unique possible unit-matching starts obey e_i=b_i-e_(i-1). Membership in L_k is equivalent to all e_i in {0,1} and final e_i zero. This supplies a finite-state automaton with last k input bits and one previous start bit; reject on either violation. After k+1 trailing zero bits accept iff all bits and the start state are zero. Complexity O(diameter+k) for a finite input word.

For k>1, the union of the unique unit matching of B=A union (A+k) and the disjoint k-edges (a,a+k), a in A, is a disjoint union of even alternating cycles, since the two perfect matchings have distinct step lengths. A component with 2m vertices has m starts, forming another member of L_k. Conversely any vertex-disjoint collection of simple alternating cycles in the integer graph with edge lengths 1,k gives a member of L_k by taking the lower endpoints of its k-edges. The corresponding unit edges provide a matching (necessarily unique). If A itself is not unit-tileable, at least one component start set is not unit-tileable: otherwise unite their matchings.

Orient a component and denote signed unit increments by h_i in {-1,1} and signed k-increments by v_i in {-1,1}. Closure says sum(h_i)+k sum(v_i)=0. If sum(v_i)=0, the cycle lifts to a simple closed alternating unit-grid cycle via (x,y) -> x+ky. Simplicity of the image implies simplicity of the lift. The grid start set consists of lower endpoints of vertical edges. If sum(v_i) is nonzero its absolute value is at least 1 for m odd and 2 for m even. Thus a winding component requires m>=k for odd m, m>=2k for even m. Every component with m<k lifts, and every odd-cardinality fiber in L_k for odd k has at least k sites. For even k, every component and every A has even cardinality (reduce closure modulo 2). The odd-cardinality bound is sharp for odd k by A={0,...,k-1}.

## Sharp classification of the first useful fibers

Call A useful if A in L_k is nonempty but is not itself unit-tileable. Then:

| k | minimum useful cardinality | normalized minimizers (translate minimum to zero) |
|---|---:|---|
| 1 | 1 | {0} |
| 2 | none | none |
| 3 | 3 | {0,1,2} |
| 4 or k>=6 | 6 | {0,1,k-1,k+2,2k,2k+1} |
| 5 | 5 | {0,1,2,3,4}, {0,1,4,7,8} |

**Proof of minimum.** For k=1 every disjoint pair A,A+1 is already the desired unit matching. For k=2, take the least vertex t of B. Its unit partner is t+1, and its length-2 partners (of t and t+1) must be t+2 and t+3, respectively: no predecessor is available. The four vertices form an entire alternating cycle, with A-starts t,t+1. Remove them and repeat. Hence all A in L_2 are unit-tileable.

For k=3, a stronger exact description holds: all maximal occupied runs of A have length 2 or 3, with at least three empty positions between runs. Disjointness forbids a run of length >=4. The forced finite matching polynomial is (1-T+T^2)A(T), since (1+T^3)/(1+T)=1-T+T^2. A singleton run gives coefficient -1 at the following position, and this is the only negative pattern. If all runs have length >=2, any gap of one or two empty positions yields two occupied positions at distance three, forbidden. Conversely these runs and gaps guarantee disjointness and no negative coefficient, so the matching polynomial is binary by its product with 1+T equaling the binary occupancy. In particular A={0,1,2} is the unique smallest useful core.

For k>=4, any component with m<=4 must lift to the grid: odd m<k (and even m<2k) cannot wind. A two-edge-pair grid cycle (m=2) is a unit square whose vertical starts form a unit domino. A simple alternating cycle with m=4 is impossible. Its horizontal signs are either cyclically alternating, in which case the cycle lies in a two-column ladder and is a rectangle (alternation requires height one), or, after rotation/reflection, ++--. In the latter case the first and third vertical edges are in the same column. If v_2=-v_1, the third vertical edge starts at the first one's initial vertex. Otherwise v_2=v_1 and closure forces v_3=v_4=-v_1, so it ends at the first one's final vertex. Both contradict simplicity. Odd m<k is impossible because the sums of m signs cannot vanish. Thus for k>=6 and k=4 (odd m forbidden by parity), a useful fiber needs at least six starts. For k=5 it needs at least five.

For every k>=4 the displayed six-site A has A and A+k disjoint and B consists of the runs [0,1], [k-1,k+2], [2k-1,2k+2], [3k,3k+1], each of even length (adjacent runs can merge). A has two isolated sites for k>=4. For k=5 the displayed five-site words are checked directly. This proves sharpness.

**Uniqueness at the threshold.** A smallest useful A is a single alternating cycle: otherwise a useful component would have smaller cardinality. For k=4 or k>=6, m=6 and 2k>6, so both signed sums vanish. The finite grid classification consists of all 20 horizontal and 20 vertical length-six balanced sign words. Discard paths repeating a vertex among the 12 preclosure vertices, take the six vertical lower endpoints, and translate the x- and y-minima of the cycle to zero. The only normalized grid-start set is {(0,1),(1,0),(1,2),(2,0),(2,2),(3,1)}. Project via x+ky and normalize to get the displayed A. This is a fixed exhaustive 400-case exact classification, implemented in the checker, covering arbitrary k in the stated range without a diameter assumption. At k=5,m=5 the 1024 signed words with alternating increments 1,5 are likewise exhaustive, and the two normalized sets above are the only simple closed cycles.

## Consequences for four-direction core repair

- Replacing interval-fiber constraints by L_3 allows arbitrarily many disconnected runs per fiber, provided they have lengths 2/3 and separation >=3. At (4,5), the known Agent30 624-site core contains 18 length-four fibers, hence fails this test. At k>=4 useful fibers with 3 occupied sites are impossible. In particular k=5 or k>=6 offers a different constructive ansatz only if every useful fiber has at least 5 or 6 sites respectively, with exact smallest patterns above.
- Any four-direction C whose fibers lie in L_2 already tiles all five directions, so a two-step double does not produce a new residual example. Odd k can repair odd-cardinality fibers but only at mass >=k; even k cannot.
- For odd k the exact polynomial recurrence can also be encoded by the length-k alternating sum of a_i, plus disjointness. For even k the general finite-state recurrence remains valid. These are local constraints to use in future whole-core searches; they are not a proof of existence of a compatible C in the three-dimensional lattice.

A bounded Z3 exploratory search with movable sites near the 18 long fibers at (4,5), followed by an explicit fiber-domain encoding allowing disconnected L_3 words, found no witness within the tested restrictions. Several larger runs returned unknown/timeouts. No solver output is used in the theorem, and no global exclusion or residual solution follows. Further work should search for a different four-direction core whose useful Q-fibers are chosen from the finite language, or develop a genuinely new construction. Independent review and scoped priority pending.
