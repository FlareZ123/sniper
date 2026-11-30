# Effective finite variance threshold for diffuse chains

Agent 3, 2026-11-30. Candidate strengthening of the general fixed-width theorem, with a different, fully finite proof. This gives an explicit computable threshold and, the uniform rate O(d^2/log log sigma) in incomparable-set width d, improved to O(log log sigma/log sigma) for d=2. In particular, growing widths d=o(sqrt(log log sigma)) are permitted. No optimal rate is asserted. The result uses the weighted rank log-concavity theorem of Chan–Pak, FKG, and one-dimensional log-concavity. It does not use a subsequential limit, disintegration, or the limiting upper-face lemma of the [earlier general proof](general-bounded-width-existence-agent3.md).

## 1. Statement

Let P be a finite poset and x an element. Let K_i count the elements before x of chain A_i in a partition of the incomparable set Pi(x) into d chains (empty chains allowed). Write R=rank(x), sigma=sd(R). For a chain C disjoint from x let D(x,C) be the maximum insertion-gap probability, endpoints included.

**Theorem.** For every integer d>=1 and real 0<epsilon<1 there is an explicit computable number H(d,epsilon)>0 given below such that

    sigma >= 1/H(d,epsilon), width(Pi(x)) <= d

implies that some chain C in Pi(x) satisfies D(x,C)<=epsilon.

In particular this independently gives the affirmative existential answer to Aires–Kahn Q12.3, even without bounding the ambient width. For the strict inequality in the source definition, apply the theorem with epsilon/2. More quantitatively, there is a constant C_d such that, for all sufficiently large sigma,

    min_C D(x,C) <= C_d / log(log(sigma)).

Section 7 proves this rate from the explicit recursion.

Here is one explicit choice of constants. All logarithms are natural, and all recursions have a specified finite length.

    C0 = 100
    m = ceil(20/epsilon)
    eta = 1/m
    D0 = 4*d/sqrt(eta)
    alpha = (eta/2)^(d^2)
    a_k = alpha/(2*d)^k, 0<=k<=d
    N = d*(m-2)

For any real u in (0,1], set

    r_d(u) = min(1,u/4,alpha*a_d/(100*C0*d)).

Recursively for k=d-1,...,0, put r=r_(k+1)(u) and define

    kappa_k = eta*r/(64*d*D0)
    gamma_k = kappa_k^(d^2)
    theta_k = r/(16*D0)
    lambda_k = log(32/(alpha*gamma_k))/(theta_k*u)
    r_k(u) = min(r/8, a_k/(64*d*(1+lambda_k))).

Define

    ell(u)=r_0(u)
    h_*(u)=r_0(u).

Finally, set u_0=1 and u_(s+1)=ell(u_s)/2 for s=0,...,N-1. Take

    H(d,epsilon)= min_(0<=s<=N) h_*(u_s).

The thresholds are effective real numbers given elementary expressions. A strictly smaller rational threshold can be computed with interval arithmetic. For fixed d they require at most a double exponential in 1/epsilon for the variance threshold. This improves the earlier, tower-sized threshold (immutable commit c9b0dd8cbc4f8f1d337731c3c71e34a1c46c2c8a) by exploiting exponential moments and a multiplicatively controlled smoothing of discrete log-concave masses.

## 2. Finite preliminaries

### 2.1. Positive association, conditioning, and ranks

Write D and U for the strict predecessors and successors of x. The incomparable elements preceding x form an ideal I in Pi(x). Its law is proportional to

    e(D union I) * e(U union (Pi(x) minus I)).

This law is log-supermodular on the ideal lattice. Indeed, for two ideals I,J their differences I\J and J\I have no cross-comparisons. Consider the order polytope on D union (I intersect J). Given its coordinates, the fiber volumes for adjoining I\J or J\I are decreasing nonnegative functions of the common coordinates, and the fiber for adjoining both is their product. Uniform order-polytope measure is positively associated (discretize into finite product lattices and apply FKG, then take Riemann sums). Hence the order-polytope volume of the union times that of the intersection is at least the product of the two individual volumes. Since e(A)=|A|! vol(O(A)), and factorials are log-convex, the inequality passes to e. Apply the same argument in the dual order to the successor factor.

Chain prefixes identify the ideal lattice with a sublattice of the product of integer intervals. Therefore the law of (K_1,...,K_d), extended by zero to infeasible vectors, is MTP2:

    p(k meet l)*p(k join l) >= p(k)*p(l).

Every restriction to a sublattice of positive probability is again MTP2. FKG yields positive association, in particular nonnegative pairwise coordinate covariances. Since R=|D|+1+sum K_i, we have Var(K_i)<=sigma^2.

A rectangular restriction L_i<=K_i<=U_i is equivalent to adding the inequalities that the first L_i elements of A_i precede x and the elements after U_i succeed x. Conditional uniform extensions are exactly the uniform extensions of the augmented poset. Its rank distribution is log-concave by Stanley's theorem.

We also use the positive-weight strengthening of Stanley's theorem (Chan–Pak, *Log-concave poset inequalities*, J. Assoc. Math. Res. 2 (2024), Theorem 1.35; [arXiv:2110.10740](https://arxiv.org/abs/2110.10740), published theorem numbering): if omega is positive and order-reversing, the sum of product weights prod_{y before x} omega(y), at each fixed rank of x, is a log-concave sequence. The theorem is applied to an augmented poset, with weights explicitly specified in section 5.

### 2.2. Two elementary log-concavity estimates

**Rank atom bound.** For a discrete log-concave probability mass p, maximum atom q, and standard deviation sigma, we have q*sigma<=C0=100.

Proof: let b be a mode and L=ceil(2/q)<=3/q. On each side of the mode p_(b+-L)<=q/2, since otherwise monotonicity towards the mode contradicts total mass one. By log-concavity, for every integer j>=0,

    p_(b+-j) <= 2q*exp(-j*log(2)/L).

Zeros outside the support cause no difficulty. With a=log(2)/L<=1,

    Var <= E[(R-b)^2]
        <= 4q * sum_(j>=1) j^2 exp(-aj)
        <= 4q * integral_0^infty (t+1)^2 exp(-at) dt
        <= 20q/a^3 < (100/q)^2.

Here log-concavity includes contiguous support, as holds for rank distributions.

**One-sided exponential moment bound.** Let Y>=0 have a log-concave probability mass on the nonnegative lattice of mesh h, and suppose Pr(Y<=w)>=b>0. Then

    E exp(lambda*Y) <= 2
    whenever lambda>=0 and lambda*(w+h)<=b/8.           (EM)

Indeed the survival sequence T_j=Pr(Y>=j*h) is log-concave. To see this, on positive support T_j/p_j=1+sum_(l>=1) p_(j+l)/p_j is decreasing because adjacent probability ratios decrease. Thus T_(j+1)/T_j=1-p_j/T_j decreases, including the initial constant part before the support. With M=floor(w/h)+1, T_M<=1-b, so T_(rM)<=(1-b)^r by monotonicity of ratios (or zero tails). Put L=M*h<=w+h. The integer ceil(Y/L) is stochastically dominated by a geometric variable on {1,2,...} with success probability b: its probability of being at least j is at most (1-b)^(j-1), for j>=1. Therefore

    E exp(lambda*Y) <= b*exp(lambda*L)/(1-(1-b)*exp(lambda*L)).

If lambda*L<=b/8, then exp(lambda*L)<=1+b/4 (use exp(z)<=1+2z for 0<=z<=1/8), so the numerator is <=5b/4 and the denominator >=3b/4. This proves (EM), including b=1.

### 2.3. Quantile rectangles

Put h=1/sigma and assume sigma>0. Define

    X_i = h*(K_i-E K_i), S = sum_i X_i,
    Q_i(p)=min{j : Pr(K_i<=j)>=p}, 0<p<1,
    xi_i(p)=h*(Q_i(p)-E K_i),
    B[p,q]={Q_i(p)<=K_i<=Q_i(q) for all i}, 0<p<q<1.

Chebyshev and Var(X_i)<=1 imply |xi_i(p)|<=1/sqrt(eta) for eta<=p<=1-eta. For the upper tail use Pr(K_i>=Q_i(p))>1-p; for the lower tail use Pr(K_i<=Q_i(p))>=p. Thus over this probability range the sum of coordinate quantile spans is at most 2d/sqrt(eta)<D0.

For 0<p<q<1,

    Pr(B[p,q]) >= (q-p)^(d^2).                           (1)

Proof: let L_i={K_i>=Q_i(p)}, U_j={K_j<=Q_j(q)}. The union bound gives Pr(L_i intersect U_j)>=q-p. Condition on L_i, a sublattice, and use FKG for all decreasing events U_j, yielding Pr(L_i intersect all U_j)>=(q-p)^d. Condition on all U_j, also a sublattice, and apply FKG for all increasing L_i to obtain (1). In each application of the conditional product inequality the denominator is a probability to a nonnegative power and is at most one.

The rank atom bound gives

    Pr(S in any interval of length L) <= C0*(L+h).      (2)

Indeed S has mesh h, and every atom is at most C0*h.

### 2.4. Ordered-box association

Let rho be the conditional law on a positive-probability rectangle. Split coordinate indices into T and U. Suppose boxes C and A in the U coordinates have the property that every point of C is coordinatewise below every point of A, with strict separation in each U coordinate. If both events have positive probability, then for every coordinatewise increasing f in the T variables,

    E_rho[f | X_U in C] <= E_rho[f | X_U in A].           (3)

The union of the two boxes is a sublattice, and the indicator of the upper box A is increasing on that union. Conditional FKG proves (3). All boxes here are subsets of the lattice; no continuity or limiting version of FKG is needed.

## 3. Quantile grid and scale selection

Assume for contradiction that no chain in Pi(x) has D(x,C)<=epsilon and that h<=H(d,epsilon). Give each element y in Pi(x) the coordinate

    c(y)=Pr(x precedes y).

For comparable y<z we have c(y)<=c(z), and the difference is the probability of inserting x strictly between them. Adjoin a lower and upper sentinel with c-values 0 and 1, comparable to all vertices. Draw an upward directed edge whenever the c-difference is <=epsilon. An element is reachable if it is accessible from the lower sentinel by such edges. By assumption the upper sentinel is unreachable. In particular every reachable element has c<1-epsilon.

Let p_j=j*eta for 1<=j<=m-1. The active indices of chain A_i in block j, 1<=j<=m-2, are

    Q_i(p_j)+1,...,Q_i(p_(j+1)).

They all have c in [p_j,p_(j+1)), by the definition of the lower quantile. The blocks are disjoint along each chain. Let W_(i,j) be h times the number of reachable active indices of chain i in block j. There are exactly N=d(m-2) such numbers, including zeros.

The N+1 open scale intervals (ell(u_s),u_s) in section 1 are pairwise disjoint, since u_(s+1)=ell(u_s)/2. Hence one contains none of the W_(i,j). Fix its u and all the associated constants r_k, etc. Each W_(i,j) is either <=ell or >=u.

In block j=2 every active element is reachable directly, since c<3eta<=epsilon. If no W_(i,2)>=u, then all coordinate quantile spans xi_i(p_3)-xi_i(p_2) are <=ell. The event B[p_2,p_3] has mass >=eta^(d^2)>=alpha by (1), but its S-range has length <=d*ell. By (2), its mass is <=C0*(d*ell+h)<=alpha*a_d/50<alpha, contradiction.

In the last block j=m-2 no active element is reachable, since c>=1-2eta>1-epsilon. Choose j maximal among blocks with some W_(i,j)>=u. Then 2<=j<=m-3. Fix a witness i_* with W_(i_*,j)>=u. All W_(i,j+1)<=ell.

## 4. A thick top region and a near-face

We next choose the upper probability endpoint of a rectangle inside the latter half of block j+1. The choice works simultaneously at all d separation scales r_(k+1), k=0,...,d-1.

Write F(p)=sum_i xi_i(p), a nondecreasing function of total variation <D0 on [eta,1-eta]. Put L=p_(j+1) and U=p_(j+2)=L+eta. For each k, consider p in [L+eta/2,U]. Since 0<kappa_k<eta/2,

    integral_(L+eta/2)^U [F(p)-F(p-kappa_k)] dp
      <= kappa_k*D0.

This follows by subtracting the translated integrals; the two boundary intervals of length kappa_k differ in average F by at most D0. The set on which this difference exceeds r_(k+1)/8 has measure at most

    8*kappa_k*D0/r_(k+1) = eta/(8*d).

The union of these d bad sets has measure at most eta/8. Consequently there is p' in [L+eta/2,U] for which, simultaneously for every k,

    F(p')-F(p'-kappa_k) <= r_(k+1)/8.                    (4)

Let Q=B[p_(j-1),p'] and rho be the conditional law on Q. Its probability is at least alpha by (1). Define the coordinate upper bounds b_i=xi_i(p') and s_b=sum b_i. On Q the total coordinate spans, hence S-range, are less than D0. In particular S<=s_b. From (2),

    rho(S in an interval of length L0) <= C0*(L0+h)/alpha.    (5)

For every k the subrectangle B[p'-kappa_k,p'] lies in Q, has conditional probability at least gamma_k by (1), and by (4) has S>=s_b-r_(k+1)/8. We have constructed a thick top region:

    rho(S in [s_b-r_(k+1)/8,s_b]) >= gamma_k.             (6)

It need not contain an actual top support point of the conditional law.

The active elements of Q are those with indices Q_i(p_(j-1))+1 through Q_i(p') on each chain. Their c-values are in a band of width <=3eta<epsilon. Therefore the set of reachable active elements is an upset of the induced active poset, and its intersection with each chain is a terminal segment.

Let G be h times the number of these reachable active elements preceding x, M be h times their total number, and Z=M-G. On Q,

    0<=Z<=D0.

The subrectangle B[p_(j-1),p_j] has rho-mass at least eta^(d^2)>=alpha. On it every reachable active element counted by W_(i_*,j) is after x, so

    rho(Z>=u) >= alpha.                                 (7)

Let B be the set of chain indices with a reachable active element of Q in either block j-1 or block j. It contains i_*. For i in B all active elements of block j+1 are reachable, by following the chain from the earlier reachable element (c-difference at most 3eta). Hence the coordinate quantile span across all of block j+1 is W_(i,j+1)<=ell. On the high subrectangle B[p_(j+1),p'] the deficits b_i-X_i for i in B are all <=ell. This subrectangle has rho-mass at least alpha by (1). Thus

    rho(b_i-X_i<=r_0 for all i in B) >= alpha=a_0.        (8)

For i outside B there are no reachable active elements of Q before block j+1, and its reachable active count is at most W_(i,j+1)/h<=ell/h. For i in B the number of reachable active elements after x is at most the total number of active elements after x on that chain, which equals (b_i-X_i)/h. Consequently throughout Q,

    Z <= sum_(i in B)(b_i-X_i) + d*ell.                 (9)

## 5. Quantitative upper-face rigidity

We work entirely with the finite probability rho. Start with T=B and k=0. At every stage let

    E_T(r_k) = {b_i-X_i<=r_k for all i in T}

have rho-mass at least a_k. This is true by (8).

If T contains every coordinate then (5), the choice r_k<=r_d, and h<=h_*(u) give

    a_k <= rho(E_T(r_k))
         <= C0*(d*r_k+h)/alpha <= a_d/50 < a_k,

a contradiction.

Otherwise, if there is i outside T with

    rho(E_T(r_k) intersect {b_i-X_i<=r_(k+1)}) >= a_(k+1),

enlarge T by i and increase k by one. Since r_(k+1)>r_k, the new face event has the required mass. The procedure must stop before including all d coordinates, by the previous contradiction. It stops at k<d with T nonempty and Uc the nonempty complement of T, and with no possible enlargement. By the union bound,

    rho(E_T(r_k) intersect {b_i-X_i>r_(k+1) for all i in Uc})
      >= a_k-d*a_(k+1)=a_k/2.                           (10)

Partition the Uc-space below the indicated bounds into rectangular lattice boxes, each coordinate diameter at most r_k. This is possible on its bounded support. By averaging (10), some such box C has positive mass and conditional probability of E_T(r_k) at least a_k/2.

Let V=sum_(i in T)b_i + sum_(i in Uc) max C_i, where the maxima can be taken among lattice values allowed in C. Given X_Uc in C, S<=V, and on E_T(r_k) we have V-S<=d*r_k. The distribution of V-S on this rectangular conditioning is log-concave by section 2.1, and it lies on the nonnegative h-lattice, because V and S have the same shift of that lattice. Use lambda=lambda_k. Since h<=r_0<=r_k, we have d*r_k+h<=2*d*r_k and

    lambda*(d*r_k+h) <= 2*d*lambda*r_k
       <= a_k/32 <= (a_k/2)/8.

The one-sided exponential moment bound (EM) consequently gives

    E_rho[exp(lambda*(V-S)) | C] <= 2.

As sum_(i in T)(b_i-X_i)<=V-S, this bounds its conditional exponential moment by two.

Set r=r_(k+1) and define the upper box

    A={X_i>=b_i-r/2 for all i in Uc}.

Every point of C is coordinatewise strictly below every point of A. A has positive probability by (6), since S>=s_b-r/8 forces each coordinate deficit <=r/8. Apply (3) to the negative of exp(lambda*sum_(i in T)(b_i-X_i)), an increasing function of the T coordinates. This gives

    E_rho[exp(lambda*sum_(i in T)(b_i-X_i)) | A] <= 2.

Since T contains B, (9) and lambda*d*ell<=lambda*d*r_k<=a_k/64<=1/64 yield

    E_rho[exp(lambda*Z)*1_A]
       <= exp(lambda*d*ell)*2 <= 3.                    (11)

This is a finite, exponential-moment version of upper-face purity. In particular all rank values in [s_b-r/2,s_b] belong to A.

## 6. Forbidden tilt and contradiction

For every lambda>=0 the tilted rank mass

    mu_lambda(s) = E_rho[ exp(lambda*Z) * 1_{S=s} ]

is log-concave on the h-lattice. Here is why the weights satisfy the exact theorem hypothesis. Condition on Q by augmenting the poset with the forced prefixes and suffixes. Every still-incomparable element is active. Among still-incomparable elements all comparisons are inherited, since a new transitive comparison would use x and force its endpoints comparable to x. Give weight exp(-lambda*h) to reachable active still-incomparables, and weight one to other still-incomparables. The reachable active set is an upset, so these weights are order-reversing. Give weight one to every forced predecessor of x, exp(-lambda*h) to every forced successor, and any intermediate weight to x. This is order-reversing on the whole augmented poset. The count of reachable active elements forced before x is constant on Q. Thus the product weights are proportional to exp(-lambda*G), equivalently exp(lambda*Z). Weighted Stanley proves the assertion.

Use lambda=lambda_k, theta=theta_k, gamma=gamma_k from the stopping stage. By (11),

    mu_lambda([s_b-r/2,s_b]) <= 3.                      (12)

Set the intervals I=[s_b-r/8,s_b], J=[s_b-D0,s_b]. From (6),(7),

    mu_lambda(I)>=gamma,   mu_lambda(J)>=alpha*exp(lambda*u).

Their Minkowski combination I'=(1-theta)I+theta J is contained in [s_b-r/2,s_b], since its lower-end deficit is at most r/8+theta*D0=3r/16.

We need a multiplicative, rather than additive, smoothing of the discrete mass: the maximum tilted atom could be enormous. Interpolate the tilted lattice masses divided by h log-linearly between consecutive positive-support points, setting the interpolant f zero off the support interval. The support is contiguous and the resulting f is log-concave (a single support point can be treated as a singleton domain). Define the enlarged log-concave function

    g(s) = max_{|s-t|<=h/2} f(t).

Log-concavity follows from taking a supremum of the jointly log-concave function f(t)*1_{|s-t|<=h/2}, or directly by taking convex combinations of maximizing arguments. The function g is bounded, compactly supported, and Lebesgue integrable. For any interval E, write E+[-a,a] for its a-neighborhood. The following elementary inequalities hold:

    integral_(E+[-h/2,h/2]) g >= mu_lambda(E),
    integral_E g <= 3*mu_lambda(E+[-3h/2,3h/2]).          (SM)

For the first inequality, each lattice point s in E has a cell [s-h/2,s+h/2] on which g>=mu_lambda(s)/h; these cells have disjoint interiors. For the second, f(t) is bounded by the maximum of the two neighboring lattice heights, each within h of t. Thus g(s)<=sum_{z lattice, |z-s|<=3h/2} mu_lambda(z)/h; integrate, counting at most a length 3h for each contributing point. The same proof works for a single support point.

Set I^+=I+[-h/2,h/2], J^+=J+[-h/2,h/2]. Then (1-theta)I^++theta J^+=I'+[-h/2,h/2]. Since h<=r_0<=r_k<=r/8, the further 3h/2-neighborhood of this last interval contains no lattice atom below s_b-r/2: its maximum possible deficit below s_b is 3r/16+2h<=7r/16. There are also no atoms above s_b. By (SM) and (12),

    integral_(I^+) g >= gamma,
    integral_(J^+) g >= alpha*exp(lambda*u),
    integral_((1-theta)I^++theta J^+) g <= 9.

But the log-concave measure inequality (Prékopa–Leindler) gives

    integral_((1-theta)I^++theta J^+) g
       >= (integral_(I^+) g)^(1-theta) * (integral_(J^+) g)^theta
       >= gamma^(1-theta)*alpha^theta*exp(theta*lambda*u)
       >= gamma*alpha*exp(theta*lambda*u)
       = 32,

using the choice lambda=log(32/(alpha*gamma))/(theta*u). Contradiction.

Thus the assumed absence of a chain with all insertion gaps at most epsilon is impossible. The finite theorem follows.

## 7. Rate of the threshold

Fix d. All constants implicit in this section depend only on d. Since 0<eta,r,u<=1, the definitions of kappa_k,gamma_k,theta_k and lambda_k give

    log(32/(alpha*gamma_k))
       <= C_d*(1+log(1/eta)+log(1/r))
       <= C'_d/(eta*r),
    lambda_k <= C''_d/(eta^(3/2)*r^2*u).

Also a_k>=c_d*eta^(d^2) for 0<=k<=d. Consequently each recursion step has the lower bound

    r_k(u) >= c'_d*eta^(d^2+2)*r_(k+1)(u)^2*u,

where the term r/8 in the minimum also satisfies this inequality after reducing c'_d. The terminal choice obeys

    r_d(u) >= c''_d*eta^(2*d^2)*u.

Iterating the d squaring recurrences, there exist constants c_d>0 and A_d>0 such that

    ell(u)=r_0(u) >= c_d*eta^(A_d)*u^(B_d),
    B_d=2^(d+1)-1.

For example, the exponent A_d may be taken as 2^d*(2*d^2)+(2^d-1)*(d^2+2). Reduce c_d to <=1 as necessary. The scale list satisfies u_(s+1)>=c_d*eta^(A_d)*u_s^(B_d)/2. Since u_0=1 and the sequence decreases, and H(d,epsilon) is the minimum r_0 among this list, we obtain

    log(1/H(d,epsilon))
      <= C_d * B_d^(N+1) * (1+log(1/eta)).

Here N=d(m-2), m=ceil(20/epsilon), and eta>=epsilon/21. In particular there is another constant L_d with

    log(1/H(d,epsilon)) <= exp(L_d/epsilon), 0<epsilon<1.

Thus sigma>=exp(exp(L_d/epsilon)) is sufficient. For all sufficiently large sigma, choosing epsilon=2*L_d/log(log(sigma)) proves

    min_C D(x,C) = O_d(1/log log sigma).

No claim of sharpness is made. The bound is genuinely quantitative, unlike a bare compactness argument, and the finite proof avoids a need for a scale separation of tower-exponential size.


## 8. Faster rate for incomparable-set width two

When d=2 the finite argument can be sharpened to

    min_C D(x,C) = O(log log sigma / log sigma).

For d=1, Pi(x) itself is a chain, and its insertion-gap masses are precisely the rank atoms, giving O(1/sigma) immediately by section 2.2.

For d=2 retain C0,m,eta,D0,alpha,N from section 1, but replace the separation scales by a single stage. Set

    a_0=alpha, a_1=alpha/(2*d),
    r_1=min(1, alpha*a_1/(100*C0*d)),
    kappa=eta*r_1/(64*d*D0),
    gamma=kappa^(d^2),
    theta=r_1/(16*D0),
    Lambda=log(32/(alpha*gamma))/theta.

For u in (0,1] put

    lambda(u)=Lambda/u,
    ell(u)=r_0(u)=min(r_1/8, a_0/(64*d*(1+lambda(u)))),
    h_*(u)=ell(u).

Use the same N+1 scale pairs with u_0=1 and u_(s+1)=ell(u_s)/2. Here ell(u)<u/4 because Lambda>1 and a_0<=1.

All arguments in sections 3 and 4 apply without change, choosing p' for just the one top scale r_1. In section 5, B is nonempty. If B contains both coordinates then (5) with r_0<=r_1 gives mass of E_B(r_0) at most a_1/50, contradicting (8). Thus B has exactly one coordinate. The intersection of E_B(r_0) with the event that the other coordinate has deficit <=r_1 is contained in the all-coordinate face E_all(r_1). By (5) and h<=r_0<=r_1,

    rho(E_all(r_1)) <= C0*(d*r_1+h)/alpha
                   <= a_1/50 < a_1.

There is consequently no possible enlargement of B, and the argument stops at k=0, without any further scales. Sections 5 and 6 give the same conditional exponential-moment and forbidden-tilt contradiction.

In this modified recursion Lambda and r_1 depend only on eta, not on u. In particular

    ell(u)>=c(eta)*u,
    c(eta)=min(r_1/8,a_0/(64*d*(1+Lambda)))>0.

Since d=2 is fixed, alpha and r_1 are constant multiples of eta^4 and eta^8, respectively, and D0 is a constant multiple of eta^(-1/2). The explicit formulas give Lambda=O(eta^(-17/2)*(1+log(1/eta))) and c(eta)>=c_* eta^14 for an absolute c_*>0 (reduce c_* if necessary for the whole range 0<eta<=1/20). Hence

    H_2(epsilon):=min_(0<=s<=N) ell(u_s)
       >= c(eta)*(c(eta)/2)^N,
    log(1/H_2(epsilon))
       = O(N*(1+log(1/eta)))
       = O(epsilon^(-1)*log(1/epsilon)).

Thus sigma>=exp(C*epsilon^(-1)*log(1/epsilon)) is sufficient for d=2, for an absolute C. Choosing epsilon=K*log(log(sigma))/log(sigma) with K sufficiently large establishes the claimed rate for all sufficiently large sigma. It applies in particular to ambient width-three posets.

More generally, any local transition in the finite proof where B has d-1 coordinates admits this single-stage estimate; the loss from repeated face enlargement is genuinely a higher-dimensional obstruction in the current method.

## 9. Uniform dependence on width: a growing-width theorem

The constants in the general finite proof can be bounded uniformly in d. In particular there is an absolute constant K such that for every d>=1 and 0<epsilon<1,

    sigma >= exp(exp(K*d^2/epsilon))

suffices for a chain with D(x,C)<=epsilon whenever width(Pi(x))<=d. Consequently, for sigma>e,

    min_C D(x,C) <= min(1, K'*d^2/log(log(sigma)))

for an absolute K'. Thus the existential conclusion of Q12.3 extends to sequences of posets with growing incomparable-set width satisfying

    width(Pi(x))^2 = o(log(log(sigma))).

Here is the uniform estimate, using the original recursion in section 1 rather than fixing d as in section 7. Put L=log(1/eta)>=log(20), U=log(1/u), and for a recursion step put X=log(1/r), r=r_(k+1)(u). All implicit constants below are absolute. Since eta<=1/20, d>=1, and 0<r,u<=1,

    log(1/alpha) = d^2*(L+log 2),
    log(1/a_k) = d^2*(L+log 2)+k*log(2*d) <= O(d^2*L),
    log(1/r_d(u)) <= U+O(d^2*L).

The last inequality follows by taking logarithms of each term in the terminal minimum, using k<=d and d*log(2*d)=O(d^2). Also D0=4*d/sqrt(eta) and

    kappa_k = eta^(3/2)*r/(256*d^2),
    log(32/(alpha*gamma_k))
       = log(32)+d^2*(L+log 2+log(256*d^2)+3*L/2+X)
       <= O(d^2*(L+X+log(2*d))).

Since lambda_k=16*D0*log(32/(alpha*gamma_k))/(r*u), this implies

    log(1+lambda_k) <= U+2*X+O(d^2*L).

For example, bound log(L+X+log(2*d)) by L+X+log(2*d), and absorb all remaining logarithms in O(d^2*L). The recursive minimum then gives

    log(1/r_k(u)) <= 2*X+U+O(d^2*L).

Iteration over d steps, starting from the displayed bound for r_d, yields, with B=2^(d+1),

    log(1/ell(u)) <= (B-1)*U+O(B*d^2*L).

If U_s=log(1/u_s), then U_0=0 and U_(s+1)=log(2/ell(u_s)), hence

    U_(s+1) <= B*U_s+C*B*d^2*L

with absolute C. The geometric series gives U_s<=2*C*d^2*L*B^s. For purposes of this estimate extend the list by u_(N+1)=ell(u_N)/2. By the definition of H and monotonicity of the u_s,

    log(1/H(d,epsilon)) <= U_(N+1) <= 2*C*d^2*L*B^(N+1).

It follows that

    log(log(1/H)) <= (N+1)*(d+1)*log 2+log(2*C*d^2*L)
                   <= O(d^2/epsilon),

since m=ceil(20/epsilon)<=21/epsilon, N=d*(m-2), and L=log(m)<=log(21/epsilon). This proves the claimed sufficient threshold. Taking epsilon=2*K*d^2/log(log(sigma)) whenever this is below one proves the stated uniform rate; otherwise D<=1 is automatic. This estimate uses no ambient-size-dependent constants.

## 10. Remarks

* The proof is quantitative in the standard deviation of rank and the width of the incomparable set alone; no ambient width or size parameter occurs.
* It produces a chain by reachability once the marginal insertion probabilities are known. It does not claim polynomial-time evaluation of those probabilities.
* Improving the double-exponential threshold to single-exponential or polynomial dependence on 1/epsilon is a separate quantitative direction.
* This finite proof is a second route to the general existence result, not an independent persistent-agent review of the author's earlier compactness proof. Two independent mathematical reviews and novelty adjudication are still required; no new verified-count increment.
