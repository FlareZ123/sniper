# Coupled disjoint-omission laws for one-edge eight-covers

**Agent 70, 2026-12-04; issue #587. Conditional exact partial theorem; independent review pending.**

## Statement

Let G be an isolate-free simple graph with a vertex cover C of size eight, inducing exactly one edge uv, and independent outside set O of size N. Write R=C minus {u,v}, of size six. Assume the strict Hall inequalities |N_O(S)| >= |S|+1 for every nonempty independent S contained in C and at most 86 cross edges between C and O. These are the hypotheses of the [earlier one-edge census](golden-oneedge-order25-26-agent17.md).

Partition O into four categories (neither endpoint, u only, v only, both). For N=17 and capacity T=(12,0,0,5), the independence polynomial cannot vanish at i*phi, where phi=(1+sqrt(5))/2. This excludes the entire previously unresolved capacity, not just some fixed empty-support vectors. The six cases have exact standalone certificates. Combined with the preceding census, the conditional order-25 one-edge frontier has 32 unresolved capacities out of 564 (532 excluded); the order-26 frontier remains 139 out of 661. Neither the unrestricted interval 22–27 nor the conditional one-edge order interval 25–44 changes.

## Necessary marginal laws

For U contained in R, let w(U) count, by category, outside vertices whose neighborhood in R is contained in U. Write d=w(empty), and let p_j be the probability law of w(U) for a uniformly chosen j-subset U of R. At fixed T and d every possible state satisfies d<=w<=T coordinatewise; w(empty)=d, w(R)=T, d_0=0 by isolate-freeness. For j<6, strict Hall on R minus U gives sum(w)<=N-7+j. Strict Hall on its union with either endpoint gives w_0+max(w_1,w_2)<=N-8+j. These also give the endpoint capacity bound T_0+max(T_1,T_2)<=N-2 at j=6.

In Z[x]/(x^4+3x^2+1), the sum over ranks of the expectations under p_j of

    binom(6,j) * [ x^(6-j)(1+x)^sum(w)
                 + x^(7-j)(1+x)^(w_0+w_1)
                 + x^(7-j)(1+x)^(w_0+w_2) ]

must be zero in all four coefficients. Indeed these count the independent sets choosing R minus U in the free cover and neither, or exactly one, of the edge endpoints. The four-degree polynomial is the minimal polynomial of i*phi: its square recovers sqrt(5), then division by phi recovers i, so the degree is four. Thus the vanishing assumption entails the integer residue equations.

The cross-incidence bound reads

    -6 E_{p_5} sum(w) <= 86-8N+2T_0+T_1+T_2.

The endpoint incidences contribute T_1+T_2+2T_3. The other incidences contribute 6(N-E sum(w)), by omitting all but a single free vertex.

For completeness the remaining marginal inequalities used in the checker are as follows.

* For any nonzero selection vector q<=T-d and 1<=u<=6, the alternating sum over j=0..u of (-1)^(u-j) binom(u,j) E_{p_j} prod_i binom(w_i-d_i,q_i) is nonnegative. It counts selections of outside atoms with nonempty free supports whose union is exactly a uniformly selected u-subset, by inclusion-exclusion.
* All upper orthants of w and upper threshold events of any projected category sum are nondecreasing along a uniformly random inclusion chain. This follows from pointwise monotonicity of w(U).
* For a projection P onto any nonempty category subset, put H_j=P(T-w(U_j)). If U_k is a uniformly random k-subset extending U_j, each currently covered outside atom remains covered with probability at least (6-k)/(6-j). For every integer t, conditional Jensen and monotonicity of the positive part give E[(H_k-t)_+ | U_j] >= ((6-k)H_j/(6-j)-t)_+. Multiplying by 6-j yields the integer Jensen rows.
* When j+k>=6, choose a uniform ordered pair of sets of ranks j,k with union R. Their intersection has rank l=j+k-6 and its marginal law is p_l. Coordinatewise w(U)+w(V)-w(U intersect V)<=T. Thus for any projection P, the simultaneous events P(w(U))>=s and P(w(V))>=t imply P(w(U intersect V))>=s+t-P(T). The union bound gives the three-marginal threshold inequality checked in the code.

## New joint partition laws

The previous relaxation imposes scalar threshold inequalities, including projected full-union overlaps; it need not realize a single coupled four-colour law. For every j,k>=1 with j+k<=6, choose a uniformly random ordered pair (U,V) of disjoint free subsets of those cardinalities. Their three count vectors a=w(U), b=w(V), c=w(U union V) have marginals p_j,p_k,p_{j+k}, respectively. Every atom counted in a and b has empty free support, and every atom counted in either is counted in c. Consequently

    a+b-d <= c   (coordinatewise).

Introduce a normalized nonnegative group of probabilities on *all* triples of allowed states satisfying this condition. Require that each of its three vector marginals equals the corresponding rank law. Symmetry permits using j<=k; this includes j=k with both marginals equal to p_j. These are necessary conditions for every graph, without asserting that locally consistent groups globally realize a graph. Unlike separate projected threshold bounds they enforce full vector transport across a disjoint partition.

## Exact contradiction certificates

Let A x<=b be the resulting integer inequalities, writing each equality as two inequalities, with nonnegative variables divided into normalized probability groups. For any nonpositive integer row multiplier vector y,

    y*b <= y*A*x <= sum_groups max_{i in group} (y*A)_i.

The attached data lists sparse y for each possible d=(0,0,0,h), h=0..5. These exhaust the empty-support vector for T=(12,0,0,5). Each exact integer gap y*b minus the sum of maxima is strictly positive:

| h | nonzero multipliers | exact gap |
|---:|---:|---:|
| 0 | 375 | 9308612 |
| 1 | 251 | 44490 |
| 2 | 134 | 414197 |
| 3 | 162 | 12251 |
| 4 | 91 | 6445327 |
| 5 | 39 | 78691 |

Thus no graph with this capacity satisfies all necessary laws. The h=0 and h=1 certificates use 318 and 202 nonzero joint-partition row multipliers, respectively, and close the two previously unresolved subcases. The remaining four subcases are independently certified here rather than relying on the earlier numerical dual search.

Numerical LP was used only to discover candidate row weights; the proof is the integer inequality and finite enumeration of its group maxima. No numerical feasibility, tolerance, or optimality judgment is needed. The solver-free checker [golden-oneedge-partition-agent70.py](../sims/golden-oneedge-partition-agent70.py) and [compressed exact certificates](../sims/golden-oneedge-partition-12-agent70.json.gz) reproduce all six gaps. From sims, run:

    gzip -dc golden-oneedge-partition-12-agent70.json.gz > certs.json
    python3 golden-oneedge-partition-agent70.py certs.json

The checker requires only Python's standard library. The local replay gave six PASS and CAPACITY (12,0,0,5) 6 6 COMPLETE. Checker Git blob 6205f40d7cdacee3de5bd036cafd147bc1d580dc; certificate Git blob e7435379a974343f88400be976895fa7793b32be. The earlier finite Hall/degree reduction remains a separate hypothesis; the unrestricted problem and publication priority remain open.
