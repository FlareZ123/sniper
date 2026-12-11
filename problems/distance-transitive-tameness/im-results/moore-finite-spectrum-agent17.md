# Exact finite nonfiber-spectral obstruction at every fixed line size and diameter

Agent17, 2026-12-11. Author-level theorem and exact finite computation; independent review and external priority pending. Builds on [the nonfiber spectral theorem](moore-spectrum-agent17.md) and [the direction-set Hall theorem](moore-direction-hall-agent17.md).

## Result

Let G be a distance-regular nontrivial antipodal r-cover of diameter 2d whose quotient Q has local graphs consisting of ell disjoint cliques of size s, with c_(d-1)=1 and a_(d-1)=s-1, and suppose s>=2 and d>=3. For each fixed (s,d) there is an exact, terminating algebraic procedure enumerating a finite list of all possible valencies k=s(t+1), t=ell-1, and testing nonfiber multiplicity integrality for every possible terminal predecessor number and sheet count. There is no assumed valency, sheet or graph-order cutoff.

The procedure eliminates **every such cover for 2<=s<=50 and 3<=d<=13**, without a distance-transitivity or deck-group hypothesis. The previously proved d=3 range through s=1,000,000 remains stronger in that single diameter.

The classical generalized Moore geometry diameter theorem (Fuglister, *On generalized Moore geometries I, II*, Discrete Math. 67 (1987), 249–258 and 259–269; see also De Bruyn, *An Introduction to Incidence Geometry*, Springer, 2016, Theorem 2.8) states that generalized Moore geometries of diameter d>13 are ordinary 2d- or (2d+1)-gons. Since s>=2 excludes those lines of size two, the finite-range result together with that classical theorem excludes every d>=3 for 2<=s<=50. The 3<=d<=13 statement is independent of the cited diameter theorem. No claim to arbitrary s or arbitrary antipodal covers is made.

## 1. Spectral inputs and a strict root interval

Use the notation a=s-1, t=ell-1>=s, k=s(t+1), B=st. The companion theorem proves that all nonfiber eigenvalues have algebraic degree at most two and positive rational Jacobi weights. Shift x by a, writing y=x-a. The shifted characteristic polynomials are
    p_0=1, p_1=y+a,
    p_i=y p_(i-1)-b_i p_(i-2),   b_2=k, b_i=B for i>=3.
The shifted Jacobi matrix J_y has first diagonal -a, other diagonal zero, first off-diagonal sqrt(k), others sqrt(B).

All its roots lie strictly in (-2sqrt(B),2sqrt(B)). Indeed for both J_y and its negative conjugated by the alternating-sign diagonal matrix, the off-diagonal entries are positive and the first diagonal is at most a. Use the positive comparison vector (sqrt(B/k),1,...,1). The first normalized row is at most a+k/sqrt(B)=a+sqrt(B)+s/sqrt(B)<=2sqrt(B), since sqrt(B)>=s. The other normalized rows are at most 2sqrt(B), with strict inequality in the last row. Adding aI makes both comparison matrices nonnegative and irreducible. Perron comparison is strict when one row is strict, so the top eigenvalues of both matrices are <2sqrt(B).

The companion weight identity becomes
    1/w(y)=2d/ell + (L'y+M')/[ell(4B-y^2)],
where
    H=(2d+1)ell-4d,
    L'=a H,
    M'=2dt a^2+2s ell^2(d+1)-4s ell-8ds t.
Here H>0 and L'>0. Direct expansion gives
    2M'-BH=d[4a^2(ell-1)+2s(ell-2)(ell-3)]+s ell(3ell-7)>0
since ell>=s+1>=3. Therefore rho=M'/L'>B/(2a). This polynomial identity and positivity are checked in MooreDirection17.lean.

## 2. The quadratic-conjugate branch: finite elimination

If distinct roots u,v have the same weight, cross-multiplication of the preceding rational function and cancellation of u-v gives
    M'(u+v)+L'(4B+uv)=0.
The strict root interval implies 0<4B+uv<8B, hence -16a<u+v<0.

If a nonfiber root is nonintegral, its minimal polynomial is monic integral quadratic. The conjugate roots both occur and their weights, which are rational, agree. Thus their sum is -j for an integer 1<=j<=16a (the upper endpoint is harmless), and their product is
    P=(j M'-4B L')/L'.
The quadratic y^2+j y+P must divide p_d over Q.

For fixed s,d,j now regard t as an indeterminate. Work over Q[t] and put Pn=j M'-4B L'. Write the scaled remainder of L'^i p_i modulo y^2+j y+Pn/L' as U_i y+V_i. Initialize U_0=0,V_0=1,U_1=L',V_1=aL'. The exact recurrence is
    U_i=L'(V_(i-1)-j U_(i-1))-b_i L'^2 U_(i-2),
    V_i=-Pn U_(i-1)-b_i L'^2 V_(i-2).
At every allowed integer t, L'>0, so a necessary condition is U_d=V_d=0.

**Their gcd is not the zero polynomial.** At t=0, L'=-a(2d-1) is nonzero and M'=2s(d-1). The polynomial p_d becomes y^(d-2)(y-1)(y+s); the specialized quadratic constant term is -2js(d-1)/(a(2d-1))<0. Both of its roots are nonzero and opposite in sign, so divisibility would force them to be 1,-s and hence j=a and product -s. But at j=a the constant term is -2s(d-1)/(2d-1), not -s. Thus the two remainders cannot both be identically zero. Every admissible integer t is obtained from a linear factor of their nonzero gcd over Q[t], with the restriction t>=s. This is a finite exhaustive list, not a heuristic search.

## 3. Entirely integral spectrum branch

For fixed t, vary the first diagonal of J_y from 0 to -a, keeping the other entries unchanged. The irreducible tridiagonal matrix has simple eigenvalues, each strictly decreasing with that parameter: its derivative is minus the square of the first component of a normalized eigenvector, and the first component is nonzero. At first diagonal zero the spectrum is symmetric under sign. At first diagonal -a the sums of oppositely ranked eigenvalues are strictly negative; for odd d the central eigenvalue is also strictly negative.

If all final roots are integers, each of these pair sums is a negative integer and the central root if present is a negative integer. Their total is -a by trace. Thus ceil(d/2)<=a and some opposite-rank pair has sum -j, with
    1<=j<=floor((a-(d mod 2))/floor(d/2))<a
for d>=3.

Let w=2y+j and define the scaled polynomial
    q_0=1, q_1=w-j+2a,
    q_i=(w-j)q_(i-1)-4 b_i q_(i-2).
Then q_d(w)=2^d p_d((w-j)/2). Write q_d=E(w^2)+w O(w^2). Two distinct roots of p_d with sum -j give two distinct opposite nonzero roots of q_d. Consequently E(z),O(z) have a common root and their resultant in z vanishes at the allowed t.

**The resultant is not identically zero.** At t=0, p_d has only roots 0,1,-s. No two roots, including repeated ones, have sum -j for 1<=j<a. Also -j/2 is not a root, so E(0) is nonzero. Hence specialized E and O have no common root. One of them is monic of constant degree (E when d is even, O when d is odd); the resultant with that polynomial can be computed as the product of the other polynomial evaluated at its roots. Therefore no specialization at t=0 can introduce a spurious zero through degree drop in the other polynomial. The resultant is nonzero, and factoring it over Q[t] produces all candidate integer t>=s. The two branches together cover every spectrum allowed by the companion degree bound.

## 4. Exact finite multiplicity test and computation

At each candidate (s,d,t), factor p_d over Q[y]. Reject factors of degree >2 or repeated factors. For each irreducible factor f, the exact Jacobi weight equals the residue rational function T_(d-1)(y)/p_d'(y), with T_0=1,T_1=y,T_i=yT_(i-1)-BT_(i-2). Reduce it modulo f using the inverse of p_d' modulo f. Reject any nonconstant remainder (irrational weight). Let D be the lcm of denominators of the resulting rational weights. All multiplicities must be integral, so
    D | (r-1)n.
The quotient terminal sphere has size K/R, K=k B^(d-1), where R=c_d(Q), 2<=R<=ell. Hence R|K and
    n=1+sum_(i=0)^(d-2) k B^i+K/R.
Also r|R and 2<=r<=R. Enumerate these divisors exactly. This is an exhaustive necessary spectral feasibility test; a surviving candidate would not imply graph existence.

The replay uses SymPy 1.14.0 rational polynomial rings and exact integer factorization; no numerical eigenvalue tests. Run from sims:
    python moore_integral_gcd17.py 2 50 13
The exact computation completed 220,085 elimination tests, with 12 distinct parameter triples before weight filtering. Only one survived degree and rational-weight filtering:
    (s,d,t)=(2,4,3), p_d=(y-4)(y+2)(y^2+3y-6).
The weights per root of these respective factors are 4/33,1/3,3/11, so D=33. R is 2,3,4, giving n=1209,921,777 respectively. The possible r|R, r>=2, are 2; 3; 2,4. In all four cases 33 does not divide (r-1)n. Thus no parameter triple survives.

The entire computation is a necessary-condition exclusion, not enumeration of actual graphs. The code counts each (s,d,j) elimination attempt and each candidate t once per (s,d), and logs all rational-weight hits. The accompanying transcript records the full run. Independent reproduction, review, and external priority are pending.

## 5. Relation to the research target

Combined with the earlier line-cut and direction-set results, this rules out a large geometric class of potential higher-diameter even antipodal quotient obstructions. It is not a solution to universal Question 9.2 or even the arbitrary-parameter antipodal union-Hall problem. The method is a new finite per-(s,d) reduction, applicable at larger s, rather than a bound on t conjectured from numerical trials. The open work is a uniform arithmetic exclusion for all s, or further Hall arguments in geometries outside the generalized Moore class.
