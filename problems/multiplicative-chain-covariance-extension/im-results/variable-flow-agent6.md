# Variable tridiagonal flows yield finite covariance obstructions of exponent 2/3

Agent 6, 14 December 2026. Author-level analytic companion, independent review and external priority assessment outstanding. No additional original-problem count.

For the nonnegative ray c(1)=1, c(4)=c(6)=t, all other c(n)=0, write t0=sqrt(3)/4 and m(t) for the least cardinality of a finite set of distinct positive integers with no PSD completion. The earlier finite-testing scaling theorem gives Omega((t-t0)^(-1/2)); our weighted-box and characteristic-strip companions gave successive upper exponents 1 and 5/6.

**Theorem.** As t decreases to t0 through t>t0,

    m(t) = O((t-t0)^(-2/3)).

There is no logarithmic loss. This proof uses a variable local filter, an exact three-point positive contraction identity, and a compact polynomial profile. A third-order adjacent-profile mismatch enters the covariance-energy bound quadratically, giving sixth-order transverse error. All asymptotic arguments below are analytic; the adjacent script checks exact rational finite instances.

**Matching lower bound now proved.** The [sharp-cardinality companion](sharp-cardinality-agent6.md) establishes the matching Omega((t-t0)^(-2/3)) for every finite integer support. Thus this construction's exponent is optimal: m(t)=Theta((t-t0)^(-2/3)). The leading constant remains open.

## 1. A local contraction identity

Let (A_r) be any finitely supported nonnegative real sequence on the integers. Define its outgoing and incoming masses

    p_r = 2 A_r + A_(r-1),
    q_r = A_r + 2 A_(r-1).

The sums of p and q are equal to D=3 sum A_r. Define a real rectangular matrix T with rows on the support of p and columns on the support of q:

    T_(r,r+1) = 2 A_r / sqrt(3 p_r q_(r+1)),
    T_(r,r)   = 2(A_r+A_(r-1)) / sqrt(3 p_r q_r),
    T_(r,r-1) = -A_(r-1) / sqrt(3 p_r q_(r-1)),

and zero elsewhere. A zero numerator is interpreted as a zero entry; nonzero entries always have positive denominator by the mass definitions.

**Lemma.** T is a contraction for the Euclidean norms.

Here is an elementary identity proving this, including arbitrary zeros and finite boundaries. For a,b>=0 and real x,y,z, put N=2az+2(a+b)y-bx and J=x-y+z. Direct expansion gives the polynomial identity

    N^2 + 2ab J^2
       = (2a+b)[ b x^2 + (2a+4b)y^2 + 2a z^2
                  -4bxy + 4ayz ].                       (1)

For any vector v supported on q, let x_j=v_j/sqrt(q_j) when q_j>0, and x_j=0 otherwise. In (1) substitute a=A_r, b=A_(r-1), (x,y,z)=(x_(r-1),x_r,x_(r+1)). Divide by 3p_r where p_r>0. A row with p_r=0 has a=b=0 and contributes zero throughout. On summation the nearest-neighbor cross terms cancel exactly. The total diagonal coefficient of x_j^2 is

    [2 A_(j-1) + 2 A_j + 4 A_(j-1) + A_j]/3
      = q_j.

The first term on the left sums to ||T v||^2. Consequently the exact global identity is

    ||v||^2 - ||T v||^2
      = sum_(r:p_r>0) [2 A_r A_(r-1)/(3p_r)]
             (x_(r-1)-x_r+x_(r+1))^2 >= 0.             (2)

This proves the lemma; no approximation, spectral theorem, or positivity assumption beyond A>=0 is needed. It also gives an exact sparse rational factorization before diagonal normalization: with N2 the row stencil (-b,2(a+b),2a), J the stencil (1,-1,1),

    diag(q) - N2^T diag(1/(3p)) N2
      = J^T diag(2ab/(3p)) J.                            (3)

Here the sums and matrices omit zero rows; the right side is a sum of squares.

## 2. Finite lattice covariance separator

Use layer labels (l,r), where 0<=l<=L and r is an integer in a finite support specified below. Realize each label as the distinct positive integer

    n_(l,r) = 2^(l+r+C) 3^(l-r+C),

with one common sufficiently large integer C to make exponents nonnegative. From layer l to l+1, the three allowed displacements r+1,r,r-1 correspond exactly to quotient 4,6,9. A path of j of these steps joins comparable indices, with quotient of total prime degree 2j. In particular all later j>=2 paths have prescribed covariance zero.

For every l choose a finitely supported nonnegative sequence A_l. Define

    p_l(r) = 2 A_l(r) + A_l(r-1),
    q_l(r) = A_(l-1)(r) + 2 A_(l-1)(r-1),
    D_l = sum_r p_l(r).

Use A_-1 only to define q_0; including its support is harmless. By construction sum q_(l+1)=D_l. On layer l take E_l=supp(p_l) union supp(q_l). Define T_l from A_l by the preceding lemma, mapping columns in layer l+1 to rows in layer l, and pad with zero rows and columns on E_l,E_(l+1). Every T_l is a contraction.

Let M have only the blocks M_(l,l+1)=T_l. Because these act between disjoint consecutive layers, ||M||<=1 and M^(L+1)=0. Thus the real symmetric matrix

    P = (I+M)^(-T)(I-M^T M)(I+M)^(-1)
      = I+sum_(j=1)^L (-1)^j (M^j+(M^T)^j)

is PSD. The identity follows by the finite geometric series and multiplication by (I+M)^T and (I+M). All off-diagonal entries are supported on comparable pairs by the path observation.

Choose positive longitudinal weights h_l and diagonal weights f_(l,r)=h_l sqrt(p_l(r)); zeros are allowed. The congruence P_f=diag(f) P diag(f) is PSD and has diagonal sum

    W = sum_l h_l^2 D_l.

For any hypothetical covariance completion C_t, all free entries cancel and only first-layer steps of quotient 4 or 6 contribute off the diagonal. Summing those two positive coefficients of T_l at a fixed target column r uses exactly the incoming mass q_(l+1)(r). Therefore

    tr(C_t P_f) = W - (4t/sqrt(3)) K,

where

    K = sum_(l=0)^(L-1) h_l h_(l+1)
              sum_r sqrt(p_(l+1)(r) q_(l+1)(r)).         (4)

In detail the two incoming raw numerators before the common factor 2/sqrt(3) are A_l(r-1) and A_l(r)+A_l(r-1); their sum is q_(l+1)(r). Multiplying by the source and target weights cancels the source square root and leaves sqrt(p/q) times q. A target with q=0 contributes zero. The quotient9 step has covariance zero even though its coefficient can be negative.

Since 4t0/sqrt(3)=1, the exact sufficient condition for noncompletion is

    K/W > t0/t.                                         (5)

It produces a real finite PSD certificate; because the inequality is strict, one may first replace M by (1-epsilon)M for sufficiently small epsilon>0, then approximate its allowed entries and the weights by rationals. The strict norm and pairing survive, giving a rational certificate without introducing any free positions.

## 3. Adjacent mass mismatch costs only its squared Hellinger distance

Write

    H_l = sum_r (sqrt(p_l(r))-sqrt(q_l(r)))^2.

For every consecutive pair, the identity

    D_l h_l^2 + D_(l+1) h_(l+1)^2
      - 2 h_l h_(l+1) sum_r sqrt(p_(l+1)(r)q_(l+1)(r))
    = sum_r (h_l sqrt(q_(l+1)(r))
                  -h_(l+1) sqrt(p_(l+1)(r)))^2

is exact. Summing over l and adding the two endpoint masses shows that W-K is half the sum of these squared norms and the endpoint masses. Decompose each vector difference into

    (h_l-h_(l+1)) sqrt(q_(l+1))
        + h_(l+1)(sqrt(q_(l+1))-sqrt(p_(l+1))).

The elementary squared triangle bound gives

    W-K <= D_max sum_(l=-1)^L (h_(l+1)-h_l)^2
                      + H_max sum_(l=0)^L h_l^2,         (6)

with h_-1=h_(L+1)=0 and D_max=max_l D_l, H_max=max_l H_l. Since W>=D_min sum h_l^2, the relative loss is at most

    1-K/W <= (D_max/D_min) E_h + H_max/D_min,

where E_h is the longitudinal difference-energy quotient. Choose the integer quadratic taper h_l=(l+1)(L+1-l), l=0,...,L. Elementary sums of powers give E_h=10/((L+2)^2+1). This works uniformly even when the layer masses differ.

## 4. A compact profile with sixth-order transverse loss

For an integer w>=2 choose the nonnegative compact profile

    F_w(x) = (max(0,1-(x/w)^2))^6,
    A_l(r) = F_w(r-l/3).

A common positive scaling of all A_l has no effect on (5), so for exact computation use the integers

    A_l(r) = max(0,(3w)^2-(3r-l)^2)^6.

The number of supported r on each layer is O(w), and uniformly over l,

    c w <= D_l <= C w                                    (7)

for absolute positive constants c,C using the normalized F_w. Indeed a central interval of length w has F_w>= (3/4)^6, while the full support has length 2w and values at most one.

We prove the important uniform estimate

    H_l <= C w^(-5), hence H_max/D_min <= C' w^(-6).      (8)

It is enough to use the rational upper bound

    H_l <= sum_(r:p_l+q_l>0) (p_l(r)-q_l(r))^2/(p_l(r)+q_l(r)), (9)

since the denominator in the exact squared-root expression is (sqrt(p_l)+sqrt(q_l))^2 >= p_l+q_l.

Put x=r-(l-1)/3. Then

    p_l(r)=2 F_w(x-1/3)+F_w(x-4/3),
    q_l(r)=F_w(x)+2 F_w(x-1).

The total weights, first moments, and second moments of the two shift stencils agree:

    2+1=1+2,
    2(1/3)+4/3=2,
    2(1/3)^2+(4/3)^2=2.

Thus their difference annihilates all polynomials of degree at most two.

For |x|<=w-3, put d=w-|x|>=3. Every intermediate point y in [x-4/3,x] lies strictly in the support, with distance to the boundary between d/2 and 2d. Differentiating (1-(y/w)^2)^6 three times shows

    |F_w'''(y)| <= C w^(-3) (d/w)^3.

Taylor expansion to second order with remainder, and the moment equalities, give |p_l-q_l|<=C w^(-3)(d/w)^3. On the other hand q_l>=F_w(x)>=(d/w)^6. Each summand in (9) is therefore at most C w^(-6). There are O(w) such integer r.

All other nonzero summands are within a fixed bounded distance of one of the endpoints x=+-w: the union support is contained in [-w,w+4/3]. There are O(1) such r, and each p_l+q_l is at most C w^(-6), by the order-six zero at the boundary. Since (p-q)^2/(p+q)<=p+q for nonnegative masses, these terms also have the required bound. This proves (8), with constants independent of l,w.

Combining (6)-(8) and the longitudinal taper yields

    1-K/W <= C (L^(-2)+w^(-6))                            (10)

for an absolute constant C. Let delta=t-t0>0 be sufficiently small. Take L of order delta^(-1/2) and w of order delta^(-1/6), with sufficiently large fixed constants, so that the right side is strictly smaller than delta/t. Then (5) holds on O(Lw)=O(delta^(-2/3)) literal distinct indices. This proves the theorem.

No dispersive limit, Fourier approximation, or asymptotic numerical inference is used: the improvement comes from the exact contraction (2), moment matching, and the squared distance (9). The shape is compact at every finite parameter.

## 5. Exact reduced finite certificates

The adjacent standard-library script constructs the actual integer profiles, checks the local rational matrix identity (3) on each of the three translated profile classes, and computes the exact rational upper bounds U_l from (9). Since A_(l+3)(r)=A_l(r-1), all profile statistics are periodic in l modulo 3. The lower bound

    K_lower = sum_(l=0)^(L-1) h_l h_(l+1)
                     (D_l+D_(l+1)-U_(l+1))/2

is rational and <=K. For rational t it suffices to check K_lower>0 and

    16 t^2 K_lower^2 > 3 W^2.

The script sums the polynomial taper over the three progressions exactly via Newton forward differences. Thus even a very large L does not require enumeration of all its layers. It checks the literal quotient displacements and counts the union supports exactly. All seven instances passed:

| width w | length L | distinct indices | t | strict upper bound on 1-K/W |
|---:|---:|---:|---:|---:|
|2|8|45|49/100|63729703913/10^12|
|4|40|369|437/1000|3627358132/10^12|
|9|200|3,819|4331/10000|141025238/10^12|
|12|700|17,525|21651/50000|14559308/10^12|
|17|2000|70,035|216507/500000|1978519/10^12|
|24|7000|343,049|43301281/100000000|218082/10^12|
|270|5,000,000|2,705,000,541|433012701893/1000000000000|1/10^12|

The last t is only about 7.807e-13 above t0. The checker uses exact rational inequalities, not the rounded decimal descriptions. These are compressed constructive proofs, not claims to have materialized the huge matrices or to have established minimum cardinalities. The analytic path/Cayley reduction and exact local contraction justify the compressed certificate. In particular the 343,049-index case improves the preceding 4,800,000-index strip certificate at the same t.

Run:

    python3 problems/multiplicative-chain-covariance-extension/sims/variable_flow_agent6.py

**Remaining question:** match the lower exponent 1/2 to the new upper exponent 2/3, or prove that a larger lower exponent is forced by the lattice geometry. The original verified result and fixed-cardinality thresholds remain unchanged.
