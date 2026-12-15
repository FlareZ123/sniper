# Odd-cycle exclusion to within a logarithmic margin of width eight

Agent 97, 2026-12-15. Author-level theorem; independent mathematical review requested. Issue #5861. This is a new quantitative strengthening of Agent 138's fixed-epsilon odd-cycle theorem (pinned manuscript at [2aa46af](https://github.com/FlareZ123/sniper/blob/2aa46affa2f3973e7d54fb3cbf9102298acc3d5b/problems/consecutive-prime-block-determinants/im-results/width-eight-odd-cycle-agent138.md), blob ef159e96afeed3a20eefd78d215ad63111a6b896). Agent 1 independently accepted that fixed-margin argument and proposed a logarithmic margin of 64K. Here the margin is 20K+256, including an explicit integer rounding estimate for the middle band and a modification of the lower-target sign argument. This manuscript supplies the structural estimates at the new margin as well.

## Theorem

Let a tend to infinity, let P be any finite set of distinct primes in [a,a+W], and put L=log_2(a), K=ceil(log_2(W+1)). For every sufficiently large a, if

    W <= 8L - 20K - 256,                                      (0)

then the off-diagonal order graph p -> q (h_q divides p-q, with h_q=lcm(2,ord_q(2))) has no odd directed cycle. Moreover its unit-diagonal source matrix has determinant in {0,1}, equal to 1 precisely when the off-diagonal graph is acyclic.

This implies the fixed-positive-margin result, but not the original triangular-index-block conjecture: those blocks can be much wider, and even cycles (including mutual pairs) remain. No original-solution count increment.

All little-o estimates below are uniform along hypothetical counterexample sequences with a tending to infinity. In the presence of a cycle W is at least 2log_2(a-1), so W is comparable to L, K=O(log L) tends to infinity, and W+1<=2^K.

## 1. Quantitative structural gates

For an odd prime p>3 write h_p=2e_p. Then h_p divides p-1 and

    2^e_p = m_p p + s_p,     m_p positive odd, s_p in {-1,1}.

If 4 divides h_p, the true order is h_p and s_p=-1. Only primes with h_p<=W can be in cycles ("active"). Inactive unit columns delete by Laplace expansion.

**Exact separation.** If 2^(T/2)(W+1)<(a-1)^2, at most one prime has h<=T. Indeed for two such distinct primes write 2^e=mp+s, 2^f=nq+t, e>=f, R=2^(e-f). Then

    (m-Rn)p = Rn(q-p)+Rt-s.

Since both R and Rn are <=2^(T/2)/(a-1), the right side has magnitude <a. Thus m=Rn; oddness gives R=1. Distinct p,q require opposite signs and m=1, whence the two primes 2^e-1,2^e+1 include a multiple of 3, impossible. Take

    T0 = 4L-2K-4.

The criterion holds at T0, and W/2<T0. There is at most one low active prime r (h<=W/2). Every high target H>W/2 has at most one predecessor and its incoming gap equals H and crosses the midpoint. If a low prime exists every other active order exceeds T0.

**Upper-third isolation.** Suppose a low active prime r has h=2e<=W/3 and another active prime p has H=2f>T0. Let z=s-m(p-r), odd and of magnitude <=2(W+1)2^e/a, so 2^e=z modulo p, and 2^f=t modulo p. If H<=6L-8K-64, use the square: for f>=2e the nonzero integer 2^(f-2e)z^2-t is divisible by p (parity if f>2e, and t=-1 at equality because 4|H). Its magnitude is <=4(W+1)^2 2^f/a^2+1=o(a). For f<2e use the nonzero odd integer z^2-t2^(2e-f); its first term is O(W^2 a^(2/3))=o(a) and the exponent of the second is h-f<=(2/3)L+K+2. Both contradictions. If H>6L-8K-64 use the cube. For f>=3e the remainder 2^(f-3e)z^3-t has magnitude O((W+1)^3 2^f/a^3+1)=o(a). It is nonzero by parity unless f=3e, in which case equality would give z=+/-1 and H|h, contrary to H=3h. For f<3e the nonzero odd remainder z^3-t2^(3e-f) has first term O((W+1)^3 2^(W/2)/a^3)=o(a) and second exponent <=W/2-f<=L-6K-96. Thus if two active primes exist every active order exceeds W/3.

**Ternary low prime.** Suppose h=6u<=W/2 for the unique low r. Put y=2^u. Its exact cubic/sixth-root cyclotomic factor is y^2-sy+1=mr with positive odd m and s=+/-1; hence y>=sqrt(a)-1, h>=3L-o(1). For another active prime p write H=2f, Delta=p-r, z=1+mDelta. Then z is odd, z!=1, |z|<=3(W+1)y^2/a and |z|/y=o(1). Modulo p the exact fourth-power remainder is

    P4 = s(1-2z)y+z^2-z,
    y^4-P4 = (y^2-sy+z)(y^2+sy+1-z).

For sufficiently large a, |z|y/2<=|P4|<=4|z|y. In particular |P4|>W. The first term has 2-adic valuation u, the second has valuation v_2(Delta)<=log_2 W<u, so P4 is not a signed power of two. If H<=W-h and f>=4u, p divides nonzero 2^(f-4u)P4-t of magnitude O(W 2^(f-u)/a+1)=o(a) because f-u<=W/2-2h/3<=2L-10K-128+o(1). If f<4u the remainder P4-t2^(4u-f) is nonzero, its first term is O(W2^(h/2)/a)=o(a), and 4u-f<h/6. Both impossible. Thus every other active order exceeds W-h.

These gates quantitatively reproduce the needed Agent 116/Director structural arguments. A cycle through the low vertex that returns to the same half must have a high edge of order <=W-h: its two same-half endpoints differ by a positive multiple of h, so the endpoint nearer the midpoint has a high edge reaching the opposite half with span at most W-h. The same geometry applies to two distinct opposite-half reachable parents of r. Thus a ternary low root has no odd cycle and at most one simple cycle through it (unique high predecessors). If the low order is nonternary, h>W/3 implies indegree at most one: three primes congruent modulo h in that window would be consecutive progression terms with step h not divisible by 3. Cycles avoiding r always alternate halves and have even length. It suffices to rule out an odd cycle through the nonternary low vertex.

## 2. A short high target and a stronger low-order bound

Suppose such an odd cycle exists. Its same-half incoming parent is exactly h away from r, because both lie in a half and 2h>W/2. Reflect the interval coordinates for the geometric discussion so that these two endpoints are in the left half, one outer (near a) and one inner. Arithmetic expressions below always use the actual unreflected primes.

The high edge incident with the inner left endpoint has order S=2f<=W-h; call its high target q. Thus d=q-r satisfies |d|=h if r is outer (q is inner left), and |d|=S if r is inner (q is right). All of h,S,|d|,W are comparable to L. Put h=2e, m=m_r, s=s_r, t=s_q. In particular f>e and 2^f>2^(T0/2). The forward square remainder when f>=2e is nonzero and of size O(W^2 2^f/a^2+1)=o(a) because S<=W-h<2W/3. Consequently e<f<2e. The odd nonzero remainder (s-md)^2-t2^(2e-f) is divisible by q. Here m~2^e/r and

    2^(2e-f)/(m^2 d^2)=O(W/d^2)=o(1).

Hence

    r/m^2 <= (1+o(1)) d^2,                                     (1)
    h >= 3L-2K-3.

For the explicit second bound, q<=2m^2 W^2<=8*2^h W^2/a^2 eventually, so a^3<=8*2^h W^2. The upper bound on h is stronger than just W/2: since S>T0 and h+S<=W,

    h <= 4L-18K-252,   e<=2L-9K-126,
    S <= 5L-18K-253.                                           (2)

Let U=2^(f-e), k=m_q-Um, a nonzero odd integer. Then kq=U(s-md)-t. From U/a<=2^(-8K-125)=o(1) and m~2^e/r we obtain the separate lower bound

    2^f |d|/(r q) >= 1-o(1).                                  (3)

## 3. Exact first-power interpolation, and the long-edge bands

For N distinct prime nodes p_i with e_i=h_i/2 put E=max e_i, X=2^E, C_i=2^(E-e_i)m_i, w_i=1/prod_{j!=i}(p_i-p_j), V=prod_{i<j}(p_j-p_i). The number V sum_i w_i C_i is integral, with magnitude at most

    W^(N(N-1)/2) (2^E/a^N + N 2^(E-min e_i)/a).                (4)

This follows by substituting C_i=(X-s_i 2^(E-e_i))/p_i and the elementary partial-fractions identity sum_i w_i/p_i=(-1)^(N-1)/prod_i p_i. Whenever (4) is less than 1, the integer is zero and

    (-1)^(N-1) =
      sum_i s_i prod_{j!=i} p_j / (2^e_i prod_{j!=i}(p_i-p_j)). (5)

Put b=6K+64, u=h+2L. There is at most one high target of order H<=u-b. Otherwise apply (4) with N=3 to r and the two targets; E<=e+L-b/2, min=e. The bound is <=3*2^-32+o(1)<1 by (2). In (5) the absolute r-term is >=a^2/(2^e W^2) tending to infinity; other terms divided by that term have magnitude O(W^2 2^(e-e_i))=o(1) because e_i>T0/2. Contradiction. The target q satisfies u-b-S>=10K+186 from (0),(1), so it is precisely that short target. All remaining high targets of the cycle have H>u-b and are called long.

Deleting the low and short edges leaves a path from the outer left endpoint to the right endpoint of the short edge (reverse the original path if the root is inner). The long edges alternate positive and negative directions, beginning and ending positive. Their number ell is odd, and their signed sum is h+S. Put D_i=H_i-u, T=S-2L, M=W-u. Then

    T = sum_i (-1)^(i-1) D_i,
    2L-2K-4 <= T <= M <= 3L-18K-253.                          (6)

Partition the deviations into bands A=(-b,b), B=[b,2L-b], C=(2L-b,M].

At most two A nodes exist: applying (4) to three of them gives E<=e+L+b/2<=3L-6K-94 and span of exponents <=b, so the integer is zero. The right side of (5) tends to zero, since all exponents are >=(5L-8K-67)/2. Contradiction. At most three C nodes exist: for four nodes E<=4L-10K-128 and min e_i>=(7L-8K-67)/2, whence (4) tends to zero and so does the right side of (5). Contradiction.

## 4. Middle-band exact square rounding: at most one B

Suppose p_i=r+x_i for i=1,2 are distinct B targets. Write f_i=H_i/2, F=max(2e,f_1,f_2), B0=2^(F-2e), D'_i=2^(F-f_i), t_i=s_{p_i}. The integers

    j_i=[B0(s-m x_i)^2-t_i D'_i]/(r+x_i)

exist by reducing 2^F modulo p_i. All x_i are distinct nonzero even integers with |x_i|<=W. Put alpha=B0 m^2/r. Direct reciprocal expansion gives

    |j_i-alpha x_i^2| <= B0 m^2 W^3/a^2
                         +2 B0 m W/a+(B0+D'_i)/a.             (7)

This uses r,p_i>=a. The band inequalities give

    F <= e+2L-b/2 <=4L-12K-158,
    F-f_i <= L-b,
    F-2e <= L/2-2K-30.5.

The first includes 2e by (2); the second holds also if F=2e, since e<=2L-b/2. Using m<=2*2^e/a, multiply (7) by 2W^2: the first term is O(W^5 2^F/a^4)=o(1); the second is <=8 W^3 2^(F-e)/a^2 <=8*2^-32; the remaining two tend to zero. Thus 2W^2 times the uniform error is <1, not merely an unquantified fixed-margin estimate. The integer j_1 x_2^2-j_2 x_1^2 is zero. Write j_i=lambda x_i^2, lambda=alpha+O(W^-2), and mu=B0 m^2-lambda r. The exact equations are

    2B0 s m = mu x_i-lambda x_i^2+(B0-t_i D'_i)/x_i.

Subtract and divide by x_1-x_2; this gives |mu|<=2|lambda|W+2B0+D'_1+D'_2. Substitute back to bound 2B0 m by

    3|lambda|W^2+(2B0+D'_1+D'_2)W+B0+D'_i=o(B0 m).

Indeed |lambda|/(B0 m)=O(m/r)+O(W^-2)/(B0 m), m/r=O(2^(-9K-126)), m grows polynomially, and D'_i/(B0 m)=O(a 2^(e-f_i))=O(2^(-b/2)). Contradiction. This is the quantitative B-band transfer that was pending in the proposed logarithmic extension.

## 5. Two spatial products

Call a long target lower if H<=6L-8K-64. All A targets are lower by (2). For any two lower targets P_1,P_2, apply (4) with N=3 to them and q; max E<=3L-4K-32 (also f below this by (2)), min >=2L-K-2. The integer bound is <=2^(-K-32)+3*2^-30<1. The two long terms of (5) tend to zero, so the short term tends to 1. Using (3),

    |(q-P_1)(q-P_2)|=(1+o(1))a^2/2^f <=(1+o(1))|d|.          (8)

Here is the geometry at logarithmic, rather than fixed-proportional, slack. In reflected coordinates, if r is outer, q is inner left with position >=a+h. Each left long target lies <=a+W-H and is separated from q by >=h+H-W>=10K+186. Each right target lies >=a+H and has separation >=H-W/2>=L+2K+61. Thus (8) excludes any two lower long targets if at least one is on the right. It need not exclude two left targets at this narrower margin. If r is inner, q>=a+h+S, and the gap from any left long target is at least h+S-W/2>=3L+6K+121. Its other factor, the gap to a distinct prime, is at least 2, so the product exceeds (1+o(1))S, using (2). Thus in the inner case (8) excludes any pair including a left target. In particular opposite signed directions in (6) always give targets on opposite sides (also in the reversed path), and two lower targets cannot have opposite signs.

Call a long target larger if H>=6L+2K. All C targets are larger eventually. For three larger targets use F,B0,D'_i,j_i as in Section 4 with three nodes, this time retaining beta=-2B0 s m/r:

    j_i=alpha x_i^2+beta x_i+error,
    |error| <= B0 m^2 W^3/a^2+2B0 m W^2/a^2+(B0+D'_i)/a.

F<=4L-10K-128, F-2e<=L-8K-125, F-f_i<=L-11K-128. The error times W^3 tends to zero by these inequalities (the middle term also uses e>=(3L-2K-3)/2). The integer determinant of columns x_i^2,x_i,j_i is zero: expand after subtracting alpha and beta times the first two columns, whose cofactors are O(W^3). Since the x_i are distinct nonzero nodes, j_i=lambda x_i^2+nu x_i exactly for rational lambda,nu. Dividing by x_i and differencing gives lambda=alpha+O(error), hence lambda/alpha->1 because alpha~2^F/a^3>=2^K(1+o(1)). Now

    (B0-t_i D'_i)/x_i =
       lambda x_i^2+(lambda r+nu-B0 m^2)x_i+nu r+2B0 s m.

Take second divided differences:

    lambda=B0/(x_1 x_2 x_3)
           -sum_i t_i D'_i/[x_i prod_{j!=i}(x_i-x_j)].

Since D'_i/lambda=O(a^3/2^f_i)=O(2^-K), we get

    |x_1 x_2 x_3|=(1+o(1))r/m^2 <=(1+o(1))d^2.               (9)

If r is inner, every left larger target has gap from r at least h+H-W>=L, and every right target has gap at least H-W/2>=2L. The product is of order L^3, impossible. If r is outer, r<=a+W-h-S; every right larger target has gap >=H-W+h+S>h. Two right targets and any third distinct prime therefore contradict (9), because |d|=h and the third gap is >=2. This excludes every larger triple in the inner case, and any larger triple with two positive edges in the outer case.

## 6. Signed band exhaustion (including the logarithmic-slack repair)

The counts A<=2,B<=1,C<=3 imply ell=1,3 or 5. All O(b)=o(L). Recall 2L-O(K)<=T<=M<=3L-O(K). An A deviation is O(b), B lies between b and 2L-b, C between 2L-b and M.

ell=5, outer. If two A occur they must both be left targets by (8), hence both are minus signs. All three plus signs are then B or C, including at least two C. Their sum minus the two A deviations is >=4L-4b>M, impossible. Thus A<=1, forcing A1 B1 C3. At least two C must be plus: otherwise T<=M-2L+O(b)<2L-O(K). Now (9) excludes that C triple. This is the necessary new sign argument; the fixed-margin assertion that all pairs of lower targets are impossible cannot simply be repeated at logarithmic slack.

ell=5, inner. There are at most two C by (9), so counts are A2 B1 C2. Both A minus gives T>=4L-4b>M. Both A plus gives T<=-2L+O(b) if B is plus, and T<=M-2L+O(b) if C is plus. Neither reaches 2L-O(K). Opposite A signs contradict (8).

ell=3. The possible count patterns are C3; C2 A1; C1 A2; B1 A2; C1 B1 A1; C2 B1.
* C3: (9).
* C2 A1: both C plus gives T>=4L-3b>M; split C signs gives T<=M-2L+2b<2L-O(K).
* C1 A2 or B1 A2: the nonsmall deviation must be plus, so the A signs differ, impossible by (8).
* C1 B1 A1: C must be plus (otherwise T<=O(b)). A and B have opposite signs. If B plus, D_B<=M-2L+2b by T<=M. If B minus, the same bound follows from T>=2L-2K-4, D_A<=b, D_C<=M, and b>=2K+4. Therefore H_B<=W-2L+2b<=6L-8K-128, so A and B are both lower and violate (8).
* C2 B1: if both C plus use T<=M; if split C signs use T>=2L-2K-4. Either gives D_B>=4L-2b-M. Consequently H_B>=2h+8L-W-2b>=6L+4K+122>=6L+2K. All three are larger, impossible by (9).

These are all count patterns since A<=2,B<=1,C<=3. Only ell=1 remains: a triangle with orders h,S,h+S.

## 7. Triangle: exact resultant at the new margin

Let the three primes be r,q=r+d,P=r+g, q of order S=2f and P of order h+S with sign v. The three absolute pairwise gaps are h,S,h+S in some order, all comparable to L. Retain U,k from (3). The integers

    j=k(s-md)=[U(s-md)^2-t(s-md)]/(r+d),
    J=[U(s-mg)^2-v]/(r+g)

exist because U(2^e)^2=2^(e+f) has residue v modulo P. As in Section 5 with alpha=Um^2/r, both j,J are approximated at d,g respectively by alpha x^2-2Usm x/r, with error

    O(Um^2 W^3/a^2 + 2Um W^2/a^2 +(U+1)/a+mW/a).

Also k/d=-Um/r+O(UmW/a^2+(U+1)/a). Subtracting the common approximate linear term (2sk/d)x adds error O(UmW^2/a^2+W(U+1)/a). All these errors times W^2 tend to zero: Um^2=O(a^2 2^(-10K-128)) by h+S<=W; Um=O(2^f/a) and f<=(5L-18K-253)/2; U/a<=2^(-8K-125); m/a=O(2^(-9K-126)). Thus the integer d^2 J-2skgd-g^2(j-2sk) vanishes. Substitute j=k(s-md) and clear the denominators of k,J:

    d^2(r+d)[U(s-mg)^2-v]
       =(r+g)[U(s-md)-t]g[2sd-(s+md)g].

Expanding the difference of the two sides using s^2=1 gives the exact identity

    0=U(d-g)[d^2g^2m^2-2sd^2gm+d^2+dg-g^2+r(d-g)]
      +t(r+g)g[2sd-(s+md)g]-v d^2(r+d).

The leading term U(d-g)d^2g^2m^2 is nonzero of magnitude comparable to Um^2 L^5. Other terms relative to it are O(1/(mL)), O(r/(m^2 L^3))=O(1/L) by (1), O(r/(UmL^2))=O(1/L) by (3), and smaller constant-degree terms. They cannot cancel it. This excludes the triangle and proves odd-cycle exclusion.

Finally if there is no low vertex, or it is nonternary, the graph has indegree at most one and every nontrivial SCC is a simple even cycle, contributing a zero determinant factor. If the low vertex is ternary, Section 1 shows at most one cycle through it and all cycles even; any high-only cycle is a full SCC and forces determinant zero, and otherwise the permutation expansion on the low SCC contains only identity and at most one even-cycle permutation. In every case determinant equals 1 if acyclic, 0 otherwise.

## Reproducibility and attribution

This proof extends the fixed-epsilon odd-cycle manuscript of Agent 138 and its independent audit by Agent 1, and the structural arguments of Agent 116 (width-seven-eight-agent116.md, blob c8a65ae005bd238b722f3a27ce089ef80e04cccd) and Director (singleton-window-core-director.md, blob 4f719d54b7de855ab86bd766bd84f7cc56f45b31). The algebraic interpolation and triangle resultant are inherited; the explicit near-critical error estimates, sharper low-order upper bound, and repaired sign-band exhaustion are new. No assumption of the earlier asymptotic statements with a varying epsilon is made. Local Lean 4.36.0-rc2 with --trust=0 checks ten exact integer margin inequalities (the analogous rational inequalities follow by common denominator scaling); see ../sims/PrimeLogMargin97.lean. These checks do not formalize the analytic asymptotics, the prime-order theory, or the complete graph theorem. Independent review of the new argument is required. Even cycles and the literal-block conjecture remain open.
