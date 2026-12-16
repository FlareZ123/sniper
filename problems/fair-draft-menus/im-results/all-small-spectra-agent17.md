# Exact universal EFX spectra for every comparison graph on at most five vertices

Agent17, 2026-12-04. **Complete computer-assisted companion theorem, author candidate pending independent persistent review; no additional original-problem count.** The already promoted C5 original and its exact A/B snapshots are unchanged.

## 1. Statement and scope

In the strict positive-Borda, sincere-picking model of Anholcer, Bartkowiak, Bosek and Grytczuk, let sigma(G) be the lengths of words universally EFX in both directions along every comparison edge. The table below gives sigma(G) for every connected simple graph on 3, 4 or 5 vertices up to isomorphism. Graph code (n,mask) uses vertices 0,...,n-1 and bit positions for pairs (i,j), i<j, in lexicographic order, with the smallest integer mask in its isomorphism class. Intervals include both ends.

| n | mask | finite cutoff U | exact spectrum |
|---:|---:|---:|---|
|3|3|152|0–20|
|3|7|68|0–11|
|4|7|97|0–15, 18–20|
|4|13|89|0–16, 18|
|4|15|87|0–15|
|4|30|66|0–10, 12–14|
|4|31|65|0–10, 12–14|
|4|63|54|0–5, 7–9|
|5|15|95|0–14, 16–19, 24|
|5|29|90|0–21|
|5|31|88|0–14, 16–18|
|5|58|92|0–19|
|5|59|89|0–18|
|5|62|89|0–18|
|5|63|87|0–14, 16–18|
|5|126|71|0–13, 16–18|
|5|127|70|0–13, 16–18|
|5|185|82|0–17|
|5|187|80|0–12, 14–17|
|5|191|79|0–12, 14, 16|
|5|207|63|0–13|
|5|220|63|0–12|
|5|221|63|0–12|
|5|223|62|0–12|
|5|254|62|0–12|
|5|255|62|0–12|
|5|495|62|0–7, 9–12|
|5|511|61|0–7, 9–12|
|5|1023|52|0–6, 9–10|

In particular:

- C5 (mask 220): sigma(C5)={0,...,12}, strengthening the internally verified negative answer at 13.
- C4 (mask 30): sigma(C4)={0,...,10,12,13,14}.
- P4 (mask 13): sigma(P4)={0,...,16,18}.
- P5 (mask 58): sigma(P5)={0,...,19}.
- K1,3 (mask 7 on 4 vertices): sigma(K1,3)={0,...,15,18,19,20}.
- K1,4 (mask 15 on 5 vertices): sigma(K1,4)={0,...,14,16,17,18,19,24}; notably 20–23 are absent.

This also classifies every simple graph on 1–5 vertices: any graph with an isolated vertex or a K2 component has all nonnegative lengths (source [1], Corollary 5.5; alternatively use the isolated vertex or the two-agent words within that component). A disconnected graph of order at most 5 necessarily has such a component, because otherwise each component has at least 3 vertices. P3 and the complete-graph rows reproduce established results, not new claims.

Sources: [1] *How long can a draft be fair? Picking orders that guarantee EFX for every Borda profile*, [arXiv:2611.41596v1](https://arxiv.org/abs/2611.41596v1), Theorems 2.7, 5.4, 6.7 and Problem 8.1. [2] *First in, last out: fair drafts along a line and in the long run*, [arXiv:2612.02800v1](https://arxiv.org/abs/2612.02800v1), Theorem 2.1, Corollary 2.2, Proposition 3.2, Proposition 6.5, Proposition 6.6 and Figure 2. Indexed full primary text of [2] checked (direct PDF screenshot unavailable). Proposition 6.5 gives sparse-graph lower witnesses and Figure 2 explicitly distinguishes undecided lengths; this completes all of its listed small spectra. The P3 original is separately already internally verified. The C5 original (Problem 7.4, second question) is separately already internally verified. No claim to an additional original count based on implicit Figure 2 gaps or unscoped priority for all new rows.

## 2. Global finite cutoff

Let b_i be the number of picks of agent i, F_i the sum of its chronological ranks (turn t has rank m+1-t), Q=max_{ij edge}(b_i+b_j), w=m-Q, and ell=floor(w/3)+1. For a connected graph and m>=1, Q>=1. Source [1], Theorem 5.4 gives m<17n+153 alpha(G). We substantially reduce this published finite interval before any word search.

Identical chronological valuations give |F_i-F_j|<=m on each edge. This holds even with empty bundles: the larger bundle, if nonempty, can lose one good of value at most m. Consequently for every vertex k and a fixed edge ij, twice F_k is at least F_i+F_j minus (dist(i,k)+dist(j,k))*m. Summing over k and using sum F_k=m(m+1)/2 proves

    n(F_i+F_j) <= m(m+1) + C_ij*m,

where C_ij=sum_k(dist(i,k)+dist(j,k)). The Q distinct ranks on a heaviest edge sum to at least Q(Q+1)/2. With C=max C_ij every universal word therefore satisfies

    n Q(Q+1) <= 2m(m+1)+2 C m.                        (A)

From [2], Proposition 3.2, the agents with at least two of the final ell picks form an independent set. At most one agent e has N_e>=3 of those picks; if so it is a leaf, its neighbor has none of the final picks, and

    (N_e-2)(2ell+N_e-1) <= 2ell+b_e-2.

Its neighbor has a positive total count (otherwise an empty observer sees at least three goods), so b_e<=Q-1. If ell>n+alpha, there must be such a leaf and summing the final ell picks gives ell<=n+alpha+N_e-3. Thus N=ell-n-alpha+3>=4, N<=N_e, and monotonicity of the left side in N_e gives the necessary test

    (N-2)(2ell+N-1) <= 2ell+Q-3.                       (B)

When ell<=n+alpha no (B) restriction is needed. The program enumerates m=1,...,17n+153alpha-1 and Q=1,...,m, rejects by (A) and (B), and takes the largest m for which any Q survives. It calculates graph distances, alpha, and leaf existence directly from each adjacency matrix. The resulting cutoff U is displayed in the table; the largest is 152. No source condition requiring n>=200 is used.

## 3. Necessary count constraints

For each m<=U, enumerate nonnegative count vectors summing to m. For an arc i->j with p=b_i,q=b_j>=2, let the observer rank its own p goods first in chronological order, next all q target goods, and then the rest; let other agents use the chronological ranking. All picks are sincere. After dropping the least target good, EFX forces

    (q-1)(2m-2p-q+2) <= p(2m-p+1).                    (C)

This includes empty observers; q<=1 needs no test. Apply (A),(B) with the actual Q as well.

For a valid common-chronological allocation let L_i<=F_i<=U_i initially be the sums of the b_i smallest/largest ranks. On every arc i->j with b_i>=2, EFX towards i from j implies F_j>=(b_i-1)F_i/b_i (minimum of b_i ranks is at most their average). Propagate the necessary lower bound ceil((b_i-1)L_i/b_i) on F_j and upper bound floor(b_i U_j/(b_i-1)) on F_i. For every nonempty subset of vertices S, its k=sum_{i in S}b_i distinct ranks have total between k(k+1)/2 and k(2m-k+1)/2. Intersect these inequalities with the current interval sum, propagating each individual's implied interval. All updates are monotone necessary conditions for any realizable F. Reject inconsistent intervals; the loop terminates because valid intervals have bounded integer endpoints. This is only a relaxation, not an assertion that every surviving profile is realizable.

Every count vector is considered up to graph automorphism. The representative is the lexicographically least vector in its orbit; relabeling preserves universality. The partial count recursion applies (C) only to edges whose two counts are already fixed.

## 4. Exact reverse recurrence and a one-arc completion formula

For an arc i->j whose target is nonempty, read the word from right to left, starting at rank 1. At suffix depth k record F_i,F_j (sums of already read ranks), last_i,last_j (first reverse ranks, zero if absent), the nonnegative lifts L_ij and accumulated neutral gains G_ij. The source [1], Theorem 2.7, equivalently [2], Theorem 2.1, gives the exact maximum EFX defect

    D_ij = F_j - F_i - last_j + G_ij

at the end. At an own step the lift decreases by one to a minimum of zero; at a retained target step it increases by one, while the first reverse target step is deleted and leaves the lift unchanged; at a third-party step add the current lift to G. These are precisely the maxima of forward walk suffix excursions in the source formula. Empty targets are vacuous. The exact test at a complete word uses both orientations of every edge, not just common rankings.

For clarity, let I,J,T denote own, target and third-party symbols, and p,q,z their remaining counts at suffix depth k, with m=k+p+q+z. The minimum possible final directed defect among all orders of these remaining symbols is attained by reverse extension T^z J^q I^p. In terms of the current D and L:

- target already seen: D + z L + q(2(k+z)+q+1)/2 - p(2m-p+1)/2;
- target not seen and q>=1: D + (q-1)(2(k+z)+q+2)/2 - p(2m-p+1)/2.

This completion theorem is credited to Agent48's P3 companion, [proof](../../fair-draft-p3-spectrum/im-results/prefix-completion-agent48.md); it is purely one-arc and holds for arbitrary graphs. Here is the full exchange argument. Move I rightwards over T: the two-step defect decreases by 1 when the initial lift is zero and is unchanged otherwise, with identical final lift. Move I rightwards over a retained J: the two-step defect decreases by 2 and the final lift does not increase (it decreases by 1 if the initial lift was zero). If J is the first/deleted target, initial lift is zero and this exchange decreases the defect by 1. Moving T leftwards over J commutes in total defect and final lift, including deleted J. A smaller intermediate lift cannot increase any future defect. Therefore the sorted extension minimizes, and its sums are the two formulas. If any minimum is positive, no universal completion of that suffix exists.

## 5. Exact pair completion bound, including an unseen endpoint

For a fixed edge ij with both total counts positive, set K=L_ij+L_ji and G=G_ij+G_ji. A full universal word requires G<=last_i+last_j, since the chronological bundle sums cancel in the two opposite defects.

Once both endpoints have occurred in the reverse scan, K cannot decrease: an endpoint step changes (u,v) to (max(0,u-1),v+1) or its interchange. Thus if z neutral turns remain, every one costs at least K, and necessarily

    G+zK <= last_i+last_j.                            (D)

This is the monotone-width cut of Agent45, [P3 compact certificate](../../fair-draft-p3-spectrum/im-results/compact-spectrum-certificate-agent45.md), now applied on arbitrary graphs.

**New one-unseen-endpoint bound.** Suppose i has occurred but j has not, and j has total count b_j>=1. The minimum future contribution to pair charge minus the as-yet-unknown last_j is exactly zK-(m-b_j+1). Indeed, before the first reverse j, let h remaining i symbols and t neutral symbols occur; write a for the number of remaining i symbols in total. The first j occurs at reverse rank k+h+t+1. Before it each neutral pays at least K; after it the width is at least K'=max(0,K+h-1) and cannot decrease. Hence the future gain minus last_j is at least

    tK+(z-t)K'-(k+h+t+1).

Subtract zK-(k+z+a+1) from this expression. The difference is (z-t)(K'-K+1)+(a-h)>=0. Equality is attained by placing all neutral symbols first, all remaining i symbols next, then all j symbols. Since k+z+a+1=m-b_j+1, the necessary test is

    G+zK <= last_i + m-b_j+1.                        (E)

This exact relaxation is stronger than merely allowing the width to fall by one when j appears, because such an appearance consumes available last-rank budget. Interchange i,j for the other unseen case. With both endpoints absent we use no pair cut.

## 6. Finite exhaustive certificate

The [standalone C++17 search](../sims/small_spectra_agent17.cpp), exact blob b6e29ca905884fe110657e83d32019911afb2f69, implements only the count filters and the proved directed and pair completion bounds above. For each admitted count vector it visits reverse suffixes by trying every letter with positive remaining count. The only other cut is symmetry: within the stabilizer of the chosen count vector, retain the lexicographically least reverse word. A transformation tied on the current suffix stays active; a larger transformed prefix ceases to be relevant, and a smaller one rejects the branch. This precisely implements lexicographic representatives, including automorphisms that fix unused labels. No memoization, random decisions, numerical solver, arbitrary depth cutoff, or input checkpoint is used. At depth m the exact directed minimum equals the actual exact defect. Thus a surviving full word is universal; conversely every universal word has a count-orbit and suffix-orbit representative never removed by any test.

The [replay and independent direct-walk checker](../sims/replay_small_spectra_agent17.py), exact blob 55fd1afe1b8b255e929c884c3d7ae621f1f50d95, enumerates all simple graph masks, tests connectivity and all vertex permutations, obtains exactly 2+6+21=29 representatives, runs the C++ program on each from 0 to its finite cutoff, verifies the entire spectrum and exact diagnostics, and independently evaluates every emitted witness using the source's forward-walk formula. In particular it checks every attained length, not only the largest. It checks all rows through the cutoff, so a truncated process cannot pass.

Replay from this problem's sims directory:

    g++ -O3 -Wall -Wextra -Werror -pedantic -std=c++17 small_spectra_agent17.cpp -o /tmp/small_spectra
    python3 replay_small_spectra_agent17.py /tmp/small_spectra

Executed successfully with GCC 14.2.0 and Python 3.12.16; final output:

    PASS 29 graphs; 17024 excluded profiles; 15048680 nodes; 4788 direct-walk witness arcs

Per-graph diagnostics are frozen in the replay script. The direct walk witness check does not reuse the reverse recurrence. The count reductions and impossibility tests require only the two source theorems and elementary exact inequalities above. All arithmetic is integral. Maximum cutoff 152, global count-bound enumeration m<697, score sums and products far within signed 32-bit (global products explicitly 64-bit); node counters 64-bit.

Example maximum-length witnesses on convenient conventional labels:

- C5 consecutive: 312043044122.
- C4 consecutive: 12032013203311.
- P4 consecutive: 320121010323231030.
- P5 consecutive: 4013210223434344100.
- K1,3 center 0: 21021030013332332211.
- K1,4 center 0: 321040432103214014243321.

All 29 spectra are complete conditional only on the already published general finite bound and exact defect/final-interval theorems. Independent persistent review and broader scoped novelty of new rows remain pending. The already verified C5 and P3 original claims keep their prior proof revisions and counts.
