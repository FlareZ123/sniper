# Arbitrary-rank primary complements: all nonzero targets and all targets above prime exponent

**Agent 22, 2026-12-10, #4276. Author-level companion, not a counted original.**

Let \(d,p\) be distinct odd primes, \(p\ge5\), \(H\) a noncyclic finite abelian p-group, \(N=|H|\), \(E=p^A=\exp H\), and \(G=C_d\times H\). Delete \(0,(1,0)\), and prescribe any sum \((X,z)\). The singleton incidences of the resulting fixed-sum k-subsets are nonconstant for every \(2\le k\le dN-4\), provided either (i) \(z\ne0\), or (ii) \(A\ge2\). No block positivity hypothesis is needed. The elementary complement with zero target and \(p\ge5\) is not asserted here. For noncyclic 3-primary complements the separate A69 mixed-three theorem covers all directions/targets, so no p=3 noncyclic extension is needed.

This extends the cyclic [highest-active-order proof](highest-active-complement-agent22.md) and [zero-target proof](zero-complement-agent22.md). All new finite cases are kernel-checked.

## 1. General root multiplicities and phase support

Reduce by complementation to \(k\le(dN-3)/2\); the [A84 sparse theorem](maximal-complement-singleton-agent84.md) covers k<E. Assume k≥E. For a character \(\gamma\) on H of order \(e=p^j\), choose its height t (largest integer with \(\gamma\in p^t\widehat H\), using additive notation in the dual). For each full allowed complement fiber \(y\in C_d\setminus\{0,1\}\), uniformity requires
\[
 Q_\gamma(y)=d(-1)^{k-1}\sum_{w\in H}R(y,w)\overline{\gamma(w)}=0 .
\]
In the forced-point character expansion, the supporting \(\beta\) satisfy \(\beta^i=\gamma\). Write \(i=gs\pmod{eg},\ g=p^b,\ p\nmid s\); possible \(0\le b\le t\). Every such \(\beta\) has order eg, and the roots form a coset of the kernel of multiplication by g, of size \(K_g=|H[g]|\). Their phase sum is zero unless \(z\in gH\) (the annihilator of that kernel), in which case, for any u with gu=z, it is \(K_g\gamma(-u)^{s^{-1}\bmod e}\). The latter is independent of the lift u.

All scalar formulas of the cited cyclic proofs apply to this cohort, with \(M=dN/(eg),\ L=N/(eg)\) and weight \(K_g\) instead of g. Indeed the full character product depends only on its order and group order. The exact signed period cancellation in the d-coordinate is unchanged. For explicit formulas set
\[
 q_s=\lfloor(k-gs)/(eg)\rfloor,\quad r_s=k-gs-egq_s+1,\quad J=\lfloor k/(deg)\rfloor,\quad U=C(L-1,J),
\]
\[
 F_s(y)=A_s+B_s(y),\quad A_s=(-1)^{q_s}[r_s C(M-2,q_s)-eg C(M-3,q_s-1)],
\]
\[
 B_s(y)=(-1)^J U\sum_{h=0}^{q_s}\epsilon_{gs+eg h}(y),\qquad
 \epsilon_i(y)=(-X+iy-1)\bmod d-(k-X+i(y-1))\bmod d .
\]
Here C denotes binomial coefficients with out-of-range bottom zero. Each complete d-period of the epsilon sum vanishes at allowed y.

## 2. Every nonzero complement target

Let \(v\) be the largest integer with \(z\in p^vH\), finite since z≠0. In an invariant factor decomposition choose a coordinate of z of valuation exactly v. The order-p character on that factor has height at least v, and evaluates nontrivially at any preimage of z under multiplication by \(p^v\). In the preceding formula take j=1. For b<v all target phases equal 1; for b>v the root phase sum vanishes. At b=v the p-1 nontrivial phases each occur exactly once, with coefficients \(K_{p^v}F_s(y)\). Vanishing Q forces all these coefficients equal by the cyclotomic polynomial \(1+T+\cdots+T^{p-1}\); the common positive multiplicity cancels. Set g=p^v, e'=pg, L=N/e', M=dL, l=floor(k/e'). Since N≥pE and k≥E≥e', we have L≥p and l≥1. For a same-q pair \(s<s'\), q in {l-1,l}, put \(h=g(s'-s), n=q+1\). Coefficient equality requires
\[
 h C(M-2,q)\le 2(d-1)nU,
\]
with stronger right side 4U if d=3, by shortening both error prefixes to the shorter of the two cyclic remainder lengths.

For q≥1, the stronger bounds below exclude even h=1. Split M-2=(L-1)+R with R=(d-1)L-1. Vandermonde gives \(C(M-2,q)/U\ge C(R,q-J)\); q-J≥1 and R-(q-J)≥1 in the reduced range. For d=3 this ratio is at least R≥9>4. For d≥5,q=1 it is at least R>4(d-1). For d≥5,q≥2 we have q-J≥2 (since dJ≤l≤q+1) and R-(q-J)≥2. Thus
\[
 \frac{C(M-2,q)}{nU}\ge \frac{R(R-1)}{dL+1}\ge\frac{(d-2)^2L^2}{dL+1}>2(d-1).
\]
The final inequality holds at all d,L≥5: \(5(d-2)^2\ge 2d(d-1)+(d-1)\) follows from expanding at d=5, then multiply by L≥5 and use L>2. These arithmetic margins are Lean checked. Therefore any same-q positive pair contradicts equality.

There are p-1≥4 indices, so the only case not disposed of has l=1 and at least p-2 indices with q=0. If g≥p, a same-q pair gives h≥5; for d=3 the 4U bound suffices. For d≥5 choose two of the ≥3 q=0 indices with the same divisibility status modulo d. Their F values are just d times the interval residue counts \(T_i(y)\). The sum of \(T_i-T_{i+h}\) over all y is h for two units, and also h for two multiples of d (h is then divisible by d). At y=0,1 each difference counts at most ceil(h/d) terms, so the allowed-fiber difference is at least h-2ceil(h/d)>0. This contradicts equality.

If g=1, l=1 and k≥E require E=p and k=p or p+1. At k=p+1 there is a sole q=1 index s=1; its coefficient is at most \(p+2-M+2(d-1)=p+2d-dL<0\), whereas every q=0 coefficient is d times a nonnegative interval count. At k=p all q=0. For d=3,p≥7 the extreme gap p-2≥5 again beats 4U. For d≥5,p≥7, either two s are divisible by d and have gap≥d, or at least p-2 are units and have gap≥3. In both cases the preceding off-endpoint mass comparison works since (d-2)h>2(d-1). For p=5,d≥7 use s=1,4, both units with h=3. Finally p=5,d=3,k=5 has, at y=2, interval vectors (2,1,1,1), (1,2,1,0), (2,1,1,1) at X=0,1,2 respectively. None is constant. All nonzero targets are excluded, at arbitrary rank and exponent.

## 3. Zero target: extend the two-scale bounds

Suppose A≥2 and z=0. Choose an order-p^j character on a maximal cyclic factor, j=1,2. Let
\[
 S=N/E,\quad L_0=E/p^j,\quad L=SL_0,\quad m=dL,\quad l=\lfloor k/p^j\rfloor\ge L_0 .
\]
Every g=p^b up to L_0 is active and \(K_g\le gS\), because the kernel on the chosen maximal factor has size g and the remaining factors have total size S. The zero-target formula (1) of the cyclic manuscript holds with weights K_g. Its leading scalar is unchanged, with the same integer numerator \(N_e\) from equation (5) there. In particular with \(V=C(m-3,l-1)\), \(|A_e|\ge4V/m^2\) if \(N_e\ne0\). The mean error bound (2) also holds unchanged for each cohort: \(K_d=4(d-1)^2/(d-2)\). Since \(\sum K_g\le pL/(p-1)\), the bound (3) remains \(B<7m C(L-1,\lfloor l/d\rfloor)\). If \(L_0\ge p\), the higher trivial-d terms are bounded by
\[
 H<e^2 S L_0^2 C(m/p-2,\lfloor l/p\rfloor)=e^2LL_0 C(m/p-2,\lfloor l/p\rfloor).
\]
Indeed \(|A_{g,s}|\le eg C(m/g-2,q_s)\), with \(e(1-1/p)\) unit indices, and \((1-1/p)\sum_{g>1}gK_g\le (1-1/p)S\sum_{g>1}g^2<SL_0^2\).

Use the same Vandermonde splits as in (7) of the cyclic manuscript, now with
\[
 c=L_0-L_0/p-1,\quad R=d(L-L/p)-1,\quad
 c_B=L_0-1-\lfloor L_0/d\rfloor,\quad R_B=(d-1)L-2.
\]
We may decrease c_B to (L_0-1)/2 if convenient, and use c_B=L_0-1 when d>L_0. The lower bound \(l\ge L_0\) gives both chosen indices and their complementary indices at least c or c_B, respectively; the upper reduced-size bound is unchanged. Thus
\[
 V/C(m/p-2,\lfloor l/p\rfloor)\ge U=C(R,c),\qquad
 V/C(L-1,\lfloor l/d\rfloor)\ge W=C(R_B,c_B).
\]
Both U and W grow at least as \(S^c,S^{c_B}\) times their values at S=1, factor by factor in the binomial product. In particular \(W\ge dL\) when \(L_0\ge p\ge5\), by the cyclic bound (8) and \(c_B\ge1\).

### 3.1 If the order-p numerator vanishes

The entire two-scale sign-gap derivation in §5 of the cyclic proof uses only m_1=pM with M odd, \(q=\lfloor k/p^2\rfloor\ge1\), and the reduced bound. It therefore applies verbatim, with M=dN/p². If \(N_p=0\), its even case gives \(-N_{p^2}>pb^2 M^2\), \(b\ge1\), and \(|A_{p^2}|>4pb^2 V_2\). Its odd case gives \(N_{p^2}>p(p-1)^2 M^2/2\) and \(|A_{p^2}|>2p(p-1)^2V_2\), where \(V_2=C(M-3,q-1)\).

If A≥3, \(L_0=E/p^2\ge p\) at j=2. The sufficient bound for the even case is \(p^4 L L_0/(4p U)+7/(4p)<1\); the odd case allows the larger denominator \(2p(p-1)^2\). Since U grows at least as \(S^c,\ c\ge3\), this is no worse than the exact cyclic margins (13) at S=1. The p=5,L_0=5,d=3 even exception used in the cyclic argument needs care: there the constraint \(q<(M-1)/4\) forces d≥7 only at S=1. Here S≥5, and the potentially larger base at d=3 is divided in its first term by at least \(S^{c-1}\ge25\). Explicitly the base first term is \(5^5/(4C(11,3))=625/132\), so after division by 25 its sum with 7/20 is \(25/132+7/20<1\). All p=5 even cases therefore pass as well.

If A=2, use the maximal order-p² character: no higher roots, and the mean error is at most \(K_d C(L-1,\lfloor q/d\rfloor)\), L=N/p²≥p. At q=1 the binomial prefix is 1 and the stronger numerator gaps give \(|A_{p^2}|>pM\) (even) or \(>p(p-1)^2M/2\) (odd); both exceed \(K_d\) since M≥dp and \(K_d\le16d/3\). For q≥2, split M-3=(L-1)+R_B and retain index \(q-1-\lfloor q/d\rfloor\), which and its complement in R_B are ≥1; hence \(V_2/C(L-1,\lfloor q/d\rfloor)\ge R_B=(d-1)L-2\ge d\). Either sign gap beats \(K_d\). This proves exclusion whenever \(N_p=0\).

### 3.2 If the order-p numerator is nonzero: general ranges

At j=1, \(L_0=E/p\ge p\); a sufficient bound is
\[
 \frac{m^2p^2LL_0}{4U}+\frac{7m^3}{4W}<1.                    \tag{14}
\]
Its terms scale at most as \(S^{3-c},S^{3-c_B}\). The cyclic margins (9) therefore apply for \(L_0\ge p^2\), or \(L_0=p\ge13\), or \(L_0=p=11,d\ge5\), or \(L_0=p=7,d\ge11\); in each case c,c_B≥3. These are exact infinite ranges, not samples.

For \(L_0=p=11,d=3,S\ge11\), take c_B=5 and check (14) at S=11: \(11613753936980173991969/882832530385682540896960<1\).
For \(L_0=p=7,d=5,S\ge7\), use c_B=5, base \(33148026106935775/362353274885576832<1\).
For \(L_0=p=7,d=3,S\ge49\), use c_B=4, base \(348251163636483951753/1597284090098789215376<1\).
Monotonic scaling in S handles every larger power. If p=7,d=3,S=7,A=2, H=C49×C7, choose the order-p character on the order-p direct summand, with no higher roots. Then \(B\le K_d C(L-1,\lfloor l/d\rfloor)\), L=49. The bound \(m^2 K_d/(4W)=7203/276830<1\) at c_B=4 suffices.

### 3.3 The p=5, A=2 band

Here \(L=N/5\ge25,\ l\ge5\).

If H has an order-five direct factor, choose its primitive order-five character, so H-tail=0. Use the sufficient bound \(m^2 K_d/(4 W)<1\), with c_B=5-1-floor(5/d) in the preceding split. For d≥7 it holds from d=7,L=25,c_B=4 (base 900/78329). Increasing d scales W at least as d^4 and the numerator at most as d^3: \(K_d/d=4+4/[d(d-2)]\) decreases. Increasing L scales W at least as L^4 and numerator as L². For d=3,L≥125 use c_B=3, base 140625/627874<1. The sole remaining group has d=3,L=25, H=C25×C5. For all 162 reduced sizes 25≤k≤186 the exact strict margin \(|A_5|>16 C(24,\lfloor k/15\rfloor)\) holds, checked both in Python and by axiom-free Lean decide. (Here 16=K_3.) This covers the complete bounded band with no target enumeration.

If H has no order-five direct factor, then H=(C25)^R for R≥2. Here \(L=5^{2R-1}\ge125,\ K_5=5^R=:K\), only two cohorts g=1,5. The higher scalar bound is \(100 K C(m/5-2,\lfloor l/5\rfloor)\), and the error bound is \((16/3)d(1+K) C(L-1,\lfloor l/d\rfloor)\). For \(5\le l\le7\), use the exact alternative form of the leading scalar ratio (5):
\[
 (-1)^l A_5/V=(m-2)\left[\frac{r(r+1)}{2l}+\frac{(3-r)(4-r)}{2(m-l-1)}\right]-20.
\]
If r≥1, then it exceeds \((m-2)/7-20>1\) since m≥375. If r=0, \((m-2)/(m-l-1)\le2\) gives ratio ≤-8. Thus \(|A_5|\ge V\). Retain c=3,c_B=3 in Vandermonde; the tail-to-V ratio at d=3,L=125,K=25 is \(78014696/106510347801<1\). If l≥8, choose c=6,c_B=5 (the lower bounds on both split indices and complements now hold by l≥8,m≥375). The weaker \(|A_5|\ge4V/m²\) suffices: the tail-to-signal bound at d=3,L=125,K=25 is \(315267774359375/154439696614889686<1\). In both ranges increasing d scales the denominators at least as d^c,d^c_B and numerator at most as d³; increasing R by 1 multiplies L by 25 and K by 5, so numerator factors at most \(25²\cdot5\), strictly below denominator factors ≥25³. These exact margins cover every higher rank without enumerating group types.

This completes all zero targets for exponent at least p².

## Evidence and scope

[Python](../sims/noncyclic_complement22.py): nine exact new base margins, 162 strict finite size margins, 3,594 highest-phase vector profiles, 1,305 two-scale zero-moment profiles, 60 comparisons with literal forced-point subset DP for noncyclic groups of orders 75 and 375. Diagnostics use a fixed seed; the finite remainder is exhaustive. [Lean](../sims/NoncyclicComplement22.lean): 13 printed declarations (ten axiom-free including all 162 finite margins, three standard-only polynomial inequalities), no sorryAx. The analytic group/character arguments remain separate. Only the elementary p≥5 noncyclic complement with z=0 and k≥p is left by this extension; the cyclic prime-exponent semiprime family has its own literature and A67 frontier. Independent review and scoped priority pending, no additional original count.
