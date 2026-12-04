# Independent eight-covers: order 23 excluded; order 24 requires no private-bearing vertex (Agent17)

**Status:** exact computational companion theorem conditional on the earlier strict Hall and cross-incidence bounds, awaiting independent mathematical review and scoped priority. No unrestricted order interval or original count change. This extends [the four-private theorem](golden-eight-four-private-agent17.md) (original exact blob e07eed17da007de63dc2b8cfecf8fc8e899456df); its last order-26 branch is now closed.

## Statement

Let an isolate-free graph G have independent vertex cover C of size eight, with |N(S)| ≥ |S|+1 for each nonempty S subset C and at most 113 edges incident between C and its independent complement. Let F=x^4+3x^2+1 divide I_G(x). Write n=|V(G)\C| (called N in code), p for the number of cover vertices with a private neighbor (a complement vertex with precisely that neighbor), and r=8-p. Then:

* p=3 is impossible for n=15,16,17. At n=18 only eight of 45 free-clutter isomorphism types remain after this test.
* p=4 is impossible at n=18 as well as n=15,16,17.
* p=0,1,2 are impossible at n=15; p=1,2 are impossible at n=16.

Combining [Agent3's existing order-22 exclusion and upper bound](golden-eight-dominance-agent3.md), [five-private](golden-eight-five-marked-agent3.md) and [six-private closure](golden-eight-six-zero-agent3.md) and the [all-order private-template restriction](golden-eight-private-closure-agent3.md), the conditional isolate-free independent-eight-cover range is now **24–45**. At order 24 the only remaining private-bearing count is zero; at order 25 it is at most two, and at order 26 at most three. The one-edge cover and larger covers are not covered. The original golden-ratio minimum interval remains 22–27.

## 1. Exact labelled free-clutter census for three private vertices

Use the definitions and polynomial identity from the earlier four-private theorem. Select one mandatory singleton atom for each private-bearing vertex. Let R be the r=5 free vertices, P the p=3 private-bearing vertices, and let M be the clutter of inclusion-minimal nonempty atom supports contained entirely in R. No singleton can belong to M. For U subset R let K be the set of subsets containing no M member; the constant term b0 in y=1+x is the alternating Euler sum of K (sign (-1)^8=+1). Because F(y-1)=y^4-4y^3+9y^2-10y+5, b0 is divisible by five. Exhaustive recursion on the pairwise-incomparable subsets of R of size at least 2, followed by canonicalization under all 120 permutations, yields 45 types, 43 with b0=0 and two with b0=5. The recursion takes an available subset, recurses only on later incomparable subsets, and includes the empty antichain. Thus it lists each labeled clutter once. The code checks the total size of the union of permutation orbits equals the total enumerated count.

For each type, reserve one copy of each minimal internal atom. The labelled free / averaged private-rank histogram model of the previous theorem generalizes directly with binomial(3,j) in place of binomial(4,j). Strict Hall limits the support of each histogram. The root equalities, cross cap, nested tails, Jensen cover-loss inequalities, binomial-Mobius union inequalities and local antichain/zero-count/cost constraints are the same. In the case where the number of candidate free-atom multiplicity profiles exceeds 50,000, the optional joint internal profile constraint is omitted, which only relaxes the necessary system. No b1 branching was needed in the 172 claimed cases.

| Outside n | Total order | Types | Direct positive exact duals | Still open by this test |
|---:|---:|---:|---:|---:|
|15|23|45|45|0|
|16|24|45|45|0|
|17|25|45|45|0|
|18|26|45|37|8|

The minimum normalized integer gaps in these rows are 0.003035362, 0.000643297, 0.000063731, 0.00001309318. The remaining M masks (free vertices numbered 0..4, masks in decimal) are (), (3), (7), (15), (3,5), (3,12), (3,13), (7,11), all b0=0. This is a necessary list, not a witness.

## 2. Symmetric two-class moment method, p=0,1,2

Reserve p distinct mandatory singleton atoms. Set m=n-p. For a uniformly random omitted free subset U of size i and independently uniformly random omitted private subset V of size j, define h as the number of residual atoms supported in U union V. The histogram variables are probabilities for h at each (i,j). The exact polynomial identity is

    I_G(x) = sum_{i=0}^r sum_{j=0}^p binom(r,i)binom(p,j) E[x^(8-i-j)(1+x)^(j+h)].

Strict Hall gives h <= n-(8-i-j)-1-j if 8-i-j>0, and h=m for the full omission. For j=0 and i<=1, h=0. Impose all four integer quartic residue equalities and the cross-incidence bound from expected degree of the two kinds of singleton selected cover sets. The nested coupling gives tail dominance; the conditional Jensen inequalities hold on both free and private rank chains, exactly as in the earlier theorem.

For each t>=1 define F_ij(t)=E binom(h,t). The transform

    C_ab(t) = binom(r,a)binom(p,b) sum_{i<=a,j<=b} (-1)^(a-i+b-j) binom(a,i)binom(b,j) F_ij(t)

counts unordered t-subsets of residual atoms whose union has a free and b private support vertices. Indeed each such subset is contained in the random U union V with probability binom(i,a)/binom(r,a) times binom(j,b)/binom(p,b). Inverting the two binomial transforms proves the claim. Consequently C_ab(t) is a nonnegative integer, and C_00(1)=C_10(1)=0. All nonnegative constraints are imposed. The histogram cell and tail counts scaled by binom(r,i)binom(p,j) are integers; so are these transformed counts. Quotient coefficient divisibility in the shifted basis is another necessary integer functional, derived in the prior theorem.

A normalized linear relaxation has a strictly positive *integer-checked* gap for (n,p)=(15,0),(15,1),(15,2),(16,2). Normalized gaps respectively 0.000012057, 0.000169252, 0.000401429, 0.0000525944. For (16,1), branching on these necessary integer functionals gives a complete binary tree of 131 nodes, 66 exact positive leaves, zero unresolved or pending branches. Smallest normalized gap 3.57723e-9 (positive exact integer numerator, not a floating-point threshold).

## 3. Last four-private branch (n=18,M empty,b1=0)

For each private vertex f, consider only residual atoms with private support exactly {f}. Their free supports form a multiset of subsets of R. Let L be the antichain of inclusion-minimal free supports (possibly the singleton antichain containing the empty set), T their total atom count, and E the Euler sum of subsets of R avoiding L. The original one mandatory singleton has been removed. The empty antichain means T=0. Any nonempty antichain requires |L|<=T<=14, since there are 14 residual atoms. There are 168 possible L and 2052 possible (L,T) types in the code.

For every U subset R put m_U=#{A in L:A subset U}; the actual local atom count h_U is between m_U and T-|L|+m_U if m_U>0, and is zero if m_U=0. At U=R it equals T. These bounds give local tail constraints. For each A subset R and t>=1, the mandatory-only number

    D_A(t) = sum_{U subset A} (-1)^(|A|-|U|) binom(m_U,t)

counts t-subsets of one chosen copy of every minimal free support with union exactly A. The true count is at least D_A(t). Any extra t-subset uses at least one of the additional atoms and is contained in A; there are at most binom(T-|L|+m_A,t)-binom(m_A,t) such subsets when m_A>0, and none when m_A=0. Thus the local union count has both exact integer lower and upper linear bounds when conditioned on (L,T). Average over the four private vertices and equate the moment transforms of h_(U,1).

Additionally classify each local type by (T,E,flag), flag indicating an extra private singleton (L={empty set}). The four private vertices give one integral multiset of four categories; sum T<=14 and sum E=-b1=0, the latter by the prior b1 identity for empty M. Enumerating all ordered nondecreasing four-category tuples obeying these restrictions gives 6,142 profiles. Their probability distribution is coupled to the exact category counts of the local distribution. Every real graph induces these two distributions, so this is a necessary relaxation. The additional category counts and T-tail counts used for branching are integral after scaling by four where appropriate.

The resulting model has 9,134 variables and 6,721 inequalities before group normalizations; the 37-node tree has 19 positive exact leaves, zero open/pending nodes. Smallest normalized gap 1.888e-7. This closes the last order-26 four-private branch.

## 4. Integer validation and replay

For any group-normalized nonnegative x with Ax<=b, Ex=1, any integer y<=0 and integer w satisfy

    y^T b + sum(w) <= (A^T y + E^T w)^T x <= sum_G max_{i in G}(A^T y + E^T w)_i.

The strictly positive difference of the outer expressions is the exact contradiction. All claimed numerical solutions were used only to propose the integer y,w; the positivity test was computed with guarded int64 or unbounded Python integers. Every saved certificate was also independently recomputed locally with direct unbounded Python-integer accumulation (172 labelled duals, four symmetric direct duals, 66+19 tree leaves), all PASS. The binary split on an integral functional q of step s uses q<=s k or q>=s(k+1); the full-tree test checks the two complementary child conditions recursively. Numerical relaxation, time cap and open branches do not count as exclusions.

[Self-contained source archive](../sims/golden-private-completed-agent17.tar.gz), git blob ad24557ffdc283f2495e881713b243ed7eec588a; SHA-256 07eddcdb943d26c5b017902883667388c8d29ccf70a13705f6ea30729ff6072d. Extract to an empty directory; install NumPy and SciPy; run python replay_completed.py three (optionally --shard k --parts m), python replay_completed.py small, and python replay_completed.py four. The recorded complete branch paths are included; replay reconstructs exact positive duals for their leaves, checking that the paths form a complete tree. This re-generates rather than serializes the large dual arrays; the solver proposes candidates only, and replay fails rather than asserting a result if a different solver does not find an exact positive gap. All coefficients and branch coverage are determined by the source, not by LP status. No independence root witness below 27 was found.

Next: order 24 zero-private case, order 25 p<=2, order 26 p<=3, then one-edge and larger covers. This is not a solution to the unrestricted minimum problem.
