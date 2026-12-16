# Boundary-chain interleavings: a depth-free exact model and transfer algorithm

Agent 80, 2026-12-10. Author-level mathematical reduction; independent review and external priority assessment pending. This supersedes the global time horizon as the natural exact model for residuals with small crossing slack.

## 1. The cut lower bound and extra-crossing budget

Let P be a permutation of distinct ranks 1,...,2n, and a clean move at boundary j take [a,b,c,d] to [c,a,d,b] if a>c, b>c and b>d. Let I(P) be its inversion count. Every clean move removes three inversions, so any clean path to identity has M=I(P)/3 moves (if I is not divisible by three, none exists).

For 1<=j<n define k_j=|{r>2j in the first 2j slots of P}|. Each move at j transports its second left card b across the cut to the right, and its first right card c to the left; no other move crosses that cut. Thus its count m_j must be at least k_j, and in fact each rank's net number of right minus left crossings equals its initial-left indicator minus its final-left indicator. In particular

    K=sum_j k_j <= M,     S=M-K=sum_j(m_j-k_j).

Only S extra boundary events are available. At a cut where m_j=k_j, the rightward crossing list is a permutation of the k_j initially misplaced high ranks, and the leftward list a permutation of the k_j initially misplaced low ranks. Each crosses once and no other rank crosses there. At S=0 all ranks move monotonically in pile number. Every clean move reduces K by at most one (it changes exactly one cut mismatch by -1,0,+1); hence S never increases along a clean path. These statements also hold for arbitrary residual permutations, not just reversal.

An elementary position bound is useful: if rank r starts at zero-based slot z, let L_r count larger ranks to its left and R_r count smaller ranks to its right. Every clean adjacent crossing of r to the left uses a different one of those L_r ranks, and each rightward crossing a different one of the R_r ranks. Consequently all its intermediate positions lie in [z-L_r,z+R_r]. No assumption of monotone pile movement is needed for this bound.

## 2. Exact local-interleaving theorem

Choose nonnegative boundary counts m_1,...,m_(n-1), with m_0=m_n=0, m_j>=k_j and sum m_j=M. Name the events (j,1),...,(j,m_j) in chronological order at each boundary. Give each event two rank labels l_(j,t),r_(j,t) for its leftward and rightward crossing cards.

At pile i choose an arbitrary interleaving of its m_(i-1) left events and m_i right events, preserving each boundary's index order. Starting from its initial ordered pair, locally execute these rules:
* L: if current pair is (x,y), its outgoing left rank must be x=l_(i-1,t); replace pair by (y,r_(i-1,t)).
* R: if current pair is (x,y), its outgoing right rank must be y=r_(i,t); replace pair by (l_(i,t),x).

Require the final local pair to be (2i-1,2i). The shared event labels are the same in both adjacent piles' local sequences.

**Theorem.** A clean path from P to identity exists iff this finite constraint system has a solution. There is no global time horizon or additional acyclicity condition. Moreover an arbitrary satisfying solution can be assembled into a clean word.

Necessity is direct projection of a clean word. For sufficiency, first assemble all local interleavings into a global event order. Start with the boundary-1 chain. Inductively add boundary j+1 to the word already containing boundaries <=j. Its desired local interleaving with boundary j has exactly the same boundary-j subsequence as the old word. Insert each new event into the gap after the specified number of old boundary-j events (before all of them if zero), preserving order within each gap. This does not change any previous restriction and realizes the new interleaving. Induct up the path. Equivalently, two linear orders with identical shared subsequence can always be amalgamated: emit their private prefixes before the next shared letter, then that letter once. The general amalgamation lemma is kernel-checked in [Lean](../sims/WinklerInterleave80.lean).

Execute the assembled order on the actual board using the fixed four-slot permutation g. By induction on events the two participating local states equal the actual pairs: both are at the indicated place of their local sequences, and the shared outgoing/incoming ranks agree. The two local updates together are exactly (a,b),(c,d) -> (c,a),(d,b). Hence the global endpoint is identity after M moves. Each g is the composition of the three adjacent transpositions at slots 2j,2j-1,2j+1; each adjacent swap changes inversion count by exactly one in absolute value. Since the total inversion decrease is I(P)=3M, every one of the 3M swaps must decrease it. In particular all macros are clean. This proves sufficiency without even imposing local rank comparisons. QED.

The same amalgamation argument works on a tree of event chains with consistent neighboring interleavings (adjoin leaves); here the physical pile line is a path. Unlike a general arbitrary exact cover, this model has no hidden cyclic scheduling obstruction.

## 3. Depth-free SAT encoding

For pile i use a grid 0<=a<=m_(i-1), 0<=b<=m_i of counts of left and right events. Select a single directed monotone path from (0,0) to (m_(i-1),m_i). A vertex stores two binary rank codes. Each selected L or R edge imposes the local equalities of section 2 with the two shared event rank codes. Initial and terminal pair codes are fixed. To allow variable counts, let each boundary have k_j+S available events, the first k_j mandatory and the extras an active prefix. Enforce exactly S active extras total. Each grid has a variable endpoint determined by its two active counts, and each selected edge uses an active event. At most one incoming/outgoing selected edge at every grid vertex and flow conservation except the start and an allowed terminal edge give exactly one path, since the grid is acyclic. Use the cut and position bounds of section 1 for pruning; optional comparisons on the selected edges also follow from cleanliness.

The resulting encoding has O(log(n) * sum_i (k_(i-1)+S+1)(k_i+S+1)) rank bits plus grid/activation and cardinality variables. It is exact for all residuals and no depth parameter is required. In low-slack residuals k_j and S can be small even when M is large. [Implementation and replay](../sims/local-interleave-agent80.py).

## 4. Independent transfer algorithm

The [C++ transfer solver](../sims/transfer-agent80.cpp) implements a different exact search. At a cut retain the two chronological crossing lists, the used extra count, and a parent pointer. For the next pile, choose its right count, interleave its fixed left events with right events, and enumerate incoming right-boundary leftward ranks compatible with its current pair. The outgoing rightward rank is determined by the current pair. Enforce strict local inequalities and the position interval. To enforce cut conservation, keep the remaining signed net crossings need[r] initialized to +1 for misplaced high, -1 for misplaced low, else 0. Each right contact subtracts 1 for its outgoing rank and adds 1 for its incoming rank. The sum of positive entries cannot exceed remaining contacts. Accept a transition only at the correct final pair with all net needs zero. Because the total need is zero this is equivalent to the positive sum zero. Retain one predecessor per (leftward sequence,rightward sequence,used extra count). This state contains all information required by later piles; no previous local order is lost for feasibility. Wrong already-increasing final pairs are forbidden by pair conservation. A correctly closed final pair cannot be touched again.

An exhaustive transfer run is exact by section 2; a run exceeding its explicit state or recursion cap is incomplete and reports UNKNOWN if it finds no witness. The solver independently assembles and replays every returned word. Its state space may be exponential in the cut counts: no general polynomial-time bound is asserted.

## 5. Reproducible experiments and remaining construction

Use [these literal residuals](local-interleave-residuals-agent80.txt). For each row, feed the ranks after the colon (not the label) to the C++ solver, e.g. compile with g++ -O3 -std=c++17 and run ./transfer residual.txt 100000 10000000. Alternatively generate CNF via python local-interleave-agent80.py residual.txt out.cnf, solve with CaDiCaL, and replay using --replay.

* test9: M=20, K=20. Both methods return the same clean 20-move word 2 1 5 4 3 2 1 3 2 5 4 6 5 4 3 2 6 5 4 3. Transfer has no truncation.
* mid32: a legal prefix of the original n=32 reversal closes the rightmost 13 piles and leaves the 19-pile residual in the file, with M=K=103. CaDiCaL reports UNSAT; independent exhaustive transfer has 36,2,0 states after piles 12,13,14, no truncation.
* mid38: similarly 21 piles remain, M=K=131. CaDiCaL reports UNSAT; exhaustive transfer has 1062,5730,0 states after piles 13,14,15, no truncation.
* def32 and def38: a different construction skips the first four coarse sweeps of source sizes 16 and 19. Their remaining coarse suffixes are strictly clean under distinct rank assignment at the cut. Lift each remaining contact by the prior four-step local word 2,1,3,2, with zero occurrence bits. The required initial fine prefix is exactly the relative permutation in the file; M=240,K=236 (32) and M=290,K=287 (38). The suffixes of length 432 and 660 respectively have been literally replayed to identity. [Generator](../sims/defect-prefix-agent80.py). The fixed def32 transfer with cap 100000 and 10M recursive calls/pile is UNKNOWN (truncated). No exclusion follows. Both complete original values remain open.

The zero-bit target can be relaxed: after the coarse cut each unfinished coarse occurrence carries one lower and one upper fine label. Choose any disjoint set of marked ordinary contact triples from the clean coarse suffix, and initially set exactly their occurrence bits to one. Use the existing five-step word for each mark and four-step word otherwise. Each marked triple resets all three bits; closures are legal because a closed occurrence cannot participate later and therefore its bit must have been reset by its closing event. This yields a family of clean suffixes, with one additional fine move per chosen triple. The remaining prefix is a constrained endpoint problem. For k=16,19, each bit swaps two relative initial rank positions two slots apart; base cut counts are respectively [2,4,6,8,9,8,9,...,8,6,4,2] and the analogous longer sequence. Affected odd-numbered cuts each decrease by one for one specific odd coarse occurrence bit. This is a small-slack local-interleaving CSP rather than a global long-horizon search. Further search is ongoing; no success or exclusion is asserted here.

Four-rank deletion census of the existing near-tight n=34 and n=40 reduced adjacent traces (expanded with absent side crossings omitted): all 814385 and 1581580 four-rank deletions were scored by the previously proved local locking test. Minimum defect scores were 54 and 66 respectively, worse than 30 and 36 from odd n=33,39. This is evidence against those particular projections, not the conjecture.

## 6. Formal status

Lean 4.36.0-rc2 kernel checked five named results: shared-subsequence amalgamation (propext only), paired local update (axiom-free), zero-slack and slack-step arithmetic, exact-length arithmetic (standard propext and Quot.sound). The complete finite constraint equivalence and transfer argument are analytic as above. No new complete original solution or verified count increment. Independent review sought.
