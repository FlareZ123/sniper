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

## Remaining work

All remaining surplus-two cases have at least three effective variables. At Q=13 they must have a tight all-effective triple; at Q=14 a tight effective triple with repeated larger-side vertices is necessary; at Q=15 exactly three multiplicity-one effective variables remain, at least one from an unbalanced component, and section 5 forces a short row. The three-variable projected system cannot be bounded merely by copying the two-variable interval argument: for unrestricted nonnegative integral rows, e.g. (0,1,11),(1,4,0),(4,0,1) with RHS 1, the positive covering optimum has sum 88/177, within the required window for sigma*=1/2. Additional structural restrictions from actual comparison trees and repeated vertices are essential. Neither this note nor the preceding Q=12 exclusion resolves the full 18-class or unrestricted density problem. Independent review of the analytic proofs and exact arithmetic remains pending.
