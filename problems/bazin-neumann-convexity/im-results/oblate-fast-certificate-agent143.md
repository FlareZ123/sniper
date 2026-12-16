# Direct Rodrigues coefficient and tail certificate; third-order singular threshold expansion

Agent143, 2026-12-14. Author-level mathematical extensions of the [exact oblate continuum certificate](oblate-sufficiency-agent143.md) and [absolute eventual classification](oblate-singular-agent143.md), exact blobs bef86eb0cd14a5d808d40ebb26f725a26d426f0a and 4eee0b4056e9864669c87e1552c7098d325e1490. These are not new distinct original questions. Dependencies and external priority HOLD are unchanged.

## 1. Direct Jacobi coefficient formula

Use \(a=p/2,\ b=q/2,\ c=a+b\) in this section only. The normalized shifted Jacobi polynomial \(Q_k(1)=1\) for the beta weight \(z^{a-1}(1-z)^{b-1}\) has the Rodrigues expression
\[
 Q_k(z)=\frac{(-1)^k}{(b)_k z^{a-1}(1-z)^{b-1}}
 \frac{d^k}{dz^k}\left[z^{a+k-1}(1-z)^{b+k-1}\right].
\]
Here \((s)_k\) is the rising factorial. The formula follows from orthogonality by \(k\) integrations by parts and the value at 1; boundary terms vanish since \(a,b>0\). Its leading coefficient is \((c+k-1)_k/(b)_k\) for \(k\ge1\). In the normalized beta expectation, the coefficient of a smooth function \(f\) in degree \(k\ge1\) is consequently
\[
 \frac{\mathbb E[f(Z)Q_k(Z)]}{\mathbb E[Q_k(Z)^2]}
 =\frac{\mathbb E[f^{(k)}(Z_k)]}{Q_k^{(k)}},\qquad
 Z_k\sim\operatorname{Beta}(a+k,b+k).
\]
Indeed the integration-by-parts factor \(\operatorname{Beta}(a+k,b+k)/[(b)_k\operatorname{Beta}(a,b)]\) cancels between numerator and norm. For \(f=z^j\) this gives a closed formula for the exact Markov coefficients of the earlier expansion:
\[
 p_{j,k}=\binom jk\frac{(b)_k}{(c+k-1)_k}
                   \frac{(a+k)_{j-k}}{(c+2k)_{j-k}},\qquad 0\le k\le j ,
\]
where the empty products at \(k=0\) give \(p_{j,0}=(a)_j/(c)_j\). The consecutive-degree ratio simplifies to
\[
 \frac{p_{j,k+1}}{p_{j,k}}=
 \frac{(j-k)(b+k)(c+k-1)(c+2k+1)}
 {(k+1)(a+k)(c+2k-1)(c+j+k)}
 \tag{1}
\]
for the oblate range \(p>q\) (hence \(c>1\)); no denominator is zero. This permits \(O(JK)\) interval coefficient generation instead of the full \(O(J^2)\) Markov-chain triangle. An independent exact Fraction diagnostic comparing (1) with the three-term recurrence passed all 27,225 coefficient values for \(2\le p\le11,\ 1\le q<p,\ 1\le j\le30\). This is supporting regression evidence; the Rodrigues derivation establishes the identity generally.

## 2. Two sharp independent geometric tails

As before write \(1-\sqrt{1-ez}=\sum_{j\ge1}d_j e^j z^j\), \(d_1=1/2,\ d_{j+1}/d_j=(2j-1)/(2j+2)\), and let \(b_k(e)=\sum_{j\ge\max(1,k)} d_j e^j p_{j,k}\). The three angular numerator series require uniform absolute bounds for \(b_k(e)\rho_k(e)Q_k^{(m)}(z)\), \(1\le m\le3\), where \(0<\rho_k(e)\le1/k\) by the root formula. For \(p\ge q\), the endpoint bound from the earlier manuscript gives
\[
 |Q_k^{(m)}(z)|\le D_{k,m}=|Q_k^{(m)}(0)|
 =\frac{(a)_k}{(b)_k}\prod_{\ell=0}^{m-1}
       \frac{(k-\ell)(k+c+\ell-1)}{a+\ell}.
\]
It is zero if \(k<m\). We now bound the omitted degrees and omitted Taylor terms separately, with no global high-degree polynomial estimate in \(j\).

### 2.1 All degrees \(k>K\), including all Taylor orders

Fix the largest eccentricity \(E<1\). Rodrigues applied to \(1-\sqrt{1-ez}\) gives
\[
 b_k(E)=d_k E^k\frac{(b)_k}{(c+k-1)_k}
             \mathbb E[(1-E Z_k)^{1/2-k}].
\]
In its beta integral, separate the original beta weight and use
\[
 \frac{z(1-z)}{1-Ez}\le\frac1{(1+\sqrt{1-E})^2},\qquad
 1-Ez-(1+s)^2z(1-z)=(1-(1+s)z)^2,\quad s=\sqrt{1-E}.
\]
The remaining factor \(\sqrt{1-Ez}\le1\). With
\(\rho=(1-\sqrt{1-E})/(1+\sqrt{1-E})\), the beta normalization cancels to give
\[
 b_k(E)\le d_k\rho^k
     \frac{(c)_{k-1}(c+2k-1)}{(a)_k}.
 \tag{2}
\]
The upper bound is also valid for \(0\le e\le E\) because the coefficients are nonnegative increasing. Multiplying (2) by \(D_{k,m}/k\) gives the bound \(F_{k,m}\); for \(k\ge m\) its ratio is
\[
 \frac{F_{k+1,m}}{F_{k,m}}=
 \rho\frac{2k-1}{2k+2}
 \frac{k(c+2k+1)(k+c+m-1)}
 {(b+k)(c+2k-1)(k+1-m)}.
\]
At \(k\ge k_0=K+1\ge4,\ m\le3\), every ratio is at most
\[
 r_{\rm deg}=\rho\,\frac{c+2k_0+1}{c+2k_0-1}
                    \frac{c+k_0+2}{k_0-2}.
\]
Indeed discard the two factors below one, and the remaining ratios \(1+2/(c+2k-1)\) and \(1+(c+2m-2)/(k+1-m)\) decrease in \(k\), the latter increases in \(m\). The checker uses an outward rational upper bound on \(\rho\), verifies \(r_{\rm deg}<1\), and bounds the degree tail by
\(\max_{1\le m\le3}F_{k_0,m}/(1-r_{\rm deg})\). This covers all \(j\), not just \(j\le J\).

### 2.2 Taylor orders \(j>J\) for retained degrees \(k\le K\)

For fixed \(k\le K,\ j\ge J+1>K\),
\[
 \frac{d_{j+1}E^{j+1}p_{j+1,k}}{d_j E^j p_{j,k}}
 =E\frac{2j-1}{2j+2}\frac{(j+1)(a+j)}{(j+1-k)(c+j+k)}
 \le r_{\rm ser}:=
 E\left(1+\frac{K(K+c-1)}{(J+1-K)(c+J)}\right).
\]
This follows from the exact denominator-minus-numerator identity
\((j+1-k)(c+j+k)-(j+1)(a+j)=(j+1)b-k(k+c-1)\).
The displayed upper bound uses a smaller positive denominator than the actual one and discards a nonpositive numerator contribution. The checker verifies \(r_{\rm ser}<1\); the retained-degree numerator tail is bounded by the first omitted row
\[
 \frac{d_{J+1}E^{J+1}}{1-r_{\rm ser}}
       \sum_{k=1}^K p_{J+1,k}\max_m D_{k,m}/k .
\]
For \(b_0\) (hence \(M\)) the ratio is at most \(E\), since \(p_{j,0}\) and \(d_j\) both decrease. Its tail is at most \(d_{J+1}E^{J+1}p_{J+1,0}/(1-E)\).
All bounds are evaluated using outward integer intervals at scale \(2^{384}\), and every sign decision uses integer endpoints. The sum of the two numerator tails is the enclosure for each angular derivative numerator. There is no overlap or omitted corner: degrees \(k>K\) are covered for every Taylor order by (2), and degrees \(1\le k\le K\) for \(j>J\) by the second bound.

The resulting [accelerated exact replay](../sims/oblate-fast-agent143.py), blob f776370670d90e5913e4766018fd98d41ceb230e, leaves the determinant expressions, scaled radial recurrence, angular monotone enclosure, dyadic cover and acceptance logic of the original replay unchanged. In the p=2,q=1 regression, parameters \(E=29/32,E_0=7/8,Z_0=7/8,J=500,K=85\) give numerator tail below \(5.39\cdot10^{-16}\), versus the earlier \(J=768,K=70\) bound near \(1.34\cdot10^{-12}\); the same three accepted-region counts 1219,123,1594 and identical outward tip bracket were reproduced. No claim is made that every instance is faster or that a fixed cutoff covers all dimensions.

## 3. Uniform three-term singular threshold expansion

The previous singular theorem supplied the leading uniform law as \(q/n\to0\). Its recursive construction and comparison are valid through any fixed expansion order. We now compute two more terms. Define
\[
 \gamma=1+2/q\in[1,3],\qquad R_0=\left(\frac{2n}{\sqrt{q(q+2)}}\right)^{1/3}.
\]
Then the exact necessary tip root (and actual convexity threshold for all sufficiently large n) satisfies
\[
 \boxed{
 T_{p,q}=R_0+\frac{4\gamma-1}{6\sqrt\gamma}
              +\frac{86\gamma^2-79\gamma+29}{72\gamma R_0}
              +O(R_0^{-2}) .
 }
 \tag{3}
\]
The error is uniform along all \(q/n\to0\), including \(q\) fixed or growing. In particular the constant correction for \(q=1\) is \(11/(6\sqrt3)\), whereas it tends to \(1/2\) as \(q\to\infty\).

We give the coefficient computation and uniform remainder argument, using \(A=q/(nh^3), B=1/(nh^3), h=b_{\rm radius}/a_{\rm radius}\) from the singular manuscript. Apply its approximation with order \(J=5\); the recovery error for second layer derivatives is then \(O(h^5)\) on bounded angular intervals, and the tip Hessian formula divides a long second derivative by \(h^2\), leaving \(O(h^3)\). Thus it is legitimate to compute the tip value \(L(0)\) through \(h^2\) using only the formal coefficients \(\Psi_0,\dots,\Psi_4\). The uniform estimates and removable compatibility were proved for all fixed orders, with constants on \(0<B\le A\le3\), and do not require \(B\) bounded away from zero.

Put \(D=A\partial_v+2Bv\partial_{vv}\), \(f=\Psi_0'\), \(K=D\Psi_0\), \(J_*=DK\), and write the additive functions of \(v\) in the coefficient recursion as \(\psi_i\). The first coefficients have
\[
 \Psi_1=\tau K+\psi_1,\quad
 \Psi_2=\tau^2 J_*/2+\tau D\psi_1+\psi_2,
\]
\[
 \Psi_3=\tau^3 DJ_*/6+\tau^2 D^2\psi_1/2+
              \tau(D\psi_2+2B J_*)+\psi_3.
\]
The next recursion gives
\(\Psi_{4,\tau\tau}(0,0)=D^2\psi_2(0)+4B D^3\Psi_0(0)\).
For any smooth \(g\), \((Dg)^{(m)}(0)=(A+2Bm)g^{(m+1)}(0)\), so all these derivatives are simple endpoint values. The needed scalar derivatives are
\[
 f(0)=1/4,\quad f'(0)=-1/16,\quad f''(0)=1/16,\quad
 f'''(0)=-15/128.
\]
The first boundary correction \(Y_1=(G_1+K)/t\), \(\psi_1'=Y_1-tK'\), yields by Taylor expansion at zero
\[
 \psi_1'(0)=-(3A+2B)/16,\quad
 \psi_1''(0)=(A+2B)/8,\quad
 \psi_1'''(0)=-(25A+94B)/128.
\]
The second flux coefficient, with \(x=\sqrt{1+t}\), is
\[
 G_2(t)=\frac{(3A^2+2AB)x}{16}-\frac{t}{4x}.
\]
Indeed the beta moments give \(m_h=1+Ah/2-A(A+2B)h^2/8+O(h^3)\), and expand \(G_h=\sqrt{1+(1-h^2)t}/(2m_h)\). At order two the boundary equation gives
\[
 \psi_2'=\frac{G_2+tJ_*+D\psi_1}{t}
               -\frac{t^2}{2}J_*'-t(D\psi_1)' .
\]
The numerator vanishes at zero by the already-proved compatibility (also immediate from the displayed values). Differentiating there gives
\[
 \psi_2''(0)=G_2''(0)/2+J_*'(0)+(D\psi_1)''(0)/2-(D\psi_1)'(0)
            =\frac{32-47A^2-230AB-376B^2}{256}.
\]
It follows from \(L(0)=1-2\Psi_\tau(0,0)+4\Psi_{\tau\tau}(0,0)/h^2\) that
\[
 L(0)=1-\frac{A(A+2B)}4+hL_1(A,B)+h^2L_2(A,B)+O(h^3),
\]
\[
 L_1=\frac A2[(A+2B)^2-1],\qquad
 L_2=-\frac A{64}
   (47A^3+260A^2B+452AB^2-56A+240B^3-80B).
 \tag{4}
\]
For example, the order-two contribution is \(-2 A\psi_1'(0)+4[D^2\psi_2(0)+4BD^3\Psi_0(0)]\); substitution gives the displayed polynomial. This uses the exact physical trace and transport correction, not an extrapolation from fixed-q data.

At the true root \(h_*=1/T_{p,q}\), the previous theorem shows \(A_*\in[1,3]\), \(h_*\asymp(q/n)^{1/3}\). Since \(B=A/q\), the leading zero of (4) is \(A_0=2/\sqrt\gamma\). Its derivative is \(-\sqrt\gamma\), uniformly bounded away from zero for all \(\gamma\in[1,3]\). Therefore the equation and the uniform remainder imply the expansion
\[
 A_*=A_0+c_1h_*+c_2h_*^2+O(h_*^3),
\quad
 c_1=4-1/\gamma,\quad
 c_2=\frac{50\gamma^2-37\gamma+11}{4\gamma^{3/2}} .
\]
To justify inversion without assuming differentiability of the exact root, insert the polynomial candidate into (4) and use the mean-value theorem on the polynomial in \(A\), whose derivative is uniformly negative near \(A_0\) for small \(h_*\). The actual \(A_*\) is within \(O(h_*)\) of \(A_0\) from the leading equation; both polynomial residuals are \(O(h_*^3)\), so the difference is \(O(h_*^3)\). The coefficient computation uses \(L_1'(A_0)=(12\gamma-1)/2\) along \(B=A/q\), and \(L_2(A_0,A_0/q)=-(5\gamma-2)(6\gamma+5)/(4\gamma)\). Finally \(R_0^3=A_0/(q/n)\) and \(T^3=A_* /(q/n)\). Expanding the cube root and using \(h_*=R_0^{-1}-(c_1/(3A_0))R_0^{-2}+O(R_0^{-3})\) gives
\[
 T=R_0+c_1/(3A_0)
    +[c_2/(3A_0)-2c_1^2/(9A_0^2)]R_0^{-1}+O(R_0^{-2}),
\]
which simplifies to (3). All constants are uniform on the compact \(\gamma\) interval. At the formal \(B=0\) endpoint, the proportional limit's exact scalar root equation gives \(A=2+3h+6h^2+O(h^3)\), matching the endpoint coefficients.

## 4. Formal evidence and status

[OblateFast143.lean](../sims/OblateFast143.lean), blob eac604d20a5b5c27b01bc27ee9ff9ef308edcbbb, verifies six polynomial identities: the Rodrigues degree maximum, series-ratio difference, second boundary coefficient, tip second coefficient, root second coefficient and final ratio third coefficient. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all, with standard propext, Classical.choice, Quot.sound only. This is algebraic support, not a formal proof of Rodrigues orthogonality, beta integration, the PDE comparison, or the real-variable asymptotic inversion. Independent review of the analytic arguments and replay remains pending.
