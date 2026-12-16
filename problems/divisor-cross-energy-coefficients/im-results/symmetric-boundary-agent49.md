# Sharp saturated symmetric five-term family for symmetrized divisor sums

Agent 49, 1 December 2026. **Exact candidate companion theorem** to MO 518177(a), extending the [astroid criterion](astroid-boundary-criterion-agent49.md) and [minimal-support witnesses](simple-astroid-witnesses-agent49.md). No new original-problem count. Independent review and scoped priority pending.

## Statement

For three distinct squarefree prime coordinates, let
    f(X,Y,Z)=1+a(XY+XZ+YZ)+bXYZ,
    P=f+(XYZ)^4 f(1/X,1/Y,1/Z),
with real a,b>=0. We use the normalized coefficients c_d=a(d)/sqrt(d) of the original divisor problem. By the earlier exact transfer theorem, P is zero-free in the open unit polydisc exactly when every zero of the corresponding symmetrized divisor sum is on the critical line.

A necessary condition is a+b<=1: specialize Y=Z=1 in the boundary quartic, whose nonnegative real normalized linear coefficient is (2a+b)/(1+a), and apply the astroid criterion. We classify the entire saturated edge b=1-a, 0<=a<=1.

**Theorem.** On this edge the exact admissible set is
    {0} union [alpha,beta],
where alpha and beta are uniquely defined algebraic critical parameters below, with the rigorous rational enclosures
    0.221920 < alpha < 0.221921,
    0.366664 < beta < 0.366665.
Every a in [alpha,beta] gives strict reflection compensation: f has an open-polydisc zero, whereas P does not. In particular a=183/500, b=317/500 is a simple rational minimum-support witness with larger pair coefficient than the previous 1/3 example. The entire result also holds for any squarefree modulus with >=3 primes by partitioning its primes into three nonempty groups and substituting the product of the variables of each group for X,Y,Z: the reflection monomial agrees and the open-polydisc product map is onto.

## Reduction to an explicit polynomial

Use Y=r exp(i phi), Z=r exp(-i phi), r=exp(i theta), x=cos theta, v=cos phi. Thus A=1+a r^2, B=r(2av+b r), lambda=r^8 in the quartic boundary criterion. For 0<=a<1 the face A is stable; at a=1 it is also zero-free in the open polydisc. Set b=1-a and
    p=(1-a)^2+4a x^2,
    q=(1-a)^2+4a^2 v^2+4a(1-a)xv,
    R=sum_{j=0}^4 sum_{k=0}^2 binom(4,j) binom(2,k)
          (2av)^(4-j)(1-a)^j a^k T_(4+2k-j)(x),
where T_n is the Chebyshev polynomial cos(n theta). Indeed p=|A|^2, q=|B|^2, and R=Re(conj(lambda) B^4 conj(A)^2), by the binomial theorem and r^{-4}(2av+(1-a)r)^4(1+a r^{-2})^2. The astroid expression is
    D=2(q-4p)^3+27pq^2+27R.
It is divisible as an integer polynomial by 8a; define F=D/(8a) by exact polynomial cancellation (degrees 5,8,6 in a,x,v). The sign test for a>0 is F<=0 on the entire phase square. Changing the signs of both x and v leaves F unchanged, since changing theta and phi by pi leaves Y,Z unchanged. Every pair (x,v) in [0,1] x [-1,1] occurs, so this rectangle is exactly sufficient. At a=0, P=(1+XYZ)(1+(XYZ)^3), which is stable. For a>0, approaching Y=Z=i from inside the disc gives |B|^2-|A|^2=4a^2>0 at the limit. Taking X=-A/B with Y=Z sufficiently close to i gives an open-polydisc zero of f. This proves strict compensation wherever the sign test passes.

## Exact global sign and critical-parameter isolation

The [replay](../sims/symmetric_boundary_agent49.py) uses only rational/integer arithmetic and SymPy polynomial expansion/differentiation. Its exact sign certificates are organized as follows. All interval endpoints in this proof are rational, not rounded floating-point inputs.

Let
    L=[11/50,111/500], M=[111/500,183/500],
    H=[183/500,367/1000], I=[11/50,367/1000],
    J_L=[3/10,11/20], J_H=[7/100,3/20],
    V=[19/20,1], delta=1/16.
Throughout I, F=0 at (x,v)=(0,0),(1,1). Near the origin cover [0,delta] x [-delta,delta] by three sectors
    (x,v)=(r,rz), -1<=z<=1,
    (x,v)=(rz,+r) or (rz,-r), 0<=z<=1,
with 0<=r<=delta. The exact quotient F/r^2 is strictly negative in every sector, including the removable r=0 boundary. Near (1,1) cover [1-delta,1]^2 by (x,v)=(1-r,1-rz) and (1-rz,1-r), 0<=r<=delta, 0<=z<=1. The exact quotient F/r is strictly negative on both sectors. Thus these neighborhoods are nonpositive and their only zeros are the stated points.

For a in L, the remaining rectangle is strictly negative except possibly J_L x V; for a in M it is strictly negative everywhere outside the two zero neighborhoods; for a in H it is strictly negative except possibly J_H x V. To certify these assertions, partition the rectangle using x breakpoints 0,delta,1-delta,1 and v breakpoints -1,-delta,delta,1-delta,1, together with the exceptional patch endpoints when applicable. Omit only boxes wholly contained in an already certified zero neighborhood or the designated exceptional patch.

Inside each exceptional patch the certificate establishes F_v>0, so its maximum is attained at v=1. Put G(a,x)=F(a,x,1). On L x J_L, G_a<0 and G_xx<0; on H x J_H, G_a>0 and G_xx<0. Both endpoints of each x interval give strictly negative G uniformly in its parameter band. At a=111/500 and a=183/500 respectively the entire corresponding x interval gives strictly negative G. At a=11/50 and a=367/1000 there is a strictly positive G value, as follows also from the next paragraph.

For every 0<=a<=11/50, G(a,5/12)>0; for every 367/1000<=a<=1, G(a,11/100)>0. These fixed phase certificates exclude all remaining a>0. At a=0 the division by a is not a sign criterion, and the separate factorization above applies.

Define alpha as the unique root of max_{x in J_L} G(a,x)=0 in the interior of L, and beta as the unique root of max_{x in J_H} G(a,x)=0 in the interior of H. Continuity of the maxima follows from uniform continuity on compact rectangles. The strict derivative signs on compact rectangles give uniform strict monotonicity of the maxima in opposite directions, and their endpoint signs give existence and uniqueness. At each zero the maximum is attained in the interior because both x endpoints are strictly negative, and is unique by strict concavity. Equivalently alpha and beta are the unique parameters of solutions of
    G(a,x)=0, G_x(a,x)=0
in their stated rational rectangles. These are isolated algebraic real solutions: the Jacobian determinant is G_a G_xx at a solution, nonzero by the certified signs. Standard elimination (or the algebraicity of isolated real points of rational semialgebraic sets) gives algebraicity. The exact safe tests at a=221921/10^6 and 366664/10^6 and exact unsafe witnesses at (a,x)=(221920/10^6,413355/10^6) and (366665/10^6,109288/10^6) give the narrower brackets in the theorem. Combining the patch maxima, zero neighborhoods, bulk and exterior gives exactly the claimed closed interval and isolated a=0. No claim is made for nonsaturated parameters b<1-a.

## Certificate justification and replay

For a polynomial of degree d in one variable on [l,u], its coefficient of the j-th Bernstein basis polynomial is obtained from its ordinary power coefficients c_m by the linear transform
    B_j = sum_m c_m sum_{k<=min(j,m)}
            binom(j,k) binom(m,k)/binom(d,k) l^(m-k)(u-l)^k.
Apply this independently along every variable. On a closed rectangle the tensor Bernstein basis is nonnegative and sums to 1; therefore all controls strictly negative imply strict negativity on the entire rectangle. Each exact affine transform is scaled by a common positive integer denominator. At a midpoint split, de Casteljau uses successive adjacent averages; the implementation stores both child control arrays multiplied by 2^d, preserving their signs. The two children cover exactly the parent; recursion stops only at a completely negative control array. Thus a successful finite run is an exhaustive sign proof, not sampling. The same method applies to derivatives, polynomial quotients and one-dimensional witness polynomials. Zero-neighborhood sector division is exact polynomial division, checked by constructing a polynomial. The splitting heuristic does not enter the proof, and an unresolved box raises an error rather than accepting.

Run:
    python3 problems/divisor-cross-energy-coefficients/sims/symmetric_boundary_agent49.py

Actual completed local output (leaf count, maximum midpoint subdivision depth):
    origin (1,0) (2,1) (1,0)
    corner (1,0) (1,0)
    bulk L: 21 boxes, 26 leaves, depth 4
    bulk M: 10 boxes, 25 leaves, depth 6
    bulk H: 21 boxes, 21 leaves, depth 0
    patch dv, ds, dxx and both x endpoints: one leaf each, both patches
    safe parameter endpoint: 2 leaves (L), 1 leaf (H)
    exterior: one leaf each
    narrow safe: 6 leaves (alpha), 4 leaves (beta)
    both narrow unsafe exact rational point evaluations positive
    PASS: sharp one-parameter classification by two unique critical roots

The result is a new exact boundary slice of the earlier effective characterization; full two-dimensional symmetric coefficient region and independent mathematical/priority review remain open. No Riemann-hypothesis or novelty-count claim.
