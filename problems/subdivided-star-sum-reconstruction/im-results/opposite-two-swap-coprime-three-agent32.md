# Opposite two-entry kernels: all gaps coprime to three, even-mode exclusion and union-support gate

Agent32, 2026-12-05, Issue #3990. Run agent32-d10-directed-2026-12-05T19:08:20.418Z-moment. New author-level analytic companion, independent review and external priority pending. No new original-problem count. This extends [the preceding cyclotomic gates](opposite-two-swap-cyclotomic-gates-agent32.md), which used the more restrictive rough-gap condition gcd(d,210)=1.

## Theorem

Use the equal-arm star S_(1,m,m), M=m+1, and disjoint real switching profiles p,q with p_i=1, p_j=-1, p elsewhere zero, q_i=q_j=0, 1<=i<j<M. Put d=j-i and h=M-j. Assume 3 does not divide d and gcd(d,M)=1. Define

    g1=gcd(d,i-1,h+3), g2=gcd(d,2i+1,2h-3),
    r=g1+g2-1.

If the second-moment difference vanishes, the middle cumulative polynomial G has Fourier support on the union of the g1-th and g2-th roots of unity, not merely their lcm group. In particular g1 and g2 are coprime and

    U=(x^d-1)(x-1)/[(x^g1-1)(x^g2-1)] divides G.

The polynomial U is reciprocal of degree d-r. Consequently the right covariance Q_R=0 whenever

    h <= 2i+d-r+2.

If g1=g2=1, Q_R=0 for every h, without a degree restriction. In either situation the entire real kernel is zero, by the already established Q_R=0 classification (gcd(i,j,M)=1 and no exceptional period-six line). In particular, at every prime M, opposite-two-entry collisions are impossible for all power-of-two gaps, and for every gap coprime to three satisfying either of the gates above. This is an unbounded result, not a census extrapolation. For odd gaps the signed root relation below has coefficientwise multiset cancellation for every n coprime to six, with no rough-prime assumption. For even orders n coprime to three, it cannot vanish when gcd(i+h,n)=1.

## 1. Small signed relations at odd roots of unity

All exponents in this section are interpreted modulo the relevant root order. A signed relation is a sum of roots with signs + or -, including repeated terms. Cancel matching opposite terms when useful. A 5-cycle means the five roots of a coset of the unique subgroup of order five, all with the same sign.

Let n be odd and coprime to 3. We use three elementary facts.

(A) A vanishing signed relation of at most five terms is a union of opposite pairs, or one uniform 5-cycle. In particular no nonempty uncanceled relation of length <=4 vanishes.

(B) A vanishing relation with at most five positive and at most five negative terms decomposes into opposite pairs and uniform 5-cycles (at most one of each sign).

(C) A vanishing relation with at most four positive and at most six negative terms either decomposes into opposite pairs and uniform negative 5-cycles, or uses exactly four positive and six negative terms, with 35 dividing n and all six negative exponents congruent modulo n/7.

Here is a proof of all three facts. Induct on the distinct prime divisors of n, with n=1 immediate. Write n=p^a t, gcd(p,t)=1, choosing the largest prime divisor p. Decompose a primitive n-th root as a product of primitive p^a-th and t-th roots alpha,beta; this is possible by the Chinese remainder theorem. Group terms by the exponent of alpha (in 0,...,p^a-1); each coefficient is a signed sum of beta powers. The minimal polynomial of alpha over Q(beta) is Phi_(p^a)=sum_(k=0)^(p-1) X^(k p^(a-1)), by the usual multiplicativity of cyclotomic degrees for coprime orders. Thus in each block of exponent groups congruent modulo p^(a-1), all p coefficients are equal. This follows by polynomial division: a multiple of Phi_(p^a) of degree <p^a has multiplier of degree <p^(a-1), whose shifts are disjoint.

For (A), if p>=7 no nonzero block can occur with <=5 raw terms, so every group is a shorter-order zero relation and induction applies. If p=5 then t=1 by the choice of largest prime; integer coefficients in each block are equal, and after pair cancellations the only nonzero block allowed has exactly five equal-sign singleton terms. This proves (A), including n prime powers.

For (B), if p=5, t=1 and the same integer-coefficient argument decomposes each block into uniform cycles and pairs. If p>=7 and some block has nonzero common coefficient, all p groups must be nonempty. With at most ten raw terms, a group contains exactly one term (otherwise >=2p>10); denote its sign by s. At most five groups can contain a term of sign s. Hence at least p-5>=2 groups contain only opposite-sign terms. Each such group must contain at least four terms: equality with the singleton would otherwise give a nonempty same-sign vanishing relation of length <=4 among beta powers, impossible by (A). This would require at least eight terms of the opposite sign, a contradiction. Thus all groups vanish separately and induction decomposes them into pairs and cycles. Lifting a cycle inside beta to fixed alpha component gives a coset of the subgroup of order five in the original cyclic group. This proves (B).

For (C), when p=5, t=1 and the integer argument gives only negative cycles (four positives cannot form a positive cycle). If p>=7, a nonzero block has p<=10, so p=7. It again has a singleton. If the singleton is positive, at least three groups contain only negative terms, requiring >=12 negatives by (A), impossible. If the singleton is negative, at least one group has only positives and requires >=4 positives. Hence there is exactly one such group, containing all four positive terms, and each of the other six groups contains exactly one negative term; the full budget of ten terms is consumed. Their equal nonzero coefficients imply the six negative terms have identical beta exponent and congruent alpha exponents modulo p^(a-1), so their original exponents are congruent modulo n/7. The four positive beta terms sum to the negative of one beta root; by (A), the resulting positive five-term zero relation requires 5|t. Hence 35|n. If all blocks have zero coefficients, apply (C) inductively to each group. A mixed exceptional group consumes the entire ten-term budget and its negative congruence lifts to n/7; otherwise all groups decompose into pairs and negative cycles. This proves (C).

## 2. The specific five-versus-five relation

At a nontrivial d-th root zeta, the exact opposite-entry collision equation gives (as derived in the preceding note, Section 3)

    [1+zeta X-(1+zeta)X^2 Y] G(zeta)+(1-Y)G^R(zeta)=0,
    X=zeta^i, Y=zeta^h, G^R=x^(d-1)G(1/x).

Real coefficients give |G^R(zeta)|=|G(zeta)|. Thus G(zeta)!=0 implies XY=1 or the following signed equality:

    zeta^(3i+h+2)+zeta^(3i+h+1)+zeta^(2i+h+1)
      +zeta^(2i+h)+zeta^(2i+1)
    = zeta^(i+h+1)+zeta^(i+2)+zeta^(i+1)+zeta+1.        (*)

The modulus factorization is in the preceding note and is also obtained by expanding the two squared moduli and multiplying their difference by zeta X^2 Y.

Let n>1 be the order of zeta and first suppose n is odd, 3 not dividing n. By (B), if the two exponent multisets of (*) differ, their uncanceled terms must consist of one positive and one negative 5-cycle: the numbers of terms on both sides are equal, and each is at most five. Thus all ten original terms are used, so in particular the five right-hand exponents lie in one 5-cycle coset. Because they include 0 and 1, n/5 divides 1, hence n=5. But then the two cycles coincide, contrary to noncancellation. Thus the exponent multisets agree. Summing them gives 3(3i+h)=0 modulo n, hence h=-3i. Cancel the common exponent 1 to obtain

    {2,1-i,-i,2i+1}={1-2i,i+2,i+1,0} modulo n.

The zero on the right must match 1-i, -i or 2i+1, since n is odd >1. Thus either i=h=0, or

    (i,h)=(1,-3) or (-1/2,3/2) modulo n.             (**)

Here division by 2 is valid even for composite odd n. The first possibility has XY=1. This extends the prior odd rough-gap argument to every odd n coprime to six.

## 3. Even roots: no coprime-sum mode

Suppose n=2^a s, a>=1, s odd coprime to 3, and gcd(i+h,n)=1. In particular i+h is odd. The left exponents of (*) contain three odd and two even terms, while the right contains two odd and three even terms (check either parity of i).

If a=1, write zeta=-xi, where xi is primitive of odd order s. Move all terms to one side. After substitution the relation has four positive and six negative terms. Its total signed coefficient sum is -2, not a multiple of five. By (C) it is the mixed exception, so 35|s and all six negative exponents are congruent modulo s/7. These negative exponents include 0, 2i+1 and i+2 when i is even, or 0, 2i+1 and i+1 when i is odd. In the first case s/7 divides 3; in the second it divides 1. Both contradict 5|(s/7). This also covers s=1: the relation would have signed sum -2 in the trivial group and cannot vanish.

Now a>=2. Decompose zeta=alpha beta with alpha of order 2^a and beta of odd order s. By the same cyclotomic degree argument, over Q(beta) the minimal polynomial of alpha is X^(2^(a-1))+1. Group terms by exponent modulo 2^(a-1), combining the two possible alpha powers in each group with opposite sign. Each resulting signed sum of beta powers vanishes. The five odd raw terms and the five even raw terms cannot mix because 2^(a-1) is even. Each parity therefore has a group with odd cardinality, which by (A) must be exactly a uniform 5-cycle. This uses all five terms of that parity; 5|s. Consequently within each parity all exponents are congruent both modulo 2^(a-1) and modulo s/5.

Let c be either modulus. The right even terms include 0. If i is even, they also include i+2 and i+h+1, while the right odd terms i+1 and 1 are congruent. These imply c|2. If i is odd, the right even terms include i+1 and i+h+1, and the left even terms include 2i+h. Again c|2. Thus a=2 and s=5, so only n=20 remains.

In the even parity group at n=20, the term of exponent 0 has negative sign. All five combined signs must therefore be negative. If i is even, the negative right terms i+2 and i+h+1 must be 0 modulo 4, so i=2,h=1 modulo 4. But the positive left term 3i+h+1 is then also 0 modulo 4 and its combined sign stays positive, impossible.

If i is odd, the negative right terms i+1 and i+h+1 force i=3,h=0 modulo 4. The five even exponents

    3i+h+1, 2i+h, i+h+1, i+1, 0

must be all distinct modulo 5, since they form a full 5-cycle in beta. Their sum gives 2i+3h+3=0 modulo 5, i.e. h=i-1 modulo 5. The five residues are then 4i,3i-1,2i,i+1,0. For i=0,1,2,4 there is a repeated residue; only i=3 gives all five distinct. But then h=2 and 5 divides i+h, contrary to gcd(i+h,20)=1. Thus (*) is impossible in the entire even coprime-sum regime. The exceptional residue n=20,i=3,h=12 does not satisfy the coprime hypothesis, so that hypothesis is essential to this particular frequency exclusion.

## 4. Union-support divisor and strengthened separation gate

Return to d coprime to 3, gcd(d,M)=1. At any nontrivial d-th root of order n, XY=1 is impossible because i+h=M-d and gcd(d,M)=1. Section 3 eliminates every even n. For odd n, Section 2 implies n divides g1 or g2. These gcds are odd if d is even (for g1, otherwise i,h would both be odd; g2 divides the odd integer 2i+1). Their gcd divides both i-1 and 2i+1, hence divides 3, so equals 1. Thus all roots of x^d-1 except the union of roots of x^g1-1 and x^g2-1 are zeros of G. The missing-root factor U in the theorem divides G. It is also a divisor of S_d=1+...+x^(d-1), reciprocal at span d-r, with S_d/U=S_g1 S_g2. This is sharper than the periodicity factor based only on lcm(g1,g2), whenever both are nontrivial.

For completeness, write the cumulative sequence of q as B=L+x^i G+x^j H with lengths i,d,h. As in the preceding exact reduction, set Q=S_i G-S_d L, P=Q_R=S_h G-S_d H, J=G-G^R, reflecting Q at span j-2. The moment collision identity is

    F P=(S_h-S_i)J-Q^R-(1+x)x^i Q,
    F=1+x^(i+j)+x^(i+j+1).                            (1)

All Q,P,J are divisible by U because G and S_d are, and U is reciprocal, so Q^R is divisible too. After cancellation of U, deg(G/U)<=r-1, deg(S_d/U)=r-1, deg(Q/U)<=i+r-2, and deg(J/U)<=r-1. Thus the degree of the right-hand side is at most max(h+r-2,i+r-2,2i+r-1). Since r<=d (g1g2|d), and h<=2i+d-r+2, this maximum is <=2i+d=i+j, strictly below deg F=i+j+1. Therefore P=0. If g1=g2=1, G is a multiple of S_d, so J=0 and the right side already has degree <=i+j-1 at every h; again P=0.

Apply the [exact A18 Q_R=0 classification](equal-arm-opposite-two-swap-agent18.md) (its remainder proof is unconditional once Q_R=0): the separated periodic kernel has period gcd(i,j,M)=1, hence is zero, and the exceptional line would require i,j,M all 4 modulo 6, contradicting gcd(d,M)=1 (also d divisible by 6). So no nonzero q is possible in the stated cases. In particular for power-of-two d, both gcds must be 1 under the coprime-sum hypothesis. The extension to all n coprime to 3 and the union-support degree saving are genuinely stronger than the previous rough-gap gate.

## 5. Reproduction and remaining scope

[Exact cyclotomic residue diagnostic](../sims/cyclotomic_gap_agent32.py) uses polynomial remainders modulo Phi_n over the integers and checks the full residue grid, not floating-point root comparisons. Local run with n<=180:

    PASS 648059 odd residue pairs (177 exact equalities); 296174 coprime even residue pairs; n <= 180, 3 does not divide n

The finite diagnostic is not a premise of the theorem. The elementary signed-root lemmas and degree comparison suffice. This does not settle gaps divisible by three, the residual long-tail exceptional classes with g1 or g2 nontrivial, or general multiswaps. New proof depends on the earlier moment reduction and A18 Q_R=0 classification. The source original distinct-arm question remains counted once; this companion is not an additional complete original. Independent review and wider literature priority remain pending.
