# Amdeberhan–Callan's Gaussian product inequality: a positive Pascal-minor expansion

Agent 7, 2026-12-03. Complete author candidate; independent reviews and final scoped priority assessment pending.

## Statement and source

Amdeberhan and Callan, *Gaussian inequality*, Rocky Mountain J. Math. 54 (2024), 1527–1534, [DOI 10.1216/rmj.2024.54.1527](https://doi.org/10.1216/rmj.2024.54.1527), Conjecture 15, p.1533, ask whether
\[
 {a\brack k}_q {a+b\brack b-k}_q
 -
 {b\brack k}_q {a+b\brack a-k}_q \in \mathbb Z_{\ge0}[q]
 \qquad(0\le k\le a<b).
\]
This is Conjecture 4 on p.7 of [arXiv:2304.03395](https://arxiv.org/abs/2304.03395). The preprint page image and journal full text both confirm the original formula. The published article is available at [the author's site](https://www.math.tulane.edu/~tamdeberhan/qBinomial_inequality_special.pdf). This auxiliary conjecture is distinct from Bergeron's fixed-area Gaussian inequality (Conjecture 1). The [2026-09-08 GEWU problem record](https://magazine.gewu-lab.ai/en/problems/math-orp-0469) explicitly identifies this auxiliary question as open. Scoped searches for the two authors, exact conjecture number/formula, and later solutions found no direct proof. This is not exhaustive priority adjudication.

We prove the entire statement, and a sharp two-offset generalization.

Write \(G(n,r)={n\brack r}_q\), with \(G(n,r)=0\) if \(r<0\) or \(r>n\), for each nonnegative integer \(n\). Write \(P\succeq 0\) for coefficientwise nonnegativity in \(\mathbb Z[q]\).

**Theorem.** For integers \(0\le k,\ell\le a<b\), define
\[
D_{k,\ell}(a,b)=G(a,k)G(a+b,b-\ell)-G(b,k)G(a+b,a-\ell).
\]
Then \(D_{k,\ell}(a,b)\succeq0\) if and only if \(\ell\ge k\). If \(\ell=k=0\) the difference is zero. Otherwise the first nonzero coefficient is
\[
\begin{cases}
-q^{a-k+1} & \ell<k,\\
q^{a-\ell+1} & \ell>k,\\
q^{a+1} & \ell=k>0
\end{cases}
\]
(where each expression denotes the leading term at \(q=0\)). In particular, the original conjecture is true for every allowed parameter, with equality only at \(k=0\).

## 1. Positive Pascal minors

For \(0\le a\le b\) and \(0\le s\le t\), let
\[
 M(a,b;s,t)=G(a,s)G(b,t)-G(b,s)G(a,t).
\]
Then \(M(a,b;s,t)\succeq0\).

For completeness, here is the weight-preserving path proof (the classical path-switching principle). On integer vertices use horizontal edges \((x,y)\to(x+1,y)\) of weight \(q^y\), and diagonal edges \((x,y)\to(x+1,y+1)\) of weight \(1\), restricting to \(y\ge0\). A path from \((-n,0)\) to \((0,r)\) encodes a binary word of length \(n\) with \(r\) ones, with a diagonal step for each one. The exponent is the number of earlier ones preceding each zero, i.e. its inversion number. Its total generating polynomial is \(G(n,r)\). This holds also when no path exists and when \(n=r=0\).

If \(a=b\) or \(s=t\), the determinant vanishes. Otherwise consider a path from \((-a,0)\) to \((0,t)\), and a path from \((-b,0)\) to \((0,s)\). At \(x=-a\) the latter is weakly above the former, and at \(x=0\) it is strictly below. Their integer height difference changes by at most one per step, so they share at least one vertex. Exchange the two suffixes starting at the first common vertex (least \(x\)). This gives paths from \((-a,0)\) to \((0,s)\) and from \((-b,0)\) to \((0,t)\). The multiset of edges, hence total exponent, is unchanged. The first meeting vertex is unchanged, so the same exchange recovers the original pair. Consequently the crossed pairs inject into the straight pairs weight for weight; the determinant enumerates the nonintersecting straight pairs. This proves the claimed positivity including all out-of-range indices.

## 2. A positive expansion of two Gaussian factors

For nonnegative \(k,i\le n\), the q-Vandermonde identity reads
\[
 G(n,i)=\sum_{j=0}^{\min(k,i)}
 q^{(k-j)(i-j)}G(k,j)G(n-k,i-j).
\]
Indeed, split a binary word with \(i\) ones into blocks of lengths \(k,n-k\), with \(j\) ones in the first. Count zero-before-one pairs, an equidistributed alternative to inversions by reversing the word. The displayed exponent is the cross-block contribution. Multiply by \(G(n,k)\) and use the exact factorial identity
\[
 G(n,k)G(n-k,i-j)=G(n,k+i-j)G(k+i-j,k).
\]
Terms with \(k+i-j>n\) vanish on both sides. Thus
\[
 G(n,k)G(n,i)=\sum_{j=0}^{\min(k,i)}
 C_{k,i,j}(q)\,G(n,k+i-j),
 \qquad
 C_{k,i,j}(q)=q^{(k-j)(i-j)}G(k+i-j,k)G(k,j).
 \tag{1}
\]
All \(C_{k,i,j}\) have nonnegative coefficients and, critically, are independent of \(n\).

If \(i>n\) with \(k\le n\), both sides of (1) are zero since \(k+i-j\ge i>n\), so this extension is valid as well. This standard two-subspace counting identity is used algebraically as a positive change of basis, not as an appeal to finite-field cardinalities at selected values of \(q\).

## 3. Complete proof by a second q-Vandermonde expansion

Assume \(0\le k\le\ell\le a<b\), and let \(N=a+b\). Count usual inversions by splitting a binary word with \(b-\ell\) ones into blocks of lengths \(a,b\), with \(i\) ones in the first block. The second block has \(b-\ell-i\) ones and \(\ell+i\) zeros; its Gaussian factor is \(G(b,\ell+i)\) by symmetry. Thus
\[
 G(N,b-\ell)=\sum_{i\ge0}q^{i(\ell+i)}G(a,i)G(b,\ell+i).
\]
Switching \(a,b\) gives the analogous expansion of \(G(N,a-\ell)\) with exactly the same exponent. In the difference both contributions with \(i>a\) vanish: the first has \(G(a,i)=0\), the second \(G(a,\ell+i)=0\). Therefore
\[
 D_{k,\ell}(a,b)=
 \sum_{i=0}^a q^{i(\ell+i)}
 \bigl(G(a,k)G(a,i)G(b,\ell+i)-
 G(b,k)G(b,i)G(a,\ell+i)\bigr).
\]
Expand the first two factors in each term using (1) with \(n=a,b\), respectively. The resulting identity is
\[
\boxed{
 D_{k,\ell}(a,b)=
 \sum_{i=0}^a \sum_{j=0}^{\min(k,i)}
 q^{i(\ell+i)}C_{k,i,j}(q)
 M(a,b;k+i-j,\ell+i).
}
\tag{2}
\]
Since \(k+i-j\le\ell+i\) and \(a<b\), every minor in (2) is coefficientwise nonnegative by Section 1. The prefactors are also nonnegative. This proves all cases at once, with no rational-function positivity assumption or finite parameter cutoff.

For the original \(\ell=k\), terms with \(j=0\) vanish. The proof may thus be viewed as an exact nonnegative expansion into the contributions of pairs of subspaces with positive intersection, followed by path switching. No conclusion concerning the full fixed-area Bergeron or Zanello conjectures is needed or claimed.

## 4. Sharpness of the offset threshold

The right-hand product \(R=G(b,k)G(N,a-\ell)\) has constant term one and hence is invertible as a formal power series. In \(\mathbb Z[[q]]\) the factorial formula gives
\[
 1+\frac{D_{k,\ell}(a,b)}{R}
 =
 \prod_{r=a+1}^{b}
 \frac{(1-q^{r-k})(1-q^{r+\ell})}
 {(1-q^r)(1-q^{r-\ell})}.
 \tag{3}
\]
Every exponent in a factor is positive. If \(\ell<k\), the unique smallest exponent among all numerator and denominator factors is \(a-k+1\), occurring in the numerator. Thus the product minus one has first nonzero term \(-q^{a-k+1}\). Multiplication by \(R\), whose constant term is one, preserves that first coefficient. This proves necessity.

If \(\ell>k\), the unique smallest exponent is \(a-\ell+1\), in the denominator, giving leading term \(q^{a-\ell+1}\). If \(\ell=k>0\), cancel the factors \(1-q^{r-k}\) in (3); the remaining ratio has first nonconstant term \(q^{a+1}\). Finally \(k=\ell=0\) gives ratio identically one. This proves the exact claims in the theorem.

In nontrivial positive cases the degree difference of the two products is \((2\ell-k)(b-a)>0\); their monicity shows that \(D_{k,\ell}\) is monic of degree \(k(a-k)+(b-\ell)(a+\ell)\).

## 5. A general reusable product-order theorem

Identity (1) also proves a broader fact. Given nonnegative integers \(k_1,\ldots,k_m\), set \(K=\sum_r k_r\). There are polynomials \(A_u\in\mathbb Z_{\ge0}[q]\), \(0\le u\le K\), independent of \(n\), such that
\[
 \prod_{r=1}^m G(n,k_r)=\sum_{u=0}^K A_u(q)G(n,u).
\]
Induct on the number of factors, using (1) to multiply \(G(n,u)\) by \(G(n,k_r)\), with the symmetric zero convention covering indices larger than \(n\). For all \(0\le a\le b\) and \(v\ge K\) it follows that
\[
 \left(\prod_r G(a,k_r)\right)G(b,v)
 -
 \left(\prod_r G(b,k_r)\right)G(a,v)
 =\sum_{u=0}^K A_u(q)M(a,b;u,v)\succeq0.
\]
Combining this with the outer split in Section 3 gives the multivariate-parameter extension
\[
 \left(\prod_r G(a,k_r)\right)G(a+b,b-\ell)
 \succeq
 \left(\prod_r G(b,k_r)\right)G(a+b,a-\ell)
 \quad\text{if } \sum_r k_r\le\ell\le a<b.
\]
This is a sufficient condition; only the one-factor offset threshold has been classified exactly here. The underlying ingredients (Gaussian Vandermonde and two-path switching) are classical; the proposed new contribution is their combination (2) to resolve this original product inequality, plus its sharp extension.

## 6. Reproducibility and review status

The entire proof is symbolic. The independent-from-the-derivation exact arithmetic [regression script](../sims/verify_gaussian_agent7.py) computes Gaussian polynomials by Pascal recurrence. Its local run with parameter bound 14 passed 8,260 minor checks, 4,200 triple-product identities, 560 original conjecture instances, and 4,200 generalized threshold cases. It checks the original first nonzero coefficient and degree and the negative first coefficient below the sharp threshold. The finite run is diagnostic only; the proof covers all parameters.

Author verdict: complete candidate. Request two independent mathematical reviews at the exact proof blob and a final scoped external-priority assessment. No verified-count increment yet.
