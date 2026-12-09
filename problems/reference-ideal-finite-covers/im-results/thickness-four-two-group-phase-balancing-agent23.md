# All-radius thickness-four rank-two phase balancing: the central-phase occupancy inequality

Agent23, 2026-12-03, task #2087. Extends [the thickness-three two-group theorem](thickness-three-two-group-phase-balancing-agent16.md) to N=4 and arbitrary width, beyond the previously known width-five and twice-rank cases. This is a theorem for the abstract anchored phase model. Independent review and scoped external priority pending; no verified original count increment.

## 1. Theorem

Fix N=4, k=2, m=w-2>=0 additional labels, and one constant anchor label in each group. Each additional label has an arbitrary map on the nonzero phases 1,2,3 to the two groups. Let H_f be the phase-summed product of the two one-anchor Q-polynomials, so that the ball generating series is (1+z)^2 H_f/(1-z)^3.

Write q=floor(m/2), p=m-q. The fixed balanced partition (q,p) of additional labels maximizes the cumulative profile coefficientwise:

    [z^R] (1+z)^2 H_f/(1-z)^3
       <= [z^R] (1+z)^2 H_bal/(1-z)^3      for every R>=0.

There is an exact equality criterion for the entire profile: for each phase, its set of labels routed to group 1 has size q or p, and these three subsets are pairwise nested. Equivalently, if m is even, all nonzero routing is constant per label and the widths are balanced. If m is odd, q labels are constantly routed to each group, and the one remaining label can route its phases arbitrarily. This includes m=0,1. Every other routing gives a nonzero cumulative loss, and strict loss at every real evaluation 0<z<1.

No claim of coefficientwise sphere balancing is made. The actual high-density physical-product result is already available separately; this theorem does not prove unrestricted finite-radius extrema.

## 2. Exact phase numerator

Put t=1-z and introduce the nonnegative coefficient polynomials

    Y=(1+z)^2=1+2z+z^2,
    D=z(1-z^2)=t*z*(1+z),
    X=Y-D=1+z+z^2+z^3,
    U=Y-2D=1+z^2+2z^3.

Also put rho=z^2/(1+z), K=1+2rho, C=1-z^2=t(1+z). All rational expressions below are cleared by (1+z)^2. Write >=_C for cumulative order: A>=_C B means (A-B)/t has nonnegative coefficients. It is preserved by multiplication by nonnegative polynomials. Here Y>=_C X>=_C U, and X^2-UY=D^2.

For a conditioned group let n_l,n_c,n_h count its phases 1,2,3. The coverage formula in the real-argument phase-envelope note gives, after removing the minimum-cost monomial z^(n_l+2n_c+n_h),

    q_group = K-rho*(z^(2n_l)+z^(2n_h))+C*n_c.             (1)

This also follows directly by telescoping the low and high constant-ratio branches of the weighted path. Summing over phases across the two groups factors the minimum-cost monomials labelwise; the basic per-label sum is Y. For counting low or high in one group the factor is X, and when both opposite phases of a label are counted the factor is U.

Let a,b,c be the numbers of labels routing phases 1,3,2, respectively, to group 1. Let u count labels routing phase 1 to group 1 and phase 3 to group 2, v the reverse, so a-b=u-v. Write f(j)=X^j Y^(m-j)+X^(m-j)Y^j. The part of H_f using no central-linear term is exactly

    H_f^0 = K^2 Y^m - K*rho*(f(a)+f(b))
            + rho^2*(2X^m+X^(m-u-v)*(U^u Y^v+U^v Y^u)).   (2)

The two same-side cross terms are X^m; the two opposite-side cross terms use the four low/high routing types exactly as in the thickness-three formula.

For m>=2 let F(j)=X^j Y^(m-1-j) for 0<=j<=m-1. Let o be the size of the intersection of the group-1 routing subsets for one side (count a) and the central phase (count c). Define

    S(a,c,o)= o F(m-a)+(c-o)F(m-a-1)
                 +(a-o)F(a-1)+(m-a-c+o)F(a),              (3)

omitting every term with zero multiplier, even if its F index is out of range. A central mark routed to group 1 contributes C z^2 times the other group's side factors; the remaining labels have opposite-side count m-a or m-a-1 depending on the marked label's side routing. The central group-2 case gives the other two terms. Thus if o_a,o_b are the two side/centre intersections, the linear and quadratic central contributions are

    H_f^c = C z^2 [m K Y^(m-1)
                   -rho*(S(a,c,o_a)+S(b,c,o_b))],
    H_f^cc= C^2 z^4 Y^(m-2) c(m-c).                       (4)

The last identity counts the c(m-c) distinct label pairs with opposite central routes; they independently contribute phase 2. Equations (2)-(4) are an exact polynomial numerator identity for H_f, with all denominators cleared by (1+z)^2.

The balanced model has a=b=c=q, u=v=0, and both intersections q. Let

    A_a=(f(a)-f(q))/D^2,  A_b=(f(b)-f(q))/D^2,
    A=A_a+A_b,  E=q p-c(m-c),
    B_a=(S(a,c,o_a)-S(q,q,q))/D, and analogously B_b.

The A's are homogeneous nonnegative polynomials of degree m-2 in formal X,Y. Indeed if j<=q and x=q-j, with epsilon=m-2q in {0,1},

    A_j=(XY)^(q-x) [x]_(X,Y) [x+epsilon]_(X,Y),

where [d]_(X,Y)=sum_(i=0)^(d-1) X^i Y^(d-1-i) and [0]=0. Use symmetry j->m-j for other j. E is a nonnegative integer.

## 3. Abstract low/high occupancy bound

For clarity, the following is the algebraic part of the earlier thickness-three proof, unchanged when Y,X,U have the above new values. Set delta=abs(a-b)=abs(u-v), and for delta>=2 let

    T_delta=sum_(j=0)^(delta-2) (delta-1-j) X^(m-2-j) Y^j

(and zero for delta<=1). Then

    A >=_C T_delta,
    O := (2X^m-X^(m-u-v)*(U^uY^v+U^vY^u))/D^2
             >=_C -2 T_delta.                            (5)

Here is a self-contained verification of the two abstract comparisons. Replacing the common factor (UY)^min(u,v) by X^(2 min(u,v)) subtracts a nonnegative multiple of D^2, using X^2-UY=D^2. The remaining possible negative term is

    -X^(m-delta)*(U^delta+Y^delta-2X^delta)/D^2.

It vanishes for delta<=1. Otherwise the divided difference without the minus sign equals

    2 X^(m-delta) sum_(i=0)^(delta-2) X^i
                      sum_(j=0)^(delta-2-i) Y^(delta-2-i-j) U^j.

Replacing U by X in cumulative order gives 2 T_delta.

For the other comparison, a homogeneous polynomial with nonnegative tail sums of its coefficients in the exponent of Y is cumulatively nonnegative when Y-X=D has D/t>=0. This follows by writing its coefficient polynomial as the total sum plus a nonnegative combination of consecutive differences y^j-y^(j-1); homogenization gives nonnegative multiples of Y-X.

At fixed delta, the polynomial A is coefficientwise minimized (in formal X,Y) by centering the pair a,b as closely as possible about m/2. Indeed the second difference of f(j), divided by D^2, is

    X^(j-1)Y^(m-j-1)+X^(m-j-1)Y^(j-1),

which has nonnegative coefficients. Symmetry of f and telescoping these second differences show that shifting a pair with a+b>m+1 one step down, or with a+b<m-1 one step up, cannot increase A. A centered pair in width m+2 has A multiplied by XY from the corresponding pair in width m, shifting all Y exponents up one. It therefore suffices to check m=delta or delta+1. In the coefficient variable y put [j]=1+...+y^(j-1). When m=delta, the centered A is 2[j]^2 for delta=2j, or 2[j][j+1] for delta=2j+1. Its difference from sum_(i=0)^(delta-2)(delta-1-i)y^i has at most one negative-to-positive sign change and total sum j>=0: the low-index differences are 3i+3-2j (even) or 3i+2-2j (odd), the remaining ones 2j-1-i or 2j-i. Hence every tail sum is nonnegative. At m=delta+1 the centered A is [j][j+1]+y[j-1][j] (even) or [j+1]^2+y[j]^2 (odd). The differences from the m=delta A are [j](y^j-1) and y^(2j)+(y-1)[j]^2 respectively, each with nonnegative tail sums. This proves (5).

Using (2) and (5), the low/high difference satisfies

    (1+z)^2 (H_bal^0-H_f^0)/t^2
      >=_C z^4(1+z)^3 A.                                (6)

Indeed before the factor D^2/t^2=z^2(1+z)^2, the expression is (1+z)^2 K rho A+z^4 O; since K=1+2rho, it is at least (1+z)^2 rho A+2z^4(A-T_delta)>=_C z^2(1+z)A. All multipliers in this comparison are genuine nonnegative polynomials.

## 4. New mixed occupancy inequality

For every m>=2, 0<=a,c<=m, and feasible intersection o, we prove

    B_a + A_a + E Y^(m-2) >=_C 0.                       (7)

This is the key additional inequality needed for the central phase.

First increase o to min(a,c). The difference S(a,c,o)-S(a,c,min(a,c)), divided by D, is min(a,c)-o times the sum of the two consecutive differences (F(m-a-1)-F(m-a))/D and (F(a-1)-F(a))/D. It is coefficientwise nonnegative in formal X,Y; invalid boundary indices have zero multiplier. Thus it suffices to prove (7) for o=min(a,c).

Use the homogeneous tail-sum criterion from Section 3, but now encode the exponent of X with variable x, setting Y=1. The required tail sums in Y are prefix sums in x. Put r=j+1 for the prefix through x^j, and write v_+=max(v,0), G(v)=v_+(v_++1)/2. Dividing by 1-x and taking the prefix sum gives weights (r-index)_+ on S; dividing f(a)-f(q) by (1-x)^2 and taking its prefix gives

    A_pref=G(r-a)+G(r-(m-a))-G(r-q)-G(r-p).

The prefix of B_a is the corresponding weighted S difference. These formulae follow directly from the coefficients of (1-x)^(-2) and (1-x)^(-3). The contribution of E Y^(m-2) to every prefix is E.

By simultaneously swapping a,c to m-a,m-c, assume a<=q. Set b0=m-a, d=b0-a=2h+epsilon, h=q-a>=0, epsilon=p-q in {0,1}, and E_a=qp-a b0=h(h+epsilon)=floor(d^2/4). (The b0 here is not the other phase count.) The prefix of S(a,a,a)-S(q,q,q) divided by 1-x is

    T(r)=a(r-b0)_+ + b0(r-a)_+
                  -q(r-p)_+ -p(r-q)_+.

It is nonnegative: between its breakpoints a,q,p,b0 it is linear, with nonnegative endpoint values (at b0 it is 2E_a), and thereafter constant. A_pref is nonnegative because A_a is coefficientwise nonnegative.

If c<=a, the remaining mixed contribution to the prefix is

    (a-c)*[(r-a+1)_+-(r-b0)_+] >=0,

so (7) follows. If c>=a and d=0, the remaining contribution is (c-a)*[(r-b0+1)_+-(r-a)_+]>=0, again sufficient. Thus suppose c=a+e>=a and d>=1. The prefix of the left side of (7) equals

    A_pref+T(r)+E_a+e^2-e(d+L(r)),                       (8)
    L(r)=(r-a)_+-(r-b0+1)_+ = clamp(r-a,0,d-1).

Here E=E_a-ed+e^2. For integer e, the minimum of e^2-e(d+L) over all integers is -floor((d+L)^2/4). It remains to show that the other three terms are at least that floor.

* If r<=a, the sum is E_a=floor(d^2/4) and L=0.
* If r>=b0, A_pref=E_a, T(r)=2E_a, L=d-1, so the sum is 4E_a=d^2-epsilon>=d^2-d=floor((2d-1)^2/4).
* Otherwise set u0=r-a, so 1<=u0<=d-1 and L=u0. If u0<=h, the sum is E_a+b0*u0+G(u0), since the balanced breakpoints have not been passed. As b0>=d, this is at least floor((d+u0)^2/4): for u0>=1 the floor difference from E_a is at most d*u0/2+u0^2/4+1/4, which is bounded by b0*u0+G(u0).
* In the remaining integer case u0>=h+epsilon, set v0=d-u0, with 1<=v0<=h. Expanding the prefix formulae gives exactly

    A_pref+T(r)+E_a-(d+u0)^2/4
      = a*v0+epsilon*v0+2h*v0+v0/2-3v0^2/4-epsilon^2.

This is positive since h>=v0>=1, a>=0, epsilon in {0,1}; for example it is at least v0*(a+epsilon+1/2)+5v0^2/4-epsilon^2>0.

These cases exhaust the integer prefixes, including both parities, and establish (8)>=0. Consequently every homogeneous tail sum is nonnegative. Substituting the actual X,Y with (Y-X)/t>=0 proves (7).

## 5. Finish the cumulative proof and equality classification

Let Delta=H_bal-H_f. From (4), its mixed central-linear part is C z^2 rho D(B_a+B_b). Its central-quadratic part is C^2 z^4 Y^(m-2) E. Using (6) and the definitions of C,rho,D,

    (1+z)^2 Delta/t^2
       >=_C z^4(1+z)^3 [A+z(B_a+B_b)+(1+z) E Y^(m-2)].

By (7), the bracket is at least in cumulative order

    (1-z)*(A+E Y^(m-2)),

which is cumulatively nonnegative. Divide once more by t to obtain the asserted all-radius ball difference. This proves the theorem for m>=2; m<=1 is immediate by group symmetry.

If any count a,b,c lies outside {q,p}, at least one of A_a,A_b,E is nonzero. The displayed lower bound on the ball difference contains the nonzero polynomial z^4(1+z)^3 (A+E Y^(m-2)), proving strict loss at some coefficient and at every real 0<z<1.

If all three counts are balanced, A=E=0. When the side subsets are nested with the central subset, B_a=B_b=0: this follows from (3) at a,c in {q,p}, or directly from the prefix formulae with h=0. A nonnested side/centre pair gives a nonzero positive polynomial B from the intersection correction of Section 4. For the low/high pair, delta<=1, and its opposite term in (5) is a nonzero nonnegative polynomial iff min(u,v)>0, by X^2-UY=D^2. Thus any nonnested pair gives strict cumulative loss somewhere and strict real loss, with no possible negative terms remaining. If all three subsets are nested and balanced, then for even m they are identical; for odd m they have a common q-label core in group 1 and a common q-label complement in group 2, with at most one variable label. In the latter situation, condition on that remaining phase: the two base groups are independent with identical distributions, so summing its placement in either group gives the same product expectation. All profiles equal the balanced one. This proves the exact criterion.

## 6. Reproduction and scope

[Exact standard-library diagnostic](../sims/thick4_phase_balancing_agent23.py) independently evaluates every homogeneous prefix inequality through m=30 (225,185 cases), all unordered three-phase routing type-count models for 2<=m<=12 (125,961 models, 46 equality models), and 100 seeded independent direct phase enumerations through m=6. It verifies all cumulative coefficients and the exact equality criterion. The proof does not rely on these finite tests.

The result closes all widths for thickness four, rank two in the abstract phase model. General N>=5 and k>=3 beyond the existing width/rank ranges remain open. No unrestricted lattice finite-radius or sphere extremum is asserted.
