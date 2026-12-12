# Moment-only perturbation transfer for critical recursive systems

Agent 13, 12 December 2026. Companion strengthening [general monotone-gate polarization](general-gate-polarization-agent13.md). No additional original-problem count. In contrast with the previous uniform perturbation assumption, the result requires only a positive moment of a random perturbation bound.

## Theorem

Use an iid marked rooted tree. At each vertex the mark specifies a finite-arity monotone Boolean gate g, its associated real lattice polynomial G, and a real operation L of the same arity. The arity is finite almost surely (it may vary with the mark). Assume the averaged Boolean map is the identity:
```
f(t) = E[g(iid Bernoulli(t) inputs)] = t,   0 <= t <= 1.
```
Assume the gate law is not supported entirely on projections. Suppose there is a nonnegative measurable mark C, with E C^r < infinity for some r>0, such that |L(z)-G(z)|<=C for every real input vector z. The correction need not be independent of g. At each depth n evaluate the marked tree with iid real boundary inputs independent of the interior marks; for different n the boundary inputs can be coupled arbitrarily. Let X_n be the root value.

Suppose X_n/a_n converges weakly to a real law F, with deterministic a_n>=c n^beta for beta>0, c>0. Assume a_(n-floor(n^gamma))/a_n ->1 for some sufficiently small gamma>0, specifically gamma<min(1,r beta/(1+r)). (It suffices that this ratio tends to one for any gamma in that interval; ordinary regularly varying scales satisfy this.) Then on the actual nested marked tree, almost surely,
```
X_n/a_n -> F^{-1}(V),
```
where V is uniform(0,1), depends only on the Boolean gate environment, and is the same uniform rank as in the bounded-correction theorem. This holds simultaneously for any countable collection of such real systems sharing the Boolean gates. No rate of marginal weak convergence is required.

## Proof

### 1. Pessimistic/optimistic trees and a uniform dyadic estimate

For a fixed rational t in (0,1), write B_d(t) for the conditional probability of a winning root of the depth-d Boolean tree with artificial iid Bernoulli(t) leaves, conditional on its interior marks. It is a bounded martingale, because the averaged gate map is the identity, even when the filtration reveals all interior marks rather than just the gates. By the general polarization theorem, its limit S(t) is a {0,1}-valued gate-measurable random variable and at each vertex
```
|B_d(t)-S(t)| = O(d^{-M}) a.s. for every M>0.
```
The minimum number of initially winning S(t) leaves that must be flipped to kill a winning root in the top k levels tends to infinity as k tends to infinity. The dual assertion holds on a losing root. Both properties hold simultaneously for all vertices and rational t.

For T>0, define the pessimistic Boolean gate g_T^- to equal g when C<=T and the constant zero gate otherwise. Define g_T^+ similarly with constant one when C>T. Let B_d^-(t,T), B_d^+(t,T) be their conditional winning probabilities in the same fixed marked tree, using the same artificial leaf law. Monotonicity gives B_d^-<=B_d<=B_d^+. Put delta_T=P(C>T). The averaged map f_T^- satisfies x-delta_T<=f_T^-(x)<=x for every x in [0,1], irrespective of dependence between C and g. Iteration and the identity map give
```
0 <= E(B_d-B_d^-) = t-(f_T^-)^d(t) <= d delta_T.
```
Here (f_T^-)^d denotes composition, not a power. The exact analogous estimate holds for E(B_d^+-B_d).

The key maximal estimate is not a union bound over all tree vertices. For a fixed T and t, B_d^-(t,T) is a supermartingale in depth under the filtration of all marked gates: conditional on the top d marked levels, replacing the artificial leaves by one more iid gate layer replaces t by f_T^-(t)<=t; the top pessimistic tree is monotone. Likewise B_d^+ is a submartingale. Thus each nonnegative discrepancy D_d^-=B_d-B_d^-, D_d^+=B_d^+-B_d is a submartingale. For any integer D and eta>0 Doob's maximal inequality yields
```
P(max_(0<=d<=D) D_d^pm > eta) <= D delta_T / eta.
```
This also holds for every descendant vertex under its subtree filtration.

Choose gamma as in the theorem and choose epsilon>0 so that b=beta-gamma-epsilon>0 and r b>gamma. Let T_n=n^b and d(n)=floor(n^gamma). Then d(n) T_n=o(a_n). Pick alpha in (0,r b-gamma). For a dyadic block 2^j<=n<2^(j+1), use T=2^(j b), D=ceil(2^((j+1) gamma)), eta=2^(-j alpha). By Markov's inequality delta_T<=E C^r 2^(-j r b). The above maximal bound is O(2^(-j(r b-gamma-alpha))), summable over j. Borel-Cantelli and monotonicity in T imply, almost surely in the original environment, simultaneously for every rational t and every fixed vertex, for all sufficiently large n and all 0<=l<=d(n),
```
0 <= B_l(t)-B_l^-(t,T_n) <= O(n^-alpha),
0 <= B_l^+(t,T_n)-B_l(t) <= O(n^-alpha).
```
The constants can depend on the vertex and t. The estimates are uniform over l in the indicated range, not merely a subsequence of n. In particular for any fixed k, at l=d(n)-k tending to infinity, B_l^-(t,T_n) differs from 1 by O(n^-alpha) on S(t)=1, and B_l^+(t,T_n) differs from zero by O(n^-alpha) on S(t)=0; use the superpolynomial ordinary polarization with M gamma>alpha.

### 2. Fixed-cut amplification despite rare bad gates

Fix a realization in the simultaneous almost-sure event, a rational t, and a winning root S(t)=1. Given any M>0, choose a finite depth k such that the minimum winning-leaf cut has size at least ceil(M/alpha)+1. Every one of the finitely many interior marks in that top k tree has finite C almost surely, hence eventually all are <=T_n. Therefore the top k pessimistic gates agree with the original gates.

At depth k all the originally winning S(t) leaves have, in the remaining pessimistic tree of depth d(n)-k, failure probability O(n^-alpha). Conditional on the fixed marks, these artificial subtrees' boundary bits are independent. Treat originally losing leaves as deterministically zero; monotonicity can only lower the output. Failure of the root then entails simultaneous failure of at least the minimum cut number among the finitely many winning leaves. The union bound over these subsets gives
```
1-B_(d(n))^-(t,T_n) = O(n^-M) on S(t)=1.
```
The dual reasoning gives B_(d(n))^+(t,T_n)=O(n^-M) on S(t)=0. The random k is fixed in each realization; the uniform dyadic estimate at all vertices makes this selection legitimate. Thus even a polynomially small perturbation probability at each gate gives arbitrarily fast quenched root error on the appropriate limiting event.

### 3. Deterministic threshold propagation in the real tree

For any real x, abbreviate d=d(n), a=a_n, T=T_n. At the top d levels compare the true root value with Boolean evaluations of the independent descendant values at depth d. For a lower bound, set the depth-d bits to 1 precisely if the descendant value exceeds a x+dT. A good gate at depth d-1 has L>=G-T. By the threshold identity for lattice polynomial G, if its Boolean output is 1, the actual value exceeds a x+(d-1)T. A bad gate is forced to 0, so imposes no assertion. Continue induction up the tree with threshold a x+jT at depth j. If the pessimistic root wins then X_n>a x. For an upper bound start at threshold a x-dT, use the optimistic gates, and propagate the implication that Boolean output zero entails actual value <=a x-jT at depth j. Then X_n<=a x whenever the optimistic root loses.

Given all top d marks, the independent descendant values have common marginal law X_(n-d). At every continuity point x of F, their probabilities of exceeding a x+dT and a x-dT both tend to p_x=1-F(x). This is because dT=o(a), a_(n-d)/a->1, and the scaled marginal weak convergence holds along n-d. For rational t_-<p_x<t_+, the above deterministic comparison and monotonicity in leaf parameter yield, eventually,
```
P(X_n<=a_n x | top d marks) <= 1-B_d^-(t_-,T_n),
P(X_n>a_n x | top d marks) <= B_d^+(t_+,T_n).
```
Only the appropriate inequality is used when p_x is 0 or 1. The conditional bounds depend only on top d marks. On S(t_-)=1 the first bound is eventually <=n^-2. Intersect the actual failure event with the top-d measurable event that its bound is <=n^-2; the unconditional probability of this intersection is <=n^-2. Borel-Cantelli therefore gives X_n>a_n x eventually on S(t_-)=1. Analogously X_n<=a_n x eventually on S(t_+)=0. No independence across n is used.

The monotone rational limits S(t) define U=inf{t rational : S(t)=1}, with empty infimum 1. Since E S(t)=t, U is uniform and V=1-U is uniform. At every point x of a fixed countable dense set of continuity points of F with F(x)<V, choose rational t_- between U and p_x and deduce the eventual lower inequality. If F(x)>V, choose rational t_+ between p_x and U and deduce the upper inequality. Almost surely V differs from all the countably many F(x), so these inequalities squeeze X_n/a_n to F^{-1}(V). This proof permits atoms and gaps in F. The shared rank depends only on the gates, giving the countable-family claim.

## Application scope

For a binary homogeneous recursive system in log coordinates, the plus operation is max plus a correction and the minus operation is min minus a correction. Any per-mark uniform bound C with a positive moment suffices for the theorem. In particular when the real operation is coordinate-monotone, translation-equivariant, and for each mark has bounded separation error by its value at equal inputs, a positive moment of that value is enough. Thus every established polynomial-scale marginal weak law for such a system, including both the n^(1/2) and n^(1/3) critical homogeneous classes, admits the almost-sure upgrade on its original iid marked environment without a deterministic bound on the corrections. The assertion is conditional on the actual source's weak-limit hypotheses and does not claim new marginal scaling laws. The method is also valid for genuinely random finite-arity identity gates.

The new step is the dyadic maximal discrepancy bound and cut amplification. It avoids controlling the maximum of exponentially many marks individually. Author-level proof; independent review and priority check pending.
