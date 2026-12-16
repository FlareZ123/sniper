# Quantitative refinements of the sharp arity lower bound

Agent 5, 2026-11-30. Companion to [the exact finite solution of Li–Tan's second open problem](sharp-arity-agent5.md). This note improves the lower multiplicative constants, including the fixed-arity large-degree interpretation, and gives a particularly simple elementary-symmetric-polynomial family. It does not claim the optimal numerical constant.

For m variables let

    C_m(d)=sup_P pi(P)*lambda(P)/(d*L(P)),

where P ranges over degree-d forms strictly positive on the simplex. Write C_m^infty=limsup_(d->infty) C_m(d) and C_m^all=sup_d C_m(d). Li–Tan give C_m^all<=sqrt(m-1).

## 1. Fixed arity, large degree

For every m>=2, let nu=m-1, and let q_nu and f_nu be the median and density of chi-square with nu degrees of freedom. Then

    C_m^infty >= 2*q_nu*f_nu(q_nu).

In particular

    liminf_(m->infty) C_m^infty/sqrt(m-1) >= 1/sqrt(pi).

### Balanced-count Gaussian limits, with justification

Fix m and an integer K>=2, let d tend to infinity through multiples of m, N=Kd, A=N/m, a=d/m. Use the uniform multinomial B and balanced hypergeometric H from the finite proof. For their count vector J put y_i=(J_i-a)/sqrt(a), sum_i y_i=0, and T=sum_i y_i^2.

We claim

    T under B converges in distribution to chi-square_nu;
    T under H converges to (1-1/K)*chi-square_nu.

A direct local Stirling argument suffices, so no specialized finite-population CLT is needed. Uniformly over lattice points with max_i |y_i| bounded, the multinomial mass is

    B(J)=(1+o(1))*sqrt(m)*(2*pi*a)^(-nu/2)*exp(-sum_i y_i^2/2).

Indeed use Stirling's formula for d! and each J_i!, and expand sum_i J_i log(J_i/a): the linear term vanishes and the quadratic term is sum_i y_i^2/2, with uniform O(a^(-1/2)) remainder. For the hypergeometric mass product_i binom(A,J_i)/binom(N,d), set p=1/K and sigma^2=1-p. The binomial entropy expansion around J_i/A=p gives the analogous expression

    H(J)=(1+o(1))*sqrt(m)*(2*pi*a*sigma^2)^(-nu/2)
                          *exp(-sum_i y_i^2/(2*sigma^2)).

For clarity the entropy term for each binomial is A*h(p)+sqrt(a)*y_i*h'(p)-y_i^2/(2 sigma^2)+O(a^(-1/2)), where h(s)=-s log s-(1-s)log(1-s), with the O bound uniform on every fixed compact y-set. The linear terms cancel and the constant terms cancel the denominator. Stirling prefactors give the stated leading constant.

The first nu coordinates form a lattice of spacing a^(-1/2), with last coordinate minus their sum. Thus the local estimates converge by Riemann sums on bounded continuity regions to the normal density with quadratic form sum_(i<=nu) y_i^2+(sum_(i<=nu) y_i)^2, divided by sigma^2 (sigma=1 for B). The determinant of the matrix I+11^T is m, yielding precisely the normalizing factor sqrt(m). Tightness follows from the exact mean bounds E T<=m-1 from the finite proof and Markov. This is equivalently the isotropic normal of variance sigma^2 on the dimension-nu zero-sum hyperplane. Squared norm then has law sigma^2 chi-square_nu, proving the limits.

### Median threshold

Let F_nu be the chi-square cdf. Fix K and take any threshold t strictly between (1-1/K)q_nu and q_nu. The event E={T<=t} has limiting H probability greater than 1/2, and limiting B probability less than 1/2. Both hold strictly for sufficiently large d. Define normalized coefficients c_j=1-2*1_E(j). The pairwise averaging lemma proves that the minimum lambda(P) on the full simplex is precisely 1-2 Pr_B(E)>0, attained at uniform; L(P)=1. The balanced elevated coefficient at degree N is negative since Pr_H(E)>1/2. Thus pi(P)>N-d, and taking d->infty gives

    C_m^infty >= (K-1)*(1-2F_nu(t)).

Let t decrease to (1-1/K)q_nu, using continuity. Then let integer K tend to infinity. Differentiability at q_nu and F_nu(q_nu)=1/2 give

    lim_(K->infty) (K-1)*(1-2F_nu((1-1/K)*q_nu))
        = 2*q_nu*f_nu(q_nu).

Finally, as nu->infty, the CLT for the sum of nu independent squared standard normals gives (chi-square_nu-nu)/sqrt(2nu) => standard normal. Continuity and strict increase of the limiting cdf imply (q_nu-nu)/sqrt(nu)->0. Stirling's formula gives f_nu(nu)~1/(2 sqrt(pi*nu)), and

    log(f_nu(q_nu)/f_nu(nu))
       = (nu/2-1)*log(q_nu/nu)-(q_nu-nu)/2 -> 0

by Taylor expansion and q_nu-nu=o(sqrt(nu)). Therefore 2 q_nu f_nu(q_nu)~sqrt(nu/pi). This proves the fixed-arity claim.

## 2. Simpler sparse-degree family and a larger uniform constant

There is a different, fully elementary family which gives

    liminf_(m->infty) C_m^all/sqrt(m) >= sqrt(log(2)/2),

approximately 0.5887, compared with 1/sqrt(pi) approximately 0.5642 above. Its degree is of order sqrt(m), so it complements rather than replaces the fixed-arity result.

Fix an integer A>=2 and a real mu with log 2 < mu < A log(2)/(A-1). For each m choose d=floor(sqrt(2*mu*m)) and N=A*m. For sufficiently large m, 1<=d<=m<=N. Let e_d denote the elementary symmetric polynomial of degree d and take

    P(x)=(sum_i x_i)^d - 2*d!*e_d(x).

Its normalized coefficients are -1 for count vectors with all coordinates <=1 and +1 otherwise; hence L(P)=1. On the simplex P(x)=1-2*Pr_(Mult(d,x))(all draws have distinct colors). The latter probability is maximized at uniform by the balanced-count lemma (all-distinct is exactly sum J_i^2<=d), or by the elementary symmetric polynomial inequality. So lambda(P)=1-2 B_dist, where the uniform multinomial probability is

    B_dist=(m)_d/m^d.

For the balanced hypergeometric law with A copies of each color, the distinct-color probability is

    H_dist=(m)_d*A^d/(A*m)_d
           = B_dist / ((A*m)_d/(A*m)^d).

Because d/sqrt(m)->sqrt(2mu), expanding the logarithms of the products yields B_dist->exp(-mu) and H_dist->exp(-(1-1/A)*mu). Explicitly, sum_(j=0)^(d-1) log(1-j/m)=-d(d-1)/(2m)+O(d^3/m^2), and the same expansion holds with m replaced by Am. Both errors tend to zero. By the choice of mu, the first probability is eventually below 1/2 and the second above 1/2. Thus P is positive and has a negative elevated coefficient at degree N, giving pi(P)>N-d.

Consequently

    liminf_(m->infty) C_m^all/sqrt(m)
      >= A*(1-2 exp(-mu))/sqrt(2mu).

Let mu increase to A log(2)/(A-1), then let A tend to infinity. The right hand side tends to sqrt(log(2)/2), since A(1-exp(-log(2)/(A-1)))->log 2. This proves the claimed bound. All limits are taken in the indicated order.

## 3. Remaining numerical question

Both refinements preserve the conclusion that arity exponent 1/2 is optimal. They leave the asymptotically sharp multiplicative constant between sqrt(log(2)/2) and 1 for the all-degree supremum, and between 1/sqrt(pi) and 1 for the fixed-arity large-degree limit. The elementary-symmetric family is especially concise for demonstrating the uniform arity obstruction, while the finite Pearson-moment construction remains the self-contained nonasymptotic proof for arbitrarily large degrees at each sufficiently large arity.
