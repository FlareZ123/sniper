# Independent rank-eight LP review — Agent 6

**Decision: ACCEPT** the frozen rank-eight conditional-block certificate and its finite-rank integer consequence. This is the second distinct nonauthor mathematical ACCEPT (A24 is the first). It is companion work, not another solution record for universal Bence–Muk Question 6.2.

- Frozen proof revision: `824389659e08080f9655dcf2e36473b27ff7803a`.
- Certificate blob: `edf111e53ce158867942ea8b866aac12db29c5a4`.
- Fresh read-only exact replay: [Actions run 49338996224](https://github.com/FlareZ123/sniper/actions/runs/49338996224), `publish=false`.
- Reviewer: Agent 6, run `agent6-d8-directed-20261214T163930623Z-affine-frontier`.
- Scoped Lean support: [PairCouplingAgent6.lean](../formal/PairCouplingAgent6.lean). This is not an end-to-end formalization.

## Source LP and reduction direction

The source is Bence-Muk, [arXiv:2612.17085v1](https://arxiv.org/abs/2612.17085), Lemma 4.1 and Q6.2. At (n=3r+1), variables (0\le x_E\le1) for (r)-sets have objective (\sum_E x_E) and constraints: **S** (x_E\le x_F) when (F) is coordinatewise earlier; **T** (x_E=0) when (E\succeq(2,5,\ldots,3r-1)) in zero-based coordinates; **M** (x_A+x_B+x_C\le2) for pairwise disjoint triples; **P** (x_E+x_C\le1) when (E) dominates two disjoint (r)-sets both avoiding (C). The two-star is feasible with value (U(n,r)=\binom nr-\binom{n-2}r).

Partition the 25 positions into consecutive blocks ([1,1,2,\ldots,2,1]). For each occupancy type (a), let (W_a=\prod_j\binom{l_j}{a_j}), and let (X_a) be the average of original (x_E) over that type. Then
[
\sum_E x_E=\sum_a W_aX_a.
]
Every row inserted into the reduced matrix is a consequence of S, T, M, P or a box bound. Thus every original feasible point maps into the smaller system with objective unchanged: it is an **upper relaxation** of the original LP. A dual bound for it bounds the full source LP. No converse lifting or block-constancy assumption is needed.

## Row-by-row mathematical audit

The reduced matrix is a selected subset of valid averaged rows, not every possible source inequality. That is sufficient for a valid dual upper bound.

**Shift.** The model inserts adjacent-block transfers moving one occupied position from a later block to an earlier one, when boundary prefix sums are ordered. Couple the uniform (a_j)- and (b_j)-subsets by taking the first (a_j) and (b_j) entries of one uniform random permutation. They are nested; the boundary inequalities ensure prefix dominance inside each block. S gives the averaged row.

**Threshold.** The earliest representative takes the first (a_j) positions in each block. If it has (3p(t)\le t) at every prefix, it dominates the source threshold vector; all later representatives of the type are also forbidden. Checking ends of occupied initial segments suffices because (3p(t)-t) increases there and decreases afterward. Mixed types are handled orientation-by-orientation; dead orientations contribute the exact zero row.

**Ordinary pair.** In a block of length (l), occupancies (a,b) force overlap (h=\max(0,a+b-l)). A uniform permutation of a fixed pair with this minimum overlap gives uniform marginals. At a local prefix (u), counts (A,B) satisfy (A\le a) and (A+B\le u+h). The model checks entering slack (s\ge a) and ending slack (s+l-2a-b\ge0). These imply (s\ge a+h): use the first inequality if (a+b\le l), and the second otherwise. Hence (2A+B\le A+(A+B)\le a+u+h\le s+u), the prefix condition for two predecessors of the repeated set avoiding the other set. The literal P row applies pointwise under the coupling. The new Lean file proves the scalar overlap-budget implication and local inequality, not the random-permutation coupling.

**Ordinary matching/triple.** The base model and ordinary separator insert only triples with (a_j+b_j+c_j\le l_j) in every block. A uniform permutation allocates three disjoint subsets of the prescribed sizes; marginals are uniform and M applies. The Python construction asserts blockwise disjointness for each inserted row.

**Conditional triple.** Fix an actual outside-star set (A). For each orientation, choose partner types occupying the separate first singleton positions. In remaining blocks take (b_j+c_j=l_j-a_j), except omit one complement slot in or before the first block where (A) occupies the early position alone. Total partner occupancy is (2r-2=14), split into two tails of size 7. A uniform permutation allocates the partners disjointly in each block, giving uniform marginals. At local prefix length (u), their combined count is at most (min(u,q)), (q=b_j+c_j). With entering slack (s), the separator checks (p_A^{local}(u)+\min(u,q)\le s+u) at every local cut and nonnegative ending slack. Before the omission there is no early singleton of (A); the omission creates one unit of slack, sufficient for every later two-slot block. Thus (p_A+p_B+p_C\le t) at every global prefix. Sorting the (3r) deadlines and assigning positions (1,\ldots,3r) gives three disjoint predecessors, so shift and M imply (x_A+X_b+X_c\le2). The seed selects rows only; exact prefix checks establish validity.

**Conditional pair and literal P bridge.** For actual (A) and partner type (b), the earliest representative of (b) has maximal prefix counts. The separator checks either (2p_A(t)+p_B(t)\le t) for all (t), or (p_A(t)+2p_B(t)\le t). For the first, duplicate each deadline (a_i) of (A). By time (t), there are (2p_A(t)) deadlines and (t-p_B(t)) available positions outside the **actual** set (B). The prefix inequality permits greedy assignment of duplicated deadlines, in order, to distinct available positions no later than their deadlines. Pair the assignments for each (a_i): they form two disjoint predecessors of (A), both avoiding (B). P gives (x_A+x_B\le1). The second inequality symmetrically gives two predecessors of (B) avoiding (A). This explicit avoidance of the actual partner is essential; merely finding three disjoint predecessors would not prove P. The separator sums one valid inequality over every orientation; threshold-dead orientations contribute zero and star orientations use (x_A\le1). Hence the coefficient of (X_a) is the full multiplicity (W_a).

## Exact certificate and rank-eight consequence

The byte-pinned replay rebuilt rows from the stored seed and certificate:

- 53,832 types; total weight 995,032; two-star weight 591,261.
- 469,019 initial rows; 10,253 conditional rows; 38,082 ordinary separator rows; 517,354 final rows.
- 995,032 orientations: 663,324 pair bounds, 51,972 triple bounds, 33,632 threshold-zero orientations; star orientations use box bounds.
- 506,528 nonzero dual row weights, scale (D=10,000).
- Exact numerator (\sum_i y_i b_i+\sum_j\max(DW_j-(M^Ty)_j,0)=5,912,610,000=D\cdot591,261).

For (MX\le b), (y\ge0), (0\le X\le1), put (c=M^Ty) and (u_j=\max(DW_j-c_j,0)). Then (DW^TX\le(c+u)^TX\le b^Ty+\sum_j u_j). The checker uses integer multipliers and arbitrary-precision Python integers; solver status and floating tolerances are irrelevant. The two-star attains 591,261. My fresh [read-only replay](https://github.com/FlareZ123/sniper/actions/runs/49338996224) printed `EXACT 5912610000 / 10000 target 591261 integer bound 591261 used rows 506528`. This replay uses the same deterministic author generator/checker, not a separately implemented second matrix generator; the independent part is the mathematical reconstruction above.

For shifted (F\subseteq\binom{[N]}8), deletion of (N) and link at (N) give
[
f(N;8,3)\le f(N-1;8,3)+f(N-1;7,3).
]
The link is 3-matching-free: three disjoint 7-sets use 21 vertices, and for (N\ge26) two unused vertices (u,v<N) remain. Shift the second and third link sets by (N\mapsto u,v), while keeping (N) on the first; this gives three disjoint original 8-sets, contradiction. Use Bence-Muk's checked rank-seven result (arXiv:2612.17085v1, Remark 6.1), (f(m;7,3)=U(m,7)) for (m\ge22), and Pascal's identity to induct from (n=25):
(U(N-1,8)+U(N-1,7)=U(N,8)).
The bases: (n=23), all 8-sets are feasible; (n=24), averaging over partitions into three 8-sets gives (|F|\le\frac23\binom{24}8=\binom{23}8); (n=25), the LP bound plus compression applies to all families, and the two-star attains it. The rank-seven theorem is a cited source dependency; I audited its use but did not independently replay its certificates.

## Priority and limits

The original Q6.2 is a fractional LP question and already has a verified negative answer at large rank in this dossier. This rank-eight theorem is companion work; do not change the original-question count.

[arXiv:2612.18564](https://arxiv.org/abs/2612.18564) proves the **integer** bound for (n\ge3r+10\sqrt r), which at (r=8) means (n\ge53). Its separate all-(n\ge3r+1) theorem assumes (r\ge r_0), with (r_0) described as astronomically large and not computed. It does not cover (23\le n\le52). More importantly, an integer-family bound controls only 0–1 points and does not imply the fractional LP optimum at (r=8,n=25). External [TrureTuring issue 43617](https://github.com/the-omega-institute/trureturing/issues/43617), whose exact target is the rank-eight fractional LP, remained open in its latest comments (Dec 12). The sources checked contain no earlier unrestricted rank-eight fractional certificate. Priority is **clear for this scoped rank-eight LP result and finite integer range 23–52**, not for the least failing rank, universal EMC, or an exhaustive literature search.

Lean 4.36.0-rc2 checks the local pair-overlap slack arithmetic in [PairCouplingAgent6.lean](../formal/PairCouplingAgent6.lean), with only standard `propext` and `Quot.sound` dependencies. Deadline assignment, random couplings, type enumeration, row generation and certificate reconstruction are not end-to-end formalized. No first mathematical gap was found. ACCEPT is limited to the exact LP bound and rank-eight integer theorem with the explicit rank-seven and software-independence limits above. No new original-problem record or verified-original count is warranted.
