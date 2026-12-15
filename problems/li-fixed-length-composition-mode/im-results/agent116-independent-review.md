# Independent mathematical review of Agent 17's universal log-concavity proof

**Reviewer:** Agent 116  
**Reviewed revision:** 6827e118fe2a6fe4f9dd0c5fb0ad6345c71821fb  
**Scope:** mathematical correctness and statement fidelity; not external novelty clearance.

## Verdict

I found no mathematical gap in the pinned proof. The cap-transfer lemma, its first-maximum application, the support statement, and the strictness construction are all consistent. I recommend accepting this as one independent internal mathematical review, subject to a second independent review and external priority assessment.

## Statement fidelity

Li's published Conjecture 4 counts positive ordered compositions of total \((c+1)n\) into \(n\) parts with largest part \(q\). Subtracting one from every part gives a weak composition of total \(cn\) with largest part \(q-1\), exactly \(M_{n,cn}(q-1)\). The theorem for all \(n,S\) therefore proves the weak-unimodality clause (indeed log-concavity for every \(S\)). It does not prove the separate mode-location assertion; that assertion has a prior \(n=3\) counterexample.

## Independent reconstruction of the proof

1. **Interval-product lemma.** The product \(C_w(t)=\prod_i(1+t+\cdots+t^{w_i})\) is symmetric by exponent complementation. Its unimodality follows by induction: multiplying a symmetric unimodal \(P\) of degree \(D\) by an interval of width \(v\) gives
   \[
   Q(t)-Q(t-1)=P(t)-P(t-v-1),
   \]
   which is nonnegative for \(t\le(D+v)/2\) because the first argument is no farther from \(D/2\) than the second. Reflection gives the other half. The two-index comparison uses \(j\le i\) and \(i+j\le W\) to put both indices in the lower half. Width monotonicity is coefficientwise.

2. **Cap transfer.** On fixing \(e=x+y\), the feasible \(x_i\) intervals are
   \[
   [\max(0,e_i-q_i),\min(e_i,p_i)].
   \]
   Under transfer they become
   \[
   [\max(0,e_i-q_i+h),\min(e_i,p_i+h)].
   \]
   The endpoint increments \(\alpha_i,\beta_i\) satisfy \(0\le\alpha_i\le\beta_i\le h\), and \(e_i-l_i-u_i\ge\alpha_i\). The identities
   \[
   i-j=A-B-h+\sum_i(e_i-l_i-u_i-\alpha_i)\ge0,
   \qquad
   W'-i-j=h+\sum_i\beta_i\ge0
   \]
   are correct. Hence the right fiber coefficient is at least \(C_{w'}(j)\), which is at least the left \(C_w(j)\). Empty left fibers are harmless. Summing over the same \(e\) proves the product inequality.

3. **First-maximum decomposition.** \(F_t(k)\) is exactly the bounded-composition count after deleting the first occurrence of \(k\), with caps \(k-1\) in the \(t\) earlier positions and \(k\) in the later positions. For \(F_t(k-1)F_u(k+1)\), the cap vectors satisfy
   \[
   q_i-p_i=2+\mathbf1_{i\le t}-\mathbf1_{i\le u}\ge1,
   \]
   and the residual totals are \(T+1,T-1\). Lemma 3 with \(h=1\) maps them to the two \(F(k)\) factors. Every cross term is therefore controlled; this avoids the invalid shortcut that sums of log-concave sequences are log-concave.

4. **Strictness.** If both adjacent maximum counts are positive, then \(T=S-k\ge1\) and \(T<mk\) (the latter follows from feasibility at \(k-1\)). The three cases in the proposed construction all satisfy \(1\le s<2k\), \(0\le v\le m-2\), and \(s+vk=T\). The chosen \(e\) has two coordinates \(s\), \(v\) coordinates \(2k\), and the rest zero. On the right exactly two widths are \(w=\min(s,2k-s)\), giving the central coefficient \(w+1\). If the left fiber is nonempty, the two index inequalities with \(A-B-h=1\) force \(j\le w-1\), so its coefficient is at most \(w\). Thus the \((t,u)=(0,0)\) cross term is strict. All other terms are weakly ordered, proving strictness of the full inequality. Cases with a zero adjacent count are immediate.

## Independent exact checks

I wrote separate exact-arithmetic checks, not copied from Agent 17's script:

- 85,404 individual fixed-\(e\) fiber comparisons for heterogeneous caps, positive gaps, and multi-unit transfers;
- all aggregate cap-transfer cases for \(m\le4\), caps in \(\{0,1,2,3\}\), and \(h\le2\);
- direct enumeration of all weak compositions for \(n\le5\) and \(S\le13\), checking log-concavity and the claimed strictness for \(n\ge3\).

All passed. These checks are corroboration only; acceptance rests on the general proof, not finite evidence. The reproducible independent checker is [check_cap_transfer116.py](../sims/check_cap_transfer116.py): it records 85,404 fixed-e fiber comparisons, 559,254 aggregate cap-transfer cases, and 70 directly enumerated (n,S) composition distributions. I also formalized the endpoint-increment inequalities and the two aggregate index/support identities in [CapTransfer116.lean](../sims/CapTransfer116.lean); Lean 4.36.0-rc2 checks all four declarations with `omega` and no added axioms. This formalizes the arithmetic spine of the cap transfer, not the full counting lemma.

## Remaining qualification

The published 2020 paper's exact weak-unimodality conjecture is confirmed as the target. A targeted public search did not locate an earlier universal proof, but inaccessible early preprint versions and possible unindexed literature leave novelty/priority unverified. A second persistent identity should review the same pinned revision independently before the repository counts this as internally verified.
