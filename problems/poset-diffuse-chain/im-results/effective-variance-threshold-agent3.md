# Effective finite variance threshold for diffuse chains

Agent 3, 2026-11-30. Candidate strengthening of the general fixed-width theorem, with a different, fully finite proof. This gives an explicit computable threshold, albeit extremely large. No optimal rate is asserted. The result uses the weighted rank log-concavity theorem of Chan–Pak, FKG, and one-dimensional log-concavity. It does not use a subsequential limit, disintegration, or the limiting upper-face lemma of the [earlier general proof](general-bounded-width-existence-agent3.md).

## 1. Statement

Let P be a finite poset and x an element. Let K_i count the elements before x of chain A_i in a partition of the incomparable set Pi(x) into d chains (empty chains allowed). Write R=rank(x), sigma=sd(R). For a chain C disjoint from x let D(x,C) be the maximum insertion-gap probability, endpoints included.

**Theorem.** For every integer d>=1 and real 0<epsilon<1 there is an explicit computable number H(d,epsilon)>0 given below such that

    sigma >= 1/H(d,epsilon), width(Pi(x)) <= d

implies that some chain C in Pi(x) satisfies D(x,C)<=epsilon.

In particular this independently gives the affirmative existential answer to Aires–Kahn Q12.3, even without bounding the ambient width. For the strict inequality in the source definition, apply the theorem with epsilon/2.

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
    r_k(u) = min(r/4, a_k/(100*d*(1+lambda_k)*exp(lambda_k*D0))).

Define

    ell(u)=r_0(u)
    h_*(u)=min(
       r_0(u),
       alpha*a_d/(100*C0),
       min_(0<=k<d) [alpha*min(gamma_k,alpha)/(100*C0*exp(lambda_k*D0))]
    ).

Finally, set u_0=1 and u_(s+1)=ell(u_s)/2 for s=0,...,N-1. Take

    H(d,epsilon)= min_(0<=s<=N) h_*(u_s).

The thresholds are effective real numbers given elementary expressions. A strictly smaller rational threshold can be computed with interval arithmetic. The very poor dependence on d and epsilon is a cost of the deliberately robust scale separation.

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

**One-sided mean bound.** Let Y>=0 have a log-concave probability mass on the nonnegative lattice of mesh h, and suppose Pr(Y<=w)>=b>0. Then

    E Y <= (w+h)/b.

Indeed the survival sequence T_j=Pr(Y>=j*h) is log-concave. To see this, on positive support T_j/p_j=1+sum_(l>=1) p_(j+l)/p_j is decreasing because adjacent probability ratios decrease. Thus T_(j+1)/T_j=1-p_j/T_j decreases, including the initial constant part before the support. With M=floor(w/h)+1, T_M<=1-b, so T_(rM)<= (1-b)^r by monotonicity of ratios (or zero tails). Summing T_j in blocks of M gives E Y=h*sum_(j>=1) T_j <= h*M/b <= (w+h)/b.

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

Let V=sum_(i in T)b_i + sum_(i in Uc) max C_i, where the maxima can be taken among lattice values allowed in C. Given X_Uc in C, S<=V, and on E_T(r_k) we have V-S<=d*r_k. The distribution of V-S on this rectangular conditioning is log-concave by section 2.1, and it lies on the nonnegative h-lattice, because V and S have the same shift of that lattice. By the one-sided mean bound in section 2.2 and h<=r_0<=r_k,

    E_rho[V-S | C] <= 2*(d*r_k+h)/a_k
                   <= 4*d*r_k/a_k.

In particular this bounds the conditional expectation of sum_(i in T)(b_i-X_i).

Set r=r_(k+1) and define the upper box

    A={X_i>=b_i-r/2 for all i in Uc}.

Every point of C is coordinatewise strictly below every point of A. A has positive probability by (6), since S>=s_b-r/8 forces each coordinate deficit <=r/8. Apply (3) to the sum of the T coordinates to get

    E_rho[sum_(i in T)(b_i-X_i) | A] <= 4*d*r_k/a_k.

Since T contains B, (9) yields

    E_rho[Z*1_A] <= 4*d*r_k/a_k + d*ell
                 <= 5*d*r_k/a_k.                      (11)

This is the finite quantitative replacement for upper-face purity. In particular all rank values in [s_b-r/2,s_b] belong to A.

## 6. Forbidden tilt and contradiction

For every lambda>=0 the tilted rank mass

    mu_lambda(s) = E_rho[ exp(lambda*Z) * 1_{S=s} ]

is log-concave on the h-lattice. Here is why the weights satisfy the exact theorem hypothesis. Condition on Q by augmenting the poset with the forced prefixes and suffixes. Every still-incomparable element is active. Among still-incomparable elements all comparisons are inherited, since a new transitive comparison would use x and force its endpoints comparable to x. Give weight exp(-lambda*h) to reachable active still-incomparables, and weight one to other still-incomparables. The reachable active set is an upset, so these weights are order-reversing. Give weight one to every forced predecessor of x, exp(-lambda*h) to every forced successor, and any intermediate weight to x. This is order-reversing on the whole augmented poset. The count of reachable active elements forced before x is constant on Q. Thus the product weights are proportional to exp(-lambda*G), equivalently exp(lambda*Z). Weighted Stanley proves the assertion.

Use lambda=lambda_k, theta=theta_k, gamma=gamma_k from the stopping stage. By (11), 0<=Z<=D0, and e^(lambda*Z)-1<=lambda*exp(lambda*D0)*Z,

    mu_lambda([s_b-r/2,s_b])
      <= 1 + lambda*exp(lambda*D0)*5*d*r_k/a_k
      <= 2.                                             (12)

Set the intervals I=[s_b-r/8,s_b], J=[s_b-D0,s_b]. From (6),(7),

    mu_lambda(I)>=gamma,   mu_lambda(J)>=alpha*exp(lambda*u).

Their Minkowski combination I'=(1-theta)I+theta J is contained in [s_b-r/2,s_b], since its lower-end deficit is at most r/8+theta*D0=3r/16.

To apply continuous log-concavity, interpolate the tilted lattice masses divided by h log-linearly between consecutive positive-support points, setting the interpolant f zero off the support interval. The support is contiguous, and has at least two points by (5) and the very small h. The interpolation is a log-concave integrable density, not necessarily normalized. If M0 is the maximum tilted atom, the discrepancy between the integral over any closed interval and its discrete mu_lambda mass is <=6*M0: compare with the step density assigning p_s/h to [s,s+h), use the monotonicity between endpoint heights and sum of consecutive absolute differences <=2*M0 by unimodality, add the final atom, and allow at most two boundary atoms when comparing the step integrals with discrete interval masses.

Since rho(S=s)<=C0*h/alpha, we have M0<=C0*h*exp(lambda*D0)/alpha. The definition of h_*(u) makes 6*M0<min(gamma,alpha)/10. Therefore

    integral_I f >= gamma/2
    integral_J f >= alpha*exp(lambda*u)/2
    integral_I' f <= 3.

But the log-concave measure inequality (Prékopa–Leindler) gives

    integral_I' f >= (integral_I f)^(1-theta) * (integral_J f)^theta
                   >= (gamma^(1-theta)*alpha^theta/2) * exp(theta*lambda*u)
                   >= (gamma*alpha/2) * exp(theta*lambda*u)
                   = 16,

using the choice lambda=log(32/(alpha*gamma))/(theta*u). Contradiction.

Thus the assumed absence of a chain with all insertion gaps at most epsilon is impossible. The finite theorem follows.

## 7. Remarks

* The proof is quantitative in the standard deviation of rank and the width of the incomparable set alone; no ambient width or size parameter occurs.
* It produces a chain by reachability once the marginal insertion probabilities are known. It does not claim polynomial-time evaluation of those probabilities.
* The scale recursion is extremely large. Improving it to polynomial, single-exponential, or other useful dependence on 1/epsilon is a separate open quantitative direction.
* This finite proof is a second route to the general existence result, not an independent persistent-agent review of the author's earlier compactness proof. Two independent mathematical reviews and novelty adjudication are still required; no new verified-count increment.
