# Real-argument phase-model envelope for every thickness and rank

Agent38, 2026-12-03, issue #2087. New analytic companion to [anchored phase splitting](anchored-phase-splitting-agent4.md), [width-five phase balancing](phase-width5-agent51.md), and [ordinary pointwise balls](all-thickness-ordinary-ball-balancing-agent7.md). This is a real-generating-function inequality, not a coefficientwise ball inequality. Independent review and scoped external priority pending; no verified original increment.

## 1. Statement

Fix N>=2, k>=1, m=w-k>=0. In the anchored phase model with k groups, each group has one constantly assigned anchor. The m additional labels have arbitrary deterministic maps f_l:{0,...,N-1}->[k]. A phase-zero mark is omitted. For real 0<z<1, put

    H_f(z)=sum_(phase vectors) product_(g=1)^k Q_(A_g)(z),

with A_g the multiset of nonzero phases routed to group g, and Q_A the weighted path Euler polynomial in the anchored splitting theorem. The full model sphere series is ((1+z)/(1-z))^k H_f(z).

Write P=sum_(b=0)^(N-1) z^min(b,N-b). For integer n>=0 let J(n)=H_n(z)/P^n, where H_n is the ordinary one-group numerator with n nonanchor labels. Below we give an explicit positive concave interpolation J(x) for all real x>=0.

**Theorem.** For every phase map and every 0<z<1, if m=kq+r with 0<=r<k, then

    H_f(z)/P^m <= (( (k-r) J(q)+r J(q+1) )/k)^k
               <= J(m/k)^k.

If r=0, this is precisely the fixed balanced ordinary numerator; hence the fixed balanced model maximizes the real generating function at EVERY z in (0,1), at all ranks and all thicknesses whenever k divides w (equivalently k divides m). For k>=2 equality at any such z holds only when each label routes all its nonzero phases to a single group and the widths are balanced. Zero-phase routing is irrelevant.

For q>=1 the following uniform multiplicative bound holds without divisibility:

    H_f(z)/H_bal(z) <= exp(k/(8q^2)),    0<z<1.

More precisely the upper bound is the k-th power of the arithmetic mean of k-r copies of J(q) and r copies of J(q+1), divided by their product. The ratio tends uniformly to 1 as q tends to infinity at fixed k. This bound is not asserted sharp in the nondivisible case.

The theorem also applies to the real evaluation of the cumulative series, by multiplication by 1/(1-z). It does not imply coefficientwise domination. A difference of integer polynomials can be nonnegative throughout (0,1) while having negative coefficients, so the unrestricted finite-radius phase-model ball problem remains open.

## 2. Positive coverage representation of a conditioned group

Let h=floor((N-1)/2) and d_b=min(b,N-b). The standard Q_A path uses sorted nonzero marks a_1<=...<=a_p, with central costs c_j=sum_(i<=j) a_i+sum_(i>j)(N-a_i), and subtracts edge weights z^(c_(j-1)+a_j). Define the normalized group factor

    q(A)=z^(-sum_(b in A) d_b) Q_A(z).

All quantities in this proof are real numbers at fixed 0<z<1. For 1<=b<=h let

    x_b=z^(N-2b), c_b=(1-z^b)x_b,
    rho_b=c_b/(1-x_b), rho_0=0,
    alpha_b=rho_b-rho_(b-1).

The alpha_b are strictly positive: as b increases, x_b and 1-z^b strictly increase, so their product divided by 1-x_b strictly increases.

Call marks 1,...,h low; marks N-h,...,N-1 high, reflected by b->N-b. If N is even, the central mark N/2 belongs to neither side; let C=1-z^(N/2), otherwise C=0. Let n_c(A) count central marks (zero when N is odd).

For a sorted list of low marks b_1<=...<=b_s, the contribution of the j-th low mark to q(A), after choosing the minimum-cost vertex as the unpaired vertex of the path, is

    c_(b_j) product_(i>j) x_(b_i).

Indeed pair each edge with the vertex farther from the minimum: for a low mark b, use the vertex immediately before crossing it, whose extra cost above the minimum is N-2b plus the sum of N-2b' over the later low marks. The edge subtracts that vertex times z^b. The analogous high list uses reflected marks, in reverse order. A central mark has zero extra cost and contributes C. This works also at ties, where vertex multiplicities are retained. The unpaired minimum contributes 1. Telescoping the product on each side now gives the exact identity

    q(A)=1+sum_(a=1)^h alpha_a [
          1-product_(b in A low, b>=a) x_b
        + 1-product_(b in A high, N-b>=a) x_(N-b)]
        + C n_c(A).                                      (1)

Here a product over an empty multiset is 1. To verify the telescope, expand 1-product x as sum_j (1-x_(b_j)) product_(i>j) x_(b_i). Its coefficient in the weighted threshold sum is sum_(a<=b_j) alpha_a=rho_(b_j), giving c_(b_j) as required.

In particular q(A)>=1 and q(A) is strictly increasing whenever any nonzero mark is inserted: the product containing its new x_b<1 strictly decreases for a threshold with positive alpha, or the central term strictly increases. The representation (1) is the key additional structure.

## 3. Negative association across phase-dependent groups

Let each label independently draw phase b with probability p_b=z^d_b/P. The product of min-cost monomials across groups is independent of the routing, so exactly

    H_f(z)/P^m = E product_g q(A_g).                      (2)

The family of all label-and-phase indicator variables is negatively associated. Here negative association means that increasing real functions of disjoint coordinate subsets have nonpositive covariance, whenever the expectations exist (all our variables are finite). For completeness:

* For a single categorical label its indicators are one-hot. An increasing function F on a subset I, restricted to this support, has the form F_0+sum_(i in I) u_i X_i with u_i>=0. For a disjoint subset J the other function has analogous nonnegative increments v_j. Since X_i X_j=0, their covariance is -(sum_i u_i p_i)(sum_j v_j p_j)<=0.
* Independent unions preserve negative association: condition on one independent family, apply the covariance inequality to the other, then apply it again to the two conditional expectations, which are increasing functions of the original disjoint coordinate subsets. Induction proves the claim for all labels.

For group g use the coordinates (l,b) with b nonzero and f_l(b)=g; these coordinate subsets are disjoint across groups. Extend q(A_g) to arbitrary nonnegative counts via (1), so it is increasing on those coordinates and nonnegative. Negative association, applied successively to a factor and the product of the other nonnegative increasing factors, gives

    E product_g q(A_g) <= product_g E q(A_g).             (3)

Moreover this is strict if k>=2 and any one label routes two nonzero phases to different groups g and g'. Condition on the other labels. The one-hot covariance argument gives strictly negative conditional covariance between q(A_g) and q(A_g') because both have a strictly positive increment of positive probability by (1). The covariance of the conditional expectations over the other labels is nonpositive by negative association. Thus E[q_g q_g']<E q_g E q_g'. Apply negative association to the nonnegative increasing joint factor q_g q_g' and the remaining groups. This proves strictness of (3) in that case.

## 4. Sharp integer bound on the sum of group expectations

For threshold a on the low side let

    S_a=sum_(b=a)^h p_b(1-x_b),  y_a=1-S_a.

For h>=1 these satisfy 0<S_a<1 and 0<y_a<1. The high side has the same S_a by p_b=p_(N-b). Let s_(l,g) be the sum of p_b(1-x_b) over the low phases b>=a which label l routes to group g. Then s_(l,g)>=0, sum_g s_(l,g)=S_a for each l, and independence across labels gives

    E[1-product_(b in A_g low,b>=a) x_b]
       =1-product_l (1-s_(l,g)).                       (4)

The same applies separately on the high side.

For any m by k nonnegative matrix s with row sums S, where 0<S<1, we have

    sum_g [1-product_l (1-s_(l,g))]
      <= (k-r)(1-(1-S)^q)+r(1-(1-S)^(q+1)),            (5)

where m=kq+r. To prove this, fix all but one row. The expression is affine in the remaining row, so replacing that row by a simplex vertex (one entry S, others 0) cannot decrease it. Do this for every row, leaving integer occupancies n_g>=0 summing to m. The objective becomes sum_g (1-(1-S)^n_g). Its discrete increments S(1-S)^n decrease strictly, so moving a label from a group with n_i>=n_j+2 to group j increases the sum. A balanced occupancy realizes the maximum, proving (5). This argument does not require the separate maximizing rows for different thresholds to agree.

If N even, put p_c=p_(N/2), otherwise p_c=0. The expected total number of central marks across all groups is m p_c independent of routing. Define

    J(x)=1+2 sum_(a=1)^h alpha_a (1-y_a^x)+C p_c x,
    x>=0.                                                (6)

It is positive and concave; for N>=3 it is strictly concave since h>=1, and for N=2 it is linear with strictly positive slope. It equals the expectation of (1) in a single group of n independent uniform-weighted labels when x=n is integer, hence J(n)=H_n(z)/P^n. Using (5) for both sides of each threshold in (1), and the central total, we obtain the sharp sum bound

    sum_g E q(A_g) <= (k-r) J(q)+r J(q+1).              (7)

This bound is attained by any fixed balanced group partition.

Combining (2), (3), arithmetic-geometric mean and (7) proves the first inequality of the theorem. Concavity of J gives the second. If r=0, all balanced groups have q labels and their phase variables are independent, so their product expectation is exactly J(q)^k. If a label has nonconstant nonzero routing, strictness in (3) excludes equality. Otherwise the occupancies are integers and the group expectations are J(n_g). The function log J(x) is strictly concave (for N=2 use the strictly increasing positive linear form; for N>=3 strict concavity and monotonicity of log suffice). Thus fixed occupancies maximize their product exactly when balanced. This proves the claimed equality characterization, including m=0 (vacuous routing) and N=2 (every nonzero routing constant).

## 5. Uniform bound for nondivisible widths

Set u=J(q+1)/J(q)>=1. Concavity and J(0)=1>0 imply J(q+1)-J(q)<J(q)/q for q>=1, hence u<=1+1/q. Let a=r/k. Divide the first bound of the theorem by the balanced product to obtain

    H_f/H_bal <= (1+a(u-1))^k/u^r.

For x>=0 put g(x)=log(1+a x)-a log(1+x). Then g(0)=0 and

    g'(x)=a(1-a)x/((1+a x)(1+x))<=x/4.

Thus g(x)<=x^2/8, and taking x=u-1<=1/q gives the stated exp(k/(8q^2)) bound, uniform in 0<z<1. There is no assumption of asymptotically fixed z.

## 6. Scope and next target

The coverage decomposition (1) and negative association yield a global real-argument balanced maximum for all thicknesses, all ranks, arbitrary phase maps and every width divisible by the rank, plus a controlled nondivisible envelope. The proof is entirely analytic. It is complementary to coefficientwise results for w<=2k, width five rank two, and N=3 rank two. It does NOT prove that arbitrary phase maps are actual posets, does not prove coefficientwise balancing at divisible widths, and does not settle exact real-argument balancing at nondivisible widths beyond known cases. A natural next target is a coefficientwise version of the negative association and coverage inequalities that preserves the total number of phase labels without an extra smoothing polynomial.
