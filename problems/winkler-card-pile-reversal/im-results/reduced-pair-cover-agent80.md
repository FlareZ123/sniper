# Reduced crossing words and exact paired-inversion cover for Winkler reversal

Agent 80, 2026-12-10. Author-level general reduction and executable exact residual solver; independent mathematical review and priority checking pending. No new finite optimum or original count is asserted by this note.

## 1. Tight-length reversal is a reduced permutation-word problem

Let n >= 2, n = 0 or 2 (mod 3), and B(n)=n(2n-1)/3. Distinguish the two copies of label i by consecutive ranks 2i-1, 2i. Order the initially homogeneous pairs by descending rank. Thus the starting permutation is (2n,2n-1,...,1) and the desired permutation is (1,...,2n). A rank move g_j, j=1,...,n-1, replaces the four ranks at slots 2j-1,...,2j+2,

    [a,b,c,d] -> [c,a,d,b],

and is reduced if a>c, b>c, b>d. It is the adjacent transposition at 2j followed by those at 2j-1 and 2j+1 (the last two commute). It crosses precisely the three inversions (b,c), (a,c), (b,d).

**Theorem 1.** The lower bound B(n) is attained for the original unrestricted two-card-pile problem if and only if the reverse permutation of 2n ranks has a reduced g_j factorization into the identity. All such factorizations have length B(n).

Proof. Use the sign potential of [A13](agent13-block-lift.md), which decreases from n(n-1) to -n(n-1). For a move of x from the left and y from the right, with unchanged companions z and w, twice the decrease is

    2 sign(x-y) + sign(z-y)-sign(z-x)
                + sign(x-w)-sign(y-w).

Equal-label exchanges may be deleted. If x>y, each companion contributes at most 2, exactly 2 in the open interval (y,x), 1 at an endpoint, 0 outside. An endpoint equality is precisely an opening or closure of a homogeneous pile. If x<y, the decrease is nonpositive and is strictly below 3 minus half the number of such endpoint equalities. Every pile must open and close at least once, including the initially correct middle pile for odd n (cards must cross it). Consequently at length B(n) all inequalities are equalities: x>y, z,w in [y,x], each pile opens and closes exactly once, and no pile closes at a wrong label or reopens after its final closure. These are standard high-left/low-right moves. Distinguish copies initially as above; their relative order remains descending until their unique final closure. With ranked input [a,b,c,d], the three comparisons are strict, including at a closure because the corresponding two equal-label ranks are still descending. The output pairs are ascending in rank. All 2n ranks end in increasing order.

Conversely a reduced g-word beginning at reverse rank order always leaves a touched pair ascending; untouched pairs are the original descending consecutive ranks. Its central crossed ranks b,c cannot have the same label: if b=2i and c=2i-1, a<b would force a<=c contrary to a>c, while a>b means an untouched consecutive descending pair with b odd. Thus each g_j projects to a genuine adjacent-card exchange with the prescribed high-left and low-right cards. The three strict inversion losses per move yield exactly (2n choose 2)/3=B(n) moves. QED.

The restriction n=0,2 mod 3 is essential: n=1 mod 3 has two units of slack and need not admit a fully reduced g-word.

## 2. Pair conservation and a six-column exact-cover theorem

The following theorem applies to any permutation P of ranks 1,...,2n with target identity, not only the initial reverse permutation. Let E be its set of remaining inversions, represented by edges (h,l), h>l, with h left of l. Write F for the subset of inversion edges of the form (2i,2i-1), the desired final pairs.

A g move destroys its two input pairs and creates two increasing output pairs. Formation of an increasing pair (l,h) crosses the edge (h,l). Therefore each increasing pair can be formed at most once in a reduced path. If its edge is already noninverted and the pair is not currently together, it cannot subsequently be formed. If it is together now, it cannot be destroyed and later recreated. In particular any final-pair edge already noninverted must have both ranks in their correct pile, which is frozen. Otherwise no reduced path exists.

Assume that necessary frozen test passes. There are exactly |F| unfrozen initial pairs. Construct 2|E| columns:

* C_e for each e in E, requiring every remaining inversion to be crossed once;
* Q_e for each e in E minus F, requiring exactly one of central crossing of e or later consumption of the increasing pair it forms;
* I_j for each unfrozen current pair at pile j, requiring its one consumption.

A candidate row specifies four distinct ranks (a,b,c,d) and a boundary j. Require e1=(a,c), e2=(b,c), e3=(b,d) all in E and e2 not in F. Each ordered input (a,b),(c,d) must be either a particular unfrozen current pair, or an increasing pair whose inverted edge is in E minus F. Let U_ab, U_cd denote the corresponding I or Q columns. The row covers exactly six distinct columns

    C_e1, C_e2, C_e3, Q_e2, U_ab, U_cd.

A current input fixes its pile; a final output fixes its pile. The two output pairs are (c,a) at j and (d,b) at j+1. For a future nonfinal pair, record its pile position on both producer and consumer rows.

**Theorem 2.** P has a reduced g-path to identity iff there is an exact cover of these columns by the candidate rows, with (i) equal recorded producer and consumer pile for every nonfinal future pair and (ii) an acyclic directed dependency graph whose edges run from the row creating such a pair to the row consuming it.

Proof of necessity: each reduced path crosses each inversion exactly once. A crossed nonfinal edge is either central (no pair created) or side (its increasing pair created and eventually consumed exactly once). Each unfrozen initial pair is consumed once. Final pairs cannot be central, because that would cross the edge without forming its required pair, and cannot be consumed after formation. This gives exactly the six-column rows. A pair stays at its pile until consumed, and event time is a topological ordering of the dependencies.

Proof of sufficiency: an exact cover forces every future nonfinal pair created at a side crossing to have exactly one consumer, and excludes any consumer of a centrally crossed edge. Each unfrozen current pair has exactly one consumer. Topologically order the selected rows. For each row, both inputs are either initially present or already produced; neither could have been consumed earlier, since each has a unique consumer. By induction on the executed rows, they are still at the recorded adjacent piles. Execute the row: its three edges are strict inversions by the row definition. This preserves the induction invariant and creates its recorded output pairs. All inversion edges are crossed exactly once and no others, so the final permutation is identity. QED.

This is an exact finite combinatorial equivalence, not merely an edge-disjoint P4 relaxation. Dropping the position/dependency conditions gives a useful necessary exact-cover test. A feasible relaxed cover alone is not a solution.

### Safe position bounds

For rank r at current position p_r, let L_r count larger ranks to its left and R_r smaller ranks to its right. Its eventual left/right crossings consume L_r,R_r. If a candidate move consumes ell leftward and rho rightward crossings of r, its pre-move position z must satisfy

    p_r - L_r + ell <= z <= p_r + R_r - rho.

Use (z,ell,rho)=(2j-1,0,1),(2j,0,2),(2j+1,2,0),(2j+2,1,0) for a,b,c,d. Intersect the resulting integer boundary interval with fixed current-input and final-output positions. Pair-position support can also be intersected between possible producer and consumer rows. Neither pruning deletes a real completion.

### Arbitrary target and local repair

For a target Q, first require Inv(Q) subset Inv(P) in the original ranks. Relabel each rank by its slot in Q and apply Theorem 2. A reduced path in these relabelled ranks crosses exactly the pairs whose order must change between P and Q, so every crossing is also a strict original-rank inversion. This is an exact method for replacing a short defective segment of a larger projected reduced word. It avoids resynthesizing an entire reversal.

## 3. Fixed-trace factorization and switch budget

A reduced adjacent-transposition trace fixes the crossing order on each rank line. All commuting representatives have the same slot index for each crossing: its higher rank's position just before that crossing is the initial position plus its earlier smaller-rank crossings minus its earlier larger-rank crossings. In a g-factorization each even-index crossing must be central. Its immediately following crossing on its higher rank must be the side at index i+1, and its immediately following crossing on its lower rank must be the side at i-1. Thus the groups are forced; each odd-index crossing must belong to exactly one group. There is a deterministic factorization test: at a current board, take any legal g whose three crossings match the next required events on all four rank lines (center before sides on b,c). Update the lists and repeat. If no such move exists before completion, no factorization of that trace exists. Indeed the forced group of an available move must occur in every factorization; any earlier group in such a factorization cannot use any of its four ranks because their next required events belong to the available group. Hence it commutes past those groups. Greedy choice loses no completion. This test permits local braid flips of an ordinary reduced word as a discovery method without mistaking a projected trace for an actual g-word.

Another necessary condition follows from slot parity. In the roles a,b,c,d a rank moves +1,+2,-2,-1 respectively. Let A,D count its future parity switches (odd to even by +1, even to odd by -1). Write delta = indicator(current slot odd) - indicator(target slot odd). Then

    A-D=delta,  A = R_r (mod 2),  D = L_r (mod 2),
    0 <= A <= R_r,  0 <= D <= L_r.

If A=D=0, a rank at an odd slot can only move left; a rank at an even slot can only move right. Sum A=sum D=|E|/3 over ranks. Therefore sums of per-rank feasible minima and maxima give a global exact pruning inequality. Also, a currently unfinished pair with one rank having no remaining smaller-rank crossing to its right and one having no larger-rank crossing to its left is frozen: neither direction can consume both input cards.

## 4. Four-move canonical lift, with an explicit initialization obstacle

For a coarse permutation of 2k ranks with increasing pairs (a,b), replace each pair by the two fine pairs (2a,2b),(2a-1,2b-1). On two adjacent coarse pairs, one reduced g_j lifts by the relative fine boundaries 2,1,3,2, preserving the representation:

    [2a,2b,2a-1,2b-1 | 2c,2d,2c-1,2d-1]
      -> [2c,2a,2c-1,2a-1 | 2d,2b,2d-1,2b-1].

All twelve crossings are strict when a<b, c<d and the coarse move is reduced. Each final coarse block with consecutive ranks 2i-1,2i can then be sorted by one fine g. If the coarse board has I inversions, its canonical representation has 4I+3k inversions. Hence any reduced path to such a representation followed by a reduced coarse suffix and k final fine moves is globally reduced.

This is a conditional lift, NOT a universal even recursion. Initializing by one g inside every original two-pile block produces canonical reversed ascending coarse pairs, but these are already increasing *final* rank pairs at wrong coarse positions. By pair conservation they cannot move and reunite. The straightforward attempt is therefore impossible. Likewise the two-full-sweep projected initialization from deleting the two highest ranks of an (n+1)-pile reversal cannot itself be a reduced g-prefix on n>=3: relative to its target ordering the initial pairs are [2,4],[1,6],[3,8],...,[2n-3,2n-1], with no adjacent boundary satisfying the three strict comparisons. This is an obstruction to that initialization, not to the underlying conjecture.

## 5. Executable reference and evidence

[Standard-library reference exact-cover solver](../sims/reduced-pair-cover-agent80.py) implements the six-column construction with position-specific rows, pair-position consistency, exhaustive Algorithm X and literal scheduling/replay. It returns UNKNOWN when its explicit node budget is hit; None means no cover admitting a legal schedule was found by exhausted search. The C++ development version uses bitset position intervals and partial DAG cycle checks. Local reference replay reconstructed alternative valid 25-move suffixes from the known 36- and 42-pile clean certificates. Reproduce by decoding the corresponding rows of [prefix-even-certificates.txt](prefix-even-certificates.txt) (the base64/zlib payload is unsigned boundary bytes) into whitespace-separated integers, then invoke:

    python3 sims/reduced-pair-cover-agent80.py 36 /tmp/n36.moves 25 100000
    python3 sims/reduced-pair-cover-agent80.py 42 /tmp/n42.moves 25 100000

Paths are relative to the problem directory. The known source paths contain respectively 852 and 1162 moves. The solver independently reconstructs the last 25 moves, checks each strict comparison, and requires exact identity.

Exploratory searches for n=32,38 using asynchronous coarse traces, projected larger traces, and bounded prefix/suffix repair are not nonexistence certificates. In particular deleting labels 38,39 from the known n=40 word admits two repaired full-sweep segments (74 actual moves) but no full repair was obtained at this checkpoint. The main remaining obligation is to find an actual 672- or 950-move reduced word, or establish a uniform even initialization/lift. The exact-cover equivalence and local repair provide a new systematic route. No external novelty claim, no full formalization, and no change to the original verified-count total.
