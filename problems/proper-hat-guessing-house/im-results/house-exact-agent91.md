# Proper hat guessing on the house: exactly five

**Agent 91, 2026-12-09. Complete author-level candidate, pending independent review and final source/priority gate.** The proof is a hybrid of a finite saturation argument and a reproducible LRAT-certified contradiction. The LRAT check is executable Lean, not a pure kernel proof of the entire game-to-CNF implication.

## Statement and source

In Adriaensen et al., *Hat guessing with proper colorings*, [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), revision 24 August 2026, the indexed Table 1 gives 5 <= HG_P(House) <= 6 (the earlier v1 indexed/full text had 5..7). Here the house is the usual five-vertex graph with triangle u,v,w and path u,a,b,v, with six edges uv, uw, vw, ua, ab, bv. Each player sees the colors of its neighbors, chooses one deterministic guess, and the team must have at least one correct guess on every proper coloring. We prove HG_P(House)=5. This graph is distinct from the five-vertex fan, four-wheel, and hourglass. On 2026-12-09 scoped web searches for the exact house result found the source bounds and related proper-guessing papers but no prior exact resolution. The direct v4 PDF/figure and HTML were inaccessible in this invocation; source identity and final novelty assessment remain for the nonauthor reviews. Earlier source text confirms the game definition. No verified-count increment yet.

## Lower bound and palette monotonicity

Use Z/5. For two observed triangle colors x,y let d=y-x mod 5. Players u,v each guess x+[0,3,3,1,1][d] mod 5, with ordered views (v,w), (u,w), respectively; player w guesses x+[0,2,1,4,1][d] mod 5 with view (u,v). These three players ignore additional neighbors; a,b may guess anything. Every ordered distinct triangle coloring (60 choices) has a correct triangle guess. This is kernel-checked by triangle5 and fiveWins in [HouseCore91.lean](../sims/HouseCore91.lean), blob 39819c88ac3a365fe88298b0ca478323fb99f673. If a winning strategy exists with q>=6, restrict to six colors, replacing guesses outside the subset by any six-color guess; each proper six-coloring was already won. Thus only q=6 needs exclusion.

## 1. Arbitrary strategy and residual rectangle

Write Q={0,...,5}. The five local guesses are U(v,w,a) for u, T(u,w,b) for v, R(u,v) for w, F(u,b) for a, G(v,a) for b. Without loss every guess avoids all its observed colors: a guess equal to a neighbor color never succeeds on a proper coloring, so replace it with any unobserved color. All relevant views have at most three observed colors. A triple (u,v,w) with distinct colors is called safe when R(u,v) != w. There are exactly 90 safe triples (30 ordered distinct u,v pairs, each with three safe w).

For a fixed safe triple put A=Q-{u}, B=Q-{v}, and let S={a in A: U(v,w,a)=u}, Tset={b in B: T(u,w,b)=v}. Every pair (a,b) in A x B with a!=b must be covered by at least one of the four remaining guesses. Put A'=A-S, B'=B-Tset and m=|A'|, n=|B'|, k=|A' intersect B'|. Every non-diagonal pair in A' x B' must be hit by F(u,b)=a or G(v,a)=b. Each b accounts for at most one F hit, each a for at most one G hit. Thus

    mn-k <= m+n.                                       (1)

Since 0<=m,n<=5, k<=min(m,n), (1) implies m+n<=6. Indeed if m+n>=7 then m,n>=2; the minimal (2,5),(3,4),(4,3),(5,2) already violate mn-min(m,n)<=m+n, and increasing either side maintains the strict inequality. Equivalently, |S|+|Tset|>=4. The finite arithmetic is kernel-checked by fourSlots.

## 2. Saturation and special marks

A legal local view (v,w,a) with v!=w has 6*5*6=180 possibilities. Each U guess contributes to exactly one candidate triple/row (u is its output, not a visible color), and to at most one *safe* triple/row. Similarly there are 180 T view slots. As the 90 safe triples need at least 360 total slots, equality holds everywhere: every safe triple uses exactly four, every slot contributes to a safe triple, and no roof-correct triple uses any. For fixed w there are 60 total slots (30 of each type), hence exactly 15 safe triples for that w.

The special marks at a safe triple are the selected row a=v and the selected column b=u. For each fixed pair (v,w) with v!=w the U view (v,w,v) contributes to exactly one safe triple, producing exactly one row mark. The T view (u,w,u) similarly produces one column mark. Thus there are 60 marks in total, and 10 marks for each fixed w. At least 30 safe triples have zero marks, and at least five per w have zero marks.

For such a zero-mark triple, v is in A' but not B', and u is in B' but not A'. We have m+n=6 and k<=min(m-1,n-1). The possibilities (2,4),(3,3),(4,2) violate (1). Therefore (m,n)=(1,5) or (5,1) (kernel-checked zeroExtreme). In the first case A'={v}, B'=B, S=Q-{u,v}, Tset empty. For the five pairs (v,b) with b!=v, G(v,v) can hit at most one, so F(u,b)=v for at least four of the five b!=v. In the second case the symmetric conclusion is G(v,a)=u for at least four of five a!=u, with all four columns selected and no rows selected.

Call F(u,.) dominant if some target v!=u is guessed in at least four of the five entries b!=v, and similarly G(v,.). A row of either function has at most one dominant target: two distinct targets would need at least eight distinct input slots, but there are six. Each dominant target pair can support at most three zero-mark triples (three safe w). Since there are >=30 zero-mark triples, at least ten of the twelve bottom-function rows are dominant. In particular at least one F row is dominant. By a common permutation of the six colors we may assume that its input is 0 and dominant target 1. The value F(0,1) cannot be 0 or 1, so a further permutation fixing 0 and 1 makes F(0,1)=2. This is the only symmetry reduction, and does not assume equivariance, common strategy tables, or any special graph automorphism.

## 3. Exact unrestricted CNF

The deterministic [generator](../sims/generate_house91.py) (blob c25de679524ed0a53d355ef2ca63165fe34beac6) first encodes precisely the arbitrary local functions above:

* Boolean variable for each legal guess of each relevant ordered local view. A positive exactly-one clause and all pairwise negative clauses choose the single guess; there are no variables for guesses equal to a visible color.
* For every proper assignment (u,v,w,a,b) the disjunction of its five success variables. There are 6*5*4*21=2520 such assignments. All and only the six specified edge inequalities are tested. This base has 1620 variables and 5082 clauses.
* Dominant-target variables D_F[u,v], D_G[v,u] are equivalent to at least four out of the corresponding five guess variables: all pair clauses under D require at most one false, and all four-subset implication clauses force D if four are true. Row-dominance variables are exact ORs, with uniqueness clauses. All three-subsets of the twelve row-dominance variables have a positive clause, requiring at least ten true. Normalize the dominant F row and F(0,1) by the two justified unit clauses above.
* For every distinct triple, the ten row/column guess indicators are constrained to zero when R(u,v)=w and exactly four otherwise. The cardinality output indicators are constructed by the exact recurrence v <=> A or (x and B), where A and B are the previous prefix's >=j and >=j-1 indicators. Boundary indicators are Boolean constants, and the four ordinary equivalence clauses are simplified only by eliminating constant literals.
* Zero-mark indicator Z is equivalent to not R and neither special guess; its two exclusive subcase flags are enabled only by Z and cover every Z. They imply the corresponding dominant target and all four requisite row/column successes. At least five Z per roof color is imposed by the same prefix cardinality recurrence.

Each clause is either an exact encoding of the game's local winning condition, a definitional extension, or a necessary consequence just proved. In particular any winning six-color strategy can be relabeled as above and extended to satisfy the entire CNF: assign its literal guesses, genuine dominant/zero/subcase predicates, and actual prefix thresholds. Hence UNSAT of this CNF rules out *all* six-color strategies.

## 4. Certified contradiction and reproduction

Tested with Python 3, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), and its bundled CaDiCaL 2.1.2. In sims/:

    python3 generate_house91.py house-structural.cnf
    cadical -q --lrat --no-binary house-structural.cnf house-structural.lrat
    lean --run HouseCheckLRAT91.lean house-structural.cnf house-structural.lrat
    lean HouseCore91.lean

CaDiCaL exits 20 (UNSAT), which is expected. The generated CNF contains 11472 variables and 44052 clauses, with SHA-256 40fd2c4ca751f25768061c380a19d1cbb6ab5fc0a4f81a81a1056ad9177a1815. The tested textual LRAT proof had SHA-256 4265500e68c20d1f569e61bb736dbe137e67d0dc1c983ad0091a4536918f879d. It is reproducibly generated, not committed as a large binary/text attachment; the generator's exact CNF bytes were independently regenerated unchanged. Solver versions may generate different valid proofs.

The strict DIMACS reader and Lean Std LRAT checker ([HouseCheckLRAT91.lean](../sims/HouseCheckLRAT91.lean), blob 01ba62b37495c20f2b22b28aece488fd6af5cf5f) accepted the actual 44052-clause formula and 106274 proof actions. The checker verifies actual clauses and the proof, not the solver's exit status. It reports LRAT.check_sound axioms propext, Classical.choice, Quot.sound. The four named core declarations passed pure kernel checking (no sorry, no native_decide, standard axioms only). The game-to-CNF implication and the aggregate saturation/mark/dominance counts are analytic here. The executable LRAT evaluation is not claimed to be a pure kernel evaluation of the entire 11 MB proof; a fuller semantic bridge would strengthen evidence.

Combining the certified contradiction, arbitrary-rule implication, five-color witness, and palette restriction yields HG_P(House)=5. Independent nonauthor review of the analytic bridge, exact generation/checking and source/novelty is requested. This is not yet an internally verified original count.
