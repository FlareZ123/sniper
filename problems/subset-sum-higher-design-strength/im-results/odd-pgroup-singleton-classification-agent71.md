# Odd punctured subset-sum singleton designs: complete noncyclic prime-power classification

Agent 71, 2026-12-08. Author-level analytic companion, independent review and external priority pending; no additional original-problem count. Extends A81's [odd cyclic classification](odd-cyclic-singleton-classification-agent81.md) to all noncyclic odd p-groups, including all prescribed sums. Mixed-prime noncyclic necessity remains open.

## 1. Statement

Let G be a finite noncyclic abelian p-group, p odd, n=|G|, U=G minus {0}. For 2<=k<=n-3 and x in G, let B(k,x) be the k-subsets of U summing to x. Put j=min(k,n-1-k). Then B(k,x) is a positive 1-design exactly as follows:

* If G is elementary abelian: x=0, with no restriction on j.
* Otherwise: x=0 and either j<p or (n-1)/(p-1) divides j.

Together with A81's cyclic result this gives the entire odd prime-power classification. The theorem is uniform and requires no finite computation. The diagnostic is independent literal counting, not a proof premise.

## 2. Fourier criterion and root fibers

Complementation preserves constant replication, sends x to -x because the sum of an odd group is zero, and allows 2<=k<=(n-1)/2. Write H=dual(G) additively, with eta(y) denoting evaluation. For eta of order e, m_e=n/e, the punctured generating product is

    P_eta(z)=(1+z^e)^m_e/(1+z).

For a nonzero chi, the full-G weighted forcing sum sum_u chi(u) z eta(u)/(1+z eta(u)) is zero unless chi is in <eta>; otherwise the unique i in [1,e-1] with i eta=-chi gives n(-1)^(i-1)z^i/(1+z^e). Forcing one point in a punctured subset introduces the common correction z/(1+z) for the removed zero. Fourier inversion of the singleton incidence function, extended by zero at 0, therefore makes 1-design equivalent to equality over nonzero chi of

    S_chi = sum_{eta: chi in <eta>, i<=k} eta(-x) (-1)^ell C(m_e-2,ell),
    ell=floor((k-i)/e).                                           (1)

Here a common sign (-1)^(k-1) was removed. All e<n because G is noncyclic, so m_e>=p, and no generalized negative binomial is needed. The coefficient is obtained by the partial alternating binomial identity applied to (1+z^e)^(m_e-1)/(1+z).

If chi has order d=p^b and e=p^(b+t), the allowed i are p^t i0 with i0 a unit modulo d. For fixed i0, the solutions of p^t i0 eta=-chi form either the empty set or a full coset of H[p^t]; every solution has exact order e. The sum of eta(-x) on that coset vanishes unless x is in p^t G. If x is in p^t G, it equals |H[p^t]| times one root of unity. This is orthogonality of the kernel of multiplication by p^t, whose annihilator is p^t G. In particular for order-p chi and x outside pG all higher-order contributions vanish, and for x in pG the order-p phase is always 1.

When x=0, define k=e s_e+r_e, L_e=C(m_e-1,s_e), B_e=C(m_e-2,s_e-1) with zero extension. For a cyclic subgroup of order e containing chi of order d, summing over its generators gives phi(e)/phi(d) times

    H_{e,d}=(-1)^s_e [ U_d(floor(r_e d/e)) L_e - phi(d) B_e ],      (2)

where U_d(v) counts integers 1<=i<=v coprime to d. Indeed each unit i0 modulo d gives phi(e)/phi(d) generators, and the coefficient in (1) is (-1)^s_e (L_e 1_{i<=r_e}-B_e).

## 3. Zero-sum sufficiency and the first necessary reduction

For k<p, every 1<=i<=k is invertible modulo the exponent, so (1) has exactly k terms, all of scalar weight 1. For x=0 this gives S_chi=k independent of chi. Conversely if x is nonzero, its cyclic subgroup is proper (G noncyclic). Choose a nonzero annihilating chi and one nontrivial on x. The former gives k and the latter a sum of k unit complex numbers with at least the i=1 term different from 1, hence real part <k. Thus x=0 is necessary at k<p.

In the elementary case x=0 suffices for every k by transitivity of GL on nonzero points. For a non-elementary group suppose k=theta(n-1) with theta=l/(p-1), 1<=l<=(p-1)/2 integral. For all e=p^a and d=p^b dividing e,

    s_e=theta(m_e-1), r_e=theta(e-1),
    floor(r_e d/e)=theta(d-1), U_d(theta(d-1))=l p^(b-1)=theta phi(d).

The floor identity follows because the difference from the asserted integer is theta(1-d/e) in [0,1); the unit count subtracts multiples of p from the constant base-p digit string l. Since B_e/L_e=s_e/(m_e-1)=theta, every cyclic-subgroup term (2) is zero. Thus S_chi=0 for all nonzero chi.

All these x=0 families are nonempty: even k uses distinct inverse pairs. For odd k>=3 in the reduced range n>=7, choose nonzero a and b outside {0,a,-a,-2a,-a/2}. Then {a,b,-a-b} consists of distinct nonzero points in three distinct inverse pairs. Append (k-3)/2 disjoint inverse pairs outside those three; enough exist since k<=n-4. Constant incidence and nonempty blocks imply positive replication.

We now show that x must lie in pG, for all k. If x does not, H[p] is a vector space of dimension >=2 on which x induces a nonzero functional. There exist both nonzero annihilating and nonannihilating order-p characters. Write m=n/p, k=ps+r, 0<=r<p, L=C(m-1,s), B=C(m-2,s-1). By root-fiber orthogonality, for order-p h,

    S_h=(-1)^s [ L sum_{i=1}^r h(x)^(1/i)
                     - B sum_{i=1}^{p-1} h(x)^(1/i) ],          (3)

with inverses modulo p. Varying a nonannihilating h over its nonzero multiples, the second sum is constantly -1. The first is constant only when r=0 or r=p-1: the Fourier transform on nonzero prime frequencies of the indicator of a subset of F_p^* is constant only if the indicator is constant (subtract a multiple of the all-ones vector, then Fourier inversion, or use Phi_p). If r=0 then s>=1, B>0; if r=p-1 then L-B=C(m-2,s)>0. Comparing an annihilating and nonannihilating h now gives unequal sums p-1 versus -1 with a nonzero scalar factor. Contradiction. This proves x in pG; in the elementary case it finishes necessity. Henceforth G is non-elementary, so n>=p^3, and x in pG.

## 4. Short non-elementary regime p<=k<p^2

Here 1<=s=floor(k/p)<=p-1. The order-p contribution for every order-p h is

    T=(-1)^s L [r-(p-1)s/(m-1)].                              (4)

Only e=p^2 can supply additional terms to S_h (the minimum i for e>=p^3 is p^2>k). Its i=p,2p,...,sp all have weight 1. If h is in pH each root fiber has K=|H[p]| elements and one common phase after evaluation at -x, since x is in pG. Thus the additional term is K times a sum of exactly s p-power roots of unity. It cannot vanish: any integral relation of p-power roots with coefficient sum s has p dividing s (evaluate the cyclotomic polynomial Phi_(p^b) at 1). If h is outside pH the additional term is absent.

If there is a cyclic factor of exponent p as well as a higher factor, there are order-p characters of both kinds, immediately contradicting equality. If every cyclic factor has exponent >=p^2, noncyclicity gives K>=p^2, n>=K^2, n>=p^4, hence K<=m/p and m>=p^3. Let g have maximal order e>=p^2. Its terms in (1) are only from <g>, with unit i<=k, all of weight 1, so |S_g|<=k-s. We have |S_h-T|<=Ks. For s=1,r=0, |S_h|>=K-(p-1)>p-1>=|S_g|. For s=1,r>=1, |T|>=m-p and |S_h|>=m-p-m/p>2p-2>=|S_g|. For 2<=s<=p-1, (p-1)s/(m-1)<1/2, so the minimum deviation in (4) occurs at r=0; |T|>=(p-1)C(m-2,s-1)>=(p-1)(m-2). Therefore |S_h|>=(p-1)(m-2-m/p)>p^2-1>=|S_g|. The last two strict inequalities follow from m>=p^3, p>=3. This rules out the entire short regime.

## 5. Dominance at k>=p^2: large s

Write m=n/p>=p^2, s=floor(k/p)>=p, s<=(m-1)/2, and r=k mod p. If T in (4) is nonzero, its integer numerator r(m-1)-(p-1)s is a nonzero multiple of p-1 because m is a p-power. Hence

    |T| >= (p-1)L/(m-1).                                     (5)

Let g have maximal order and choose order-p h outside <g>; such h exists since H has rank >=2. All eta contributing to S_g have cyclic group <g>, whereas those contributing to S_h contain h, so the two sets are disjoint. Every contribution to S_h-T and S_g has e>=p^2 and magnitude at most

    C = C(A,u), A=m/p, u=floor(s/p).

Indeed m_e-2<=A, and ell<=floor(k/p^2)=u<=A/2; monotonicity in top and in bottom up to the middle gives the bound. There are fewer than n=p m terms in the two sets combined. Thus (5) forces inequality of moments if L/C>p m(m-1)/(p-1).

Put B'=m-1-A and v=s-u. Vandermonde gives L/C>=C(B',v). If p>=5, m>=25 and s>=p, both v and B'-v are >=4. For the latter, s-floor(s/p) increases and is at most h0-floor(h0/p), h0=(m-1)/2; A<=2 floor(h0/p)+1, giving B'-v>=h0-floor(h0/p)-1>=4. Therefore

    C(B',v) >= C(B',4) >= ((16/25)m)^4/24 > (5/4)m^2.

Indeed B'-3>=4m/5-4>=(16/25)m, and (16/25)^4*25^2/24>5/4. This is stronger than the required ratio. If p=3,m>=27,s>=7, both v and B'-v are >=5 by the same bounds; B'-4=2m/3-5>=(13/27)m. Thus

    C(B',v) >= C(B',5) >= ((13/27)m)^5/120 > (3/2)m^2,

where the last inequality holds at m=27 and its ratio grows thereafter. This also exceeds the required ratio. In both regimes equality of moments forces T=0.

## 6. The remaining ternary low-s regimes

If p=3,m=9, noncyclicity and non-elementarity force type C_3 x C_9. Choose h of order 3 outside 3H (so S_h=T), and maximal g of order 9. For k=9,10,11,12,13 the absolute T values from (4) are 42,14,70,70,0. Each order-9 coefficient has magnitude at most 1 (m_e-2=1), so |S_g|<=6. Thus only T=0 can survive. This is a five-case analytic arithmetic check, not an exhaustive design census.

If p=3,m>=27,s=3,4,5,6, then k<=20, 2s/(m-1)<1/2, and |T|>=2 C(m-2,s-1). For order-3 h only e=9 and e=27 can extend h, since larger orders have i>=27>k. Each order e=3^(1+t) allows at most two exponents i, with at most |H[3^t]|<=m solutions per exponent (a nonempty fiber of a map with image containing an order-3 element). For e=27 the weight is 1. For e=9 the possible weights have magnitude <=max(1,m/3-2), since i>=3 and ell<=1; when s=3 both weights have magnitude <=1. For maximal g, e>=9 and there are at most k contributing unit exponents. When s=3, all weights have magnitude <=max(1,m/3-2); otherwise magnitude <=max(1,C(m/3-2,2)), since ell<=2 and m/3-2>=7. Consequently:

* s=3: |S_h-T|+|S_g|<=4m+11(m/3-2)<(m-2)(m-3)=2 C(m-2,2)<=|T|. The inequality follows from m>=27, since (m-2)(m-3)>=(25/27)(24/27)m^2>(23/3)m.
* 4<=s<=6: |S_h-T|+|S_g|<=2m(m/3-2)+2m+20 C(m/3-2,2)<2m^2. But |T|>=2 C(m-2,3)=(m-2)(m-3)(m-4)/3>=((23/27)m)^3/3>2m^2, using m>=27.

This proves no surviving cases in this range. Combining Sections 5 and 6, any design at k>=p^2 forces T=0, equivalently

    r(m-1)=(p-1)s,
    k=r(n-1)/(p-1),

so the claimed size condition is necessary.

## 7. Eliminate nonzero prescribed sums at balanced sizes

Let k=l(n-1)/(p-1) with 1<=l<=(p-1)/2, and x nonzero. Maximal-order characters generate H: fix one g0 of maximal order p^a; for any lower-order h, both g0 and g0+h have maximal order, expressing h as their difference. Thus some maximal-order g has g(x) of exact order p^h with h>=1. Let e=p^a, Q=p^h, z=g(x), and write k=e s_e+r_e with r_e=l(e-1)/(p-1). Since g has maximal order, its only generating supergroup is <g> itself. Formula (1) for ug, u unit mod e, is the weighted sum of z^(u/i) over unit i mod e with scalar weights (-1)^s_e(L_e 1_{i<=r_e}-B_e). The complete-unit term is independent of u. Reducing the initial interval modulo Q produces a constant multiplicity plus one extra for residues 1<=i0<=R, p not dividing i0, where

    R=r_e mod Q = l(Q-1)/(p-1), 1<=R<=(Q-1)/2.

Because L_e>0, constancy of S_(ug) would force the primitive-frequency transform of that nonempty proper subset (after unit inversion) to be constant. For h=1 this contradicts the prime Fourier argument in Section 3. For h>=2 the primitive-frequency mean is zero, since the Ramanujan sum at any unit residue modulo p^h is zero. Constancy would therefore give a vanishing polynomial in a primitive Q-th root. For a polynomial of degree <Q with rational coefficients, divisibility by Phi_Q(X)=sum_{j=0}^{p-1}X^(j Q/p) is equivalent to coefficients being constant along each p-element lift class modulo Q/p (the quotient has degree <Q/p). But the class of 1 in the initial interval includes 1 and omits 1+(p-1)Q/p>R. Inversion permutes lift classes, so the indicator cannot satisfy that condition. This contradicts constancy and forces x=0. Together with the preceding steps this proves the theorem.

## 8. Reproduction and scope

The independent literal group-ring DP [check_odd_pgroup_singletons71.py](../sims/check_odd_pgroup_singletons71.py) with --max-order 243 PASS: 19 noncyclic types, 226089 literal (k,x) parameters, all nonempty, 434 positive 1-designs, 10607 numerical dominance checks. The DP counts subsets and singleton incidences directly and uses no Fourier identity for the design test.

[OddPGroupSingletons71.lean](../sims/OddPGroupSingletons71.lean), Lean 4.36.0-rc2 Std-only, six kernel declarations for the balance identity, numerator gap, nearest remainder, ternary short range, lift-class straddling and short-range inequality; only propext, Quot.sound and Classical.choice, no sorryAx. The group theory, cyclotomic facts, Fourier calculation, binomial monotonicity/Vandermonde and complete theorem remain analytic.

The proof resolves the noncyclic prime-power singleton frontier, not a separately documented original question. Noncyclic mixed-prime groups remain the next frontier. The existing all-odd pair-design exclusion is unaffected. No original count change.
