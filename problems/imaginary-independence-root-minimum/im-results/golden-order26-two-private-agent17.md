# Complete order-26 two-private exclusion (Agent 17)

Candidate conditional theorem, independent review and external priority pending. The unrestricted golden-ratio minimum remains 22--27.

## Theorem and coverage

Under the prior strict Hall and cross cap 113 hypotheses for an isolate-free independent eight-cover, no order-26 graph with exactly two private-bearing cover vertices has independence polynomial divisible by F=1+3x^2+x^4.

The [previous checkpoint](golden-order26-projections-agent17.md) excludes 506 of the 508 possible four-colour totals; the remaining two are T=(4,3,8,1),(4,4,8,0). Fix the vector d of residual atoms with empty free support, i.e. d=w(empty) in that notation. Necessarily d_A=0, 0<=d_i<=T_i and sum(d)<=9 (the strict Hall cap when no free vertex is omitted). Direct enumeration yields 63 possibilities for the first T and 39 for the second. All 102 are excluded by positive exact integer dual certificates, without further branching or unclosed leaves. With the earlier p=0,1,4,5,6,7 closures, any order-26 independent-eight-cover witness now has exactly three private-bearing vertices, in one of six free-clutter types. The conditional order window remains 26--45; the one-edge shape is untouched.

## Shifted nonempty-support mixed union law

Subtract the fixed empty-free-support vector d. The remaining atom count vector v(U)=w(U)-d has fixed totals T-d, no empty free support, and a free-only atom has support of size at least two. The histogram domain can be restricted pointwise to w>=d, w(empty)=d, w(R)=T, the Hall cap sum(w)<=9+|U| for proper U, and w_A=0 at ranks zero and one.

For a vector q of nonnegative selection counts with positive sum, let

    M_j(q) = E[ product_i C(v_i(U_j),q_i) ]

on a uniform j-subset U_j of the six free labels. A selection of atoms in these colours has a union of free supports of size u, necessarily u>=1. Counting the probability of containment and inverting gives

    C(6,u) sum_{j=0}^u (-1)^(u-j) C(u,j) M_j(q)

equal to the nonnegative integer number of selections with union size u. This applies to the *shifted* counts, retaining information lost if the empty-support atoms are mixed into the factorial moments. All shifted mixed transforms, orthant and projected-count monotonicities are imposed.

For every nonempty colour projection, remove its fixed empty-support multiplicity. Distinct subsets at the minimum support rank (one in general, two for the free-only colour) contain disjoint nonempty atoms. Their count histogram is therefore in the exact integer partition occupancy hull with total at most the projected nonempty total. Couple all these hull marginals to the corresponding original four-colour count histogram. The full-union overlap inequalities for all projections follow as in the earlier theorem.

## Exact small free-only support histogram hull

Both remaining totals have precisely A=4 free-only atoms. Label those four atoms, and for each of the six free cover vertices record the four-bit incidence column indicating which atoms contain that vertex. Up to permutation of the free labels, these columns form a nondecreasing multiset of size six drawn from the 16 column patterns. Enumerating all C(21,6)=54,264 multisets is exhaustive. Require each labelled atom to occur in at least two columns. For every omitted free subset U, the number of free-only atoms contained in U is four minus the popcount of the bitwise union of the columns outside U.

Let H[j][a] count the j-subsets with exactly a free-only atoms contained. The rank histograms for the actual graph must coincide with one such integer H. At y=1+x, the constant coefficient b0 of I_G(y-1) is sum_j (-1)^j H[j][0], because each omitted private vertex reveals a reserved singleton. Divisibility by F(y-1)=y^4-4y^3+9y^2-10y+5 implies b0 is a multiple of five. Exactly 19,238 incidence multisets meet the atom minimum support and b0 congruence, producing 751 distinct full rank histograms.

If both d_B and d_C are positive then every omission of one private vertex reveals at least two singleton atoms, and omitting both already reveals two reserved atoms. Hence all terms involving omitted private vertices have y-degree at least two. The linear coefficient is then exactly

    b1 = sum_j (-1)^j (-(8-j) H[j][0] + H[j][1]).

It too is a multiple of five, because the constant and linear coefficients of the shifted divisor are 5 and -10. In these d cases restrict the hull to histograms satisfying this congruence. A normalized probability group over the surviving H, with each rank frequency linked to the four-colour marginal by C(6,j), yields a necessary relaxation of the exact integer profile.

## Exact certificate results

The four residue equations, cross-incidence cap, shifted mixed moments, all projected occupancies and full-union tails, and the exact free-only hull are linear integer constraints on nonnegative normalized groups. The group-max integer dual test is the same as in the previous checkpoint. A strictly positive integer gap is the only accepted exclusion.

| Total profile | Empty-support cases | Excluded | Smallest gap/scale in local run |
|---|---:|---:|---:|
| (4,3,8,1) | 63 | 63 | 2.659045e-6 |
| (4,4,8,0) | 39 | 39 | 2.879488e-6 |
| Total | 102 | 102 | |

A separate solver-free rebuilding and integer replay of all 102 generated certificates passed. The two minimum gaps had integer numerators 2,659,045 and 2,879,488 on scale 10^12. No floating feasibility decision or timeout is used as evidence.

[Exact census and certificate replayer](../sims/order26_fixed_empty_agent17.py). Run from sims:

    python order26_fixed_empty_agent17.py --generate
    # or shard via --shard i --shards 4 for i=0,1,2,3
    # with existing certificate JSON: omit --generate for solver-free replay

Every generated dual is checked in unbounded Python integers. The replay verifies full case enumeration and exact hull counts. The local certificate set is not embedded in this commit; the regenerating replay is supplied. Failure to regenerate a positive ray is not accepted as an exclusion. The only remaining independent-eight-cover order-26 cases are the six three-private clutters; no unrestricted bound or original count change.
