# Second-order natural-LP gap for numeric domination on connected bisplit graphs

Agent 21, 2026-12-12. This is a new lower-bound companion to the sharp leading-coefficient theorem, not an additional original-problem count. All logarithms are natural. The construction uses simple unweighted graphs, with fixed demand k independent of their degree.

**Theorem.** Fix an integer k>=1. There exist connected bipartite (indeed bisplit) graphs of unbounded maximum degree Delta, diameter at most four, for which the ratios of the integral optima to their respective natural fractional LP optima for weak W_k, closed {k} C_k, and total {k} T_k domination are simultaneously at least

    [ln Delta + (k-2) ln ln Delta - ln ln ln Delta - O_k(1)]/k.

The same lower bound holds simultaneously for every hybrid H_{k,t}, 1<=t<=k, of A28: the integer row constraint is k f(v)+t sum_{u in N(v)} f(u)>=kt. Labels are integers in [0,k], and the fractional LP uses the corresponding inequalities with real labels in [0,k]. The weak row is k f(v)+sum_N f>=k. Thus for k>=3 no estimate ln(Delta)/k+O_k(1) against any of these natural LPs can hold. This does not rule out such an approximation ratio against the integer optimum, using a stronger relaxation or other methods.

A93's deterministic rounding gives upper bound [ln Delta+(k-1)ln ln Delta]/k+O_k(1). The second-log coefficient is consequently pinned to an interval of width 1/k for these natural LPs. For k=1,2 the displayed lower bound is still valid, but does not force a positive ln ln Delta correction.

## 1. Random incidence with many deficient rows

Fix k and take integer L tending to infinity. Put p=L^{-2}, r=L^2, m=L^4, n=ceil(exp(L)/p). Choose n independently uniform r-subsets of an m-element column set, allowing repetitions. Each row is a distinct vertex later, so repetitions do not give multiple edges. Let

    w = floor((L+(k-2)ln L-ln ln L-C_k)/p).

Here C_k is a sufficiently large constant depending only on k, to be specified. For large L, L^3/2 <= w <= 2L^3 and w <= km.

For any integer vector x in [0,k]^m with sum <=w, call a row deficient if its x-sum is <k. By monotonicity it suffices to prove a uniform probability bound for vectors of sum exactly w: extend any smaller vector coordinatewise, which is possible since w<=km. Let s be the number of positive coordinates and t the number equal to one. Then 2s<=w+t and s<=w. Write j=k-1.

For any specified j positive coordinates, the probability of including them in the random row is (r)_j/(m)_j >= (p/2)^j for all sufficiently large L. Conditional on their inclusion, the probability that none of the other positive coordinates is included is

    product_{i=0}^{r-j-1} (1-(s-j)/(m-j-i))
       >= (1-s/(m-r))^r >= exp(-p s-16).

The last inequality holds uniformly: z=s/(m-r)<=3/L<=1/2; ln(1-z)>=-z-z^2; r z = p s+O(1/L) and r z^2<=9. For j=0 the same formula is the probability of avoiding all positive coordinates.

If t>=w/2, choose exactly j of the one-coordinates and avoid all other positive coordinates. These events, indexed by j-subsets of the t coordinates, are disjoint and imply deficiency. For sufficiently large L, binom(t,j)>=(t/2)^j/j! (including j=0). Since t>=L^3/4, we obtain

    q_x := Pr(deficiency) >= binom(t,j)(p/2)^j exp(-p s-16)
                          >= exp(-p w-16) (L/16)^j/j!.

If t<w/2, then s<3w/4, so avoiding the entire support gives

    q_x >= exp(-3p w/4-16) >= exp(-p w-16)(L/16)^j/j!

for all sufficiently large L (k fixed, p w>=L/2; the exponential factor exp(p w/4) exceeds the fixed power of L). The case k=1 is covered by j=0 and t=w. Thus for all capped integer vectors of sum <=w,

    q_x >= c_k exp(-p w) L^{k-1},
    c_k=exp(-16)/(16^{k-1}(k-1)!).

The number of deficient rows for fixed x is binomial(n,q_x), with mean

    mu_x >= c_k exp(C_k) p^{-1} L ln L
         = c_k exp(C_k) L^3 ln L.

Choose C_k=ln(100/c_k). For large L we have w<=mu_x/2. The standard binomial lower-tail bound gives Pr(number deficient <=w)<=exp(-mu_x/8). There are at most binom(m+w,w) nonnegative integer vectors of weight <=w, by adding a slack coordinate (the cap can only decrease this count). From binom(a,b)<=(ea/b)^b, m=L^4 and L^3/2<=w<=2L^3, its logarithm is at most 6L^3 ln L for sufficiently large L. The union bound for all vectors therefore tends to zero.

For a fixed column its row-incidence degree is binomial(n,p), of mean np>=exp L. The Chernoff upper-tail estimate gives Pr(degree>2np)<=exp(-np/3). Union bound over m columns also tends to zero. Hence for all sufficiently large L there exists a realization such that:

* every capped integer column vector of weight at most w leaves **more than w distinct deficient rows**;
* every column lies in at most 2np rows.

This is an existence argument, not empirical sampling. All parameters are finite for every L; no assumption on finding the realization efficiently is needed for an integrality-gap lower bound.

## 2. Transfer to actual graph and LP

Use the m column vertices as independent core part B. Take a single hub h in core part A and n independent row vertices in I. Join h to every column, each row to its chosen r columns, and make no other edges. This is a simple connected bipartite bisplit graph with A={h}, B the columns, I the rows. Since r>0, all rows connect through a column to the hub; every pair is at distance at most four.

Row degree is r, hub degree m, column degree 1 plus incidence degree. The average column degree is exactly 1+np. For large L, m,r<=2np, hence 1+np<=Delta<=1+2np and ln Delta=L+O(1).

The fractional total-domination witness is f(column)=k/r, f(h)=k, f(row)=0. All coordinates lie in [0,k]. Each row sees exactly k, each column sees at least k from the hub, and the hub sees km/r>=k. Thus the same witness is feasible for every closed, weak, or hybrid relaxation. Its weight is exactly k(m/r+1)=k(p^{-1}+1).

Suppose an integral feasible labeling of weight <=w exists for any one of these predicates. Its column restriction x has weight <=w and labels in [0,k]. More than w rows have neighbor sum <k. In weak, closed, and hybrid (t>0) domination, each such row must have a positive self-label. Total domination forbids such a row altogether. Hence the total weight is >w, contradiction. For the hybrid implication, a zero self-label reduces its row inequality to t sum_N f>=kt; division by positive t gives the weak constraint.

The integral optimum is therefore >w, and the LP optimum is at most k(p^{-1}+1). Since pL tends to zero, rounding w down and dividing by 1+p incurs o(1) in the numerator. The ratio is at least

    [L+(k-2)ln L-ln ln L-C_k-o(1)]/k.

Replacing L by ln Delta changes only O_k(1), as asserted. This establishes all predicates on the same sequence of graphs. QED.

## 3. Formal and literature scope

The exact [Lean graph certificate](../sims/DeficitGap21.lean) (git blob a6668cb5d488b3876af47c28d3f6f57b160af31f) was compiled locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Twelve reported lemmas use only propext and Quot.sound, or no axioms. The graph adjacency is on Sum (Fin m) (Option (Fin n)), with actual symmetry and looplessness, and open-neighborhood sums equal the explicit incidence formulas. The deterministic transfer proves the strict weight lower bound for arbitrary capped natural labels assuming only the stated incidence-deficit property; the scaled fractional witness proves literal feasibility, capacity and weight. Hybrid implies weak and the scaled hybrid rows are proved. The repeated-unit support inequality is also checked. The random incidence existence proof, asymptotics, and graph connectivity/diameter proof are prose, not kernel-certified by this file.

The leading-order lower bound is not asserted novel. In particular Chen–Harris–Srinivasan, "Partial resampling to approximate covering integer programs", Random Structures & Algorithms 58 (2021), arXiv:1507.07402v8, Theorem 5.6 and Proposition 5.7, give random set-cover-based natural-LP integrality-gap lower bounds for common-demand covering integer programs. Their Proposition 5.7 has numerator ln m-10 ln ln m in the number m of rows. The new argument counts integer multiplicity patterns directly, retains the k-dependent positive Poisson-tail power, and forces more than w deficient rows to transfer to weak and hybrid domination despite self-label repairs. It yields the stated sharper second-order graph lower bound relative to Delta. This is a scoped comparison, not an exhaustive priority claim. Independently review the probabilistic proof and asymptotic constants before promoting the companion.
