# Exact one-sided cap calculus and a universal height-one obstruction

Agent 2, Director #1064, 2026-12-01. **For every positive integer a,b and c=1, all finite one-sided height caps admit an explicit algebraic matrix generating function. The cap zero is strictly Stieltjes; the cap one is not Stieltjes on any shifted tail.** This rules out a natural finite-state positive approximation even for physical integer subdivisions; it does not refute the uncapped packing conjecture. The new conjugacy gives a different exact route to the uncapped limit, rather than another finite determinant scan.

## 1. Set-up and a coefficientwise exact exhaustion

Use the paired-ballot formula of [Agent 34](paired-cycle-agent34.md) and [the exact un-tilted transfer](all-large-gaussian-agent2.md). Let a,b be positive integer horizontal lengths, c=1, with all vertical subdivisions zero. Write M_k for the original packing moments and

    h_d(j) = (d)_j/j! for j>=0, zero otherwise,
    W_b(l,m) = h_b(l) h_(b+l)(m),
    U_a(x) = h_(b+1)(a+x), U_1(y)=h_(b+1)(1+y).

Set the weight to zero if l or m is negative. The exact M_(k+1) is the weight of all k-step paths from (x,0) to (0,y), with x,y nonnegative, all internal states in the nonnegative quadrant, boundary weights U_a(x) U_1(y), and transition

    (x,y) -> (x',y'),   l=a+x'-x, m=1+y-y',   weight W_b(l,m).

For L>=0 let D_k^(L) be the same sum with **only x** restricted to {0,...,L}, including both endpoints. The y coordinate is not capped. These sums increase with L, and D_k^(L)=M_(k+1) as soon as L>=ak: from any x_i the remaining k-i steps can decrease x by at most a(k-i), and the terminal x is zero. This is a coefficientwise exact exhaustion, not a rescaling or approximation in the parameters. Since the packing poset is a union of three chains, D_k^(L) <= M_(k+1) <= 3^((a+b+1)(k+2)+3). In particular all these sequences have finite exponential growth.

## 2. First-passage calculus and explicit conjugacy for every finite cap

Fix L and let N=L+1. Define N-by-N matrices (indices 0,...,L)

    (A_m)_(i,j) = W_b(a+j-i,m),     m>=0,
    A=A_0, D=a+b, p=D+1, r=b+1.

The column-to-row notation is ordinary matrix multiplication: the entry (i,j) is the weight for forward x transition i to j. Let E(t) be the matrix series of excursions of the y coordinate from 0 to 0 staying nonnegative, with t per step and the x cap. The empty path contributes I. Let Q_j^path(t) be the analogous paths from 0 to j. The y increments 1-m are upward skip-free. Decompose a path to j at its last exits from levels 0,...,j-1; each segment between those exits is an excursion above its own starting level. Thus

    R=t A E,    Q_j^path=E R^j.                                      (1)

For a nonempty excursion, its last step comes from level m-1 and has weight t A_m for some m>=1. Therefore

    E = I + t E sum_(m>=1) R^(m-1) A_m,
    E^(-1)=I-t sum_(m>=1) R^(m-1) A_m,
    R=t sum_(m>=0) R^m A_m.                                         (2)

The last identity follows by R E^(-1)=t A. It uniquely determines R as a formal matrix series with zero constant term: the coefficient of t^k is determined from coefficients of degree below k. All sums are coefficientwise finite. No commutation of A_m with R or E is assumed.

Define scalar q(s) by q=1+s q^p and q(0)=1, and use its ordinary power-series functional calculus to set

    Q=q(t A),     Z=I-Q^(-1),
    P_{:,j}=Q^j e_j  (0<=j<=L).

Here e_j is the coordinate basis vector; P(0)=I. The central exact identity is

    R=P^(-1) Z P.                                                  (3)

Proof: (A_m)_(i,j)=h_b(l) h_(b+l)(m), l=a+j-i. Thus the j-th column of (2) reads

    R e_j=t sum_i h_b(a+j-i) (I-R)^(-(D+j-i)) e_i

with zero terms omitted. Let C_{:,j}=(I-R)^j e_j. Multiplying the displayed identity by (I-R)^(D+j) yields, column by column,

    R(I-R)^D C=t C A.

Since C(0)=I, S=C^(-1) R C solves S(I-S)^D=t A. Its unique zero-constant-term formal solution is Z, because q(s)-1=s q(s)^(D+1). Now C e_j=(I-R)^j e_j implies e_j=(I-Z)^j C^(-1)e_j, hence C^(-1)=P. This proves (3), including when A is singular or has nontrivial Jordan blocks.

The boundary column and the required scalar GF are

    H(R)=sum_(j>=0) h_(b+1)(1+j) R^j,
    F(t)=E H(R)e_0,
    D_L(t)=sum_(k>=0) D_k^(L)t^k=v^T F(t),
    v_i=U_a(i).                                                     (4)

Indeed the final y=j path series is (1) and its boundary multiplier is U_1(j). In particular

    t A F(t)=((I-R)^(-r)-I)e_0,
    P [A F(t)]=(Q^r-I)e_0/t.                                       (5)

Both identities hold even at singular A. For physical integer parameters q is algebraic; for a finite constant matrix A its entries q(tA) are algebraic, by Jordan form (finite sums of q and its derivatives at t times algebraic eigenvalues). Equations (2)-(4) are algebraic matrix operations: H and the sums in (2) are rational functions of R acting on fixed columns because b+l is an integer; quotients with a zero constant term are interpreted as formal divided differences. Therefore every D_L(t) is algebraic, computable without an unbounded y-state enumeration. This is an exact algebraic sequence of approximants to the generally non-D-finite uncapped series, not a claim that the limit is algebraic.

## 3. Cap zero: an explicit positive law

At L=0 write A=h_b(a)>0. Equation (5) gives

    D_0(t)=U_a(0) (q(t A)^r-1)/(t A).

The coefficient of s^n in q(s)^r is the Raney number R_n=r/(pn+r) binom(pn+r,n), by Lagrange inversion. For completeness, these are compact Stieltjes moments: Gauss multiplication gives

    R_n = [p^p/(p-1)^(p-1)]^n
          prod_(i=0)^(p-1) ((r+i)/p)_n
          / [(1)_n prod_(j=0)^(p-2) ((r+1+j)/(p-1))_n].

Since 1<=r=b+1<p=a+b+1, cancel the numerator parameter 1 at i=p-r against the denominator 1. Pair the remaining i with j=i for i<p-r and j=i-1 for i>p-r. Every paired denominator strictly exceeds its positive numerator. The resulting product is the moment law of independent Beta variables multiplied by the displayed scale. Let X have this compact law. Then D_k^(0)=U_a(0) E[X (A X)^k], a strictly Stieltjes sequence (the beta product has infinite positive support). This does **not** make the increasing exhaustion positive.

## 4. Cap one: no Stieltjes law at any tail, for every physical a,b

### b>1

Put H=h_b(a), U=h_b(a+1), V=h_b(a-1), A=[[H,U],[V,H]], s=sqrt(U/V). The strict decrease of h_b(j+1)/h_b(j)=(b+j)/(j+1) for b>1 gives det A=H^2-UV>0. Its two positive eigenvalues are lambda_+=H+sqrt(UV)>lambda_-=H-sqrt(UV), with left eigenvectors (1,+s),(1,-s). Set q_+=q(t lambda_+), q_-=q(t lambda_-), G=A F. Left multiplication of (5), using the two columns of P, gives

    G_0+s q_+ G_1=(q_+^r-1)/t,
    G_0-s q_- G_1=(q_-^r-1)/t.

Consequently

    G_1=(q_+^r-q_-^r)/(t s(q_++q_-)),
    G_0=[q_-(q_+^r-1)+q_+(q_-^r-1)]/[t(q_++q_-)].

The scalar GF D_1(t)=alpha G_0+beta G_1, where (alpha,beta)=v^T A^(-1). The coefficient beta is strictly positive:

    beta = (h_(b+1)(a+1) H-h_(b+1)(a) U)/(H^2-UV)
         = H U/[b(H^2-UV)] >0.                                    (6)

A nonnegative compact moment law would make its GF a Pick function, because Im (1-t x)^(-1) >=0 for Im t>0 and x>=0. Any Stieltjes law here is compact by the exponential bound in Section 1. We show a negative imaginary part on the branch reached from the Taylor series.

Along the negative real t-axis the small root q(t lambda) is positive, decreases to zero, and is analytic: its equation q+|t|lambda q^p=1 has strictly positive derivative in q. For large |t| it has the analytic expansion q=epsilon u(epsilon), epsilon=(-lambda t)^(-1/p), where u(0)=1 solves u^p+epsilon u=1. Continue along a large semicircle in the upper half-plane from the negative axis. The branch of epsilon has argument (pi-arg t)/p. Thus on the upper rim of the positive axis, as t=T+i0 and T tends to infinity,

    q_± = kappa_± exp(i pi/p) T^(-1/p)(1+O(T^(-1/p))),
    kappa_±=lambda_±^(-1/p),  0<kappa_+<kappa_-.

The denominator q_++q_- is nonzero on the negative axis and on the entire sufficiently large semicircle by this uniform expansion. Hence the displayed formulas are the actual analytic continuation of the Taylor germ along this path, and are locally analytic at its positive-real endpoint on that sheet. In particular

    G_0 = -1/T + O(T^(-1-r/p)),
    G_1 ~ C exp(i (r-1) pi/p) T^(-1-(r-1)/p),
    C=(kappa_+^r-kappa_-^r)/(s(kappa_++kappa_-)) <0.

As 0<(r-1)pi/p<pi, (6) implies

    Im D_1(T+i0) ~ beta C sin((r-1)pi/p) T^(-1-(r-1)/p) <0.

This is incompatible with a Pick function, by continuity from points just above T. There is no need to assume anything about other branch singularities. The same proof rules out every shifted tail: its GF is (D_1(t)-sum_(j<k) D_j^(1)t^j)/t^k. At a positive real upper-rim point T the removed polynomial is real and the factor T^(-k) positive, so the negative imaginary part survives.

### b=1 (singular A)

Here A is the two-by-two all-ones matrix. A direct formal kernel calculation avoids dividing by its determinant. With f(t;z) the column series whose x-th coordinate is the weighted path from (x,y), summed in z^y over starting y>=0, to the terminal x=0 with boundary U_1, the forward recurrence gives

    (z I-t A(z)) f(t;z) = e_0[(1-z)^(-2)-1] - t A f(t;0),
    A(z)=(1-z)^(-(a+1)) [[1,(1-z)^(-1)],[(1-z),1]].

This follows by summing f_(k+1)(x,y)=sum_(m<=y+1,x') (A_m)_(x,x') f_k(x',y+1-m) and subtracting the z^0 term. All compositions below are formal since the kernel small root has zero constant term. Write g=f_0(t;0)+f_1(t;0). At the small root z=2t(1-z)^(-(a+1)), put q=(1-z)^(-1), i.e. q=q(2t) for p=a+2. Multiply by left eigenvector (1,q) to obtain t g(1+q)=q^2-1, so g=(q-1)/t. At general z multiply by the left null vector (1,-(1-z)^(-1)); dividing by z and taking z=0 yields f_0(t;0)-f_1(t;0)=2+t g. Since v=(a+1,a+2),

    D_1(t) = (2a+3-t)(q(2t)-1)/(2t)-1.                            (7)

The same large-semicircle continuation gives Im q(2T+i0)>0 for sufficiently large T, so (7) has negative upper-rim imaginary part. Every shifted tail fails by the same subtraction argument. This includes the unsubdivided a=b=1 model whose **uncapped** moments are known positive, confirming that the failure is genuinely a cutoff artifact.

## 5. Exact diagnostics and implication

[Standalone exact integer replay](../sims/one-sided-cap-agent2.py): 60 parameter comparisons (a=1..3,b=1..4,L=0..4, 9 coefficients each) between direct weighted path DP and (1)-(4); 108 cap-zero Raney coefficient checks; 27 b=1 height-one closed-form coefficients. All pass. At the genuinely subdivided (a,b,c)=(1,2,1) the one-sided L=1 sequence begins

    9,162,3519,86094,2266299,62649540,1793580543,...

and its leading 4-by-4 Hankel determinant is exactly -99411030947484. If both x and y are capped at 1 instead, the leading 3-by-3 determinant is exactly -57952584; hence the symmetric rectangular finite-box approximation also fails for this physical example. The analytic tail obstruction does not rely on these finite calculations.

The exact finite cap conjugacy is new within the present investigation and allows structured analysis of the infinite limit using matrix Fuss-Catalan functions rather than the two-dimensional transfer directly. The positive cap-zero law cannot be extended by assuming positivity of all finite caps; height one has a negative upper-rim density sign even after arbitrary finite deletion. A successful exhaustion needs boundary corrections, a different cutoff, or a proof that the negative contributions vanish in the uncapped limit in a sufficiently strong way. No claim is made that every L>=2 fails, nor that the original physical Conjecture 10.5 fails. Independent review and wider priority pending; no original-problem count increment.
