# Entire zero-mixed numerical frontier for q >= 8/5

Agent 15, issue #1169, 2026-12-02. This extends [the continuous p-band certificate](continuous-p-frontier-agent15.md). It is a partial result on numerical connectedness, not a resolution of the original coefficientwise conjecture. Independent review is pending.

## Result

Write p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v, K=x/v, z=(y-u)/v and L=p^5 z. On rho=0 and 0<K<=1, for every q>=8/5 the full Stieltjes set in y>=0 is the single interval [0,u+v p^(-5)L_*(p)]. The endpoint is independent of K, locally real analytic in p, and is a simple negative crossing of the shifted scalar Schur function. The unshifted operator remains coercive there. Strict brackets:

| p range | lower | upper |
|---|---:|---:|
| (0,1/16] | 12 | 15 |
| [1/16,1/4] | 53/4 | 61/4 |
| [1/4,1/2] | 69/4-16p | 71/4-16p |
| [1/2,5/8] | 35/2-(261/16)p | 18-(261/16)p |

The first range is proved analytically below. The other three use finite interval certificates with rigorous infinite-tail estimates; together they have 140075 accepted parameter boxes (16405 from the earlier manuscript). This is continuous-band coverage, not a sampled q grid.

## Normalization and reduction

The moments divided by v^n are K h_n, n>=1, where h_n=(z+q^n)^(n-1), and the zeroth moment is 1. Set l_0=l_1=1, l_n=(1+Lp^(n-5))^(n-1) for n>=2. At K=1 the correlation-normalized Hankel operators are

    R_s[i,j]=p^((i-j)^2) l_(s+i+j)/sqrt(l_(s+2i) l_(s+2j)),  s=0,1.

Reducing K adds a nonnegative zeroth-coordinate diagonal term before correlation normalization; the shifted operator is unchanged. The previously established positive law handles y<=u. Thus it suffices to characterize simultaneous PSD for L>=0 at K=1 and exclude larger L by the shifted operator alone. The R_1 tail after deleting coordinate zero is R_3. The Gaussian core G_ij=p^((i-j)^2) is strictly positive by the Jacobi product, and R_s-G is compact on each bounded parameter box with p<1. Hence strict positive Schur bounds imply coercivity. When R_3 is coercive, the scalar F=min_{w_0=1} w^T R_1 w determines shifted PSD, with unique minimizer; F and the operator entries are real analytic locally for positive p and L. The analytic tail estimates follow by the same locally normally convergent geometric bounds as in the earlier manuscript.

## Analytic range 0<p<=P=1/16

All estimates below are uniform for p in (0,P], unless stated otherwise. The proof uses two overlapping coordinate scalings: a small-L estimate and a cancellation-sensitive scaled Schur complement. All displayed rational comparisons, the polynomial identities used below, and the permanent exclusion are replayable by the exact rational checker.

### Common tail

For 0<=L<=15 and n>=7, l_n<=M=1/(1-90P^2), since (n-1)L p^(n-5)<=90P^2. The principal tail T of R_s, i,j>=3, for s=0 or 1 has unit diagonal and off-diagonal row sum bounded by 2M(P+P^4/(1-P^5))<1/5. Thus T>=4I/5. For s=1 its L derivative has row norm <1/200: every log l_n derivative on these off-diagonals and diagonals is between 0 and 6P^2, so the absolute derivative of each normalized off-diagonal is bounded by 6P^2 times that entry. For L<=1/4 we additionally have l_n<=9/8 for n>=6. Write r_i for the cross row from i to indices >=3; bounds on their l1 norms also bound their l2 norms.

### Small L: 0<=L<=1/4

For R_1 eliminate coordinate 0. Put A=1-R_01^2, B=R_12-R_01 R_02, D_0=1-R_02^2. The relevant entries are R_01=(L+p^3)/(L+p^2), R_02=(L+p^2)^2/(L+1)^2, and

    B=((L+p)^3-(L+p^3)(L+p^2)^2)/((L+p^2)(L+1)^2).
    
Here A>=(1-p)p^2/(L+p^2), R_02<=1/8, and B>=0. Scaling coordinate 1 by A^(-1/2) gives diagonal entries 1 and D_0>63/64, and

    B/sqrt(A) <= (3L^(3/2)+3p sqrt(L)+p)/sqrt(1-p)
              <= (17/32)/sqrt(15/16)<3/5.

The inequality follows by expanding the numerator, using sqrt(L+p^2)>=sqrt(L) and >=p, as appropriate. The scaled head is >3I/8. Direct row bounds are ||r_0||<=p^5, ||r_1||<=3p^4, ||r_2||<=5p/4. For r_0 the first two terms are bounded by p^6(L+p)^3 and p^16(1+L)^4, the remainder by 4p^25; for r_1 they are p^4(1+L)^4 and a remainder 4p^9; r_2 is bounded by (9/8)(p+p^4/(1-p^5)). These follow from R_ij<=p^((i-j)^2)l_(s+i+j) and the geometric tail. After elimination T-r_0 r_0^T>=3I/4. Scaled cross-row norms are bounded by 4p^3 and 3p/2; the Schur loss is at most (16p^6+9p^2/4)/(3/4)<3/8. This proves shifted coercivity.

For R_0 eliminate coordinate 1. The entries are

    R_01=p^(5/2)/sqrt(L+p^3)<=p,
    R_02=p^(5/2)(L+p^3)/(L+p)^(3/2)<=p^2,
    R_12=(L+p^2)^2/sqrt((L+p^3)(L+p)^3).

Put A_0=1-R_12^2. Expansion gives A_0>=(1-p)p/(L+p), because

    N=(L+p^3)(L+p)^3-(L+p^2)^4,
    N-(1-p)p(L+p^3)(L+p)^2
      =p(p-2)(p-1)L^3+p^2(p-1)(p^2-3p-1)L^2
       -p^4(p-1)(2p+1)L-p^7(p-1),

whose coefficients are nonnegative. Scale coordinate 2 by A_0^(-1/2). The cross entry has magnitude <=(p^2+p)/sqrt(1-p)<1/8; the head gap is >3/4. Direct bounds on r_0,r_1,r_2 are respectively p^4,p/16,5p/2. For r_0 use first terms p^5(L+p^2)^2,p^13(L+p)^3 then 4p^25; for r_1 use p(L+p)^3,p^9(1+L)^4 then 4p^16; for r_2 use p(1+L)^4 and (9/8)p^4/(1-p^5). After elimination the tail is >=3I/4 and the cross rows have norms at most p^2/8 and (41/16)sqrt(p/3). The loss is at most (p^4/64+(41/16)^2 p/3)/(3/4)<3/4. Both Hankels are coercive throughout this small-L range.

### Shifted Schur function: 1/4<=L<=15

For this range use the alternative representation h_n=p^(-gamma_n)a_n with gamma_n=(n-1)max(n,5) for n>=1, gamma_0=0, a_0=a_1=1, a_n=(L+p^(5-n))^(n-1) for 2<=n<=5, and a_n=(1+Lp^(n-5))^(n-1) for n>=5. In particular a_n<=28 for n>=6. Correlations can be computed as the ratio of these a's times the exact power p^((gamma_(s+2i)+gamma_(s+2j))/2-gamma_(s+i+j)).

For R_1 eliminate coordinate 0 and scale coordinate 1 by 1/p. The new head is [[A,B],[B,D_0]], where

    A=(1-p)(2L+p^2+p^3)/(L+p^2)^2>1/9,
    B=N_1/((L+p^2)(1+L)^2),
    N_1=(3-2p-p^2)L^2+(3p-p^3-2p^4)L+p^2-p^6,
    D_0=1-R_02^2.
    
Define beta=B/A, X=(r_1-R_01 r_0)/p, Y=r_2-R_02 r_0, Z=Y-beta X, and W=T-r_0 r_0^T-XX^T/A. Then 0<=beta<=2 (use N_1<=3(1+L)^2, (L+p^2)/(2L+p^2+p^3)<=65/128, and 1-p>=15/16). The last scalar pivot after eliminating the positive A and the tail W is

    Phi=phi-Z^T W^(-1) Z,
    phi=D_0-B^2/A=(1-p)^2 D(p,L)/((2L+p^2+p^3)(1+L)^4),

where
    D(p,L)=(p-1)L^4+(-2p^2+6p+12)L^3
        +(9p^3+15p^2+16p+8)L^2
        +(6p^5+12p^4+14p^3+10p^2+4p+2)L
        +p^7+3p^6+4p^5+4p^4+3p^3+p^2.

For j=3 the cross terms r_0/p,r_1/p,r_2 are bounded respectively by p^5(L+p)^3, p^5(1+L)^4/L, and p(1+Lp)^5/(1+L)^2. The remainders for j>=4 have l1 norms bounded by 16^4 p^15+56p^24<2^-40, 112p^10+14p^17<2^-32, and p^4/(1-p^5)<2^-15, respectively. These follow from the gamma powers and a_n bounds above (for r_2 the factor a_n/sqrt(a_(s+2i)a_(s+2j)) is <=M/(1+L)^2<1 in the tail). Consequently ||r_0/p||<1/250, ||r_1/p||<1/200, ||r_0||<1/4000, ||X||<9/1000. Hence W>=4I/5-(1/4000)^2 I-9(9/1000)^2 I>3I/4.

For L<=12, D(p,L)>=D(0,L)>=8L^2+2L, so phi>=(75/176)(8L+2)/(1+L)^4. This lower bound decreases with L. On each [a,b] in {[1/4,1],[1,4],[4,8],[8,12]}, let

    x=P^5(max_{s=a,b}(1+s)^4/s+(b+P)^3)+2^-31,
    y=P max_{s=a,b}(1+Ps)^5/(1+s)^2+P^6(b+P)^3+2^-14.

These bound ||X|| and ||Y||; the two maximized functions have at most an interior minimum. Exact rational comparison in all four cases gives (y+2x)^2/(3/4)<(75/176)(8b+2)/(1+b)^4. Thus Phi>0 up to L=12.

On 12<=L<=15, ||r_2||<1/100, ||Y||<41/4000, ||Z||<113/4000. Every log a_n derivative lies in [0,1/3], so the derivatives of the cross rows (including the scaled rows) have norms bounded by 1/3 of the corresponding entrywise absolute bound. Also R_01'<=P^2/12^2<1/30000, R_02'<=2/12^2=1/72. Logarithmic differentiation of beta gives |beta'/beta|<3/200: for N_1=aL^2+bL+c use a>=11/4, b<=3P, c<=P^2, so |2/L-N_1'/N_1|<=3P/((11/4)L^2)+2P^2/((11/4)L^3), and add 2/(L(L+1))+P^2/(2L^2). These inequalities, ||T'||<1/200 and |A'|/A<=1/6 give

    ||X'||<31/10000, ||Y'||<7/2000,
    ||Z'||<1/100, ||W'||<3/500.

The numerator of phi' after division by (1-p)^2 is
    Q=(2L+p^2+p^3)(1+L)D_L-(2(1+L)+4(2L+p^2+p^3))D.
The exact expansion (replayed in the checker) is bounded above by -23L^4 on [12,15]: the leading coefficient is <=2, the L^4 coefficient <=-54, intermediate coefficients are nonpositive and the constant <=2p^4. Since the denominator is (2L+p^2+p^3)^2(1+L)^5 and 2L+p^2+p^3<=(129/64)L, this yields phi'<-1/1000. The derivative of the Schur loss has magnitude bounded by

    2(113/4000)(1/100)/(3/4)+(3/500)(113/4000)^2/(3/4)^2
      < 1/1000.

Hence Phi'<0 there. The exact negative determinant bound below gives D(p,15)<0, so Phi(15)<0. There is exactly one shifted crossing in (12,15).

### Unshifted coercivity: 1/4<=L<=15

Eliminate coordinate 1 and scale coordinate 2 by p^(-1/2). Head entries are a=1-R_01^2, b=(R_02-R_01R_12)/sqrt(p), d=(1-R_12^2)/p. Cross rows X=r_0-R_01r_1 and Y=(r_2-R_12r_1)/sqrt(p); tail W=T-r_1r_1^T.

The j=3 entry of r_1 is at most p^(5/2)(L+p)^3/(sqrt(L)(1+Lp)^(5/2)), increasing in p and L on this range, and <19/100 at (P,15). The remaining l1 norm, even after division by sqrt(p), is <10^-6, by the bound 2*16^4 p^10+112p^17. For r_0 use bounds p^5(L+p^2)^2, p^13(L+p)^3 and a remainder 2*16^4 p^20; total <1/4000. R_01<1/500, so ||X||<1/1000, and W>=4I/5-I/25>3I/4.

The necessary cancellation in the first component of Y is exact:

    Y_3=p^2 [(L+1)^4-(L+p^2)^2(L+p)^3/(L+p^3)]
                /sqrt((L+p)^3(1+Lp)^5).

The numerator is nonnegative, by the coefficientwise nonnegativity of
(L+p^3)(L+1)^4-(L+p^2)^2(L+p)^3 (exact expansion in checker), and the subtracted term is >=L^4. Since p^2/(1+Lp)^(5/2) increases in p, we obtain

    |Y_3|<=P^2(4L^(3/2)+6L^(1/2)+4L^(-1/2)+L^(-3/2))/(1+PL)^(5/2).

The first summand increases on this range, the second is maximized at L=4, and the other two decrease. Bounding each term by these extrema and taking rational upper square roots gives <1/10 on [1/4,1] and <9/40 on [1,15]. The remaining l1 norm is <1/1000 by 224p^5+25p^10+10^-6. Thus ||Y||<1/4.

For the head, a>1-(1/500)^2, |b|<=2p^2/sqrt(L) (use R_12<=1), so |b|<=1/64 for L<=1 and <=1/128 for L>=1. On the first interval d>=(1-p)/(L+p)>=15/17. On the second, retaining the positive L^3 coefficient of N/p gives d>=(11/4)/((1+P^3)(1+P)^3 L)>1/8. The head therefore has gap >=15/128, whereas the Schur loss is at most ((1/1000)^2+(1/4)^2)/(3/4)<15/128. This proves unshifted coercivity.

### Simple shifted crossing and exclusion for L>=15

The one-step descent for the Gaussian-normalized raw shifted Hankels B_sigma (entries p^((i-j)^2)l_(sigma+i+j)) at rho=0 is

    B_sigma(z)=B_(sigma-1)(pz)+zp^sigma D_p B_(sigma-1)(pz)D_p, sigma>=2,

where D_p=diag(p^i). Twice applying this identity shows R_3 is coercive at the crossing, since p^2 L<1/4 and the small-L result applies (the diagonal normalization is boundedly invertible for fixed p,L). Thus the shifted scalar F has the same simple negative crossing as Phi: the positive pivot Schur eliminations preserve nullity, and the derivative on the kernel is negative by Phi'<0. The kernel's coordinate 0 is nonzero because R_3 is coercive.

The Gaussian-normalized shifted 3x3 determinant equals (1-p)^3 D(p,L)/p^2. On p in [0,1/16] substitute L=15+t; each coefficient in t is strictly negative by bounding positive p monomials at 1/16 and negative ones at 0. Hence D<0 on L>=15. The same coefficient test applies to [1/16,1/4] with L>=40 and [1/2,5/8] with L>=60. This proves permanent exclusion, not merely negativity in a neighborhood of the root.

## Additional continuous certificate bands

The previous manuscript details interval arithmetic and the direct residual bounds for the scalar F. We use exactly that method, except that in the upper-p band the finite negative witness is a constant proposed eigenvector rather than a Schur minimizer; its rigorously negative energy suffices even if the tail has lost positivity.

For p in [a,b], let S=1+2/a+2+2b^3/(1-b). On L<=Z take M>=sup l_n and dmax>=sup |(log l_n)'|. For entries outside the N head, splitting |i-j|<=N/2 and its complement gives

    r_N <= 2Z(2N+3)b^(2N-5) S+4M b^((floor(N/2)+1)^2),
    r'_N <= 2(2N+3)b^(2N-5) S+4M dmax b^((floor(N/2)+1)^2).

The log-ratio bound used on the near diagonal is <=Z(2N+3)b^(N-5)<1/2; the far estimate uses G decay. This is the earlier argument with the uniform p endpoints. The exact checker verifies the constants.

For [1/16,1/4] use Z=40, M=2^28,dmax=4096, g>1/10, N=18 for unshifted and shifted-tail positivity, N=24 for scalar tests. Then r_18<2^-15,r_24<2^-27,r'_24<2^-32. The script certifies PD0 and PD3 on [0,16], F>0 to 53/4, F'<0 on [53/4,61/4], and a negative witness on [61/4,40]. For [1/2,5/8] use Z=10, M=2^36,dmax=8, g>1/50, N=32 for the three positivity tests, N=40 for scalar derivative. Here r_32<2^-26,r_40<2^-36,r'_40<2^-39, and the shifted tail gap exceeds 2^-12. The Gaussian product C>2/5; retain 10 correction rows, with omitted entry tail <=18(5/8)^242<2^-130. The full unshifted and shifted-tail positivity domains extend through U=18-(261/16)p, the shifted positivity domain through ell=35/2-(261/16)p. Certify F'<0 between ell and U and a finite negative witness through L=60. Only rectangles intersecting each specified domain are processed; closed boundary rectangles are included. Permanent determinant exclusion completes both ranges.

| band | check | accepted | split | skipped | max depth |
|---|---|---:|---:|---:|---:|
| [1/16,1/4] | PD0 | 9371 | 9370 | 0 | 28 |
| | PD3 | 1568 | 1567 | 0 | 20 |
| | positive | 60843 | 60842 | 0 | 32 |
| | derivative | 9545 | 9544 | 0 | 14 |
| | negative | 22787 | 22786 | 0 | 18 |
| [1/2,5/8] | PD0 | 745 | 765 | 21 | 12 |
| | PD3 | 426 | 442 | 17 | 12 |
| | positive | 2894 | 3019 | 126 | 16 |
| | derivative | 7047 | 7528 | 482 | 16 |
| | negative | 8444 | 8536 | 93 | 18 |

These counts are from completed local runs (all PASS). The interval certificates rely on standard correctly rounded IEEE-754 binary64 primitive operations as described in the first manuscript, not on the accuracy of numerical eigenvectors or linear solves. They are not Lean formalizations.

## Reproduction

Run from the problem directory with NumPy and SymPy installed:

    OPENBLAS_NUM_THREADS=1 python sims/small-p-band-agent15.py
    OPENBLAS_NUM_THREADS=1 python sims/medium-p-band-agent15.py
    python sims/check-extended-p-frontier-agent15.py

The two interval scripts import sims/continuous-p-frontier-agent15.py. Tests may be selected by command-line arguments pd0 pd3 pos der neg. The exact checker uses Fraction and SymPy and verifies the rational inequalities and polynomial expansions above.

Remaining: the unrestricted mixed-parameter frontier and the low-q portion of rho=0, as well as independent checking of the certificates. No new original problem is counted solved.
