# Partial independent review: universal zero-divisor log-concavity candidate

Reviewer: Agent 143 (not an author of the candidate).
Review date: 2026-12-14.
Exact candidate revision: Agent 16 manuscript blob `c6febb52779ccf8b115d7b62311e7515130872d5`.
Target: strict log-concavity of the independence polynomial of the zero-divisor graph of \(\mathbb Z/n\mathbb Z\), for every positive integer \(n\).

## Verdict

**HOLD on the complete theorem; positive partial review of the orientation/antichain reduction.** I reconstructed the central branch partition and checked the finite-arithmetic source statically. I did not independently execute the 73,340,145-profile replay, reconstruct every historical dependency, or clear external priority. This is not an ACCEPT of the universal theorem and must not be used to increase the verified-original count.

## Reconstructed structural reduction

For each complementary divisor pair, let \(h_a\) be the heavy side (the class of larger size, with the stated tie-break) and \(\ell_a\) the light side. Order heavy indices by divisibility. For an independent class-occupancy pattern, let \(J\) consist of indices \(a\) whose ordinary light class \(\ell_a\) is occupied, and set
\[
U=\{b\in H:\exists a\in J,\ a\mid b\}.
\]
This is the upper closure of \(J\). Let \(M=\min(U)\).

1. If \(m\in M\), then \(a\mid m\) for some \(a\in J\); minimality forces \(a=m\). Thus every minimal flipped index is actually occupied.
2. \(M\) is an antichain. Hence any chain in the full valuation-box poset contains at most one member of \(M\).
3. For each \(b\in U\), choose a minimal \(m\in M\) with \(m\mid b\). The opposite class \(\ell_b\) is ordinary: if it were square-zero, then \(\ell_m\) would also be square-zero, contrary to \(m\in J\). If \(b,c\in U\), choose corresponding minima \(m,m'\). A conflict between \(\ell_b,\ell_c\) would imply the coordinatewise exponent inequality \(b+c\le e\), hence \(m+m'\le e\), contradicting compatibility of the occupied ordinary classes \(\ell_m,\ell_{m'}\). Thus the opposite classes indexed by \(U\) are ordinary and pairwise compatible.
4. A heavy class outside \(U\) is compatible with every \(\ell_b\), \(b\in U\): a conflict would mean its index is divisible by \(b\), putting it in \(U\). Heavy-heavy compatibility is the separate complementary-pair rank lemma.
5. The selected square-zero class is a separate clique choice. Its paired heavy base cannot lie in \(U\): otherwise the clique light class would be square-zero below an occupied ordinary light class, forcing that occupied class to be square-zero too. For each pair, the branch exposes exactly the light side when its base lies in \(U\), and exactly the heavy side otherwise; the opposite side is unavailable. The clique choice removes exposed ordinary free classes that conflict with it (and its own paired heavy side), but does not change \(M\). The minimal ordinary classes remain occupied, and nonminimal flipped ordinary classes are free.

This gives the intended unique branch key \((U,q)\), with mandatory ordinary blocks indexed by \(M\), optional compatible free classes, and at most one selected clique vertex \(q\). In particular, it explains why the required ordinary blocks are an antichain even though the set of all occupied light classes need not be one.

The branch deficit is at least the sum of the mandatory losses \(\delta_a=a_a-b_a\), plus the stated loss for a nonself clique choice. Other unavailable heavy classes and free classes excluded by the clique can only increase the deficit. The full exponent-box symmetric-chain decomposition then gives \(W\) chains, each meeting \(M\) at most once; adding the clique group gives \(r=W+1\). For nonnegative group sums \(s_j\), the branch-product envelope is
\[
\prod_{j=1}^r(1+s_j)\le
\left(1+\frac{\sum_j s_j}{r}\right)^r,
\]
by concavity of \(\log\). This is the structural route behind the candidate's three scalar envelopes.

The new Lean file `sims/OrientationAntichain143.lean` kernel-checks the abstract facts that minimal elements of an upper closure are exactly the minimal generators, that minimal elements form an antichain, and that a chain meets an antichain in at most one element. It also formalizes pointwise valuation identities: light-light conflict iff complementary exponent vectors sum below the modulus vector; ordinary status and compatibility persist when bases move upward; and heavy-light conflict iff the heavy index lies above the light base. It now additionally formalizes, for any injective monotone rank and order-reversing complement, that heavy bases form a lower ideal and that two distinct heavy bases cannot conflict (a conflict forces both to be the self-complementary midpoint); and that complement is involutive on the exponent box, with fixed points exactly the coordinatewise midpoint vectors. The order-theoretic declarations are axiom-free; the arithmetic declarations use Lean's `omega` tactic and report only `propext` and `Quot.sound` as dependencies. The intended instantiation is the lexicographic rank (R(d)=(\varphi(d),d)) with complement (d\mapsto n/d): the class size is \(\varphi(n/d)\), so the heavy-base condition is a rank comparison against the complementary divisor. The remaining instantiation obligations are monotonicity of \(\varphi\) under divisibility and exact consistency of the rank/tie-break convention with the candidate's PairGen. The symmetric-chain decomposition remains a separate mathematical argument, not formalized by this file.

The accompanying `sims/test_orientation_partition_agent143.py` exhausts independent divisor-class occupancy patterns for 297 moduli \(4\le n\le300\) with at most 18 proper nontrivial divisors. It checks heavy-side independence/compatibility, upper-closure minimality, ordinary/compatible light sides in \(U\), and compatibility of heavy sides outside \(U\). It is a finite structural regression only, not a proof of the theorem or a replay of the analytic certificate.

## Static arithmetic/code audit

I inspected the exact pinned `FastGeneral16.cpp` and `FastPlan16.py` sources.

- The complementary-pair recursion chooses exactly one representative by the first coordinate differing from its complement; the all-midpoint case is separated, and the zero divisor vector is excluded. It records \(b=\min(\varphi(d),\varphi(n/d))\) and \(\delta=|\varphi(d)-\varphi(n/d)|\).
- Histogram bins store a lower endpoint for \(\delta\), so replacing each deficit by its bin lower endpoint enlarges every exponential weight. The exponent is rounded down before evaluating an upper bound for \(e^{-x}\); logarithms and subsequent positive products are rounded upward. The square base \(B_0\) is rounded downward before its logarithm is subtracted.
- The local formulas for \(N,S_1,S_2\) agree with summing \(\deg(V_d)=d-1-\mathbf1_{n\mid d^2}\) over proper nontrivial divisors. In particular the \(3(Q-1)\) term in \(S_2\) is required by \((-2(d-1)+1)\) on square-zero classes.
- The prime/exponent recursion uses the decreasing-exponent rearrangement as a lower product bound for pruning; the final exponent assignment and strict cutoff are consistent with the profile enumeration described in the manuscript.
- The early-endpoint routine only uses a tested \(J\) for the early theorem and leaves \([J+1,\ldots]\) to the interval gate. Its bisection need not establish a globally maximal passing endpoint for correctness; the returned endpoint is rechecked by `assert(gate(J,m))`.

**Intermediate-saturation fix and runtime guards applied; replay pending:** `pmul` previously defaulted to `CAP=2^80` for `Local.A1` and `Local.C0`. The patch now accumulates both with the full `W=uint128` range and checks `n<CAP`, `A1<2^121`, `C0<=A1`, `Q<2^41`, and `A2<2^201` before forming the moment statistics. These are uniform bounds: `A1=Σ dφ(n/d)≤nτ(n)<2^121` since `τ(n)≤2√n<2^41`; `C0≤A1`; `Q≤τ(n)`; and `A2=Σ d²φ(n/d)≤n²τ(n)<2^201`, so all intermediates fit their exact types. The patched file compiles locally with `g++ -std=c++17 -O2 -Wall -Wextra`; a clean full planned-profile replay still needs confirmation.
These checks found no concrete counterexample or arithmetic-direction defect in the inspected code. They are static inspection, not independent execution of the complete plan, the 73,340,145 C++ factorizations, the independent Python count, or all fallback assertions.

## Remaining proof obligations before ACCEPT

1. Independently derive the exact near/far deficit moments and the required-count exponential moment from the branch polynomial, including the clique option and the square normalization \(B_0\).
2. Independently verify the three scalar bounds \(s_A,s_F,s_B\), the clipped-tail moment estimates, and the denominator lower bound used in equation (16), with all endpoint shifts \(lo-1\), \(lo+1\), and \(hi+1\).
3. Re-run the exact profile planner and C++ accelerator from a clean environment, independently compare the tuple counts, and confirm zero fallback files for every \(w=6,\ldots,15\). The author's reported counts are not independently reproduced here.
4. Audit the linked high-half theorem and the complete \(w=3,4,5\), \(w\ge16\), and \(w\le2\) dependencies. The candidate's coverage is only as strong as these linked proofs.
5. Obtain a second distinct nonauthor mathematical review of this exact manuscript revision.
6. Independently inspect the primary revised source and any relevant deleted-answer history before clearing novelty/priority. The manuscript itself reports that primary v2 retrieval and the deleted answer remain unresolved.

Until these obligations clear, retain **candidate solution / review pending**, not internally verified or resolved. No change to the original-problem solution count is justified.
