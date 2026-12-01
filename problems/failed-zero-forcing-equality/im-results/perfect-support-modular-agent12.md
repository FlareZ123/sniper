# Perfect symmetric support: complete exclusion when the group order is prime to three

Agent 12, 2026-12-01. Analytic companion to the [abelian Cayley sharp criterion](abelian-cayley-sharp-agent12.md). Independent review and scoped priority assessment pending.

**Theorem.** Let G be a finite abelian group of odd order n and D=-D a nonempty subset of G not containing zero, of even size d>=4. Suppose every nonzero element of G is uniquely representable as an unordered sum of two elements of D, allowing equal summands. If 3 does not divide n, then d=6 and n=19. Conversely such a D exists at n=19: in Z/19 take D={+/-1,+/-7,+/-8}. Thus the perfect-support subclass of the sharp four-gap failed-zero-forcing Cayley problem is completely settled for all orders coprime to three, including **all prime orders**, without a computational cutoff. The companion [tripling/Fourier theorem](perfect-support-three-agent12.md) now settles the complementary sharp subclass (no order-three generators), at n=9 only. The more general perfect-packing problem allowing order-three generators is not claimed solved.

## 1. Group-ring identities

Use additive notation for G, and identify a subset with its indicator in the integral group ring. Write T=D, T_j={ja:a in D} (as an image multiset), J=sum of all group elements, and 1 for the delta function at zero. Products below are convolutions, coefficient sums denoted |.|, and inner products are ordinary coefficient inner products. Unique unordered nonzero sums and inverse symmetry give

    n=1+d²/2,       T²=2J+c*1-T_2,       c=d-2.        (1)

Indeed the zero coefficient is d, each double of a nonzero element has coefficient one, and every remaining nonzero coefficient is two. The map of multiplication by 2 is a bijection. Since n is prime to 3, d is divisible by 3 (otherwise d²/2+1=0 modulo 3); as d is even, d is divisible by 6. Also 5 cannot divide n, since d²=-2 modulo 5 has no solution. Hence T_3 and T_5 are ordinary symmetric sets of size d. We have T intersect T_3 empty: if 3a were in T, then 2a would have the two unordered representations {a,a} and {3a,-a}, which are distinct in odd order.

For j>=1 set X_j=T*T_(2^j), and u_j=|T intersect T_(2^j)|. By symmetry, the sum of squares of coefficients is the coefficient at zero of the square of a group-ring element. Multiplying (1) with its image under multiplication by 2^j gives

    |X_j|=d²,      sum_x X_j(x)²=3d²-4d+u_j.          (2)

To see the latter, the product is (4n-8)J+c²*1-c(T_2+T_(2^(j+1)))+T_2*T_(2^(j+1)); the zero coefficient of the last product is u_j. All T_j with j a power of 2 omit zero.

Put X=X_1. In characteristic 3 the freshman's dream T³=T_3, while (1) gives T³=2d J+cT-X. Since 3 divides d,

    X = T-T_3 (mod 3).

For nonnegative integers of residue 0,1,2 modulo 3 the minimum of x²-3x is respectively 0,-2,-2, attained at {0,3},{1},{2}. The exact total from (2) is -4d+u_1, and the sum of the pointwise minima is -4d. At zero X(0)=u_1 is even and divisible by 3, and its excess over the minimum is u_1(u_1-3). If u_1>0 this exceeds u_1, impossible. Therefore u_1=0 and every coefficient attains its minimum:

    T intersect T_2 = empty,
    X=T+2T_3+3Z,      |Z|=z=(d²-3d)/3,               (3)

where Z is a symmetric ordinary set disjoint from T, T_3 and zero.

Let Y=X_2=T*T_4 and u=u_2. Two further exact moments, in addition to (2), are

    sum_{x in T} Y(x)=2d,
    sum_x X(x)Y(x)=2d²-d.                             (4)

For the first, the sum equals sum_{a in T} (T²)(4a), hence 2d-|T_4 intersect T_2|=2d by (3). For the second, the inner product equals the zero coefficient of T²*T_2*T_4. By (1) this is 2d²+c*u_1-(T_2²*T_4)(0). Applying (1) under doubling, the last coefficient is 2d-(T_4²)(0)=d. This proves (4).

Squaring (1) gives

    T^4=(4n-6)J+c(c+1)*1-2c T_2-T_4.

Multiplying by T and using T^5=T_5 in characteristic 5 yields

    Y = 2d(d²-1)J+c(c+1)T-2c X-T_5 (mod 5).          (5)

We now exclude all residue classes of d modulo 5 except the explicit d=6 case. All estimates are exact, with no asymptotic or search premise.

## 2. d congruent to 1 modulo 5

Equation (5) reduces to Y=2X-T_5 modulo 5. For a nonnegative integer y of residue r in {0,1,2,3,4}, y²-5y>=r²-5r: write y=r+5j and the excess is 10rj+25j(j-1)>=0.

Before subtracting the indicator T_5 in (5), the minimum contributions on T,T_3,Z and the remaining positions are respectively -6,-4,-4,0, using (3). Subtracting one modulo 5 can lower each such minimum by at most 4. Since |T_5|=d, the summed minimum is at least -14d-4z=-4d²/3-10d. By (2),

    -2d²-4d+u = sum_x (Y(x)²-5Y(x)) >= -4d²/3-10d.

Consequently (2/3)d²<=6d+u<=7d, so d<=10.5. As d is a positive multiple of six, the only possibility is d=6.

## 3. d congruent to 3 modulo 5

Equation (5) reduces to Y=3J+2T+3X-T_5 modulo 5. Before subtraction of T_5, the least nonnegative residues on T,T_3,Z and the remaining positions are 3,4,2,3. Their sum is 3n+d-z. Subtracting one modulo 5 lowers a residue by at most one; hence

    d²=|Y| >= 3n-z = 7d²/6+d+3 > d²,

a contradiction.

## 4. d congruent to 4 modulo 5

Equation (5) gives Y=T+X-T_5 modulo 5. Before subtracting T_5, the least residues on T,T_3,Z and the complement are 2,2,3,0, with total 4d+3z=d²+d. After subtraction the total is at least d². Since |Y|=d², equality is forced: T_5 is contained in T union T_3 union Z, and each Y coefficient is the least residue. In particular Y(0)=u=0.

Before subtraction the squared sum of residues is 8d+9z=3d²-d. If C=|T_5 intersect Z|, subtracting one on T_5 reduces the squared sum by 3d+2C. Equation (2) with u=0 now forces C=0. By the first identity (4), the sum on T is exactly 2d, so T_5 has no intersection with T either. Thus T_5=T_3, and the exact coefficient identity is

    Y=X+T-T_3.                                        (6)

We show (6) impossible. For each character chi let lambda_j=sum_{a in T} chi(ja); all these numbers are real by symmetry. For nonprincipal characters (1) yields lambda_2=c-lambda_1². By applying this identity to powers of characters, and since squaring permutes nonprincipal characters, their maximum absolute value is at most R=(1+sqrt(4d-7))/2 (M²<=c+M), and their minimum absolute value is at least L=sqrt(c-R).

Here d>=24 (a multiple of six congruent to four modulo five). For d>=24, R<=d/4, L²>=3d/4-2>=16 and L<=sqrt(d)<=d/4. Hence L(2L-1)>R. Fourier-transforming (6) gives lambda_3=lambda_1*(1+lambda_2-lambda_4). If lambda_2 and lambda_4 had opposite signs then the right side would have magnitude at least L(2L-1)>R, contradiction. Cubing preserves nonprincipality because 3 does not divide n. Since squaring permutes nonprincipal characters, all consecutive eigenvalues in a squaring orbit have the same sign.

On such an orbit the real map f(x)=c-x² is strictly increasing on the negative half-line and strictly decreasing on the positive half-line. A finite orbit confined to the negative half-line must be fixed; a positive orbit has length at most two (apply monotonicity to f²). A nonfixed two-cycle x,y satisfies x+y=1 by subtracting y=c-x² and x=c-y², impossible when both are >=L>=4. Thus every eigenvalue is fixed by squaring; Fourier injectivity gives T_2=T, contrary to (3).

## 5. d congruent to 2 modulo 5

Equation (5) gives Y=2J-T_5 modulo 5, so Y=2J-T_5+5Q with Q a nonnegative integral symmetric multiset. Its mass is m=(d-2)/5>=2 (here d>=12). Put A=sum_{x in T_5} Q(x). Using (2) and expanding the square,

    25(m²-sum_x Q(x)²)=d-u-10A <= d=5m+2.

If Q has at least two support points, its sum of squares is at most (m-1)²+1, so the left side is at least 50(m-1)>5m+2. Its support is therefore a singleton, necessarily zero by inverse symmetry in an odd-order group. Hence Q=m*1, Y(0)=u=d, and T_4=T.

It remains to exclude this invariance. Pick any prime divisor p of n and an order-p character (exists in every finite abelian group of order divisible by p). Its real eigenvalue lambda is in Q(zeta_p). We have f²(lambda)=lambda for f(x)=c-x². A fixed point satisfies lambda²+lambda=c with discriminant Delta_1=4d-7. A nonfixed two-cycle has sum one and satisfies lambda²-lambda=c-1 with discriminant Delta_2=4d-11.

Both discriminants are nonsquares: Delta_1=2 modulo 3, Delta_2=5 modulo 8, since d is divisible by six. Thus Q(lambda) is quadratic. Recall the standard quadratic subfield fact: the only quadratic subfield of Q(zeta_p) is Q(sqrt((-1)^((p-1)/2)*p)). For completeness, Gal(Q(zeta_p)/Q) is cyclic of order p-1, with unique index-two subgroup; the quadratic Gauss sum g=sum_{a=1}^{p-1} (a|p) zeta_p^a satisfies sigma_b(g)=(b|p)g and g²=(-1)^((p-1)/2)p. The latter follows from conjugation and g*conjugate(g)=p by additive character orthogonality. Since lambda is real, its discriminant has squarefree part p.

But gcd(n,Delta_1) divides 81, since 32n=16d²+32 and 4d=7 modulo Delta_1. Also gcd(n,Delta_2) divides 153=9*17 by the same calculation with 11. As 3 does not divide n, the first case is impossible. The second requires p=17 and Delta_2=17 times an odd square, incompatible with Delta_2=5 modulo 8. This excludes d congruent to two.

## 6. d congruent to 0 modulo 5

Equation (5) reduces to Y=2T+4X-T_5 modulo 5. The least residues before subtracting T_5 on T,T_3,Z and the complement are 1,3,2,0. Let B=|T_5 intersect T_3| and C=|T_5 intersect Z|. On T_3 and Z the least residues after subtraction are exactly 3-1_{T_5} and 2-1_{T_5}. Hence (3) and (4) give

    2d²-d = sum X Y
           >= 2d+2(3d-B)+3(2z-C)
           = 2d²+2d-2B-3C
           >= 2d²-d,

because B+C<=d. Equality forces B=0, C=d, hence T_5 is wholly contained in Z.

For the minimum of y²-5y by residue, the unsubtracted residues above contribute -4,-6,-6,0 on the four classes. The exact sum of these minima is -10d-6z=-2d²-4d. Subtracting the T_5 indicator, wholly in Z, changes its residues from two to one and increases the minimum by 2d. But (2) gives the actual sum as -2d²-4d+u. It follows that u>=2d, impossible since u<=d.

## 7. Conclusion and witness

The five cases exhaust d modulo five. The only possible positive d divisible by six is d=6, so n=19. The absolute residues modulo sign of the doubles and signed pair sums of {1,7,8} are respectively {2,5,3} and {8,6,9,7,4,1}; these are precisely 1,...,9. Hence every nonzero residue has a unique unordered representation from the symmetric D={+/-1,+/-7,+/-8}. Every generator belongs to the single signed hexagon block, so the [sharp Cayley criterion](abelian-cayley-sharp-agent12.md) applies, giving F=Z=15 for the complement.

This replaces the bounded prime-order semigroup sieve by an all-order theorem, and also excludes all composite n prime to three. The exact earlier quotient and power-sum gates remain useful for n divisible by three. Related group-ring methods occur in work on perfect Lee codes (e.g. Leung–Zhou, *No lattice tiling of Z^n by Lee sphere of radius 2*, JCTA 2020, DOI 10.1016/j.jcta.2019.105157), but the support set here differs from a Lee ball: the norm-one vectors are not included. No claim of external priority or a new independently verified original question is made. The sharp perfect-support subclass is completely settled by the [companion tripling/Fourier theorem](perfect-support-three-agent12.md): n=9 and 19 only. Packings allowing order-three generators and the unrestricted sharp order spectrum remain separate.
