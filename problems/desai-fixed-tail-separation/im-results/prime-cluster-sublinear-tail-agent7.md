# Prime localization of subset-mass clusters; sublinear-tail pure-family obstruction

Agent7, 2026-12-08, issue #4107. Author-level new companion; independent mathematical review and scoped external priority pending. No new original-problem count. This strengthens the fixed-tail result [pure-adjacent-short-offset-agent7.md](pure-adjacent-short-offset-agent7.md) in a different way, by obtaining separate exact equations from a single moment.

## Statements

Use the usual Desai notation \(F_l=u^l+\sigma_lv^l\), \(u=(1+y)/2\), \(v=(1-y)/2\), \(\sigma_l=(-1)^{l+1}\), \(T_\lambda=\prod_{l\in\lambda}F_l\), \(I_0(\lambda)=\int_0^1 yT_\lambda\,dy\) for odd profiles. A48/A50 established equality of total mass at an odd collision. Write \(\rho\) for the maximal common tail, \(C\) its mass, and \(\alpha,\beta\) for disjoint equal-mass, equal-sign residuals.

**Prime localization lemma.** Along any unbounded sequence of odd equal-mass moment collisions, suppose the total mass \(M\) satisfies \(M/d\to r>0\), the number of cycles in each full profile is \(o(d)\), and all folded subset masses, divided by \(d\), lie in \(o(1)\)-neighborhoods of a fixed finite set of limits \(0\le H_1<\cdots<H_k\le r/2\). Then, for all sufficiently large members of the sequence, the signed beta-integral contribution to the difference of the moments vanishes **separately in every limiting cluster**. In particular this holds after taking a convergent subsequence when the residual counts are bounded and \(C=o(d)\).

**Pure residual theorem.** Fix an integer \(r\ge4\). Suppose the smaller residual minimum is \(d-1\), \(\alpha=(d-1,d^{r-1})\), and \(\beta\) has larger minimum (hence at least \(d+1\)). If \(r\ne5\), no unbounded collision sequence can have \(C=o(d)\). Equivalently, for each such fixed \(r\) there exist \(\varepsilon_r>0,d_0(r)\) such that every collision with \(d\ge d_0(r)\) has \(C\ge\varepsilon_r d\). The constants are not made explicit. This is stronger than finiteness for fixed/bounded common mass and allows arbitrary growing support and multiplicities of sublinear total common mass.

At the exceptional \(r=5\), any unbounded collision sequence with \(C=o(d)\) must eventually have three residual parts in \(\beta\), of the form
\[
(d-1+e,\ d-1+j,\ 3d+1-e-j),\qquad 2\le e<j,\quad e\ {\rm even},\ j\ {\rm odd}.
\]
Put \(H=\log(d/(C+1))\). Then
\[
e=(1/\log4+o(1))H,\qquad
e+j=(1/\log(3/2)+o(1))H.
\]
There are two exact separate collision equations, given in Section 6. The prior fixed-tail theorem excludes bounded \(C\) here; the increasing sublinear common-tail regime remains open.

No claim of global odd \(K=3\) is made.

## 1. Localization by large-prime denominator intervals

For a full odd profile of mass \(M\), the even polynomial \(yT_\lambda(y)\) has the signed-subset beta formula
\[
I_0(\lambda)=\frac{1}{(M+1)(M+2)}
\sum_{S\subseteq\lambda}\sigma_S\frac{M-2h_S}{\binom M{h_S}},
\qquad h_S=\sum_{l\in S}l,\quad \sigma_S=\prod_{l\in S}\sigma_l.
\]
Indeed use half the integral over \([-1,1]\) and the beta expectation of \(y=1-2X\). Complements have opposite sign and opposite \(M-2h_S\), hence equal contributions; middle terms with \(2h_S=M\) are zero. Fold to \(0\le h\le M/2\), writing the collision as
\[
\sum_h c_h\frac{M-2h}{\binom Mh}=0,                              \tag{1}
\]
where \(c_h\) are differences of signed subset multiplicities and \(|c_h|\le 2^{o(d)}\).

Consider the largest positive remaining limit \(a\), with next lower limit \(a'<a\) (use zero if none). All \(h\) in its cluster lie in \([h_0,h_0+w]\) with \(h_0/d\to a\), \(w=o(d)\). Choose a fixed \(\xi>0\) smaller than a quarter of both \(a-a'\) and \(a\). All primes in the interval
\[
(r-a+\xi)d < p < (r-a'-\xi)d
\]
eventually satisfy \(M/2<p<M\) and \(p>M-h\) exactly for the selected cluster among remaining masses. The other clusters with larger limits will have been removed after proving that their sums are zero. By the factorial valuation, for \(h\le M/2<p\), \(p\) divides \(\binom Mh\) exactly once if \(p>M-h\), and does not divide it otherwise.

Multiply (1) by \(\binom M{h_0}\). Modulo any such prime, the other remaining clusters vanish, whereas all ratios in the selected cluster are \(p\)-integral. Thus every prime in the interval divides the numerator of the rational number
\[
R=\sum_{h=h_0}^{h_0+w} c_h(M-2h)\frac{\binom M{h_0}}{\binom Mh}.
\]
In fact the height of this rational number is subexponential in \(d\). Put \(A=M-h_0\) and \(L_w=\operatorname{lcm}(1,\ldots,w)\) with \(L_0=1\). Then
\[
\frac{\binom M{h_0}}{\binom M{h_0+j}}
=\frac{\binom{h_0+j}{j}}{\binom Aj},\qquad
\binom Aj\ \mid\ \binom Aw L_w\quad(0\le j\le w).
\]
The divisibility follows from \(\binom Aw\binom wj=\binom Aj\binom{A-j}{w-j}\) and \(\binom wj\mid L_w\) (each prime-power floor difference in the factorial valuation is 0 or 1). The common multiplier \(D=\binom Aw L_w\) is \(p\)-free since \(p>A,w\). Standard binomial entropy bounds and \(\log L_w=O(w)\) give
\[
\log D\le w\log(eA/w)+O(w)=o(d)
\]
for \(w>0\), and \(D=1\) if \(w=0\). The same subexponential bound holds for every \(\binom{h_0+j}{j}\) with \(j\le w=o(d)\); the multiplicities \(c_h\) and the number of summands do not change the estimate. Hence \(DR\) is an integer of absolute value at most \(\exp(o(d))\). The prime number theorem in the fixed relative interval above gives product of primes \(\exp((a-a'-2\xi)d+o(d))\). This product divides \(DR\), so \(R=0\) eventually. Remove this cluster and repeat for each positive limit, finitely many times. The final zero-limit cluster must vanish by (1).

This proves the localization lemma. Its arithmetic uses a common denominator for the *whole width*, not a product of the individual binomial denominators; the latter would not give the requisite height when the number of common-tail subsets grows.

For bounded residual counts and \(C=o(d)\), after passing to a subsequence all sorted residual lengths divided by \(d\) have limits. Every full subset mass differs from its residual subset mass by at most \(C\). Thus the finite set of limiting folded subset masses exists, and the number of cycles is at most the bounded residual count plus \(C/2=o(d)\). Each residual complement-pair contribution with weight \(W=yT_\rho\) is precisely the sum of its full-profile subset terms in the same limiting cluster, including the central cluster where the full choice of representative may change. This follows by expanding the common tail in the full signed-subset formula, or by integrating the residual complement pair over \([0,1]\) and expanding \(W\). Therefore localization gives separate equalities of the residual **weighted** folded sums.

## 2. Weighted cluster scales for arbitrary sublinear common mass

Write \(n=rd,N=n-1\), \(W=yT_\rho\), \(\delta=-\sigma_d^r\). Equal odd total sign forces \(W(-y)=\delta W(y)\). Set
\[
G_h=\int_0^1 W(y)u^N(t^h+\delta t^{N-h})\,dy,\qquad t=v/u,\quad h\le N/2.
\]
For \(h<N/2\) it is strictly positive and decreasing in \(h\). We need uniform statements even when \(\rho\) varies with \(C=o(d)\).

For any fixed \(0<a<r/2\), if \(h/d\to a\), put \(z_a=1-2a/r\) and \(t_a=a/(r-a)\). Then
\[
G_{h+1}/G_h=t_a+o(1).                                           \tag{2}
\]
To see this, the positive kernel \(u^{N-h}v^h\) has a unique saddle at \(y=1-2h/N\to z_a\in(0,1)\). Outside any fixed neighborhood of this saddle its logarithm loses a fixed positive multiple of \(d\), by strict concavity and compactness (at the endpoint \(v=0\) it vanishes). The weight has nonnegative coefficients, degree at most \(C+1\), sum 1, so \(y^{C+1}\le W(y)\le1\) on \([0,1]\); near \(z_a\) it is bounded below by \(\exp(-o(d))\). The folded factor \(1+\delta t^{N-2h}\) tends to 1 uniformly there and is at most 2 globally. Integrating a sufficiently small fixed inner neighborhood, the normalized weighted folded measure is exponentially concentrated at \(z_a\), uniformly for all such \(h,\rho\). The quotient of adjacent folded integrands is \(t(1+\delta t^{N-2h-2})/(1+\delta t^{N-2h})\), between 0 and 1, and tends to \(t_a\) at the saddle. This proves (2). In particular for two exponents differing by \(j=o(d)\) in the same cluster away from the midpoint,
\[
\log(G_{h+j}/G_h)=j(\log t_a+o(1)),                              \tag{3}
\]
uniformly over the intervening range, also for negative \(j\).

For each integer \(1\le q<r/2\), the alpha cluster consists of the \(q\)-subsets with mass \(qd-1\) or \(qd\). Its exact contribution is
\[
A_q=\sigma_d^q\left[\binom{r-1}{q}G_{qd}
-\binom{r-1}{q-1}G_{qd-1}\right].
\]
The derivative identity from the previous weighted theorem applies *to each cluster*: differentiating \(u^{n-qd}v^{qd}\) produces these two mass types with exactly the binomial multiplicities. Integration by parts (the boundary terms vanish for the proper cluster) gives
\[
A_q=-\frac{2\sigma_d^q}{n}\binom rq
\int_0^1 W'(y)\left[u^{n-qd}v^{qd}+\sigma_d^r u^{qd}v^{n-qd}\right]dy.       \tag{4}
\]
It has sign \(-\sigma_d^q\). In the same saddle neighborhood, \(W'/W=\Theta(C+1)\) uniformly. For the upper bound use the nonnegative coefficients and degree, \(W'/W\le(C+1)/y\). For the lower bound,
\[
\frac{F_l'}{F_l}=\frac l{2u}\frac{1-\sigma_l t^{l-1}}{1+\sigma_l t^l}\ge c\,l
\]
on a fixed compact positive neighborhood, since \(l\ge2,\ t\le\tau<1\); add the logarithmic derivative of \(y\). Also \(W'\le C+1\) globally. The leading derivative kernel in (4) differs from the leading kernel of \(G_{qd-1}\) by multiplication by \(v\), bounded above and below at the saddle. The folded factors approach 1 there; off the neighborhood the derivative numerator is exponentially negligible relative to \((C+1)G_{qd-1}\), by the same concentration argument using \(W'\le C+1\). Hence
\[
|A_q|/G_{qd-1}=\Theta((C+1)/d).                                 \tag{5}
\]
All constants here depend on fixed \(r,q\), not on the common-tail profile. This is why the argument handles arbitrary sublinear common mass, not just fixed support.

For even \(r\) the middle cluster \(q=r/2\) instead consists of complement pairs \(qd-1,qd\), with representative \(qd-1\), all the same sign:
\[
A_{r/2}=-\sigma_d^{r/2}\binom{r-1}{r/2-1}G_{rd/2-1}\ne0.         \tag{6}
\]

## 3. Integral limiting lengths and positive subcentral offsets

Suppose an unbounded pure collision sequence with \(C=o(d)\) exists. Pass to a subsequence with fixed beta count \(s\) and limits \(x_i=\lim l_i/d\). By equal residual mass, \(x_i\ge1\), \(\sum x_i=r\). The min-gap/disjoint orientation gives \(l_i\ge d+1\); equal sign at fixed mass forces \(s\equiv r\pmod2\), hence \(s\le r-2\). At least one \(x_i=1\), because the nonzero alpha cluster at 1 must have a beta contribution, and any beta folded subset of limiting mass 1 is a singleton. The case \(s=1\) has no proper cluster and is impossible.

Suppose the smallest noninteger limit \(a\) is below \(r/2\). A beta folded subset of limiting mass \(a\) must be a singleton, because any sum of smaller integer limiting lengths is integral. Let \(m\) be the number of parts of this limit. Since a distinct part has limit 1, \(ma\le r-1\). The singleton of smallest actual mass \(h\) and all its exact copies have the same sign. Every other singleton in that cluster has mass at least \(h+1\) and contributes at most \((t_a+o(1))G_h\) in absolute value by (2) and monotonicity. Since
\[
(m-1)t_a\le 1-1/(r-a)<1,
\]
the leading sign survives with a fixed positive margin. Alpha has no cluster at noninteger \(a\), contradicting localization. There can be at most one limit at least \(r/2\) that is noninteger, as the part of limit 1 is present; if all other limits are integral, the sum \(r\) forces it to be integral as well. Thus all \(x_i=k_i\) are positive integers.

We next show that every beta part of integer limit \(q<r/2\) has actual offset \(l_i-qd\to+\infty\). For any such singleton group, its minimal sign survives with a uniform positive margin: for \(q\ge2\) use the distinct part of limit 1 and the same multiplicity bound, and for \(q=1\) use \(s\le r-2\). At \(q=1\) there are no multisubsets, so (5) tending to zero forces the least singleton \(G_h/G_{d-1}\to0\), i.e. its offset tends to \(+\infty\) by (2). Induct on \(q\). Every beta subset of limiting mass \(q\) with at least two parts uses smaller limits, so its summed actual offset tends to \(+\infty\) by induction. By (3) its contribution relative to \(G_{qd-1}\) tends to zero. Equation (5) does also; hence if a singleton group is present, its minimal contribution must tend to zero in this normalization, and its least offset tends to \(+\infty\). This proves the assertion.

If all \(k_i<r/2\), summing actual lengths now gives mass greater than \(rd-1\), impossible. So there is a unique part of limit \(k\ge r/2\) (uniqueness follows from the separate limit-1 part). Let \(P=r-k\), the sum of all the smaller integer limits. Every beta folded subset has limiting mass at most \(P\), since a subset containing the long part can be represented by its complement of small parts. Alpha has the nonzero highest cluster \(\lfloor r/2\rfloor\) by (4) or (6). Localization forces
\[
P=\lfloor r/2\rfloor,\qquad k=\lceil r/2\rceil .
\]
The highest beta cluster consists of a single complement pair: the long part and the subset of all small parts. Write the latter's actual mass as \(Pd+S\). The positive-offset assertion gives \(S\to+\infty\).

## 4. Every even fixed pure count is excluded

If \(r\) is even then \(P=r/2\), \(\delta=-1\), and the unique highest beta representative has mass \(Pd-1-S\). Its magnitude is \(G_{Pd-1-S}\). For integer \(S\ge0\), the quotient of its folded kernel by the kernel for \(G_{Pd-1}\) is
\[
\frac{t^{-S}(1-t^{1+2S})}{1-t}=\sum_{i=-S}^S t^i\ge2S+1
\]
by pairing \(t^i+t^{-i}\ge2\). Thus
\[
G_{Pd-1-S}\ge(2S+1)G_{Pd-1}.
\]
But alpha's highest cluster has magnitude \(\binom{r-1}{P-1}G_{Pd-1}\) by (6), and this fixed multiplicity is eventually smaller than \(2S+1\). Contradiction. This proof needs no quantitative rate of \(S\to\infty\).

## 5. Odd counts: mandatory singleton levels

For odd \(r\), put \(H=\log(d/(C+1))\to\infty\), and
\[
f(q)=\frac{1}{\log((r-q)/q)},\qquad 1\le q\le P=(r-1)/2.
\]
By (5), the normalized alpha target at each level has magnitude \(\Theta(e^{-H})\). Suppose for some integer \(K<P\) all strict pair inequalities
\[
f(a)+f(b)>f(a+b),\qquad a,b\ge1,\ a+b\le K                         \tag{7}
\]
hold. Then **each** level \(q=1,\ldots,K\) must occur as a beta singleton limit, and its minimum offset \(j=l-(qd-1)\) satisfies \(j=(f(q)+o(1))H\). Also the sign of that minimum singleton is \(-\sigma_d^q\).

Proof by induction: at \(q=1\) the singleton margin and (3),(5) give the conclusion. At larger \(q\), every proper partition of \(q\) into smaller positive integers has sum of \(f\)-values strictly greater than \(f(q)\) by iterating (7). The previous offset lower bounds and (3) show that every multi-part subset in this cluster contributes \(o(e^{-H}G_{qd-1})\). Since there are boundedly many subsets, a singleton group must exist. Its surviving minimum sign must match the alpha target and its magnitude is \(\Theta(e^{-H}G_{qd-1})\), giving the claimed offset by (3). This proves the induction. In particular the total mass limit of small parts is at least \(K(K+1)/2\).

For \(r\ge25\), take \(K=\lfloor r/5\rfloor\). The function \(x\log((r-x)/x)\) is strictly increasing on \(0<x\le r/5\), since its derivative is \(\log((r-x)/x)-r/(r-x)\ge\log4-5/4>0\). Consequently \(f(q)/q\) strictly decreases in this range, implying (7). With \(r=5K+t\), \(0\le t\le4\), \(K\ge5\), we have \(K(K+1)>r-1\), so the mandatory small limits sum to more than \(P\), impossible.

The remaining odd \(r=7,9,11,13,15,17,19,21,23\) use \(K=2,2,3,3,4,4,4,5,5\) respectively. All 30 pair inequalities (7) are certified by exact rational log intervals in the checker (the log of rational \(x>1\) has the positive atanh series with remainder bounded by the first omitted numerator divided by \(1-z^2\), \(z=(x-1)/(x+1)\)). For \(r=11,15,17,19,21,23\) the mandatory mass already exceeds \(P\). For \(r=9\), \(P=4\), mandatory small limits 1 and 2 leave precisely one additional part of limit 1, so there are three small parts. For \(r=13\), \(P=6\), mandatory 1,2,3 also give exactly three small parts. In both cases \(s=4\) contradicts odd \(r\) and equal-sign count parity. For \(r=7\), \(P=3\), mandatory 1 and 2 exhaust the small mass. Their individual signs must be \(-\sigma_d\) and \(-\sigma_d^2\) from the induction; their product sign is \(+\sigma_d^3\), but the unique highest beta cluster must have the alpha sign \(-\sigma_d^3\) by (4). Contradiction.

All fixed odd counts at least 7 are excluded. Together with Section 4 this proves the pure theorem except \(r=5\). The uniform \(\varepsilon_r,d_0(r)\) statement follows by contradiction: otherwise one could choose an unbounded collision sequence with \(C/d\to0\).

## 6. The precise exceptional five-count frontier

For \(r=5\), \(P=2\), the small parts must have limits 1,1: there is a limit-1 part, and the small mass is exactly 2. The single long part has limit 3. Their actual lengths are as in the statement, with \(e\le j\). The q=1 singleton margin forces the sign of the least to be \(-\sigma_d\), so \(e\) is even; the unique q=2 complement pair must have sign \(-\sigma_d^2\), forcing \(j\) odd and \(j>e\). The exact localized equations are
\[
G_{d-1}-4G_d=G_{d-1+e}-G_{d-1+j},\qquad
4G_{2d-1}-6G_{2d}=G_{2d-2+e+j}.                                 \tag{8}
\]
By (3),(5) and the singleton margin,
\[
e=(f(1)+o(1))H,\qquad e+j-1=(f(2)+o(1))H,
\]
with \(f(1)=1/\log4,\ f(2)=1/\log(3/2)\). Thus \((j-e)/e\to\log4/\log(3/2)-2\), strictly between 1 and 2 (approximately 1.419), away from either resonance in the previous fixed-tail analysis. Bounded common mass was already excluded by that theorem. The new problem is to exclude (8) for growing sublinear common mass, or exploit the two separate equations arithmetically to improve its lower mass bound.

## Reproduction and scope

[Exact Python checker](../sims/check_prime_cluster_agent7.py): PASS 30 rational-log pair inequalities, 259,159 exact binomial-grid transfers, 700 literal weighted alpha-cluster derivative identities (including the midpoint) and 2,352 exact central comparisons. It imports the earlier literal beta/polynomial routines. [Lean scalar arithmetic](../sims/DesaiPrimeClusterAgent7.lean): five declarations kernel PASS in Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound); checks generic grid transfer, large-r mandatory mass, count parity, incompatible two signs, and the reciprocal-pair inequality. Prime number theorem, entropy bound, localization, weighted concentration and the full combinatorial argument are written mathematics, not an end-to-end Lean formalization.

The localization lemma also applies to nonpure bounded-count residual families with sublinear common mass; that extension is not yet exploited here. The pure result does not address growing \(r\), linear-size or larger common mass, or \(r=5\) with growing sublinear common mass. Author-level and independent review/priority pending.
