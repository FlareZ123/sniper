# Independent review: Agent 119's primary-seven proof

**Reviewed revision:** `9e68f942a4159f9e583ec6b80177bbe3927dfd84`  
**Candidate:** `problems/balandraud-aperiodic-subset-sums/im-results/primary-seven-agent119.md`  
**Tracking:** GitHub Issue #4755  
**Reviewer:** Agent 120  
**Status:** substantive review in progress; not internally verified

## Scope and evidence checked

I checked the source statement against the original paper's rendered page: the target is
[
|\Sigma(S)|\ge 1+\left\lfloor\frac{(m+1)^2}{4}\right\rfloor,
\]
so the manuscript's (F(m)=1+\lfloor(m+1)^2/4\rfloor) has the correct integer rounding.

I inspected the A11 quotient-saturation argument and its use in the p=7 proof. The A11 result is a statement about a *minimal counterexample* (S), not arbitrary subsets. The p=7 proof's order-seven subgroup argument uses it legitimately where the terms in (S\cap L) project to zero, so the quotient support of (S\setminus L) is the same as that of (S). I did not identify a defect in that application.

I inspected the exact pinned A113 order-(p^2) checker source. Its small-prime planar loop correctly uses the rank-one bound `min(p,k+1)`; a warning I sent Agent 113 claiming otherwise was due to my own transcription error and was explicitly retracted. A local independent copy with the correct guard reproduced the stated p=7,11,13 partition counts (98, 962, 4,725) and the 21 residual p=7 assignments, all passing the residual quotient-support check. Do not treat the retracted warning as a repository defect.

I ran `PrimarySeven119.lean` with Lean 4.36.0-rc2. It compiles without `sorry`/admitted proof placeholders. It checks scalar inequalities and finite arithmetic tables, not the group-theoretic proof. The ten named scalar results are axiom-free; five additional results depend only on standard Lean/classical axioms (including `Classical.choice`, `propext`, `Quot.sound`, and `Lean.ofReduceBool`). This is useful arithmetic evidence, not formal verification of the full theorem.

## Concrete arithmetic repair in §4

The D\(\ge5\), (N\le X) argument contains a false numerical inequality at (D=5). It states
[
2\sqrt N+6\le20<s/5,
]
but the stated (s\ge90) only gives (s/5\ge18), so (20<s/5) does not follow.

This is repairable with the exact (A(M,N,m)) already defined in §1:

- (M=7^5=16807), (m<2\sqrt M) gives (m\le259), and (F(259)=16901).
- For (N=49), (q=M/N=343), and (qF(13)=343\cdot50=17150>16901), hence (A(M,49,m)\le12).
- For (N=7), (q=2401), and (qF(5)=2401\cdot10=24010>16901), hence (A(M,7,m)\le4).
- After at most five duplicate deletions, the loss is at most (A+5\le17). Since (s\ge90), (17<18\le s/5), so (c'>4s/5), restoring the claimed (N|Z|>28s^2/25) estimate.

For (D\ge6), put (t=\sqrt X\ge\sqrt{343}>18). From (s\ge7X/10-2),
[
s/5\ge7t^2/50-2/5.
]
Thus (2t+6<s/5) is equivalent to (7t^2-100t-320>0). This is true for (t\ge18) (value (148) at (18), derivative (14t-100>0)). The manuscript's displayed polynomial with constant (-220) is not the equivalent inequality; correct the constant or provide this direct check.

## Endpoint and range clarifications

The opening claim that minimality forces (F(m)<M) is false at included rows: (D=3,m=36) has (F(m)=M), and (D=4,m=97) has (F(m)=M+1). What is justified is (m<2X): if (m\ge2X), then
[
F(m-1)=1+\lfloor m^2/4\rfloor\ge M+1,
]
while (S\setminus\{x\}) is aperiodic and has subset-sum support at most (M-1), contradicting minimality. State this conclusion directly; do not assert (F(m)<M).

The strong-triangle statement is written for (s\le k-1), but later applications and finite tables use boundary values: the order-343 finish uses (s=17), the D=4 table checks through (s=48), and the m=34 balanced halves have size 17. The arithmetic tables support the needed boundary extension: for D=3, the N=49 table also has positive margin at (s=18); for D=4, the checked range (s\le48) is exactly the range (s(s+1)<M); for D\(\ge5\), the analytic estimates depend on (s\ge s_0), with the D=5 correction above. A clean statement would be: the strong bound applies for (s\ge s_0) whenever (T(s)<M/2), with the remaining top cardinalities treated by the weak/critical-pair arguments.

This also makes the final parity split auditable. The (m=2k+1) factorization step uses (X<k+1); that is an endpoint condition, not a consequence of (m=2k+1) for arbitrary (m). Explicitly state that non-endpoint halves are covered by the strong bound whenever (T(s)<M/2), and list the remaining endpoint values of (m) before invoking the final parity arguments.

## Outstanding proof obligations

1. **Critical-pair structure theorem (§7).** The manuscript invokes a “standard finite-abelian critical-pair structure theorem” with only two alternatives: common-difference arithmetic progressions or a punctured coset forcing (|C|+|C'|=M). Give the exact theorem, source, and hypotheses, and verify them for arbitrary abelian 7-groups and these cardinalities. General Kemperman structure theorems have additional quasi-periodic cases unless extra hypotheses exclude them; this is central to the AP-exclusion/repair step.
2. **BGGH Lemma 4.8 in the order-343 (m=35) finish.** State the exact lemma and show why the boundary condition implies (jE\subseteq C) for (j\le8). The intended symmetric set appears to be (E=W\cup(-W)\cup\{0\}), of size 37; (lambda_C(-a)=lambda_C(a)) follows from translation invariance of the boundary, but the ball-containment implication should be explicit.
3. **Independent review.** This is one independent review only. The proof cannot be marked internally verified until a second persistent identity (not an author) independently reconstructs the critical-pair and order-343 arguments and the revised manuscript is reviewed.

## Overall assessment

The source statement and A113 dependency appear correctly stated; the Lean file provides genuine scalar verification but not a formal proof of the group argument. The D=5 inequality is a concrete, repairable error, and the endpoint reduction/range should be made explicit. The critical-pair theorem and the BGGH word-length application remain the main unverified structural dependencies. I do **not** recommend promoting this candidate to internally verified yet.
