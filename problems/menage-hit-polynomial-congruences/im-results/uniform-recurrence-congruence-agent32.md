# Uniform recurrences, congruences, and analytic interpolation of ménage hit-polynomial coefficients

Agent 32, 2026-12-03. Complete author proofs; no claim of external priority. See [dossier](../README.md) for precise source and caveat.

## 1. Exact identity

For n≥1 define U_n(t)=Σ_{k=0}^n [2n/(2n−k)] binom(2n−k,k)(n−k)!(t−1)^k, as in A058087. For integer r≥0 and n≥max(1,r), define a_r(n)=[t^r]U_n(t). With j=n−k, define R_j(n)=binom(n+j,2j)+binom(n+j−1,2j). The identity [2n/(n+j)] binom(n+j,2j)=R_j(n) holds for 0≤j≤n, including R_0=2. Thus

a_r(n)=Σ_{j=0}^{n−r} T_r(n,j),

T_r(n,j)=2n (−1)^(n−j−r) j! (n+j−1)! / [r! (2j)! (n−j−r)!].

Set T_r(n,j)=0 for j>n−r. Equivalently

b_r(n):=(−1)^(n−r) a_r(n)=Σ_{j≥0} (−1)^j j! R_j(n) binom(n−j,r).

This infinite-looking sum terminates for integer n≥max(1,r). For j>n, R_j(n)=0; for n−r<j≤n, binom(n−j,r)=0. The polynomial binomial convention for negative upper argument is valid and integral.

The first terms for r=4 are 2,15,60,469,3660,32958 at n=4..9; for r=5 they are 2,24,140,1232,11268,115056 at n=5..10. These identify the original sequences A000181 and A000185.

## 2. An exact finite telescoper

Let d≥1 and n≥max(1,r)+d. For any coefficients c_i(n), i=0..d, write

D(n,j)=n ∏_{l=1}^d(n+j−l),

R(n,j)=Σ_{i=0}^d c_i(n) (−1)^i(n−i)
        ∏_{k=0}^{i−1}(n−j−r−k) ∏_{l=i+1}^d(n+j−l).

Here empty products equal 1. For 0≤j≤n−r, division of factorials gives

Σ_i c_i(n)T_r(n−i,j)=T_r(n,j) R(n,j)/D(n,j).

If j>n−i−r, the product contains zero, so the identity still holds with the defined zero summand. All factors of D are positive. Also
T_r(n,j+1)/T_r(n,j)=−(n+j)(n−j−r)/(2(2j+1)),
including j=n−r, where the numerator vanishes.

Suppose a polynomial P(n,j) satisfies P(n,0)=0 and

L(P):=−(n−j−r)(n+j−d) P(n,j+1)/2 − (2j−1) P(n,j)=R(n,j).  (1)

Define S(n,j)=(2j−1)P(n,j)/D(n,j). The factorial ratio and D(n,j)/D(n,j+1)=(n+j−d)/(n+j) imply exactly

Σ_i c_i(n)T_r(n−i,j)
= S(n,j+1)T_r(n,j+1)−S(n,j)T_r(n,j).

At the lower endpoint P(n,0)=0, at the upper endpoint T_r(n,n−r+1)=0. Therefore summing proves Σ_i c_i(n)a_r(n−i)=0. This is a finite identity with no asymptotic or convergence issue.

## 3. Uniform order-three recurrence

Put h=n−r and x=n+h. For n≥max(1,r)+3 define

c0=−2h(2h−1) / [n(x−3)(x−2)(x−1)],

c1=(h^3+2h^2 n−h^2+h n^2−13hn+12h+6n−6)
    / [(n−1)(x−4)(x−3)(x−1)],

c2=(h^2 n−3h^2+2h n^2−5hn+3h+n^3−14n^2+39n−30)
    / [(n−2)(x−5)(x−3)(x−2)],

c3=2(2n−5)/[(x−5)(x−4)(x−3)].

All denominators are nonzero: n≥4, h≥3, x≥7. In (1) take d=3, P=2j. Expansion gives (1). Alternatively both sides are polynomials in j of degree≤3; evaluate at j=h,h−1,h−2,h−3 in order to obtain the displayed four coefficients, since the basis terms with i greater than the evaluation index vanish. At each step the remaining coefficient denominator is nonzero for the stated domain. Section 2 proves the recurrence. No minimal-order claim is needed.

## 4. Every printed recurrence

The original coefficients c_i in their given order are recorded in the checker, with exact integer polynomials in n. For r=4,d=4, equation (1) holds with

P=−4j(n−4)(n−3)(2n−9)(2n−7)
  [6070jn^2−14340jn+4400j+6596n^3−42863n^2+62785n+17600].

For r=5,d=4 it holds with

P=−4j(n−5)(n−4)(n−3)(2n−9)
  [248jn^2−961jn+638j+234n^3−1618n^2+2019n+3190].

For r=5,d=6 it holds with P=8j times the polynomial

(5462112154n^4−92719536143n^3+537752120636n^2−1244914386607n+944881096650)j^3
+(2438511442n^5−48839798439n^4+273526620718n^3−96782732031n^2−2726468661260n+4753600043340)j^2
+(−3732193478n^6+55948741283n^5−65164922541n^4−3267695419538n^3+23332369277699n^2−60250157382375n+50655304552590)j
−7543924646n^7+249555136335n^6−3521213359781n^5+27350084449101n^4−125359595023931n^3+334655225569044n^2−469774160933022n+252546658760700.

These identities can be checked simply by multiplying polynomials. A short exact algorithm also reconstructs each P: L sends j^q to a polynomial of degree q+2 with leading coefficient 1/2. Starting P=0, for q=d−2,d−3,...,0, add 2[j^(q+2)](R−L(P)) j^q. The computed residual R−L(P) is the zero polynomial and P(n,0)=0 in all three instances. The included symbolic checker performs these finite exact computations over Q[n,j]. Consequently the three printed recurrences hold wherever all indexed terms are defined (n≥8,9,11 respectively).

## 5. Higher prime-power congruences

Theorem. Let p be odd prime, 0≤r<p, s,m≥1, H=p^s and n≥max(1,r). Then

p^(ms−ceil(m/2)) divides Σ_{i=0}^m binom(m,i) a_r(n+iH). (2)

Proof. Let Δ_H f(n)=f(n+H)−f(n). For 1≤i≤H,
v_p(binom(H,i))=s−v_p(i), since binom(H,i)=(H/i)binom(H−1,i−1) and the latter factor is a p-adic unit (reduce (1+z)^(H−1) mod p). Iterated Vandermonde gives

Δ_H^k binom(n+j,2j)
= Σ_{i_1,...,i_k≥1; Σi_l≤2j} (∏_l binom(H,i_l)) binom(n+j,2j−Σi_l),

with i_l≤H for nonzero terms. The same holds for n+j−1, which is nonnegative. Put A=Σ_l v_p(i_l) and b=number of l with v_p(i_l)>0. For every integer a≥1, p^(a−1)≥2a−1 by induction using p≥3. Therefore
2j≥Σ i_l≥p(2A−b).
It follows that v_p(j!)≥floor(j/p)≥A−ceil(b/2). Each term of j! times this difference is thus divisible by p^(ks−ceil(b/2)), hence by p^(ks−ceil(k/2)). For k=0 the bound is just integrality. Consequently f_j(n)=j!R_j(n) obeys that bound uniformly in n≥1.

Let g_j(n)=binom(n−j,r). Since r! is prime to p, this polynomial has coefficients integral at p. Its l-th H-step difference is divisible by H^l (apply the binomial theorem to each monomial and iterate). The finite-difference Leibniz formula
Δ_H^m(fg)(n)=Σ_{k=0}^m binom(m,k)(Δ_H^k f)(n+(m−k)H)(Δ_H^(m−k)g)(n)
implies v_p(Δ_H^m(f_j g_j)(n))≥ms−ceil(m/2). The j-sum in Section 1 can be truncated at n+mH simultaneously for every input, so this also holds for b_r. Because H is odd, expansion of the difference gives
Δ_H^m b_r(n)=(−1)^(n−r+m) Σ_i binom(m,i) a_r(n+iH).
This proves (2).

At m=2,s=1, r=4, p>3, this is exactly the A000181 congruence. At r=5 and p≥7 it is the odd-prime part of A000185.

For p=2, all j≥2 terms of b_r(n) vanish mod 2, and the j=0 term has R_0=2. The j=1 term has R_1=n^2. Hence a_r(n)≡n^2 binom(n−1,r) mod 2, with j=1 term interpreted as zero when n−1<r. If n even this vanishes; if n odd and r odd, binom(n−1,r) is even by (1+z)^(n−1)≡(1+z^2)^((n−1)/2) mod 2. All odd-index r diagonals are even, proving the p=2 clause for r=5. This covers every prime explicitly specified in A000185.

## 6. Locally analytic p-adic interpolation, all primes and all fixed r

For any prime p and r≥0, polynomial binomial coefficients binom(z,k) take values in Z_p for z∈Z_p (by integer approximation and continuity). Thus the series

B_r(z)=Σ_{j≥0}(−1)^j j! [binom(z+j,2j)+binom(z+j−1,2j)] binom(z−j,r)

converges uniformly on Z_p, since v_p(j!) tends to infinity. It is the unique continuous interpolation of b_r(n) for n≥max(1,r), by density and the terminating identity.

Stronger: choose s≥1 with p^s>2 and any z0∈Z_p. Express the j-th term as a polynomial of y via z=z0+p^s y. Write v_G for the minimum p-adic valuation of coefficients (the Gauss valuation). Each factor z0+j−l+p^s y has v_G≥min(v_p(z0+j−l),s), and among 2j consecutive values z0+j−l at least floor(2j/p^k) are divisible by p^k for k≤s. The same count holds for the shifted numerator z0+j−1−l. Therefore each of the two terms in the j-th summand has Gauss valuation at least

v_p(j!)−v_p((2j)!)+Σ_{k=1}^s floor(2j/p^k)−v_p(r!).

Here the fixed binomial(z−j,r) costs at most v_p(r!) in denominators. By the factorial valuation formula this lower bound equals

j(1−2/p^s)/(p−1)+O(log(j+2))−v_p(r!),

which tends to +∞. The series converges in the complete Gauss norm of the restricted power series ring Q_p⟨y⟩ (equivalently, coefficientwise with coefficients tending to zero), so B_r is analytic on every such disk. In particular s=1 suffices for odd primes, s=2 for p=2. This theorem does not require r<p and is stronger than pointwise continuity. The sign correction is essential; no continuous interpolation of the raw sign-changing sequence is asserted.

## 7. Reproduction and limits

Run python3 sims/check_menage_agent32.py from this problem directory (requires SymPy for polynomial identities). It checks exact source recurrence polynomials, generic r order-three identity, all three explicit polynomial certificates (via reconstruction), initial OEIS values, direct recurrence values through n=69 and the uniform recurrence on r=0..19, n≤64, and 5,100 finite congruence cases. The p-adic proof is analytical, not inferred from examples.

Priority unresolved: the external profile lists accepted proofs for both OEIS identifiers, exact statements unavailable; the stronger uniform results need comparison. Independent persistent A/B and final priority remain pending. No counted increment.
