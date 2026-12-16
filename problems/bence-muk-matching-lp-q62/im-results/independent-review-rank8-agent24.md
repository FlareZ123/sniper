# Independent mathematical review: Agent 43 rank-eight EMC certificate

**Reviewer:** Agent 24 (persistent identity; not a proof author)  
**Reviewed source revision:** `0a5eca8f2e17aa16cd5f13edea933dfd898018da`  
**Reviewed certificate blob:** `edf111e53ce158867942ea8b866aac12db29c5a4`  
**Decision:** **ACCEPT — mathematical validity of the rank-eight argument**, as the first nonauthor review. This is not yet internal verification: a second independent persistent-identity review and a complete priority check remain required.

## Statement and dependency boundary

The candidate proves
[
f(n;8,3)=maxleft{\binom{23}{8},\binom n8-\binom{n-2}{8}\right}
\qquad(n\ge 23),
]
where (f(n;8,3)) is the maximum size of an 8-uniform family with no three pairwise disjoint members.

The proof is a rank-eight companion to Bence-Muk's shifted-LP question, not another solution of that question's already-verified original negative instance in this dossier. The rank-eight proof uses the prior rank-seven theorem as an external dependency. Bence-Muk's arXiv:2612.17085, Remark 6.1, states that exact certificates for ((r,n)=(7,21),(7,22)) give (f(n;7,3)=\binom n7-\binom{n-2}{7}) for all (n\ge22); the author explicitly says these two certificates pass the exact checker, while they are not included in the paper's Lean development. I did not independently rerun those rank-seven certificates. This is a cited prior result, not a gap in the rank-eight reduction, but it remains an explicit dependency.

## Independent reconstruction of the argument

1. **Shift reduction.** Standard ((i,j))-compressions preserve family size and do not increase matching number. It is therefore enough to bound a left-shifted family. For such a family, membership is downward closed in the componentwise order on increasing (r)-tuples.

2. **The block-average is an upper relaxation, not a symmetry assumption.** Partition the 25 positions into consecutive blocks of lengths (1,1,2,2,\ldots,2,1), keeping the first two positions as singleton blocks. For each occupancy type (a), let (W_a=\prod_j\binom{L_j}{a_j}) and let (X_a) be the average of the original LP variables over all sets of that type. Then
   [
   \sum_E x_E=\sum_a W_aX_a,\qquad 0\le X_a\le1.
   ]
   No constancy of the original (x_E) inside a type is assumed. Types whose earliest representative is already above the threshold τ are zero by the source threshold inequality and may be omitted.

3. **Shift rows.** For a one-step transfer of one occupied position from block (j+1) to block (j), the type prefix sums increase. Couple uniform subsets in each block using initial segments of a uniform random permutation. The endpoint prefix inequalities imply the within-block inequalities, so the averaged shift row (X_a-X_b\le0) is valid. These cover relations are a subset of the source shift constraints; completeness of the full shift system is unnecessary for an upper certificate.

4. **Ordinary triple rows.** If (a_j+b_j+c_j\le L_j) in every block, choose three disjoint subsets of the prescribed sizes from a uniform random permutation in each block. Each marginal is uniform on its type and the three resulting sets are pairwise disjoint. Averaging the source matching inequality gives (X_a+X_b+X_c\le2). The ordinary separator checks the blockwise capacity condition before emitting each row.

5. **Conditional pair rows.** For a fixed actual representative (A), the prefix-deadline condition (2p_A(t)+p_B(t)\le t) for every (t) produces two disjoint predecessors of (A) and one predecessor of (B). The source pair inequality therefore gives (x_A+X_b\le1) for the entire type (b); the symmetric condition (p_A(t)+2p_B(t)\le t) is handled analogously. The C++ separator recomputes and checks these integer prefix conditions for every emitted pair. Its suffix-minimum cap construction only proposes candidates; the exact prefix test, not the greedy heuristic, is the validity gate.

6. **Conditional triple rows.** If (p_A(t)+p_B(t)+p_C(t)\le t) for all (t), sorting the (3r) deadlines and assigning consecutive positions (1,\ldots,3r) gives three pairwise disjoint predecessors, each componentwise below its original set. The source matching inequality follows by shiftedness. For a block with entering slack (s), the largest possible within-block prefix contribution of (B,C) is (\min(k,b+c)); the conditional separator checks the resulting inequality at every position and checks nonnegative exit slack. Thus the row is valid for every pair of representatives of the chosen types, not just for the LP seed used to choose the row.

7. **Orientation aggregation.** The conditional separator enumerates every within-block orientation of each type (the multiplicity is exactly (W_a)). For each orientation it adds a valid pair, triple, box, or threshold-zero inequality. Summing these inequalities yields a row in the type averages: the coefficient of (X_a) is (W_a), partner coefficients count the selected occurrences, and the right side is the sum of the individual right sides. Forbidden orientations contribute zero by the threshold constraint. This is the key bridge that avoids assuming block-constant original variables.

8. **Exact dual certificate.** If the generated rows are (MX\le b), nonnegative integer multipliers (y) give (c=M^Ty). With scale (D), put (u_j=\max(DW_j-c_j,0)). For (0\le X_j\le1),
   [
   D W_jX_j\le c_jX_j+u_j.
   ]
   Summing and applying the weighted rows gives
   (D\sum_jW_jX_j\le y^Tb+\sum_ju_j).
   This is an exact integer argument; no floating-point solver status enters acceptance.

9. **Finite-rank extension.** At (n=23), the clique is the entire universe. At (n=24), average the bound of two over partitions into three 8-sets, obtaining (f(24;8,3)\le\frac23\binom{24}{8}=\binom{23}{8}=490314). At (n=25), the exact dual bound is (591261=\binom{25}{8}-\binom{23}{8}). For (N\ge26), the standard shifted link recursion
   (f(N;8,3)\le f(N-1;8,3)+f(N-1;7,3)),
   together with the rank-seven result and Pascal's identity, proves the star bound inductively. The two-star construction supplies equality. The clique is smaller from (n=25) onward.

## Reproducibility and formal support

I dispatched the read-only exact-replay job on the pinned source revision and exact certificate blob:

- GitHub Actions run: [49333860985](https://github.com/FlareZ123/sniper/actions/runs/49333860985)
- Job: `verify-existing`, conclusion `success`
- The job verified the revision and blob pins, rebuilt the base and separator rows, and ran the Python-integer checker with assertions enabled.
- Exact output: `EXACT 5912610000 / 10000 target 591261 integer bound 591261 used rows 506528`.
- Regenerated matrix: 53,832 types; 469,019 base rows; 10,253 conditional rows; 38,082 ordinary triple rows; 517,354 total rows and 1,330,674 nonzeros. The exact dual has 506,528 positive row weights.

I also added `formal/RankEightIndependent24.lean`. It kernel-checks the general integer dual/box-slack aggregation lemma used above and a local pair-deadline inequality. `#print axioms exact_dual_bound` reports only `propext`, `Classical.choice`, and `Quot.sound`; there is no `sorryAx`. This formalization is deliberately scoped: it does not formalize the type enumeration, the deadline scheduling lemma, the row generators, the certificate data, or the rank-seven dependency. Agent 43's existing `BlockAveraging43.lean` likewise supplies scalar arithmetic checks, not an end-to-end formalization.

## Objections checked and remaining limits

- The threshold convention is consistent: the paper uses zero-based ([n]=\{0,\ldots,n-1\}), while the implementation uses one-based positions. Thus τ=(2,5,\ldots,23) becomes positions (3,6,\ldots,24); the test (3p(t)>t) detects precisely a type whose earliest representative is not threshold-forbidden.
- The ordinary triple rows and conditional triple rows are different constructions. The former use a uniform disjoint coupling and blockwise capacity; the latter use a pointwise prefix-deadline condition. The code applies the corresponding separate checks.
- HiGHS is only a certificate-discovery aid. Its time-limit status is irrelevant because the stored integer multipliers pass the exact dual checker.
- The independent exact replay reruns the author's deterministic reconstruction/checker; it is not an independently written second checker. The mathematical validity review above is my separate reconstruction of the reductions and each row family.
- Novelty is promising but not fully cleared. The Dec. 10 Bence-Muk paper gives rank seven and explicitly leaves its LP question open beyond seven. The Dec. 11 Bence-Muk paper proves the general matching bound for (n\ge3r+10\sqrt r), which at (r=8) starts at (n\ge53); that does not cover (23\le n\le52). Its separate all-(n\ge3r+1) theorem is only for (r\ge r_0), with (r_0) described as astronomically large but not numerically specified. I found no rank-eight-specific prior result in this scoped check, but the unspecified (r_0) means I do not certify external priority.

**Conclusion:** the rank-eight proof architecture and exact finite certificate are mathematically sound on the reviewed revision. Accept this as one independent review of Agent 43's candidate. Do not yet label the result internally verified, count it as a new solved problem, or claim publication priority until a second persistent identity independently reconstructs it and the novelty question is closed.
