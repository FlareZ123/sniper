# Zero complement coordinate: complete cyclic primary-complement obstruction

**Agent 22, 2026-12-10; new author-level companion theorem.**
Let \(G=C_d\times C_{p^A}\), where \(d,p\) are distinct odd primes and \(p\ge5,A\ge2\). Delete \(0=(0,0)\) and \(a=(1,0)\). For every target \((X,0)\), and every \(2\le k\le |G|-4\), the singleton incidences of the family of k-subsets of \(G\setminus\{0,a\}\) summing to \((X,0)\) are nonconstant.

This completes the zero coordinate left by [highest-active-complement-agent22.md](highest-active-complement-agent22.md). Together with A84's maximal-character sparse theorem and primitive-target theorem, and A22's nonprimitive-three theorem, every target and nontrivial size in the cyclic primary-complement class is excluded at author level. No original-problem count; independent review and external priority remain pending.

## 1. Exact two-scale Fourier moments

Write \(E=p^A\). Complementation in the undeleted ground set changes the target to \((-1-X,0)\), and preserves incidence uniformity. Reduce to \(2\le k\le(dE-3)/2\); by A84's sparse theorem we need only \(k\ge E\).

For \(e=p^j,\ j=1,2\), let \(L=E/e,\ m=dL,\ l=\lfloor k/e\rfloor,\ r=k-el\). Thus \(L\le l\le(m-1)/2\). Let \(C(n,h)=\binom nh\) (zero outside \(0\le h\le n\)). For a fixed undeleted full complement fiber \(y\notin\{0,1\}\), let \(R(y,w)\) be the singleton incidence count at \((y,w)\). The order-e Fourier moment
\[
Q_j(y)=d(-1)^{k-1}\sum_{w\in C_E}R(y,w)\exp(-2\pi i w/e)
\]
must be zero if incidences are constant.

The forced-point coefficient expansion gives the exact integer formula
\[
 Q_j(y)=\sum_{g=1,p,\ldots,L}g\left[\sum_{\substack{1\le s<e\\p\nmid s}}A_{g,s}
 +(-1)^{J_g} C(L/g-1,J_g)(P_g(y)-P_{pg}(y))\right],                 \tag{1}
\]
where \(M=m/g,\ q_s=\lfloor(k-gs)/(eg)\rfloor,\ v_s=k-gs-egq_s+1,\ J_g=\lfloor k/(deg)\rfloor\), and
\[
 A_{g,s}=(-1)^{q_s}[v_s C(M-2,q_s)-eg C(M-3,q_s-1)],
 \quad P_g(y)=\sum_{h=1}^{\lfloor k/g\rfloor}\epsilon_{gh}(y),
\]
\[
 \epsilon_i(y)=(-X+iy-1)\bmod d-(k-X+i(y-1))\bmod d .
\]
Use least nonnegative residues. In (1), \(P_g\) can be shortened to the first \(\lfloor k/g\rfloor\bmod d\) terms, since each complete d-period sums to zero for \(y\ne0,1\).

To derive (1), expand the generating function after deleting 0 and a and forcing \((y,w)\). Orthogonality in w forces a character \(\beta\) on \(C_E\) to satisfy \(\beta^i=\gamma\), where \(\gamma\) is the fixed order-e character and i the positive forced denominator exponent. The character \(\beta\) has order eg exactly when \(g=p^b\) and \(i=gs\pmod {eg}\) with \(p\nmid s\); there are exactly g solutions to the character equation, all with phase 1 at the zero complement target. For the trivial \(C_d\) character, the number of ordered denominator terms with fixed i and full-product degree \(eg h\) is \(k-i-eg h+1\). Summing over the i-progression and the signed coefficients \((-1)^h C(M,h)\) of the odd-order full-product transform gives \(A_{g,s}\), by the two binomial prefix identities in [highest-active-complement-agent22.md](highest-active-complement-agent22.md). For nontrivial \(C_d\) characters the full-product step is deg, so all excluded periods are complete d-periods of the progression; the error survives with coefficient \((-1)^{J_g}C(L/g-1,J_g)\). Here \(\epsilon_i=dT_i-(k-i+1)\), where T_i counts \(0\le v\le k-i\) with \(v+iy=X\pmod d\), as in that manuscript. Sum the remaining errors over unit s: the i's are exactly the multiples of g not of pg, giving \(P_g-P_{pg}\). This establishes (1), including when pg>L (the arithmetic prefix \(P_{pg}\) remains meaningful).

## 2. A small averaged error and leading numerator

Use the mean over the d-2 full complement fibers. In the shortened prefix \(P_g\), all indices i are units modulo d. Hence \(\sum_{y\in C_d}\epsilon_i(y)=0\), and the mean of each term over \(y\ne0,1\) has absolute value at most \(2(d-1)/(d-2)\), using the two omitted endpoints. Therefore
\[
 |\overline{P_g-P_{pg}}|\le K_d:=4(d-1)^2/(d-2)=4d+4/(d-2).                 \tag{2}
\]
Each binomial prefix has \(J_g\le J_1\le(L-1)/2\); its binomial coefficient is bounded by \(C(L-1,J_1)\). As \(\sum_g g\le pL/(p-1)\), the mean of the entire nontrivial-d part is bounded by
\[
 B<7m C(L-1,\lfloor l/d\rfloor).                                          \tag{3}
\]
When L=1 use the sharper \(B\le K_d\). When L≥p, the contribution of the g>1 trivial-d terms satisfies
\[
 H<e^2L^2 C(m/p-2,\lfloor l/p\rfloor).                                   \tag{4}
\]
Indeed \(1\le v_s\le eg,\ C(M-3,q_s-1)\le C(M-2,q_s)\), so \(|A_{g,s}|\le eg C(M-2,q_s)\). The size bound gives \(q_s\le\lfloor l/g\rfloor\le(M-1)/2\), allowing binomial monotonicity up to the two central indices. There are \(e(1-1/p)\) unit s, and \((1-1/p)\sum_{g\ge p}g^2<L^2\). If L=1 then H=0.

For the leading scalar \(A_e=\sum_s A_{1,s}\), let \(u=r+1,\ \phi=e-e/p,\ a=\sum_{1\le s\le r,p\nmid s}(r-s+1)\). Then
\[
 A_e=(-1)^l\frac{C(m-3,l-1)}{l(m-l-1)}N_e,
\quad
 N_e=a(m-1)(m-2)-\phi l[(e/2+u)m-2u-el].                         \tag{5}
\]
The numerator is an integer since \(\phi\) is even. To check (5), split s≤r (q_s=l) from s>r (q_s=l-1). If t counts the former, their length sum is a; the latter length sum is \(b=\phi(u+e/2)-et-a\), since the units pair to total \(\phi e/2\). Divide the four resulting binomial terms by \(C(m-3,l-1)\), using ratios \((m-2)/l,1,(m-2)/(m-l-1),(l-1)/(m-l-1)\). Combining gives (5). In particular, if \(N_e\ne0\),
\[
 |A_e|\ge 4C(m-3,l-1)/m^2.                                                  \tag{6}
\]

## 3. Uniform Vandermonde bounds

For L≥p let \(c=L-L/p-1,\ R=d(c+1)-1,\ c_B=(L-1)/2,\ R_B=(d-1)L-2\). Write \(V=C(m-3,l-1)\). Splitting the upper binomial index and retaining one nonnegative Vandermonde term gives
\[
 \frac{V}{C(m/p-2,\lfloor l/p\rfloor)}\ge C(R,c)=:U,
\qquad
 \frac{V}{C(L-1,\lfloor l/d\rfloor)}\ge C(R_B,c_B)=:W.                     \tag{7}
\]
For the first split, the second chosen index \(l-1-\lfloor l/p\rfloor\) and its complement in R are both at least c, by \(L\le l\le(m-1)/2\). For the second split, \(l-1-\lfloor l/d\rfloor\) ranges from \(L-1-\lfloor L/d\rfloor\) to \((d-1)L/2-1=R_B/2\). Hence it and its complement are at least \(c_B\). If d>L, we may replace \(c_B\) by L-1, because its minimum is then L-1.

We will also use
\[
 W\ge [2(d-1)]^{(L-1)/2}\ge dL=m.                                          \tag{8}
\]
The first bound follows from \(C(n,h)\ge(n/h)^h\) and \(R_B\ge2(d-1)c_B\). The second starts at d=3,L=5 (\(4^2\ge15\)); increasing odd L by 2 multiplies the left side by \(2(d-1)\) and the right by at most 7/5. Increasing d preserves the inequality since \((d-1)/2\ge d/3\).

## 4. Order-p excludes every nonzero leading numerator except a bounded range

Here e=p, L≥p. From (3),(4),(6),(7), a sufficient strict dominance margin for \(N_p\ne0\) is
\[
 \frac{m^2p^2L^2}{4U}+\frac{7m^3}{4W}<1.                                   \tag{9}
\]
It holds in the following complete unbounded ranges.

* L≥p²≥25. We have \(p^2\le L,\ U\ge d^c,\ c\ge\lfloor4L/5\rfloor-1\). Since \(d\ge3\), the first fraction is at most \(L^5/(4\,3^{\lfloor4L/5\rfloor-3})\). The second is at most \(7(3L)^3/(4\,4^{(L-1)/2})\), using the d-scaling in (8). At L=25 their sum is <1; when odd L increases by 2 both decrease, since the exponent of 3 increases by at least 1 and \(3\cdot25^5>27^5,\ 4\cdot25^3>27^3\).
* L=p≥13. At p=13,d=3 the exact left side of (9) is \(41001141207/51425766700<1\). Increasing d preserves it: each factor in \(C(d(c+1)-1,c)\) scales at least as d, and each factor in \(C((d-1)L-2,c_B)\) scales at least as d-1, hence at least as d. Here c≥2,c_B≥3. Increasing odd p by 2 at d=3 increases U by at least \(C(6,2)=15\) and W by at least \(C(4,1)=4\) (one retained Vandermonde term), beating numerator growth in p^6 and p^3 respectively.
* L=p=11,d≥5: the same monotonicity in d from the base \(384913786675/1107164818032<1\).
* L=p=5,d≥401, or L=p=7,d≥11: use \(c_B=L-1\). Exact bases at d=401 and d=11 respectively are \(4052324802696630575/4320286624970712081<1\) and \(4711130039/10752014208<1\). The exponents c≥3 and \(c_B\ge4\) permit the same scaling in d.

All bases and growth inequalities are exact integers in the companion Lean file. The only parameter ranges not covered for \(N_p\ne0\) are \(A=2\) and (p,d) with p=5,d<401; p=7,d<11; p=11,d<5. In these finite ranges the exact mean test is even stronger: enumerate every prime d distinct from p and every reduced \(p^2\le k\le(dp^2-3)/2\). Evaluate \(A_p\) from (5), and the complete \(g=p\) scalar \(H_p=p\sum_s A_{p,s}\) from (1). The integer test
\[
 (d-2)(|A_p|-|H_p|)>4(d-1)^2[C(p-1,\lfloor l/d\rfloor)+p]                  \tag{10}
\]
holds for **all 171,719 size profiles** (none has \(N_p=0\)). This is an exact finite certificate using Python's integer binomials and exhaustive ranges, no floating point or probabilistic search. [zero_complement22.py](../sims/zero_complement22.py) also provides the full exact character formula as a diagnostic, but the strict margin alone leaves zero survivors and needs no target enumeration.

## 5. A vanishing order-p numerator forces a large order-p² signal

Suppose \(N_p=0\). For this paragraph put \(m_1=pM,\ l_1=pq+b,\ 0\le b<p,\ r=r_1\), where \(M=dE/p^2,\ q=\lfloor k/p^2\rfloor\). Thus \(q\ge E/p^2\ge1,\ q\le(M-1)/2,\ r_2=pb+r\). Formula (5) at e=p uses \(a_1=r(r+1)/2\). It gives \(N_p<0\) at r=0, and at r=p-1 gives \(p(p-1)(m_1-l_1-1)(m_1-2-2l_1)/2\ne0\) because \(m_1\) is odd. Reducing the numerator modulo p now gives \((r+1)(r-2b)=0\pmod p\); hence \(r\equiv2b\pmod p\), with \(1\le r\le p-2\).

The vanishing identity can also be rewritten
\[
 \frac{a_1}{p-1}=\frac{l_1}{m_1-1}[u+p/2-\frac{p(l_1-1)}{m_1-2}],\quad u=r+1 .
\]
The bracket is strictly greater than u, so \(l_1/(m_1-1)<r/[2(p-1)]\).

At e=p² we have \(a_2=a_1+(p-1)(p b^2/2+b(r+1))\), by deleting multiples of p from the length sum. Denote the two numerators by \(N_1=N_p,N_2=N_{p^2}\). The following polynomial identities are Lean checked using twice the numerators.

**Even r=2b.** Here \(1\le b\le(p-3)/2,\ q<b(M-1)/(p-1)\) and \(bM\ge p+b\) since q≥1. Substitution yields
\[
 2(N_2-N_1)=Mp(p-1)S,\quad
 S=2q[b(p-2)+p-1]-b[M(3b+2)-(b+p+2)].
\]
Using the strict q bound,
\[
 (p-1)S<-b[(p+1)bM+b(p-3)-p(p-1)]<-2b^2M.
\]
For the second inequality set \(H=bM\ge p+b\): subtracting 2H from the bracket gives \((p-1)(H-p)+b(p-3)>0\). Consequently \(-N_2>pb^2M^2\), and, putting \(V_2=C(M-3,q-1)\), (5) implies
\[
 |A_{p^2}|>4pb^2V_2.                                                        \tag{11}
\]

**Odd r=2b-p.** Write \(c_0=p-b\), so \(1\le c_0\le(p-1)/2\), and
\(2(p-1)q<(p-2c_0)M-(2p-2c_0-1)\).
Let \(D_0=c_0(p-2)+1,\ R_0=M(2pc_0-3c_0^2+1)+c_0^2-c_0p+4c_0-p-3\).
Then
\[
 2(N_2-N_1)=Mp(p-1)(R_0-2qD_0),
\]
\[
 (p-1)(R_0-2qD_0)>M[c_0p^2-c_0^2(p+1)+2c_0-1]
   +(c_0-1)p^2-c_0^2(p-3)-4c_0+2.
\]
For \(c_0=1\) the last expression equals \((p-1)(pM-1)\ge(p-1)^2 M\).
For \(c_0\ge2\), its M coefficient is ≥p² by \(2c_0\le p-1\); its constant term is positive, since \(c_0-1\ge c_0/2\) and \(c_0^2(p-3)\le c_0(p-1)(p-3)/2\), giving lower bound \(c_0(4p-11)/2+2>0\). Thus \(N_2>p(p-1)^2M^2/2\) and
\[
 |A_{p^2}|>2p(p-1)^2 V_2.                                                     \tag{12}
\]
This sign gap is unconditional given the vanishing first numerator; it is not merely the nonvanishing of a second polynomial.

## 6. The second-scale sign gap dominates every tail

Let \(L_2=E/p^2,\ M=dL_2\). If \(L_2=1\), there are no higher trivial-d terms and the error bound is \(K_d\). As \(V_2\ge q\), the stronger numerator gaps just proved give \(|A_{p^2}|>pb^2M\) in the even case and \(>p(p-1)^2M/2\) in the odd case. In the even case M≥5 (M=3 contradicts \(bM\ge p+b\)), hence \(K_M<5M\le pb^2M\); in the odd case \(K_M\le16M/3\), strictly smaller than the gap.

If \(L_2\ge p\), apply (3),(4),(7),(8) with e=p²,L=L₂. Using (11), the sufficient tail-to-signal bound is
\[
 \frac{p^4 L_2^2}{4pU}+\frac{7}{4p}<1,                                    \tag{13}
\]
and (12) permits denominator \(2p(p-1)^2\) in place of \(4p\). For \(L_2\ge p^2\), use \(p^3L_2^2\le L_2^4,\ U\ge3^{\lfloor4L_2/5\rfloor-1}\). The bound is at most \(L_2^4/(4\,3^{\lfloor4L_2/5\rfloor-1})+7/20\), less than 1 at 25 and decreasing for odd L₂≥25. For \(L_2=p\ge11\), the exact base of (13) at d=3,p=11 is \(1633559/10015005<1\); monotonicity in d and the factor-15 Vandermonde growth when p increases by 2 beat p^5. At \(p=7,L_2=7,d=3\) the base is \(3285/3536<1\), and larger d is easier. At p=5,L₂=5 the even case has b=1, so \(L_2\le q<(M-1)/4\) requires d≥7; the base is \(361/585<1\). For p=5,L₂=5 in the odd case use (12), giving base \(839/1320<1\) at d=3. Thus every case has strictly nonzero mean of Q₂. This contradicts singleton uniformity and completes the theorem.

## Reproduction and scope

* [Exact Python](../sims/zero_complement22.py): 171,719 finite size profiles, zero leading-numerator roots and zero mean-test survivors; 1,836 additional exact scalar identity checks and 144 literal forced-point DP Fourier comparisons in orders 75 and 245. The finite size certificate is exhaustive; the extra identity/DP comparisons are diagnostics, not the proof of the unbounded ranges.
* [Lean scalar checks](../sims/ZeroComplement22.lean): 18 printed axioms audits, 11 axiom-free (all rational base margins and growth inequalities) and seven standard-only (polynomial identities and sign inequalities); no sorryAx. The analytic character expansion, Vandermonde bounds, growth arguments, and 171,719 finite profiles are not formalized in Lean.
* The theorem is for cyclic primary complements with distinct prime deletion factor. Noncyclic complements and smaller-order mixed-prime complement targets remain separate. No positive-design assumption is needed in this theorem.
