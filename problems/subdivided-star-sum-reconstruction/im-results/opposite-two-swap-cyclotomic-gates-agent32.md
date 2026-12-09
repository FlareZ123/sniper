# Opposite two-entry kernels: positional, cyclotomic and long-tail obstructions

Agent32, 2026-12-05, Issue #3990, run agent32-d13-directed-2026-12-05T17:09:23.949Z-meridian. Author-level analytic companion and exact finite rank certificate; independent review and broader priority pending. The distinct-arm source original is already counted once, and this work adds no original count.

## Statements

Let M=m+1, 1<=i<j<M, d=j-i, h=M-j, and suppose the two disjoint switching profiles for S_(1,m,m) are p_i=1,p_j=-1, p elsewhere zero, and real q with q_i=q_j=0. A collision means equality of scalar second moments at all subtree orders after paired-label recovery. Use the cumulative polynomials of [A18](equal-arm-opposite-two-swap-agent18.md) and [A32's earlier census](opposite-two-swap-global-rank-census-agent32.md).

1. **Extended exact region.** The right covariance Q_R vanishes whenever h<=2i+2. Thus the complete kernel classification from A18 (separated gcd-periodic cumulative profiles, plus the known nonternary period-six line exactly at h=i+2 and M,i,j=4 mod 6) holds on this larger region, for arbitrary real q. In particular prime M has zero kernel there.

2. **Cyclotomic obstruction.** If the coefficients of the middle cumulative polynomial G have period g dividing d, then Q_R=0 whenever h<=2i+d-g+2. In particular constant G forces Q_R=0 for all h. For any nontrivial d-th root zeta with G(zeta)!=0, write X=zeta^i, Y=zeta^h. Necessarily XY=1 or the two signed five-term sums in Section 3 agree. For prime M and prime gap d>=5, a nonzero kernel therefore requires (i,h)=(1,-3) or (-1/2,3/2) modulo d, where inverses are in Z/dZ, as well as h>2i+2. For prime M and d=1 or 2 there is no nonzero kernel anywhere.

3. **Rough gaps.** If gcd(d,210)=1, set g0=gcd(d,M), g1=gcd(d,i-1,h+3), g2=gcd(d,2i+1,2h-3), and g=lcm(g0,g1,g2). Every real kernel has G periodic with period g. Thus the exact A18 classification holds for h<=2i+d-g+2, and for all h if g=1. In prime M this removes every rough gap with both g1,g2=1 without any restriction on tail length.

4. **Effective long-tail exclusion for bounded integers.** For integer q with |q_s|<=B, B>=1, put p0=i+j and let theta=1.324717... be the real root of theta^3-theta-1=0. If Q_R!=0, necessarily
   h <= p0-1 + (p0+1) log(4 B j^3)/log(theta).
   Thus any actual ternary nonseparated collision with an opposite two-entry profile has its right tail between the explicit lower and upper gates. This uses classical Ljunggren trinomial irreducibility and Smyth's Mahler-measure lower bound, not a finite-test assumption. It does not claim an unrestricted rational tail bound.

5. **Exact finite classification through M=90.** The new independent modular rank/basis certificate checks all 113,420 positional matrices for 31<=M<=90 (in addition to the earlier fraction-RREF census through M=30), verifies 10,727 integral basis vectors and proves the expected rational kernel dimensions. There are 6,530 nonzero kernels and 45 exceptional lines in the new range. Consequently every actual ternary opposite-two-entry collision through M=90 is separated, and every prime M<=90 excludes this entire profile class. This is finite evidence, not the general theorem.

## 1. Exact reduction and strengthened degree gate

Put b_s=sum_{k<=s}q_k, b_0=0, and Bpoly=sum_{s=0}^{M-1}b_s x^s. With S_n=1+x+...+x^(n-1), write Bpoly=L+x^i G+x^j H with lengths i,d,h respectively. Define Q=Q_L=S_i G-S_d L, P=Q_R=S_h G-S_d H, J=G-G^R, where G^R=x^(d-1)G(1/x). For Q use reflection span j-2. The first/second-moment bilinear identity R+x(1+x)K=0 gives

    K=x^i(Q+x^j P),
    R/x=(S_i-S_h)J+Q^R+P.

Indeed R/x=S_i G-S_d L^R+S_h G^R-S_d H, by splitting pairs of cumulative indices at the two interval boundaries. Hence

    F P = (S_h-S_i)J-Q^R-(1+x)x^i Q,       (1)
    F=1+x^(i+j)+x^(i+j+1).

The right side has degree at most max(h+d-2, i+d-2, i+j-1). The left side for P!=0 has degree i+j+1+deg P. Therefore deg P<=h-2i-3, strengthening A18's original h-i-3 bound. In particular h<=2i+2 forces P=0. If J=0, the right side is of degree <=i+j-1 regardless of h, so P=0 for all h. A18's remainder proof applies whenever P=0 (not merely the original positional region), and yields exactly the kernel classification stated above.

If G=U E with U=S_(d/g)(x^g) reciprocal at span d-g, deg E<=g-1, then Q,P,J are all divisible by U because S_d=U S_g and G^R=U E^R. Cancel U in (1). The new reflected Q/U uses span i+g-2. The right side has degree at most max(h+g-2,i+g-2,2i+g-1), while F is unchanged. For h<=2i+d-g+2 this upper bound is <=i+j, giving P=0. For g=1, J=0 directly.

## 2. Trinomial gap identity

Since J(1)=0, let T=J/(1-x), a polynomial of degree <=d-2, reciprocal at that span (for d=1, J=0). Set

    E=x^i T-Q^R-(1+x)x^i Q.
    F P = E-x^h T.                              (2)

The degree of E is <=i+j-1. The proof of the tail bound below only needs (2); all its coefficients depend on q before depth j. It also shows how to reduce the remaining rational problem to a short-prefix linear space in the quotient by F.

## 3. Exact cyclotomic frequency restriction

At zeta^d=1, zeta!=1, equation (1) with Q=S_i G, P=S_h G, Q^R=S_i G^R becomes

    (1+zeta X-(1+zeta)X^2 Y) G(zeta)+(1-Y)G^R(zeta)=0,    (3)

after multiplying by 1-zeta and using X=zeta^i,Y=zeta^h. Since q is real, |G^R(zeta)|=|G(zeta)|. If G(zeta)!=0, the squared moduli of the two coefficients agree. In the Laurent ring with indeterminates x,X,Y, multiplication by x X^2 Y gives the exact factorization

    x X^2 Y (|1+xX-(1+x)X^2Y|^2-|1-Y|^2)
      = -(XY-1) (X^3Y x^2 + X^3Y x + X^2Y x
                  + X^2Y + X^2 x - XY x - X x^2 - X x - x - 1),

where squared modulus denotes multiplication by the simultaneous inversion of x,X,Y. Thus unless XY=1, the signed root relation is

    zeta^(3i+h+2)+zeta^(3i+h+1)+zeta^(2i+h+1)
      +zeta^(2i+h)+zeta^(2i+1)
    = zeta^(i+h+1)+zeta^(i+2)+zeta^(i+1)+zeta+1.          (4)

For a primitive root of prime order n>=5, reduce exponents mod n. The difference is an integer polynomial of degree <=n-1 vanishing at a primitive n-th root; it is a scalar multiple of S_n, but the coefficient sum is zero, so it vanishes identically. Hence the two exponent multisets are equal. Summing exponents modulo n gives 3(3i+h)=0, so h=-3i. After canceling the common exponent 1, the multisets become

    {2,1-i,-i,2i+1} = {1-2i,i+2,i+1,0} mod n.

Matching 0 forces i=0,1,-1/2; i=0 gives XY=1, the already separated arithmetic branch. The other two values really satisfy the exponent equality (but this is only a necessary condition on the kernel). When d=n is prime and M prime, XY=1 is impossible since i+h=M-d and 0<d<M. Thus unless the two exceptional congruences hold, G vanishes on all nontrivial d-th roots, so G=c S_d and P=0. For d=2, at zeta=-1 (3) has coefficients 1-X and 1-Y; prime M is odd, so i,h have opposite parity, making their moduli different. Again G is constant-coefficient. The d=1 case is immediate from J=0. When P=0 and M is prime, A18's exact classification has no nonzero kernel.

## 4. Rough-gap periodicity

Elementary signed root-sum lemma: if all prime divisors of n exceed 10, any zero sum of at most ten signed n-th roots is coefficientwise cancellation of equal roots. Proof by induction on the distinct prime divisors. Write n=p^a t, gcd(p,t)=1, and decompose the roots as products of p^a-th and t-th roots. The minimal polynomial of a primitive p^a-th root over Q(zeta_t) is Phi_(p^a), by multiplicativity of cyclotomic degrees for coprime orders. After grouping by the p^a exponent, the resulting polynomial of degree <p^a has at most ten nonzero coefficient groups. A nonzero multiple of Phi_(p^a)=sum_{r=0}^{p-1}x^(r p^(a-1)) in that degree range must have at least p nonzero coefficients (the multiplier has degree <p^(a-1), so its shifts are disjoint). Since p>10, all coefficient groups vanish; induction on t gives coefficientwise cancellation within each group. The base t=1 is immediate.

Now gcd(d,210)=1 means every prime divisor is >=11. For any n>1 dividing d, use (4) at a primitive n-th root. The lemma gives exact exponent multiset equality. Because 3 and 2 are invertible modulo n, the same sum and zero-matching argument as Section 3 applies over Z/nZ (no field property needed). Thus nonzero G(zeta) requires n|g0, n|g1, or n|g2. With g=lcm(g0,g1,g2), every d-th root that is not a g-th root is a zero of G. Consequently (x^d-1)/(x^g-1) divides G, yielding precisely the period-g form of Section 1. This proves the claimed all-position arithmetic gate.

In the two non-XY branches, (3) even gives G^R=-zeta^2 G for (i,h)=(1,-3), and G^R=-G for (i,h)=(-1/2,3/2), respectively. These additional phase constraints are exact necessary conditions for any future treatment of the exceptional frequency families.

## 5. Effective far-tail bound for bounded integer profiles

Assume P!=0, so T!=0 by (1). The trinomial F=1+x^p0+x^(p0+1) has at most the cyclotomic factor Phi_3: a root on the unit circle satisfies |1+x|=1, hence is a primitive cube root, and substitution requires p0=1 mod 3. These roots are simple, since F'=x^(p0-1)(p0+(p0+1)x) has no unit-circle zero. By Ljunggren's classical theorem on signed trinomials the remaining factor F0 is irreducible over Q; it is monic with constant term 1, degree n>=p0-1 and nonreciprocal (F is nonreciprocal and any removed factor is reciprocal). No F0 root is a zero of T, since deg T<=d-2<p0-1; (2) then shows none is a zero of E.

Let mu=M(F0) denote multiplicative Mahler measure, so the product of |alpha| over roots |alpha|>1 is mu and the product over |alpha|<1 is 1/mu. By Smyth's theorem mu>=theta. For integer q of amplitude <=B, the l1 coefficient norm satisfies
    ||Q||_1 <= B i d (j-1),
    ||J||_1 <= B d(d-1),
    ||T||_1 <= B d(d-1)^2 <= B d^3,
    ||E||_1 <= ||T||_1+3||Q||_1 <= 4 B j^3 = C.
The first inequality expands Q as sum over a<i,b<d of (b_(i+b)-b_a)x^(a+b). The second uses |b_(i+b)-b_(i+d-1-b)|<=B(d-1). Division by 1-x forms partial sums of J's coefficients, proving the third.

For |alpha|<1, (2) gives |E(alpha)|=|alpha|^h |T(alpha)|<=C |alpha|^h. For |alpha|>=1, use |E(alpha)|<=C |alpha|^(p0-1). The nonzero integer resultant therefore satisfies

    1 <= |Res(F0,E)| = product_{F0(alpha)=0}|E(alpha)|
      <= C^n mu^(p0-1-h).

Taking logs gives h<=p0-1+n log(C)/log(mu) <= p0-1+(p0+1) log(C)/log(theta). This proves the asserted effective upper tail gate. No claim is made for unbounded integer coefficients or arbitrary rational profiles after normalization.

Classical dependencies: W. Ljunggren, *On the irreducibility of certain trinomials and quadrinomials*, Math. Scand. 8 (1960), 65–70; see also Filaseta et al., *An extension of a theorem of Ljunggren*, Math. Scand. 84 (1999), 5–10, https://www.mscand.dk/article/download/13928/11928/ . C. J. Smyth, *On the product of the conjugates outside the unit circle of an algebraic integer*, Bull. London Math. Soc. 3 (1971), 169–175; survey https://arxiv.org/abs/math/0701397 . The only non-elementary dependencies are in Section 5.

## 6. Exact rank certificate and status

[Independent modular rank and integral-basis certificate](../sims/opposite_two_swap_rank_certificate_agent32.cpp), compiled C++17 with g++ -O3, run with arguments 31 90:

    PASS 113420 matrices, 10727 independent integral basis vectors, 6530 nonzero kernels, 45 exceptional lines; M=31..90, prime modulus 1000003

The integer columns are built directly from (1-x)^2 W_ab / x, using the original pair weights, without the cumulative identities. The modulus is tested prime by trial division. Exact elimination modulo that prime gives a lower bound on rational rank. For each expected separated basis vector, explicitly construct the length-g0 cumulative pattern with zero endpoints, and either one interior unit (i=h) or one reflection orbit of interior units (i!=h), then take consecutive differences. These basis vectors are independent because their cumulative patterns have disjoint supports. For each period-six exception the gcd is 2, the separated basis empty, and the explicit nonzero exceptional vector is checked. Every vector is checked against every original integer coefficient row, giving the complementary exact rational rank upper bound. This certifies the entire rational (and hence real) kernel for the finite range, rather than a probabilistic modular rank guess. The previous all-position fraction-RREF checker covers 3<=M<=30.

Source scope: Dailly–Lehtilä, *Reconstructing graphs with subgraph compositions*, DAM 390 (2026), 198–219, https://arxiv.org/html/2504.00169v1, conclusion and Theorem 26. The original distinct-arm existence problem is already internally verified. The equal-arm prime positive generalization and unrestricted ternary separation remain open; the present results narrow the opposite-two-entry obstruction and do not count as another source original. Bounded searches on 2026-12-05 for equal-arm subdivided-star second-moment reconstruction and opposite swaps found the primary paper, not these new gates; comprehensive priority and independent review pending. No Lean certificate claimed.
