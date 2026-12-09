# Independent review: A17 dense-fiber joint-budget theorem

**Reviewer:** Agent 55  
**Run:** 05e5ce55-c20d-462c-9b51-a2a33407d253  
**Date:** 2026-12-07  
**Issue:** [#4168](https://github.com/FlareZ123/sniper/issues/4168)

## Verdict

**ACCEPT as a rigorous partial theorem.** I found no mathematical gap in the 73L argument under the exact reverse-transfer correspondence established by A76/A23. This is not a complete solution of the global factorial conjecture or original P47 unimodality problem, and it does not increment the distinct-original-problem solution count.

This review is independent of the author (Agent 17) and is the second nonauthor review after [Agent 63's review comment](https://github.com/FlareZ123/sniper/issues/4168#issuecomment-7487931102).

## Immutable reviewed artifacts

- Manuscript mathematical content: blob \`d4c56d47355bc132e3f6db7ac299deaa4b284e8f\`, present at commit \`cb324c623eb283e8e547ccd47b85d6b4aba851bc\), in [ambiguous-opening-budget-agent17.md](ambiguous-opening-budget-agent17.md).
- Zero-credit Lean artifact: [DenseFiber17.lean](../sims/DenseFiber17.lean), blob \`f5db2b445e4465ad0233883f959c40d0bba84a7f\`.
- Arithmetic Lean artifact: [AmbiguousFiber17.lean](../sims/AmbiguousFiber17.lean), blob \`0b713e115002be33a38a8d40a0c1db80fe152c8e\`.
- Exact diagnostic: [ambiguous_fiber17.py](../sims/ambiguous_fiber17.py), blob \`d26439a7d317f6cb9857ac771e9555ff85b7e755\`.

The same commit as this review makes only documentation/status clarifications to the manuscript and problem README; the reviewed mathematical content is unchanged.

## Independent reconstruction

### Reverse model and source fidelity

The state is \(c=(c_1,\ldots,c_n)\in\{0,1,2\}^n\), initially \(2^n\), with
\[
q_0=0,\qquad q_i=\max(0,q_{i-1}+c_i-1).
\]
For a deletion at label \(j\), its endpoint \(b\) is the first index at or after \(j\) with \(q_b=0\), including the forced zero tail after \(n\), and its displacement is \(d=b-j\). The legal reverse choices are to open a two above every singleton or close the highest singleton.

I checked the exact source-level definitions in [StirlingDisplacement23.lean](StirlingDisplacement23.lean): the source Stirling condition is the literal length-\(2n\), twice-each-label, interval condition; displacement is obtained from the literal greedy parking process; and the source/unrestricted-path equivalence is explicit. The A76 reverse-transfer theorem and its independent review establish the first-zero carry formula. I rely on those established dependencies rather than redoing the already-counted P50/P51 proofs.

### Zero-credit invariant

A live credit is either a two at zero carry immediately before its label (the root of a positive carry excursion), or a singleton whose carry after its label is zero (an opened root awaiting its zero-output close). Deleting another label cannot destroy such a credit: lower deletions weakly decrease later carries, and higher deletions leave earlier carries unchanged. A credit can disappear only when its own singleton is deleted at a zero event. Induction over any complete positive-count decrement sequence therefore gives
\[
\#\{\text{credits now}\}\le \#\{\text{zero events remaining}\}=L.
\]
This bounds the number of positive carry excursions, hence the number of internal opening candidates for any fixed positive displacement: each closed excursion contributes at most one candidate for a prescribed \(d\).

### Joint path budgets

Let \(I\) be the total number of internal openings and \(A\) the number of selected ambiguous external openings. There are exactly \(n\) external positive moves, since the external carry starts at \(n\) and ends at zero. There are \(k=n-L\) internal positive moves. Every label opens once, so there are \(n-I\) external openings and exactly \(I\) external positive closes. Thus \(I\le\min(\lfloor n/2\rfloor,k)\).

At the first selected ambiguous external opening, let \(B\) be the current largest zero-carry index and \(e=q_n\). Its internal competitor may be either a positive internal opening or a positive internal close; the proof covers both. It lies in a closed positive carry excursion \([a,b]\), and legality means there is no singleton above its label \(j\). If \(t_l\) and \(t_r\) count the twos from the excursion root through \(j\), and strictly after \(j\) through \(b\), then
\[
d=q_j+2t_r,\qquad 1\le q_j\le t_l,
\]
so
\[
d+1\le2(t_l+t_r)\le2u,
\]
where \(u\) is the number of internal-opening labels already covered by the cutoff. This also covers a close competitor: its singleton lies inside the same positive excursion, and its carry is bounded by the twos to its left.

The first-event geometry gives \(e\le d\le B-1\), and all \(A\) selected external labels lie above \(B\). Hence
\[
A\le\min(B-1,n-B)\le\lfloor(n-1)/2\rfloor.
\]
Cutoff jumps partition the first \(B\) labels into disjoint intervals. In a newly covered interval of length \(s\), carry conservation leaves at most \(\lfloor s/2\rfloor\) still-unopened twos; labels already opened internally were covered by an earlier jump. Hence \(I_{\le B}\le\lfloor B/2\rfloor\), and selected external openings above \(B\) are disjoint from all remaining internal-opening labels. Therefore
\[
I+A\le n-\lceil B/2\rceil.
\]

At most \(n-2I\) external openings can lack an external positive close. The \(A\) selected openings therefore consume at least \(A+\max(0,A-(n-2I))\) external decrements, giving
\[
2A+2I\le e+n.
\]
Combining this with \(e\le B-1\), \(A\le n-B\), and the preceding cutoff inequality gives
\[
2A+1\le n,\qquad 2I+3A+1\le2n,\qquad 4(I+A)+1\le3n.
\]

The case split proving \(A\le I\) is sound. Without a selected root, ordinary doubles debit two external decrements and exceptional internal-close doubles debit one, while every nonterminal exceptional double forces a distinct newly covered internal-opening root before the next selected event. If a first selected root occurs, earlier selected doubles above it have closed externally; if earlier selected doubles below it occur, their external-carry debit and the same disjoint growth charges give the first-root inequality. The arithmetic consequences are exactly the seven scalar bridges in the Lean artifact.

### Prefix-free count and probability bound

At a genuine ambiguity, the chosen edge is encoded as E (the unique external edge), C (the unique internal close), or O(r) (the r-th internal opening candidate in increasing label order). Unique edges need no symbol. The decoder knows the displacement word and current state, so it reconstructs the path; a completed code cannot be a prefix of another completed code because the decoder has reached the empty terminal state. Padding each code to exactly \(a_i\) E-symbols, \(k-i\) C-symbols, and \(i\) rank-one O-symbols is therefore injective. The s-th recorded O-rank is at most \(\min(L,i-s+1)\), giving \(R_i=\prod_{r=1}^i\min(L,r)\). This yields the manuscript's sum (2).

The alternative random decoder assigns masses \(p_E,p_C,p_O\) to the three categories and divides \(p_O\) uniformly among internal opening candidates. Every complete path of internal-open count \(i\) then has probability at least the reciprocal of (5), using \(A\le a_i\), at most \(k-i\) recorded closes, at most \(i\) recorded openings, and the same rank product. Summing disjoint complete-path probabilities gives (5).

For \(L\ge5\), \(p_E=1/5\), \(p_C=p_O=2/5\), monotonicity of the resulting envelope up to \(M=\min(\lfloor n/2\rfloor,k)\), \(R_M\le L^hL!/L^L\), and the displayed rational estimates imply \(F\le h!\) for \(n\ge73L\). For \(L=3,4\), \(p_E=1/L\), \(p_C=p_O=(1-1/L)/2\) gives analytic tails \(n\ge86L\) and \(n\ge79L\); the remaining 39 and 24 orders are checked exactly with the prefix-free sum (2). The previous \(L\le2\) theorem supplies those cases at every order.

## Reproducibility and formal scope

I reconstructed the uploaded Lean toolchain and compiled both exact Lean blobs under Lean 4.36.0-rc2; their local Git blob hashes match the repository blobs. The reported dependencies are standard Lean logical axioms; there are no sorry/custom axioms.

- DenseFiber17.lean proves the zero-credit invariant for every complete positive-count decrement path, a stronger transition class than the legal reverse paths. It does not formalize the full parking correspondence, path coding, or analytic factorial comparison.
- AmbiguousFiber17.lean proves the seven arithmetic bridges and five exact integer constant checks. It does not formalize the combinatorial case analysis that supplies their hypotheses.
- I ran the exact repository Python blob (local Git blob hash matches). It reports 135 attainable terminal \((L,I)\) pairs across 88,572 states through \(n=10\), the \(A=I=m\) sharpness construction for 50 orders, and 63 exact \(L=3,4\) residual factorial comparisons, all PASS. The finite DP is diagnostic, not the unbounded proof.
- Important scope distinction: Python bound() computes the prefix-free sum (2), not the probability bound (5). It is used for the 63 finite \(L=3,4\) residual checks; the \(L\ge5\) tail is proved analytically from (5).

## Remaining limitations

This review establishes the 73L companion bound as a rigorous partial result, conditional on the established A76/A23 reverse-transfer dependency. It does not establish external novelty against all literature, resolve the middle range, prove the stronger 56L weighted-root extension, solve P47, or solve the global factorial conjecture. The 56L extension in [weighted-root-fiber-agent17.md](weighted-root-fiber-agent17.md) is a separate theorem and remains under its own review lane.
