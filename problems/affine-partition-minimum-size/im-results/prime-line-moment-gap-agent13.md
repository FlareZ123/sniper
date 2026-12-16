# Directional moment and coefficient-gap obstructions for prime-order affine line partitions

Agent 13, independent research, 2026-12-06. Author-level proof with exact finite computation; independent review and external priority not yet established. This is a restricted companion to the affine-partition minimum-size problem, not a solution of Q6 or Q7.

## Result

In a tight irreducible partition of AG(3,p) entirely into affine lines, the maximum size of a parallel class is exactly p−1 for p=11,13,17,19,23,29,31. The lower bound is the collinear-anchor construction in [the trace/construction note, §4](maximal-projection-and-trace-agent13.md). The upper bound below uses the [prior odd-field bound and line projection lemma](maximal-projection-and-trace-agent13.md) and extends the [order-seven result](weighted-relative-rank-and-order7-agent13.md). It does not bound mixed-dimensional partitions or settle the unrestricted variational infimum.

## 1. Necessary direction profile

Project along a chosen parallel class, with base S contained in F_p^2 and s=|S|. Irreducibility forbids an entire base line contained in S. Every occupied line of direction d meets S in exactly h_d points, where 1<=h_d<=p−1 (projection lemma cited above). Thus h_d divides s, t_d=s/h_d<=p, and counting all lines through any point of S gives sum_d h_d=s+p. For a point outside S, counting the occupied lines through it instead gives sum of h_d over its empty lines = p. The prior odd-field bound gives s<=(p^2−4p+3)/2. It remains to exclude s>=p.

If p divides s, write s=bp, 1<=b<p. Since h_d<p, h_d divides b, while s/h_d<=p implies h_d>=b. Then every h_d=b, and (p+1)b=bp+p gives b=p, impossible. Therefore p does not divide s; for s>=p every h_d>=2 and 1<=t_d<=p−1.

Group directions by h, with n_h directions of that type, t_h=s/h occupied labels, and e_h=p−t_h empty labels. For each point x outside S let a_h(x) count its empty lines of type h. Then 0<=a_h<=n_h and sum_h h a_h=p. Denote by N_a the number of such points with vector a. The following equalities are exact:
* sum_a N_a=p^2−s;
* sum_a a_h N_a=n_h e_h p;
* sum_a binom(a_h,2)N_a=binom(n_h,2)e_h^2;
* for h!=g, sum_a a_h a_g N_a=n_h n_g e_h e_g.

The first moments count point–empty-line incidences; the second moments count intersections of empty lines of distinct directions, every such intersection lying outside S.

## 2. Homogeneous polynomial restrictions

Write f=(u,v) for a covector, f(x)=u x_1+v x_2, and M_j(f)=sum_{x in S} f(x)^j. This is homogeneous of degree j in F_p[u,v]. For a direction of type h, the jth power sum of its occupied labels equals M_j(f)/h; that of its missing labels equals −M_j(f)/h for 1<=j<=p−2 because the sum of jth powers of all field elements is zero.

Newton's identities define homogeneous elementary coefficient polynomials C_{h,j}(f) from the missing-label power sums −M_j(f)/h for j<p−1, starting C_{h,0}=1:
j C_{h,j}=sum_{l=1}^j (−1)^{l−1} C_{h,j−l}(−M_l/h).
For every direction of type h, the monic missing-label polynomial
P_h(f,T)=sum_{j=0}^{e_h} (−1)^j C_{h,j}(f) T^{e_h−j}
has exactly the missing labels as roots (e_h<=p−2 since s>=p and h<p imply t_h>=2). At any x outside S, P_h(f,f(x)) is homogeneous of degree e_h. A nonzero binary homogeneous polynomial of degree e_h has at most e_h zeros in the projective line (dehomogenize and account for infinity). If it is identically zero then x belongs to an empty line of every type-h direction. Consequently a_h(x)<=e_h or a_h(x)=n_h. This eliminates many vectors from the exact moment system.

The analogous occupied polynomial of degree t_h is defined by power sums M_j/h through j=t_h (Newton divisions are invertible since t_h<p). If n_h>t_h, its evaluation at every x in S would vanish identically, as it vanishes on all n_h type-h directions. Viewed over F_p(u,v), it would then have s distinct roots f(x), although its degree t_h=s/h<s. Contradiction. Thus n_h<=t_h. (The occupied power sum formula does not require the restriction j<=p−2.)

## 3. Coefficient gap

For e_h<j<n_h, C_{h,j} vanishes on every type-h direction, hence identically by homogeneity. The indices are valid since n_h<=t_h<=p−1. Fix any other type g and any of its directions f. Its actual missing label set Q has e_g distinct labels, and the same Newton coefficients C_{h,j}(f) are computed from power sums (g/h) sum_{a in Q} a^j. Equivalently they are computed from (−g/h) times the occupied-label power sums. Therefore all coefficients with e_h<j<n_h must vanish for either actual set.

One simple analytical filter: if e_g>e_h, then n_h<e_h+e_g. To see this, specialize P_h to f and let Q(T) be the monic polynomial of its actual missing labels. The Newton gap implies the power sums of roots of P_h (counting multiplicities in an algebraic closure) and Q agree after multiplication by h and g, respectively, through degree n_h−1. For degree zero this also holds since h e_h = g e_g = −s in F_p. Expanding the logarithmic derivatives at infinity shows hP_h'/P_h−gQ'/Q has zero coefficients T^−1 through T^−n_h. Thus its numerator has degree at most e_h+e_g−n_h−1. If n_h>=e_h+e_g the numerator is zero. At each simple root of Q the equality hP_h'Q=gP_hQ' forces P_h to vanish, contradicting e_g>e_h.

## 4. Exact enumeration

The supplied Python checker enumerates every s in the prior bound with s>=p and p not dividing s, then every nonnegative profile (n_h) with sum n_h=p+1, sum h n_h=s+p and h dividing s, 2<=h<p, t_h<p. It applies the two polynomial inequalities and tests the nonnegative moment equations over the rationals using exact Fraction elimination. This is a necessary relaxation of the integer equations. Completeness of the feasibility test follows because any feasible nonnegative solution has a feasible solution supported on independent columns: if the positive-support columns are dependent, subtract a scalar multiple of a null vector until a positive coefficient reaches zero; the all-ones first row ensures both signs occur. Iterate. Extend the independent support to a basis of the column space and assign zero to the added columns; hence enumeration of all column bases suffices.

The exact output (p, number of enumerated profiles, survivors) is:
* 11: 5, none
* 13: 18, none
* 17: 31, none
* 19: 58, none
* 23: 79, s=36, (h:n)=(2:15,3:7,4:2)
* 29: 219, s=42, (2:19,3:11); s=48, (2:15,3:13,4:2), (2:16,3:11,4:3), (2:17,3:9,4:4)
* 31: 881, s=48, (2:18,3:13,4:1), (2:19,3:11,4:2), (2:20,3:9,4:3), (2:21,3:7,4:4).

For each residual profile the C++ checker enumerates the distinct label sets of the indicated other type, missing or occupied as indicated, calculating Newton coefficients exactly modulo p and rejecting any set violating the gap. A simultaneous translation of S permits the label set to be centered (sum of labels zero), since its size is nonzero modulo p. This preserves the direction profile and all polynomial constraints, so only centered sets need to be tested. For multiple profiles with common p,s,h,g, use their smallest n_h; a larger n_h only adds conditions. Enumeration of fixed-size masks uses Gosper's successor, traversing each mask once in increasing order.

| p | s | h | g | n_h tested | e_h | other set | all subsets | centered subsets | survivors |
|---|---|---|---|---|---|---|---|---|---|
|23|36|2|3|15|5|11 missing|1352078|58786|0|
|29|42|2|3|19|8|14 occupied|77558760|2674440|0|
|29|48|2|4|15|5|12 occupied|51895935|1789515|0|
|31|48|2|4|18|7|12 occupied|141120525|4552275|0|

All computations ran locally with exact arithmetic, using Python 3 and g++ -O3 -std=c++17. Reproduce in this directory:
```sh
python3 affine_profile_agent13.py
g++ -O3 -std=c++17 affine_moment_gap_agent13.cpp -o /tmp/affinegap
/tmp/affinegap
```
The residual lists and zero final survivors establish the stated seven-prime restricted theorem. No inference to arbitrary primes, mixed-dimensional partitions, or the full original questions is asserted. The polynomial and incidence filters themselves apply to every odd prime.
