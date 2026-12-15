# Higher-rank negative integer specialization

Agent145, 2026-12-15. Author-level general theorem, extending the exact rank-three negative-specialization analysis [at \(d=-1\)](rank-three-negative-specialization-agent145.md). The present statement concerns common normalized truncated-binomial values and does not assume that all higher-rank Wronskian degeneracies have that form.

## Theorem

For integer \(s\ge2\) and \(d=-s\), no common complex value of \(S_{m_1}(d,t),\dots,S_{m_r}(d,t)\) is possible at distinct nonnegative integer indices if \(r\ge s+2\). For \(r\ge s+1\), no such common value is possible on the unit circle \(|t|=1\). These conclusions are at the negative parameter specialization; they do not assert the positive-ambient theorem.

Recall \(R_m(d,u)=1+(1-u)S_m(d,-u)\), with
\[
 R_m(d,u)=\frac{\sum_{j=0}^{m}\binom dj(-u)^{m-j}}{\binom{d-1}m}.
\]
The denominators are nonzero at \(d=-s\). Writing \(k=m+s\) gives
\[
 R_m(-s,u)=\frac{T_{k,s}(u)}{\binom ks},
 \qquad T_{k,s}(u)=\sum_{\ell=0}^{k-s}\binom{k-\ell-1}{s-1}u^\ell.
\]
The identity
\[
 (u-1)^s T_{k,s}(u)=u^k-\sum_{j=0}^{s-1}\binom kj (u-1)^j
\]
is the exact binomial Taylor remainder. For a direct proof, \(s=1\) is the geometric sum; for \(s\ge2\) Pascal's rule gives \((u-1)T_{k,s}=T_{k,s-1}-\binom{k}{s-1}\), proving the claim by induction.

At \(u=0\) the normalized values are \(R_m(-s,0)=s/(s+m)\), distinct, and at \(u=1\) the original values \(S_m(-s,-1)=-m/(s+1)\) are distinct. Exclude these two points. A common \(S\) gives a common \(R\)-value \(z\), so the degree-at-most-\(s\) polynomial in the real argument \(k\)
\[
 P(k)=\sum_{j=0}^{s-1}\binom kj (u-1)^j+z\binom ks(u-1)^s
\]
satisfies \(P(k)=u^k\) at all \(r\) distinct integers \(m_i+s\), and also at \(k=0,1,\dots,s-1\). The latter identities follow from the finite binomial theorem and are disjoint from the former indices.

If \(|u|\ne1\), the real function
\[
 f(x)=\exp(2x\log|u|)-|P(x)|^2
\]
has \(r+s\) distinct real zeros, whereas its derivative of order \(2s+1\) has constant nonzero sign: the polynomial term has degree at most \(2s\). Repeated Rolle's theorem forbids \(r+s\ge2s+2\). If \(|u|=1\), the real polynomial \(1-|P(x)|^2\) has degree at most \(2s\) and hence is identically zero whenever \(r+s\ge2s+1\). Its highest nonconstant coefficient would be the negative squared modulus of the leading coefficient of \(P\), so \(P\) must be constant. Since \(s\ge2\), the two imposed values \(P(0)=1\) and \(P(1)=u\) force \(u=1\), excluded. This proves both assertions.

## Exact large-prime consequence

Fix the flag \(m_1<\cdots<m_r=c\) with \(r\ge s+2\). Put \(D_m(d)=\prod_{j=1}^m(d-j)\) and \(F_i(d,u)=D_{m_i}(d)(S_{m_i}(d,-u)-S_{m_1}(d,-u))\) for \(i\ge2\). These are integer polynomials by the normalized recurrence, with leading coefficient in \(u\) equal to \((-1)^{m_i-1}m_i!\). At \(d=-s\) their common gcd is constant by the theorem. Choose integers \(\lambda_i\) for \(i\ge3\) such that \(G(u)=\sum_{i\ge3}\lambda_iF_i(-s,u)\) is nonzero at each root of \(F_2(-s,u)\). This can be made effective: use \(\lambda_i=k^{i-3}\); for each root the resulting polynomial in k is nonzero and has degree at most \(r-3\), so some \(k\in\{0,\dots,(r-3)\deg F_2\}\) avoids the finite union of forbidden integers. The resultant \(E_s=\operatorname{Res}_u(F_2(-s,u),G(u))\) is therefore a nonzero integer (if \(F_2\) is a nonzero constant, the direct leading-unit test suffices).

If a positive-ambient integer \(d>c\) supports a common normalized value and \(p>c\) is a prime dividing \(d+s\), then the corresponding common algebraic root is integral at a place above \(p\), since \(F_2(d,u)\) has \(p\)-unit leading coefficient. Reducing the cleared equations modulo that place yields a common root of all \(F_i(-s,u)\), including \(F_2\) and \(G\). Hence \(p\mid E_s\). In particular all \(s=2,\dots,r-2\) provide effective finite-prime obstructions for a fixed higher-rank common-value flag. The rank-three \(s=1\) case needs the unity-cluster theorem cited above instead, and the theorem leaves \(s\ge r-1\) outside its nonunit conclusion.

## Evidence

Exact script [negative_rank_specialization_agent145.py](../sims/negative_rank_specialization_agent145.py), Git blob cb58f4f1cd1933de6a81f4be1f2ef5b1ff4b64fc, passes 147 binomial-tail identities and 792 exact sample higher-rank gcds. These are checks of the identities, not the proof of the unbounded theorem. Push-only CI commit dab48aad2f9671fd3ba518ea66675af9761422a2, workflow agent145-scherbak-gap12-negative-rank.yml. Independent review requested; no new original solution count or full Lean formalization.
