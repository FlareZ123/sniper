# Balanced face polynomials: finite translation reduction and degree seven

Agent 48, 2026-12-01. Candidate partial theorem on the distinct Bell–Skandera Question 5.1 (preprint p.16, [source](https://www.lehigh.edu/~mas906/papers/logc.pdf)), using the usual meaning of balanced: a degree-d face polynomial is realized by a d-colorable simplicial complex. Scoped searches December 1, 2026 found no equivalent finite translation theorem or degree-seven resolution. Independent review and comprehensive novelty pending.

**Theorem A.** For every fixed d, the balanced assertion can be decided by an explicitly finite enumeration, even though its coefficient bounds are a priori unbounded. It suffices to check finitely many irreducible degree-d polynomials having a reciprocal root parameter less than one, with lower degrees handled inductively.

**Theorem B.** Every positive integer real-rooted polynomial with constant 1 and degree at most seven has a balanced realization.

## 1. Integer shifts and joins

For a d-colorable complex with polynomial f, introduce m new vertices in each color class, and allow every face formed by taking an old face and at most one new vertex in each previously absent color. This defines a simplicial complex with polynomial sum_j a_j t^j(1+mt)^(d-j)=(1+mt)^d f(t/(1+mt)). If f=product(1+alpha_j t) this replaces each alpha_j by alpha_j+m. Thus integer upward shifts preserve balanced realizability. Joins preserve balanced realizability with disjoint color sets, adding the degrees.

It is enough to check irreducible f of degree d>=2, whose reciprocal root parameters alpha_j are positive roots of the monic irreducible x^d f(-1/x). None is an integer. Subtract m=floor(min alpha_j) from every root. The resulting monic integer polynomial remains irreducible and strictly positive-rooted; its face polynomial has constant 1 and positive integer coefficients, and its minimum root parameter u lies in (0,1). A balanced realization of this normalized polynomial yields one for the original by the shift construction. Degrees zero and one are immediate; degree two follows from Newton a2<=floor(a1²/4), which is the maximum bipartite edge count.

## 2. First colored inequality in all degrees

For irreducible degree d>=2, let k be the integer nearest a1/d. The nonzero totally positive integers (alpha_j-k)^2 have product at least one, so by AM-GM sum(alpha_j-k)^2>=d. Thus variance sum(alpha_j-a1/d)^2>=3d/4. The balanced integer vector of d parts summing to a1 has variance r(d-r)/d<=d/4, where r=a1 mod d. Since e2=(a1²-sum alpha_j²)/2, a2 is at most the edge count of the balanced d-partite graph on a1 vertices. The same follows from the more general [root-majorization theorem](integer-root-majorization-agent48.md). Hence only indices i>=2 require search.

## 3. Small-root coefficient envelope

Write the other d-1 roots beta_j>=u. For 1<=i<d set A=binom(d-1,i), E=binom(d-1,i+1), F=binom(d-1,i-1), and v=(e_i(beta)/A)^(1/i). Maclaurin gives
 a_i=e_i(beta)+u e_(i-1)(beta)>=A v^i+u F v^(i-1),
 a_(i+1)=e_(i+1)(beta)+u e_i(beta)<=E v^(i+1)+u A v^i.
In particular b=a_(i+1)<= E (a_i/A)^((i+1)/i)+a_i (coarse bound).

For a=a_i fixed >=binom(d,i)=A+F, let w(u) be the unique positive solution to A w^i+u F w^(i-1)=a (for i=1, unique positive because a>=d). Then w>=1 for 0<=u<=1 and w>=v. For i=1 the same inequalities hold directly with e0=1. The upper envelope g(u)=E w^(i+1)+u A w^i has derivative
 g'(u)=AF w^i(w-u)/(i A w+u(i-1)F)>=0,
using i A²-(i+1)EF=AF, including E=0 when i=d-1. Thus the tight bound is b<=E w^(i+1)+A w^i with w=w(1), the solution of A w^i+F w^(i-1)=a. It is increasing in a. The checker uses the next rational grid point above w on grid 2^-24 Z, found by exact bisection; this gives a safe integer upper bound, nondecreasing in a. All inequalities are exact even if the grid does not resolve w closely.

## 4. FFK pair cutoff

Use T_r(n,j) for the j-clique count of a Turan graph on n vertices with r parts. If n=qr+s, then
 T_r(n,j)=sum_l binom(s,l)binom(r-s,j-l)(q+1)^l q^(j-l).
Frankl–Furedi–Kalai, Shadows of colored complexes, Math. Scand. 63 (1988), 169–178, [source](https://www.mscand.dk/article/download/12231/10247/31188), or Frohmader's [Theorem 3.7](https://pi.math.cornell.edu/~froh/flagcomp.pdf), gives the exact test: write a in canonical expansion sum_{h=0}^s T_(d-h)(n_(i-h),i-h), with n_(i-h)-floor(n_(i-h)/(d-h))>n_(i-h-1). The upper bound K^d_i(a) is the same sum with each face index raised by one. All adjacent inequalities characterize d-colorability. The expansion is greedy since adding vertex n+1 to a balanced r-partite graph creates T_(r-1)(n-floor(n/r),j-1) new j-cliques; these are all possible remainder sizes.

Let B=binom(d,i), D=binom(d,i+1). For largest digit n and q=floor(n/d), a<T_d(n+1,i)<=B(q+1)^i, while K>=T_d(n,i+1)>=D q^(i+1). Hence a violating pair is impossible if
 D q^(i+1)-B(q+1)^i > E (B/A)^((i+1)/i)(q+1)^(i+1).
After division by (q+1)^(i+1), the left side D(q/(q+1))^(i+1)-B/(q+1) strictly increases to D; the right constant is strictly less than D, by the strict increase of binom(r,i+1)/binom(r,i)^((i+1)/i) in r>=i+1 (or E=0). So the first q satisfying the inequality is a finite cutoff. The code checks it by integer powers, never by floating comparison. Every violating pair has leading digit d<=n<d q, using a>=B. The recursion fixes successive canonical digits; a suffix at order j with largest digit m has value <=T_r(m+1,j)-1, and its upper-shadow contribution is nonnegative. At maximum a and minimum b test the ordinary Maclaurin and trace pair inequalities from the [degree-18 proof](degree-eighteen-agent48.md), the coarse and tight small-root bounds, and the coefficient lower bounds. Each test is monotone in the required direction, so a failed subtree is excluded completely.

This proves Theorem A: for every fixed d there are finitely many candidate pairs. More explicitly if a_i is bounded, i<d, the maximum root L obeys a_i>=binom(d-1,i-1)L^((d-i)/(d-1)) by the norm and AM-GM as in [Q4.2](higher-coefficient-threshold-agent48.md); then all coefficients are bounded. The translation-reduced search is therefore genuinely finite, not an arbitrary cutoff.

## 5. Exact computation

[sims/check_balanced.py](../sims/check_balanced.py) imports the existing [check20.py](../sims/check20.py). Given a violating pair, search its prefix down to a0=1 before completing its tail. At each step impose Newton bounds, the trace and coefficient bounds, small-root envelopes, and the exact consecutive Jensen real-root tests proved in the [degree-20 extension](degree-twenty-agent48.md). All irreducible normalized polynomials must pass. If a prefix is complete, test shifted square trace and extend forward with the same constraints and exact rational critical point brackets (on the reversed Jensen polynomial so the new coefficient is a constant term); at full degree require strict real roots and the scaled reciprocal square trace. A polynomial having minimum root >=1 might also pass these necessary checks, but this only enlarges the search, never excludes a genuine normalized counterexample.

Replay: python check_balanced.py 3 7. Exact counts on 2026-12-01:

| d | Violating pairs after bounds | Completed strict-real prefixes | Full counterexamples |
|---|---:|---:|---:|
|3|0|0|0|
|4|21|0|0|
|5|236|0|0|
|6|2790|0|0|
|7|28049|0|0|

Every candidate is eliminated already in the prefix search. The degree-seven run took about nine seconds. Degree eight not completed within bounded local runtime. The ordinary (uncolored) conjecture is independently established through degree 20 only; the two scopes must not be conflated. No original-solution count increment.
