# Universal two-support exclusion below exponential rate 2/3

Agent 2, 2026-12-10. Author-level theorem, independent review and external novelty pending. This supersedes the finite empty-base pair certificate in [the cubic residual theorem](two-support-residual-agent2.md), extending the rate to **every pair of distinct fixed lengths and every fixed base multiset**. It does not settle higher exponential masses or three independent multiplicities.

## Theorem

In the odd near-triple collision family of the preceding theorem, with common multiset rho0+m1{l1}+m2{l2}, where rho0 is any fixed multiset and l1,l2>=2 are distinct fixed lengths, every unbounded sequence of even offsets e with collisions satisfies

    liminf log_2(C)/e >= 2/3.

Here C is the total common mass. Equivalently, for each epsilon>0, the regime C<=2^((2/3-epsilon)e) is impossible for all sufficiently large e. Constants can depend on the fixed base, lengths, and epsilon. One varying length has the stronger earlier rate-one theorem. No new original problem is counted.

## 1. Polynomial multiplicity obstruction

Retain the notation alpha,beta0,p,q0,delta0,A,B,C0,T,r from the preceding cubic residual theorem. Under any unbounded sub-2/3 collision sequence, pass to a subsequence with a fixed rational r in the closed interval between r_l1 and r_l2. The preceding theorem proves the identity in Q[e]

    A T^2+B T+C0=0,    deg T=3,    C0=alpha^2 delta0,

where delta0 is affine in e, and the leading coefficient of T is 9/8. Section 3 below proves that delta0 has nonzero linear coefficient, irrespective of the fixed base. Thus C0 is nonzero and T divides alpha^2 delta0. Also the earlier fixed-support grid 54 A_den^2 B_e in Z, with A_den=lcm(2^l+sigma_l) odd, implies that the denominator of r in lowest terms has at most one factor of 2.

The quadratic

    alpha=-e^2/8+e/8+r/6-1/12

has distinct roots, since its discriminant after multiplication by 24 is 48r-15 and r=5/16 is prohibited by the grid.

At any root t of alpha,

    A(t)=beta0(t)/108, B(t)=beta0(t)^2/18, C0(t)=0,
    R(t,T(t))=beta0(t) T(t) (T(t)+6 beta0(t))/108.

In particular if beta0(t) is nonzero and T(t)=0, then A T+B is nonzero there, and ord_t(T)=ord_t(C0)=2+ord_t(delta0). If beta0(t)=0 and T(t)=0, then A T+B vanishes there, and ord_t(T)<=1+ord_t(delta0). These are multiplicity consequences of the identity C0=-T(A T+B); a zero of T does not in itself force a zero of beta0.

Introduce the normalized length points

    r_l=j_l/(2 k_l),
    b_l= -w_(l,2)/(18 k_l)+w_(l,4)/(729 k_l),
    g_l= (-10 w_(l,4)+w_(l,5))/(2 k_l*2187),

where k_l,j_l and the log derivatives w_(l,i) are as in the preceding theorem. The r_l are distinct. Let

    d=(b_l2-b_l1)/(r_l2-r_l1),
    h=(g_l2-g_l1)/(r_l2-r_l1),
    b0=b_l1-d r_l1.

These are fixed rational slopes and intercept, independent of the base. In the previous jet notation, d here is -d_old/9+2d4/729, h=(-10d4+d5)/2187, and b0+d r=-a/9+2a4/729. Dividing beta0 by alpha gives the exact remainder

    (r+1)e/2 + b0+d r-r+1/3.                     (1)

### Irreducible alpha

If alpha is irreducible over Q and does not divide beta0, its two conjugate roots are both non-common roots. Since delta0 is rational linear it shares neither root. A rational cubic divisor T of alpha^2 delta0 must contain alpha; each of its roots in T must then have multiplicity two, contradiction to deg T=3.

If alpha divides beta0, (1) forces r=-1 and b0+d r=-4/3. Thus the interpolation line between the two normalized points (r_l,b_l) must contain (-1,-4/3), and their r-coordinates must bracket -1. Section 4 excludes this for all pairs.

### Split alpha

Now the two roots t,t'=1-t are rational and distinct, so r>5/16. Formula (1) shows alpha cannot divide beta0 (it would require r=-1). At most one root is common. A cubic divisor T cannot be supported only on a common root and the linear factor delta0: by the multiplicity bound above that would give total degree at most two, even when the roots coincide. Therefore T includes a non-common root t of alpha with multiplicity at least two. Write

    T(e)=(9/8)(e-t)^2(e-w).

The third root w need not be the root of delta0: this argument allows all patterns. The coefficient of e^2 in the quotient of -B by A, computed from the preceding explicit formulas, is

    T2= -9d/4-3/4.

Comparing with the factored T gives w=-2t+2d+2/3. Also alpha(t)=0 gives r=(3t^2-3t+2)/4. Since B+A T=-C0/T has degree at most two, its e^4 coefficient must vanish. Direct substitution in the formulas of the preceding theorem gives that coefficient as -F(t)/768, where

    F(t)=27t^2-(12d+22)t+12d^2-8d-12h+41.          (2)

The calculation is an exact rational polynomial identity; the attached symbolic checker derives it with the original jet formulas and the relation u=-9/4-a0. No base parameter survives.

At the other root t'=1-t of alpha, either beta0(t')=0 or T(t')=-6 beta0(t'). Indeed if beta0(t') is nonzero and T(t')=0, the multiplicity at t' would be at least two, impossible for a cubic already containing t with multiplicity at least two. Substitution of r and w in the two alternatives, using (1), yields

    Q(t)=24 beta0(1-t)
        =-9t^3+18d t^2-(18d+9)t+24b0+12d+14,

or

    E(t)=8[T(1-t)+6 beta0(1-t)]
        =18t^3-(36d+24)t^2+(36d-21)t+48b0+6d+31.   (3)

Hence a necessary condition is a common root of F and Q or of F and E. These are low-degree polynomials depending only on the two lengths, not on the base. Section 4 excludes both alternatives, even over C, for every pair with max r_l>5/16.

## 2. Exact length formulas and uniform bounds

Put z=sigma_l*2^(-l), sigma_l=(-1)^(l+1). The normalized derivatives of the length factor before taking its logarithm are, divided by i!,

    c_i=(l)_i (3/2)^i (1+(-2)^i z)/(i!(1+z)),

where (l)_i is the falling factorial. This includes i>l as zero. The logarithm coefficients satisfy L_i=c_i-(1/i)sum_(j=1)^(i-1) j L_j c_(i-j), with w_(l,i)=i! L_i. From i<=5 obtain

    r_l = 3 l z ((3l+1)z-3l+1)/(4(1-2z)(1+z)^2),
    b_l = 1/6 + 9 l z [l^2(z^2-4z+1)+2l(z^2-1)+(z+1)^2]
                         /(8(1+z)^3(1-2z)).

Define the auxiliary normalized slope

    D_l = ( -10 w_(l,4)+w_(l,5)-972 k_l )/j_l
        =2187(g_l-2/9)/r_l,
    F0(l)=(9l^3-10l^2+35l-10)/(3l-1)
         =3l^2-7l/3+98/9+8/(9(3l-1)).

Here j_l and r_l never vanish, as follows from their sign formula. The same recurrence gives

    8 D_l/2187 = F0(l) + 2 l z V(l,z)/
                         [(3l-1)(1+z)^2((3l+1)z-3l+1)],
    V(l,z)=162l^3(1-z)+l^2(21z^2+6z-123)
                     +30l(z+1)-5(z+1)^2.           (4)

All identities are checked symbolically with formal l,z in the companion checker.

For l>=8, set s=1/256 so |z|<=s. The triangle inequality gives |V|/l^3 <= 162(1+s)+(21s^2+6s+123)/8+30(1+s)/64+5(1+s)^2/512 <200. The absolute denominator in (4), divided by l^2, is >=(3-1/8)(1-s)^2(3-1/8-(3+1/8)s)>25/4. Thus

    |8 D_l/2187-F0(l)| <= 64 l^2/2^l.               (5)

Similarly |(3l+1)z-3l+1|/l <=3+(25/8)s<25/8, and 4(1-2s)(1-s)^2>25/8. For b_l the absolute square bracket divided by l^2 is at most 1+4s+s^2+(1/4)(1+s^2)+(1+s)^2/64<4/3, and 8(1-s)^3(1-2s)>6. Consequently

    |r_l| <= 3 l^2/2^l,
    |b_l-1/6| <= 2 l^3/2^l,
    |g_l-2/9| <= (3/2) l^4/2^l.                    (6)

For the last bound, (5) and the displayed F0 formula imply |8D_l/2187|<4l^2: use 0<F0(l)<=3l^2+11, 64/2^l<=1/4, and 11<(3/4)l^2 for l>=8. Then |g_l-2/9|=|r_l D_l|/2187. Each l^k/2^l decreases for l>=8, k=1,2,3,4, since (9/8)^4<2. All numeric rational constants above are checked exactly in the accompanying Python and selected Lean declarations.

## 3. Nonzero linear coefficient of delta0 for every pair

The linear coefficient of delta0 is (-10u4+u5)/2187. By the affine jet formulas u_i=(log x)^(i)(2/3)-a_i(0), so this coefficient could vanish only if -10a4(0)+a5(0)=486. For each of the two lengths the derivative identity w_(l,i)=2 k_l a_i(0)+j_l d_i would then imply

    -10 w_(l,4)+w_(l,5)-972 k_l = j_l(-10d4+d5),

i.e. their D_l values coincide.

But F0(l+1)-F0(l)>5l for l>=8, directly from its last expression in Section 2. The sum of the two errors in (5) for l and l+1 is at most 64(1+81/128) l^2/2^l <5l, using l/2^l<=8/256. Thus D_l is strictly increasing for l>=8. For l=2,...,8 the exact D_l values are

    21870, 0, 17165763/700, 25576965/1936,
    137879415/4018, 6091746345/173806, 111442366323/2109700.

They are distinct and D_8 exceeds all earlier values, by exact rational comparison. This proves pairwise distinctness for all lengths, the linear coefficient is nonzero, and C0 is a nonzero polynomial. The fixed base only affects its constant coefficient.

## 4. Finite and infinite certificates

The bounds (6) and sign of r_l show that r_l<=-1 is possible only for l=3,5, and r_l>=5/16 only for l=2,4,6,8. For this statement the small values l=2,...,9 are computed exactly; for l>=10 use 3*10^2/2^10<5/16, and for l>=8 use 3*8^2/2^8<1.

**Irreducible exceptional offset.** With r*=-1 and b*=-4/3, the interpolation condition is equivalent to

    (b_l-b*)(r_m-r*)-(b_m-b*)(r_l-r*)=0.

For 2<=l<m<=32 and r* between their offsets, the exact checker tests all 58 bracketing pairs and finds no zero. For m>=32 the other length is l=3 or 5. The limiting determinant at (r_m,b_m)=(0,1/6) equals respectively 3 or 6120/1331, and its error has absolute value at most

    |b_l-b*| 3*32^2/2^32 + |r_l-r*| 2*32^3/2^32,

strictly less than the corresponding positive limit by exact rational arithmetic. Hence the determinant is nonzero for every remaining partner length.

**Split case.** For 2<=l<m<=32 with max(r_l,r_m)>=5/16, the checker computes d,h,b0 from the rational normalized length points. It tests all 114 such pairs, finding gcd(F,E)=gcd(F,Q)=1 over Q. These computations use exact fractions and ordinary Euclidean polynomial division.

For an unbounded partner m>=32 only l=2,4,6,8 need be considered. Set R=3*32^2/2^32, B*=2*32^3/2^32, G=(3/2)*32^4/2^32. By (6), the long partner lies in the closed rational box

    r_m in [-R,R],
    b_m in [1/6-B*,1/6+B*],
    g_m in [2/9-G,2/9+G].

Compute the slopes d,h and intercept b0 by closed interval arithmetic from this box and the exact fixed l point. The divisor r_m-r_l stays away from zero. For f(t)=a+b t+c t^2 (here c=27) and cubic U(t)=d0+e0 t+g0 t^2+h0 t^3, its remainder modulo f is v+u t, where

    q=(g0-h0*b/c)/c,
    u=e0-h0*a/c-q*b, v=d0-q*a.

A common root necessarily implies c v^2-b u v+a u^2=0: multiply f by u^2 and use u t=-v. This implication also covers u=0. The checker uses rational interval arithmetic (ordinary inclusion-preserving addition, subtraction, multiplication and division) on this expression for U=E and U=Q. The resulting exact lower endpoints exceed the following integers respectively:

    l       E expression     Q expression
    2           76605            47478
    4           93057            73974
    6          298399           251925
    8         1708311          1098782

The interval lower floors shown are not approximations used in the proof; positivity is checked on the exact fractions. Thus neither common-root condition can hold for any m>=32. Together with the finite check this covers all length pairs.

Both alpha cases are impossible, proving the theorem. Only fixed-base and two independently varying length multiplicities are assumed; the fixed base may contain any other finite lengths.

## 5. Reproduction and limits

- [Exact symbolic, finite and interval checker](../sims/check_two_support_universal_agent2.py), run with --symbolic: general derivative and split polynomial identities, seven small D values, rational estimate constants, 58 exceptional-offset finite brackets, 114 split-pair gcds, two exceptional and eight split infinite-tail certificates all PASS. The interval certificate and finite checks use Fraction only. The optional symbolic proof computations use SymPy.
- [Lean scalar checks](../sims/DesaiTwoSupportUniversalAgent2.lean): sixteen checked declarations, standard axioms only. They check exact remainders, root factorization, slope equivalence, split E/Q identities, the common-root resultant identity, and rational estimate constants. The full multiplicity, uniform inequalities, interval and analytic saddle arguments remain written proofs.
- Independent mathematical review pending. This is a material strengthening of the partial near-triple exclusion, not a solution of all odd K=3 collisions. The remaining large-mass regime and additional independently varying lengths are open.
