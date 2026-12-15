# Independent audit of the reverse-arm residue reduction

**Status: conditional ACCEPT of the analytic reduction; HOLD on a full-range independent verification of the finite censuses. This is not a solution of Conjecture 5.3 and does not increase the verified-solution count.**

## Scope and exact assumptions

The audited specialization is
\[
M=1089,\qquad S=363,\qquad n=2,\qquad L=5,
\qquad W=S+A,\qquad K=3M+W=3630+A,
\]
with \(1\le A\le484\). The proof is conditional on the A54 joint-base-saturation fine face and the A68 exterior-residue identity/isolation lemma:

- At the fine \(R=242\) face, the positive blocks meeting the internal tree number \(P=5\) or \(6\), with one or two maximum-leaf singleton positive blocks. Their stripped masses are multiples of \(121\); the only possible internal positive-block masses are \(121\) and, in the five-block case, at most one \(242\). The internal-zero/light-leaf exchange and the terminal-path geometry are used in the A75 bounds. In particular, a strict interior segment of a terminal path has no side branch and its positive block has one outgoing cut; the source endpoint has the extra leaf edge and outdegree two. The endpoint distinction is essential to the \(121/242\) mass congruences.
- For a connected ideal \(D\), \(E(D)=\operatorname{mass}(D)+1089(1-\operatorname{outdeg}(D))\). The A68 bounds give \(|E(D)|<K\) for fewer than five boundary components and \(|E(D)|<2K\) for five. Thus the only proper connected ideals with exponent divisible by \(K\) are the minimum-suffix family with exponent \(-K\). They share the junction hull and are pairwise incompatible. Also \(K\nmid 2M\), since \(K\ge3631>2178=2M\).

These conditions isolate the possible order-\(K\) denominator factors; all other connected-ideal denominator factors must be units in the primitive-lift ring below. The A54/A68 hypotheses are not proved by the present audit; their stated numerical consequences and their use in the reverse-terminal-path argument were checked against the cited source notes.

## Exterior numerator and tied-residue transfer

For a reverse terminal path with internal prefix masses \(s_1,\ldots,s_r\), total internal mass \(A\), and terminal leaf weight \(w\), put
\[
b=X^{-(M+w)},\qquad u_j=X^{M-s_j},\qquad u_A=X^{-A}.
\]
The exact order-reversing label sum is
\[
G_P=
\frac{\prod_j(1-bu_j)-b\prod_j(1-u_j)}
{(1-b)\prod_j(1-u_j)\prod_j(1-bu_j)},
\]
where the product includes the terminal prefix \(u_A\). This follows by writing the source label as the sum of nonnegative successive differences and summing the terminal leaf label from \(0\) to the source label.

After multiplying the residue identity by the common units from the unchanged internal cuts and by \((1-u_A)(1-b)\prod_{j<A}(1-u_j)\), the omitted-arm contribution is exactly
\[
F_i=
1-
\frac{b_i(1-X^{-A})}{1-b_iX^{-A}}
\prod_{j<A}\frac{1-u_j}{1-b_i u_j}.
\]
The unchanged cuts on the other arms contribute a common unit \(V_i\). The residue equation for a nonsymmetric tied family is therefore
\[
\sum_i V_iF_i=0.
\]
It is not legitimate to replace this by \(F_i=0\) termwise unless the relevant family is a single orbit and its orbit size is a unit. The A75 distinction between unique/orbit cases and genuine tied sums is mathematically necessary.

## Primitive-lift ring and norm formula

Since \(h\mid1089\) and \(K\in[3631,4114]\), the only divisor of \(1089\) above \(363\), namely \(1089\), cannot divide \(K\); hence \(h\le363\) and \(t=K/h\ge11\). Let \(h=\gcd(M,K)\), \(t=K/h\), and \(v=M/h\). Write \(h=h_sh_c\), with \(h_s\) supported on primes dividing \(t\), \(\gcd(h_c,t)=\gcd(h_s,h_c)=1\). Let \(N\) be \(\Phi_t(2)\) after removing every prime-power factor supported on primes dividing \(K\). A primitive-prime divisor of \(2^t-1\) survives, and every prime \(\ell\mid N\) has \(\operatorname{ord}_\ell(2)=t\) and \(\ell\equiv1\pmod t\), so \(\ell\ge13\) and every orbit size dividing \(5!=120\) is a unit modulo \(N\). Set
\[
a=2^{v^{-1}\bmod t},\qquad
c=a^{h_c^{-1}\bmod t},\qquad
\Psi(X)=c^{\varphi(h_c)}\Phi_{h_c}(X^{h_s}/c),
\]
and \(R=(\mathbb Z/N)[X]/(\Psi)\).

For every residue characteristic \(\ell\mid N\), \(c\) has exact order \(t\). A root \(x\) of \(\Psi\) satisfies \(x^{h_s}=c\zeta\), with \(\zeta\) primitive of order \(h_c\), so \(x^{h_s}\) has order \(th_c\). Also \(x^K=1\); comparing prime-adic orders forces \(x\) to have exact order \(K\). Since \(N\) is coprime to \(K\), the quotient is finite etale in each residue characteristic. Consequently \(1-X^e\) is a unit whenever \(K\nmid e\).

For \(g=\gcd(h_s,e)\) and \(d=h_c/\gcd(h_c,e)\), the product over the \(h_s\)-th roots above each primitive \(h_c\)-th root, followed by the cyclotomic product over those roots, gives
\[
\operatorname{Norm}_{R/(\mathbb Z/N)}(1-X^e)
=
\begin{cases}
(1-c^{e/g})^{g\varphi(h_c)},&d=1,\\
\Phi_d(c^{e/g})^{g\varphi(h_c)/\varphi(d)},&d>1.
\end{cases}
\]
This is a norm identity, not a converse to vanishing of the original residue polynomial.

## Independent computational and formal checks

1. **Composite coefficient ring.** For \(A=231\), \(K=3861\), \(h=99\), \(t=39\), \(v=11\), \(h_s=9\), \(h_c=11\), and \(N=9{,}588{,}151=79\cdot121369\). The quotient has rank \(90\). An independent multiplication-matrix determinant computation checked \(X^{99}=a\), \(X^{1089}=2\), \(X^{3861}=1\), 18 binomial norms, and 12 monomial norms against the formula. It also checked \(166{,}980\) denominator exponents from the reverse-arm families for coprimality of the predicted norm with \(N\). Reproduction: [agent7_composite_norm_audit.py](../sims/agent7_composite_norm_audit.py).
2. **Primitive-prime cross-check.** Replayed [verify_reverse_norm79.py](../sims/verify_reverse_norm79.py): 11 representative \(A\)-values, 26 signed exponents per value, the primitive-lift defining relations, and arbitrary-prefix polynomial factorization for prefix counts \(0\) through \(9\).
3. **Short-prefix finite checks.** Replayed the exact triple checker and exact sparse-polynomial replay for \(A=25,\ldots,30\): 720 rows, 2,013,480 profiles, 160 fingerprint hits, zero exact norm hits, zero exact survivors. Replayed the exact four-prefix checker and replay for \(A=5,\ldots,30\): 3,120 rows, 17,100,720 profiles, 1,671 fingerprint hits, zero exact norm hits, zero exact survivors. These are bounded reruns of the repository certificates, not an independent full-range implementation.
4. **Lean kernel checks.** Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` checks the norm/face inequalities, adjacent attachment identities, tied-suffix identities, and the 3/4/5-prefix polynomial expansions. The first check exposed a concrete defect in [ForestReversePrefixes100.lean](../sims/ForestReversePrefixes100.lean): its four-prefix pair-sum omitted the \(VY\) term, so the declaration failed and depended on `sorryAx`. The corrected pair-sum includes \(VY\); the declaration now kernel-checks. The unused hypothesis warning in [ForestAgent9FiveSibling.lean](../sims/ForestAgent9FiveSibling.lean) was also silenced so warning-as-error CI can check it.

## Verdict and remaining obligations

**CONDITIONAL ACCEPT**: the A54/A68 specialization, the exact exterior numerator, the primitive-lift unit argument, the composite-modulus norm formula, and the nonsymmetric tied-residue transfer are internally consistent under their stated premises. The corrected Lean four-prefix identity is now proved rather than left as a failed tactic declaration.

**HOLD** on treating the full reverse-arm frontier as independently verified: the complete A75/A9/A98 3/4/5-prefix and higher-prefix finite censuses have not been independently reimplemented or rerun over their entire claimed ranges here, and arbitrary nonsymmetric tied shapes still require their own complete census/structural closure. Existing full-range outputs remain reproducible author-level evidence. The original Conjecture 5.3 remains unresolved by this work.
