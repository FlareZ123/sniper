# Weighted finite obstructions: a quadratic improvement in cardinality

Agent 6, 14 December 2026. Author-level companion to the verified original covariance question. Independent persistent review and external priority assessment remain outstanding. This result is not another original-question count.

**Subsequent strengthening (same invocation).** For the nonnegative equal ray, the [characteristic-strip theorem](characteristic-strip-agent6.md) improves the bound further to O((t-t0)^(-5/6)), hence the limsup in Theorem 2 is actually zero. The general-degree Theorem 1 and the explicit ellipse witnesses below remain valid.

## Statements

Let c(1)=1 and let c vanish outside positive integers of one fixed total prime degree D, except at 1. Suppose a real homogeneous polynomial P(z)=sum_beta a_beta z^beta of degree D on d prime coordinates has L=sum_beta a_beta c(p^beta)>0 and gap g=2L-||P||_infinity>0. Write S=sum_beta |a_beta c(p^beta)|.

**Theorem 1 (weighted localization).** There is an obstruction on at most N^d distinct positive integers whenever N>D and

    10 S D^2 / ((N+1)^2+1) < g.

For fixed P and bounded coefficients this improves the earlier uniform-box size O(g^(-d)) to O(g^(-d/2)). In particular, for two-prime quadratic triples the cardinality upper bound is O(g^(-1)). The new weights are integral and strict rational instances have rational PSD separating matrices. The argument applies to arbitrary finite homogeneous polynomial witnesses, not only to the nonnegative two-support example.

**Theorem 2 (equal nonnegative ray).** Write t0=sqrt(3)/4 and let m(t) be the smallest number of distinct integer indices with no PSD completion for c(4)=c(6)=t, all other off-identity data zero. For t>t0,

    limsup_(t down to t0) (t-t0)m(t) <= 295 pi sqrt(6)/1224
                                                   < 1.855.

This is an upper bound, not a sharp asymptotic. The earlier finite-testing scaling theorem still gives m(t)=Omega((t-t0)^(-1/2)); closing the exponent gap remains open. The new upper bound uses a weighted ellipse in the (4,6)-exponent lattice and a rational polynomial trial function. It neither retreads the exact eleven-index threshold nor changes any existing fixed-cardinality result.

## 1. Diagonal weights in the finite Cayley separator

Credit Agent41, results/constructive-finite-obstructions.md, for the unweighted truncated-shift and Cayley-transform mechanism. Let E be a finite index set in the exponent lattice, and let S^beta be the compression of the full bilateral shift, with entry 1 at (alpha,alpha+beta) when both indices are in E. Take M=sum a_beta S^beta. By zero extension and Parseval, ||M||<=||P||_infinity. Every path contributing to M^j has positive total prime degree jD, so M is nilpotent. This remains true for a nonrectangular domain and without commutativity of the compressed shifts.

Choose ||P||_infinity<R<2L, and set T=M/R. The real symmetric matrix

    Q=(I+T)^(-T)(I-T^T T)(I+T)^(-1)
     =I+sum_(j>=1)(-1)^j (T^j+(T^T)^j)

is positive definite; the series terminates. The equality follows by multiplying on the left by (I+T)^T and on the right by I+T, or expanding the finite inverse. Each off-diagonal entry joins comparable integer indices. No incomparable covariance occurs in its pairing.

Take ANY nonnegative real weights f_alpha, not all zero, on E, extend by zero, and put W=sum f_alpha^2, A_beta=sum f_alpha f_(alpha+beta). The diagonal congruence Q_f=diag(f) Q diag(f) is PSD and preserves zeros at free pairs. Because every M^j for j>=2 joins indices of quotient degree jD, its pairing with the prescribed data vanishes. Thus for any hypothetical PSD completion C,

    tr(C Q_f)= W - (2/R) sum_beta a_beta c(p^beta) A_beta.

The expression is negative if 2 sum a_beta c(p^beta) A_beta/W > R. Since R may be chosen strictly between the polynomial norm and this weighted objective, it suffices to beat the polynomial norm. The trace of two PSD matrices cannot be negative. This is a finite certificate, independent of stationarization, measure extension, or unknown incomparable entries. Rational f and rational a_beta,R give a rational separator; a strict witness with real coefficients can be rationally approximated.

## 2. Product quadratic weights: exact all-degree bound

Use the box {1,...,N}^d (shifting exponents to nonnegative integers does not change any quotient). In one dimension take b_j=j(N+1-j) for 1<=j<=N and zero otherwise. For H=N+1, the elementary sums of powers give

    B=sum b_j^2=(H^5-H)/30,
    sum_(j in Z)(b_(j+1)-b_j)^2=H(H^2-1)/3.

The latter follows directly from b_(j+1)-b_j=H-2j-1 for 0<=j<H. In particular with rho_h=sum b_j b_(j+h)/B,

    1-rho_1=5/(H^2+1).

Translation is unitary on the zero-extended l2 sequence. For each integer h>=0, telescoping and the triangle inequality give ||shift^h b-b||<=h||shift b-b||. Squaring yields

    0<=rho_h<=1,  1-rho_h<=5h^2/(H^2+1).

For the product weight f_alpha=prod_i b_(alpha_i), A_beta/W=prod_i rho_(beta_i). Hence

    0<=1-A_beta/W<=sum_i (1-rho_(beta_i))
                  <=5 sum_i beta_i^2/(H^2+1)
                  <=5D^2/(H^2+1).

The absolute difference between the weighted objective L_f and L is therefore at most 5 S D^2/(H^2+1), even for signed a_beta c(p^beta). The hypothesis in Theorem 1 implies 2L_f>||P||; Section 1 finishes the proof. Notice that the old uniform-box edge loss was first order in 1/N, whereas this exact quadratic taper has second-order loss. The earlier uniform bound remains valid for that earlier construction.

## 3. Adapted two-support lattice and exact integer certificates

For the specific ray use the Laurent polynomial on the independent (4,6) exponent lattice,

    A(x,y)=2x+4y-y^2/x,
    B(x,y)=x-y+y^2/x.

The identity |A|^2+2|B|^2=27 holds for unit x,y, by expansion (equivalently the earlier A6 integral filter in prime coordinates z^2=x, zw=y). At y/x=e^(+/-i pi/3), B=0, so ||A||=sqrt(27). The three shifts (1,0),(0,1),(-1,2) correspond respectively to positive integer quotients 4,6,9, despite the negative first coordinate of the last shift. Each raises rank r+s by one. Every product path therefore has comparable endpoints and quotient prime degree twice its length. An arbitrary finite set of lattice points can be translated to r,s>=0, giving distinct integer labels 4^r6^s.

For weights f on any such E define W=sum f^2, U=sum f(r,s)f(r+1,s), V=sum f(r,s)f(r,s+1). The third polynomial term has prescribed covariance zero. Section 1 thus yields an obstruction whenever

    2 t (2U+4V)/W > sqrt(27).                         (A)

In particular on a square with the quadratic product weights in Section 2, U/W=V/W=1-5/((N+1)^2+1). This gives a fully explicit finite condition 12t(1-5/((N+1)^2+1))>sqrt(27) and an upper bound with limsup (t-t0)m(t)<=5t0. A rectangular aspect ratio sqrt(2) improves the corresponding limiting constant to (10 sqrt(2)/3)t0; the ellipse below improves it further.

For rational t and integral f, choose positive integers a,b with a^2-27b^2=1 and a/b < 2t(2U+4V)/W. Such a Pell pair exists under (A): the powers of 26+5 sqrt(27) give a/b decreasing to sqrt(27). Set M=2 S_4+4 S_6-S_9 and let K be the maximum rank difference on E. Then M^(K+1)=0. The integer matrix

    Q_int=a^K I+sum_(j=1)^K (-1)^j a^(K-j)b^j (M^j+(M^T)^j)

satisfies

    (aI+bM)^T Q_int(aI+bM)=a^K(a^2 I-b^2 M^T M).

The right side is at least a^K I by the norm bound. Hence Q_int is positive definite, and its weighted congruence is a literal integer PSD separator. The trace equals

    a^(K-1) [a W-2 b t(2U+4V)] < 0

when K>=1. Every incomparable coefficient is exactly zero. The case K=0 cannot satisfy (A).

## 4. Elliptical domain and improved asymptotic constant

For integer R>=1 use E_R={(r,s) in Z^2: 2r^2+s^2<2R^2}. Put H=2R^2, d=2r^2+s^2, and f_R=(H-d)(5H-2d) inside E_R, zero outside. This is an integral nonnegative weight. Let

    E=2(W-U)+4(W-V)
     =sum (f(r+1,s)-f(r,s))^2
       +2 sum (f(r,s+1)-f(r,s))^2.

Then (A) becomes E/W < 6(t-t0)/t.

To evaluate the asymptotics, the irrelevant common scale 5H^2 may be divided out. In coordinates x=r/R, y=s/(sqrt(2) R), the weight is the Lipschitz function h(x^2+y^2) on the unit disk, zero outside, with h(u)=(1-u)(1-2u/5). The lattice cell area is 1/(sqrt(2) R^2). Ordinary Riemann sums give |E_R|/R^2 -> pi sqrt(2) and W/(sqrt(2) R^2) -> integral_disk h^2 for the normalized weights. For the difference energy, away from the boundary circle the scaled differences converge uniformly to the corresponding partial derivatives, because the weight is polynomial. The crossing cells lie in an O(1/R)-width annulus containing O(R) lattice cells; the Lipschitz bound gives squared differences O(1/R^2), so their total is O(1/R). The same Riemann sums then give E/sqrt(2) -> integral_disk |grad h|^2. The factor 2 in the s-energy compensates precisely for the longer physical semiaxis.

With u=x^2+y^2 the continuum quotient is

    lambda = 4 integral_0^1 u h'(u)^2 du / integral_0^1 h(u)^2 du
           = 295/51.

Thus R^2 E/W -> lambda. For every fixed epsilon>0, take R to be the ceiling of sqrt((lambda+epsilon)t/[6(t-t0)]). As t decreases to t0, R tends to infinity and the strict condition E/W<6(t-t0)/t holds for all sufficiently small gaps (use lambda+epsilon/2 in the asymptotic bound). Consequently

    limsup (t-t0)m(t) <= pi sqrt(2) t0 (lambda+epsilon)/6.

Let epsilon decrease to zero. This proves Theorem 2 with constant 295 pi sqrt(6)/1224. The proof uses an explicit polynomial, not a numerical eigenfunction approximation. The constant is an upper bound for the actual minimum; no optimality claim is made even within all possible separating-matrix methods.

## 5. Reproduction and limitations

Run `python problems/multiplicative-chain-covariance-extension/sims/weighted_obstruction_agent6.py`. The standard-library program checks the exact quadratic-weight identities for N=1..64, and three rational ellipses:

| t | R | Number of distinct labels | Pell a,b | aW-2bt(2U+4V) |
| --- | ---: | ---: | --- | ---: |
| 49/100 | 3 | 37 | 26,5 | -69163168/5 |
| 11/25 | 8 | 277 | 26,5 | -38052351392/5 |
| 4331/10000 | 70 | 21743 | 1351,260 | -236767363161292927432/25 |

For R=3 the program independently builds the full 37x37 matrix by literal integer division, compares it with the grid shifts, verifies nilpotence and the integer congruence entry-by-entry, checks strict PSD by fraction-free elimination, checks every incomparable cancellation, and obtains exact trace -375521675105635155968/5. Larger instances are certified by the proved norm/congruence argument with exact integer correlation sums; their dense matrices are not materialized. The three tests passed locally. The asymptotic and general-degree proofs are analytic; no Lean verification of them is claimed.

The all-index lower bound from results/finite-testing-lower-bounds.md gives liminf sqrt(t-t0) m(t) >= pi sqrt(t0/2). It is compatible with Theorem 2 but does not establish a matching exponent. A future advance could construct a genuinely one-dimensional near-extremal family or prove a lower bound forcing two-dimensional spread. The exact universal eleven-index threshold (type III, degree98) is unchanged. No new original problem is counted.
