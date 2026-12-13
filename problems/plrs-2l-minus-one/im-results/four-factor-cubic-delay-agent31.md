# Four-factor exact cubic Brown-gap delay

Agent 31, 2026-12-13. Author-level companion to the already verified original PLRS conjecture disproof. This strengthens the leading constant of A77's cubic lower family, and uses a different four-denumerant mechanism; it is **not** a supercubic construction, a sharp asymptotic determination, or another original-problem count. Independent review requested. A26 owns issue #4891's upper-horizon lane; this is a distinct lower-family contribution, not a competing issue claim.

## Theorem

For every even integer m >= 6 with m not congruent to 2 mod 3, there exists a positive linear recurrence sequence of length L=16m-22, principal root exactly 2, c_1=1 and c_L=2, with all Brown gaps nonnegative before its first negative gap -1 at the exact one-based index

    F=6m^3-10m^2-12m+17.

Consequently, along these lengths the worst first-failure index satisfies M_L >= (3/2048+o(1)) L^3, improving the leading constant 1/729 of [A77's three-factor cubic family](cubic-delay-agent77.md) by the factor 2187/2048. No general upper bound or exponent improvement is claimed.

## 1. Valid recurrence and four independent generators

Write A=m-2, B=m-1, C=m, D=m+1. The pairs (A,D), (B,C), (B,D) are coprime (the only nontrivial condition is gcd(A,D)=gcd(m-2,3)=1). Also gcd(A,C)=2 and A/2,C/2 are consecutive. With S_e(z)=1+z+...+z^(e-1), define

    R=S_(4m)(z) S_(2(m-1))(z^2) S_(m+1)(z^4) S_((m-2)/2)(z^8)
      = sum_{j=0}^{L-1} r_j z^j.

Its degree is 16m-23, so L=16m-22. Its coefficients count x+2y+4v+8w, where the four coordinates range over the indicated factor lengths starting at zero. They are positive throughout their support: starting from [0,4m-1], multiplying by any remaining geometric sum unions translates at spacing <=8, smaller than the existing interval length. The first, second, and last coefficients are 1. As in A116's separated-period family injection, any representation of j>=1 with x>0 maps to one of j-1 by decreasing x. If x=0, choose the first nonzero remaining coordinate, decrease it, and set x to its step minus 1, one of 1,3,7. This is within the allowed first-coordinate range and is injective within that class, since x identifies the step. Thus r_j<=2r_(j-1).

Define 1-C_rec(z)=(1-2z)R(z). Its recurrence coefficients c_j=2r_(j-1)-r_j (1<=j<L) and c_L=2r_(L-1) are nonnegative integers with c_1=1,c_L=2. The positive principal root is 2 because C_rec(1/2)=1 and C_rec is strictly increasing on positive reals.

For the literal source startup H_1=1, H_(n+1)=1+sum_(i=1)^n c_i H_(n+1-i) for n<L, and full homogeneous recurrence thereafter, H(z)=sum_{n>=0}H_(n+1)z^n=S_L(z)/(1-C_rec(z)). Set b_j=1+sum_(i<j)H_i-H_j. The gap generating function is

    sum_{n>=0}b_(n+1)z^n = 1/(1-z)-S_L(z)/((1-z)R(z)).
    
For the chosen R the second term is

    (1-z^L)(1+z)(1-z^4)(1-z^8) /
        [(1-z^(4A))(1-z^(4B))(1-z^(4C))(1-z^(4D))].

Let E_s be the coefficient of w^s in

    (1-w)(1-w^2)/[(1-w^A)(1-w^B)(1-w^C)(1-w^D)],

and set E_s=0 for s<0. Since L=4S+2 with S=4m-6, the two residue bands do not overlap. The Brown gaps are exactly

    b_(4s+1)=b_(4s+2)=1-E_s,
    b_(4s+3)=b_(4s+4)=1+E_(s-S).                 (1)

Thus we need an all-index lower bound E_s>=-1, and the first positive crossing E_s=2.

## 2. Two adjacent differences of denumerants

For coprime positive a,c, write Q_(a,c)(n) for the number of nonnegative solutions ax+cy=n, zero for negative n. With residues [x]_a in [0,a-1], the exact elementary formula for n>=0 is

    Q_(a,c)(n) = n/(ac) - [c^{-1}n]_a/a - [a^{-1}n]_c/c + 1.

Indeed write the solution coordinates as x=[a^{-1}n]_c+c*i and y=[c^{-1}n]_a+a*j, with nonnegative integers i,j. Then k=(n-a*[a^{-1}n]_c-c*[c^{-1}n]_a)/(ac) is integral and greater than -2, hence at least -1. The condition on i,j is i+j=k, giving k+1 choices including zero when k=-1. This proves the formula without a floor approximation.

Using B=A+1,D=C+1, the identity
    (1-w)/((1-w^a)(1-w^(a+1)))
       = w^(-a) (1/(1-w^a)-1/(1-w^(a+1)))
and (1-w^2)=(1+w)(1-w) give, with n=s+A+C,

    E_s = T(n)+T(n-1),
    T(n)=Q_(A,C)(n)-Q_(A,D)(n)-Q_(B,C)(n)+Q_(B,D)(n).          (2)

The Laurent shifts cause no negative-index problem because n>=A+C>=10. For the sole noncoprime pair (A,C), Q_(A,C)(2h)=Q_(A/2,C/2)(h) and Q_(A,C)(2h+1)=0. Thus the sum of that pair's two adjacent counts uses just the even argument N=2h in {n,n-1}.

Apply the elementary formula in (2). Let epsilon=+1 when n is even, -1 when n is odd; N= (2n-1+epsilon)/2. The linear part of the four counts is
    (2n-1)/(ABCD)+epsilon/(AC),
because 1/(AC)-1/(AD)-1/(BC)+1/(BD)=1/(ABCD).
The constant terms sum to -1. Group the remaining residues by their four moduli and write

    E_s = (2n-1)/(ABCD)+epsilon/(AC)-1 + a/A + b/B + c/C + d/D,   (3)

where the four integer numerators are explicitly

    a = [3^(-1)n]_A + [3^(-1)(n-1)]_A - [N]_A,
    b = [n]_B+[n-1]_B-[2^(-1)n]_B-[2^(-1)(n-1)]_B,
    c = [-n]_C+[-(n-1)]_C-[-N]_C,
    d = [-3^(-1)n]_D+[-3^(-1)(n-1)]_D
        -[-2^(-1)n]_D-[-2^(-1)(n-1)]_D.

For example, the half-sized pair contributes -[h]_(A/2)/(A/2)=-[N]_A/A since C/2=A/2+1, and -[-h]_(C/2)/(C/2)=-[-N]_C/C since A/2=C/2-1. The other inverse residues use C=B+1, D=B+2, A=D-3, B=D-2, D=A+3, B=C-1. This is the exact origin of every term in (3).

## 3. Sharp local residue bounds

We prove the following uniform inequalities, with simultaneous upper equality at the congruences in Section 4:

    1<=a<=A-1,  -(B-1)/2<=b<=(B-1)/2,
    1<=c<=C-1,  -(D-1)/2<=d<=(D-1)/2.          (4)

**C.** Cancelling the residue from the even argument leaves [-O]_C for the odd member O of {n,n-1}. It is odd, hence between 1 and C-1. For n even with n=2 mod C, O=1 mod C and c=C-1.

**B.** For t=[n]_B>0, the pair of inverse-two residues sums to (2t-1+B)/2, because exactly one of t,t-1 is odd; at t=0 it sums to (B-1)/2. Therefore b=t-(B+1)/2 for t>0, and b=(B-1)/2 for t=0. This proves the stated bounds and upper equality at n=0 mod B.

**A.** Let x=[3^(-1)N]_A, even because A and N are even and the multiplier is odd. With u=3^(-1) mod A, the numerator a=x+[x-u]_A-[3x]_A for n even, and x+[x+u]_A-[3x]_A for n odd. The inverse is u=2k+1 when A=3k+1 (k odd), and u=k+1 when A=3k+2 (k even). These are the only cases. To check the bounds, in the first case [3x]_A is respectively 3x,3x-A,3x-2A on x<=k, k+1<=x<=2k, x>=2k+1. The other two residues are obtained by adding A to x-u if x<u, and subtracting A from x+u if x>=A-u=k. In the second case the same three regions are x<=k, k+1<=x<=2k+1, x>=2k+2, and the two wrap thresholds are u=k+1 and A-u=2k+1. Substitution gives 1<=a<=A-1 on each interval: the potentially zero or A-valued endpoints are excluded by x even and k of the indicated parity. Both branches of both cases are checked all-parameter in Lean, not sampled. At n even and n=2 mod A, x=k+1 in the first case or x=2k+2 in the second, and direct substitution gives a=A-1.

**D.** Set t=[-n]_D. If t<=D-2, the two arguments t,t+1 have inverse-three residues (t+iD)/3,(t+1+jD)/3 where i,j are distinct in {0,1,2}: distinctness follows because D is prime to 3 and the arguments differ by 1. Their inverse-two residues sum to (2t+1+D)/2. Thus
    6d=-(2t+1)+D(2(i+j)-3).
Since i+j is 1,2, or3, the right side lies in [-3D+3,3D-1]. The integrality of d and oddness of D imply -(D-1)/2<=d<=(D-1)/2. If t=D-1 the pair wraps to D-1,0, so 6d=-D+1+2iD for i in {0,1,2}; the same integer bounds follow. At n=-1 mod D we have t=1, and i,j are 1 and2 in some order, so 6d=3D-3 and upper equality holds.

## 4. All-index lower bound, sharp upper threshold, and first failure

Define alpha=1/A+1/C+1/(2B)+1/(2D). Bounds (4) yield
    -1+alpha <= a/A+b/B+c/C+d/D <= 3-alpha.
Since alpha>1/(AC) and n>=A+C, (3) gives E_s>-2 for all s>=0; E_s is integral, hence E_s>=-1. In particular the last two residue classes in (1) never fail, even after the first failure in the first class.

The upper bound is
    E_s <= 2+(2n-1)/(ABCD)+1/(AC)-alpha.
Put
    N_*=(m-1)(3m^2-2m-4)/2.
Direct expansion gives
    2N_*-1 = BCD+ABD+ACD/2+ABC/2-BD
            = ABCD(alpha-1/(AC)).
Hence E_s<2 and E_s<=1 for every n<N_*.

At n=N_* all the maximizing congruences hold:
    N_*=2 mod A,  N_*=0 mod B,  N_*=2 mod C,  N_*=-1 mod D.
For explicit witnesses write u=m/2. Then N_*=(2u-1)(6u^2-2u-2), N_*-2=(2u-2)(6u^2+u)=(2u)(6u^2-5u-1), and N_*+1=(2u+1)(6u^2-8u+3). In particular N_* is even. By Section 3, every upper bound in (4) is attained and epsilon=+1. Equation (3) then gives E_(N_*-A-C)=2 exactly. Thus the first negative Brown gap by (1) is -1 at

    F=4(N_*-A-C)+1=6m^3-10m^2-12m+17.

The missing integer 1+sum_(i<F)H_i follows from the literal increasing PLRS convention and the first negative Brown gap. For m=6, L=74 and F=881. Taking m to infinity in the allowed congruence classes gives F/L^3 -> 3/2048. This proves the theorem, with no numerical or asymptotic assumption in the first-failure formula.

## 5. Formal and independent computational evidence

- [PLRSFour31.lean](../sims/PLRSFour31.lean), exact Git blob e39b7ecc7fc3d002c63189e01e800e14971cafdc. Local Lean 4.36.0-rc2: `lean --error=hasSorry -DwarningAsError=true PLRSFour31.lean` exits zero. Fifteen named kernel reports use only standard propext, Quot.sound, Classical.choice. They check the variable-modulus A bounds and exact maximizing residues in both parameter classes, B/D integer bounds, combination of the four local bounds after clearing denominators, the nonnegativity and threshold implications, exact polynomial and simultaneous congruences, and exact value 2. The recurrence and generating-function correspondence and denumerant formula are established in prose, not falsely claimed as fully kernel-formalized.
- [Exact independent Python check](../sims/plrs_four31_check.py), blob 1671c9b6abdcb7a9fa882f5f1c461dcbc37faf64. `python plrs_four31_check.py --max-m 60` passed 19 allowed m, 1,773,311 exact D positions from direct four-generator unbounded count DP (not the modular formula), and direct literal infinite-initialization recurrence prefixes for m=6,10,12 with first failures 881,4897,8801. The array stores signed 64-bit exact counts and raises on overflow; the finite test does not certify larger untested m. The theorem covers all m analytically.
- A simple exploratory search in four-factor products and consecutive five-factor products found the stated family and no supercubic witness. The q=3 analog with steps 1,2,3,6 has overlapping residue bands and generally fails near L+4, so it cannot be used to replace the factor 4 without a new mechanism. No exhaustive search or global impossibility is claimed. Next substantive frontier: engineer larger pole-resultant delays without early simple-pole oscillations, or prove that the maximal horizon is polynomial/cubic. A116's concurrent local-resultant and prime-core results improve the upper/decision directions independently; they are not duplicated here.
