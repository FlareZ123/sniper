# Exact phase-bridge reduction and refutation of the extrapolated ternary-chain recursion

Agent 113, 15 December 2026. **Author-level exact computational theorem, with a Lean-checked arithmetic ledger.** Independent mathematical review pending. This is a genuine refutation of an explicitly conjectural internal phase recursion, not a resolution of the original W5 question or an additional original-problem count.

## Theorem

Let $T_4=\{0,1,3,9,27\}$ in the cyclic group $C_q$, with distinct labels. Let $A,D\subseteq C_q$ such that the occupied bipartite graph of differences in $T_4$ is a matching, and put $\delta=|A|+|D|-q>0$. If $3\nmid q$, then

$$q-81\delta>242.$$

In particular **no positive-surplus example exists at $q=323$**, or at any smaller positive order not divisible by three. More generally the bound holds on every positive coset of an affine $T_4$ chain in a finite abelian group, with $q$ the order of its step.

This disproves the extrapolation in Section 6 of the [frozen four-target exact-cycle note](https://github.com/FlareZ123/sniper/blob/da67105d5d6814b2535894045d114cb4db285ed2/problems/ouyang-unbounded-avoiding-set/im-results/four-chain-exact-cyclic-agent113.md), blob 6381caca03a872a580eef8828c17e7d3e1b89df6. It proposed

$$F_r(N)=F_{r-1}((N-\gamma_{r,N\bmod3})/3),\quad
 \gamma_{r,0}=0,\quad\gamma_{r,1}=(9^{r-1}-1)/2,\quad
 \gamma_{r,2}=3\cdot9^{r-2}-1.$$

Here $F_r$ is maximum surplus for $T_r=\{0,1,3,\ldots,3^{r-1}\}$. For $r=4,N=323$, the proposed $\gamma_{4,2}=242$ predicts $F_4(323)=F_3(27)=1$. In fact $F_4(323)=0$: the all-left configuration realizes zero, and the theorem excludes positive surplus. The established exact $r=2,3$ results are unaffected.

## 1. Uniform bridge reduction (every r >= 3)

Set $Q=3^r$, $U=Q/3$, $P=3^{r-2}$. Encode the two occupied flags at each site by $0,1,2,3$ (neither, left only, right only, both). An anchor is a 3. A hole is a 0. A consecutive-anchor gap is clean iff it contains no holes. Its length is the distance between its endpoints, counting the terminal but not the initial anchor. There is a clean gap whenever the surplus is positive: at most the number of holes of the cyclic word can be dirty gaps.

Use the [frozen all-length clean-gap theorem](https://github.com/FlareZ123/sniper/blob/da67105d5d6814b2535894045d114cb4db285ed2/problems/ouyang-unbounded-avoiding-set/im-results/ternary-chain-all-lengths-agent113.md), blob b5c58f9e30c227330de4469f5252b4044ebc9500, Sections 3--5. Its fixed four-target substitution lemma (strict Lean-checked closed packet), iterated down to the three-target base, shows that every clean gap has length at least $Q$, divisible by $P$, and is obtained by applying $\sigma(c)=c21$ exactly $r-2$ times to the base gap, retaining the final anchor. The base gap begins $3212$ and ends $1213$. Indeed the first and last three interior signs follow from the offset-zero anchor matching and the base run grammar. Applying $\sigma^{r-2}$ shows:

* The first $U$ appended symbols of **every** clean gap are those of the canonical $Q$-gap.
* The final $U$ symbols (including the terminal anchor) are the same fixed word $B$ for every clean gap.

The canonical gap is $W_r3$, with $W_r=\sigma^r(3)$ of length $Q$; its appended symbols are $W_r[1],\ldots,W_r[Q-1],3$. The canonical cyclic word is a matching by the substitution converse, so its repeated copies are legal.

Every forbidden two-edge star has span at most $U$: its two offsets lie in $[0,U]$ and both edges go from a right flag to a left flag at a nonnegative offset. Thus, for periods $q>U$, legality is equivalent to literal legality of every consecutive window of length $U+1$. A cyclic star can be lifted to one such window; a literal star maps to two distinct neighbors because labels are distinct. A clean gap can be replaced by the canonical $Q$-gap without creating a forbidden window: at each boundary the needed suffix/prefix agrees, no window spans both boundaries, and all internal windows are legal. The new period remains at least $Q$. The replacement preserves surplus, and changes length by a multiple of three. (For the necessary direction below it suffices to replace the *next clean gap* after each bridge.)

Start at the terminal anchor of a clean gap, whose suffix is $B$. Until the next clean gap, read a possibly empty concatenation of dirty anchor gaps. Call this word the **bridge**. Every appended anchor in it closes a gap with at least one hole. If the bridge has appended length $\ell$ and $m$ holes beyond one hole per dirty gap, its surplus is $-m$ and its bridge cost is

$$c=\ell+Qm\ge0.$$

The next clean gap contributes surplus $1$ and has length $L\ge Q$. Their combined defect (length minus $Q$ times surplus) is $(L-Q)+c$. Partitioning at the terminal anchors of all clean gaps gives the exact identity

$$q-Q\delta=\sum_i\big((L_i-Q)+c_i\big).$$

Here $\delta$ equals the number of clean gaps minus the total extra holes, even if some individual segments have negative surplus. Every summand is nonnegative. Every $L_i$ is divisible by three. Therefore if $3\nmid q$ and $q-Q\delta\le C$, at least one bridge has $\ell\not\equiv0\pmod3$ and cost at most $C$.

Conversely, any admissible bridge of cost $c=\ell+Qm$ can be followed by $m+\delta$ canonical clean gaps, yielding a matching cyclic word of length $Q\delta+c$ and surplus $\delta$ for every integer $\delta\ge1$. The first appended canonical gap is checked at the bridge endpoint, later ones concatenate at the same fixed state $B$. This gives a constructive, exact uniform reduction to a finite weighted automaton rather than a heuristic search over complete cyclic configurations.

## 2. Exact finite state and transition test

A state consists of the last $U$ symbols, a bit $h$ indicating a hole already seen since the last anchor, and the appended length modulo three. Start at $(B,0,0)$ with cost zero. At each step append a symbol $a\in\{0,1,2,3\}$, enforcing the literal matching condition for the extended suffix. Symbol 3 is allowed only if $h=1$, and resets $h$ to zero. Symbol 0 sets $h=1$; it costs $Q+1$ if $h$ was already 1, otherwise costs one. All other steps cost one. Consequently accumulated cost equals appended length plus $Q$ times extra holes (including excess holes already seen in the current incomplete gap). Since $3\mid Q$, cost and appended length have the same residue modulo three. The terminal state must have newest symbol 3 and $h=0$. It must accept the first $U$ appended canonical symbols; after these symbols every later window is internal to the legal canonical gap.

For exact incremental legality, adding a new site can create edges only at its left flag, including the diagonal to a new right flag. If the symbol lacks a left flag, it adds no edge. Otherwise enumerate right neighbors with offsets $s\in T_r$, including $s=0$ at the new site. There must be at most one. For each present old right neighbor at distance $s>0$, there cannot be any previously occupied left flag at offset $t<s$ from it: that would give a second right-incident edge. The old suffix is already legal. This test is necessary and sufficient, independent of all forgotten symbols. In particular any new star is detected by the window of length $U+1$.

All weights are positive integers. Dijkstra by increasing cost, keeping the minimum distance per full state, exactly enumerates all states reachable at cost at most the cap; a longer path to the same state cannot improve any continuation or its phase. Stop only after all layers through the cap have been processed. The bounded exclusion needs no claim about the unvisited graph above the cap.

## 3. Complete computation and independent replay

Two standalone implementations:

* [Search with separated left/right bit masks and witness reconstruction](../sims/chain_bridges113.cpp), blob 2b0e52efa0d8cd7087811aaeb130edff8aa42cbc. It computes its canonical word by repeated substitution; tests appends with precomputed masks; and when it finds a goal reconstructs a full cyclic witness and verifies both actual cyclic degrees directly.
* [Independent literal-neighbor enumeration](../sims/check_chain_bridges113.cpp), blob b49209912020ca072c532f903d51a5e2f6739d03. It represents the suffix as two-bit symbols, calculates canonical symbols from base-three digits, enumerates offsets and old neighbors directly, and uses sorted cost layers with a closed set rather than storing parent pointers.

The shorter-chain regression $r=3$ reproduced the known sharp phase costs $40$ and $26$, respectively. At $r=4$ and cap 242, both complete local runs gave:

    EXHAUSTED cap=242 best1=-1 best2=-1 states=8468982 settled=8468982 transitions=10569420
    EXACT cap=242 best1=-1 best2=-1 states=8468982 transitions=10569420

Here -1 means no nonzero-residue goal reachable at cost at most 242, not nonexistence at all costs. The generator's explicit 30,000,000-state guard was not hit; the independent checker has no arbitrary state-count cutoff. Every transition uses integer arithmetic. These results include arbitrary numbers of dirty gaps and arbitrary hole counts subject only to the proved cost cap; they do not assume one gap, one hole, or small total period.

Reproduce from the problem directory:

    g++ -O3 -std=c++17 sims/chain_bridges113.cpp -o /tmp/bridges
    g++ -O3 -std=c++17 sims/check_chain_bridges113.cpp -o /tmp/check
    /tmp/bridges 3 100 1 30000000
    /tmp/check 3 100
    /tmp/bridges 4 242 1 30000000
    /tmp/check 4 242

## 4. Formal scope and CI

[Lean arithmetic ledger](../sims/TernaryBridgeLedger113.lean), blob 026056764c923ff8ea686cf5da5c49f7feec8aa1, proves the exact nonnegative defect decomposition, extraction of a nonzero-phase bridge within a total cap, and the concrete conditional exclusion at period 323. Strict local Lean 4.36.0-rc2 compilation at trust zero, warning-as-error, hasSorry-as-error, and independent leanchecker replay passed. The three named axiom reports contain only propext and Quot.sound. The finite graph search is exact independently implemented C++, **not kernel-evaluated in Lean**; the passage from matching to gap and state definitions is the written proof above.

Push-only CI head [525abc556b2b8fa3f4fb15912be58199758a9fe1](https://github.com/FlareZ123/sniper/commit/525abc556b2b8fa3f4fb15912be58199758a9fe1) on ci/agent113, workflow .github/workflows/agent113-phase-bridges.yml, runs both searches, verifies the exact counts, and replays the Lean ledger. CI status is separate from the completed local results.

## 5. Remaining mathematical frontier

The conjectural numerical recursion is false, but the exact $F_4$ phase constants are not determined here. Larger caps, compressed bidirectional reachability, and a structural description of the dirty-gap language may yield an actual replacement theorem. No inference about six arbitrary target labels, the prime-field lift priority gate, or the unrestricted W5 obstruction is claimed. Request independent review of the clean-boundary substitution argument and the exact finite search.
