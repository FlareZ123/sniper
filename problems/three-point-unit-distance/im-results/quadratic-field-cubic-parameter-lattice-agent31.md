# Uniform quadratic-field capacity in the cubic integer circle parameter box

Agent 31, 2026-12-15. Author-level proof; independent review and external priority not established. Directed research on [#4983](https://github.com/FlareZ123/sniper/issues/4983). This strengthens [the rational-primal lattice theorem](rational-cubic-parameter-lattice-agent31.md) and addresses a common-field subcase of the original unit-pair bottleneck; it does not close the unrestricted original U/A questions.

## Theorem

Let C be any subset of the ordinary circles with actual integer parameters (u_1,u_2,w) in [-Q,Q]^3, Q>=2. Let P be any m=O(Q^3) distinct real planar points. Suppose at most F distinct real quadratic fields occur among the NONRATIONAL points of P that have at least two incidences with C. (Every such point necessarily belongs to a unique real quadratic field; this is proved below.) Then, for 1<=M<=sqrt(Q), the incidence count satisfies

    I(P,C)=O(m+Q^2 sqrt(m log(2m))
             +(F+1) Q^2 M^3 log(2Q)+mQ/M).               (1)

All constants are absolute, independent even of the discriminants of the F fields. The case m=0 is trivial.

In particular for P contained in any SINGLE real quadratic field K^2 (including rational points), the sharp balanced extremal order is

    Theta(Q^(7/2) sqrt(log(2Q)))
      = Theta(N^(7/6) sqrt(log(2N))),                     (2)

where m,b=Theta(Q^3), N=m+b. This holds uniformly over K, even for K varying with Q: the lower examples already use rational points. It extends to O(log Q) fields. For F<=Q/log(2Q) and m=O(Q^3), optimizing (1) gives

    I=O(Q^(7/2) [sqrt(log(2Q))
                    + ((F+1) log(2Q))^(1/4)]).            (3)

For larger F use the unrestricted-real O(Q^(15/4)) bound from [the previous lattice theorem](projective-parameter-lattice-agent31.md). In particular attaining its extremal scale Omega(Q^(15/4)) requires Omega(Q/log Q) distinct quadratic fields among the nonrational points with at least two incidences. This is a genuine field-diversity constraint in this cubic integer parameter setting.

For nonrational points alone in one real quadratic field, the proof gives the stronger upper O(Q^(7/2) log(2Q)^(1/4)), since their incidence planes have integer kernels of rank at most one. A matching lower for the nonrational-only subclass is not claimed.

## 1. Why quadratic fields suffice for repeated nonrational incidences

A circle has equation

    x^2+y^2-2u_1 x-2u_2 y+w=0.

If a point has two distinct integer parameter circles, subtract the equations. If their centers are equal there can be no common point, so the resulting radical axis is a genuine line with rational coefficients. Substituting it into either circle gives a rational quadratic equation in a line coordinate. If the point is nonrational, its coordinates generate exactly one real quadratic field Q(sqrt(D)), D>1 a positive squarefree integer. Also its incidence plane H_p in parameter space cannot contain two independent integer directions: their cross product would make its normal (2p_x,2p_y,-1) rational up to scalar, forcing p rational. Thus every nonrational p of incidence degree at least two has a unique primitive integer pencil direction v, up to sign, and all its incident circles lie on one integer line in that direction.

For a fixed field discriminant square class D and primitive v=(a,b,c), write J_D(v) for the count of incidences (p,C) with p nonrational in Q(sqrt(D))^2 on the radical axis 2a p_x+2b p_y=c and C any circle of the full integer cube. No actual subset P or C need be specified for this charge. We prove uniformly over every squarefree D>1 that

    sum_{v primitive, 0<||v||_infty<=M} J_D(v)
         = O(Q^2 M^3 log(2Q)),    1<=M<=sqrt(Q).          (4)

The rational analogue J_1(v) was proved by modular factorization and residue-lattice packing in the rational-primal theorem. Here we replace its rational factorization by a uniform quadratic congruence count plus a thin-strip separation lemma. No ineffective arithmetic constants enter.

## 2. Two elementary uniform arithmetic lemmas

### Lemma A: conic residue count

For any positive integer n and squarefree positive integer D, the number of ordered pairs (x,y) modulo n with

    x^2=D y^2 mod n

is at most n tau(n)^3, where tau is the divisor count.

Proof: by the Chinese remainder theorem it suffices to count modulo p^e. Pairs with both coordinates divisible by p^ceil(e/2) number at most p^e. For the other pairs let t=min(v_p(x),v_p(y))<e/2, divide by p^t and reduce the equation to modulus p^(e-2t), where at least one coordinate is a unit. If p does not divide D, both are units and their ratio is a root of D, of which there are at most two for odd p and at most four for p=2. The odd-prime statement follows by simple-root lifting; for p=2 the ratio of any two unit roots of D is a root of 1, and (r-1)(r+1) divisible by 2^k gives at most four residues (the cases k<=2 are immediate). If p divides D, squarefreeness implies that the second coordinate is a unit and the first divisible by p, impossible at modulus p^k for k>=2; for k=1 there are at most p choices. In all cases there are at most 4p^(e-2t) reduced residue pairs, each with p^(2t) possible lifts to the divided coordinates modulo p^(e-t). Thus the number at each t is at most 4p^e. Summing t and the first case gives at most 4(e+1)p^e <= (e+1)^3 p^e. Multiplying proves the assertion. This proof works also if D shares primes with n, and all constants are uniform.

### Lemma B: uniform thin-strip residue bound

Let D>1 be squarefree, g,n positive integers, K,B positive reals, and assume K>=c_0 n for a fixed positive absolute c_0. For any prescribed residues k=k_0 mod n, s=s_0 mod n, the number of integer pairs with

    |k|<=C_0 K, |sqrt(D) s - 2g k|<=B

is O(1+g K B/n^2), with constants depending only on c_0,C_0, not on D or g.

Proof: put alpha=2g/sqrt(D). For every integer h>=1,

    ||alpha h|| >= 1/(6g sqrt(D) h).                      (5)

Indeed let z be the nearest integer to alpha h. If z=0 this bound is immediate. Otherwise alpha h>=1/2, z<=2 alpha h, and the nonzero integer |4g^2 h^2-D z^2| is at least one. Dividing by D(alpha h+z) proves (5). Irrationality is essential here.

Write k=k_0+n l and s=s_0+n j. The possible l form a consecutive interval of at most O(K/n) integers, since K>=c_0 n. If it contains only one integer the subsequent counting is immediate. Let L be the number of such integers. The fractional parts of alpha l have circular separation at least 1/(6g sqrt(D) L), by (5) applied to their differences. The strip condition becomes

    |j-alpha l+beta| <= B/(sqrt(D) n)

for some fixed real beta. If the right side is below 1/2, the allowed fractional parts lie in an arc of length at most twice that number, and for each l there is at most one j. Separation bounds their count by O(1+g L B/n). If the right side is at least 1/2, direct counting of j for each l gives O(L B/(sqrt(D) n)), also O(1+g L B/n). Since L=O(K/n), the desired bound follows.

The sqrt(D) in the reciprocal separation cancels its appearance in the strip width. This is why the estimate is uniform over the field.

## 3. Count quadratic pencil lines

As in the rational proof, (a,b) cannot both be zero. The line-circle discriminant for v is

    Delta=4K_u^2+4c J_u-4A_v w-c^2,
    A_v=a^2+b^2, J_u=a u_1+b u_2, K_u=-b u_1+a u_2.

A nonrational intersection in Q(sqrt(D)) exists exactly when Delta=D s^2 for some nonzero integer s. In fact the two intersection points are

    p = (c(a,b)+(2K_u+/-sqrt(Delta))(-b,a))/(2A_v).

If an integer Delta has square root in the nonrational part of Q(sqrt(D)), write sqrt(Delta)=s sqrt(D), s rational. Squarefreeness and integrality force s integer: its reduced denominator squared divides D. The two displayed points are then distinct conjugates, both nonrational.

Work in a dyadic class T/2<||v||_infty<=T (T=1 first), T<=2M<=2sqrt(Q), and take Q large enough that T<=Q. For fixed a,b, set

    L=max(|a|,|b|)>=1, g=gcd(a,b)>0,
    a_0=a/g, b_0=b/g, ell=L/g, A_0=a_0^2+b_0^2,
    J_0=a_0 u_1+b_0 u_2, k=-b_0 u_1+a_0 u_2.

Then gcd(g,c)=1 by primitivity, K_u=gk, J_u=gJ_0, A_v=g^2 A_0, and

    D s^2 =4g^2 k^2+4c g J_0-4g^2 A_0 w-c^2.            (6)

As before |k|<=2Q ell, and |D s^2-4g^2 k^2|<=C QTL. Choose the sign of s to agree with k (use either if k=0). Then

    |sqrt(D)s-2gk|<=C sqrt(QTL),
    |sqrt(D)s-2gk|<=C QTL/(g |k|) if k!=0.                (7)

Use the central k range |k|<=K_*:=sqrt(QTL)/g and the dyadic shells K<|k|<=2K starting at K_*. As in the rational proof, with B the appropriate right side of (7), every shell obeys g K B<=C QTL; there are O(log(2Q)) shells. Crucially K_*>=A_0/4 because

    K_* / ell^2 =sqrt(QT/(g ell^3))
                 >= sqrt(Q)/T >=1/2,

using g ell=L<=T and ell<=T. Also A_0<=2ell^2. Thus Lemma B applies with n=A_0 in every shell, even when A_0 is large.

If A_0>1 choose r=b_0/a_0 mod A_0, so r^2=-1 and J_0=r k mod A_0. If A_0=1 use r=0, all congruences vacuous. Equation (6) reduced modulo A_0 yields

    D s^2=(2g k+r c)^2 mod A_0.                           (8)

Fix c. The number of residue pairs (k,s) modulo A_0 satisfying (8) is at most

    gcd(2g,A_0) A_0 tau(A_0)^3,

by Lemma A, since k -> 2g k+r c has fibers of size gcd(2g,A_0). For each pair, Lemma B bounds its integer representatives in the shell by O(1+g K B/A_0^2). Using g K B=O(QTL), the number of pairs (k,s) in the shell is at most

    O(gcd(2g,A_0) tau(A_0)^3 (A_0+QTL/A_0)).              (9)

No square-root congruence was assumed solvable, and this includes nonprimitive horizontal parts and bad primes.

For fixed a,b,c,k,s there is at most one integer parameter line of direction v. Indeed two centers with the same k differ by t(a_0,b_0), t integer. Equation (6) implies their w difference is c t/g, hence g divides t by gcd(g,c)=1. Thus their full parameter difference is an integer multiple of v. Each integer line in the direction class contains O(Q/T) integer cube parameters, and each circle has at most two intersections with its radical axis. Summing (9) over O(log(2Q)) shells and O(T) possible c, then multiplying by O(Q/T), gives, for fixed a,b, an incidence charge at most

    O(Q log(2Q) gcd(2g,A_0) tau(A_0)^3
                                  (A_0+QTL/A_0)).        (10)

## 4. Sum over the horizontal gcds

We give the sums explicitly, since simply bounding gcd(2g,A_0) by 2g in both terms of (10) would lose the improvement.

First,

    sum_{0<L<=T} gcd(2g,A_0) tau(A_0)^3 A_0
         = O(T^(9/2)),                                   (11)

where the sum is over integer pairs a,b, with the above definitions. To see this, group by primitive height ell. There are O(ell) primitive pairs of each height. The elementary divisor bound implies tau(A_0)^4=O(ell^(1/2)): apply tau(n)=O_epsilon(n^epsilon) with epsilon=1/16, using the prime-power proof from the rational theorem. Also A_0<=2ell^2. Bound gcd(2g,A_0)<=2g and sum g<=T/ell, whose total is O(T^2/ell^2). The ell group contributes O(T^2 ell^(3/2)), summing to O(T^(9/2)).

Second,

    sum_{0<L<=T} gcd(2g,A_0) tau(A_0)^3 L/A_0
         = O(T^2).                                       (12)

Use L/A_0<=g/ell and, for any integer G>=1,

    sum_{1<=g<=G} g gcd(2g,A_0) <= C G^2 tau(A_0).        (13)

Indeed gcd(2g,A_0)<=2 gcd(g,A_0). Expand gcd(g,A_0)=sum_{d|g,d|A_0} phi(d). For each divisor d<=G, sum_{g<=G,d|g} g = d sum_{j<=G/d} j = O(G^2/d); multiply by phi(d)<=d. Summing divisors proves (13). Thus after grouping primitive pairs by ell, the contribution is bounded by O(ell * (1/ell) * (T/ell)^2 * ell^(1/2)) = O(T^2 ell^(-3/2)), summable.

Equations (10)-(12) bound the dyadic direction class by

    O(Q T^(9/2) log(2Q)+Q^2 T^3 log(2Q))
      = O(Q^2 T^3 log(2Q)),

since T<=2sqrt(Q) and hence T^(3/2)=O(Q). Summation over T proves (4), with absolute constants independent of D. Notice that the quadratic residue count and separation proof avoid needing any uniform continued-fraction period, class-number estimate, or fixed-field assumption.

## 5. Finish the incidence bound

Charge rational points with short primitive integer kernel vector by the rational theorem's aggregate bound O(Q^2 M^3 log(2Q)); for the other rational points that theorem's rank-two plane count gives O(m+mQ/M+Q^2 sqrt(m log(2m))). For each nonrational point with at least two incidences and a short kernel vector, charge to its unique field and its primitive direction. Summing (4) over the F fields bounds this contribution by O(F Q^2 M^3 log(2Q)). Every nonrational point with at least two incidences and no short direction has all incident circles in a rank-one integer pencil of step length greater than M in sup norm, hence O(1+Q/M) incident circles. Nonrational points with at most one incidence cost at most m. This proves (1).

For m<=C Q^3 and F+1<=C Q/log(2Q), take M comparable to sqrt(Q)/((F+1)log(2Q))^(1/4), which belongs to [1,sqrt(Q)] for large Q (floor and bounded cases change only constants). This gives (3). For a single field, or F=O(log Q), the boundary term is at most the rational area term. The multiscale Gaussian-fraction lower in the rational theorem applies in every real quadratic field. This proves (2). For irrational points only, omit the area term and use F=1. Finally, if F=o(Q/log Q), both terms in (3) are o(Q^(15/4)); the quantitative version gives the stated Omega(Q/log Q) necessary field diversity at the unrestricted-real extremal scale.

## 6. Scope and remaining work

The actual integer circle parameter chart is essential. The result is not a bound for arbitrary circle families or arbitrary same-field spatial unit pairs. It transfers to plane/sphere unit sections only when the projected primal coordinates and circle parameters satisfy these hypotheses. It is complementary to the earlier exact field-separated theorems; notably, even a field of enormous discriminant cannot recover the unrestricted-real 5/4 cubic parameter-box exponent by itself.

The remaining original task is to remove dense lattice and section-support hypotheses, or find an admissible super-4/3 construction. A further local arithmetic question is whether the logarithm in the nonrational-only one-field upper is necessary, and whether a matching field-diversity transition holds for growing F.

Regression: [quadratic_field_parameter_lattice31.py](../sims/quadratic_field_parameter_lattice31.py). Exact finite tests of the congruence count, separation inequality, square-class line uniqueness, and aggregate identities support the proof, not a substitute for its independent review.
