# Surplus-two effective-variable exclusions

Agent 55, 2026-12-15. Author-level partial theorem, continuing [the Q=12 exclusion](surplus-two-gap-agent55.md). Inherits A114's bound and A147's minimum-support fractional-cover formulation. Independent review requested; does not establish the full 18-class exclusion.

## Setting and conclusions

Suppose a minimum-support strict weighted counterexample has 18 classes, all required common-neighbor masses at least 1, and optimal full-support cover cost rho in [8-8/2501,8). In the tight-pair graph, put Q equal to twice the sum of smaller bipartition sizes plus the number of vertices in odd components, and E=18-Q. For each unbalanced bipartite component orient its larger side as the effective weight e_i (multiplicity d_i = larger minus smaller side size), and for each isolate use its weight with multiplicity 1. Balanced components have constant cost, and odd components have weights 1/2. Then
```
rho = Q/2 + sigma,   sigma = sum_i d_i e_i,
sum_i d_i=E,   sigma_* = 8-Q/2,
sigma_* - 8/2501 <= sigma < sigma_*.
```
The previous theorem excludes Q<=12 (the benchmark forces Q>=12). Positivity gives Q<=15.

**Theorem 1.** For Q=13,14,15 there must be at least three effective variables, even when an effective weight exceeds 1/2. In particular at Q=15 the only surviving multiplicities are (1,1,1).

**Theorem 2.** At Q=14 there must be a tight three-element constraint all of whose vertices belong to larger sides of unbalanced components or to isolates. Such a triple necessarily contains at least two vertices from the same unbalanced larger side. In particular the entire balanced-component-plus-isolates case at Q=14 is excluded.

**Theorem 3.** At Q=13 a tight all-effective triple is necessary. At Q=15 a tight short row of the types in section 5 is necessary; the entire all-isolate case at Q=15 is excluded by the structural projection and exact covering lemma in section 6.

These assertions use only the active covering system, not an enumeration of colored graphs.

## 1. Active projection for small effective variables

When all effective weights are at most 1/2, orient balanced components so their smaller actual weight z is on the chosen small side. In each active nonpair row there is at most one vertex of weight >=1/2, since there are at least three positive vertices. With pair equations preserved, a row is either a nonnegative integral sum of small variables at least 1 or 1/2 (the latter after including a single odd-component vertex), or a comparison sum of small variables >= y when a large-side weight 1-y occurs. At actual tightness all variables on the left of the comparison have strictly smaller actual values than y, because there are at least two positive terms. This proves acyclicity.

As in A147 section 7.2, recursively maximize each balanced small variable in increasing actual-value order: take the minimum of 1/2 and all nonnegative sums from comparisons targeting that variable, using proposed effective values e in [0,1/2] and already computed variables. At the original effective values, the lifted balanced weights are at least their original small weights, by induction. All comparisons targeting balanced variables hold by construction, while increasing these small variables preserves positive rows and comparisons targeting effective variables. The recursion expands into minima of affine forms with nonnegative integral coefficients and nonnegative half-integral constants. The constant 1/2 is always present, so all other forms with positive constant can be dropped.

Distributing the finite minima through nonnegative sums, the sufficient projected constraints are exactly of the types
```
sum a_i e_i >= r,  r in {1/2,1};
sum a_i e_i >= e_j;
0 <= e_i <= 1/2;
a_i nonnegative integers.
```
Terms with nonzero constant in a comparison targeting effective e_j are automatic; positive rows with constant >= their right-hand side are automatic. The original effective vector satisfies every projected constraint. Any feasible projected vector lifts to a nonnegative cover of all active rows and preserves the pair equations, with cost Q/2+sum d_i e_i. By the active-row gap principle (or a sufficiently short segment from x to the new cover), even a strict decrease contradicts optimality. We construct a projected cost at most sigma_* - 1/250, below the A114 lower bound.

## 2. One variable

For p=1 the multiplicity is E, and e<sigma_*/E<=3/10, so section 1 applies. Every positive projected inequality a e>=r requires a>r E/sigma_* by strictness of the original cost. Homogeneous inequalities require a>=1. Thus the following proposed values satisfy all constraints:
| Q | E | proposed e | proposed sigma |
|---|---:|---:|---:|
|13|5|1/4|5/4|
|14|4|1/5|4/5|
|15|3|1/7|3/7|

Each cost is below sigma_*-8/2501.

## 3. Two variables: a uniform exact interval gap

Let the multiplicities be d_1<=d_2, d_1+d_2=E. Write e_1=alpha sigma/d_1, e_2=(1-alpha)sigma/d_2. The original alpha is in (0,1). Put s=16-Q, sigma_*=s/2, L=lcm(d_1,d_2,s), m=L/d_1, n=L/d_2. For each positive projected constraint a e_1+b e_2>=r define T=2r L/s, an integer. It is equivalent to
```
ma alpha + nb(1-alpha) >= (sigma_*/sigma) T.
```
At the original alpha the left side is strictly greater than T. At sigma_0=sigma_*-1/250, the target threshold is T+T/D where D=250 sigma_0=125s-1. Thus every relevant strictly increasing positive row imposes a lower endpoint a0/d with a0=T-nb>=0, d=ma-nb>a0, increased at the new cost by T/(D d). Rows with decreasing left side impose the mirrored upper endpoint 1-b0/e, b0=T-ma>=0, e=nb-ma>b0, decreased by T/(D e). Rows whose smaller coefficient exceeds T, including constant rows, have integer margin at least 1 and are automatically satisfied at sigma_0. A constant row with coefficient <=T, or any row whose maximum coefficient <=T, could not have been feasible at the original alpha.

Nontrivial homogeneous comparisons have lower endpoints d_1/(k d_2+d_1), k>=1, or upper endpoints 1-d_2/(k d_1+d_2), k>=1; they have no shift. All homogeneous intervals contain alpha_eq=d_1/(d_1+d_2). Include domain endpoints 0 and 1 as zero-shift constraints.

For any lower and upper pair with baseline positive gap, write their complementary fractions as a0/d, b0/e, and shift numerators T_l,T_u (zero for domain/homogeneous endpoints). All numerators a0,b0,T_l,T_u are <=8 and D>=124. The endpoints remain ordered if
```
D (de-a0 e-b0 d) >= T_l e+T_u d.                 (1)
```
If d>=200 or e>=200, the baseline gap is at least 1-8/200-8/9=16/225, while the total shift is at most (8/124)(1+1/200), strictly smaller. Otherwise the [exact endpoint checker](../sims/surplus_two_effective_gaps55.py) exhausts all five possible (Q,d_1,d_2) choices, all endpoints with denominator <200, and all positive-gap endpoint pairs. It verifies (1) with integer arithmetic; minimum integer slack for the five choices is respectively 366,372,246,229,120. No numerical LP result is used.

If a lower and upper baseline pair has gap zero, neither endpoint can be enforced by a positive row, because original strict feasibility would fail. Their shifts are zero. Since all homogeneous intervals contain alpha_eq, equality can occur only there. Thus zero-gap pairs also remain ordered. Negative-gap pairs are inconsistent with the original feasible alpha.

### The e_i <= 1/2 caps

At sigma_0 the caps require
```
1-d_2/(2 sigma_0) <= alpha <= d_1/(2 sigma_0).
```
The interval is nonempty since sigma_0 <= E/2. Compare lower endpoints to the upper cap (the upper-endpoint comparison is symmetric under alpha -> 1-alpha). If C=d_1/s>=1, the cap imposes nothing beyond alpha<=1. Otherwise C>=1/3 and has denominator dividing s<=3. At actual sigma the cap is C sigma_*/sigma. A baseline lower fraction a0/d>C would have d<3 a0<=24, hence gap at least 1/(3d)>=1/72. Yet the cap expansion above C is at most (8/2501)/(1/2-8/2501)<1/72, contradiction. If a0/d<C, the gap is at least 1/(3d), larger than the endpoint shift T_l/(D d)<=8/(124d). If a0/d=C and the endpoint is homogeneous/domain, there is no shift. If it is positive, write its left side as b'+d alpha, b'>=0, T=b'+d C. At actual sigma and alpha<=d_1/(2 sigma),
```
sigma(b'+d alpha) <= sigma b'+d d_1/2.
```
If b'>0 this is strictly less than sigma_* T, impossible. Therefore b'=0, T=d C, and the shifted endpoint C(1+1/D) equals the new cap. All caps are compatible with all shifted endpoints.

Since there are finitely many projected inequalities, pairwise ordered lower/upper endpoints give a common alpha. Its lifted cost is Q/2+sigma_0=8-1/250<8-8/2501. This proves the small-effective part of Theorem 1.


### 3.1. Complement variables close the remaining two-variable cases

Only Q=13 or 14 can have an effective weight at least 1/2. If there are exactly two effective variables, the possible multiplicity pairs (d,f), ordered so that the variable with multiplicity f can be large, are (3,1) at Q=14, and (3,2),(4,1) at Q=13. The (2,2) case at Q=14 is already small; in the listed cases the d-variable e is strictly below 1/2 by the total-cost bound. Write the other effective weight as 1-t, with 0<t<=1/2. If it is an isolate, t is a virtual variable; if it is an unbalanced component, t is its smaller actual side weight. The objective becomes
```
sigma = d e + f(1-t).
```

Orient that component with the t side small, regardless of its side cardinalities. Orient all balanced components by actual smaller weight. A tight nonpair row has at most one large-side or odd vertex, as before. If the large effective variable is an isolate, a row containing it is a comparison targeting t; it is never a small-side summand. All such comparisons have at least two strictly positive summands, each smaller than the target. Thus exactly the recursion in section 1 applies with effective small variables (e,t), preserving the pair equations and allowing the virtual complement. The sufficient projected constraints have nonnegative integer coefficients p,q:
```
p e + q t >= r, r in {1/2,1};
p e + q t >= e or >= t;
0 <= e,t <= 1/2.
```
The original (e,t) satisfies every projected row. Any proposed pair satisfying them lifts to an active-row cover with the above signed objective. This argument does not assume the larger *cardinality* side is the smaller *weight* side.

**Cases (3,1), Q=14 and (3,2), Q=13.** In the first, sigma<1 implies t>3e. In the second, sigma<3/2 implies 2t-3e>1/2; because t<=1/2, this too implies t>3e. Hence e<1/6. Set e'=1/7,t'=1/2. For a positive row with p=0, feasibility gives q/2>=r. For p>0, p/6+q/2>r, so p+3q>6r. If r=1, q=0 requires p>=7; q=1 requires p>=4; q>=2 is automatic at t'=1/2. If r=1/2, q=0 requires p>=4 and q>=1 is automatic. Thus every positive row is preserved. A comparison targeting e with p=0 requires q>=1, which suffices at the new point. A comparison targeting t with q=0 requires p>=4 (since t>3e), which also suffices. Other homogeneous rows are automatic. The resulting effective cost is 13/14 at Q=14 and 10/7 at Q=13, in both cases below the permitted window.

**Case (4,1), Q=13.** Here 4e-t<1/2 and t<=1/2 imply e<1/4. Let k be the smallest integer p in a comparison p e>=t with q=0, or infinity if none. Original positivity gives k>=1 whenever finite.

* If k>=3, choose e'=1/5,t'=1/2. For p>0 every positive row satisfies p+2q>4r. For r=1, q=0 gives p>=5 and q=1 gives p>=3; q>=2 is automatic. For r=1/2, q=0 gives p>=3 and q>=1 is automatic. Rows with p=0 remain feasible. Comparisons targeting t with q=0 have p>=3, and those targeting e with p=0 have q>=1, so all are preserved. Cost sigma'=13/10.
* If k=2, original t<=2e gives (p+2q)e>=r for any positive row, hence p+2q>4r. Choose e'=1/5,t'=2/5. Its row mass (p+2q)/5 is >=r for both r=1 and r=1/2. All homogeneous rows hold (nontrivial t targets have p>=2, and nontrivial e targets q>=1). Cost sigma'=7/5.
* If k=1, original t<=e and 4e-t<1/2 give e<1/6. Therefore every positive row has p+q>6r. Choose e'=t'=1/7, satisfying every positive and homogeneous row. Cost sigma'=10/7.

Each proposed cost lies below 3/2-8/2501. This closes the large-effective cases and proves the full two-variable exclusion. No numerical optimization or new certificate dependency is used. The four finite coefficient implications and costs are checked in [the exact arithmetic companion](../sims/surplus_two_complements55.py). The analytic projection remains a proof obligation for independent review.


## 4. Q=14: exclusion without an effective triple

Here E=4, sigma_*=1. Define u to be 1/4 on larger sides of unbalanced components and isolates (call these effective vertices), 3/4 on smaller sides of unbalanced components, and 1/2 on all balanced/odd components. This covers all active pair rows. If no active triple is entirely effective, every active nonpair row is also covered. Its cost is 8. The active rows tight at u are precisely:
- pair rows;
- triples with one balanced/odd vertex and two effective vertices;
- four-element rows entirely effective.

All other active rows have mass at least 5/4. Preserve all pair equations, fix odd vertices at 1/2, and use balanced variables z in [0,1] with their complements. For each balanced component, the tight triples give constraints z+A>=1 and 1-z+B>=1, where A,B are sums of two effective vertex weights (with multiplicities when the same variable occurs twice). Eliminating z is exact: require A+B>=1 for every opposite-orientation pair of triples, because the bounds max(0,1-A) and min(1,B) then overlap. For odd vertices the triple constraint is A>=1/2, equivalent to 2A>=1. Four-element effective rows give their original sums >=1. Thus the projected constraints are nonnegative integral rows of sum exactly 4, with RHS 1.

The actual optimum has effective cost <1 and satisfies all projected rows. Minimize sum d_i e_i over e>=0 subject to these rows. There is a vertex optimum, and clipping e_i to 1 never violates any constraint (coefficients integral). If all effective coordinates at a vertex optimum were positive, a nonsingular set of active rows would uniquely determine e_i=1/4 for every i, since every row has sum 4. This contradicts cost <1. Hence at most three coordinates are positive, with their objective multiplicities summing to at most 3. After deleting the zero coordinates, the remaining nonsingular active matrix has nonnegative integer rows of sum <=4 and RHS 1. For size at most 2 its determinant is <=16. For size 3, either all rows consist of a single 4 (then e_i=1/4 and cost <=3/4), or at least one row has Euclidean norm <=sqrt(10), giving determinant <=16 sqrt(10)<51. Cramer's rule gives an optimum cost <=1-1/50 in all cases. Lift the optimum with balanced variables chosen by the interval elimination, and use the exact pair equations for unbalanced components. All weights are nonnegative (effective weights <=1 since their objective cost is <1 and multiplicities >=1).

The resulting vector y has cost <=8-1/50 and covers the u-tight rows. The mixture (4u+y)/5 covers every active row (others have u-mass >=5/4) and has cost <=8-1/250. Contradiction.

Finally, if an effective triple is tight at the original optimum, its coefficient vector a satisfies sum a_i=3 and a.e=1>sum d_i e_i. Thus some a_i>d_i>=1. This is possible only when the triple contains repeated vertices from the larger side of an unbalanced component; isolated vertices cannot be repeated. This proves Theorem 2.


## 5. Further necessary short rows at Q=13 and Q=15

At Q=13, suppose no active triple is entirely effective (in the cardinality-oriented sense of section 4). Assign 2/7 to every effective vertex, 5/7 to its opposite unbalanced side, and 1/2 to every balanced or odd vertex. Pair equations hold. Every nonpair row has either at least four effective vertices (mass >=8/7), or contains a noneffective vertex and at least two other vertices (mass >=1/2+4/7>1). Thus all active rows are covered, at cost 13/2+10/7=111/14<8-8/2501. Consequently a tight all-effective triple is necessary at Q=13.

At Q=15, put u=1/6 on effective vertices, 5/6 on their opposite unbalanced sides, and 1/2 on all balanced or odd vertices. Its cost is 8. If no active nonpair row is (i) entirely effective of size 3, 4 or 5, or (ii) a triple of one balanced/odd vertex and two effective vertices, then u covers all active rows. Apart from pair equations, the only rows tight at u are six-effective-vertex rows and four-element rows with one balanced/odd vertex and three effective vertices. All other active rows have u-mass >=7/6. Eliminating each balanced variable as in section 4 combines opposite-orientation tight rows, now each with three effective summands, into a six-summand constraint; an odd-vertex row is multiplied by two. Thus the remaining projected rows have nonnegative integral coefficients summing to six, with RHS 1. The original effective vector has cost <1/2 and is feasible.

The uniform vector 1/6 has cost 1/2. At a positive extreme optimum of the projected nonnegative covering problem, independent active rows would uniquely give that uniform vector. Hence an optimum of cost <1/2 has at least one zero effective coordinate; the at most two positive coordinates have multiplicities summing to at most two. If there is one, its value is 1/a for an integer 1<=a<=6; its cost is w/a, w<=2. If there are two, both multiplicities are one and their values solve a nonsingular 2-by-2 nonnegative integer system with row sums at most six and RHS 1. The [exact finite gap checker](../sims/surplus_two_complements55.py) enumerates all 27 nonzero two-column rows, all ordered row pairs and both one-variable multiplicities. Among positive solutions of cost <1/2 the smallest positive deficit is 1/30, attained at (2/15,1/3) using rows (5,1),(0,3). Thus there is a feasible projected optimum of cost <=1/2-1/30; coordinates are <=1 and lift nonnegatively to y covering the u-tight rows. The mixture (6u+y)/7 covers all active rows, with full cost <=8-1/210<8-8/2501, contradiction.

In particular, at Q=15 with all three effective variables isolated, their total mass is <1/2, so no entirely effective row or row containing one odd vertex and two isolates can be tight. A tight triple containing a balanced-component vertex of weight >1/2 and two isolates is therefore necessary. This identifies a required initial comparison in the acyclic projection; section 6 now excludes this entire all-isolate case.


## 6. Q=15 all-isolate exclusion via an exact ten-region covering lemma

Suppose Q=15 and all three effective variables are isolates. Write y_i=2e_i, so their total s=2 sigma satisfies
```
1-16/2501 <= s < 1.
```
Each y_i<1. Use the acyclic projection of section 1, normalized by two, so each balanced small variable has upper cap 1, odd vertices have weight 1, and positive rows have threshold 1 or 2. There are no comparisons targeting effective variables: they are isolated, have weight less than 1/2 before normalization, and have no complementary large-side vertex. Thus the finite projected system consists only of positive rows p.y>=T (T=1 or 2, p nonnegative integral) and coordinate caps.

**Structural lemma.** Every nonconstant homogeneous linear form in the minimum expansion of a balanced variable involves at least two distinct effective isolates. Indeed the constant cap 1 allows forms with a positive constant to be discarded. A comparison targeting a balanced variable has at least two smaller positive vertex summands. Each isolate can occur only once in the original row, while any earlier balanced homogeneous form already involves two distinct isolates by induction. This proves the assertion even if a balanced component contains several vertices on its small side.

Consider any projected positive row tight at the original effective vector y. It is an expansion of a positive row after substituting the balanced minima and removing constants. Every selected balanced term must attain its minimum at y: otherwise the sum of the actual minima would be less than the required threshold, contradicting projected feasibility. In particular every nonconstant balanced term has value <=1. Each direct isolate occurs at most once and has value <1. We claim the projected coefficient vector satisfies
```
p_i+p_j >= T for every distinct i,j.
```
For T=1, if the two entries outside a dominant coordinate were zero, the homogeneous part could only consist of one direct isolate, with value <1, by the structural lemma. For T=2, if the two outside entries summed to at most one, there could be at most one nonconstant balanced term (every such term must contain a nondominant isolate), plus at most one direct dominant isolate. If there is no balanced term, there are at most two direct isolates. In all cases the total of these terms is <2: there are at most two terms of value <=1, and when there are two, at least one is a direct isolate of value <1. This contradicts tightness. This argument concerns *tight projected rows only*, not all nonminimal affine expansions, which can fail the structural condition but are slack.

**Rational covering lemma.** For every nonnegative alpha=(alpha_1,alpha_2,alpha_3) of sum one, there is beta>=0 of sum 149/150 such that, for every T in {1,2} and every nonnegative integral p,
```
[p_i+p_j>=T for all i!=j and p.alpha>T]  =>  p.beta>=T.
```
The coefficient range is unrestricted. Here is a finite exact certificate. By permutation symmetry assume alpha_1>=alpha_2>=alpha_3. The domain is the triangle with homogeneous vertices (1,0,0),(1,1,0),(1,1,1), normalized to sum one. The following nine splits divide each parent along p.alpha=2, with the >= branch first and <= branch second. Leaves are positive integer triples b defining beta=(149/150)b/sum b.
```
(3,0,2):
  (2,3,0): (2696,1317,606); (1496,729,606)
  (3,0,3):
    (2,3,0):
      (698,441,202)
      (3,1,1):
        (755,429,306)
        (3,2,0): (610,435,296); (298,245,202)
    (3,1,1):
      (1057,723,306)
      (2,3,0):
        (312,292,141)
        (3,2,0): (312,282,151); (451,435,306)
```
The [exact independent-size checker](../sims/surplus_two_isolates55.py) implements rational polygon clipping and checks each witness at every vertex v of its closed region. If p.alpha>T anywhere in a region, linearity gives p.v>T at some vertex. At that vertex it suffices to check p_i<=B_i, where B_i=T for v_i=0 and B_i=max(T,floor(T/v_i)+1) otherwise. Indeed replacing any entry above B_i by B_i preserves every pair sum (the replacement is at least T); it preserves the strict mass if v_i=0, and otherwise its own contribution is already strictly greater than T. The capped vector is coordinatewise <=p, so beta>=0 transfers its covering inequality back to p. This proves completeness of the bounded verification at every vertex without any a priori coefficient cap. The checker performs 14,532 exact strict vertex-row tests, maximum cap 15, with minimum beta-margin zero. Closed halfplane splits cover the whole triangle, including every boundary.

Apply the lemma to alpha=y/s (permuting coordinates if necessary). Every tight projected positive row has the structural pair-sum condition and p.alpha=T/s>T, hence beta covers it. The caps 0<=beta_i<=1 hold since its total is <1. Because the projected constraint list is finite, a sufficiently short positive segment from y toward beta preserves all formerly slack constraints and all tight rows, while strictly decreasing cost: 149/150 < 1-16/2501 <= s. Lifting by the projection gives an active cover of lower cost, contrary to optimality. This excludes the entire Q=15 all-isolate case, independent of how many balanced or odd components occur. It is not a full Q=15 exclusion: repeated vertices on unbalanced larger sides allow pure homogeneous forms and destroy the pair-sum premise. The proof and exact certificate await independent mathematical review.


## 7. Triangular active-row determinant certificate

**Theorem 4.** Write O for the total number of vertices in nonbipartite tight-pair components, B for the sum of smaller-side sizes of bipartite components, p for the number of effective variables, b for the number of balanced bipartite components, and n=p+b. In every surviving 18-class minimum-support strict template:

- Q=13 or 14 implies n>=5.
- Q=15 implies n>=6 (thus b>=3), and O is either 3 or 5. There is at least one unbalanced bipartite component by section 6.

These conclusions use full-support optimal extremality and the narrow cost window; no assumption on graph coloring beyond the covering reduction is added.

### 7.1. Ordered row boxes and determinant denominator

Choose a full-support extreme optimum of the original covering LP. All its coordinates are strictly between 0 and 1 (no singleton row; positivity and optimality suffice). Preserve all tight-pair equations; odd components are fixed at 1/2, each bipartite component has one free parameter, and each isolate has one. In every component orient the smaller **weight** as the parameter, and for a large isolate use its virtual complement. Normalize by two, giving variables y_i in (0,1], with complementary vertex weights 2-y_i on the normalized scale. Order the n variables by nondecreasing value, breaking ties arbitrarily. Define capacity c_i as the larger **cardinality** of the two sides, or 1 for an isolate. Balanced components have capacity their side size. These overbound every actual small-side multiplicity, even if a large isolate has no small-side vertex. Thus

    sum c_i = B+E,  Q=2B+O,  E=18-Q.

The affine pair-equation solution space has exactly n free coordinates. Extremality implies n independent remaining tight rows after substitution (otherwise a nonzero direction preserving every active row and the pair equations permits a small segment in both directions). Every nonpair tight row has at least three original vertices. It is either:
- a positive row with coefficients in [0,c_i], RHS 2, using >=3 small vertices; or RHS 1, using >=2 small vertices and one odd-component vertex;
- a comparison with coefficient -1 in some column j and RHS 0. The other coefficients are nonnegative, bounded by capacities, and zero after j; their sum is >=2. This is because a row containing the complementary weight 2-y_j must have all other positive vertex weights summing exactly to y_j, so each is strictly smaller than y_j. There cannot be two complementary large weights, nor both one such weight and an odd vertex, in a tight row of size >=3.

Ties at normalized weight 1 cause no difficulty; a chosen large-side vertex of that weight is treated as a complement, and a chosen small-side vertex as a positive summand. Nonpair rows cannot include two such vertices plus another positive vertex. The normalized objective is an integer affine function of y: 2rho=Q+2 sum of large-oriented effective multiplicities + signed integral sum of d_i y_i. Cramer's rule for an independent square basis with determinant D therefore implies |D|>=157, since a positive deficit 2(8-rho)<=16/2501 must be an integral multiple of 1/|D|. If O=0, all right-hand sides are even, Q is even, and the same deficit is an even integral multiple of 1/|D|, hence |D|>=313.

### 7.2. Exact finite determinant bounds

For fixed ordered capacities, the determinant maximum over the union of the positive box and the triangular comparison boxes is attained at extreme rows: use separate affine linearity in each row, and maximize either sign. Extreme positive rows have entries 0 or c_i. Extreme comparison rows have -1 at the target, entries 0 or c_i before it, and zero afterwards. We may include comparison rows with fewer than two summands in this upper bound. Distinct nonzero rows suffice for nonsingular matrices. Enumerate all (n-1)-subsets of these extreme rows, compute the last-row cofactor vector a, and maximize the absolute dot product over the last row box by the formula

    max over signs eps=+1,-1 of
       max( sum_i max(0,eps*a_i*c_i),
            max_j [sum_{i<j} max(0,eps*a_i*c_i) - eps*a_j] ).

For each unordered positive capacity partition, enumerate every distinct order. Increasing capacities can only enlarge the row boxes, so bounds at total C also cover smaller totals. The [exact C++17 checker](../sims/surplus_two_triangular55.cpp) produces these maxima:

| Total capacity C | n=3 | n=4 | n=5 |
|---:|---:|---:|---:|
| 9 | 63 | 102 | 168 |
| 10 | 84 | 153 | not needed |
| 11 | 112 | 216 | not needed |

For n=5,C=9, the five partitions (1,1,1,1,5), (1,1,1,2,4), (1,1,1,3,3), (1,1,2,2,3), (1,2,2,2,2) give maxima 80,120,135,156,168, respectively.

At Q=13, O is odd and >=3, so B<=5 and C<=10; n<=4 is impossible. At Q=14, if O=0 then C<=11 and the even-RHS determinant threshold 313 excludes n<=4. Otherwise O is even and >=4 (nonbipartite components have >=3 vertices), giving C<=9, also excluded.

At Q=15, section 1 gives p=3 and d_i=1, with all effective weights <1/2. Since O>=3 odd, B<=6 and C<=9. For n<=5 only the exceptional capacity multiset (1,2,2,2,2) can have a large enough determinant. If C<9, padding a largest capacity to total 9 gives a nonexceptional partition, so this multiset can be taken exactly. The checker enumerates all actual integral rows of the two types with at least two summands. To reduce the search without losing any high-determinant matrix, fix one actual row of such a matrix and maximize the other n-1 rows over their boxes; by multilinearity some choice of extreme rows has determinant of absolute value >=157 with that fixed row. Therefore every actual row of any high-determinant basis belongs to the filtered set found from the cofactor enumeration. Enumerate all n-subsets of the filtered rows and retain |D|>=157. For every retained basis enumerate RHS=0 for comparisons, RHS=1 for positive rows of size >=2, and additionally RHS=2 for size >=3. Solve exactly by Cramer's rule and keep only positive, nondecreasing coordinates <=1. Test all three-element subsets for effective variables (an overapproximation of the valid role assignments). None has total s in [1-16/2501,1).

The five orders of (1,2,2,2,2) yield respectively 0,0,6,13,130 high-determinant bases, and 0,0,24,52,504 RHS choices. All 149 bases and 580 choices pass the exclusion. The checker uses only bounded integer arithmetic, with matrix entries <=9, dimension <=5, and explicit cofactor formulas; even the crude permutation bound 5! 9^5 is safely within int64. Locally it compiles with -O3 -std=c++17 -Wall -Wextra -Werror and passes in under five seconds.

### 7.3. Exclude O>=7 at Q=15

If O>=7, then B<=4, C<=7. At least one unbalanced component is necessary by section 6, so there are at most three balanced components, i.e. n<=6. It remains n=6 and C<=7. Then the product of capacities is at most 2. Let k be the number of comparison rows in an independent active basis. We have k<=5, since a nonsingular homogeneous system alone cannot have a positive solution. Scale the columns by 1/c_i and expand each comparison row into its nonnegative part and its negative unit-vector term with coefficient -1/c_i. Each term choosing s unit vectors vanishes when their target columns repeat. Otherwise its absolute determinant is bounded by the maximum binary determinant D_(6-s), using the extremal-box argument on the remaining nonnegative matrix. The same checker independently verifies D_0,...,D_6=1,1,1,2,3,5,9 (binary exterior-product enumeration for sizes 2..6). For k<=4 the resulting bound is

    |D| <= 2*(9+4*5+6*3+4*2+1)=112.

For k=5 with a repeated target, the number of nonvanishing choices of each size is at most the coefficients of (1+2x)(1+x)^3, namely 1,5,9,7,2. Indeed the generating polynomial is the product over target columns of (1+m_j x), and splitting multiplicities increases its coefficients; the maximal repeated case has multiplicities 2,1,1,1. Thus |D|<=2*(9+5*5+9*3+7*2+2)=154. Finally if the five targets are distinct, they must be exactly columns 2..6 (the first cannot have earlier positive summands). Each variable is an integral nonnegative combination of earlier ones, hence a multiple of y_1. Successively eliminating the five unit target pivots leaves a one-variable coefficient in the last positive row bounded by

    c_1 product_{j=2}^6 (1+c_j) <= 64.

All three bounds are below 157, contradiction. This proves Theorem 4. No full Q15 or 18-class exclusion is yet claimed.


## 8. Comparison-stock elimination: five odd vertices

**Theorem 5 (conditional on the same narrow cover interval).** At Q=15, O=5, the six-free-variable case is impossible. In the remaining seven-free-variable case every independent active basis has either (k,t)=(4,2),(4,3),(5,2), or (6,2), where k is the number of comparison rows and t the number of distinct targets. In particular any basis with at least three distinct comparison targets and at least five comparison rows is excluded.

### 8.1. Exact stock and primitive determinant bound

Here B=5,E=3 and the total capacity is C=8. Since at least one unbalanced component is necessary and n>=6 by Theorem 4, n is 6 or 7. At n=6 the capacity multiset is (1,1,1,1,1,3) or (1,1,1,1,2,2). At n=7 there is exactly one unbalanced component (side sizes 2 and 1), four balanced components each of side sizes 1 and 1, and two isolates. Thus the sole capacity-two variable is effective, the other two effective variables are isolates, and those isolates cannot be comparison targets.

Choose one comparison equation for each of the t distinct targets in an independent active basis. Orient and order as in section 7. Each target is a sum of at least two strictly smaller positive vertex weights, so these t equations can be eliminated by unit pivots in increasing order. In the m=n-t free root coordinates, each variable is represented by a nonnegative integral linear form v. Initialize the **stock** with c_i copies of each free-root unit form. For each target in increasing order, choose the sum of any subset of at least two existing stock occurrences and append c_j copies of that form. Allowing all free roots from the start, even when some are heavier than the target, only overapproximates. Enumerate all root capacity multisets and all distinct ordered target capacity lists; root coordinates may be permuted. The total stock contains exactly eight occurrences. Each residual positive row is a stock subset sum with RHS 1 when the subset has size >=2 and RHS 2 when size >=3. Each of the h=k-t residual homogeneous equations is a source subset sum minus its target form. Its sources cannot include the target, nor any form coordinatewise >= the target (strictly positive roots and at least two summands); only nonzero forms with mixed signs can occur in an independent basis. Primitive normalization by gcd and sign preserves its kernel.

If H is the independent h-row homogeneous submatrix and g the gcd of all its maximal minors (g=1 for h=0), every Cramer numerator and determinant of the full reduced system is divisible by g, by Laplace expansion on H (for Cramer numerators expand on those same rows, whose inserted RHS entries are zero). Thus the relevant denominator divides the absolute determinant divided by g. For P=n-k=m-h positive rows, Cauchy-Binet bounds that quotient by

    D_P sum_{I subset of stock, |I|=P} |det([H; stock_I])|/g.

Here D_P is the maximal binary P-square determinant, D_1=D_2=1 and D_3=2. The positive-row selection matrix is binary, and repeated stock forms remain separate occurrences. Instead of storing H one may store its primitive exterior product (all maximal minors divided by g), which determines both the row space and all normalized determinants. For P=1, use the primitive positive integer kernel ray r given by signed cofactors; then the denominator divides the dot product of the selected stock sum with r, at most the total stock mass on r. Any normalized denominator <157 excludes the narrow interval.

For h=2,m=4 a further sound filter discards a row space unless its kernel contains a strictly positive vector. The cone of nonnegative kernel vectors is generated by its extreme rays: intersect with the sum-one simplex and use its vertices. Each extreme ray has minimally dependent column support, of size at most h+1; otherwise there is a nonzero support-preserving direction within that simplex. Its independent columns can be extended to rank h among h+1 columns, so its ray occurs among the signed cofactor vectors on the (h+1)-subsets. Thus a strictly positive kernel vector requires the union of supports of the nonnegative signed cofactor vectors to contain every coordinate.

### 8.2. Six variables, all cases

For general k,t, let m_j be the multiplicities of negative targets. The determinant expansion in section 7.3 gives the bound

    product(c_i) * sum_s D_(n-s) [x^s] product_j (1+(m_j/c_j)x).

For k<=3 the bound is at most 140. For k=4,5 and t=1 it is at most 136. For t=2 and capacity product 3 it is at most 156; for capacity product 4 it is at most 152 if either target has capacity 2 (check the positive integer partitions of k into two parts). The exceptional t=2 configuration therefore has both target caps 1 and root caps (1,1,2,2). For k=t=5 there is one free root, whose total stock coefficient is at most c_root product_(targets)(1+c_j)<=96.

The remaining cases are exhausted by the [comparison-stock checker](../sims/surplus_two_stock55.cpp). All of the following maxima are normalized determinant upper bounds (or primitive ray total masses when P=1):

| n | capacities | t | profiles | k=4 | k=5 |
|---:|---|---:|---:|---:|---:|
| 6 | 1,1,1,1,1,3 | 4 | 47728 | 117 | 105 |
| 6 | 1,1,1,1,2,2 | 4 | 155273 | 156 | 126 |
| 6 | 1,1,1,1,1,3 | 3 | 19587 | 111 | 87 |
| 6 | 1,1,1,1,2,2 | 3 | 48717 | 148 | 114 |
| 6 | 1,1,1,1,2,2; targets 1,1 | 2 | 1873 | <=140 | 84 |

The replay uses primitive exterior products in the last line, which can only improve the displayed bound. Each is <157, proving the six-variable exclusion.

### 8.3. Seven variables

Here product(c)=2. The elementary Hadamard bound D_7<=32 and D_6=9 imply k<=3 gives determinant <=2(32+3*9+3*5+3)=154. For t=1,k<=5 the expansion gives <=154. For t=1,k=6, the six comparison rows have the same target z. Their source rows A in the six root variables obey Ar=z*1. Positivity implies 1 lies in the column space of A; independence of the six comparisons then implies A invertible. Every root occurs and has value strictly below z, since it is a summand of a comparison with at least two positive terms. Cramer scaling gives a positive integral ray with z=|det A|<=18 (binary determinant bound and root capacity product <=2), hence total stock mass <=8*18=144. Also t<=5 because the two isolate effective variables cannot be targets.

For t=5 the roots are the two isolates. Exact stock enumeration gives 243592 profiles, maximum determinant bound 155 (k=5), maximum primitive ray mass 121 (k=6).

For t=4 the free root dimension is three. The crude Cauchy-Binet bound for k=4 may exceed 156. Instead maximize the absolute determinant over the positive-row zonotope Z=sum_i [0,c_i]v_i; every positive row belongs to Z. A determinant is multilinear, so all rows can be taken at vertices. For a fixed two rows the last-row support maximum is max(sum_i c_i max(0,w.v_i),sum_i c_i max(0,-w.v_i)), where w is their cross product. Enumerate the vertices by the chambers of the central arrangement of planes v_i perpendicular. The arrangement is essential because it contains the three root unit vectors. Every full-dimensional chamber is a pointed polyhedral cone, with an extreme ray along an intersection of two independent planes, w=+/- cross(v_i,v_j). In its transverse plane, the chamber sector is bounded by a ray u=+/- cross(w,v_l), where w.v_l=0. Perturb that boundary in either direction by v_l. The lexicographic signs of (w.v, u.v, +/-v_l.v) give the chamber sign pattern, hence the vertex sum of c_i v_i over positive signs. The three vectors span three-space, so no nonzero stock form has all three signs zero. All choices of signs and independent intersections are enumerated. The exact support bound for every k=4 profile is <157.

For k=6 with t=4 the primitive ray mass is at most 150. For k=5 with t=4, the normalized determinant bound may be >=157; enumerate every pair of actual positive stock subset-sum rows and all allowed RHS values (respecting subset sizes). Compute root numerators by cross products with the primitive homogeneous row and retain only positive roots with every variable <=1. Test the effective objective equal to the sum of the capacity-two form and two distinct root unit forms representing isolates. When the capacity-two form is a root, all three roots are effective; otherwise allow every pair of roots as isolates. None has objective in [2485/2501,1). This checks all potentially high-denominator systems, not just extrema of the row zonotope.

For t=3 and k=6, the primitive ray mass bound is <=131. For k=5, use the primitive rank-two exterior product and two positive rows. The only normalized determinant bound >=157 occurs when capacity two is a root: 2850 such primitive row spaces over all profiles, bound at most 184. Enumerate the two actual positive rows as above and use their cross contractions with the primitive exterior product to obtain exact Cramer numerators. The four root-capacity-two shards have 392,356,304,388 high-determinant RHS choices, totaling 1440. Each positive feasible root vector and each possible pair of isolate roots (distinct from the capacity-two root) is tested; none has objective in the forbidden window. When capacity two is a target the bounds are 148,142,135 according to target position. This excludes every t=3 case with k>=5.

All enumerations use integers and finite stock subset sums, not approximate LP feasibility. For reproducibility run the C++17 checker with arguments t, minimum k, maximum k, and the capacity multiset. The full n=6 rows of the table and n=7 t=5, t=3 and t=4 have separate replay commands in the push-only CI workflow. Environment STOCK_CASE chooses whether the unique capacity two is a root (0) or the indicated target position (1-based), and STOCK_SHARDS/STOCK_SHARD partition the deterministic profile stream by its index modulo the shard count. The six-variable replay and all t=3 high-denominator RHS checks passed locally; the t=4 exclusion was also established using the separate local specialized stock and zonotope routines, with the consolidated replay underway. No complete O=5 exclusion is claimed: (k,t)=(4,2),(4,3),(5,2),(6,2) remain. Independent review is pending.

## Remaining work

All remaining surplus-two cases have at least three effective variables and satisfy Theorem 4's free-dimension and odd-component restrictions. At Q=13 they must have a tight all-effective triple; at Q=14 a tight effective triple with repeated larger-side vertices is necessary; at Q=15 exactly three multiplicity-one effective variables remain, at least one from an unbalanced component, at least three balanced components, and total odd-component size 3 or 5; when O=5 Theorem 5 forces seven free variables and (k,t) in {(4,2),(4,3),(5,2),(6,2)}; section 5 forces a short row. The three-variable projected system cannot be bounded merely by copying the two-variable interval argument: for unrestricted nonnegative integral rows, e.g. (0,1,11),(1,4,0),(4,0,1) with RHS 1, the positive covering optimum has sum 88/177, within the required window for sigma*=1/2. Additional structural restrictions from actual comparison trees and repeated vertices are essential. Neither this note nor the preceding Q=12 exclusion resolves the full 18-class or unrestricted density problem. Independent review of the analytic proofs and exact arithmetic remains pending.
