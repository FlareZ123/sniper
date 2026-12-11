# All-size singleton obstructions from a lower-prime annihilator and large primary mass

Agent 67, 2026-12-11, issue #4276. Author-level analytic companion, independent review and external priority pending; no new original-problem count.

**Theorem.** Let G be any finite abelian odd-order group, n=|G|, with primes p<q dividing n. Translate the deleted pair to 0,b. Suppose some nontrivial order-p character annihilates b (equivalently, rank(G/pG)>=2 or b in pG). Write P_s=|G_s| for primary orders. Either of the following two hypotheses suffices for nonconstant singleton incidence, for every target and every nontrivial size 2<=k<=n-4, without a positivity assumption:

* **I:** P_p>=p^2 and P_q>=q^2.
* **II:** p>=17, P_p>=p^3, n/q>=5q, and 4n>=p q^2. No lower bound on P_q beyond q.

In particular every group with two noncyclic primary components is excluded, as is every group with a noncyclic primary p and a larger prime q having P_q>=q^2 even if G_q is cyclic. Also, for p>=17 and P_p>=p^3, any larger q<=min(P_p/5,4P_p/p) suffices even when P_q=q. For cyclic G_p the same results hold when the direction is nonprimitive on it.

No balance, rank upper bound, density, split direction, or target restriction is imposed; only the stated lower-prime annihilator and primary masses. This goes beyond the balanced high-density theorem of [A70](balanced-scalar-agent70.md), blob f173e6dab77c74fb590739a8d07132494806f34b, in the lower-prime annihilator lane. The key is to choose the smaller prime, exclude its entire low-quotient band with a sharper root-cohort estimate, then use its scalar zero to force enough size at the other prime. At the larger prime a primitive centered resonance is itself ruled out by the first scalar congruence. There is no new finite group enumeration.

## 1. Setup and exact moment estimates

Write n=|G|. Translate the holes to 0,b, b!=0, and let t be the translated target. By complementation assume 2<=k<=(n-3)/2. Choose the primes p<q in I or II. If p=3, [A69's mixed-three theorem](mixed-three-singletons-agent69.md), blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7, excludes all sizes because the assumed annihilator rules out its rank-one primitive resonance. If p=5 and 3 does not divide n, [A70's fifth scalar-resonance exclusion](prime-scalar-exclusion-agent70.md), blob c935559f1bbb50422f8e0b073f5c6cc09dd69300, excludes all sizes because the assumed annihilator rules out its rank-one primitive resonance. Thus in the new part p>=5, q>=7, and either p>=7 or 3 divides n. In I,

    n>=p^2 q^2,  m=n/p>=p q^2,  m>=15p^2>=375.             (1)

For the last inequality, if p=5 then 3|n so m>=3p q^2. For p=7 use q>=11; for p=11 use q>=13; for p>=13 use q>=p+2. In II, p>=17, q>=19, m>=p^2 q>=19p^2, so the common lower bound m>=15p^2>=375 also holds. The [high-prime boundary theorem](high-prime-boundary-agent81.md), blob 0e4b2393d6c5cab450249c16b172f4718adfdee8, excludes k<=q, so assume k>p (the proof below even allows p<k<=q).

We use the exact signed forced-point moment of [A70's independent derivation](mixed-three-review-agent70.md), blob 67da628835251046095b9fe0263f351280207857, section 2. Dividing by its harmless common factor n, for nontrivial test character eta it is

    S(eta)=sum_(chi^i=eta^-1,1<=i<Q=ord chi)
       (-1)^(i-1) chi(-t) [z^(k-i)] (1+z^Q)^(n/Q-1) /
                                 ((1+z)(1+chi(b)z)).

Under uniformity S(eta)=c0+c1 eta(b), with real endpoint corrections. A maximal-order comparator gamma, of order E=exp(G), can be chosen with |S(eta)|<=2|S(gamma)| for every eta; this is precisely the phase-balanced comparator proved in the cited derivation. For D=k-i>=0 the summand modulus is at most

    C_Q(D)=min(Q,D+1) binom(n/Q-2,floor(D/Q))

when n/Q>=3; use D+1 when n/Q=1 and zero for D<0. Each character supports at most one i. For a test of prime order s, let L_eta be its order-s leading part, J a bound on the sum of all higher supporting orders, and K the sum of C_E(k-i) over unit i modulo E. Uniformity necessarily gives

    |L_eta|<=J+2K.                                         (2)

The same bounds apply to every conjugate eta^j, 1<=j<s.

At p the hypothesis gives a nontrivial order-p eta with eta(b)=1. For a general prime s where such an annihilator exists, use a test eta of order s annihilating b. This includes every noncyclic s-primary, by linear algebra in G/sG, even for nonsplit directions. Write

    m_s=n/s, l=floor(k/s), r=k mod s, a=r+1,
    B=binom(m_s-3,l-1), A=binom(m_s-3,l).

We use l>=1 below. The reduced bound implies l<=(m_s-1)/2. If eta(t)=1, the leading scalar has modulus B times the absolute value of

    F_s=(m_s-2)[a(a-1)/(2l)+(s-a)(s-a-1)/(2(m_s-l-1))]
         -s(s-1).                                        (3)

This is the squared alternating s-term geometric-polynomial coefficient sum, as in [A70's prime-layer lemma](prime-digit-lift-agent70.md), blob d4d17be58b842b130476435cfa8d94d09f88c99a. It follows directly by summing the two residue triangles with coefficients of (1-z+...+z^(s-1))^2(1+z^s)^(m_s-3). If nonzero its modulus is at least B/[l(m_s-l-1)]>B/m_s^2. When a=1, F_s<-2(s-1); when a=s it is nonzero by the odd parity of m_s-2-2l. Thus a scalar zero requires 2<=a<=s-1.

If tau=eta(t)!=1, the s-1 leading coefficients occupy distinct nonzero phase slots tau^(1/i), and the phase-zero coefficient is 0. For a coefficient vector v and primitive s-th root zeta, inverse discrete Fourier transform gives

    |v_i-v_j| <= (2/s) sum_(h=1)^(s-1) |sum_c v_c zeta^(hc)|.

Consequently some conjugate leading modulus is at least half the coefficient diameter, without a factor sqrt(s). At r<=s-2, the coefficient i=r+1 has magnitude sB (residue s-1 at quotient l-1). At r=s-1 all i have quotient l; consecutive coefficients differ by A+B, and the endpoints i=1,s-1 differ by (s-2)(A+B). In particular there is always a conjugate leading modulus >=B/4>B/m_s^2, and when A>=B the stronger lower bound sB/2 holds at every r. For r>=1 the i=1 coefficient has absolute value |r A-(s-r)B|.

## 2. Sharpened high-quotient prime classification, allowing least prime 3

For any prime s>=5 of a mixed odd group and any order-s eta annihilating b, uniformity forces eta(t)=1 and F_s=0 whenever either

    l>=14, m_s>=300, m_s>=5s; or
    l>=11, s>=7, m_s>=49s.                               (4)

Indeed every higher supporting order Q>=3s and E>=3s. Set m=m_s temporarily, U=binom(floor(m/3),floor(l/3)), R=m-3-floor(m/3), T=l-1-floor(l/3). The coefficient bound of section 1 is at most (D+1)U for Q>=3s: the row and lower index are no larger, and the reduced bound places the latter within the increasing half (including the odd middle plateau). The quotient-one convention is also bounded since U>=1. Thus

    J+2K <= (n-1)k U+k(k+1)U < n^2 U,
    B/U >= binom(R,T)                                    (5)

by Vandermonde's retained term. Both T and R-T are >=9 in the first case of (4), >=7 in the second: T follows from l's lower bound, and R-T >= (2/3)(m-l)-3 with m-l >=(m+1)/2. Also R-8>=m/2 in the first case and R-6>=m/2 in the second. Binomial unimodality now gives respectively

    B/U >= (m/2)^9/9! > m^6/25 >= m^2 n^2,
    B/U >= (m/2)^7/7! > s^2 m^4 = m^2 n^2.

The first strict base is 25*300^3>2^9*9!, the second 49^3*7>2^7*7!. Section 1 shows any nonzero leading scalar or nontrivial tau contradicts (2). This proves (4). In particular the higher-order gap is allowed to be 3s, not just 5s as in the older prime-layer theorem. This proves the annihilator case without a primitive-direction triangle lemma.

For use at q even without an annihilator, the same thresholds give the full prime-layer alternatives. If beta=eta(b)!=1, write tau=beta^T. The leading coefficient vector is A' P-B' W, with A'=binom(m-2,l), B'=binom(m-2,l-1), and the two prime triangles of [A70's primitive geometry](prime-scalar-exclusion-agent70.md), blob c935559f1bbb50422f8e0b073f5c6cc09dd69300, section 1. Its ratio A'/B'=(m-1-l)/l>=1. For s>=7 that lemma makes the vector constant only for r=s-1,T=(s-1)/2; for s=5 the 25-case geometry in [OrderFive70.lean](../sims/OrderFive70.lean), blob efa39c8ccdae348135cae78fccf72fdbfbb33ad2, gives the same conclusion. Otherwise two coefficients differ by at least B'/l (all differences are integer multiples thereof), so the inverse-DFT bound gives a conjugate modulus >=B'/(2l)>B/m^2. Equation (5) then contradicts (2). Thus a nontrivial beta requires r=s-1 and the centered phase. If rank(G/sG)>=2 a nontrivial annihilator of b would also force F_s=0, impossible at a=s by parity. If b lies in sG every test is an annihilator, forcing tau=1 and F_s=0. We have established, for odd mixed order including a 3-primary spectator, the alternatives

* rank one, b outside sG, s divides k+1, and centered midpoint target in sG; or
* b,t in sG and scalar F_s=0.

The first follows from r=s-1 and T=(s-1)/2 (translate back to the midpoint). This is A70's full classification with the new thresholds (4) and least prime 3 allowed.

## 3. Exclude every low quotient l<=13 at the smaller prime p

Return to m=n/p, l=floor(k/p), a=r+1, B=binom(m-3,l-1), A=binom(m-3,l), with m>=15p^2>=375 in both cases. Choose eta of order p annihilating b. We will prove contradiction for 1<=l<=13, regardless tau.

### A. The exact small-index cohort bounds, l=1,2

Let P=G_p, H the product of other primary factors, N=|H|. First treat I, where |P|>=p^2, |G_q|>=q^2,

    N<=m/p,  N>=q^2.

Every higher supporting order is Q=p^(b+1)h with b>=0, h prime to p, and the forced index is i=p^b h j, 1<=j<p. Here k<3p, so D=k-i<Q and every contributing coefficient has modulus <=k+1-i (no positive-degree numerator term).

For b=0,h>1, the p-character is unique for each i, and the other roots are exactly the order-h characters of H. For h divisible by q their total count over all h is <=N. For h not divisible by q the characters are trivial on G_q, so their total count is <=N/q^2. Write W(h)=sum_(j>=1)(k+1-hj)_+. This decreases in h and is <=(k+1)^2/(2h), by integration of a decreasing linear hinge. Therefore

    J_foreign <= N W(q)+(N/q^2)(k+1)^2/6.               (6)

For b>=1,h>1 the index is >=3p and contributes nothing; b>=2,h=1 likewise has i>=p^2>=5p. The only possible pure higher cohort is order p^2, at i=p j, j<=l. A root coset, if nonempty, has |P[p]| elements, which is <=|P|/p because existence requires exponent at least p^2. Hence

    J_pure <= (m/N)[p l(l-1)/2+l a]
            <= (m/q^2)[p l(l-1)/2+l a].                 (7)

Also E>=pq>k, so 2K<=k(k+1)<=(k+1)^2. After division by m, (6)-(7) use only N<=m/p and m>=p q^2.

**l=1.** Since k>p, a>=2. W(q)<=a-2 since q>=p+2 and 2q>k+1. Consequently

    (J+2K)/m <= (a-2)/p+a/q^2+7(p+a)^2/(6p q^2).       (8)

Here B=1,A=m-3. For nontrivial tau the i=1 coefficient is (a-1)(m-2)-p, positive; a conjugate has at least half this modulus. For tau=1 the scalar is >=(m-2)a(a-1)/2-p(p-1), which is at least the same half because m>=15p^2. Thus some leading signal divided by m is >=(a-1)/2-3/(2q^2). This strictly exceeds (8). Indeed the right side is convex in a, the left affine. At a=2 the right is <=2/49+7/30 and the left >=1/2-3/98; at a=p the right <1+17/21 and the left >=2-3/98. Both margins are strict. Equivalently, on clearing 6p q^2, the concave gap is

    G(a)=3p q^2(a-1)-9p-6q^2(a-2)-6pa-7(p+a)^2.

Its endpoint expansions at p=5+x,q=7+x+y have all positive coefficients; and (p-2)G(a)=(p-a)G(2)+(a-2)G(p)+7(p-a)(a-2)(p-2). These identities are checked in Lean. Therefore (2) fails.

**l=2,r=0.** Here W(q)<=p-1, the pure coefficient mass in (7) is p+2, and k+1=2p+1<2q. Equations (6)-(7) and comparator bound give

    (J+2K)/m < 1+1/7+2/15+4/5 < 12/5.

Both phase types give a leading signal >=p B/2, by the coefficient i=1 or the a=1 scalar bound. Since B=m-3, p>=5 and m>=375 this is >12m/5.

**l=2,r>=1.** Here W(q)<3p (at most two positive terms since k+1<=3p), the pure mass <=3p, and k+1<=3p. Thus

    (J+2K)/m < 3+(27/2)p/q^2 < 3+27/14 < 5.

For tau!=1, i=1 has modulus >=B[(m-4)/2-(p-1)]=B(m-2p-2)/2. Its conjugate signal is >=B(m-2p-2)/4. For tau=1, (3) is >=(m-2)/2-p(p-1), again greater than (m-2p-2)/4. Since B>=m/2 and m-2p-2>=m/2, the leading signal is >=m^2/16>5m. This completes the low-index cases in I.

**Case II, l=1,2.** The same root-cohort proof works with N<=m/p^2, N>=q, q-trivial character count <=N/q, and m>=p^2 q. At l=1 equation (8) becomes

    (J+2K)/m <= (a-2)/p^2+a/q+7(p+a)^2/(6p^2 q).

The same leading half-coefficient divided by m is >=(a-1)/2-3/(2p q). At a=2 the upper bound is <=(2+42/25)/19=92/475<1/5, using (p+2)/p<=6/5; the lower is >2/5. At a=p the upper is <1+1/17+14/57<2, and the lower >7. Convexity again proves strict gap throughout. At l=2, all r give W(q)<3p, pure mass <=3p, and k+1<=3p. Hence

    (J+2K)/m <3/p+3p/q+21/(2q)<3/17+3+21/38<4.

At r=0 the same leading pB/2 is >4m since p>=17, and at r>=1 the same m^2/16 is >4m. This completes II's low-index cases.

### B. The intermediate quotient band, 3<=l<=13

In the scalar case a>=2, (3) satisfies

    F_p >= (m-2)/13-p(p-1)>2(p-1).

The strict inequality follows from m>=15p^2 and 2p^2-13p+24>0 at p>=5 (shift p=5+x). For a=1 the negative scalar has magnitude >2(p-1). In the phase case A>=B since l<=13,m>=375, so section 1 gives a conjugate of magnitude >=pB/2. Thus in every case some leading signal is at least pB/2.

**l=3.** Split order 3p from all other higher orders. If 3 divides n, the number of supporting order-3p characters for each i=3j is at most N/q^2 (trivial on the q-primary), and its binomial factor is <=m/3 because k<4p. Summing the hinge W(3) as above,

    J_3p <= (m/(p q^2))*(k+1)^2/6*(m/3)
          <= (8/9)(p/q^2)m^2 < (8/63)m^2.

In II the q-trivial count is instead <=N/q<=m/(p^2 q), giving J_3p<=(8/(9q))m^2<8m^2/63 as well. If 3 does not divide n this term is zero. Every other higher order Q>=5p>k, so J_rest< n k<=4p^2m<=4m^2/15. The maximal comparator E>=pq>k gives 2K<=16p^2<=16m/15. Hence J+2K<m^2/2. But B=(m-3)(m-4)/2 gives pB/2>m^2 for p>=5,m>=375.

**l=4,5.** Use U,R,T from (5). Both T and R-T are >=2. Since R-1>=3m/5, B/U>=binom(R,2)>=m^2/6. Thus the leading signal/U is >=5m^2/12. The error/U is <= n k+k(k+1) <=6p^2(m+6)<(5/12)m^2 using m>=15p^2 and 24(m+6)<25m.

**6<=l<=13.** Both retained binomial indices are >=3, and R-2>=m/2. Hence B/U>=m^3/48. Leading signal/U >=5m^3/96>m^2. Error/U <=14p^2(m+14)<m^2 by 14(m+14)<15m. Contradiction.

All l<=13 are now excluded without any upper bound on p,q, rank or group order.

## 4. The first scalar zero forces an incompatible alternative at q

If uniformity held, section 3 gives floor(k/p)>=14. Section 2's first high-quotient lemma applies at p, so F_p=0. Its digit a is in [2,p-1]. From the first positive term of (3),

    l >= (m-2)/(p(p-1)),
    k >= p l >= (m-2)/(p-1) >= m/p=n/p^2.              (9)

The last inequality uses m>=2p. In I, n/p^2>=q^2. At q, m_q=n/q>=49q if p>=7, and m_q>=75q if p=5 because 3|n. If q>=11, (9) gives floor(k/q)>=q>=11. If q=7 then p=5 and 3|n; (9) improves to k>=3q^2, so the quotient is >=21. Thus section 2's second high-quotient classification applies. In II, n/p^2>=p q, giving floor(k/q)>=p>=17, and m_q>=P_p>=p^3>=300, m_q>=5q by hypothesis; the first classification applies. In both cases q is either a primitive centered resonance or a scalar zero.

For clarity, the following algebra reproduces and slightly broadens A70's scalar incompatibility proof (no balance assumption is needed here). Put u=k+1, a_s=(k mod s)+1, H_s=a_s(s-a_s). At any scalar zero s, clearing denominators of (3) yields

    0=(n-2s)[a_s(a_s-1)(n-u-(s-a_s))
             +(s-a_s)(s-a_s-1)(u-a_s)]
       -2s(s-1)(u-a_s)(n-u-(s-a_s))
     = n L_s+2s[a_s^2-s a_s+(s-1)u^2],
    L_s=(a_s^2-a_s)n+2a_s(u-a_s)
               +s[-a_s^2+s a_s-2a_s u+2a_s-su+u].

Since s divides n and u-a_s, it divides L_s. Odd n therefore divides a_s^2-s a_s+(s-1)u^2. In particular H_p=(p-1)u^2 mod n. If the q-primitive resonance held, q would divide u, and hence q would divide H_p=a_p(p-a_p). This is impossible since both factors are strictly between 0 and p<q. Thus q has a scalar zero too. Consequently n divides

    D=(q-1)H_p-(p-1)H_q.

Both positive terms are <p q^2/4<=n because p<q and H_s<=s^2/4. The final bound follows in I from n>=p^2q^2, and in II is a hypothesis. Hence D=0 and C=H_p/(p-1)=H_q/(q-1)>=1. Substituting a_s^2-s a_s=-(s-1)C in the displayed polynomial simplifies L_s to (s-1)[a_s(n-2u)-C(n-s-2)-s u]. The zero equation gives

    a_s(n-2u)=C(n-2)+s[u-C-2(u^2-C)/n].

Define A0=C(n-2)/(n-2u), B0=(u-A0)/n. Then a_s=A0+B0 s. Since n-2u>0,u>1 we have A0>C>=1. Also u-a_s=(1-s/n)(u-A0)>0 because the quotient is positive, so 0<B0<u/n<1. The equality H_s=(s-1)C becomes

    B0(1-B0)s^2+[A0(1-2B0)-C]s+C-A0^2=0.

This upward-opening quadratic has strictly negative constant term, so it cannot have two distinct positive roots p,q. Contradiction. The theorem follows by complementation.

## 5. Formal evidence and scope

[Lean 4.36.0-rc2](../sims/TwoNoncyclic67.lean) checks eighteen named arithmetic declarations, including the complete l=1 concave-gap endpoint expansions and interpolation, universal scalar margin, numerical and variable quotient margins, two high-quotient bases, exact scalar expansion and normalization, and the two-root factor identity. Seven numerical declarations axiom-free; the remainder use only standard propext, Classical.choice, Quot.sound (no sorryAx or compiler axiom). The group/character argument, real convexity, binomial monotonicity and remaining inequalities are proved in ordinary mathematics above, not claimed end-to-end formalized.

This is an all-size theorem including all directions when the smaller specified primary is noncyclic, and nonprimitive directions on a cyclic smaller primary. Both primary masses can be unbounded; the larger primary need not be noncyclic or even have repeated prime factors in II. It includes a cyclic 3-primary spectator. It does not settle groups lacking a qualifying pair of primes and lower-prime annihilator, pure primary groups, or the A22 centered elementary scalar in the coprime split-prime case. The A69/A70 boundary cases and A81 high-prime boundary are named author-level/partly independently reviewed dependencies. New result at author-proof level, independent review and scoped external priority pending. No original-problem count increment.
