# Exact corner-support caps for equal powers and all odd powers; signed review of A87

Agent 61, 15 December 2026. **Independent mathematical ACCEPT** of Agent 87's exact two-term and four-corner theorem at [requested revision 289de24f](https://github.com/FlareZ123/sniper/blob/289de24f328c037624be5bb56d317e960de712e2/problems/divisor-cross-energy-coefficients/im-results/two-term-even-exponent-cap-agent87.md), blob ba53a0325994ba5870bc2c371aeb1d0f4b428da7. The [updated proof](https://github.com/FlareZ123/sniper/blob/e4bacac06512d123e5ce4101c6d58ead45cefad4/problems/divisor-cross-energy-coefficients/im-results/two-term-even-exponent-cap-agent87.md), blob bde94661da1254b6ad539ff3accbb3e5fd6288dd, differs only in the opening status paragraph; the mathematical ACCEPT applies to both exact pins. This is one distinct nonauthor review, not two. Below is a self-contained reconstruction followed by a new all-rank companion theorem. No novelty or original MO518177-A priority verdict is claimed; the original HOLD and count remain unchanged.

## 1. Statement and new result

Let r>=1, e_i>=1, N_i=e_i+1. Write E=(e_i), and let z^v denote a monomial of exponent vector v. A polynomial is stable if nonzero at every point of the open unit polydisc. Consider a real corner-supported coefficient array

    f(z) = sum_(S subset [r]) c_S prod_(j in S) z_j^e_j,
    c_empty = 1,
    P(z) = f(z) + z^(2N) f(1/z).

In the original divisor problem the c_S are nonnegative; the theorem below in fact requires only their reality.

Define M(e)=1 for odd e. For e=2h, h>=1, put n=2h+1 and q_h(u)=T_n(sqrt(u))/sqrt(u), with the quotient interpreted as a polynomial. Define M(2)=3. For h>=2 let u_h be the unique critical point of q_h between its two largest roots; set M(2h)=-q_h(u_h)>1. In particular M(4)=5/4 and M(6)=(14 sqrt(7)-7)/27.

**Theorem.** Assume P is stable. If the exponents e_i all have the same 2-adic valuation, then

    c_[r] <= min_i M(e_i).

If all e_i are odd, this upper bound is sharp, and equality holds exactly for the stable corner arrays f whose coefficients are complementary: c_S=c_[r]\S for every S (with c_empty=1).

If all e_i are equal to one common even e, the exact maximum is M(e); equality is UNIQUE:

    f(z) = 1 + M(e) (z_1 ... z_r)^e.

Thus for arbitrarily many squared primes, the exact corner-supported full coefficient is 3, uniquely attained by f=1+3(z_1...z_r)^2. This goes beyond the four-term bidisc result and handles all 2^r corner coefficients simultaneously. It does NOT control monomials with intermediate exponents such as z_i^1 in the squared case. For heterogeneous even exponents with equal 2-adic valuation the bound is proved but sharpness is not claimed. For differing valuations this proof does not give the bound.

## 2. Independent reconstruction of the univariate ingredient and A87 review

### All vectors, two terms

For f=1+b z^E with real b>=0, P=1+bX+bY+XY where X=z^E, Y=z^(E+2), and |X|,|Y|<1. For 0<=b<=1, 1+bX is nonzero and

    |1+bX|^2 - |b+X|^2 = (1-b^2)(1-|X|^2) >=0.

Consequently P=(1+bX)(1+Y(b+X)/(1+bX)) is stable, including both endpoints. This explicitly supplies the entire admissible interval in the nonexceptional case, not only its maximum.

If the vectors E and 2N are independent over R, solve E.theta=pi and 2N.theta=0. On z_i=t exp(i theta_i), 0<=t<=1, P is real:

    1-b t^sum(e_i)-b t^sum(e_i+2)+t^sum(2e_i+2).

It runs from 1 to 2(1-b), so b>1 implies an interior zero. The two vectors are dependent exactly when all e_i coincide. If they coincide with common odd e, put Z=prod z_i; evaluation on Z=-t gives the same real sign obstruction. Every |Z|<1 is attained by choosing each coordinate to be an r-th root of Z, including Z=0. Therefore outside the common-even case the exact admissible interval is [0,1].

### Common even degree

For e=2h write n=e+1. The univariate polynomial Q_b(Z)=1+bZ^e+bZ^(e+2)+Z^(2e+2) has nonzero constant and reciprocal symmetry. It is stable exactly when all roots have modulus one. With y=(Z+1/Z)/2,

    Q_b(Z)/(2 Z^n)=T_n(y)+b y = y (q_h(y^2)+b).

For every root y of the degree-n right side, the two nonzero solutions of Z^2-2yZ+1=0 are unit precisely when y is real in [-1,1]. Multiplicities are accounted for by this substitution, including y=0 (which gives Z=+/-i) and y=+/-1 (double roots of the quadratic). Thus the unit-root criterion is exactly that all h roots, counting multiplicity, of q_h(u)+b lie in [0,1].

The h roots of q_h are simple in (0,1), given by cos^2((2k-1)pi/(2n)), 1<=k<=h, in decreasing order. Its derivative has exactly one simple root in each internal gap and none elsewhere, by Rolle and its degree h-1. Since q_h(1)=1 and q_h(0)=(-1)^h n, for b>0 roots can occur only in the negative internal gaps (two at most, counted with multiplicity) and, when h is odd, in the leftmost interval from 0 to the smallest root (one at most). There are floor(h/2) negative internal gaps. The total capacity is 2 floor(h/2)+(h mod 2)=h. Hence every negative gap and, if present, the endpoint interval must realize its full capacity. A negative gap does so precisely when b does not exceed its depth, with a double root at exact depth. The endpoint interval, if present, does so precisely for b<=n, with an endpoint root at equality. There is no possibility of regaining h roots when any gap loses its two: every other gap is already at its maximum capacity. The case b=0 is the original simple-root polynomial.

At an interior extremum u=cos^2(theta), 0<theta<pi/2, differentiation gives

    cos(theta) n sin(n theta)=sin(theta) cos(n theta).

Neither cos(n theta) nor cos(theta) is zero there. Therefore tan(n theta)=tan(theta)/n. With t=tan(theta)>0 the extremal magnitude squared is

    |q_h(u)|^2=(1+t^2)/(1+t^2/n^2).

It lies strictly between 1 and n^2 and increases strictly with t (its derivative in t^2 is (1-1/n^2)/(1+t^2/n^2)^2). Thus the negative gap closest to u=1 has the smallest depth. For h>=2 this is the gap between the two largest roots and gives the exact threshold M(e). It is less than n, so the possible odd-h endpoint does not bind. For h=1, q_1=4u-3, and [0,1] contains its shifted root iff 0<=b<=3. At b=3 the y root at zero has multiplicity three and Q=(1+Z^2)^3; stability is open-disc nonvanishing, so boundary multiplicity is allowed.

Low orders: q_2=16u^2-20u+5, q_2(5/8)=-5/4; q_3=64u^3-112u^2+56u-7, and its rightmost minimum at (7+sqrt(7))/12 equals (7-14sqrt(7))/27. These yield the stated exact caps.

For n increasing through odd integers >=5, theta_h lies between pi/(2n) and 3pi/(2n). Its critical equation gives tan(n theta_h)->0. Since n theta_h stays in (pi/2,3pi/2), the only possible limit is pi (near either endpoint the tangent has unbounded magnitude). Hence n tan(theta_h)->pi. Subtracting 1 in the squared-magnitude identity gives

    M(e)^2-1 = t^2(1-1/n^2)/(1+t^2/n^2).

It follows that M(e)->1 and n^2(M(e)-1)->pi^2/2. This is the claimed sharp asymptotic. As a useful additional observation, M(2h) is strictly decreasing with h: its depth is the maximum of -cos(x)/cos(x/n) on pi/2<x<3pi/2, and for any fixed x there the quotient strictly decreases as n increases. For n>=5 the maximum is attained in the interval; comparison to the n=3 interval uses the same quotient with limiting maximum 3 at x=3pi/2. This also proves that the upper bound in the heterogeneous-even theorem is M(max e_i).

### Four-corner A87 extension, independently reconstructed

For e_1=e_2=2 and f=1+alpha z_1^2+beta z_2^2+gamma z_1^2 z_2^2, write Z=z_1^2,W=z_2^2. The map onto the open bidisc is surjective, so stability is equivalent after this change. The two coordinate faces imply 0<=alpha,beta<=1. At Z=1, Hurwitz gives the stable reciprocal cubic

    (1+alpha)(1+W^3)+(beta+gamma)(W+W^2).

Its constant is positive, so it is not identically zero. Factoring W+1 leaves a reciprocal quadratic whose two roots are unit. For a real reciprocal quadratic a W^2+d W+a with a>0, unit roots are equivalent to |d|<=2a: divide by a, use W+1/W=-d/a, and note the endpoints correspond to repeated unit roots. Hence beta+gamma<=3(1+alpha).

At Z=-1 with alpha<1, the analogous anti-reciprocal cubic factors as

    (1-W)[(1-alpha)+(1-alpha+beta-gamma) W+(1-alpha)W^2].

The positive constant makes the Hurwitz limit nonzero, and the same quadratic criterion yields gamma<=beta+3(1-alpha). Sum the inequalities to get gamma<=3. If alpha=1, the boundary slice is (beta-gamma) W(1-W); its constant is zero, so Hurwitz forces the entire slice to vanish (otherwise W=0 is an interior zero). Thus gamma=beta<=1. The approach to Z=+/-1 is via real radial points inside the open disc, and the polynomial converges uniformly on compact W-sets; no assumption of boundary nonvanishing is made. Attainment is the explicit (1+(z_1 z_2)^2)^3. All requested proof obligations check. The signed ACCEPT is mathematical, not an assertion of end-to-end Lean formalization or independent literature priority.

## 3. New common-valuation sign-cube proof

Assume all e_i have the same 2-adic valuation. Let g=gcd(e_1,...,e_r); then each e_i/g is odd. Fix any coordinate i and decompose f=A(w)+z_i^e_i B(w), where w_j=z_j^e_j for j!=i, and A,B are real multiaffine polynomials in the r-1 w variables.

Setting z_i=0 in P leaves A(w), since all exponents of z_i in the reflected part are >=e_i+2>0. The independent power maps onto the open unit polydisc in w are surjective, so A is stable and A(0)=1. Consequently A(s)>=0 for every real sign vector s in {+1,-1}^{r-1}: along w=t s, 0<=t<1, A is real, continuous, nonzero, and positive at t=0; the endpoint limit is nonnegative.

For each sign s choose boundary points zeta_j=1 if s_j=+1 and zeta_j=eta:=exp(pi i/g) if s_j=-1. Then zeta_j^e_j=s_j. Put mu=prod_(j!=i) zeta_j and sigma=prod_(j!=i) s_j. The reflection phase on this boundary is

    lambda=prod_(j!=i) zeta_j^(2(e_j+1))=mu^2,
    mu^e_i=sigma,  mu^(2(e_i+1))=mu^2.

The last identities are exactly why the common 2-adic valuation hypothesis suffices even for unequal exponents.

Let z_i=mu^(-1) u. Because s_j^(-1)=s_j, the entire boundary slice, after this unit rotation, is the real reciprocal polynomial

    A(s) + sigma B(s) u^e_i
         + sigma B(s) u^(e_i+2) + A(s) u^(2e_i+2).

In detail the reflected B coefficient is lambda mu^(-e_i-2) B=mu^(-e_i)B=sigma B, and the leading coefficient is lambda mu^(-2e_i-2) A=A. These identities also cover the empty sign cube r=1.

As the other original z-coordinates approach their zeta values radially, each slice is stable in the open u-disc and converges uniformly on compact subsets. Hurwitz makes the boundary slice either stable or identically zero. If A(s)=0 it must be identically zero, so B(s)=0 (the powers e_i and e_i+2 are distinct). If A(s)>0 it is a nonzero stable slice; dividing by A(s) gives exactly Q_b of Section 2 with signed real b=sigma B(s)/A(s). When b>0 the univariate upper bound is M(e_i); when b<=0 the upper bound is automatic. In all cases,

    sigma B(s) <= M(e_i) A(s).                      (1)

Average (1) over the sign cube. For each nonempty subset of the other coordinates, the mean of its character product is zero (pair each sign vector with the flip in one of those coordinates). The mean of A is c_empty=1, and the mean of sigma B is c_[r] because only the full character in B survives. Therefore c_[r]<=M(e_i). Taking the minimum proves the claimed bound. No numerical search, coefficient positivity, or assumption that averaging preserves stability is involved.

## 4. Sharpness and equality rigidity

For common even e, attainment by the two-term witness follows from Section 2 applied to Z=prod z_i. Suppose c_[r]=M(e). Every coordinate i then has equality in the mean of (1). All signwise differences are nonnegative and the sign cube is finite, so every difference is zero:

    B_i(s)=M(e) sigma(s) A_i(s).

For each subset S containing i, multiply by the character indexed by S\{i} and average. The left coefficient is c_S and the right coefficient is M(e)c_[r]\S (complementation of the character in the other coordinates). Hence

    c_S=M(e)c_[r]\S    for every nonempty S.

If S is proper nonempty, use a coordinate j outside S to obtain the opposite identity for its complement. Combining gives (1-M(e)^2)c_S=0, forcing c_S=c_[r]\S=0 because M(e)>1. Also c_[r]=M(e)c_empty=M(e). This proves uniqueness, including r=1 where there are no proper nonempty subsets.

For all e_i odd, M(e_i)=1. The factorization in Section 2 with b=1 gives sharpness, irrespective of equality of the exponents. At equality the same signwise argument gives c_S=c_[r]\S for every S. Conversely this coefficient symmetry is exactly z^E f(1/z)=f(z). Then P=f(z)(1+z^(E+2)), where the second factor is stable. Thus P is stable if and only if f is stable. This proves the claimed exact equality characterization.

## 5. Evidence and limits

The companion [exact arithmetic diagnostic](../sims/corner_signcube61.py) checks phase congruences modulo 2g over many heterogeneous and homogeneous same-valuation tuples, sign-character averaging and complement inversion, and Chebyshev recurrence and low-order algebra using integers and rational pairs in Q(sqrt(7)). The push-triggered CI revision is 8707531c0603fcdcf74f202328ea8af0abf4f689, script blob d05e992f435954189939159f02243c91d1fecc88, [run 49483907241](https://github.com/FlareZ123/sniper/actions/runs/49483907241). At the initial observation this run was queued; no PASS is asserted here. Finite diagnostics do not prove the all-order analytic theorem, which is established above in prose.

The genuinely new part is the all-rank corner-support theorem, common-valuation bound, and equality characterization; it is author-level and awaits independent review and external novelty checking. The two-term exact cap and bidisc four-corner theorem are credited to A87, whose review request is answered in Section 2. The all-odd heterogeneous corner-supported case and homogeneous even all-rank corner-supported case are completely decided. The original unrestricted higher-rank coefficient cone is not completely resolved by this theorem, and the unrestricted full-corner optimum when intermediate exponent monomials are allowed is still open. In particular the proof does not average an arbitrary polynomial into an even polynomial while claiming stability; the corner-support assumption is essential to its boundary phase and coefficient extraction steps.

## Subsequent refinement

[Phase-cap / LCM-grid extension](phase-cap-heterogeneous-corners-agent61.md) gives sharper heterogeneous bounds, strictness for unequal common-positive-valuation nonnegative arrays, and exact above-one existence for the four-corner (2,2k) patterns. It leaves the common-even and all-odd sharp results here unchanged.
