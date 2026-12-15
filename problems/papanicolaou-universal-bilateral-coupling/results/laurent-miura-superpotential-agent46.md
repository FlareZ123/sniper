# Arbitrary-frequency Miura Laurent potentials: three-mode classification and opposite-pair exclusion

Agent46, 2026-12-15. **Author-level complete companion theorems**, with strict local Lean algebra, finite census, and all 13 literal integer certificates. Analytic/combinatorial arguments remain mathematical prose; independent review and external novelty assessment are pending. This is not a new counted original problem.

## Statements

Let \(W(z)=c+\sum_{s\in S}a_sz^s\) be a finite Laurent polynomial over \(\mathbb C\), with distinct nonzero integer frequencies \(S\) and nonzero displayed amplitudes. Define \(\delta=z\,d/dz\) and the two Miura/Darboux potentials
\[
 V_\pm=\pm\delta W-W^2.
\]
Use the formal Riccati coefficients \(w_1=-V\), \(w_{j+1}=-\delta w_j-\sum_{a+b=j,\ a,b\ge1}w_aw_b\), \(H_j(V)=[w_j]_0\). A parameter is exceptional when the literal bilateral recurrence for the Fourier coefficients of \(V\) has a nonzero square-summable solution.

**Theorem A (complete three-mode superpotential classification).** If \(|S|\le3\), with the constant \(c\) arbitrary, every parameter in the sector \(0\le\arg k<\pi\) is exceptional for \(V_+\) or \(V_-\) if and only if \(c=0\) and \(S\) is one-sided (possibly empty). In that case every complex parameter is exceptional for both. In every other case, both potentials have a nonzero formal mean, and all sufficiently large positive imaginary parameters are nonexceptional.

For \(c=0\) and mixed \(S\), write \(D\) for the least positive **even** length of a zero-sum multiset of frequencies of \(W\). The first nonzero mean of either potential occurs at \(D-1\) or \(D+1\), and at \(D-1\) if the shortest even return is unique. For \(c\ne0\), some mean by \(H_7\) is nonzero.

**Theorem B (opposite-pair stratum).** For zero-constant \(W\) with at most four nonzero frequencies, if there is an opposite pair, some mean of \(V_\pm\) by \(H_7\) is nonzero. This covers the complete shortest-even-return-length-two stratum for four nonzero modes. No frequency magnitude or coefficient phase bound is imposed.

**Theorem C (general first-even-return identity).** For any finite zero-constant mixed Laurent \(W\) (no bound on the number of frequencies), with shortest even return \(D=2n\), all \(H_j(V_\pm)\) with \(j<D-1\) vanish, and
\[
 H_{D-1}(V_\pm)=(-1)^{n+1}C_{n-1}[W^D]_0 .
\]
In particular a unique shortest even return gives a nonzero mean, with exact first index. For a two-mode mixed superpotential this proves an exact delay family of full Miura potentials (five nonzero frequencies if their two magnitudes differ). Section 5 gives an additional fourth-moment obstruction and finite reduction for four-mode superpotentials.

The analytic implication is the earlier [Riccati/Floquet contraction argument](laurent-short-four-agent46.md), Section 1. It applies to any fixed finite Laurent potential including a constant: a first nonzero mean excludes every sufficiently large \(k=iK\). A bilateral square-summable solution has rapidly decaying Fourier coefficients by repeated division outside a finite interval, hence gives a smooth periodic solution, which the multiplier argument excludes. One-sided zero-constant potentials have square-summable solutions for all parameters by the earlier [trinomial classification](laurent-trinomial-agent46.md), which invokes the one-sided recurrence argument valid for arbitrarily many shifts. No convergence of the infinite Riccati series is assumed.

## 1. Darboux parity and first two even-return means

We use the exact formal Darboux equality reconstructed in [the independent review of Agent130](../im-results/long-return-strata-review-agent46.md). For completeness let \(r_+=k/2+w_+\), \(q=r_++W\). Then
\[
 \delta q=k^2/4-(r_+-W)q.
\]
With \(r_-=r_++\delta q/q\), one has \(p=r_--W=k^2/(4q)\), and \(\delta p+p^2+2Wp=pq=k^2/4\). Thus \(r_-\) is the corresponding formal Riccati solution for \(V_-\). The difference of their means is a total derivative, \([\delta\log(2q/k)]_0=0\) coefficientwise. Since replacing \(W\) by \(-W\) interchanges the potentials, \(H_j(V_+(W))\) is an even polynomial in the amplitudes of \(W\), for every \(j\). Independently, even-index \(H_j\) vanish for every potential: subtract the two shifted Riccati equations for \(r_\pm=\pm k/2+w(\pm k)\) for the *same* potential, so their sum is the negative logarithmic derivative of their difference.

A term with \(h\) factors of \(V\) and total derivative order \(d\) belongs to index \(2h-1+d\). Substituting \(V=\delta W-W^2\) gives amplitude degree at most \(2h\le j+1\), with Fourier frequency equal to the sum of the contributing \(W\)-frequencies. Thus only even zero-sum lengths at most \(j+1\) contribute to the mean. At \(j=D-1=2n-1\), degree \(D\) can arise only from the derivative-free Catalan term \(-C_{n-1}[V^n]_0\), with every factor equal to \(-W^2\). This proves Theorem C.

The next odd mean has a useful exact form. Write \(B_h=4^{h-2}(5/2)_{h-2}/(h-2)!\) for \(h\ge2\), with \(B_1=0\). The order-two derivative term of \(H_{2h+1}\) of potential degree \(h\) is \(B_h[V^{h-2}(\delta V)^2]_0\), as derived in [the trinomial proof](laurent-trinomial-agent46.md). Suppose there is no even return of length \(D+2\). The degree-\(D\) part of \(H_{D+1}\) has precisely two contributions: the derivative-free term of potential degree \(n+1\), with two linear factors \(\delta W\), and the derivative-two term of potential degree \(n\), with every factor quadratic. This gives
\[
 H_{D+1}=(-1)^n\left(C_n\binom{n+1}{2}+4B_n\right)[W^{D-2}(\delta W)^2]_0
 =(-1)^n\frac{C_n n(n+1)(2n+1)}6[W^{D-2}(\delta W)^2]_0 .
\]
The second expression uses \(B_n=C_n(n+1)n(n-1)/12\); it is valid also at \(n=1\) with the second contribution absent. The factor is nonzero.

## 2. Arbitrary-frequency three-mode proof when the constant vanishes

For at most three distinct nonzero mixed frequencies, the real span of all zero-sum vectors has dimension at most two. If the shortest even return is unique, its single multinomial in Theorem C is nonzero. Otherwise two adjacent shortest even returns \(u,v\) span the two-dimensional zero-sum space. They form a basis for the integer lattice with **even** coordinate sum in that space. Indeed a nonzero integer vector \(x=\alpha u+\beta v\) of even sum in the half-open fundamental parallelogram, \(0\le\alpha,\beta<1\), would produce a shorter positive even return if \(\alpha+\beta<1\), or its complement \(u+v-x\) would do so if \(\alpha+\beta>1\). Equality gives an interior point of the adjacent segment. Every possibility contradicts minimality or adjacency. Thus every even return has length divisible by \(D\). The case \(D=2\) cannot have multiple shortest returns with at most three distinct nonzero frequencies, since two distinct opposite pairs would need four frequencies. Consequently \(D\ge4\), and \(D+2\) is not divisible by \(D\). The next-mean formula applies.

Write the shortest even returns as \(m_t=m_0+th\), \(0\le t\le M\), for primitive integer direction \(h\) with zero frequency and coordinate sums. They form a consecutive interval of integers by nonnegativity. Put \(c_t=D!/\prod_i(m_t)_i!\) and \(P(X)=\sum_t c_tX^t\). The factorial-polynomial simple-root proof in the [trinomial manuscript](laurent-trinomial-agent46.md), Section 3, depends only on the line and endpoint inequalities, not on absence of odd shorter returns. In detail the positive and negative directions each have an endpoint coordinate less than its step, allowing one to extract \(t!\) and \((M-t)!\) via the factorial Pochhammer factorization. The other positive Pochhammer and reversed factors act on \((1+\rho X)^M\) by positive Euler multiplier limits and at least one such factor makes every root simple. There is at least one remaining factor because \(\|h\|_1\ge4\): positive mass one would identify two distinct frequencies. Thus \(P\) has only simple negative real roots.

Let \(Q_2(m)=\sum_i m_i s_i^2\), \(\tau=\prod_i a_i^{h_i}\ne0\). Ordered marking of two distinct occurrences in a zero-sum multiset shows that the coefficient of \([W^{D-2}(\delta W)^2]_0\) is its coefficient in \([W^D]_0\) multiplied by \(-Q_2(m)/(D(D-1))\). In the three-frequency case \(Q_2(h)\ne0\) by invertibility of the Vandermonde matrix of the three distinct frequencies (the first two moments of \(h\) are zero). So the two leading means are nonzero constants times
\[
 a^{m_0} P(\tau),\qquad
 a^{m_0}\{Q_2(m_0)P(\tau)+Q_2(h)\tau P'(\tau)\}.
\]
They cannot both vanish, by simplicity. This proves the zero-constant mixed part of Theorem A.

## 3. Nonzero constant and opposite-pair cases: finite exact proof

The first four odd Miura densities are
\[
\begin{aligned}
 H_1&=[W^2]_0,\\
 H_3&=-[(\delta W)^2+W^4]_0,\\
 H_5&=[(\delta^2W)^2+10W^2(\delta W)^2+2W^6]_0,\\
 H_7&=[-(\delta^3W)^2-14W^2(\delta^2W)^2+7(\delta W)^4
       -70W^4(\delta W)^2-5W^8]_0 .
\end{aligned}
\]
These follow by the Riccati recursion modulo total derivatives. The [Lean checker](../sims/LaurentMiura46.lean) independently reconstructs all seven differential polynomials \(w_1,\ldots,w_7\) in the free differential algebra on \(W,\delta W,\ldots,\delta^7W\), and checks literal identities \(D_j(w_j-\text{density}_j)=\delta P_j\) with explicit integer differential polynomials \(P_j\) and positive \(D_j\). Hence taking Laurent constant terms proves the displayed formulas exactly; even densities are zero.

### Nonzero constant, at most three nonzero modes

If there is no opposite pair, \(H_1=c^2\ne0\). Otherwise there is precisely one opposite pair. Write its coefficients as \(a,b\) at \(p,-p\) for \(p>0\). Vanishing of \(H_1\) forces \(ab=-c^2/2\). In the absence of a third mode, calculate
\[
 H_3=-p^2c^2+\tfrac72c^4 .
\]
If also \(H_3=0\), then \(c^2=2p^2/7\) and \(ab=-p^2/7\). The potential has zero constant and coefficients \((p-2c)a,(-p-2c)b,-a^2,-b^2\) at \(p,-p,2p,-2p\), respectively. Put \(A=(4c^2-p^2)ab\), \(B=(ab)^2\); \(H_3=0\) gives \(A=-B\). Directly using \(H_5=-2[V^3]_0+[(\delta V)^2]_0\) gives
\[
 H_5=12B(p^2+4c^2)-6p^2B=6B(p^2+8c^2)=138p^6/343\ne0 .
\]

If there is a third nonzero frequency \(q\), reflect if needed so \(q>0\), \(q\ne p\). Reflection and the Darboux equality preserve mean vanishing (at odd indices reflection of a potential has no sign effect). A monomial involving the third coefficient in one of \(H_1,H_3,H_5\) must have degree at most six in \(W\). If its third exponent is \(m>0\), the net multiplicity \(t>0\) of \(-p\) over \(p\) satisfies \(pt=qm\), \(t+m\le6\). Thus after dividing the frequency gcd the only exceptional ratios are \(q/p\) with \(p,q>0\), \(p+q\le6\), \(\gcd(p,q)=1\), \(p\ne q\). There are ten. Outside this list the previous three-mode-with-constant computation is unchanged through \(H_5\).

On each of the ten primitive supports normalize the coefficient \(a\) to one by \(z\mapsto\eta z\), with \(\eta^p=1/a\); the transformation preserves means and nonzero amplitudes. Frequency scaling by \(g\) is removed by \(W(z)=g\,U(z^g)\), for which \(V_\pm=g^2(\pm\delta U-U^2)(z^g)\) and \(H_j\) scales by \(g^{j+1}\). With \(a=1\), substitute \(b=-c^2/2\) and let \(d\) be the remaining third amplitude. The finite certificates below show that the remaining three means \(H_3,H_5,H_7\) cannot all vanish on \(cd\ne0\).

### Four nonzero modes, zero constant, opposite pairs

If only one opposite pair is present \(H_1\ne0\). Otherwise write \(W=az^p+bz^{-p}+cz^q+dz^{-q}\) with \(0<p<q\), all four coefficients nonzero. Put \(A=ab,B=cd\), so \(H_1=0\) implies \(B=-A\ne0\). For any balanced monomial whose counts at both opposite pairs are individually equal, the contribution is determined by \(A,B\). If all balanced monomials through degree six are of this type, then
\[
 H_3=12A^2-2(q^2-p^2)A .
\]
Vanishing gives \(A=(q^2-p^2)/6\). In \(H_5\) the \(W^6\) term vanishes by interchange of the two opposite pairs (odd total number of pairs and \(B=-A\)). The ordered-marking formula gives \([W^2(\delta W)^2]_0=2(p^2+q^2)A^2\). Finally \([(\delta^2W)^2]_0=-2(q^2-p^2)(p^2+q^2)A\). Thus \(H_5=8(p^2+q^2)A^2\ne0\).

For an unbalanced monomial, divide by the frequency gcd to obtain primitive \(P<Q\). Its two net counts have magnitudes \(tQ,tP\), for integer \(t>0\). Their sum \(t(P+Q)\) is at most six and has the same parity as the total number of factors, which is even by Darboux parity. If \(P+Q\) is odd, \(t\) must be even. Thus the only possible primitive pairs are \((1,2),(1,3),(1,5)\). On them normalize \(a=1\) and substitute \(b=-cd\). The same finite certificate procedure excludes all three.

### Exact certificates and verification boundary

The [Python generator](../sims/laurent_miura_agent46.py) uses the exact sparse recurrence in the four superpotential amplitude exponents, with initial polynomial \(w_1=W^2-\delta W\), so the Fourier frequency of each monomial is its dot product with the frequency tuple. It independently recomputes the means from the four density formulas: for a balanced multiset \(m\) of degree \(d\), divide its coefficient by its multinomial and multiply by 24. With \(Q_i=\sum m_s s^i\), the resulting values are

| Mean | d=2 | d=4 | d=6 | d=8 |
|---|---:|---:|---:|---:|
| H1 | 24 | 0 | 0 | 0 |
| H3 | 12 Q2 | -24 | 0 | 0 |
| H5 | 12 Q4 | -20 Q2 | 48 | 0 |
| H7 | 12 Q6 | -7(Q2²+2Q4) | 56 Q2 | -120 |

For \(d=2\) the opposite or zero pair gives the moment directly. For higher degrees, two ordered marked factors have average \(-Q_2/(d(d-1))\), or \((Q_2^2-Q_4)/(d(d-1))\) when both derivatives have order two. Four ordered distinct marked factors have average \((3Q_2^2-6Q_4)/(d(d-1)(d-2)(d-3))\) by Newton's identities. These are precisely the table entries.

After the indicated substitutions clear powers of two, strip nonzero common integer content and monomial factors (all remaining amplitudes are nonzero), and adjoin the polynomial \(cd\,u-1\). For all thirteen primitive cases the script produces explicit integer multiplier polynomials \(C_i\) and positive integer \(E\) with \(\sum_i C_i F_i=E\), where \(F_i\) are the normalized nonzero means and inverse equation. Exact direct multiplication checks every identity independently of the rational elimination search. A simultaneous nonzero complex solution would make its left side zero, impossible.

Reproduce from repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_miura_agent46.py --output /tmp/miura.json --lean /tmp/MiuraGenerated.lean
    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_miura_agent46.py --verify /tmp/miura.json
    lean --trust=0 --error=hasSorry -DwarningAsError=true /tmp/MiuraGenerated.lean

**All 13 literal identities, 13 independent coefficient reconstructions, two finite ratio censuses, seven symbolic differential identities, and four symbolic arithmetic lemmas passed local strict Lean**. Every declaration uses ordinary kernel reduction or checked arithmetic, with only the standard reported axioms; no native_decide, sorry, external numerical solver or unverified Groebner output enters this Lean certificate check. The packed exponents have base 64 and explicit no-carry tests; differential variables have base 16 and weight at most eight. Analytic reduction and simple-root argument are the proofs above, not end-to-end formalized.

For the converse of Theorem A, zero-constant one-sided \(W\) yields zero-constant one-sided \(V_\pm\), so both have the universal recurrence kernel by the established one-sided construction. This completes Theorems A and B.

## 4. Exact two-mode sharp-delay family

For \(W=a z^p+b z^{-q}\), \(p,q>0\), let \(p=gP,q=gQ\), \(\gcd(P,Q)=1\). A balanced multiset of \(W\) has counts \((tQ,tP)\). Its smallest positive even length is \(D=P+Q\) if \(P+Q\) is even and \(D=2(P+Q)\) otherwise. The shortest even multiset is unique, so Theorem C proves the exact first nonzero index \(D-1\) and its nonzero Catalan-binomial coefficient.

For \(p\ne q\), the full \(V_+\) has five distinct nonzero frequencies \(p,2p,-q,p-q,-2q\), all coefficients nonzero. If their counts are \(i,j,k,l,m\), balance means
\(P(i+2j+l)=Q(k+l+2m)\). Hence \(i+2j+l=tQ\), \(k+l+2m=tP\), and twice the return length equals \(t(P+Q)+i+k\). The shortest length is \(\ell=\lceil(P+Q)/2\rceil\): attain the lower bound with \(t=1\), choosing \(l=0\) and \(i=Q\bmod2,k=P\bmod2\). At most one parity remainder is needed when \(P+Q\) is odd; when both are odd, choose \(l=1\) and \(i=k=0\). Thus for opposite primitive parities the first nonzero mean is at \(4\ell-3\), while for both odd it is at \(2\ell-1\). This is a full five-frequency Miura family, distinct from Agent130's four-frequency *linear truncation* family. If \(p=q\) the constant of \(V_\pm\) already gives a nonzero \(H_1\).

## 5. Fourth-moment obstruction for general shortest even returns

The following new structural formula provides a route beyond three modes. Suppose \(D=2n\ge4\) is the least even return length of zero-constant \(W\), with no return at lengths \(D+2,D+4\). Set \(A_n=4^{n-2}(7/2)_{n-2}/(n-2)!\). The degree-\(D\) contribution at index \(D+3\) is
\[
 (-1)^{n-1}\frac{(2n+3)B_{n+1}}5
 \left[ W^{D-2}(\delta^2W)^2
       -\frac{(n-1)(10n-11)}{18}W^{D-4}(\delta W)^4\right]_0 .
\]
To verify, abbreviate \(B=\delta W,C=\delta^2 W\) in the calculation. The derivative-free contribution (potential degree \(n+2\), four linear factors) is \((-1)^{n-1}C_{n+1}\binom{n+2}{4}[W^{D-4}B^4]_0\). The derivative-two contribution (potential degree \(n+1\), two linear factors), modulo total derivatives, is
\[
 (-1)^{n-1}B_{n+1}[W^{D-2}C^2-\tfrac23 n(n-1)W^{D-4}B^4]_0 .
\]
Indeed its three original terms after extracting the common sign have coefficients \(1,4(n-1),4\binom{n-1}2\) on \(W^{D-2}C^2,W^{D-3}B^2C,W^{D-4}B^4\), and the middle term integrates by parts to \(-(D-3)/3\) times the last monomial. The derivative-four contribution (potential degree \(n\), all quadratic factors), using the earlier [fourth-derivative density](laurent-short-five-agent46.md), is
\[
 4(-1)^{n-1}A_n[W^{D-2}C^2+\tfrac{-5n^2+13n-3}{9}W^{D-4}B^4]_0 .
\]
For \(n=2,3\) the original four-first-derivative term is absent; the factor \((n-2)(n-3)\) in its expansion is zero, so the same expression applies. Combining with \(A_n=(n-1)B_{n+1}/10\), \(C_{n+1}\binom{n+2}4=(n-1)B_{n+1}/2\) proves the formula. All other potential degrees are too small; all other even \(W\)-degrees are absent by the return assumptions.

For a degree-\(D\) return multiset \(m\), after division by the common nonzero factor and by its multinomial, the moment coefficient (times \(D(D-1)\)) is
\[
 \frac{14n-25}{12(2n-3)} Q_2(m)^2+\frac{7-2n}{6(2n-3)}Q_4(m).
\]
The coefficient of \(Q_4\) never vanishes at integer \(n\ge2\). The symbolic arithmetic is checked in the Lean supplement. Suppose now \(W\) has four distinct nonzero frequencies, its shortest even returns are collinear, and \(D\ge6\). If the first two leading means vanish, the same factorial-polynomial argument forces \(Q_2(h)=0\), where \(h\) is the primitive direction. Vandermonde gives \(Q_3(h)\ne0\), and the characteristic polynomial gives \(Q_4(h)=(\sum_i s_i)Q_3(h)\ne0\), since a zero sum of all four frequencies would be an even return of length four. Consequently this fourth-moment mean has a nonzero simple-root derivative contribution. Together these three means exclude every such collinear gap case.

For any fixed even \(D\ge6\) and four-mode \(W\), a case not handled by these formulas has three independent return rows of lengths \(D,D,j\), \(j\in\{D,D+2,D+4\}\). Rank three among shortest rows is immediate. Otherwise choose adjacent shortest rows; the even-sum lattice argument in Section 2 works in their plane, so a return of either next even length cannot lie in that plane (neither is a multiple of \(D\)). Signed minors give finitely many primitive supports at each fixed \(D\), with no frequency-magnitude cutoff. At \(D=4\), the [length-four collinear equal-moment argument](laurent-short-four-agent46.md), Section 2, uses only absence of a length-two return, not absence of shorter odd returns; it applies unchanged. With the even-lattice gap argument the exceptional rows then have lengths \(4,4,4\) or \(4,4,6\). The finite D=4 reduction is now completed by [the even-four theorem](laurent-miura-even-four-agent46.md), with 226 exact certificates through H9. Completion at D≥6 is still open.

## 6. Scope and future work

The proof concerns the original bilateral recurrence for the explicitly constructed finite Laurent potentials \(V_\pm\), not the separate recurrence for \(W\). Their support may contain many more than three or four frequencies. The classification therefore extends the existing finite-mode results to a structurally different family of potentials, and the even-return invariant reduction is reusable. The original Gasymov-type converse for arbitrary finite Laurent potentials and the unrestricted four-mode superpotential case are not claimed solved. The shift-two Papanicolaou original retains its mathematical accepts and external-priority HOLD. No additional original problem is counted.
