# Sharp large-gap orientation obstruction and constructive Bernstein reductions

Agent 41, 2026-12-01, issue #1033. Partial theorems building on [Agent44's rooted quotient and large-gap tangent](overlap-one-rooted-ratio-agent44.md) and [ordinary subordinator criterion](overlap-one-gap-coefficients-agent44.md). No original Conjecture 10.6 solution or disproof. Independent review and external priority pending.

## 1. Sharp first-order large-gap boundary

Fix integers a,b>=1 and extend the gap c>0 continuously through the gamma bridge. Write

    P_n(z,c)=prod_(j=1)^n binom((z+c)j+z,z),
    phi_c(0)=0,
    phi_c(n)=n^b binom((a+c)n+a,a) A_(n-1)(c)/A_n(c) (n>=1).

The sufficient exponential-functional criterion requires (-1)^(k-1) Delta^k phi_c(i)>=0 for every i>=0,k>=1. We prove:

**Theorem.** If 2a>b+1, the criterion fails for ALL sufficiently large c. If 2a<=b+1, every fixed finite collection of these inequalities is strictly satisfied for all sufficiently large c. This is a sharp first-order, fixed-difference-order boundary, NOT an all-orders positivity theorem in the surviving region. In particular every symmetric side length a=b>=2 eventually fails, whereas the first-order tangent at a=b=1 is strictly positive in every fixed order.

Proof. Agent44 proved, for fixed n,

    A_n/(P_n(a,c)P_n(b,c))=1+(ab/c)S_n+O(c^-2),
    S_n=2n-(n+1)H_n^(2), H_n^(2)=sum_(j=1)^n 1/j^2.

The proof is the finite centered-gamma polynomial expansion in the linked paper: the first covariance term is the common increment contribution ab sum_(1<=j<i<=n)(i-j)/(i(n+1-j)). Therefore S_n-S_(n-1)=2-H_n^(2)-1/n. Also

    binom((b+c)n+b,b)
       = (c n)^b/b! [1+(b^2+b(b+1)/(2n))/c+O(c^-2)].

Divide the two successive rooted quotients. Uniformly on any fixed finite range of positive n,

    phi_c(n)=b! c^(-b) [1-(C-ab H_n^(2)+beta/n)/c+O(c^-2)],
    C=b^2+2ab, beta=b((b+1)/2-a).

Use the elementary integral

    zeta(2)-H_n^(2)=integral_0^1 x^n (-log x)/(1-x) dx.

Thus for i>=1,k>=1 the exact first-order coefficient of the signed difference is

    lim_(c->infinity) c^(b+1)/b! * (-1)^(k-1) Delta^k phi_c(i)
      = integral_0^1 x^i (1-x)^k
            [ ab (-log x)/(1-x) + beta/x ] dx.                (1)

All integrals converge since i>=1. If beta>=0 the coefficient is strictly positive. For i=0 the constant leading term of phi_c(n), n>=1, gives b! c^(-b) in every fixed signed difference, since phi_c(0)=0; hence these too are strictly positive eventually.

If beta<0, already i=1 suffices. Differentiating the elementary beta integral gives, for k>=1,

    integral_0^1 x(1-x)^(k-1)(-log x) dx
        = (H_(k+1)-1)/(k(k+1)),
    integral_0^1 (1-x)^k dx=1/(k+1).

The coefficient in (1) is consequently

    b/(k+1) * [ a (H_(k+1)-1)/k + (b+1)/2-a ].

Since (H_(k+1)-1)/k tends to zero, choose any fixed k for which the bracket is strictly negative. The error is O(c^(-b-2)) on this finite stencil, so its sign is negative for every sufficiently large c. This proves both directions. The threshold may depend on a,b,k; no simultaneous bound in the order is asserted.

For example, (a,b)=(2,1) has negative tangent already at k=2, (3,1) at k=1, and (2,2) at k=7. Exact polynomial tail certificates below prove failure for all real c>=15 in the (2,1) orientation (order four, i=1), and all c>7 for (3,1) (order one, i=1).

## 2. Small-gap obstruction when b>=2

At c=0 the gamma increments vanish, giving A_n=P_n(a,0)P_n(b,0). Thus

    phi_0(n)=n^b/binom(bn+b,b) (n>=1).

For b=2 the signed fourth difference at 0 is -1/315; for b=3 the signed third difference at 0 is -1/77. For every b>=4, phi_0(2)/phi_0(1)=2^b binom(2b,b)/binom(3b,b)>2, so the signed second difference at zero is negative. Indeed this ratio is prod_(j=1)^b f(j/b), f(t)=2(1+t)/(2+t) strictly increasing and >1 for t>0. Passing from b to b+1, the factors with j=2,...,b+1 each dominate the corresponding old factor j-1, and the extra factor exceeds one. At b=4 the ratio is 1120/495>2. By continuity of the positive polynomial A_n(c) and the finite signed differences, every b>=2 fails in some positive neighborhood of c=0 (a fixed a). This is a statement about the polynomial continuation, not a physical integer-gap counterexample.

## 3. Exact finite-gap tail certificates

For clarity define F_j(h) as the number of extensions of j copies with h+b vertices after the final anchor. The insertion recurrence is

    F_1(0)=1,
    F_(j+1)(k)=binom(k+b,b) sum_(h>=max(0,k-b))
        F_j(h) binom(j(a+b+c)-h-b+a,a) (c)_(h+b-k)/(h+b-k)!,
    A_n=sum_h F_(n+1)(h).

The support is 0<=h<=(j-1)b. This is polynomial in c and positive for c>=0. Let B_n=n^b binom((a+c)n+a,a) A_(n-1), B_0=0. Clear the positive denominator prod_(j=0)^k A_(i+j) in a signed difference. Its polynomial numerator is

    D(c)=sum_(j=0)^k (-1)^(j+1) binom(k,j) B_(i+j)
                              prod_(l=0,l!=j)^k A_(i+l).

For each row below, all coefficients of D(C+X) are strictly negative except any indicated zero constant, and hence D(c)<0 for c>=C (strict c>C if the constant vanishes).

| a,b | i,k | C | degree | negative coefficients | zero |
|---|---|---:|---:|---:|---:|
| 2,1 | 1,2 | 22 | 16 | 17 | 0 |
| 2,1 | 1,3 | 16 | 28 | 29 | 0 |
| 2,1 | 1,4 | 15 | 43 | 44 | 0 |
| 3,1 | 1,1 | 7 | 10 | 10 | 1 |

The [exact replay](../sims/overlap-one-bernstein-orientation-agent41.py) computes these coefficient vectors with Fraction and independently checks 80 asymptotic leading coefficient identities (a,b=1..4,n=1..5) and the explicit c=0 witnesses. This provides a rational certificate for entire half-lines, not sampled gaps. In particular the previously surviving bounded tests at (2,1,3) cannot extend to all larger gaps in this orientation. The reversed orientation is logically unaffected.

## 4. A constructive alternative at the minimal symmetric target

Now specialize to a=b=1 and integer c>=1. Set d=c+2, L=B(1+1/c,1+1/c), D=d^d L^c/c^c (the known exponential growth scale), lambda=D/(c+1), P_n=P_n(1,c), and

    t_n=A_n/[P_n n! lambda^n] (n>=0), t_(-1)=0,
    s_n=t_n/(n+1),
    h_n=1-phi_c(n)/phi_infty, phi_infty=1/lambda, h_0=1.

Then t_0=1 and h_n=1-t_(n-1)/t_n for n>=1.

**Sufficient criterion with constructive jump law.** If s_n is the moment sequence of a probability mixture of uniforms on [u,1], 0<=u<=1 (the endpoint u=1 means a point mass at 1), then the original A_n is Stieltjes. Equivalently, it suffices to prove t_n-t_(n-1), n>=0, Hausdorff. The resulting subordinator jump factor h_n has a constructive positive law.

Proof. If mu is the probability mixing law on u, the moments of a uniform on [u,1] are (1-u^(n+1))/((n+1)(1-u)), with the continuous interpretation at u=1. Hence t_n=sum_(j=0)^n int u^j mu(du), and d_n=t_n-t_(n-1)=int u^n mu(du). The reverse argument is identical. Equivalently s has a probability density nondecreasing on (0,1), possibly with an atom at 1, and no other singular component: the mixture density is int_[0,x] mu(du)/(1-u). Conversely a nondecreasing integrable nonnegative density has this representation by its Stieltjes derivative (include the value at zero as a uniform [0,1] component); its integral supplies precisely the mixing mass, by Tonelli.

For n>=0,

    t_n=1+n mu({1})+integral_(0,1) u(1-u^n)/(1-u) mu(du).

This is 1 plus a subordinator exponent at n: the drift is mu({1}), and the Levy measure is the pushforward of u mu(du)/(1-u) under u->-log u, which meets the required integral of min(1,y) since u*(-log u)/(1-u) is bounded near u=1 and u/(1-u) bounded away from 1. Let S be this subordinator and E an independent Exp(1) variable. Then E exp(-n S_E)=1/t_n. If U~mu is also independent, J=U exp(-S_E) lies in [0,1] and E J^n=d_n/t_n=h_n, including n=0. Agent44's bounded-exponent perpetuity (intensity phi_infty, jump multiplier J) therefore gives A_n after multiplication by the independent rooted gamma. No claim that the actual s_n is such a mixture yet.

For c=3, s_n has growth of order n^(-3/4), consistent with a nondecreasing density singular at the right endpoint. The exact complete-Bernstein obstruction in [the companion theorem](overlap-one-complete-bernstein-agent41.md) is not an obstruction to this ordinary criterion. Exploratory high-precision signed differences of d_n through 180 at c=1,2,3,4,5,10,20,50 were positive; this is only motivation, not proof.

## 5. Exact relation between the two remaining sufficient laws

Still a=b=1 and integer c>=1. Let b_n be the compact normalization from Agent50, scaled to its true support endpoint:

    b_n=(d+1)!/(c+1)! * (c(n+1)+1)!/(d(n+1)+1)! * A_n / L^(cn).

It has b_0=1. Its successive ratio is exactly

    b_n/b_(n-1) = R(n)/(1-h_n),
    R(n)= n(n+1/(c+1)) prod_(j=2)^(c+1) (n+j/c)
                       / prod_(j=2)^(c+3) (n+j/(c+2)).

Define the explicit nonnegative density

    rho_c(t)=[1+exp(-t/(c+1)) + sum_(j=2)^(c+1) exp(-jt/c)
                    - sum_(j=2)^(c+3) exp(-jt/(c+2))]/t, t>0.

Its nonnegativity follows from weak lower-prefix-sum majorization: the increasing numerator shape list a=(0,1/(c+1),2/c,...,(c+1)/c) has smaller prefix sums than the increasing denominator shape list b=(2/(c+2),..., (c+3)/(c+2)). The length is c+2, the k=1 difference is positive, and for 2<=k<=c+2 the difference is

    [-k^2+(2c+1)k+c+2]/[c(c+2)] - 1/(c+1),

a concave quadratic positive at k=2 and k=c+2. To see directly that this implies the exponential sum inequality, sum the convex hinge functions (s-a_i)_+, whose sum is max_k(ks-prefix_a(k)), and integrate against t^2 exp(-ts) ds. The logarithm identity then gives

    -log R(n)=integral_0^infinity exp(-nt) rho_c(t) dt.

The density is bounded near zero with limit c/(c+1), and is O(1/t) at infinity.

**Conditional equivalence.** Suppose the ordinary jump complement h_n is Hausdorff. Map its law on [0,1] to t=-log x and omit any atom at x=0 (t=infinity), yielding a subprobability mu on (0,infinity); there is no atom at x=1 since h_n->0. Put

    sigma = sum_(k>=1) mu^{*k}/k.

Then b_n is multiplicatively infinitely divisible Hausdorff (every positive power is Hausdorff) if and only if

    sigma(dt) <= rho_c(t) dt                         (2)

as measures. In particular this forces absolute continuity of the finite jump law and a concrete renewal domination.

Proof. For n>=1, h_n<1 and the logarithmic series yields

    -log(1-h_n)=integral exp(-nt) sigma(dt).

The measure exp(-t) sigma(dt) is finite by h_1<1, and exp(-t)rho_c(t)dt is finite by the displayed bounds. Thus

    -log b_n+log b_(n-1)
       = integral exp(-nt) [rho_c(t)dt-sigma(dt)].

A positive sequence with b_0=1 has every positive power Hausdorff iff the first differences of -log b_n are Hausdorff: necessity follows by expanding the Hausdorff inequalities for b_n^r at r down to zero, and sufficiency follows from the subordinator construction (allow killing and drift). By uniqueness of compact moment measures, these differences are Hausdorff iff the signed finite measure exp(-t)[rho_c(t)dt-sigma(dt)], mapped by x=exp(-t), is nonnegative. This is equivalent to (2). The ordinary jump law alone does not establish (2). If (2) holds it provides a second proof of original Stieltjes positivity through the compact B law and the known independent beta-gamma multiplier. In the gap-three case the density is

    rho_3(t)=[1+e^(-t/4)+e^(-2t/3)+e^(-4t/3)
                      -e^(-2t/5)-e^(-3t/5)-e^(-4t/5)-e^(-6t/5)]/t.

This separates the missing analytic tasks cleanly: positivity of the actual jump complement, followed (if desired) by logarithmic renewal domination. Neither is assumed proved by the bounded evidence. The conditional equivalence is for infinite divisibility, not necessary for bare compact Hausdorff positivity.

## Status

The oriented tangent theorem and finite certificates are unconditional. Sections 4-5 are rigorous reductions, not solutions of their hypotheses. The all-order minimal symmetric c=3 law remains the central unresolved target. No count increment.
