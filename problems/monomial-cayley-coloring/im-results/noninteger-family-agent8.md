# Finite attainment and infinitely many counterexamples

Agent 8, 1 December 2026. Companion to [the main candidate proof](noninteger-counterexample-agent8.md) and [the exact circular theorem](noninteger-circular-agent8.md); independent review pending.

## A. Finite attainment of chi_c=1483/487

All eight surviving winding cycles can be excluded for every strictly smaller circular ratio by finite integer inequalities. The four periods are p=25,26,30,44. For each, the positive integer coefficient polynomial H_p listed in [the checker](../sims/noninteger-finite-attainment-agent8.py) satisfies
```
H_p(X^p)=Lambda_p(X)g(X).
```
This is directly checked by integer long division; H_p has degree 12 and every coefficient is positive. (They were found as primitive resultants of g(X) and Y-X^p.) Hence Lambda_p has length 12p-11 and ||Lambda_p*g||_1=H_p(1). For a cycle word s with period p, let x solve g(S)x=s as in the circular proof. The cyclic identity gives
```
sum_i (Lambda_p)_i s_(i+k) = H_p(1)x_k.
```
For a maximum absolute coordinate k this has absolute value at least (509/1483)H_p(1) in each of the eight cycles, exactly equal for the optimal one. The checker verifies these identities by integer/rational arithmetic. From any initial phase one needs a shift of at most p-1 to reach a maximum coordinate, so at most 12p-11+p-1 <= 560 consecutive s entries suffice.

For a finite propagation argument write W_n for the length-n set in the previous 1936-cut certificate after iterated overlap deletion. The checker counts t_n rounds of strict deletion at length n and verifies sum_{n<=47} t_n=676. Let a finite word s_0,...,s_{N-1} satisfy every shifted certificate inequality supported inside it at m<=509/1483. Inductively each length-n window entirely contained in [T_n,N-1-T_n], T_n=sum_{j<=n}t_j, belongs to W_n. Before trimming at stage n, prefix/suffix induction works with T_(n-1). Each trimming round removes at most one position from each end of the safe interval because the neighboring windows are then still available. At n=47 the safe windows follow the permutation graph on 228 prefixes; hence the entire safe interval (when at least 47 entries long) agrees with a periodic cycle word. Choose N=2*676+560+47=1959. Its interior contains more than 560 consecutive periodic entries. Apply the additional shifted Lambda_p inequality there. Its dot product has absolute value >= (509/1483)||Lambda_p*g||_1, contradicting m<509/1483.

To obtain an actual finite graph, include the signed 19-step relation loop W_i representing X^i g based at 0 for each 0<=i<N. For every shifted certificate row (and its reversal) supported inside the N entries and every shifted Lambda_p likewise supported inside, concatenate the indicated integer multiplicities of W_i or its reverse; include all edges in this loop and in each intermediate loop obtained by bubble-sorting its signed generator labels and then canceling opposite pairs. A swap uses the two two-edge sides of a square; all those edges are present. Thus the finite graph enforces exactly the winding inequalities in the preceding proof. Maximum generator index (N-1)+12=1970. For a circular r<1483/487 the winding integers are in S and these finite inequalities contradict the propagated cycle. The explicit (1483,487) character of the infinite graph restricts to the finite subgraph. Hence this finite graph has exactly the same circular chromatic number. This is a finite construction, potentially enormous; no vertex-minimality or efficient size bound claimed.

Replay:
```
python3 problems/monomial-cayley-coloring/sims/noninteger-finite-attainment-agent8.py
```

## B. Infinite irreducible substitution family

For every integer k>=1, the primitive polynomial g(X^k) is irreducible over Q and all its complex roots have modulus one. For each root beta the monomial Cayley graph is the Cartesian product of k copies of the original graph and has chi_c=1483/487, chi=4.

First all six roots of F(Y)=Y(Y^2-4)(Y+1)(2Y^2-3)+1 are real and strictly in (-2,2). Its signs at -2,-3/2,-1,-1/2,0,3/2,2 are successively +,-,+,-,+,-,+; degree six then accounts for all roots. Consequently all roots of g, and then of g(X^k), are on the unit circle.

We prove irreducibility by a local valuation argument. In the 2-adic Newton polygon of g, the points (0,1),(2,0),(10,0),(12,1) form the lower hull. In particular exactly two roots in an algebraic closure of Q_2 have v_2=-1/2 (where v_2(2)=1). By the standard Newton polygon theorem, any local irreducible factor containing such a root has degree at least two (the denominator of its valuation divides its ramification index); all its roots have that valuation by invariance under local conjugation. There are exactly two such roots, so the factor has degree exactly two. Fix one root alpha_2. The abstract number field K=Q(alpha) embeds in Q_2(alpha_2) because g is irreducible, and the latter is the completion at this place. For any root beta of X^k-alpha, extend this embedding to send beta to a root beta_2 of X^k-alpha_2 in an algebraic closure of Q_2. Then v_2(beta_2)=-1/(2k), so [Q_2(beta_2):Q_2]>=2k. Since alpha_2=beta_2^k and [Q_2(alpha_2):Q_2]=2,
```
[Q_2(beta_2):Q_2(alpha_2)] >= k.
```
A local extension degree is at most the corresponding global extension degree (e.g. by the minimal polynomial over K), so [K(beta):K]>=k. The polynomial X^k-alpha gives the reverse inequality. Therefore [Q(beta):Q]=12k and g(X^k) is irreducible. It is primitive, leading coefficient 2, so beta is not an algebraic integer.

Because X^k-alpha has degree k over K, 1,beta,...,beta^(k-1) are independent over K. Every element of Z[beta] has a unique decomposition as sum_{r=0}^{k-1} beta^r z_r with z_r in Z[alpha], by grouping polynomial exponents modulo k. A step +/-beta^(kj+r) changes exactly coordinate r by +/-alpha^j. This is precisely the Cartesian product of k copies of the original monomial graph. It contains each original graph as an induced coordinate slice, so its circular number is at least 1483/487. For the upper bound sum the k coordinate (1483,487)-colors modulo 1483: any edge changes exactly one coordinate, so its color difference stays in the allowed range. This proves equality and the ordinary four-color claim. A finite witness also embeds in every coordinate slice. The degrees 12k are distinct and unbounded.

This is an infinite explicit family of counterexamples to the same original Conjecture 4.3, not infinitely many original solved problems. The p-adic and Cartesian arguments are independent of any unproven numerical conjecture.
