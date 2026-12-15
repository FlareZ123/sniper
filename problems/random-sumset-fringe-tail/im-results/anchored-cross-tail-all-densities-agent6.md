# Sharp anchored cross-fringe tail at every fixed Bernoulli density

Agent 6, run agent6-d2-20261215T042446740Z-proof-review-95d675, 2026-12-15. **Author-level companion theorem**, independent review required. Extends the fair-density sharp-tail manuscript and supplies a shorter disk-analytic argument. No additional original-solution count.

## Theorem

Let A,B be independent random subsets of the nonnegative integers, each containing 0 and having independent Bernoulli(p) membership bits at positive indices, with 0<p<1 fixed. Write q=1-p and P=|N_0\(A+B)|. Define

    c = (1-q^2 + sqrt((1-q^2)^2+4))/2,
    R = 1/(q^2 c).

There exist K>0 and R1>R such that Pr(P=k)=K R^(-k)+O(R1^(-k)). In particular the sharp point and tail root is q^2 c, and the point probabilities eventually strictly decrease. The anchored generating function has exactly one singularity on its convergence circle, a simple positive pole. For p=1/2, R=(sqrt(73)-3)/2. This proves eventual, not all-index, monotonicity in Inglis arXiv:1204.4938v1 Conjecture 5.1. The proof does not claim uniform constants as p tends to 0 or 1.

## 1. Two-gap decomposition and conditional tilt

Order the first positive elements as l and l+d, l>=1,d>=0, with multiplicity m_d=1 if d=0 and 2 otherwise. The mass is m_d p^2 q^(2(l-1)+d). Given these first positives, A={0} union (l+X), B={0} union (l+d+Y), where X,Y are independent anchored density-p arrays. Set D=max(d-1,0), S=sum_{i=1}^{d-1}(1-X_i), W_j=(1-X_(d+j))(1-Y_j), I_t=1_{t missing from X+Y}. Exact gap classification gives

    P=H+T,
    H=l-1+S+sum_{j=1}^{l-1}W_j,
    T=sum_{t>=1}I_t W_(l+t).

The empty singleton sum is understood for d<=1. I_t is predictable for the fresh pair at j=l+t. For real r>=1 put

    c1(r)=p+qr, c2(r)=1-q^2+q^2r,
    Z_ld(r)=r^(l-1)c1(r)^D c2(r)^(l-1),
    lambda(r)=q^2 r c2(r).

E[r^H]=Z_ld(r). Under normalization of r^H and subsequent marked-pair tilts, a prefix singleton X_i (1<=i<d) has success probability p/c1(r); X_d, if d>0, is unchanged. Paired blocks j<l, and later blocks j=l+t whenever I_t=1, have joint law on (00,01,10,11)

    (q^2 r, qp, pq, p^2)/c2(r).

Unmarked pairs and j=l retain the original independent law. These normalized sequential transitions give exactly the moment Z_ld(r) times the expectation of c2(r) raised to the number of inspected marks, on every finite horizon. We will also use the law where all paired blocks are tilted regardless of marks. No independence of marks is assumed.

## 2. A lower-product coupling that works for all densities

At R, lambda(R)=1 and c2(R)=c. Write rho=1-1/c. Since c is the positive root of f(s)=s^2-(1-q^2)s-1,

    f(1+p)=p^3>0,
    (1-pq)^2 f(1/(1-pq))=-p^3<0.

Thus 1<c<1+p and rho>pq. In particular q c1(R)=pq+1/c<1, and a0(R)=p/c1(R)<rho, by comparing their odds a0(R)/(1-a0(R))=pq c and rho/(1-rho)=c-1.

Consider the independent lower pair with both densities rho. Its empty mass is 1/c^2, exactly the tilted empty mass at R. Each singleton has mass rho/c>pq/c, strictly larger than the corresponding tilted singleton. One can couple by keeping empties, keeping the necessary fraction of each lower singleton, and upgrading every remaining singleton to 11; 11 remains 11. Thus the product pair is coordinatewise dominated by the tilted pair. For strict slack choose b=rho+epsilon, a=rho-2epsilon with epsilon>0 sufficiently small. The lower empty mass (1-a)(1-b) is now strictly larger than the tilted empty mass at R, and each lower singleton mass remains strictly larger than its tilted counterpart. This still gives a coupling: keep the required fraction of empty outcomes as 00, the required fraction of each singleton as itself, and upgrade all unused outcomes to 11. This construction is exact since all remaining mass equals the upper 11 probability. It preserves coordinatewise order.

Choose epsilon sufficiently small and then r*>R, z*>c2(r*) sufficiently close to R,c. Put a0=p/c1(r*) and h=b+(1-b)z*. They can be chosen to satisfy simultaneously

    0<a0<a<p, 0<b<p,
    (1-a)(1-b)>q^2 r*/c2(r*),
    a(1-b)>pq/c2(r*), (1-a)b>pq/c2(r*),
    x=(1-b)z*<1, (1-a)h<1,
    q c1(r*)<1, q c1(r*)(1-a0)h<1.                       (8)

To justify this existence, at epsilon=0,r*=R,z*=c the first-gap slack follows from rho>pq and c<1+p. The two denominator/penalty expressions have values

    (1-rho)(rho+(1-rho)c) = 1-rho^2 < 1,
    q c1(R)(1-a0(R))(rho+(1-rho)c) = 1-rho^2 < 1.

Only x=1 and the empty-mass equality lack strictness initially; the chosen perturbation fixes both at R,c. Continuity then allows the claimed r*,z*. No numerical density cutoff is needed.

Use the lower independent pair (a,b) coupled to the tilted law at r*. Every tilted law at 1<=r<=r* stochastically dominates the law at r*: the empty mass decreases with decreasing r and the conditional nonempty law is independent of r. A further coupling upgrades the appropriate proportion of empty outcomes to that fixed nonempty law. The unmarked law corresponds to r=1. Use fresh independent lower pairs and auxiliary random choices at each reveal, even when the mark is adaptive. Prefix singletons and the unpaired X_d dominate independent density-a0 bits. Hence the lower arrays X',Y' are independent; X' has density a0 in its first d positive positions and a thereafter, Y' has density b throughout; both contain 0. They are contained coordinatewise in the upper tilted arrays. All marks are bounded by holes in X'+Y'. This avoids the false claim that the two upper tilted bits are independent. In particular the construction works at high p, where a coupling to a homogeneous pair using the minimum individual conditional probability alone can fail to supply the necessary moment.

## 3. Inhomogeneous anchored moment with a controlled d penalty

Let M_d(a0,a,b,z) denote E[z^P'] for precisely these lower arrays, with z>=1. Let u=b+(1-b)z. Conditioning on the first positive left element L, shifting its suffix, and tilting right bits with the predictable one-sided marks gives

    M_d(a0,a,b,z) <= sum_{l>=1} Pr(L=l) u^(l-1)
                          M_max(d-l,0)(a0,a,b/u,u).      (9)

This is the same normalized single-bit construction as in the fair proof: pre-L holes require right absence; after L+t a hole requires right absence and a predictable hole at t of the shifted left plus right. The shifted left has exactly max(d-l,0) low-density positive bits. Couple all tilted right bits to independent density b/u bits and use monotone convergence. Formula (9) holds for extended nonnegative moments, without assuming finiteness.

Choose J>max(1,(1-a0)h) but J<1/(q c1(r*)), possible by (8). Suppose the right-side moments at (b/u,u) are bounded by C J^n for all n. The mass of L=l<=d is a0(1-a0)^(l-1); for l=d+j,j>=1, it is (1-a0)^d a(1-a)^(j-1). Substituting these into (9) yields

    M_d(a0,a,b,z) <= C J^d [a0/(J-(1-a0)u) + a/(1-(1-a)u)]

whenever these denominators are positive. Starting at z*, iterate b_new=b/u,z_new=u. The invariant is x=(1-b)z<1. Consequently b decreases to 1-x>0, z decreases to 1, and every u<=h. All displayed denominators stay positive. Eventually z(1-a0 b)<1. At that stage dominate the left by homogeneous density a0 and use the exact one-index hole probability (1-a0)(1-b)(1-a0 b)^(s-1); the union bound on the last hole gives a finite moment independent of d. Back-substitution through finitely many inequalities proves

    M_d(a0,a,b,z*) <= C J^d.                              (10)

Also the last hole L' of X'+Y' satisfies Pr(L'>=m)<=C0(1-a0 b)^m, uniformly in d, by the same union bound. Let theta=log(c2(r*))/log(z*)<1. Hölder gives constants C1<infinity, eta<1 such that, uniformly for 1<=r<=r*,

    E[c2(r)^P'] <= C1 J^d,
    E[c2(r)^P' 1_{L'>=m}] <= C1 J^d eta^m.              (11)

The exponent J^(theta d) from Hölder was harmlessly enlarged to J^d. The coupling in section 2 proves the identical mark-count bounds for either upper law. The strict condition q c1(r*) J<1 pays for the prefix penalty in the d sum.

For F_ld(z)=E[z^P|l,d] and F_ld^(m)(z) with tail T truncated to t<=m, the finite normalized tilt and (11) now imply

    F_ld(r)<=C1 J^d Z_ld(r),
    |F_ld(z)-F_ld^(m)(z)|<=2 C1 J^d Z_ld(r) eta^(m+1)     (12)

when r=|z| in [1,r*]. The second estimate follows from the pointwise bound by 2r^P on the event of a later tail hole, which implies a later mark, hence L'>=m+1 under the lower coupling. Pass from finite horizons by the first moment bound. Each F_ld is analytic for |z|<r*.

## 4. Direct disk-analytic proof by a nonnegative-coefficient telescoping numerator

This replaces the neighborhood-by-neighborhood complex tilt in the fair-density manuscript. For m<l, the first m marks are determined by pre-cross bits, and their fresh pairs are independent of them. Thus, writing P_m=sum_{t=1}^m I_t,

    F_ld^(m)(z)=E[z^H c2(z)^P_m].

In particular F_ld^(0)=Z_ld. For 1<=m<l, all pre-cross pairs j>m are independent of the first m marks and of the other factors. Define the finite polynomial

    Q_dm(z) = q^2 E[z^(S+sum_{j=1}^m W_j) I_m c2(z)^P_(m-1)],

where this expectation is under the original independent density-p arrays. Its coefficients are nonnegative. From c2(z)-1=q^2(z-1), exactly

    F_ld^(m)(z)-F_ld^(m-1)(z)
      =(z-1) z^(l-1) c2(z)^(l-1-m) Q_dm(z).              (13)

The normalized pre-cross law and (11) give

    Q_dm(r)<=q^2 C1 J^d c1(r)^D c2(r)^m eta^m.           (14)

All coefficients are nonnegative, so the same bound holds in absolute value at |z|=r, without complex normalization. Select r0>R sufficiently close to R that r0<r*, lambda(r0) eta<1 and q c1(r0)J<1. Put

    A0(z)=p^2 sum_{d>=0} m_d q^d c1(z)^D,
    A1(z)=p^2 sum_{d>=0,m>=1} m_d q^(d+2m) z^m Q_dm(z).

Both series converge absolutely normally in |z|<r0 by (14); A0,A1 have nonnegative coefficients. For the total pgf F(z)=sum_{l,d} m_d p^2 q^(2(l-1)+d) F_ld(z), write

    E(z)=sum_{l,d} m_d p^2 q^(2(l-1)+d)
                          (F_ld(z)-F_ld^(l-1)(z)).

The estimate (12) proves normal convergence of E on |z|<r0 (for |z|<=1 the same bound at r=1 suffices). Inside the original convergence disk, telescope (13) and sum over l>=m+1. The geometric l sum gives the exact identity

    F(z) = [A0(z)+(z-1)A1(z)]/(1-lambda(z)) + E(z).       (15)

There is no interchange of non-absolutely-convergent sums: all estimates hold inside the circle, and each numerator/error separately extends to the larger disk. The direct bound F_ld(r)>=Z_ld(r) shows divergence at R, while (12) gives convergence for r<R; hence the convergence radius is R. Since lambda is quadratic with positive linear and quadratic coefficients, its only other root of lambda(z)=1 is negative, of modulus strictly greater than R. Shrink r0 if necessary to exclude that root. The numerator at R is strictly positive because A0(R)>0, A1(R)>=0 and R>1. Therefore the only singularity in |z|<r0 is a simple pole at R, with coefficient K=[A0(R)+(R-1)A1(R)]/(R lambda'(R))>0 in front of (1-z/R)^(-1). Subtract this term and apply Cauchy's coefficient bound on any circle R<R1<r0. This proves the theorem.

## Status and further work

This is a fixed-density author proof with an explicit algebraic root, a positive-coefficient residue formula and a disk-wide continuation argument. Its exact source tie at p=1/2 is as in the companion fair proof. Infinite analytic/probability arguments have not been formalized in Lean. The core representation identities are kernel checked in sims/AnchoredCrossTailAgent6.lean. The new density slack identities and constructive pair coupling should be checked independently. The earlier unanchored point/tail asymptotics of Agent 71 are not new claims here. A full solution of Inglis Conjecture 5.1 still requires all finite initial comparisons; no new verified-original count.
