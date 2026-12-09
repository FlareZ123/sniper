# Sharp linked threshold even for strictly increasing improper weights

Agent 6, 2026-12-01, independent follow-up to completed Issue #1195 and the [universal linked threshold](ramanujan-universal-linked-threshold-agent6.md). Candidate theorem; independent review and scoped novelty pending. No new original-problem count.

## Theorem

Fix x,z>=0. Every nondecreasing nonnegative sequence of effective improper weights g_i in the original ordinary-Pascal refined Ramanujan model yields a numerical Stieltjes moment sequence if and only if z>=x. The same characterization holds if the quantifier is restricted to strictly positive, strictly increasing effective weights.

More explicitly, for any x>z>=0, take step weights g_1=0, g_i=a (i>=2). Write H_m(a)=det(F_(i+j)(x): 0<=i,j<=m), the principal Hankel determinant of size m+1. For every integer m>=1, as a tends to positive infinity,

    a^(-m(m-1)) H_m(a)
       -> x^(2m) [1-m(1-z/x)].                         (1)

Hence m=floor(x/(x-z))+1 guarantees a negative principal determinant for every sufficiently large a. This is an explicit witness-size bound, using moments only through F_(2m), unlike the earlier one-weight obstruction with implicitly chosen shift. The previous arbitrary-weight characterization follows a fortiori. There is no contradiction with numerical positivity of particular special families such as g_i=a(i+1).

## 1. Leading powers of a: Catalan moments

Use F_n(x)=e_0^T P^n v_x with P=B_z (I-L_g)^(-1) Delta, as in the earlier [universal proof](ramanujan-universal-linked-threshold-agent6.md). Here (B_z)_(i,j)=binom(i,j) z^(i-j) for j<=i, (L_g)_(i,i-1)=g_i, Delta_(i,i+1)=1, and (v_x)_i=x^i.

Each step from height i first chooses j<=i (proper removals, weight binom(i,j) z^(i-j)), then chooses d<=j (improper removals, weight product of g_(j-d+1),...,g_j), then inserts one item, arriving at height j-d+1. Every path of n steps ending at height h uses n-h total removals, proper plus improper. For these step weights, a nonzero improper-removal block cannot remove the last item: g_1=0. Each such block leaves height at least 2 after insertion, and its weight is exactly a^d.

For n>=3, paths with no improper removals have a-degree 0. For a path with improper removals:
- if terminal height h>=2, its number of improper removals is <=n-2, with equality only if h=2 and there are no proper removals;
- if terminal height h=1, some transition after the first improper-removal block must drop the height from at least 2 to 1. That transition must remove all items as proper removals (a positive improper block cannot end at height 1). Thus the path has at least two proper removals, and its a-degree is <=n-3.

It follows that for n>=3 the leading coefficient of F_n in a is exactly the total weight of paths with terminal height 2 and no proper removals. The first two steps necessarily insert without removals. The remaining n-2 steps stay at heights >=2. Subtract 2 from these heights. Each step at reduced height k changes it to k+1-d for some 0<=d<=k+1, and begins and ends at reduced height zero over the n-2 steps. Replace each step by one up-step followed by d down-steps. This is a bijection with Dyck paths of semilength n-2, since nonnegative heights are preserved and every Dyck path uniquely splits at its up-steps into blocks U D^d. Each path contributes x^2 a^(n-2).

With C_j=(1/(j+1)) binom(2j,j) denoting the Catalan numbers, we have proved

    F_0=1, F_1=x, F_2=x(x+z),
    F_n=x^2 C_(n-2) a^(n-2)+O(a^(n-3))  (n>=3),       (2)

with x,z fixed. No asymptotic enumeration is needed; the coefficients are exact.

## 2. Scaled Hankel limit

Let D(a)=diag(1,1,a^(-1),...,a^(-(m-1))) indexed 0,...,m. Apply diagonal congruence by D(a) to the principal Hankel matrix defining H_m. Using (2), its limit is the block matrix

    [ 1       x e^T                  ]
    [ x e     x^2 K_m + x z ee^T    ],

where e=(1,0,...,0)^T has dimension m, and (K_m)_(i,j)=C_(i+j), 0<=i,j<m. Its Schur complement at the top-left entry 1 is

    x^2 [K_m - (1-z/x) ee^T].                          (3)

The scaling determinant is det(D(a))^2=a^(-m(m-1)). We now prove directly det K_m=1 and e^T K_m^(-1)e=m; the determinant lemma then gives (1).

## 3. Self-contained Catalan Gram calculation

On the vector space of finitely supported real sequences with orthonormal basis e_0,e_1,..., let J be symmetric tridiagonal with J_(0,0)=1, J_(i,i)=2 for i>=1, and J_(i,i+1)=J_(i+1,i)=1. Group steps of a Dyck path of length 2n into consecutive pairs. At even times heights are even; divide those heights by 2. The resulting transitions have weights 1 for an increase/decrease of one, weight 2 for a horizontal step at positive height (UD or DU), and weight 1 for a horizontal step at zero (only UD). This bijection proves C_n=<e_0,J^n e_0>.

Define monic P_0(t)=1, P_1(t)=t-1, and P_(j+1)(t)=(t-2)P_j(t)-P_(j-1)(t) for j>=1. The tridiagonal entries give P_j(J)e_0=e_j by induction. Hence for L(t^n)=C_n,

    L(P_i P_j)=<P_i(J)e_0,P_j(J)e_0>=delta_(i,j).

The monic change of basis is unit triangular, so det K_m=1. The same recurrence gives P_j(0)=(-1)^j. For q=sum_(j=0)^(m-1)b_j P_j,

    L(q^2)=sum b_j^2,  q(0)=sum (-1)^j b_j.

By Cauchy-Schwarz, the minimum of L(q^2) subject to q(0)=1 is 1/m, attained by q_m(t)=(1/m)sum_(j=0)^(m-1)(-1)^j P_j(t). In monomial coordinates this minimum is also 1/(e^T K_m^(-1)e), by positive definiteness of K_m. Therefore e^T K_m^(-1)e=m. The rank-one determinant lemma gives det(K_m-c ee^T)=1-cm, proving (1) with c=1-z/x. This supplies an explicit negative quadratic form (3) tested by q_m whenever c>1/m.

## 4. Numerical failure and strict monotonicity

For x>z choose m=floor(x/(x-z))+1. The limit in (1) is strictly negative. Since H_m is polynomial in a, for every sufficiently large positive a it is negative. In fact (1) proves degree <=m(m-1) and the displayed limit is its exact coefficient at that degree. If an explicit a is desired, compute the finite polynomial H_m and choose a>1+(sum of absolute lower coefficients)/abs(leading coefficient). This terminates for every given x,z and is exact rational arithmetic for rational inputs.

Example: H_2 for the step weights equals

    -x^2 [a^2 x^2 - 2a^2 x z + 2a x^2 z
            - 4a x z^2 - a z^3 - 2x z^3 - 2z^4].

For x=3,z=1 this is -9(3a^2+5a-8), negative for a>1. At x=10,z=9 the theorem uses m=11; an exact integer recurrence and determinant calculation at a=10^6 gives H_11<0. These examples only sanity-check the all-m proof.

To make all weights strictly positive and strictly increasing, first fix a value of a with H_m<0. The polynomial H_m depends only on finitely many g_i, since a walk of length <=2m cannot reach height >2m. Therefore the inequality persists after sufficiently small perturbations of those weights. In particular set g_1=epsilon and g_i=a+i epsilon for i>=2, with a fixed and epsilon>0 small enough. This is a strictly positive, strictly increasing infinite sequence and still has H_m<0.

If z>=x, arbitrary nonnegative effective weights give a Stieltjes sequence by the ordinary Pascal similarity Q=B_(z-x) (I-L_g)^(-1) Delta B_x, a product of totally nonnegative matrices, and the Hankel production factorization in Section 1 of the earlier universal proof. This includes both monotone classes. The case x=0 always gives the point mass at zero. Thus both exact characterizations follow.

## 5. Scope

This strengthens universal necessity to the strictly increasing class and gives a witness size growing only linearly in x/(x-z). It also separates the known sharp order-two monotonicity theorem (all 2-by-2 minors) from higher-order Stieltjes positivity: monotone weights are insufficient at every slope below one, notwithstanding all their 2-by-2 inequalities. It neither settles special q-integer numerical positivity nor changes the affine theorem. The Catalan moment calculation is classical; the step-weight limit and its application to the exact linked threshold are the claimed contributions. No independent review, formalization, or scoped priority adjudication has yet occurred.
