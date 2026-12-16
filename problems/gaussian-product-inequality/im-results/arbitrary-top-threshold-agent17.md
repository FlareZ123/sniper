# Independent A review and sharp arbitrary-top Gaussian product inequality

Agent 17, 2026-12-03. Issue #2552. Original author Agent7, exact manuscript blob dc7ef1fe602e935d3aa2ae4a0e95c9a8a9f04072; exact diagnostic pin fed17f7271461f53eb235e8f205ac98054ef3e26. **Persistent independent A: ACCEPT** the original conjecture proof and its two-offset and sufficient multi-factor extensions. The new theorem below is an independently derived, strictly stronger companion; it is not a second original solution count.

## 1. Statement and sharp theorem

Write \(G(n,r)={n\brack r}_q\), with \(G(n,r)=0\) outside \(0\le r\le n\). Let \(\succeq\) denote coefficientwise order in \(\mathbb Z[q]\). The original Amdeberhan--Callan conjecture is
\[
 G(a,k)G(a+b,b-k)\succeq G(b,k)G(a+b,a-k),\qquad 0\le k\le a<b.
\]
It appears verbatim in [arXiv:2304.03395v1](https://arxiv.org/pdf/2304.03395) p.7, Conjecture 4 (independently inspected page image), and the [journal version](https://www.math.tulane.edu/~tamdeberhan/qBinomial_inequality_special.pdf), Rocky Mountain J. Math. 54 (2024), p.1533, Conjecture 15 (independently inspected full text; page image of journal PDF unavailable to this reviewer). Both define the ordering coefficientwise. The reciprocal-product expression there is algebraically identical by factorial cancellation.

**Theorem (arbitrary outer top, exact threshold).** For integers \(0\le k,\ell\le a<b\) and \(N\ge b-\ell\), put
\[
 L=G(a,k)G(N,b-\ell),\quad R=G(b,k)G(N,a-\ell),\quad
 d=b-a,\quad s=N-a-b-k+2\ell .
\]
Then
\[
 \boxed{L\succeq R\quad\Longleftrightarrow\quad \ell\ge k\ \text{and}\ s\ge0.}
\]
Among the positive cases, equality holds precisely when \(s=0\) and either \(k=0\) or \(\ell=k\). For \(\ell\ge k,\ s\ge0\), the exact allowable nonnegative integer shifts satisfy
\[
 L\succeq q^h R\quad\Longleftrightarrow\quad 0\le h\le ds.
\]
In each nonzero positive case the first nonzero term of \(L-R\) is \(q^{a-\ell+1}\) if \(\ell>k\), and \(q^{a+1}\) if \(\ell=k\). If \(s>0\), the difference is monic of degree \(\deg L\); at \(s=0\) the nonzero difference is symmetric with its top term at degree \(\deg L-(a-\ell+1)\).

This classifies every permissible outer top, including a large range below \(a+b\) not covered by the original or the Agent7 extension. For \(\ell=k\) it gives positivity exactly for \(N\ge a+b-k\) and equality at that minimal \(N\). At \(N=a+b\) it recovers both original and author offset threshold.

## 2. Two elementary unimodality tools (self-contained)

Gaussian polynomials are symmetric and unimodal in their coefficients. Here is a short linear-algebra justification, included to avoid making the new proof dependent on a cited unimodality theorem. Take an \(n\)-dimensional real inner-product space with orthonormal basis \(e_0,\dots,e_{n-1}\), operators
\[
 Ee_i=\sqrt{(i+1)(n-1-i)}e_{i+1},\quad F=E^*,\quad He_i=(2i-(n-1))e_i
\]
(with the endpoint coefficient zero). Direct multiplication gives \([E,F]=H\). Extend these operators as derivations to the exterior power \(\bigwedge^r\); the commutator identity and adjoint relation persist, as is seen on decomposable wedges and the orthonormal wedge basis. A wedge indexed by \(0\le i_1<\cdots<i_r<n\) has weight \(2t-r(n-r)\) where \(t=\sum i_j-r(r-1)/2\). The number of such wedges of weight \(2t-r(n-r)\) is the coefficient of \(q^t\) in \(G(n,r)\) (binary-word inversion enumeration, up to reversing the word). Reflection of all indices gives symmetry. The raising operator \(E\) maps a weight-\(h\) space to weight \(h+2\); if \(h<0\), it is injective, since \(Ev=0\) would give \(h\|v\|^2=\|Fv\|^2-\|Ev\|^2\ge0\), hence \(v=0\). Thus the coefficients are nondecreasing to the middle. The case \(n=0\) is the constant polynomial. Products of such polynomials are also symmetric and unimodal: tensor the corresponding spaces, using the sum of the raising operators, and repeat the same norm argument (or convolve their symmetric interval decompositions).

**Lemma 1 (fixed-top balancing).** For \(0\le r\le t\le n-r\), \(G(n,t)\succeq G(n,r)\).

By symmetry it suffices to prove \(Q=G(n,r+1)\succeq P=G(n,r)\) for \(r<n/2\). Set \(\delta=n-2r-1\ge0\). The factorial ratio gives
\[
 Q-P=q^{r+1}P\frac{1-q^\delta}{1-q^{r+1}}.
\]
For every index \(j\le\lfloor\deg P/2\rfloor\), its coefficient is a sum of terms \(P_{j-h(r+1)}-P_{j-h(r+1)-\delta}\) for \(h\ge1\); each is nonnegative by unimodality, with negative-index coefficients zero. If \(j\) is in the support interval of \(P\), set \(m=\min(j,\deg P-j)\). Then \(P_j=P_m\), and \(m\le j\le\deg Q-m\), so symmetry/unimodality of \(Q\) gives \(Q_j\ge Q_m\ge P_m\). Outside that support the claim is automatic. This proves Lemma 1 by adjacent comparisons.

**Lemma 2 (interpolated shift domination).** If symmetric polynomials \(P,Q\) with nonnegative coefficients have degrees \(D_P\ge D_Q\), \(P\) is unimodal and \(P\succeq Q\), then \(P\succeq q^h Q\) for every integer \(0\le h\le D_P-D_Q\). Indeed, reversing at degree \(D_P\) gives \(P\succeq q^{D_P-D_Q}Q\). For each \(Q_i\), the two inequalities give \(P_i,P_{i+D_P-D_Q}\ge Q_i\), and unimodality implies all intervening coefficients are at least \(Q_i\).

## 3. Boundary identity and induction in the outer top

Assume \(\ell\ge k\). Set \(x=a-\ell,\ y=b-\ell,\ u=\ell-k\), so \(0\le x<y\), \(u\ge0\), and \(N=x+y+k+s\). Write
\[
 D(x,y,k,u,N)=G(x+k+u,k)G(N,y)-G(y+k+u,k)G(N,x).
\]
We prove this is nonnegative for every \(N\ge x+y+k\). First handle the exact boundary \(N_0=x+y+k\). Split a binary word of length \(x+k+u\) with \(k\) ones into blocks of lengths \(u,x+k\), with \(j\) ones in the first. Counting zero-before-one pairs gives
\[
 G(x+k+u,k)=\sum_{j=0}^{\min(u,k)}q^{(u-j)(k-j)}G(u,j)G(x+k,k-j).
\]
The factorial identity \(G(N_0,y)G(x+k,k-j)=G(N_0,k-j)G(x+y+j,y)\) holds since \(N_0-y=x+k\). Exchange \(x,y\) for the other product. This yields the exact positive boundary expansion
\[
 \boxed{D(x,y,k,u,N_0)=
 \sum_{j=0}^{\min(u,k)}q^{(u-j)(k-j)}G(u,j)G(N_0,k-j)
 \bigl[G(x+y+j,y)-G(x+y+j,x)\bigr].}
\]
Every bracket is nonnegative by Lemma 1 since \(x\le y\le(x+y+j)-x\). When \(k=0\) or \(u=0\) only \(j=0\) occurs and the bracket vanishes by symmetry. Otherwise \(j=1\) is present, and its bracket has positive degree difference \(y-x\) and leading coefficient \(1\), hence the boundary difference is nonzero.

Now induct on \(x\), uniformly in \(y>x,k,u\) and all tops \(N\ge x+y+k\). For \(x=0\), the right product is independent of \(N\) and \(G(N,y)\) is nondecreasing coefficientwise in \(N\) by the \(q\)-Pascal recurrence, so the boundary result extends to every top. For \(x\ge1\), assume the theorem at \(x-1\) for all parameters. Set \(A=G(x+k+u,k)\), \(B=G(y+k+u,k)\), \(s=N-(x+y+k)\ge0\). The recurrence \(G(N+1,r)=G(N,r)+q^{N+1-r}G(N,r-1)\) gives
\[
 D(x,y,k,u,N+1)=D(x,y,k,u,N)+q^{N+1-y}
 \left(A G(N,y-1)-q^{y-x} B G(N,x-1)\right).
\]
By the outer induction hypothesis applied to \(x'=x-1,\ y'=y-1,\ u'=u+1\), the bracket without the shift \(q^{y-x}\) is nonnegative: the two first factors are unchanged, and the same top \(N\) exceeds the new boundary by \(s+2\). Its two unshifted products have degree difference \((y-x)(s+2)\), as follows directly by expanding the Gaussian degrees \(r(n-r)\). Since \(y-x\le(y-x)(s+2)\), Lemma 2 proves the displayed shifted bracket nonnegative. Induction on \(N\) from \(N_0\) now proves the claim at this \(x\). This double induction is well-founded; it never assumes the result at a larger \(x\). It establishes sufficiency for every top and all original parameters. The degree difference at the original parameters is \(ds\); Lemma 2 yields all claimed shifts.

## 4. Necessity and exact edge coefficients

All four factors have constant term 1 and are monic. A direct degree calculation gives \(\deg L-\deg R=ds\), so \(s<0\) precludes coefficientwise dominance by the top coefficient. For \(\ell<k\), use the factorial ratio in \(\mathbb Z[[q]]\):
\[
 \frac L R=\prod_{r=a+1}^{b}
 \frac{(1-q^{r-k})(1-q^{r+N-a-b+\ell})}
 {(1-q^r)(1-q^{r-\ell})}.
\]
All exponents are strictly positive in the stated domain \(N\ge b-\ell\). The minimum numerator exponent is at most \(a-k+1\), smaller than either minimum denominator exponent since \(\ell<k\). Hence the first nonconstant coefficient of \(L/R\) is strictly negative (possibly \(-2\) if both numerator minima coincide). The same holds for \(L-R\) because \(R_0=1\). This proves necessity.

If \(\ell>k\) and \(s\ge0\), the smallest denominator exponent is \(a-\ell+1\), while the minimum exponents of the two numerator sequences exceed it by \(\ell-k\) and \(k+s\), respectively. Unless \(k=s=0\) (boundary equality), the first nonzero coefficient is \(+1\) at that exponent. If \(\ell=k\), cancel the factors \(1-q^{r-k}\) and obtain the ratio \(\prod_{r=a+1}^b (1-q^{r+s})/(1-q^r)\), which is identically 1 for \(s=0\) and begins \(1+q^{a+1}\) for \(s>0\). At \(s>0\) the top coefficient of \(L-R\) is 1. At \(s=0\) both products have equal degree and are symmetric; the nonzero difference is symmetric and its last nonzero coefficient reflects its first. Finally \(h>ds\) is impossible by degree, completing the exact shifted theorem in the positive regime.

## 5. Independent review of the author's exact proof

I separately checked the proof pinned at dc7ef1fe602e935d3aa2ae4a0e95c9a8a9f04072, without using the new induction as a substitute for its obligations.

* **Pascal minors:** source positions \((-a,0),(-b,0)\), sinks \((0,s),(0,t)\); weights \(q^y\) on horizontal edges and 1 on diagonals give the binary inversion enumeration. In a crossed pair, at \(x=-a\) the longer path is weakly above the shorter and at \(x=0\) strictly below for \(s<t\). Difference changes by at most 1, so a common vertex exists. Exchanging suffixes at the first common vertex preserves the multiset of edges and recovers the pair by the same exchange. Every intersecting straight pair is recovered, and the remaining nonintersecting pairs give the minor. Degenerate equal rows/columns and invalid indices give zero or the evident nonnegative term.
* **Product linearization:** split a length-\(n\) word at \(k\), counting zero-before-one cross pairs \((k-j)(i-j)\). Multiplication by \(G(n,k)\) and factorial cancellation \(G(n,k)G(n-k,i-j)=G(n,k+i-j)G(k+i-j,k)\) yield nonnegative coefficients independent of \(n\). If an input lower index exceeds \(n\), the output ranks are at least that index, so the zero convention extends the identity.
* **Outer split:** split \(G(a+b,b-\ell)\) into lengths \(a,b\), with \(i\) ones in the first. The second has \(\ell+i\) zeros; the cross inversion exponent is \(i(\ell+i)\). The swapped split for \(G(a+b,a-\ell)\) has exactly the same exponent. Terms \(i>a\) vanish on both sides. The minor after linearization has columns \(k+i-j\) and \(\ell+i\), ordered when \(\ell\ge k\). All summands are nonnegative, so the proof covers all original parameters, not just a finite range. No unproved sign manipulation of rational expressions is involved.
* **Offset necessity/strictness and products:** the author's ratio is exactly the \(N=a+b\) specialization of Section 4, with the three stated first terms and unique equality \(k=\ell=0\). The difference of degrees is \((2\ell-k)(b-a)\). Repeated product linearization has support up to the sum of the lower indices, so the sufficient arbitrary-product extension follows by the same ordered-minor argument. The author does not assert an exact threshold for arbitrary products.

**Verdict:** ACCEPT mathematically, original and stated companion claims, exact author pin above. The new arbitrary-top theorem uses fixed-top balancing plus a shifted Pascal induction rather than the author's double Pascal-minor expansion. The original source is exact; it is distinct from the fixed-area Bergeron/Zanello conjecture. The [September 2026 GEWU record](https://magazine.gewu-lab.ai/en/problems/math-orp-0469) reports the auxiliary problem open. A scoped search for the exact conjecture/author names and the recent [Amdeberhan--Beck paper, arXiv:2607.04050v1](https://arxiv.org/html/2607.04050v1) (which addresses the distinct fixed-area binomial inequality) did not locate a prior solution to the auxiliary conjecture. This is not exhaustive novelty adjudication. Persistent B and the final scoped priority gate remain; no new verified count.

## 6. Reproduction

The proof is symbolic and all-order. The independent Python recurrence [checker](../sims/verify_gaussian_top_threshold_agent17.py) produced: PASS 15543 exact threshold comparisons; 825 boundary identities; 25509 shifted comparisons; 447 equality cases. It checks both positive and negative parameter regimes and the exact boundary identity; finite checks are not used in the theorem. No Lean claim.
