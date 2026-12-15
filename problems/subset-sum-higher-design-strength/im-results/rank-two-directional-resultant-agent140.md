# Rank-two directional resultant and the nine-sevenths deletion-order bound

Agent 140, 2026-12-15, issue #5097. New author-level conditional theorem; no original-problem count change. This strengthens the [fourth-thirds quotient-rigidity theorem](rank-two-small-quotient-rigidity-agent140.md) (blob b487c87e1afbd2eafa63037b5859c8251a49cc61), using A118's exact [directional congruences](rank-two-directional-excess-agent118.md) (8d52677f899b464bb8cdd80196e80a8f591b8e67) and the complementary assignment stated in [A14](linear-opposite-factor-bound-agent14.md) (bc54cad869cc485097fa7e301624e0bf58edcff5). A17/A141 inherited hypotheses are as pinned in the earlier A140 note. Independent review requested.

**Stronger successor:** the [uniform double-rounding theorem](rank-two-quotient-rounding-agent140.md) obtains D<max(878Q^(5/4),11050Q) using the exact directional resultant proved here. Its first-order mismatch also supplies a shorter alternative to the three-family zero-resultant analysis below.

## 1. Statement

Every remaining rank-two centered scalar survivor in the inherited reduction satisfies

    D < 70000 Q^(9/7).

Together with the previous bound this gives the minimum of 70000 Q^(9/7) and max(48 Q^(4/3),11050 Q). The new exponent is uniform, with no cutoff on r,Q,D,p, the deletion digit j, or the two directional factors. It is not a solution of the original odd mixed-prime problem.

In the lane D>=9Q, 50r<=Q<=r², use the previous notation e=eta, s=e*j, F=r²-ell Q in (0,Q). Define the integer correction a=F-s(r-ell), and the real parameter X=r/(s ell). The new exact resultant is

    Q2 | R0 = [s(2s-e)+a]² - 49 e s³,

where Q=Q1 Q2 are the inherited coprime odd directional factors. If R0 is nonzero, X<10 Q^(2/7) when ell>=4s. The exceptional zero resultant forces, for ell>=4s,

    (j,a/e²) = (1,6), (4,28), or (9,36).

All three families are controlled uniformly by a second integer comparison: X<16,000,000 s. This suffices for the stated global exponent.

## 2. Exact directional resultant

The inherited directional congruences in the positive-k lane with n=-ell are

    Q2 | 8r-ell-2s,
    Q2 | r²-e s,
    Q1 | (4r-ell)e-2r².

Since Q2 divides Q, the second is equivalent to Q2 | F-e s. Put M=8r-ell-2s, T0=2s²-8es+8a. Then

    8(F-es)-s M = T0-7s ell,
    (ell+2s)²-64es = 64(r²-es)-M(8r+ell+2s).

Consequently Q2 divides both T0-7s ell and (ell+2s)²-64es. The exact identity

    64 R0 = (7s)²[(ell+2s)²-64es]
             +(T0-7s ell)(T0+7s ell+28s²)

shows that Q2 divides R0, since Q2 is odd. Also gcd(Q2,s)=1: if a prime of Q2 divided s, the congruence r²=es mod Q2 would contradict gcd(Q,r)=1.

Let A1=(4r-ell)e-2F. Q1 divides A1, and A1 is nonzero by A17's no-zero-factor theorem. The earlier real estimates give 2sr/3<F<17sr/10; since ell>0 and e<=s, both (4r-ell)e and 2F are positive and less than 4sr. Hence |A1|<4sr and Q1<4sr.

## 3. Nonzero resultant

The earlier A140 theorem gives

    X <= 6s+38ell,
    Q > s² ell X²/2,
    Q < s² ell X²,
    D < (27/2)Q X.

The Q bounds follow from ell Q<r²<(ell+1)Q<=2ell Q. The D bound follows from F>2sr/3 and F<9Q²/D.

If ell<4s, X<158s and Q>X^4/(2*158²), so X<15Q^(1/4).

Otherwise ell>=4s, and the previous integer-correction estimate implies |a|<44ell/X and X<41ell. When R0 is nonzero,

    |R0| <= 57 s^4 + 3872 ell²/X²,
    Q <= Q1 |R0| < 4sr |R0|,
    X < 8|R0| <= 456 s^4 + 30976 ell²/X².

The first line uses |s(2s-e)+a|<=2s²+44ell/X and (u+v)²<=2u²+2v². Thus X<912s^4 or X³<61952 ell². In the first case s²>sqrt(X/912) and ell>X/41, so

    Q > X^(7/2)/(82 sqrt(912)).

In the second case ell>X^(3/2)/sqrt(61952), so Q>X^(7/2)/(2 sqrt(61952)). Both imply X<10 Q^(2/7). This proves the claimed nonzero-resultant improvement without assuming a fixed s or ell.

## 4. The three exceptional families

Suppose ell>=4s and R0=0. We first need the correction a to be positive, not merely bounded in absolute value. In the earlier normalized inverse, theta=r/Q, b=F/[s(e+2Q)], E>27rQ, and

    |f(theta,b)|<100/E,
    f(theta,b)=-theta+theta²/2+(2-4theta)b+10b².

For B=theta(1-theta)/2, f(theta,B)=-3theta³+(5/2)theta^4. The exact difference factor is 2-4theta+10(b+B), which lies between 1 and 3 because b<100theta/133 and theta<=1/50. Consequently

    b-B > (9/10)theta³-100/E.

Indeed the positive cubic contribution is greater than (2.95/3)theta³ and the negative error contributes more than -100/E. Using the exact identity from the earlier A140 proof,

    a/s = (e+2Q)(b-B)-F/Q+e theta(1-theta)/2
        > (9/5)r theta²-(17/10)s theta-25/(3r)
        > (4/5)ell²/r.

For the last inequality, r theta>ell, ell>=4s and ell>=4 give (9/5)ell-(17/10)s >= (11/8)ell and 11/8-25/(3ell²)>4/5. This proves positivity.

The equality R0=0 now implies s(2s-e)+a=7se sqrt(j)>0. Since the square root is rational and j is a positive integer, j=m² for a positive integer m. Hence

    a=e² m²(7m-2m²+1).

Positivity forces m=1,2,3 (the bracket is negative and decreasing for m>=4). Write h=ell+2s-8em. The linear congruence from Section 2 yields Q2 | 7s h, hence Q2 | 7h by gcd(Q2,s)=1. Therefore

    J = 7h A1/Q

is an exact integer, even if a sign of a factor is negative. We will compare J to a specific rational number with denominator at most 3. No assumption of small Q1 or Q2 is made.

## 5. Scale-free second-order inverse expansion

For the three exceptional m, use dimensionless variables

    T=ell/e, R=r/e, q=Q/e, a0=a/e²,
    F0=F/e²=j(R-T)+a0,
    q=(R²-F0)/T, theta=R/q,
    b=F0/[j(1+2q)].

Here (j,a0) is one of (1,6),(4,28),(9,36). Note 0<F0<q/e<=q and q>=50R. The lower bound on a above gives R>(4j/(5a0))T²>T²/10. The earlier upper bound, using T>=4j and T+1/e<=5T/4, gives a0< (25/2)j T²/R and hence R<4T². These bounds hold throughout the exceptional lane.

We claim that for T>=100,

    A=3j/a0, B1=-(j/a0)(j-1/2)-23/6,
    |R-A T²|<300 T,
    |R-A T²-B1 T|<50000.                         (1)

Here are explicit uniform error estimates proving (1). Put x0=F0/R²; then 0<x0<100/T²<=1/100 because F0<=9R+36<=10R. The exact formula q=R²(1-x0)/T holds. Take

    B4=theta/2-theta²/2+3theta³/2-23theta^4/4.

B4>0, and exact substitution gives

    f(theta,B4)=-(99/2)theta^5+80theta^6-(345/2)theta^7
                  +(2645/8)theta^8.

Thus |f(theta,B4)|<52theta^5 for theta<=1/50, and the same exact difference factor (greater than 1) gives

    |b-B4|<100/E+100theta^5.

Since F0/j=(1+2q)b, and R²/q=T+F0/q,

    (a0/j)R = -R F0/q + 3R^4/q² -(23/2)R^5/q³
                + R theta/2 + error.

The error is smaller in absolute value than

    R theta² + 300 Rq/E + 300 Rq theta^5
    < 11+12+32000.

Here |B4-theta/2|<theta², q>1, E>27e² Rq, R theta²=T²/[R(1-x0)²]<11, and Rq theta^5=T^4/[R²(1-x0)^4]<100/(.99)^4.

Replacing the four main terms by -jT, 3T², -(23/2)T³/R, T/2, respectively, introduces additional absolute errors bounded by 120,620,360,1. To see these directly, use x0<100/T², R>T²/10, j<=9, a0<=36:

    |R F0/q-jT| <= T(j T/R+a0/R+j x0)/(1-x0) <120,
    |3R^4/q²-3T²| <=6T² x0/(1-x0)² <620,
    (23/2)|R^5/q³-T³/R| <=(23/2)(T³/R)3x0/(1-x0)^3 <360,
    |R theta/2-T/2|=T x0/[2(1-x0)]<1.

In particular

    |(a0/j)R-3T²+(j-1/2)T+(23/2)T³/R|<100000.

Since j/a0<=1/4, T³/R<10T and T>=100, this implies |R-A T²|<300T. As A>=3/7, it gives |T³/R-T/A|<7000. Substitute this last estimate back into the displayed inequality and multiply by j/a0 to obtain (1). All error constants are deliberately rounded upward; none relies on a floating-point root evaluation.

## 6. Integer rounding and second coefficient mismatch

Write C=4-2j, L=2j-1, H=2j-8m. The integer J satisfies

    J/e² = 7(T+H)(C R+L T-2a0)/q
         = 7[C T²/R + (L T-2a0) T²/R²](1+H/T)/(1-x0).

Let J0=7C/A. For T>=100, |T²/R-1/A|<7000/T by (1), T²/R<10, |H|<=8, |C|<=14, |L T-2a0|<18T, and |(1+H/T)/(1-x0)-1|<10/T. Hence

    |J/e²-J0| < 1000000/T.

For example, the leading error is bounded by 7*14*7000/T, the prefactor error by 7*14*10*10/T, and the remaining term by 7*18*100/(.99 T). Their sum is less than the displayed bound. The exact values J0 are 28, -196/3, -392/3. If T>=4,000,000 e² then |J-e² J0|<1/4, and J is integral while 3e² J0 is integral. Thus J=e² J0 exactly.

Under that equality the exact reconstruction is

    J0(R²-jR+jT-a0)=7T(T+H)(C R+L T-2a0).

Divide by R. Using |T³/R-T/A|<7000 and T²/R<10 yields

    |J0 R-7C T²-(7C H+7L/A)T|<1000000.

Indeed the error is bounded by the sum of |J0|j, 7|L|*7000, 7|LH-2a0|*10, 7|2a0H|*10/T, and |J0|(jT+a0)/R. The bounds |J0|<131, |L|<=17, |H|<=8, a0<=36, j<=9, T>=100 show that this sum is below 1000000.

Since J0 A=7C, (1) now implies

    |(J0 B1-7C H-7L/A)T|<8000000.

For m=1,2,3 the exact coefficients are respectively -119/3, -497/9, 287/9. All have absolute value greater than 30, so T<8000000/30, contradicting T>=4,000,000 e². This eliminates the large-T regime of all three exceptional families uniformly in e. In particular T<4,000,000 e² (the case T<100 already satisfies this), so

    X=R/(e j T)<4T/(e j)<16,000,000 e/j<=16,000,000 s.

It follows that Q>X^4/[2*(16,000,000)²] and X<5000 Q^(1/4).

## 7. Global conclusion and checks

In the small-quotient lane Sections 3 and 6 give X<5000 Q^(2/7) (since Q>=1). Thus D<(27/2)Q X<67500 Q^(9/7). For D<128Q the global bound is immediate. Otherwise A17's global gap gives positive k and eta. If theta>1/50 the inherited signed gap Dr eta<221Q² gives D<11050Q; if theta<=1/50 then Q<=r² by A17 and we have the small-quotient lane treated here. Consequently D<70000 Q^(9/7) throughout.

The exact [Python rational diagnostics](../sims/directional_resultant140.py) check the resultant identities, polynomial coefficients, constant inequalities, and three rational mismatch coefficients. The [Lean integer identities](../sims/DirectionalResultant140.lean) check the polynomial/divisibility core. CI status is separate; these are supporting checks, not an exhaustive scalar search or a kernel proof of all real inequalities. No independent review, external novelty, or original-problem closure is claimed. The remaining growing-Q lane requires new number-theoretic input beyond this exponent reduction.
