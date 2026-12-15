# Effective high-reflected exclusion: finite gap-table reduction

Agent 14, 15 Dec 2026. **Author-level complete high-reflected classification.** The finite census below has been executed with exact GMP arithmetic. Independent review and the second implementation's CI result remain pending. In the notation and under the positive-anchor hypotheses of [weighted-transfer-agent14.md](weighted-transfer-agent14.md), the entire high-reflected orientation \(h=M\ge j=m\) reduces to the following finite boxes:
\[
 1\le g\le m\le 51,\quad M\le153,\quad M<b<4mM/g;
 \qquad
 1\le m<g,\quad M\le85,\quad 2\le b<4M,\quad g<kM.
\]
Only the intended positive-value statement of MO 513860 is considered. This is stronger than an unspecified BHP threshold and does not assume RH. The external prime-gap computation is used as a published theorem, not rerun here.

## 1. Inputs and quantitative valuation bounds

Write \(L=\log M\), \(Y=x+b\), \(T=Y+M-1=x+r\) in the high orientation, and \(B=b+M,\ T_0=B+m+g-1\). Retain equations (3), (6), (7) of the weighted-transfer note, the two prime-free intervals \((T-M,T]\) for all g and \((T_0-m,T_0]\) for g<=m, the crossing bounds \(q+1<l(1+M/g)\), \(g<kM\), and \(t=q-k\ge1\). If \(l\ge3k\), \(q<2k\) and \(t\log((l+1)/q)<Mk/l\).

Use \(X=4\cdot10^{18}\) and \(\Delta=39,000,000\). The corrected Cully-Hugill--Lee Theorem 1 (arXiv:2103.05986 **v3**, Table 2, first row) supplies a prime in \((z-z/\Delta,z]\) for every \(z\ge X\) (its reported admissible Delta is 39,097,000). The superseded original paper's larger constants are NOT used. Oliveira e Silva--Herzog--Pardi, Math. Comp. 83 (2014), 2033--2060, Table 8, lists maximal gaps for lower prime at most \(X\); the largest is 1476. Thus for every integer \(z\) with \(1476\le z\le X\), \((z-1476,z]\) contains a prime. In particular if \(M\ge1476\), the forbidden anchor interval forces
\[
 T>X,\qquad T/M>\Delta. \tag{A}
\]
Dusart, arXiv:1002.0442, Proposition 5.1 and Theorem 5.2, gives \(\theta(u)<1.001u\) for all \(u>0\), and \(\theta(u)>.999u\) for \(u\ge3,594,642\) (since \(\log u>15\)). Its prime-counting estimates give \(\pi(u)\le u/(\log u-1.1)\) for \(u>60184\) and \(\pi(u)\le1.256u/\log u\) for \(u\ge1476\) (from the stated \(1+1.2762/\log u\) estimate).

For a transfer instance with lengths \(n,v_0\), \(N\ge\max(n,v_0,2)\), \(D=n+v_0-1<2N\), difference endpoint \(P\), \(Z=\max A\), let
\[
 R_*=\big(\log Q_N(Z)+\log L_N(D!)\big)/n.
\]
If the extra multiplier \(C=(c_0)_c\) has length \(c<N\) and maximum \(Z_C\), its large-prime part divides \(\binom{Z_C}{c}\) since \(c!\) has no prime >=N. The transfer lemma, integral upper bound for \(\log((n-1)!)\), and standard binomial bound give
\[
 \log\min A\le \log n-1+1/n+R_*+(D/n)(1+\log(P/D))+(c/n)(1+\log(Z_C/c)). \tag{B}
\]
The last summand is zero for \(C=1\). For any instance, \(\log Q_N(Z)\le\pi(N)\log Z\), \(\log L_N(D!)=\theta(D)-\theta(N-1)\) (here \(D\ge N-1\)); also
\[
 R_*\le1.001 D/n+
 1.001\sum_{j=2}^{\lfloor\log Z/\log2\rfloor}\min(N,Z^{1/j})/n. \tag{C}
\]
Indeed the \(j=1\) contribution to \(\log Q\) is at most \(\theta(N-1)\); the large part of \(D!\) cancels this term. For \(L\ge L_0\), \(Z\le e^{L+z_0}\), \(n\ge e^{L-r_0}\), \(N/n\le d_0\), the sum in (C) is at most
\[
 E(L_0,z_0,r_0,d_0)=
 \min(d_0,e^{r_0+z_0/2-L_0/2})+
 \min(d_0,e^{r_0+z_0/3-2L_0/3})+
 \frac{L_0+z_0}{\log 2}\,e^{r_0+z_0/4-3L_0/4}. \tag{D}
\]
For \(j\ge4\) use the fourth root and the number of powers; the last function decreases as L increases, since \(L_0+z_0>4/3\) in every application.

## 2. Exclude g>m when M>=1476

Here \(b<4M,\ k<10M\). If \(g\le M\), take the anchor transfer \(A=(Y)_M\), \(B\) the left block of (6), \(C=1\), \(N=M+g\), \(D=2M+g-1\), \(P=2b+m+2M+g-2<12M\), \(Z=T<34M^2\) by the crossing bound and \(l<11M\). Thus \(D\ge2M\), \(P/D<6\),
\[
 R_*<2(1.256)(2+\log34/\log1476)+3.003<9.25.
\]
(B) gives \(\log(Y/M)<-1+1/1476+9.25+3(1+\log6)<17\), so \(T/M<e^{17}+1<\Delta\), contradicting (A).

If \(g>M\) and \(l<3k\), the crossing bound gives \(T<3l+M<91M\), also impossible. If \(g>M\) and \(l\ge3k\), (8) gives \(t<M/(3\log(3/2))<M\). Take the disjoint blocks in (7), with \(W=M+t\), \(n=N=W\), \(D=W+M-1\ge2M\), \(P=k+W-1<12M\), \(Z=l+W<11M^2\), \(C=(k+1)_t\), \(Z_C<11M\). The bound on Z uses \(g<kM\), \(M\ge1476\). Hence \(R_*<1.256(2+\log11/\log1476)+2.002<5\), and the last summand in (B) is at most \(\tfrac12(1+\log22)<2.05\), since \(u=t/W<1/2\) and \(u(1+\log(11/u))\) increases. Thus
\(\log((l+1)/M)<\log2-1+1/1476+5+2(1+\log6)+2.05<13\).
Since \(q<2k\), \(T/M<e^{13}+21<\Delta\), impossible.

## 3. Ratio bounds for g<=m

Set \(\lambda=m/g,\ \rho=M/m,\ \gamma=M/g=\lambda\rho,\ v=b/M,\ \eta=1/\gamma\). The magnitude comparison implies \(v>1,\ v<4\lambda\); more sharply \(\log U\le mM/b,\ \log V\ge gb/(2b+3M)\), hence \(v^2\le\lambda(2v+3)\) and
\[
 v\le2\lambda+1.5,\qquad B>\lambda M(1/\log2-1/\gamma).
 \tag{E}
\]
Also \(l<11\lambda M,\ T<34\lambda\gamma M,\ x/k<6\gamma\) from the crossing bound and \(k>3M,\ g\le M\). By (A), \(\gamma>\sqrt{\Delta/34}>1000\). Thus \(B>1.44\lambda M\).

The anchor transfer as in section 2 now has \(D/M\le2+\eta,\ P/D\le v+2\), \(C=1\). Write \(R_A\) for its \(R_*\). Since \(v+2\le5.5\gamma\), (B) gives
\[
 \log(Y/M)\le1+R_A+\varepsilon+2\log(v+2),\quad
 \varepsilon=1/M+(1+\log(5.5\gamma))/\gamma .
\]
On the other hand each left factor of (6) is at most \(Y-(2b+m)\); pair M such factors with \((Y)_M\) and bound the other g factors by x. This yields \(Y/M>2v\gamma/\log(6\gamma)\). Since \((v+2)^2/v=v+4+4/v\le2\lambda+9.5\), we have
\[
 \rho<e^{1+R_A+\varepsilon}(1+4.75/\lambda)\log(6\gamma). \tag{F}
\]

First suppose \(m<1476\). Then \(T<34mM^2\), so (A) implies \(M>8.9\cdot10^6\), \(L>15.9\). The upper bound \(\log T\le2L+11\), \(N/M\le1.001\), and the two-sided theta estimates give
\[
 R_A\le1.001(2L+11)/(L-1.1)+1.005<3.901,
\]
where the displayed function decreases with L. Indeed the large factorial term is at most \((1.001 D-.999(N-1))/M\le1.005\). Here \(\varepsilon<.011\). Thus (F) implies \(\rho<210(L+2)\) for \(\lambda\ge10\), and \(\rho<800(L+2)\) otherwise. The first is impossible because \(M/1475>210(\log M+2)\) for \(M>8.9\cdot10^6\) (ratio increases). In the second case \(T<340M^2\) implies \(M>10^8\); then \(M/1475>800(\log M+2)\). Hence \(m\ge1476\).

Now the other prime-free interval gives \(T_0>X,\ T_0/m>\Delta\), while \(T_0<(2\lambda+4.5)M<7\lambda M\). Consequently
\[
 \gamma>5,000,000,\quad mM>X/7,\quad L>20 .
 \tag{G}
\]
In particular \(\varepsilon<10^{-5}\). The anchor bound \(Z=T<34M^3\) gives \(R_A<(1+1/(5\cdot10^6))(3L+4)/(L-1.1)+1.005<4.392\). Thus (F) yields \(\rho<1300(L+2)\). It follows that \(m>\sqrt M\): for \(L\le27\) use \(mM>X/7>e^{40.5}\), and for \(L\ge27\) use \(1300(L+2)<e^{L/2}\). Also \(m>3.6\cdot10^6\), since otherwise \(M>X/(7\cdot3.6\cdot10^6)\) and \(M/(3.6\cdot10^6)>1300(\log M+2)\) there and thereafter.

Use the magnitude transfer \(A=(B)_{m+g}, B_{\rm block}=(b)_m, C=(2b+m+M)_g,\ n=N=m+g,\ D=2m+g-1,\ P=M+m+g-1\). Here \(Z<7\lambda M,\ Z_C<11\lambda M,\ D/n\le2-u,\ u=g/n=1/(1+\lambda),\ P/D\le(\rho+2)/2\). Write \(R_B\) for its \(R_*\). By (B) and \(B>1.44\lambda M\), with \(c_P=1/2+1/\rho\),
\[
 \log\lambda<\log\rho+1+R_B+1/n+
 \log(1+1/\lambda)+2\log c_P+u\log22+2u\log\lambda-\log1.44. \tag{H}
\]
Indeed \(Z_C/g<11\lambda^2\rho\); the combined coefficients of \(\log\rho\) are at most 2, and \(c_P\ge1/2\). Initially
\[
 R_B\le(2L+2)/(L/2-1.1)+1.005<5.725 .
\]
This uses \(m>\sqrt M\) and \(m>3.6\cdot10^6\) for the lower theta bound. With \(\lambda,\rho\ge1\), \(u\le1/2\), \(2\log\lambda/(1+\lambda)\le1\), (H) gives \(\lambda<e^{10.5}\rho\). Hence \(\rho<1300(12.5+2\log\rho)\); at \(\rho=e^{11}\) the right side is smaller than the left, and its ratio to rho decreases thereafter. Thus \(\log\rho<11,\ \log\lambda<22\).

## 4. Two refinements exclude the remaining unbounded box

For transparency the following small rational-bound table records the successive inequalities (all natural logs). An input row \(L_0,A,R,C,G\) means \(L>L_0,\ \log\lambda<A,\ \log\rho<R,\ \lambda<e^C\rho,\ \gamma>G\). Lower bounds on lambda and rho follow from \(\lambda>G/e^R\) and \(\rho>\sqrt{G/e^C}\). In (F), use \(\log(6\gamma)<A+R+2\) and \(\varepsilon<10^{-5}\); in (H), \(1/n<10^{-6}\), \(u\le1/(1+\lambda_{\min})\), \(2u\log\lambda\le2A/(1+\lambda_{\min})\), and \(c_P\le1/2+1/\rho_{\min}\).
 
| L0 | A | R | C | G | lambda_min | rho_min | upper R_A | upper R_B | new R | new C |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|20|22|11|10.5|5000000|83|11|4.392|5.725|9.1|6.0|
|25|15.1|9.1|6.0|19000000|2100|217|3.15|3.45|7.5|2.8|
|30|10.3|7.5|2.8|19000000|10500|1070|3.005|2.264|7.1|1.6|

First row uses the coarse estimates just proved. In each later row the combined factorial/prime-power bounds are evaluated by (C)--(D):
\[
 R_A\le1.001(2+1/G)+1.001 E(L_0,4+2A+R,0,1+1/G),\quad
 R_B\le2.002+1.001 E(L_0,2+A,R,1).
\]
Here \(Z_A<34\lambda\gamma M,\ Z_B<7\lambda M\); note that the \(1.001\) multiplying E comes from theta, not an additional prime-counting factor. After each row \(A\) can be replaced by \(R_{\rm new}+C_{\rm new}\). The inequality \(T_0<7\lambda M,\ T_0>X\) yields \(L>\log(X/7)-A\), so after the first row \(L>25\), and after the second \(L>30\). After the first row \(\lambda>5\cdot10^6/e^{9.1}>550\); then \(T_0/m<(2+4.5/\lambda)\gamma\) strengthens (G) to \(\gamma>\Delta/(2+4.5/550)>19,000,000\). The final row yields \(\gamma=\lambda\rho<e^{1.6+2(7.1)}=e^{15.8}<19,000,000\), contradiction. Every bound in this table and the preceding numerical comparisons is reproducible with the rational exponential/logarithm enclosures in the companion script. No numerical estimate of the BHP threshold is needed.

This proves \(M<1476\) for every positive high-orientation collision, uniformly in g.

## 5. Reduce the finite boxes using Table 8

For g<=m use (E) and \(l<(4\lambda+6)M\) to obtain the integer-safe upper bounds
\[
 T<[(4m+6)(M+2)+1]M,\qquad T_0<(2m+4.5)M .
\]
For each upper bound \(T\le Z\), Table 8's last record before Z supplies a maximum gap G_Z, hence \(M<G_Z\); similarly \(m<G_{Z_0}\) from the magnitude interval. Use successively the pairs (M upper,m upper)
\[
(1475,1475)\to(381,381)\to(247,247)\to(219,219)\to(209,209)
\to(209,71)\to(153,71)\to(153,51).
\]
The first four steps use the anchor bound alone and \(m\le M\). Record gaps required: 382 (next record begins at 20,678,048,297), 248 (next at 387,096,133), 220 (next at 122,164,747), 210 (next at 47,326,693); then 72 (next at 155,921), 154 (next at 17,051,707), 52 (next at 31,397). These are all below X. For g>m, \(k<10M,\ g<kM,\ g\ge2\), so \(T<2k+2g+kM/g+2M<25M^2+22M\). Starting at M<=1475 this yields M<=219 (gap 220), then M<=113 (gap 114, next at 1,349,533), then M<=85 (gap 86, next at 360,653). The finite box does not require any unproved hypothesis on prime gaps.

## 6. Exact finite census specification

For g<=m, each triple (M,m,g) in the first box has at most one b by strict decrease of U and strict increase of V as functions of b. Search the exact magnitude polynomial by sign bisection on the integer interval \(M+1\le b\le\lfloor(4mM-1)/g\rfloor\). For g>m scan \(1\le M\le85,\ 1\le m\le M,\ 2\le b<4M\). Strict increase in g gives a unique crossing of the exact symmetric form
\[
 (b+M)_{m+b}=(b)_m(b+m+M+g)_b,
\]
which follows by cancelling factorials in (3). Search \(m+1\le g<kM\). For all equality candidates impose signed parity \(g+M\) even (the sign exponents differ by g+h); then solve the anchor exactly by monotone crossing using \(q\ge k+1,\ q+1<l(1+M/g)\), and compare the integer binomials. The proposed implementation uses floating log factorials solely to propose a bracket, certifies its sign by exact integer arithmetic, and falls back to exact binary search if needed. No candidate can be excluded by rounding. The exact GMP implementation independently bisects the same polynomials using integer arithmetic throughout, with a rigorous prime-sieve pruning step. It examines 158,678 cells in the first box (152,909 pruned by the necessary prime-free interval condition) and 826,030 cells in the second (486,883 pruned). There are three and two remaining magnitude equalities respectively, of which two and two satisfy the sign parity. Exact anchor comparison leaves precisely one positive signed coincidence: $(k,r,l,s,x)=(5,2,6,1,13)$. It is a neighbor, so the high-reflected orientation is completely classified, conditional only on the stated published prime results and the exact finite enumeration. See [the GMP source](../sims/high_orientation14_independent.cpp) and [full local transcript](high-orientation-census-agent14.md). The independently constructed Python census [source](../sims/high_orientation14.py) and [rational inequality checks](../sims/effective_high14_bounds.py) are scheduled in [push-triggered CI run 49485098836](https://github.com/FlareZ123/sniper/actions/runs/49485098836). At the local checkpoint, the CI run is queued; no CI success is asserted.

## Sources

* [Weighted transfer](weighted-transfer-agent14.md), exact analytic partial theorem, including crossing identities. A49's source reduction is linked from the problem dossier.
* M. Cully-Hugill and E. S. Lee, *Explicit interval estimates for prime numbers*, arXiv:2103.05986v3 (14 Sept 2022), Theorem 1 and Table 2, corrected version of Math. Comp. 91 (2022), 1955--1970. https://arxiv.org/pdf/2103.05986v3 . First-row Delta 39,097,000 at x0=4e18.
* T. Oliveira e Silva, S. Herzog, S. Pardi, *Empirical verification of the even Goldbach conjecture and computation of prime gaps up to 4e18*, Math. Comp. 83 (2014), 2033--2060, Table 8 p.2050, DOI 10.1090/S0025-5718-2013-02787-1. Published maximal-gap computation used as external input.
* P. Dusart, *Estimates of some functions over primes without RH*, arXiv:1002.0442v1, Proposition 5.1, Theorem 5.2, prime-counting estimates stated in introduction and derived in section 6.
