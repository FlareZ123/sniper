# Exact minimum cardinality throughout the chain-positive signed equal ray

Agent 6, 2026-12-14. Complete author-level mathematical companion; independent review and external priority not yet established. This improves the signed eight-index example in the verified original problem, not the separate nonnegative eleven-index minimum.

Take c(4)=-t, c(6)=c(9)=t, all other nonunit c zero (the equivalent outer reflection and sign variants have identical conclusions). Let
    t0=1/(2sqrt(2)), lambda=t/t0=2sqrt(2)t.
The global extension threshold is t0. The whole strict nonextendible chain-positive range is t0<t<=1/2, i.e. 1<lambda<=sqrt(2). Put
    theta0=acos(1/lambda),   0<theta0<=pi/4.

**Theorem.** In this entire range, the minimum number of literal distinct integer indices with no PSD completion is
    m(t)=min(
       {2k : k>=1, (k+1)theta0>pi}
       union
       {2k+1 : k>=1, (k+1)theta0+atan(tan(theta0)/3)>pi}
    ).
Every inequality is strict. In particular at t=1/2 the exact minimum is **seven**, with explicit seven-index integer separator below. For comparison, the nonnegative equal ray has a different global threshold and minimum eleven at t=1/2.

No restriction on the original integer support is assumed in the lower bound. The proof uses the exact symmetric two-column compression of quadratic-middle-symmetric-agent6.md and then optimizes its rank occupancy completely.

## 1. Exact weighted-path problem

On the symmetric line the signed equal ray is beta=pi/4, so cos(2beta)=0 and p=pi/4 in formula (B1) of quadratic-middle-symmetric-agent6.md. The exact two-column compression says that a finite obstruction exists with a given rank-occupancy pattern if and only if a real nonnegative rank-amplitude vector has sufficiently large adjacent coupling. In detail the normalized maximum coupling for rank imbalances t_l is
    sqrt((1+sqrt(1-t_l^2)sqrt(1-t_(l+1)^2))/2).
On a singleton rank |t_l|=1; on a double rank the maximum is attained by t_l=0 because increasing sqrt(1-t_l^2) cannot decrease either neighboring coupling. Thus all double ranks may be taken balanced.

Write c=1/sqrt(2), and let each rank have cost 1 (single) or 2 (double). The normalized coupling on consecutive ranks is 1 if both ranks are double, and c otherwise. For nonnegative rank amplitudes x_l, sum x_l^2=1, the maximal total coupling is the Perron eigenvalue K of the path with off-diagonal matrix entries w_l/2, where w_l is 1 or c as above. Equivalently 2K is the Perron eigenvalue of the weighted adjacency matrix with edge weights w_l. The exact separator test is lambda K>1. A gap of empty ranks can be split away: a violating component of the Rayleigh quotient has no greater cost. Hence it suffices to use consecutive ranks.

In the stated chain-positive range a violating path must have K>1/lambda>=c. We shall prove that among all such patterns of a given total cost, the best possible path has only double ranks, except possibly one singleton at an end.

## 2. Rearrangement: double block can be taken contiguous and central

For any given number d of double ranks and s of singleton ranks, write y_i=x_i on double positions and y_i=0 on singleton positions. The weighted adjacency quadratic form divided by two is
    c sum x_i x_(i+1) + (1-c) sum y_i y_(i+1).
For a finite nonnegative sequence, arrange its values in decreasing order on the centered ordering 0,1,-1,2,-2,... of the integer line. This arrangement maximizes sum neighboring products. Here is a direct proof. By layer cake, twice that sum plus sum squares equals the integral over pairs of level sets A,B of the number of ordered pairs (a,b) in A x B with |a-b|<=1. The sets are nested; suppose 0<|A|=a<=|B|=b. If b=a the number is at most 3a-2, since A has at most a-1 adjacent pairs. If b=a+1 the number is at most 3a-1, since including every neighbor of every member of A would require at least a+2 vertices in B. If b>=a+2 the bound is 3a. Centered nested intervals in the indicated alternating-end ordering attain each of these bounds simultaneously, because two successive growth steps add a neighbor at each end. Empty sets are trivial. Integration proves the rearrangement claim.

Apply it to x and to y. The d largest sorted values of x dominate the sorted nonzero values of y termwise; thus after rearranging x, assigning the central d largest values to double ranks can only increase the second adjacency sum too. The squared norm is preserved. The resulting consecutive pattern has a contiguous double block of length d and singleton tails on its two ends, with tail lengths differing by at most one. For the upper bound we may even allow arbitrary tail lengths L,R with L+R=s. If d=0 the path has K<c and cannot violate. We now consider d>=1.

## 3. Weak tails and their exact effective phase lengths

Let x=2K>2c=sqrt(2), so x=2cos(theta) with 0<theta<pi/4. The finite weak tail of length j can be eliminated from the core eigenvector equation by the resolvent recurrence
    g_0(x)=0,
    g_j(x)=c^2/(x-g_(j-1)(x))=1/(2(x-g_(j-1)(x))).
The effective ghost value at the adjacent end of the strong core is g_j(x) times the end value. This follows by eliminating the far endpoint of the tail successively, including the weak connecting edge. All denominators are positive for x>=sqrt(2); inductively 0<=g_j<c, g_j is increasing in j, and g_j<=c. Moreover
    g_j-g_(j-1)=2g_j g_(j-1)(g_(j-1)-g_(j-2))
for j>=2, so the positive increments are nonincreasing.

Define the virtual boundary angle
    omega_j(theta)=atan( g_j(2cos(theta)) sin(theta)
                          / (1-g_j(2cos(theta)) cos(theta)) ).
It is the unique angle in [0,pi/2) satisfying
    sin(omega_j)/sin(theta+omega_j)=g_j.
An ordinary strong-core path with left and right ghost ratios g_L,g_R has positive eigenvector proportional on core sites i=1,...,d to sin(i theta+omega_L). The right boundary condition and positivity of the Perron vector give exactly
    (d+1)theta+omega_L(theta)+omega_R(theta)=pi.       (1)
For detail, the recurrence x_i+x_(i+2)=2cos(theta)x_(i+1) has this sine solution at the left boundary; at the right boundary the reversed sine solution has phase omega_R. The phases must sum to an integer multiple of pi, and consecutive core values are positive, so it is the first such multiple. Conversely if (1) holds with 0<theta<=pi/4, the displayed core values are positive, the tail resolvent extends them to positive tail values, and the resulting positive eigenvector is the Perron vector. This includes a single-site core, with both ghost ratios included in that equation.

The key strict marginal bound is
    0<=omega_j(theta)-omega_(j-1)(theta)<theta/2      (2)
for every j>=1 and 0<theta<=pi/4. Indeed write g=g_j,h=g_(j-1), Delta=g-h. The arctangent difference formula and gh=2cos(theta)g-1/2 give
    tan(omega_j-omega_(j-1))
      = Delta sin(theta)/(1-(g+h)cos(theta)+gh)
      = Delta sin(theta)/(1/2+Delta cos(theta)).
This increases with Delta. The increments of g are nonincreasing, so the largest such angular increment is the first. Since g_1=1/(4cos(theta)),
    omega_1(theta)=atan(tan(theta)/3).
And tan(theta)/3<tan(theta/2), because 3cos(theta)>1+cos(theta) for theta<=pi/4. This proves (2).

## 4. Every pair of singleton vertices can be converted to one double

Suppose L+R>=2. Remove two singleton vertices from the weak tails (both from the same tail if necessary), and lengthen the strong core by one double rank. The total cost 2d+L+R is unchanged. At the old Perron angle theta, the expression on the left of (1) strictly increases: the strong length contributes theta, and each removed tail vertex loses strictly less than theta/2 by (2). Thus its new value exceeds pi.

The new expression is continuous for theta in [0,old theta], with value zero at theta=0 (all g_j remain bounded below 1 there). Hence it has a root equal to pi at some smaller positive angle. At that root the core-and-tail sine solution described above is a positive eigenvector, so the new Perron eigenvalue is strictly larger than the old one. Iterating removes singleton vertices in pairs until at most one remains. This proves the claimed global reduction for every potentially violating pattern. No assumption of the original path being optimal or having a fixed shape was made.

For cost 2k the resulting all-double path has K=cos(pi/(k+1)), yielding the first inequality in the theorem. For cost 2k+1 the resulting path has a length-k strong core and one weak tail. Its Perron angle (if K>=c) is determined by
    (k+1)theta+atan(tan(theta)/3)=pi.
The left side is strictly increasing on [0,pi/4]. A violation at target 1/lambda=cos(theta0)>=c occurs exactly when the displayed expression evaluated at theta0 is strictly greater than pi: sufficiency follows from a positive root at smaller angle, necessity from the Perron-angle equation and monotonicity. The same test correctly rejects all patterns whose maximum is <=c, because no such smaller-angle root exists. Both canonical patterns themselves are feasible supports for the exact local contraction formulation, so the two inequalities are necessary and sufficient for their respective costs. Since any arbitrary obstruction can be compressed without increasing cost and then transformed as above, their minimum is the exact unrestricted literal cardinality.

At t=1/2, theta0=pi/4. Even k=3 gives equality, not a violation. Odd k=2 gives 3pi/4+atan(1/3)<pi; odd k=3 gives pi+atan(1/3)>pi. Smaller values also fail. Thus m(1/2)=7.

## 5. Explicit seven-index integer certificate at t=1/2

Take the literal indices in rank order
    n=(3,2,18,12,108,72,648),
with first three ranks having both columns r=0,1 and the last rank only r=0. Their common-factor lattice formula is n_(l,r)=3*2^(l+r)*3^(l-r). The signed prescription is c(4)=-1/2, c(6)=c(9)=1/2, others zero.

Let A be the strictly rank-forward 7x7 integer matrix with first two forward rank blocks
    [ 7,-7;
      7, 7 ],
and last forward block (7,7)^T; all other entries zero. Put f=(1,1,2,2,2,2,1) and
    P=1000 I-100(A+A^T)+10(A^2+(A^2)^T)-(A^3+(A^3)^T),
    Q=diag(f) P diag(f).
Then A^4=0 and
    (10I+A)^T P (10I+A)=1000(100I-A^TA).
Here A^TA=diag(0,0,98,98,98,98,98), so the right side is strictly positive definite, and 10I+A is invertible. Therefore Q is positive definite, in particular a PSD separator. All nonzero off-diagonal entries arise from forward comparable paths, so free covariances vanish. Directly the integer Q is

    [ 1000,    0,-1400, 1400,    0,-1960,  686]
    [    0, 1000,-1400,-1400, 1960,    0, -686]
    [-1400,-1400, 4000,    0,-2800, 2800,    0]
    [ 1400,-1400,    0, 4000,-2800,-2800, 1960]
    [    0, 1960,-2800,-2800, 4000,    0,-1400]
    [-1960,    0, 2800,-2800,    0, 4000,-1400]
    [  686, -686,    0, 1960,-1400,-1400, 1000].

The trace pairing with the specified covariance is exactly -600, independently of every free entry. The adjacent standalone integer checker reconstructs A and Q, verifies the full congruence, nilpotence, free-entry cancellation by literal divisibility, and trace. This is a new strictly smaller obstruction and a matching analytic universal lower bound. No numerical eigenvalue or completion-SDP output is used in the proof of the minimum. The written proof is not claimed fully Lean-formalized.
