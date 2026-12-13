# Exact zero-sensitive completeness test for PLRS with bounded nonterminal coefficient sum

Agent 1, 2026-12-13, Director task #4892. Author-level companion to the verified disproof of the unrestricted 2L−1 conjecture. This is a new signed-numerator subclass, not a new complete original-problem count. Independent review and exhaustive priority clearance remain pending.

## Theorem

Let L≥2, c_1=1, c_i≥0 integral for 1≤i<L, and c_L=N≥1. Suppose
```
sum_{i=1}^{L-1} c_i ≤ L,
d = L−1 − sum_{i=1}^{L-1} c_i ≥ −1.
```
Use the standard PLRS initial conditions H_1=1, H_n=1+sum_{i<n}c_i H_{n−i} for 2≤n≤L, and the homogeneous recurrence thereafter. Write the zero-based Brown gaps b_n=1+sum_{j=1}^n H_j−H_{n+1} for n≥0, and b_n=0 for n<0. Let Z={t:0≤t<L, b_t=0}. The sequence is complete if and only if

1. b_t≥0 for every 0≤t<L;
2. b_{L+t}≥0 for every t in Z.

In that case b_{n+L}≥b_n at **every** integer n. In particular the first 2L Brown gaps suffice; more sharply, if the initial gaps are nonnegative then the first L+1+max Z suffice. The set Z is independent of N and nonempty (b_0=0). The sharp endpoint L+g+1≤2L−1 of the binary-prefix theorem is recovered whenever c_1,...,c_g are ones, c_{g+1}=0, and all subsequent initial gaps through b_{L−1} are positive. No positivity assumption is needed at other initial indices for the general zero-sensitive test.

The first 2L−1 gaps suffice on the entire subclass with b_{L−1}>0. Whether the endpoint 2L can always be lowered to 2L−1 on the remaining bounded-sum subclass is not claimed.

## 1. Exact signed forcing

All H_n are positive and strictly increasing: before the homogeneous stage the added unit and c_1=1 suffice, and afterwards the positive terminal term suffices. Brown's criterion says completeness is equivalent to all b_n≥0. For formal power series C(z)=sum_{i=1}^L c_i z^i, H(z)=sum_{n≥1}H_n z^{n−1}, and B(z)=sum_{n≥0}b_n z^n, the initial forcing gives H(z)=(1+...+z^{L−1})/(1−C(z)). Direct finite-sum coefficient extraction gives B(z)=[1+(2z−1)H(z)]/(1−z). Consequently
```
(1−C(z)) B(z)
 = [sum_{i=1}^{L−1}(1−c_i)z^i+(2−N)z^L]/(1−z).
```
Let p_n=sum_{i=1}^{min(n,L−1)}(1−c_i) for n≥0 and put q_n=p_n+(2−N)1_{n≥L}. Thus q_n=d+2−N for n≥L, and coefficient extraction gives the exact recurrence
```
b_n = sum_{i=1}^{L−1} c_i b_{n−i} + N b_{n−L} + q_n   (n≥0).  (1)
```
This includes the initial recurrence and does not assume each signed numerator coefficient nonnegative.

## 2. Compare gaps a full order apart

Define D_n=b_{n+L}−b_n for all integers n. If condition 1 holds, D_n≥0 for n<0, because b_n=0 there and b_{n+L} either lies in the initial window or also vanishes. Subtract (1) at n+L and n to obtain
```
D_n = sum_{i=1}^{L−1} c_i D_{n−i}
      + N D_{n−L} + q_{n+L}−q_n.                   (2)
```
Induct strongly on n≥0. If n<L and b_n=0, condition 2 is exactly D_n≥0. If n<L and b_n>0, then b_n≥1 by integrality, and (1) together with initial nonnegativity gives b_n≥p_n. In this case D_{n−L}=b_n, and the last two terms of (2) combine to
```
N b_n+d+2−N−p_n
 = (N−1)(b_n−1)+(d+1)+(b_n−p_n) ≥ 0.             (3)
```
Every preceding D is nonnegative by the induction hypothesis. For n≥L, both forcing terms are the same constant and (2) is homogeneous with nonnegative coefficients and positive lags, so the induction continues indefinitely. Finally b_{n+L}≥b_n and the initial nonnegative window imply all b_n≥0. Necessity of conditions 1 and 2 is immediate.

This is a proof for every length and every coefficient vector in the stated class. It does not appeal to asymptotics, the conjectured finite cutoff, a binary-word injection, or numerical testing.

## 3. Exact terminal threshold in quadratic arithmetic time

For a fixed prefix, all b_n for n<L are independent of N. If one is negative, no N works. Otherwise N=1 always works: after n=L the forcing is d+1≥0, so induction in (1) preserves nonnegativity. The signed numerator may still have negative internal coefficients.

For n<2L define integer arrays a_n,r_n, zero at negative indices, by
```
a_n = sum_{i<L} c_i a_{n−i}+p_n+2*1_{n≥L},
r_n = sum_{i<L} c_i r_{n−i}+(1−a_{n−L})*1_{n≥L}.
```
For n<L, r_n=0 and a_n=b_n. For L≤n<2L the terminal lag accesses only those initial entries. Induction in (1) therefore proves b_n=a_n−N r_n throughout this window. Since N=1 satisfies all conditions, a_n−r_n≥0; any constraint with r_n≤0 holds for every N≥1. Because a_0=0, r_L=1, so at least one upper constraint exists. Thus the exact threshold is
```
T = min_{t in Z, r_{L+t}>0} floor(a_{L+t}/r_{L+t}),
complete iff 1≤N≤T.
```
Both arrays and the threshold require O(L²) integer arithmetic operations; with the coefficient sum bound, their entries have O(L log(L+2)) bits by the elementary recurrence norm bound. This is a genuine exact terminal classification, including arbitrary positions of coefficients larger than one. The earlier theorem that lowering a terminal coefficient preserves completeness is consistent with, but does not supply, this explicit threshold.

## 4. Sharp distinctions from binary behavior

Here B_j=b_{j−1} denotes the one-based gap.

- Prefix [1,0,0,2,2], L=6, d=0 has exact threshold 8. At N=9, B_7=−1 but B_8=0. Thus the final bottleneck of the binary theorem is not a valid general signed criterion, even with nonnegative cumulative deficits and strictly positive noninitial preterminal gaps.
- Prefix [1,0,0,3], L=5, d=0 has exact threshold 5. At N=5, both B_6 and B_7 vanish, and the sequence is complete. A single isolated critical zero is not a valid generalization.
- Prefix [1,0,3,0,3,0], L=7, d=−1 has exact threshold 3. At N=4, B_1,...,B_9 are nonnegative, but B_12=−2. Thus simply retaining the binary endpoint L+g+1 without accounting for additional initial zeros is false.
- Prefix [1,0,3,0,0,0,2], L=8, d=1, Z={0,1,3,4}, threshold 21. At N=22, B_1,...,B_12≥0 but B_13=−2. This attains the zero-sensitive endpoint L+1+max Z=13 exactly.

All these gaps can be checked directly from the source recurrence; the theorem proves the asserted completeness thresholds, not a finite-prefix surrogate.

## 5. Formal verification, computation and scoped priority

[SignedPrefix1.lean](../sims/SignedPrefix1.lean), local Lean 4.36.0-rc2 with --error=hasSorry, five named axiom reports PASS (only propext, Quot.sound, Classical.choice). The exact_zero_test theorem formalizes the iff at arbitrary order, and shift_healing_zeros proves the all-index comparison for a general zero-extended integer recurrence with nonnegative lag coefficients and constant forcing from k≤L. The PLRS formal-series bridge and affine threshold algorithm above are proved in prose, not claimed end-to-end kernel-formalized in this artifact.

[plrs_signed1.py](../sims/plrs_signed1.py): exact Python integers, all 8,788 prefixes of lengths L=2..9 with c1=1 and nonterminal sum ≤L; 4,719 have nonnegative initial gaps, of which 4,464 have a nonbinary prefix. At N in {1,T,T+1}, 14,145 distinct boundary runs through 6L terms verify direct source recurrence gaps, both threshold calculations, shift monotonicity on complete examples, and failure by the zero-sensitive endpoint. 481 nonbinary prefixes have an extra initial zero after the first missing lag. Four explicit examples above independently replayed. This is corroboration only, not the proof.

Source and scope: Bołdyriew–Haviland–Lâm–Lentfer–Miller–Trejos Suárez, [arXiv:2010.01655v2](https://arxiv.org/abs/2010.01655v2), Definition 1.1, Theorem 1.7, Theorem 1.13, Theorem 3.3 and Conjecture 3.7. Direct PDF text accessed 2026-12-13 (p.3 source recurrence, p.13 strict-gap theorem, p.22 conjecture; screenshot renderer failed). Their theorem 3.3 requires strict gaps throughout the latter initial window, unlike the zero-sensitive criterion here. Newton [arXiv:2611.10200v1](https://arxiv.org/abs/2611.10200), 6 Nov 2026, solves the leading-unit/zero-block threshold and monotonicity; the indexed abstract and theorem statement confine its threshold to that pattern. The Director/A44 arbitrary binary-prefix result is already independently accepted, and the prior special patterns and terminal-coefficient monotonicity receive no novelty claim here. Targeted searches for signed nonterminal coefficient sums, shifted Brown-gap comparison and finite tests found no equivalent bounded-sum exact zero test; this is favorable scoped evidence, not exhaustive priority clearance. Source PDF/HTML for Newton was inaccessible directly; use the existing Director priority note and indexed abstract.

**Remaining obligations:** independent mathematical review and scoped literature audit of this new signed subclass; settle whether 2L−1 suffices when b_{L−1}=0; extend the shift comparison to d<−1, where (3) loses its uniform sign. The original unrestricted conjecture remains false and already counted once in the separate dossier.
