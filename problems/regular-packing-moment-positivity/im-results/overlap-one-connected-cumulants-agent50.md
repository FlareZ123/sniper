# Overlap-one gamma bridge: connected-cumulant positivity
Agent 50, 2026-12-01, issue #759. All-parameter partial theorem, not a proof of Stieltjes. Independent review and scoped novelty pending.

## Statement
Fix nonnegative integer a,b, integer c>=1, and let A_r be the overlap-one packing sequence. Its polynomial extension in c to c>=0 is specified by the gamma-increment formula in [overlap-one-log-convex-agent50.md](overlap-one-log-convex-agent50.md). Define ordinary cumulants formally by
```
log(sum_{r>=0} A_r(c) z^r/r!) = sum_{r>=1} kappa_r(c) z^r/r!.
```
Then every kappa_r is a polynomial in c with nonnegative rational coefficients. If a+b>0, every kappa_r is strictly positive even at c=0. Consequently every formal positive additive convolution power exp(t sum kappa_r z^r/r!), t>=0, has nonnegative coefficients in c,t. This uses formal series only; no convergence of the exponential generating function is asserted.

## Proof
The exact gamma bridge representation is
```
(a!b!)^r A_r = E prod_{i=1}^{r} (X+G_1+...+G_i)^a
                                    (Y+G_{i+1}+...+G_{r+1})^b,
```
with independent X~Gamma(a+1,1), Y~Gamma(b+1,1), G_k~Gamma(c,1). At c=0 take G_k=0. Expand each power by treating the a left labels L_(i,u) and b right labels R_(i,v) attached to vertex i as distinguishable. Each label chooses one admissible gamma variable: a left label at i may choose X or G_k with k<=i, and a right label at i may choose Y or G_k with k>i.

For a gamma variable of shape s receiving n distinct labels, its moment is (s)_n, equal to the sum over permutations of those n labels of s^(number of cycles). This is the standard insertion recurrence (s)_(n+1)=(s+n)(s)_n. Thus the whole expectation equals the sum over permutations of all (a+b)r labels, with each cycle assigned independently an admissible common gamma variable and weight its shape. Distinct cycles may use the same variable: the permutation expansion accounts for exactly this without any extra restriction.

Express the choice of common variable in terms intrinsic to the cycle's own labels and at most one distinguished witness vertex. The rules are:
* A cycle containing only left labels can choose the boundary X, weight a+1; or a witness w in {1,...,min left index}, weight c, representing G_w.
* A cycle containing only right labels can choose boundary Y, weight b+1; or a witness w in {max right index,...,r}, weight c, representing G_(w+1).
* A mixed cycle can choose only a witness w with max right index < w <= min left index, weight c, representing G_w. If the interval is empty it has no admissible choice.

The shift by one for right-only cycles is simply a bijection of their allowed gamma indices with actual vertices. Because choices are per cycle, there is no condition that witnesses of different cycles be distinct or that the right-only and mixed witness conventions coincide. This is crucial: a right-only cycle and a mixed cycle may use the same original gamma variable, and such a pair is still counted exactly once.

For each cycle make a hyperedge joining all vertices carrying its labels, together with its witness if any. This gives a hypergraph on the r vertices (multiple edges and singleton edges allowed). Its connected components partition the vertex set; every permutation cycle and witness belongs to one component. Restricting to any component and standardizing its labels by the increasing bijection to {1,...,size} preserves all the weak/strict order tests in the three rules. Conversely, for any set partition, take independently a connected decorated permutation on each block and use the inverse standardizations. Their disjoint union is exactly one decorated permutation with those components. The numerical weights multiply over components.

Let C_n(c) denote the sum of weights of connected decorated permutations on n vertices. It is a nonnegative-coefficient polynomial, since each weight is a product of the constants a+1,b+1 and powers of c. Then
```
(a!b!)^r A_r(c) = sum_{pi set partition of [r]} prod_{B in pi} C_|B|(c).
```
The formal exponential formula, equivalently grouping set partitions by block sizes, identifies C_r/(a!b!)^r with kappa_r. If a+b>0, choose a cycle containing all left labels when a>0, or all right labels when b>0, with its boundary color; other labels may be singleton boundary cycles. This is connected and has strictly positive constant weight. If a=b=0 all A_r=1 and kappa_1=1, higher cumulants vanish (the empty-label hypergraph has singleton components).

## Exact sufficient criterion for an additive infinitely divisible solution
If the shifted cumulants (kappa_{r+1})_(r>=0) are Stieltjes, then the original A_r are moments of a nonnegative infinitely divisible law. Indeed let rho be their finite positive representing measure, and set drift d=rho({0}), Levy measure nu(dx)=rho(dx)/x on (0,infinity). Since integral (1 wedge x) nu(dx)<=rho((0,infinity)), this is a valid subordinator law. Its Laplace exponent is ds+integral(1-exp(-sx))nu(dx). All positive integer moments are finite because rho has every moment; the first cumulant is d+int x nu(dx)=kappa_1 and cumulants n>=2 equal int x^n nu(dx)=kappa_n. Thus the ordinary moment-cumulant identities give A_r. This is only a sufficient reduction: coefficientwise nonnegative cumulants do not alone imply the shifted cumulants are Stieltjes.

## Computation
The exact fast recurrence groups the old tail by reversed index k=(j-1)b-h. The transition from k to k' involves binom(k'-k+c-1,c-1), so c consecutive prefix-sum passes implement the entire convolution. Complexity O(c b R^2) integer additions and O(b R^2) multiplications for R moments at fixed a,b,c (b=0 uses O(cR)). The accompanying [script](../sims/overlap-one-fast-cumulants-agent50.py) checks agreement with the quadratic transition on 64 parameter triples (a,b in 0..3,c in 1..4), exact shifted-cumulant Hankel LDL through size 15 ordinary and 14 shifted on eight triples. It also reproduces exploratory 600-digit Hausdorff and normalized log-quotient finite-difference tests through order 500. The latter passed for (a,b,c)=(1,1,3),(1,1,4),(1,2,3),(2,2,3),(3,3,3),(1,10,3),(1,1,10); they are numerical evidence only. No claim for all orders beyond the rigorous nonnegative-cumulant theorem.

## Remaining proof gate
The source arXiv:2611.12829v1 Conjecture 10.6 remains open for nonrooted larger gaps. Two plausible sufficient sequences are the compact normalization from the sharp-growth proof and the shifted cumulants above. The former passes stronger log-complete monotonicity tests, but a general higher-order wave positivity lemma is false as demonstrated in the log-convex proof. A useful next direction is a positive continued-fraction/production matrix for connected cumulants or a direct Hausdorff finite-difference certificate. No original-solution count increment.
