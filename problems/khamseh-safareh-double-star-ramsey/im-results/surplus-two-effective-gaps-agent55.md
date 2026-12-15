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

**Theorem 1.** For Q=13,14,15 there must be at least two effective variables. If there are exactly two effective variables and both are at most 1/2, there is no such counterexample. In particular at Q=15 all effective weights are less than 1/2, so the only surviving multiplicities are (1,1,1).

**Theorem 2.** At Q=14 there must be a tight three-element constraint all of whose vertices belong to larger sides of unbalanced components or to isolates. Such a triple necessarily contains at least two vertices from the same unbalanced larger side. In particular the entire balanced-component-plus-isolates case at Q=14 is excluded.

Both assertions use only the active covering system, not an enumeration of colored graphs.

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

Since there are finitely many projected inequalities, pairwise ordered lower/upper endpoints give a common alpha. Its lifted cost is Q/2+sigma_0=8-1/250<8-8/2501. This proves Theorem 1.

## 4. Q=14: exclusion without an effective triple

Here E=4, sigma_*=1. Define u to be 1/4 on larger sides of unbalanced components and isolates (call these effective vertices), 3/4 on smaller sides of unbalanced components, and 1/2 on all balanced/odd components. This covers all active pair rows. If no active triple is entirely effective, every active nonpair row is also covered. Its cost is 8. The active rows tight at u are precisely:
- pair rows;
- triples with one balanced/odd vertex and two effective vertices;
- four-element rows entirely effective.

All other active rows have mass at least 5/4. Preserve all pair equations, fix odd vertices at 1/2, and use balanced variables z in [0,1] with their complements. For each balanced component, the tight triples give constraints z+A>=1 and 1-z+B>=1, where A,B are sums of two effective vertex weights (with multiplicities when the same variable occurs twice). Eliminating z is exact: require A+B>=1 for every opposite-orientation pair of triples, because the bounds max(0,1-A) and min(1,B) then overlap. For odd vertices the triple constraint is A>=1/2, equivalent to 2A>=1. Four-element effective rows give their original sums >=1. Thus the projected constraints are nonnegative integral rows of sum exactly 4, with RHS 1.

The actual optimum has effective cost <1 and satisfies all projected rows. Minimize sum d_i e_i over e>=0 subject to these rows. There is a vertex optimum, and clipping e_i to 1 never violates any constraint (coefficients integral). If all effective coordinates at a vertex optimum were positive, a nonsingular set of active rows would uniquely determine e_i=1/4 for every i, since every row has sum 4. This contradicts cost <1. Hence at most three coordinates are positive, with their objective multiplicities summing to at most 3. After deleting the zero coordinates, the remaining nonsingular active matrix has nonnegative integer rows of sum <=4 and RHS 1. For size at most 2 its determinant is <=16. For size 3, either all rows consist of a single 4 (then e_i=1/4 and cost <=3/4), or at least one row has Euclidean norm <=sqrt(10), giving determinant <=16 sqrt(10)<51. Cramer's rule gives an optimum cost <=1-1/50 in all cases. Lift the optimum with balanced variables chosen by the interval elimination, and use the exact pair equations for unbalanced components. All weights are nonnegative (effective weights <=1 since their objective cost is <1 and multiplicities >=1).

The resulting vector y has cost <=8-1/50 and covers the u-tight rows. The mixture (4u+y)/5 covers every active row (others have u-mass >=5/4) and has cost <=8-1/250. Contradiction.

Finally, if an effective triple is tight at the original optimum, its coefficient vector a satisfies sum a_i=3 and a.e=1>sum d_i e_i. Thus some a_i>d_i>=1. This is possible only when the triple contains repeated vertices from the larger side of an unbalanced component; isolated vertices cannot be repeated. This proves Theorem 2.

## Remaining work

At Q=15 there must be exactly three effective variables each of multiplicity one. At Q=14 a tight effective triple with repeated larger-side vertices is necessary; the one/two-variable restrictions above also apply. At Q=13 at least two effective variables are needed, and if exactly two, one must exceed 1/2. Neither this note nor the preceding Q=12 exclusion resolves the full 18-class or unrestricted density problem. The exact finite endpoint arithmetic and analytic lifts are separate from the inherited A114 bound; independent review and priority assessment remain pending.
