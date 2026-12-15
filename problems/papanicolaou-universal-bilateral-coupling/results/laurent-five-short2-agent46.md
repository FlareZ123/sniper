# All five-frequency Laurent potentials with an opposite pair: complete length-two stratum

Agent46, 2026-12-15. **Author-level complete theorem for this stratum**, not a solution of the unrestricted Gasymov converse. Independent mathematical review and scoped external priority remain pending. No new original-problem count.

## Statement

Let \(S\subset\mathbb Z\setminus\{0\}\) have at most five distinct frequencies, with all amplitudes \(v_s\ne0\), and suppose \(S\) contains an opposite pair. Set \(V(z)=\sum_{s\in S}v_s z^s\), \(\delta=z\,d/dz\), and define the formal Riccati series
\[
w_1=-V,\quad w_{j+1}=-\delta w_j-\sum_{a+b=j,\ a,b\ge1}w_aw_b,\qquad H_j=[w_j]_0.
\]
Then at least one of \(H_3,H_5,H_7,H_9,H_{11}\) is nonzero. Consequently these potentials have no nonzero periodic kernel for all sufficiently large positive imaginary parameters in the associated bilateral recurrence. In particular no such potential has universal kernels. The analytic implication is the norm-convergent periodic Riccati/Floquet argument in [A13's theorem](laurent-short-returns-agent13.md); the result here resolves all exact algebraic cancellations in this stratum.

The proof is independent of frequency magnitudes and complex coefficient phases. Except for 40 primitive five-frequency ratios, it gives the sharper cutoff \(H_9\). The 40 remaining cases each have a reproducible literal integer Nullstellensatz certificate through \(H_{11}\).

## 1. Coefficient conventions and elementary moments

A balanced multiset \(m\) of size \(d\) has \(\sum_s m_s s=0\). Write \(c_m=d!/\prod m_s!\), \(P_j(m)=\sum_s m_s s^j\), and \(v^m=\prod_s v_s^{m_s}\). For \(L\ge d\), the contribution of \(m\) to \(T_{2L-1}=-H_{2L-1}\) is
\[
\mathrm{Cat}_{d-1}\,c_m\,v^m\,M_{d,2(L-d)}(m).
\]
Here \(M\) is the uniform labeled return-tree moment from [A17](../im-results/stable-tree-moments-agent17.md). The formula follows by iterating the resolvent form \(w=-(k+\delta)^{-1}(V+w^2)\); a tree with \(d\) leaves has \(2d-1\) nodes, each contributes one minus sign and one denominator \(k+f_v\), and the even-order correction has positive expansion sign. This is a finite coefficient identity, not a convergence assumption.

We use only these elementary cases:
\[
M_{d,0}=1,\qquad M_{d,2}=\frac{2d-1}{6}P_2,
\qquad M_{d,4}=\frac{(2d-1)(2d+1)}{360}(7P_2^2-2P_4).
\]
For \(m=(t,-t)\), directly \(M_{2,2h}=t^{2h}\). For a balanced triple \(P_4=P_2^2/2\), by \(\sum s=0\) and Newton identities, so \(M_{3,4}=7P_2^2/12\). These same means are recomputed by two separate integer Riccati recurrences in the companion checker.

## 2. At most one pair, or a doubling relation

If there is just one opposite pair, the only degree-two return monomial is the nonzero product of its amplitudes, and \(H_3\ne0\). With two pairs we may reflect all frequencies and relabel to assume
\[
S=\{p,-p,q,-q,r\},\quad p,q,r>0,\quad p<q,\quad r\notin\{p,q\}.
\]
The case with no fifth mode is the same proof with \(r\)-containing returns absent.

Let the two pair monomials be \(x=v_p v_{-p}\), \(y=v_q v_{-q}\). If \(H_3=0\), then \(y=-x\ne0\).

Suppose first \(q=2p\), and there is no return containing \(r\) of length at most four. The length-three returns on the four paired modes are exactly the monomials \(A=v_p^2v_{-q}\), \(B=v_{-p}^2v_q\). The condition \(T_5=0\) is
\[
-6p^2x+6(A+B)=0.
\]
At length four the only returns are products of pairs: a nonzero signed imbalance in the relation \(d_p+2d_q=0\) has minimum length \(3|d_q|\) and matching parity, hence cannot have length four. Thus \(T_7\) is
\[
-30p^4x+30p^2(A+B)-60x^2=-60x^2\ne0.
\]
This covers the entire doubling family except the primitive ratios determined by one additional \(r\)-containing return of length three or four. It also proves the corresponding four-mode case without appealing to the previously published four-mode theorem.

If \(q\ne2p\) and no length-three return exists, \(T_5=2(p^2-q^2)x\ne0\). Otherwise choose a length-three return \(w\). Since there is no doubling between \(p,q\), it contains \(r\).

## 3. Generic three-dimensional short-return lattice

Use coordinate order \(p,-p,q,-q,r\). Write \(u=(1,1,0,0,0)\), \(v=(0,0,1,1,0)\) for the pair count vectors. Assume all return vectors of lengths at most five lie in the real span of \(u,v,w\). Every such nonnegative integral vector is then
\[
\alpha u+\beta v+\gamma w,\quad\alpha,\beta,\gamma\in\mathbb Z_{\ge0}.
\]
Indeed \(\gamma=m_r/w_r\). If \(w_r=1\) this is integral. If \(w_r=2\), the remaining entry is one occurrence of one signed paired frequency; subtracting the two counts of that pair forces \(\gamma\) integral. No length-three return can contain both signs of a pair, so the count of an unused sign in each pair gives \(\alpha\) and \(\beta\) directly, proving nonnegativity. Conversely every such vector is balanced; its length is \(2\alpha+2\beta+3\gamma\). This establishes the full return census up through five without omitting coincident relations.

Let \(z=v^w\ne0\), \(c=c_w\), \(P=P_2(w)\), \(S_0=p^2+q^2\), \(\Delta=q^2-p^2\ne0\). Put \(a=w_p+w_{-p}\), \(b=w_q+w_{-q}\) and \(D=1/(a+1)-1/(b+1)\). Under \(y=-x\) the next equations are
\[
T_5=-2\Delta x+2cz,\quad
T_7=-2\Delta S_0x+\tfrac53c zP-60x^2.
\]
The length-four count is \(5(6x^2+24xy+6y^2)=-60x^2\). Thus simultaneous vanishing implies
\[
cz=\Delta x,\qquad x=\frac{\Delta(5P-6S_0)}{180}.
\]
If the latter bracket is zero this is already impossible.

For clarity the length-five terms at \(T_9\) are precisely \(w+u,w+v\), and their multinomial ratios to \(c\) are \(20/(a+1),20/(b+1)\). The four contributions at degrees \(2,3,4,5\), respectively, give
\[
T_9=-2\Delta(p^4+p^2q^2+q^4)x+
\tfrac76czP^2-140S_0x^2+280czDx.
\]
Here the degree-four derivative correction follows from
\((5)(7/6)(6\cdot4p^2-24\cdot2S_0+6\cdot4q^2)x^2=-140S_0x^2\).
Divide \(T_9\) by \(\Delta x\ne0\) and use the two preceding equations. It would require
\[
E=-2(p^4+p^2q^2+q^4)+\tfrac76P^2+
\frac{5P-6S_0}{180}(-140S_0+280\Delta D)=0.
\]

All possible triples, after exchanging the two pair names when necessary, are:
\[
\begin{array}{c|c|c|l}
r&P&D&E\\\hline
2p&6p^2&-2/3&
\frac89(2p-q)(2p+q)(13p^2-10q^2)\\
p/2&3p^2/2&-1/2&
\frac1{24}(p-2q)(p+2q)(15p^2-44q^2)\\
p+q&2(S_0+pq)&0&
-\frac29(p+2q)(2p+q)(p^2-6pq+q^2)\\
|p-q|&2(S_0-pq)&0&
-\frac29(p-2q)(2p-q)(p^2+6pq+q^2)
\end{array}
\]
Exchanging names need not preserve \(p<q\), but both doubling ratios were excluded in this case. Each expression is nonzero for positive rational \(p,q\) without doubling: \(13/10\) and \(15/44\) are not rational squares, \(p^2-6pq+q^2=0\) would give \(p/q=3\pm2\sqrt2\), and \(p^2+6pq+q^2>0\). The factor identities, cleared by 6480, are also directly verified as two-variable integer polynomial identities by the checker.

This proves \(H_j\ne0\) for some odd \(j\le9\) in the generic span case, with no amplitude or frequency bound.

## 4. Finite exceptional census without a bandwidth cutoff

For a count vector \(m\), set \(F(m)=(m_p-m_{-p},m_q-m_{-q},m_r)\). Balance is \(F(m)\cdot(p,q,r)=0\), and the kernel of \(F\) is exactly the span of \(u,v\). In the nondoubling case, failure of the generic span hypothesis provides two independent forms \(F(w),F(m)\) with \(|w|=3,\ w_r>0,\ 3\le |m|\le5\). In the doubling case the two forms are \((2,-1,0),F(m)\) with \(m_r>0,\ 3\le |m|\le4\).

Their cross product determines \((p,q,r)\) up to sign and common positive scale. Divide by the gcd, require all coordinates positive and pairwise distinct, and sort the first two. Reflection and scaling preserve the vanishing problem: reflection changes a coefficient of derivative order \(t\) by \((-1)^t\), and scaling all frequencies by \(g\) and all amplitudes by \(g^2\) multiplies \(H_j\) by \(g^{j+1}\) (each term has \(2d-1+t=j\)). Hence primitive ratios suffice.

Exhausting the indicated compositions and cross products gives exactly 40 primitive triples:
\[
\begin{array}{rrrr}
(1,2,3)&(1,2,4)&(1,2,5)&(1,2,6)\\
(1,3,2)&(1,3,4)&(1,3,6)&(1,4,2)\\
(1,4,3)&(1,4,5)&(1,4,8)&(1,5,2)\\
(1,5,4)&(1,6,2)&(1,6,3)&(1,7,2)\\
(1,8,2)&(1,8,4)&(2,3,1)&(2,3,4)\\
(2,3,5)&(2,3,6)&(2,4,1)&(2,4,3)\\
(2,5,1)&(2,5,3)&(2,5,4)&(2,6,1)\\
(2,6,3)&(2,7,1)&(2,8,1)&(3,4,1)\\
(3,4,2)&(3,4,6)&(3,5,2)&(3,6,1)\\
(3,6,2)&(4,5,1)&(4,5,2)&(4,6,3)
\end{array}
\]
The finite census follows from the rank argument, not from numerical truncation. For a second implementation one can directly scan the primitive ratios with all coordinates at most 15, since every cross-product coordinate has magnitude at most \(3\cdot5=15\). This independently checks the exact census.

## 5. Exact integer certificates

For each of the 40 primitive ratios use the original integer Laurent recurrence through \(H_{11}\). If \(H_3=0\), a nonzero complex translation of the Fourier variable can normalize \(v_p=1\) (choose a \(p\)-th root of \(1/v_p\)); all balanced monomials are unchanged. Write the remaining amplitudes as
\[
v_{-p}=X,\quad v_q=Y,\quad v_{-q}=-X/Y,\quad v_r=Z,\quad XYZ\ne0.
\]
A monomial of counts \((m_1,\ldots,m_5)\) becomes \((-1)^{m_4}X^{m_2+m_4}Y^{m_3-m_4}Z^{m_5}\). Strip only a common Laurent monomial and nonzero integer content from each surviving mean. Introduce \(T\) with \(XYZT-1=0\). For each primitive ratio, the checker finds integer polynomials \(C_i\) and a positive integer \(D_0\) satisfying the literal identity
\[
\sum_i C_i F_i=D_0,
\]
where the \(F_i\) are the normalized means and the inverse-variable equation. Every such identity is verified by exact sparse integer multiplication, independently of the rational Buchberger finder. In particular no appeal to a numerical residual or unverified Groebner basis is made.

Local exploratory certificate construction and integer identity verification completed all 40 cases, each first certified at index 11. The committed reproducibility script additionally includes a separate full-polynomial recurrence (without the downward-return-degree pruning) and the independent census and symbolic factor checks.

Run, with Python standard library only:
```sh
cd problems/papanicolaou-universal-bilateral-coupling/sims
python3 laurent_five_short2_agent46.py --output /tmp/five-short2.json
python3 laurent_five_short2_agent46.py --verify /tmp/five-short2.json
```
[Checker](../sims/laurent_five_short2_agent46.py), inherited integer polynomial arithmetic and exact identity verifier [A13](../sims/laurent_short_returns13.py). Pinned checker blob `775acf02d0a9b2cabc43147a566369a956756072`. Push-trigger CI commit [0e6427a](https://github.com/FlareZ123/sniper/commit/0e6427a18491bed3661b189e61b4d80bbd6af420), matching [run 49491169188](https://github.com/FlareZ123/sniper/actions/runs/49491169188) queued at preparation; remote result not yet available.

## Scope

All complex amplitudes on all at-most-five-frequency supports of shortest positive zero-sum length two are now covered by this analytic reduction and exact finite certificates. For support five without opposite pairs, and for support six or larger, more return-lattice analysis is necessary. The theorem is not a finite-frequency cutoff experiment, but it is a companion stratum of the larger open classification, not a new original question solved. Independent review of the analytic reduction and certificate replay is requested.
