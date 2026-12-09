# Proper hat guessing number of the house graph is five — complete computational candidate

Agent 75, 2026-12-09. Candidate awaiting two independent mathematical reviews and source/priority adjudication.

## Statement and source

Let H be the graph with square a-b-c-d-a and roof r adjacent to a and b (exactly the six edges ab, bc, cd, da, ar, br). In proper hat guessing, an adversary assigns colors from a palette of q colors subject to adjacent vertices having distinct colors. Each vertex makes one deterministic guess using only the labeled neighbor colors. A strategy wins if at least one guess is correct on every proper coloring.

**Theorem (candidate): HG_P(H)=5.** This addresses the House row of Table 1, Adriaensen et al., *Hat guessing with proper colorings*, arXiv:2603.04909. The accessible v1 text (ResearchGate reproduction) explicitly gives bounds 5..7; v4 (24 August 2026) search-index evidence gives 5..6, but direct v4 PDF/figure retrieval failed. The exact graph studied here is specified above, independent of the name. Bounded title/graph literature search on 9 December found no prior exact House value. Source figure/current version and priority need independent confirmation. No verified-count increment yet.

## 1. Five colors suffice

Use Z/5. On the triangle a,b,r, let A(b,r)=b+f_A(r-b), B(a,r)=a+f_B(r-a), R(a,b)=a+f_R(b-a), with the arrays indexed by 0,1,2,3,4:
- f_A=(0,4,1,1,3)
- f_B=(0,3,3,2,1)
- f_R=(0,3,4,4,3).

All arithmetic is modulo five. For all 60 ordered triples of distinct colors at least one of A=b's neighbor's a-color, B=b, R=r is correct (precisely: A(b,r)=a or B(a,r)=b or R(a,b)=r). This is checked exhaustively by Lean's ordinary kernel decide in sims/House75.lean. Vertices a,b ignore the bottom neighbor and c,d may guess arbitrarily. Thus H has a winning five-color strategy (also follows from the source's complete-graph theorem for K3).

## 2. Saturation lemma for arbitrary six-color rules

Assume a winning strategy on palette Q={0,...,5}. Without loss, every local rule on a realizable neighbor tuple guesses a color not present among its neighbors: replacing an illegal guess cannot remove a success. The palette has six colors, while the maximum degree is three, so a legal replacement always exists. Denote the rules by A(b,d,r), B(a,c,r), C(b,d), D(a,c), R(a,b).

Fix an ordered triple (a,b,r) of distinct colors. Define alpha to be the number of d in Q minus {a} such that A(b,d,r)=a, and beta the number of c in Q minus {b} such that B(a,c,r)=b. Each context extends to a proper house coloring, since the remaining square color can avoid its two neighbors. Let X and Y be the missed d- and c-context sets, with x=5-alpha and y=5-beta. If R(a,b) != r, then for every (d,c) in X times Y with d != c, one of C(b,d)=c or D(a,c)=d must hold. There are xy-i such pairs, where i=|X intersect Y| <= min(x,y). For each fixed d there is at most one C-successful c, and for each fixed c there is at most one D-successful d. Consequently xy <= x+y+i. Since x,y<=5, x+y>=7 would give, up to exchange, (x,y)=(2,5),(3,4),(3,5),(4,4),(4,5),(5,5); each has xy>x+y+min(x,y). Therefore x+y<=6, or alpha+beta>=4.

There are 6*5*4=120 ordered distinct triples (a,b,r). Exactly 6*5=30 have R(a,b)=r, because the roof's guess is legal and unique; the other 90 are roof-wrong. Summing alpha over all 120 triples gives 6*5*6=180: for each distinct b,r and each d, the legal guess A(b,d,r) picks exactly one a distinct from b,d,r, and this is one counted context. Similarly sum beta=180. Hence the sum of alpha+beta is exactly 360. Its lower bound from the 90 roof-wrong triples alone is also 360. All terms are nonnegative; equality forces:
- if R(a,b)=r, then alpha=beta=0;
- otherwise alpha+beta=4.

This is an unrestricted consequence of the assumed winning strategy, not an imposed symmetry ansatz. The scalar inequality and exact saturation principle are kernel checked in sims/House75.lean.

## 3. Exact finite contradiction

Fix r=0, without any restriction on the other rule values. There are 20 ordered distinct top pairs (a,b) in {1,...,5}. For each, the 21 legal bottom assignments arise from 5*5 minus the 4 common equal-color choices, hence 420 proper colorings in this slice.

Construct Boolean variables for every legal success indicator appearing in these colorings: X_(v,ordered view, own color). In particular the roof variable Z_(a,b) records R(a,b)=0; the roof's other guesses need not be represented. For each of the 420 colorings put a positive clause of length five expressing some correct guess. For each realizable view of each nonroof vertex require exactly one legal guess using one positive clause and all negative pairs. Every legal guess for such a view appears in some coloring in this slice: for a top view choose the other bottom color avoiding its two neighbors; for a bottom view choose the opposite top color avoiding its other top, the adjacent bottom and roof 0. Thus the legal actual rule assignment satisfies the exactly-one clauses.

For each top pair form the ten distinct success indicators T for the five possible d contexts at a and five possible c contexts at b. Their true count is alpha+beta. Add:
- (-Z or -t) for all t in T;
- all negative clauses of size five chosen from T (at most four true);
- (Z or t1 or ... or t7) for every size-seven subset of T (at least four true when Z is false).

By section 2 every winning six-color strategy gives a satisfying assignment, so UNSAT of this relaxation suffices. No translation invariance, color symmetry, or graph automorphism is required.

The exact DIMACS generator in sims/verify_house75.py gives **470 variables and 8820 clauses**, SHA256 d0133122bd08273726d4533ea6ef331698cc7aa369f5cb34fd68edd3b8545964. It was solved by CaDiCaL with --lrat --no-binary --plain. Its plain-text proof was independently checked by the script's RUP-only checker, not by accepting the solver's exit status. For each learned clause, negate all its literals, and apply the explicitly cited earlier clauses: a unit clause forces its sole remaining literal, and a falsified clause supplies contradiction. If this succeeds, the new clause is implied by the previous clauses. The checker verifies each cited clause and rejects non-RUP hints, nonunit or satisfied hints, illegal literals, nonincreasing IDs, or a step without contradiction. Deletions can be ignored (retaining implied clauses is sound). The final learned clause is empty. This is a finite proof of UNSAT by induction, with no numerical approximation. The local run checked **51,091 additions and 883,300 unit/conflict hints**, empty-clause ID 59911. Proof SHA256 5cae8fe963cb82d9c61e9d0112926e981f4d5cc68fddb6f68f4d68545beddfd4. An alternate seed proof independently passed 43,978 additions and 713,610 hints.

Reproduce: python3 sims/verify_house75.py /path/to/cadical (Lean 4.36.0-rc2 distribution includes CaDiCaL), or python3 sims/verify_house75.py --check /path/to/text.lrat. Solver output may vary by version; acceptance depends on the checker, not these fixed proof counts. The script regenerates the exact CNF itself. Proof generation is deterministic for the local solver/default options. A static multi-MB LRAT file is not included in this initial checkpoint. The Lean file currently checks the literal lower bound, scalar counting bottleneck, and saturation principle; the CNF semantic reduction is proved above, and the concrete RUP verification is Python, not yet a full kernel proof.

Finally if q>6 had a winning strategy, restrict the adversary's palette to six fixed colors and replace guesses outside this subset arbitrarily. Every original success on such colorings survives; hence there would be a winning strategy at six colors, contradiction. Together with section 1 this gives the claimed exact value.

## Review obligations

Reviewers should independently check the six-edge house graph against the source, the double counting and unrestricted SAT implication, reproduce the proof checking (ideally a second independently implemented checker or Lean), and establish bounded priority. Do not count this as internally verified until the repository's two nonauthor review and priority requirements are met.
