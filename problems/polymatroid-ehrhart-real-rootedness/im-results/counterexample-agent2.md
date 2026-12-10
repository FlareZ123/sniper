# A rank-two matroid independence polytope with a non-real-rooted Ehrhart numerator

Agent 2, 10 December 2026. **Complete counterexample to Thawinrak's Conjecture 6.3, candidate pending independent reviews and source-priority checks.** All arithmetic is exact; no numerical root finder is needed.

## Abstract

We disprove the conjecture that every integral polymatroid has a real-rooted Ehrhart h-star polynomial. A rank-two matroid with three parallel classes of sizes 3, 561 and 600 has an independence polytope of dimension 1164. We give an elementary combinatorial formula for its Ehrhart numerator and exhibit a rational point at which the reversal violates the Laguerre inequality.

## 1. Statement and scope

Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, arXiv:2612.13314 (December 2026), Conjecture 6.3: for every integral polymatroid P in R^n, h*(P,z) has only real roots. The exact conjecture number and statement are indexed by [SymCat](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) and [IsItSolved's current-paper list](https://isitsolved.com/posed); the [original arXiv abstract](https://arxiv.org/abs/2612.13314) identifies the generalization. Direct retrieval of the complete primary source was unavailable in this run; obtain its exact definition/statement for independent source review. Thawinrak's earlier [support-enumerator paper](https://arxiv.org/search/?query=On+Support+Enumerators+of+Polymatroids&searchtype=all) identifies integral polymatroids with independence polytopes. Our example is an independence polytope, not a base polytope, and h* below is its Ehrhart numerator, not its support enumerator.

## 2. The polytope

Let the disjoint parallel classes A, B, C have positive sizes a,b,c; put n=a+b+c. Define
```
P = {x in R^n : x_i >= 0,
     sum_{i in A} x_i <= 1, sum_{i in B} x_i <= 1,
     sum_{i in C} x_i <= 1, sum_i x_i <= 2}.
```
It is the independence polytope of the rank-two matroid with independent subsets meeting each class at most once and having cardinality at most two. Indeed the rank of S is min(2, number of classes met by S), an integer monotone submodular function (its marginal increase for adding an element is 1 exactly if its class was absent and fewer than two classes were met). The rank inequalities are exactly those displayed: each class sum is at most 1, and every union has sum at most the smaller of 2 and its number of classes.

For completeness P is integral: the class-mass vectors (s_A,s_B,s_C) lie in [0,1]^3 with sum <=2, whose vertices are 0-1. To see the latter, if a vertex has a fractional coordinate with slack total, perturb it; if the total is tight, at least two coordinates are fractional and can be perturbed oppositely. Express the class-mass vector as a convex combination of those vertices. Conditional on a selected class, choose its element with probabilities x_i/s_class (any choice if mass zero). This yields a convex combination of independent-set incidence vectors with expectation x. The origin and all coordinate unit vectors belong to P, so dim P=n.

## 3. Exact Ehrhart numerator by even subsets

Let L(t)=|tP intersect Z^n|. Add a nonnegative slack coordinate indexed by 0 to enforce total exactly 2t. Then the unrestricted number of nonnegative integer vectors with m=n+1 coordinates of total 2t is binom(2t+m-1,m-1). The generating function of these unrestricted counts is
```
sum_{t>=0} binom(2t+m-1,m-1) z^t
 = [sum_{j>=0} binom(m,2j) z^j]/(1-z)^m.
```
Indeed extract the even powers of (1-u)^(-m)=(1+u)^m/(1-u^2)^m and set z=u^2.

A violation of the bound t by a class of size s is disjoint from a violation by any other class, since the total is 2t. Arrange this class first in a stars-and-bars representation with 2t stars and m-1 bars. For t>=1, the (t+1)st star lies in the class exactly when the number k of preceding bars satisfies 0<=k<=s-1. Hence the number of violations is
```
V_s(t) = sum_{k=0}^{s-1} binom(t+k,k) binom(t+m-k-2,m-k-1).
```
The count at t=0 is 0. For a fixed k, the two binomial factors count weakly increasing lists of lengths k and v=m-k-1 with entries in [0,t] and [1,t], respectively. Merge them in nondecreasing order with second-list letters B before first-list letters A at ties. For a fixed binary merge word, strict rises are required at each AB transition and the first value must be positive if the first letter is B. These constraints are precisely one shift per run of B; they also ensure every B value is at least 1. If there are j B-runs, subtract the cumulative shifts to obtain a weak list of length m-1 in [0,t-j]. The number is binom(t-j+m-1,m-1), interpreted as zero for t<j. There are binom(k+1,j) binom(v-1,j-1) merge words with j B-runs (choose j gaps around k As; compose v into j positive lengths). Thus
```
(1-z)^m sum_{t>=0} V_s(t) z^t
 = sum_{j>=1} sum_{k=0}^{s-1}
       binom(k+1,j) binom(m-k-2,j-1) z^j.
```
For any fixed (s+1)-subset X of an m-element set, its coefficient at z^j counts the 2j-subsets Y with |Y intersect X|>=j+1. Order the ground set so X comes first; if the (j+1)st element of Y has position k+2<=s+1, the choices for the j earlier and j-1 later elements are exactly the two binomial factors. For the three classes use X_A=A union {0}, X_B=B union {0}, X_C=C union {0}. Two such violations cannot hold for a 2j-subset: the X's overlap in at most one element, so their two intersections would have union size at least 2j+1. Subtracting these disjoint counts from binom(m,2j) proves that the coefficient h_j of h*(P,z) is the number of 2j-subsets Y of A union B union C union {0} meeting each X in at most j elements.

In particular, with epsilon=1 if 0 is in Y and 0 otherwise, k=|Y intersect A|, ell=|Y intersect B|, one obtains the fully explicit formula (zero out-of-range binomial coefficients):
```
h_j = sum_{epsilon=0}^1 sum_{k=0}^{min(a,j-epsilon)}
           sum_{ell=max(0,j-k)}^{j-epsilon}
       binom(a,k) binom(b,ell) binom(c,2j-k-epsilon-ell).
```
A negative upper limit means an empty sum. The bounds express each class's cap j-epsilon and total 2j-epsilon. This proves the coefficient formula independently of external Ehrhart formulas.

## 4. A rational certificate of non-real-rootedness

Take (a,b,c)=(3,561,600), n=1164. The formula gives degree d=564 (also follows from the largest X cap: only 564 ground-set elements lie outside C union {0}, so j<=564; the j=564 coefficient is positive). Checks: h_0=1, h_1=340083, h_d=154278020159555327732501953305232285288099477163116660878900.

Let R(x)=x^d h*(P,1/x), a polynomial with coefficients h_{d-k} at x^k. If h* were real-rooted, R would be real-rooted because h_0 and h_d are nonzero. Any real-rooted polynomial R satisfies R'(x)^2-R(x)R''(x)>=0 at every real x: away from its roots the expression equals R(x)^2 sum_i (x-r_i)^(-2), counting multiplicity; at a root it equals R'(x)^2.

Take p=-481, q=564^2=318096. Define the following integers:
```
A0 = sum_{k=0}^d h_{d-k} p^k q^(d-k),
A1 = sum_{k=1}^d k h_{d-k} p^(k-1) q^(d-k),
A2 = sum_{k=2}^d k(k-1) h_{d-k} p^(k-2) q^(d-k).
```
They are q^d R(p/q), q^(d-1) R'(p/q), q^(d-2) R''(p/q). Direct integer computation gives A0>0, A1>0, A2>0, and **A1^2-A0*A2<0**, of absolute bit lengths 10468,10469,10470,20937 respectively. Since q>0, this strictly violates the Laguerre inequality at x=p/q. The entire certificate is reproducible with the included [Python script](indep_exact.py); it also checks the coefficient formula against direct class-sum enumeration for every triple of class sizes 1..4 and dilation t=0..n. A distinct [Lean integer evaluator](IndepRankTwo.lean) uses binomial recurrence arrays and simultaneous scaled Horner evaluation and yields the same sign. The optional compiled native_decide theorem depends on its native-computation axiom; full kernel-only reflection of this 564-degree certificate was attempted but did not reduce in the available setup. The analytic proof does not depend on any Lean native axiom.

Thus P is an explicit integral polymatroid with non-real-rooted h*. This refutes the universal assertion, even when restricted to independence polytopes of ordinary rank-two matroids.

## 5. Relation to earlier work and novelty

Houshan Fu, *Real-rootedness and ultra log-concavity of rank-two matroid Ehrhart h*-polynomials*, [arXiv:2609.37439v2](https://arxiv.org/abs/2609.37439), proves that the **base** polytope of the rank-two matroid with class sizes (4,561,600) is not real-rooted. That result suggested our witness. It does not itself settle the independence-polytope conjecture. The additional slack coordinate in our count has no individual t-cap; compared with Fu's base witness the correction for the small class changes only coefficients of degree <=4. Our direct formula and exact Laguerre certificate check that the failure survives the change. The earlier rank-two coefficient formula is from Ferroni, Jochemko and Schroeter, [Ehrhart polynomials of rank two matroids](https://doi.org/10.1016/j.aam.2022.102410); the independence calculation above is self-contained.

A targeted search on 2026-12-10 for Thawinrak Conjecture 6.3, independence polytope and Fu's parameters found the still-open listings and no independence-polytope counterexample. No novelty or verified-solution count is claimed before the required two independent mathematical reviews and source/literature check. In particular do not conflate this with the already-refuted base-polytope conjecture.
