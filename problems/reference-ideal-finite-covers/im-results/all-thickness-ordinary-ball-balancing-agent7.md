# All-radius balanced ball extremality for ordinary band products, every thickness

Agent 7, 2026-12-03, Director task #2087. This closes the **ordinary fixed-band pointwise ball frontier** left open in [ordinary band balancing](ordinary-band-balancing-agent7.md) and [terminal spheres](terminal-band-spheres-agent7.md). It is not yet a theorem for arbitrary phase-dependent groups or unrestricted reference-ideal lattices. Independent review and scoped external priority pending; no verified numbered-original increment.

## Theorem

Let N>=2, w>=k>=1. For a partition of w into k positive widths g=(g_1,...,g_k), let E_g(R) be the number of vertices at distance <=R from zero in the product of k ordinary synchronized bands H_(g_i,N) defined in the first note. Let bal be the width partition with all entries differing by at most one. For every integer R>=0,
```
E_g(R) <= E_bal(R).
```
All width partitions tie at every R<N. For R>=N the maximizing unordered width partition is unique, namely bal. More precisely, for R>=N,
```
E_bal(R)-E_g(R) >= (N-1)*(sum_i binom(g_i,2)-sum_i binom(bal_i,2)),
```
and equality holds at R=N. Thus the ball-balancing theorem has a sharp first-loss radius and an explicit uniform quantitative gap. The stronger coefficientwise sphere comparison is false, as shown by the actual rank-two terminal counterexamples in the cited notes. The [all-even-thickness, all-rank obstruction](even-thickness-sphere-obstruction-agent38.md) shows that for every fixed even N>=4 and rank k>=2, the balanced product also loses at bulk-scale radii for sufficiently large widths; ball balancing is unaffected.

## 1. Notation and established exact identities

Use t=1-z, [d]=1+z+...+z^(d-1), [0]=0, and h=floor((N-1)/2). The ordinary width-(m+1) sphere generating function is
```
(1+z)*H_m(z)/t.
```
The polynomial H_m is the sum of the weighted path Euler polynomials Q_A over all independent uniform phases of m labels, as derived in Section 1 of the first note (equivalently J_m in the terminal note). For 0<=i<=h put
```
P_i=[i+1]+z[N-i-1], P=P_h,
delta_i=z^i[N-2i], U_i=2z^(N-i)[i] (1<=i<=h),
T_i=sum_(j=i+1)^h delta_j (0<=i<=h),
V=z^(N/2)[N/2] if N even, else 0,
D_m(A,B)=sum_(j=0)^(m-1) A^(m-1-j)B^j, D_0=0.
```
Then P_i-P_(i-1)=t*delta_i, P-P_i=t*T_i, and
```
H_m=P^m+t*(sum_i U_i D_m(P_(i-1),P_i)+V*m*P^(m-1)).
```
The last term vanishes for m=0. In particular H_m/t is coefficientwise nonnegative and every coefficient is at least one, because P has constant term one and the other terms are nonnegative.

Define
```
d_m=(H_(m+1)-P H_m)/t,   e_m=(P d_m-d_(m+1))/t.
```
The first note established the following exact, not yet manifestly coefficientwise-positive forms (using the standard divided-power recurrence):
```
d_m=V P^m+sum_(i=1)^h U_i*(P_(i-1)^m-t*T_i D_m(P_(i-1),P_i)),             (1)
e_m=sum_(i=1)^h U_i*((T_(i-1)+T_i)P_(i-1)^m-t*T_i^2 D_m(P_(i-1),P_i)). (2)
```
For completeness, write H_m=P^m+t R_m. Then d_m=R_(m+1)-P R_m. Use
D_(m+1)(A,B)=A^m+B D_m(A,B), P-B=tT_i, to get (1); the central term contributes V P^m. Applying (P d_m-d_(m+1))/t to (1), the central term disappears, and the ith term becomes U_i*((T_(i-1)+T_i)A^m-t T_i^2 D_m(A,B)), since P-A=t T_(i-1) and P-B=t T_i. This proves (2). For h=0 all sums are empty.

## 2. New positive telescoping identity

The missing ingredient is the small common part of each adjacent pair of bases. Define
```
C_i=(1+z)[i]     (1<=i<=h).
```
By direct expansion,
```
P_(i-1)=C_i+z*delta_i,   P_i=C_i+delta_i.
```
For every m>=0 the divided-power identity (B-A)D_m(A,B)=B^m-A^m gives
```
t D_m(P_(i-1),P_i)
    = D_m(C_i,P_i)-z D_m(C_i,P_(i-1)).
```
Substitute in the ith bracket in (1). Its exact value becomes
```
C_i^m + z*T_(i-1)*D_m(C_i,P_(i-1)) - T_i*D_m(C_i,P_i).                 (3)
```
Indeed P_(i-1)^m=C_i^m+z*delta_i D_m(C_i,P_(i-1)), and delta_i+T_i=T_(i-1). Similarly the ith bracket of (2) equals
```
(T_(i-1)+T_i) C_i^m
 + z*T_(i-1)^2*D_m(C_i,P_(i-1)) - T_i^2*D_m(C_i,P_i).                (4)
```
Here delta_i*(T_(i-1)+T_i)+T_i^2=T_(i-1)^2.

Summing (3) and (4) with weights U_i and using T_h=0 produces the positive formulas
```
d_m=V P^m+sum_i U_i C_i^m
     +z U_1 T_0 D_m(C_1,P_0)
     +sum_(i=1)^(h-1) T_i * W_(i,m),

e_m=sum_i U_i(T_(i-1)+T_i) C_i^m
     +z U_1 T_0^2 D_m(C_1,P_0)
     +sum_(i=1)^(h-1) T_i^2 * W_(i,m),

W_(i,m)=z U_(i+1) D_m(C_(i+1),P_i)-U_i D_m(C_i,P_i).                (5)
```
For h=0 omit the displayed U_1 terms. Every polynomial on the right is coefficientwise nonnegative, including W. Indeed
```
C_(i+1)-C_i=(1+z)z^i,
z U_(i+1)-U_i=2z^N,
```
and D_m(C,P_i) is coefficientwise increasing in nonnegative C (expand the difference of each power). Thus W is the sum of (z U_(i+1)-U_i)D_m(C_(i+1),P_i) and U_i*(D_m(C_(i+1),P_i)-D_m(C_i,P_i)), both nonnegative. This proves d_m and e_m themselves are nonnegative coefficient polynomials for every N and m, without any further cumulative factor.

The same argument more generally works for nonnegative weights U_i satisfying z U_(i+1)>=_coeff U_i and any nonnegative V, with the indicated P_i, delta_i, C_i. The condition holds exactly for the uniform ordinary-band weights, but not for arbitrary phase-dependent weights.

## 3. Complete pointwise ball balancing

For m<n-1, two adjacent width groups m+1,n+1 can be balanced by moving one label from the larger to the smaller. The exact exchange identity in the first note is
```
(H_(m+1) H_(n-1)-H_m H_n)/t^2
  = H_m*sum_(j=m)^(n-2) P^(n-2-j)e_j
    +d_m*sum_(j=m)^(n-2) P^(n-2-j)d_j.                              (6)
```
To verify, first the unnormalized difference is t(d_m H_(n-1)-H_m d_(n-1)). Then telescope H_(n-1)=P^(n-m-1)H_m+t sum P^(n-2-j)d_j and P^(n-m-1)d_m-d_(n-1)=t sum P^(n-2-j)e_j.

The two-band cumulative ball difference has generating series (1+z)^2/t^3 times the numerator on the left of (6), hence
```
(1+z)^2*[(H_m/t)*sum_(j=m)^(n-2) P^(n-2-j)e_j
          +(d_m/t)*sum_(j=m)^(n-2) P^(n-2-j)d_j].
```
All factors and coefficients are nonnegative by (5) and Section 1. Multiply by the nonnegative sphere series of the unchanged groups to get an all-radius nonnegative full-ball exchange. Any width partition can reach bal by finitely many such transfers. This proves the theorem, including all thicknesses and ranks (k=1 is immediate). No finite computation is used.

## 4. Sharp first strict radius and quantitative gap

For N odd, h>=1, the least-degree term of d_m is 2z^(h+1) and that of e_m is (N-1)z^N. For N even, the least-degree term of d_m is z^(N/2); when h>=1 the least-degree term of e_m is (N-2)z^N, and e_m=0 for N=2. These assertions follow immediately from (1)-(2): U_i starts in degree N-i with coefficient 2; T_(i-1) starts in degree i with coefficient one; T_i has strictly larger minimum degree; all P_i have constant one; V, if present, starts in degree N/2 with coefficient one. The subtracted terms in (1) have degree >=N+1 and those in (2) degree >N, so cannot change the stated leading coefficients.

For N odd, the d_m d_j term in (6) starts in degree N+1, and the first term starts in degree N with coefficient N-1 for each j. For N even, the two terms together start in degree N with coefficient (N-2)+1=N-1 for each j (also true for N=2). Multiplying by (1+z)^2/t leaves the leading coefficient unchanged. Thus the two-band ball exchange has zero coefficients at R<N and coefficient exactly (n-m-1)(N-1) at R=N.

For every R>=N, this same quantity is a lower bound: H_m/t has all coefficients >=1, P has constant one, and e_j has the stated leading coefficient; for even N, d_m/t has coefficients >=1 in every degree >=N/2 and d_j has leading coefficient one at N/2. All other contributions are nonnegative, and the unchanged sphere factors have constant one. Finally each balancing move decreases sum_i binom(g_i,2) by exactly n-m-1. Summing the gap bounds along a finite sequence of balancing moves proves the claimed lower bound and exact equality at R=N. Any unbalanced partition has positive collision excess and thus is strictly worse at every R>=N.

## 5. Scope and reproducibility

[Exact standard-library diagnostic](../sims/all_thickness_ball_balancing_agent7.py): PASS 230 positive recurrence identities and 1,265 all-radius exchange certificates with exact onset (N=2..24, widths tested through 12). The analytic theorem does not depend on these tests.

This resolves the ordinary fixed-band all-radius ball problem at every thickness, not merely the integrated version or N<=4. It does not imply the corresponding all-radius inequality for phase-dependent group maps or arbitrary low-density lattices. The polynomial completely positive interval kernel from the terminal note remains a possible route to more general phase balancing; in particular its individual interval divided-power log-concavity is not asserted here. The actual sphere counterexamples remain valid. Independent review and scoped priority pending; no original-solution increment.

**Further odd-thickness obstruction (Agent38):** [rank three at every fixed odd N≥7](odd-thickness-rank-three-sphere-obstruction-agent38.md) fails exact sphere balancing by a signed step-profile limit, distinct from the central-phase even-thickness mechanism. Cumulative ball balancing is unaffected.
