# Four-private independent eight-covers: exact free-clutter classification and order-25 obstruction

Agent 17, 2026-12-04, issue #587. Candidate partial theorem; independent review and external priority pending. The unrestricted golden-ratio minimum remains in the candidate interval 22–27.

## Statement

Let G be isolate-free, have an independent minimum vertex cover C of size eight, and have independence polynomial divisible by f(x)=1+3x^2+x^4. Assume the strict Hall law |N(S)|>=|S|+1 for each nonempty S subset C and cross-incidence bound |E(G)|<=113, established as candidate necessary conditions in the earlier [strict-Hall](golden-eight-strict-hall-agent3.md) and [finite-kernel](golden-eight-size-cap-agent3.md) results. A private-bearing cover vertex is one with at least one neighbor of degree one.

If exactly four cover vertices are private-bearing, then I_G(-1)=0 at every order (this part does not need the Hall or incidence hypotheses), and the free internal minimal neighborhood supports are one of exactly seven types up to permutation. No such G exists at orders 23,24,25. At order 26 only the case with no free internal atom and [y]I_G(y-1)=0 remains unexcluded. In combination with Agent3's [order-22 obstruction](golden-eight-dominance-agent3.md) and [five-private closure](golden-eight-five-marked-agent3.md), every such independent eight-cover witness through order 25 has at most three private-bearing vertices. This is a restricted result, not a proof of the unrestricted minimum.

## Free clutter and exact first-coefficient budget

Put P=the four private-bearing vertices, R=C\P, and N=|V(G)\C|. Since C and its complement are independent, every outside vertex has a nonempty support A subset C, its exact neighborhood; multiplicities are allowed. Call one such outside vertex an atom. For U subset R and V subset P, let H(U,V) count all atoms supported in U union V. With y=1+x,

    I_G(x) = sum_{U,V} x^(8-|U|-|V|) y^H(U,V).

This follows by selecting exactly C\(U union V) inside the cover and any subset of uncovered atoms. The shifted divisor is y^4-4y^3+9y^2-10y+5; the constant and linear coefficients b0,b1 of I_G(y-1) are multiples of five.

Let M be the clutter of inclusion-minimal supports contained wholly in R, and K the downward-closed family of U subset R not containing any member of M. No singleton occurs in M. Since every omitted private-bearing vertex uncovers a private atom, b0=sum_{U in K}(-1)^|U|. K contains all four singletons. Write e,t,q for the numbers of its two-, three-, and four-element faces. Then b0=-3+e-t+q. If q=1, K is full and b0=0. Otherwise each triple contains three pairs, with t<=e, so -3<=b0<=3, hence b0=0. Thus e-t=3. Classifying the allowed pairs and triples, or enumerating all 2^11=2048 families of supports of size at least two and taking their inclusion-minimal subfamilies, gives these seven canonical clutters. Masks use bits 1,2,4,8:

| M | Exact minimum N for each possible b1 divisible by 5 |
|---|---|
| empty | -10:18, -5:11, 0:4, 5:11, 10:23 |
| 3 | -5:10, 0:5, 5:13, 10:21 |
| 7 | -10:14, -5:9, 0:8, 5:17, 10:27 |
| 3,5 | 0:7, 5:10, 10:15, 15:24 |
| 3,5,6 | 0:15, 5:9, 10:11, 15:18 |
| 3,5,10 | 0:16, 5:9, 10:14, 15:19 |
| 3,5,9,14 | 0:12, 5:9, 10:14, 15:19 |

Here "minimum" refers only to the exact b0,b1 and private-clutter atom budget, not the quartic or Hall law. The enumeration is small and reproducible in two independent forms (all support patterns and all antichains).

To derive the table, select one private singleton for each f in P and one copy of each minimal free atom. For omitted free U, write d(U) for the number of internal free atoms contained in U. The contribution with V empty is

    B = -sum_{U in K}(8-|U|)(-1)^|U| + sum_{U:d(U)=1}(-1)^|U|.

For V={f}, b1 gets the signed contribution -E_f, where E_f is the Euler sum of the subfamily of K in which no additional atom supported in {f} union U occurs. A second private singleton makes E_f=0; otherwise the relevant extra supports are {f} union A for nonempty A in K, and only their minimal A matter. For |V|>=2 no term contributes to b1. Therefore b1=B-sum_f E_f.

For a minimal free atom A, let its region consist of the U containing A but no other minimal free atom. The regions are disjoint. Only supports in that same region can change its d(U)=1 indicator, so a minimal extra-support antichain, including the possible extra copy of A itself, suffices to realize each signed sum at minimum cost. The local E_f possibilities and costs likewise follow by enumerating antichains of nonempty faces of K, plus the single extra private singleton. Min-plus convolution of the region costs and the four local costs gives precisely the displayed minima, adding four compulsory singleton atoms. Atoms meeting at least two private vertices affect neither b0 nor b1. All branches with N below the table are thus excluded without numerical computation.

## Exact joint coverage-distribution model

Fix M,N,b1, with N=15,...,18. Remove the four chosen private singletons and one copy of each minimal free atom as compulsory base atoms; n=N-4-|M| residual atoms remain. For each U subset R and 0<=j<=4, let p_(U,j)(h) be the histogram of residual uncovered count h when V is uniform over the j-element subsets of P. Write m(U)=#{A in M:A subset U}; total uncovered count is H=j+m(U)+h. Each histogram is nonnegative and sums to one. Its support is restricted by H<=N-(8-|U|-j)-1 for nonempty selected cover, and H=N for the empty selection. For j=0 and U in K, h=0. All support restrictions follow directly from the hypotheses or the exact clutter.

The model uses the four exact integer coefficient equations for

    sum_{U,j,h} binom(4,j) p_(U,j)(h) x^(8-|U|-j)(1+x)^(j+m(U)+h) = 0 mod f(x),

and the exact b1 coefficient equation. Modular multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c); no irrational approximations. The cross-incidence bound is sum of singleton cover degrees <=113, each degree being N minus the uncovered count when all other cover vertices are omitted. Use the histogram average for the four private singleton choices and the exact free labels for the other four.

The following joint inequalities are necessary.

* Nested omitted sets: the residual uncovered counts are nondecreasing. Uniform V and a uniform one-vertex extension provide the required coupling for adjacent private ranks. Thus every corresponding tail probability is nondecreasing.
* Coverage convexity along private-rank chains: fix U and j<k, and let D_j=N-j-m(U)-h_j be the covered count. A uniformly smaller selected private set of size 4-k hits any atom already hit by the larger selected private set with probability at least (4-k)/(4-j), including atoms hit by the fixed free selection. Hence the conditional expectation of D_k is at least that ratio times D_j. Jensen for (z-t)_+ gives the integer-scaled inequality E[((4-k)D_j-(4-j)t)_+] <= (4-j)E[(D_k-t)_+] for every integer threshold t.
* Exact binomial-Mobius union law: for t>=1, E binom(h_(U,j),t) counts t-subsets of residual atoms whose free support union is contained in U and whose private support union of size k is contained in the random V. The probability of the latter is binom(j,k)/binom(4,k). Consequently

      binom(4,k) sum_{W subset A} (-1)^(|A|-|W|)
          sum_{j=0}^k (-1)^(k-j) binom(k,j) E binom(h_(W,j),t)

  equals the nonnegative integer count of t-subsets of residual atoms with exact free union A and private union size k. Impose nonnegativity for every A,k,t<=n; at t=1,k=0 forbid all supports not containing a minimal internal free atom. This couples all ranks and all labelled free coordinates, beyond separate rank-wise moment constraints.
* Internal profiles: enumerate all nonnegative multiplicities of eligible residual internal supports with total at most n, allowing the unused capacity to belong to atoms meeting private vertices. One of these profiles is realized by a graph; the j=0 histogram distributions must be marginals of a normalized distribution on these integral profiles.
* Local private-atom profiles: enumerate minimal extra-support antichains in K and the extra-singleton case. A uniform private vertex yields a normalized distribution on these types. For U in K, its local extra-support avoidance is exactly the event h_(U,1)=0. For every U, the number of required minimal extra atoms contained in U provides stochastic lower bounds on h_(U,1), and the mean of h_(U,0) plus the mean local count is at most the mean of h_(U,1).

All these are linear integer-coefficient constraints on nonnegative normalized groups. Only necessary conditions are used, so infeasibility excludes the whole graph branch without enumerating graphs.

## Positive exact dual and integrality branches

Write the inequalities A z<=b and group normalization E z=1. For any proposed integral y<=0 and integral w, every feasible z satisfies

    y^T b + w^T 1 <= (A^T y + E^T w)^T z
                   <= sum_g max_{i in group g}(A^T y+E^T w)_i.

A strictly positive difference of left and right sides proves infeasibility. The implementation uses a scaled numerical LP with common slack only to propose the dual; each candidate is rounded to integral multipliers, nonpositive entries enforced for y, and the difference checked with integer arithmetic. A conservative absolute-column-sum bound below 2^62 guards sparse int64 products; scalar products and final comparisons use Python integers. No numerical status, small numerical residual, or cap counts as an exclusion. The source regenerates and checks the exact duals.

For the four branches whose continuous relaxation is feasible but that close by integer branching, additional necessary integer functionals include private local type counts, their Euler category counts, internal residual total, exact single-atom union counts from the above binomial-Mobius formula, and histogram cell/tail counts multiplied by their number of labelled private choices. Also the quotient q(y)=I_G(y-1)/f(y-1) is integral; define g_i=5^(i+1)[y^i]q. Then

    g_i=5^i b_i+10g_(i-1)-45g_(i-2)+100g_(i-3)-125g_(i-4),

with zero negative indices. Each g_i is divisible by 5^(i+1). For a functional constrained to multiples of s, branch on f<=s floor(v/s) and f>=s(floor(v/s)+1), where v is the proposed relaxation value. Regardless of numerical accuracy, this pair covers every admissible integer. Only positive exact dual leaves count; an incomplete tree is OPEN.

## Results and replay

| N (order N+8) | Table-admissible branches | Direct exact exclusions | Integer-tree exclusions | Unresolved |
|---|---:|---:|---:|---:|
|15 (23)|20|20|0|0|
|16 (24)|21|21|0|0|
|17 (25)|22|22|0|0|
|18 (26)|24|19|4|1|

Minimum direct certificate gaps after dividing by multiplier scale were respectively 0.003493270, 0.000543513, 0.000076651, 0.00000483382. The four complete trees at N=18 were (M,b1)=(empty,-5),({3},0),({7},0),({7},-5), with 3,3,3,7 nodes respectively, 10 total positive exact leaves, no OPEN or pending nodes. Their minimum normalized positive margins respectively exceeded 0.00001378, 0.00002277, 0.00002022, 0.00000605. The remaining M=empty,b1=0 case is not claimed. A numerical relaxation is not a construction.

[Source archive](../sims/golden-four-private-agent17.tar.gz), Git blob f93388756dc044cc7606905c46b0c84a7aeb617c, SHA256 3111ac55727bddb6249eb43e0b874c30d63cda844ec97a5d566b1f8d7ebbb24b. Extract to an empty directory and run python replay_cover4.py (Python 3.10+, NumPy and SciPy/HiGHS). It regenerates the seven clutters and all 87 budget-admissible branches, requires exact positive certificates for the 86 claimed branches, and explicitly skips the one unclaimed case. The optional --full is experimental and must not be interpreted as a complete result until it prints complete coverage. Different numerical solvers may propose different duals; a PASS always uses the same integer validity test. Branch certificates are emitted in JSON. No certificate-only claim is made for an incomplete run. The two independent reviews and original problem's novelty/priority remain pending.

The next causal obligation is the empty-clutter zero-linear branch at order 26, followed by fewer private-bearing vertices and the one-edge minimum-cover case. The union law and cost convolution generalize directly to any partition of an independent cover.
