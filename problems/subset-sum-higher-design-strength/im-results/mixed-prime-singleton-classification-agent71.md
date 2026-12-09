# Complete punctured singleton classification for noncyclic mixed-prime odd abelian groups

**Status.** Author-level theorem and analytic proof, Agent 71, 2026-12-08. Independent review and external novelty confirmation requested. This is a companion to the original punctured subset-sum design problem, not an increment to the verified original-problem count. Together with the [cyclic singleton theorem](odd-cyclic-singleton-classification-agent81.md) and [noncyclic odd prime-power theorem](odd-pgroup-singleton-classification-agent71.md), it closes the singleton classification for finite abelian groups of odd order at author-proof level.

## Theorem

Let G be a finite noncyclic abelian group of odd order n divisible by at least two distinct primes. Write p for its smallest prime divisor, and

    d = gcd { q-1 : q prime, q divides n }.

For x in G and 2 <= k <= n-3, let B(k,x) consist of all k-subsets of G\{0} whose sum is x. Let j=min(k,n-1-k). Then B(k,x) is a positive 1-design if and only if

    x=0 and [ j<p or (n-1)/d divides j ].

Here a positive 1-design means that every point of G\{0} lies in the same positive number of blocks. No computational assumption enters the proof. In particular there are no additional mixed-prime exceptions of either nonzero prescribed sum or unbalanced block size.

## 1. Fourier singleton criterion

Complementation in G\{0} takes (k,x) to (n-1-k,-x), because the sum of an odd-order group is zero. It preserves constant replication; for the nontrivial range and a nonempty family the common replication of either family is positive. We may assume 2<=k<=(n-1)/2.

Write H for the additive group of complex characters, and eta(y) for evaluation. For eta of order e, the punctured generating product is

    P_eta(z) = product_{a != 0}(1+z eta(a)) = (1+z^e)^(n/e)/(1+z).

For nonzero chi, character orthogonality gives

    sum_{a in G} chi(a) z eta(a)/(1+z eta(a))
      = n (-1)^(i-1) z^i/(1+z^e),

if chi belongs to <eta>, where i is the unique integer 1<=i<e with i eta=-chi; otherwise the sum is zero. Removing a=0 subtracts z/(1+z), independent of chi. Forcing a singleton in the generating product, extracting the prescribed group sum by Fourier inversion, and then extracting the coefficient of z^k therefore show that the nonzero Fourier coefficients of the replication function differ from the following moments only by a common additive term and a common sign:

    S_chi = sum_{eta : chi in <eta>, i<=k} eta(-x) (-1)^ell binom(n/e-2,ell),
    ell = floor((k-i)/e).                                                   (1)

Indeed the relevant product after forcing is (1+z^e)^(n/e-1)/(1+z), and the alternating partial binomial sum is (-1)^ell binom(n/e-2,ell), with the removed overall sign (-1)^(k-1). The group is noncyclic, so every e is a proper divisor of n and n/e>=p>=3. Thus there are no negative binomial upper indices. Extend binomial coefficients by zero outside their usual range.

The replication function extended to be zero at 0 is constant on nonzero points exactly when its Fourier coefficients at all nontrivial characters are equal: this follows from Fourier inversion and sum_{chi!=0}chi(a)=-1 for a!=0. Consequently a 1-design must have S_chi constant over all nonzero chi, and conversely this condition implies constant replication.

For e fixed write k=e s_e+r_e, 0<=r_e<e, m_e=n/e, and

    L_e=binom(m_e-1,s_e), B_e=binom(m_e-2,s_e-1).

The scalar weight in (1), including zero for i>k, can equivalently be written

    (-1)^s_e ( L_e 1_{i<=r_e} - B_e ).                                      (2)

For a prime q dividing n put m=n/q, k=q s+r, L=binom(m-1,s). The contribution of the order-q generators to S_h for h of order q is, when x in qG,

    T_q=(-1)^s L [ r-(q-1)s/(m-1) ].                                       (3)

If T_q is nonzero, its magnitude is at least 2L/(m-1): the integer r(m-1)-(q-1)s is then nonzero and even.

## 2. Two character-variation devices

Write H=H_q x H_{q'}, its q-primary and prime-to-q parts. Define

    A_t = sum_{eta' in H_{q'} of exact order t} eta'(-x),
    b = |H_{q'}|.

Then A_1=1, and sum_{t>1}|A_t|<=b-1. Every such t divides the exponent of H_{q'}, and t>1 implies t>=p.

**Prime variation.** Suppose x is not in qG. There exists an order-q character h with h(x) a primitive q-th root zeta. For an eta of order q^a t, (q,t)=1, containing h, write i=q^(a-1)t v, with 1<=v<q and q not dividing v. For a>=2 the q-primary root equation is a coset of the kernel of multiplication by q^(a-1), every solution having order q^a. Its evaluation sum is zero since x is not in qG (and hence not in q^(a-1)G). This cancellation applies separately at each v,t, including the scalar weight. For a=1 the q-primary solution is unique. Thus, writing s_t=floor(k/(qt)), R_t=floor((k mod qt)/t), L_t=binom(m/t-1,s_t), B_t=binom(m/t-2,s_t-1), we get, for every u in (Z/q)^*,

    S_{u h} = sum_t A_t (-1)^s_t
       [ L_t sum_{1<=v<=R_t} zeta^(u/(tv)) - B_t sum_{1<=v<q} zeta^(u/(tv)) ].   (4)

Inverses in the exponent are modulo q. The second sum is always -1. The first is a Fourier transform of an interval indicator on the nonzero residues, permuted by multiplication and inversion. For a function on these residues, constancy of its Fourier transform over the nonzero frequencies is equivalent to constancy of its coefficient vector: subtract the common multiple of the all-ones vector (transform -1), and use invertibility of the full Fourier transform, with coefficient zero at residue 0. It follows that if S_{u h} is constant and

    L > sum_{t>1}|A_t| L_t,                                                  (5)

then r is 0 or q-1. Otherwise two residues where the leading indicator differs give a coefficient difference of magnitude L, whereas the other terms can change it by at most the right hand side. This uses a difference of two entries of each indicator, whose absolute difference is at most 1, not 2. Averaging (4) over the q-1 units sends every individual nonzero phase to -1/(q-1). For r=0 or q-1 the magnitude of the averaged leading term is, respectively, binom(m-2,s-1) or binom(m-2,s), so is at least

    B = binom(m-2,s-1) = L s/(m-1)                                         (6)

when s>=1 and s<=(m-1)/2. If every scalar coefficient of a higher order is bounded by C in magnitude, the absolute value of all averaged higher terms is at most (b-1)C. Indeed for each t there are q-1 terms averaged with factor -1/(q-1).

**Maximal primary variation.** Suppose q^a=e is the exponent of H_q, h is an order-e character in H_q, and h(x) has order D=q^c>1. For eta containing h, the q-primary order is exactly e, and the total order is et with t prime to q. Write i=t v with v a unit modulo e. The unique q-primary root and the arbitrary order-t prime-to-q component give the analogue of (4), with units v modulo e instead of q. We shall use it when theta=k/(n-1) satisfies theta(w-1) integral for every divisor w of n. Then

    s_t=theta(n/(et)-1), r_t=theta(et-1),
    floor(r_t/t)=theta(e-1)=R,

since r_t/t=theta(e-1)+theta(1-1/t), with the second term in [0,1). Thus the interval in every summand is the *same* interval I of units v modulo e with 1<=v<=R. Put zeta=h(x),

    J(u)=sum_{v in I} zeta^(u/v),

where inverses are modulo e (then reduced modulo D). The full-unit part of (2) is independent of u, since multiplication by a unit permutes the units. We obtain

    S_{u h} = constant + sum_t A_t (-1)^s_t L_t J(u/t).                       (7)

If J is nonconstant and L_1>sum_{t>1}|A_t|L_t, this function cannot be constant. In fact choose units u,v maximizing M=|J(u)-J(v)|>0; every shifted pair has difference at most M, so constancy would give L_1 M <= M sum_{t>1}|A_t|L_t. This oscillation-norm argument does not require the individual higher-order transforms to be nonzero.

To see J is nonconstant, note that theta(e-1)=D theta(e/D-1)+theta(D-1), and both quantities on the right use integer factors of theta. Hence reduction of the initial interval to unit residues modulo D gives a constant multiplicity plus one extra for residues 1<=v<=R_D=theta(D-1) that are units. We have 1<=R_D< D-1, and R_D<=(D-1)/2. Full-unit transforms are constant. If c=1, the extra indicator has a nonconstant Fourier transform on the nonzero frequencies by the prime variation argument. If c>=2, the primitive-frequency average of every unit phase is zero, by the geometric series on lifts modulo D/q. Constancy of the extra transform would therefore imply its vanishing at a primitive D-th root. Its integer indicator polynomial (after inversion of unit residues) would be divisible by Phi_D(X)=1+X^(D/q)+...+X^((q-1)D/q). Because its degree is <D, this would make its coefficients constant on every lift class modulo D/q. But before inversion the class of 1 contains 1 in the interval and 1+(q-1)D/q outside it; inversion permutes unit lift classes. Contradiction. This proves nonconstancy.

## 3. A binomial dominance toolkit

For odd m>=p^2 and 1<=s<=(m-1)/2 write

    A=floor(m/p), u=floor(s/p), B0=m-1-A, v=s-u,
    L=binom(m-1,s), C=binom(A,u).

Vandermonde gives L/C>=binom(B0,v). Also u<=A/2, and if an order e is at least qp when m=n/q and s=floor(k/q), its scalar weights in (1) have absolute value <=C: n/e-2<=A, ell<=u, and the binomial coefficients are increasing to the middle. For the variation coefficients L_t with t>=p the same bound holds because m/t-1<=A and floor(k/(qt))<=u. These bounds also hold with q replaced by any primary exponent e0 and m=n/e0.

Set h0=(m-1)/2. The increasing function s-floor(s/p) gives

    B0-v >= h0-floor(h0/p)-1.                                                (8)

Indeed A=floor((2h0+1)/p)<=2 floor(h0/p)+1. Thus the following estimates are immediate from Vandermonde and central binomial monotonicity.

(a) If s>=floor(m/p), then v>=p-1>=2 and B0-v>=2. Since B0>=2m/3-1,

    L/C >= binom(B0,2) >= (2m/3-1)(2m/3-2)/2 > m                            (9)

for m>=9. The last difference is 2m(m-9)/9+1>0.

(b) If p>=5 and s>=p, both v and B0-v are >=4. For m>=p^2, B0-3>=4m/5-4>=3m/5, so

    L/C >= binom(B0,4) >= (3m/5)^4/24 > m^2 > 2(p-1)m.                      (10)

Here m>=25 implies (3/5)^4 m^2/24>1 and m>2(p-1). If moreover m>=p(p+2), then B0-3>=2m/3 and

    L/C >= (2m/3)^4/24 = 2m^4/243 > p m^2,                                  (11)

since m>=p^2 and p^3>=125>243/2.

(c) If p=3, m>=33, and s>=7, then v,B0-v>=5 and B0-4>=2m/3-5>=m/2. Hence

    L/C >= binom(B0,5) >= m^5/3840 > 3m^2.                                  (12)

For this last strict inequality m^3>=33^3>11520.

## 4. Necessity at the smallest prime: exclude all short sizes p<=k<p^2

Let p be the smallest prime divisor, m=n/p, H_p of order pa and H_{p'} of order b. Then m=ab>=p(p+2), since n is noncyclic and has another prime divisor. Its exponent E is at least p(p+2)>p^2. Fix a character g of maximal order E; any eta containing it is a generator of its cyclic subgroup. In the short-size range all its scalar weights are 1 for i<=k, and hence |S_g|<=k-floor(k/p)=k-s.

If k<p, all integers 1,...,k are units modulo n; (1) is a sum of k phases with unique roots and scalar weight 1. If x=0 every moment equals k. If x!=0, noncyclicity ensures <x> is proper, so a nonzero character annihilating x gives S=k. Another character not annihilating x has at least its i=1 phase unequal to 1, so Re S<k. Thus x=0 is necessary at these sizes.

Suppose p<=k<p^2, write k=ps+r with 1<=s<=p-1. For any h of order p, all higher orders have form p^2 or p q for a prime q>p with q<=k, as i is a positive multiple of e/p; a composite e/p>=p^2 is impossible. Each scalar weight is 1. If p^2 occurs in the exponent of H_p, let K=|H_p[p]|<=a, otherwise put K=0. Summing roots of order p^2 contributes at most sK; summing prime-to-p components of order q contributes at most floor(k/q)|A_q|. Thus

    |S_h - (order-p contribution)| <= sK+sum_{q>p, q<=k} floor(k/q)|A_q|
        <= s(a+b-1) <= sm.                                                 (13)

### 4.1. x in pG

The order-p contribution is T_p of (3). For s>=3 (then p>=5), the numerator |r(m-1)-(p-1)s| is >=p-1: at r=0 this is immediate, and at r>=1 it is >=m-1-(p-1)^2>=4p-2. Therefore

    |T_p| >= ((p-1)/s) binom(m-2,s-1) >= binom(m-2,2) > (p-1)m+p^2.

For the last inequality, m>=7p and m>=35 give binom(m-2,2)> (9m/10)^2/2, whereas (p-1)m+p^2 <= m^2/7 + m^2/49. By (13) this exceeds all higher errors plus |S_g|.

For s=2, 2(p-1)/(m-1)<1/2, so the closest integer remainder is 0 and |T_p| >= (p-1)(m-2). If p>=5, this is >2m+3p-1 (m>=7p). If p=3, every q>p that can occur has floor(k/q)<=1, and the error in (13) is at most 2K+b-1<=m: if a=1 then K=0; if a>=3, b>=5 and 2a+b-1<=ab. Therefore |T_p|>=2(m-2)>m+8>=error+|S_g|. All these cases contradict equality of moments.

For s=1, T_p=(p-1)-r(m-1). If r>=2, |T_p|>=2m-p-1>m+2p-1. If r=1, k=p+1, no odd prime q lies between p and k, so the error is <=K<=a<=m/(p+2). Then |T_p|=m-p>m/(p+2)+p+1, since m>=p(p+2). These also contradict equality. The case r=0, k=p, is handled below together with the other prescribed-sum case.

### 4.2. x not in pG

Apply prime variation (4). In this short range every higher L_t=1 and t is a prime q>p with q<=k if its interval is nonempty; terms with t>k have R_t=0 and B_t=0. If s>=2, L>=binom(m-1,2)>b-1, so (5) forces r=0 or p-1. The averaged leading magnitude is at least binom(m-2,s-1). For s>=3 it is >=binom(m-2,2)>m+p^2, while all averaged higher terms have magnitude <=b-1 and |S_g|<=k. For s=2,r=p-1 the averaged leading magnitude is binom(m-2,2), again >m+k because m>=15, k<p^2<=m, and binom(m-2,2)>2m. For s=2,r=0, k=2p, every relevant q>p has floor(k/q)=1, so the averaged error is <=(b-1)/(p-1). Now

    m-2 > (m-1)/(p-1) + (2p-2)                                             (14)

for m>=p(p+2), p>=3 (the difference increases with m, and substitution of m=p(p+2) gives (p^3-2p^2-2p+1)/(p-1)>0). Since |S_g|<=2p-2, contradiction.

For s=1, L=m-1>=b-1. A failure of strict dominance in (5) for the nonconstant interval terms requires a=1 and the sum of the absolute A_q over relevant primes to be b-1. Equality in the bound by the numbers of characters forces every nonzero character of H_{p'} to have prime order in that set, hence H_{p'} is elementary abelian at a single prime q. Equality in the absolute sum of all nonzero q-primary evaluations forces x in qG: this sum is b-1 if x in qG and -1 otherwise, and b>=5. In this case only q contributes, and q<=k<2p. Its interval has length 1; the normalized coefficient-vector equation for a proper nonempty leading interval would require 1_{I_r}=1_{q I_1} (equivalently after inversion), forcing r=1. But r=1 gives k=p+1, too small for q. Consequently even in the equality case no interior r can survive. For r=p-1, the leading averaged magnitude is m-2; the other averaged contribution is <=(b-1)/(p-1) and |S_g|<=2p-2. Inequality (14) excludes it.

### 4.3. k=p, both prescribed-sum cases

Choose any prime q>p and order-q character h. In (1), every term has coefficient 1 because all containing orders are >k. For i=1,...,p-1 the root is unique, and for i=p the roots form a coset with |H_p[p]| members. Their sum vanishes if x not in pG; otherwise all their evaluations agree. Thus as h runs over its unit multiples the transform has a coefficient vector supported on the inverses of 1,...,p (modulo q), all weights 1 except the last weight |H_p[p]| or 0. This is nonzero with proper support since p<=q-2. If x not in qG choose h with primitive evaluation and apply prime variation: the transform is nonconstant. So equality of moments forces x in qG. Then the order-q moment equals p-1+|H_p[p]| if x in pG, exceeding |S_g|<=p-1. If x not in pG it equals p-1, whereas a primitive-evaluating order-p character has moment -1 (only i=1,...,p-1 contribute, with scalar 1). Contradiction. This finishes the short-size exclusion.

## 5. Necessity at the smallest prime: k>=p^2

We now have s=floor(k/p)>=p. First use the regimes covered by (11) or (12). The total magnitude of all higher terms in S_h and all terms in S_g is <=2n C. In fact E>=p^2, and every higher order containing h is >=p^2, so the coefficient bound of Section 3 applies; each character contributes at most once to each moment. If x in pG and T_p!=0, then |T_p|>=2L/(m-1)>2nC by L/C>p m^2. Equality is impossible. If x not in pG, (5) holds because L/C>m>=b. It forces r=0 or p-1, where the average leading magnitude is >=Ls/(m-1). Since s>=p, this exceeds (p+1)m C >= (b-1)C+nC, excluding equality after averaging. Thus x in pG and T_p=0 in these regimes.

It remains to justify the ternary cases not covered by (12).

* For m in {15,21,25}, the corresponding groups are, up to isomorphism, C3 x C3 x C5, C3 x C3 x C7, C3 x C5 x C5. This follows from noncyclicity and the prime factorizations of n=45,63,75. The possible higher orders containing h are respectively 15,21,15. The numbers of such characters are 8,12,48, and the numbers of generators of <g> are 8,12,8. The scalar absolute bounds are 1,1,3, respectively (n/e=3,3,5). So the combined error is at most M=16,24,168, respectively. If x in 3G, any nonzero T_3 has magnitude at least 2 binom(m-1,3)/(m-1)>M, by s>=3. If x not in 3G, the variation bound holds since sum |A_t|L_t <=2M < binom(m-1,3)<=L (use L_t=binom(m/t-2,s_t)+binom(m/t-2,s_t-1), each bounded by the same scalar binomial maximum). At the resulting endpoint, the averaged leading magnitude is >=binom(m-2,2)>M. Contradiction in each case.
* Otherwise m>=33: indeed odd m>=15 with all prime factors >=3, m composite by noncyclicity, and the only odd composite m in [15,32] are 15,21,25,27, the last giving pure prime-power n. For s=3, k<=11, every higher order containing h has e>=9 and i>=e/3>=3, so ell=0. Likewise E>=15>k. If x in 3G, |T_3|>=2 binom(m-2,2)>3m+11, bounding combined higher errors (the leading rational remainder weight 2s/(m-1)<1/2). If x not in 3G, L_t=1 for all higher surviving terms, (5) forces an endpoint, and the averaged leading magnitude >=binom(m-2,2)>m+11.
* For m>=33, 4<=s<=6 and k<=20, higher orders containing h have e>=9,i>=e/3 and ell<=1, hence scalar magnitude <=m/3. The maximal-order g has E>=15, scalar magnitude <=m/5, and at most 20 terms. If x in 3G, 2s/(m-1)<1/2 and |T_3|>=2 binom(m-2,3)>m^2+4m, the combined error bound. If x not in 3G, only higher e=3t with t>=5 prime to 3 survive, so L_t and scalar weights are <=m/5. Since L>=binom(m-1,4)>m^2/5, (5) forces an endpoint. Its averaged leading magnitude is >=binom(m-2,3)>m^2/5+4m. All displayed numerical inequalities follow at m=33 and thereafter by comparing the positive polynomial factors divided by m or m^2 (each (m-j)/m increases with m).

We have therefore proved for every mixed-prime noncyclic odd group and every k>=p that equality of moments entails x in pG and T_p=0. With k>=p^2, solving r(m-1)=(p-1)s yields

    theta = k/(n-1) = r/(p-1),    1<=r<=(p-1)/2.                            (15)

The lower bound follows from k>0. This is the essential rational grid.

## 6. Every prime obeys the grid

Fix any prime q dividing n, and now set m=n/q, s=floor(k/q), r_q=k mod q. Noncyclicity and mixed prime divisors imply m>=p^2: removing one prime from the order still leaves at least two prime factors counted with multiplicity. From theta>=1/(p-1) we have k/q=theta(m-1/q)>=m/p, so s>=floor(m/p). Consequently (9) holds.

Suppose x not in qG. The prime variation inequality (5) follows from L/C>m, since all higher L_t<=C and sum |A_t|<=b-1<=m-1. It would force r_q=0 or q-1. But (15) implies (p-1)k congruent to -r modulo q, with 1<=r<=(p-1)/2. Since q>=p, neither r nor p-1-r is divisible by q. Thus r_q is strictly between 0 and q-1. Contradiction. We have x in qG for every q.

Next suppose theta(q-1) is not integral. Since theta(n-1) is integral and n=qm, theta(m-1) cannot be integral: theta(n-1)=q theta(m-1)+theta(q-1). By (15) the nonzero difference theta(m-1)-s has magnitude at least 1/(p-1). Formula (3) gives

    |T_q| = L (n-1)/(m-1) |theta(m-1)-s| > q L/(p-1).

For p=3 the hypothesis is impossible already, since theta=1/2 and q odd. For p>=5, (10) holds (s>=floor(m/p)>=p), so |T_q|>2qm C=2nC. Every higher order containing an order-q character is >=qp; the maximal order E is also >=qp because a different prime divides n. Section 3 bounds the two sets of contributions together by 2nC. This contradicts constant moments. Thus theta(q-1) is integral for every q dividing n, and hence theta(w-1) integral for every divisor w of n, using theta(ab-1)=a theta(b-1)+theta(a-1). By Bezout this grid condition is equivalent to d theta integral, i.e. (n-1)/d divides k (each q is 1 mod d, so d divides n-1).

## 7. Eliminate all remaining nonzero prescribed sums

Assume x!=0, and choose a prime q whose primary component of x is nonzero. Let e=q^a be the exponent of H_q. The order-e characters of H_q generate H_q: fix one such character g0, and if h has lower order, g0+h still has order e, so h is a difference of two maximal-order characters. Thus some order-e character h has h(x)!=1. Its evaluation has order D=q^c>1. We can apply the maximal primary variation device (7), with the grid now known for every divisor.

Set m=n/e. We claim m>=p^2. If H_q is noncyclic, |H_q|/e>=q and the nontrivial prime-to-q part has order at least p. If H_q is cyclic, noncyclicity must come from another primary part, whose order is at least p^2. This proves the claim. Put s=theta(m-1), which is integral, satisfies s<=(m-1)/2, and s>=(m-1)/(p-1)>=m/p. For every t>1 from the other primary part, s_t=theta(m/t-1)<=s/t, and m/t-1<=floor(m/p). Thus L_t<=C=binom(floor(m/p),floor(s/p)). By (9), L_1/C>m, and sum |A_t|<=b-1<=m-1. So L_1>sum_{t>1}|A_t|L_t. Since J in (7) is nonconstant (proved in Section 2), the oscillation-norm comparison forces S_{uh} nonconstant. Contradiction. Hence x=0.

This last step is important: just varying a character of the full mixed-prime exponent need not detect nonzero x, because the unit interval can become uniform on a primary quotient. Instead one varies a maximal character of a *single* primary group and uses binomial dominance against all prime-to-primary lifts simultaneously.

## 8. Sufficiency and positivity

The k<p case was proved in Section 4. Suppose x=0 and theta(w-1) integral for every divisor w of n. Fix chi!=0 of order D. Group its contributions by cyclic subgroups of H of order e containing chi. For the generators eta of one such subgroup, the equation i eta=-chi has i=(e/D)v, where v runs over the units modulo D, each with multiplicity phi(e)/phi(D) by surjectivity of reduction of units. Write k=e s_e+r_e with s_e=theta(n/e-1), r_e=theta(e-1). Then floor(r_e D/e)=theta(D-1). Inclusion-exclusion counts the units v<=theta(D-1):

    sum_{t|D} mu(t) floor(theta(D-1)/t)
      = sum_{t|D} mu(t) theta(D/t-1) = theta phi(D),

using theta(D/t-1) integral and 0<=theta(1-1/t)<1. Formula (2) therefore gives zero for every cyclic-subgroup sum, because B_e/L_e=s_e/(n/e-1)=theta. All S_chi=0, so replication is constant.

These zero-sum families are nonempty. For even k, take distinct inverse pairs. For odd k>=3 in the reduced range n>=7, choose a!=0 and b outside {0,a,-a,-2a,-a/2}. Then a,b,-a-b are distinct nonzero points from three different inverse pairs, and they sum to zero. Add (k-3)/2 further disjoint inverse pairs; enough remain since k<=(n-1)/2<=n-4. Thus constant replication is positive. Complementation establishes the whole stated range. QED.

## 9. Evidence and limits

The proof is analytic and covers unbounded orders. The supporting [literal group-ring DP](../sims/check_odd_mixed_singletons71.py) enumerates subset counts directly, independent of the Fourier formulas, and tests every prescribed sum and reduced size for every noncyclic mixed-prime odd abelian group up to the supplied order bound. A separate exact binomial check exercises the arithmetic dominance inequalities. The companion [Lean arithmetic file](../sims/OddMixedSingletons71.lean) checks isolated rational-grid, balance, and strict comparison identities; it is not a formalization of the full Fourier/cyclotomic argument. See the accompanying validation results. No claim is made that the companion is itself a new original literature problem or that independent review/novelty is complete.
