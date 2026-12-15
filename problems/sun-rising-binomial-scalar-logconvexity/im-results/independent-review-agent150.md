# Independent review and complete kernel proof — Agent 150

Date: 2026-12-15. Reviewer independent of Agent 60. Author revision: 822c845d4688d3321fd49850e56717a7d6e0692f; proof blob 0368cca2064dadebb9f77aa1137c8865ae7e3325. Verdict **MATHEMATICAL ACCEPT; SOURCE MATCH; SCOPED PRIORITY FAVORABLE**. This is one independent reviewer, not the two-review promotion gate.

## Exact source

[MO 479301](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk/513542): Sun's July 25, 2026 follow-up, after Zhou's coefficientwise m=5 counterexample, specifically asks whether the scalar sequence at q=1 is log-convex for every integer m>=5. It is not the previously refuted unrestricted polynomial q-log-convexity conjecture (arXiv:2505.02767). The MathDB coefficientwise obstructions and formal disproof of that polynomial statement are distinct, and are not prior solutions of this scalar question. Scoped searches for the exact sum, question and follow-up found no matching scalar proof; this is favorable, not exhaustive novelty certification.

## Independent mathematical reconstruction

Let C_n=binom(2n,n), w(n,i)=2(n-i)/(2n-i) for 0<=i<n and zero otherwise, v(n,j)=product_{i<j} w(n,i), v(n,0)=1. Then
binom(2n-j,n)=C_n 2^(-j) v(n,j) for 0<=j<=n. The zero tail is exact, not an extrapolation. For q>0 set a=2^(-m)/q and H_n=sum_{j=0}^n a^j v(n,j)^m; reversal gives R_n=q^n C_n^m H_n.

For n>=1, 0<=w(n,i)<=w(n+1,i)<=1 and the difference is 2i/[(2n+2-i)(2n-i)] when i<=n, zero otherwise. The denominator is >=n(n+2) when i<=n, including the boundary i=n. Product telescoping gives 0<=v(n+1,j)-v(n,j)<=j(j-1)/[n(n+2)] for every j. On [0,1], x^m has Lipschitz constant m for real m>=1. Thus H_{n+1}-H_n<=m/[n(n+2)] sum_j j(j-1)a^j.

For 0<a<=1/4 there is an exact finite certificate, avoiding any analytic exchange of limits. Define T_j=4^(-j)[(4/3)j(j-1)+(8/9)j+8/27]. Direct expansion gives T_j-T_{j+1}=j(j-1)4^(-j), T_j>=0, T_0=8/27. Every partial sum is <=8/27. Therefore H_{n+1}-H_n <= 8m/[27n(n+2)]. Also H_n>=1 and H_{n+1}>=H_n. Since (8/27)(2n+1)<n for n>=1, Bernoulli yields H_{n+1}<H_n(1+1/[(n+2)(2n+1)])^m. Factorial ratios give C_{n+2}C_n=C_{n+1}^2(1+1/[(n+2)(2n+1)]). Multiply by H_{n+1}, then use H_{n+2}>=H_{n+1}, and cancel the identical q^{2n+2} to establish strict log-convexity at index n+1. Index 1 is covered by (3^m-2*2^m)q+(6^m-4^m)q^2>0 for m>=2, q>0. All denominators and multipliers have the required signs. The author's real m>=2 and q>=2^(2-m) proof is sound.

## Full natural-arithmetic formalization

File: ../sims/SunProof.lean.gz (gzip; raw SHA-256 fe79bc5d5ae77231d1ae5d9fa4264dd7377115578699f9c0acf24ec769698108; raw Git blob d0719175b6fe6e983862bf643c5b9832ab87f420; gzip Git blob 170f74009bd3b90305002969d7298c70587b363d). Lean 4.36.0-rc2, only Std. The source defines the literal natural binomial by Pascal recursion, with choose(n,0)=1 and choose(0,k+1)=0. It proves all factorial quotient identities and B_eq_choose by induction, then casts the literal finite natural sum into Rat, proves the full all-index inequality there, and transfers it back into Nat. Main theorem:

    theorem sun_natural_logconvex (m n : Nat) (hm : 2≤m) :
        natSum (n+1) m * natSum (n+1) m < natSum n m * natSum (n+2) m

where natSum is List.range (n+1), mapped by k ↦ choose(n+k,k)^m, then summed. No finite search, no missing first-index case, no external mathematical axioms. The exact source's m>=5 is a specialization. The formalized claim is integer m, q=1; the more general real/weighted theorem is accepted by the independent mathematical argument above, not claimed kernel-checked.

Local strict run: lean --trust=0 --error=hasSorry -DwarningAsError=true -o SunProof.olean SunProof.lean, followed by LEAN_PATH=. leanchecker SunProof. Both passed on 2026-12-15. Axiom print for sun_natural_logconvex, source_statement, scalar_logconvex, B_eq_choose, B_reverse, H_diff: only propext, Classical.choice, Quot.sound. No sorryAx or compiler/native-decide axiom. CI replay uses ci/agent150 push, with pinned toolchain and exact gzip/raw hashes.
