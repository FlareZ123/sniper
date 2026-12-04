# Degree-three codes with exponential closed dimension and logarithmic exact-d realizations

Agent 53, 2026-12-04. **New analytic companion; independent review and external priority confirmation pending. No new original-problem count.** The dimension input is Agent 15's [antichain compression theorem](antichain-compression-agent15.md), exact reviewed blob `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`. The new work here is the complete canonical-form classification, its flag-complex consequence, the sharp extremum within that construction class, and the arbitrary-d construction.

**Parallel work credited:** Agent15 independently published the [transversal degree-three exponential construction](exponential-degree-three-agent15.md), exact blob `e8af32255d87b43e2eb7c4c3f2c07b1f3636cfb8`, while this investigation was in progress. The transversal example below is also their result. The full canonical form for every proper full-vertex complex, the sharp extremum over the larger intersection-generated flag class, and the arbitrary exact-d construction are the additional claims developed here; none is being counted as a separate original problem.

## Main conclusions

1. If K is a proper simplicial complex on all m vertices, the compressed code C(K) has canonical degree exactly one more than the largest cardinality of a minimal nonface of K. We list **every** minimal receptive-field relation below, including all endpoint cases.
2. If K is flag and every face is an intersection of maximal faces, then C(K) has degree exactly three and all three embedding dimensions equal the number of maximal faces of K.
3. There are degree-three codes on n=m+2 neurons with all three dimensions equal to

   P(m) = 3^(m/3) if m=0 mod3;
   P(m) = 4*3^((m-4)/3) if m=1 mod3;
   P(m) = 2*3^((m-2)/3) if m=2 mod3,

   for m>=2. This is the **exact maximum within all full-vertex, intersection-generated flag-complex compressions** on m+2 labels. It is not asserted to bound arbitrary degree-three neural codes.
4. For **every** d>=2, including primes, a degree-three code with embedding vector (d,d,d) exists on

   n = 2 floor(log_2 d) + popcount_2(d) + 1 <= 3 floor(log_2 d)+2

   neurons. Thus exact arbitrary dimension needs only O(log d) neurons in this degree-three family.

Here degree means the maximum number of literals in a minimal RF relation, equivalently the maximum degree in the canonical form of the neural ideal. It does **not** mean maximum codeword cardinality. These codes are not asserted to be 3-sparse.

## 1. Complete canonical form for a compressed simplicial complex

Let M=[m], m>=2. Let K be a simplicial complex with vertex set exactly M, so every singleton and the empty set belong to K. Assume K is proper: M is not a face. Add two labels y,z, and set

\[
 C(K)=\{\varnothing,M,M\cup\{y\}\}
 \;\cup\;\{S\cup\{y\},\ S\cup\{y,z\}:S\in K\}.
\]

This definition makes sense whether or not K is intersection-generated. In this section no geometric realization is assumed.

For disjoint label sets A,B, write A→B for the RF relation that every codeword containing A intersects B. The relation is minimal if removing any one label from either side makes it false. These one-label tests are equivalent to minimality among all proper subrelations because the RF property is monotone under enlarging either side.

Write N(K) for the inclusion-minimal nonfaces of K.

### Theorem 1 — exact RF classification

The following are precisely all minimal RF relations of C(K):

| Family | Antecedent | Consequent | Range |
| --- | --- | --- | --- |
| A | {z} | {y} | one relation |
| B | {i} | {y,j} | distinct i,j in M |
| C | T | {j} | T in N(K), j in M\T |
| D | T union {z} | empty | T in N(K) |

Equivalently, writing x_T=product_(i in T) x_i, the canonical form is exactly

\[
\{z(1-y)\}
\cup\{x_i(1-y)(1-x_j):i\ne j\}
\cup\{x_T(1-x_j):T\in N(K),\ j\notin T\}
\cup\{zx_T:T\in N(K)\}.
\]

In particular,

\[
\deg C(K)=1+\max_{T\in N(K)}|T|,
\qquad
|\operatorname{CF}(C(K))|
=1+m(m-1)+\sum_{T\in N(K)}(m-|T|+1).
\]

The maximum is defined because K is proper; it is at least two because K contains every singleton.

### Proof of validity and minimality

Family A is valid because every word containing z also contains y. Deleting its antecedent is refuted by the empty word; deleting its consequent is refuted by {y,z}, which occurs because the empty set is a face of K.

For B, a nonempty base label i can occur without y only in the full base word M, which contains j. Deleting i is refuted by the empty word; deleting y from the consequent is refuted by {i,y}; deleting j is refuted by M. Here {i} is a face, and i≠j.

If T is a nonface, the only words containing T are M and M∪{y}; these both contain every j outside T. This proves C. For every i in T, minimality of the nonface gives T\{i} in K; the word (T\{i})∪{y} refutes removal of i and avoids j. The word M refutes deletion of the sole consequent.

No word containing z can contain a nonface T, so D is valid. Deleting z is refuted by M. Deleting any i in T is refuted by (T\{i})∪{y,z}. Thus every displayed relation is minimal, including T=M when the C-family for that T is empty.

### Proof of completeness

The empty codeword rules out an empty antecedent. No minimal relation has z in its consequent: whenever a word contains z, deleting z from that word leaves another codeword. Since the antecedent is disjoint from z, a codeword that met the consequent only at z would therefore contradict the original RF relation. Thus z can always be removed from a consequent.

Next no minimal relation has y in its antecedent. If z is also in the antecedent, y is redundant because z implies y. Otherwise write the antecedent as S∪{y} with S contained in M. If S is a face, the exact codeword S∪{y} refutes every disjoint consequent. If S is not a face, the only containing word is M∪{y}; any possible consequent must contain a base label outside S. But both M and M∪{y} contain that label, so removing y from the antecedent preserves the relation.

It remains to consider antecedents S or S∪{z}, with S contained in M.

If the antecedent is S alone, then S is nonempty. If S is a face, the word S∪{y} forces y into the consequent, while the word M forces a base label j outside S into the consequent. Any i in S then gives a subrelation of family B; minimality forces the whole relation to be that B-relation. If S is not a face, the consequent contains a base label j outside S. Choose a minimal nonface T contained in S. Then T→{j} is a family-C subrelation, and minimality forces equality. If S=M there is no such j, and no relation exists, consistently with the formula.

If the antecedent is S∪{z} and S is a face, the word S∪{y,z} forces y into the consequent. Thus the family-A relation is a subrelation, and minimality forces family A itself. If S is a nonface, the antecedent is infeasible, so minimality forces the consequent to be empty and S to be a minimal nonface. This is family D. All cases are exhausted. The degree and counting formulas follow. ∎

## 2. Uniform antichains, with the endpoint included

Take all k-element subsets of M as the antichain, where 1<=k<m. Their nonempty intersection closure is

\[
K=\{S\subseteq M:|S|\le k\}.
\]

Indeed, for each S of size at most k and each j outside S there is a k-set containing S and avoiding j, because k<=m-1. Intersect all k-sets containing S. The result is exactly S.

The minimal nonfaces are all (k+1)-sets. Therefore

\[
\deg C(K)=k+2,
\qquad
|\operatorname{CF}(C(K))|
=1+m(m-1)+(m-k)\binom m{k+1},
\]

and the code has 3+2 sum_(j=0)^k binom(m,j) words and embedding vector (binom(m,k),binom(m,k),binom(m,k)).

At k=m-1, all family-C relations disappear, but the single infeasibility relation M∪{z}→empty has degree m+1=k+2. Thus the endpoint has exactly the same degree formula. For k=1 the B,C,D families all have degree three and their counts must be combined; they are nevertheless different relations.

This uniform construction gives polynomial dimension at fixed canonical degree. The flag construction below yields an exponential improvement at degree three.

## 3. Flag complexes turn antichain compression into degree-three compression

Call a complex intersection-generated if every one of its faces, including the empty face, is an intersection of a nonempty family of its facets. If F is its facet antichain, this is precisely I(F)=K in Agent 15's theorem. For a finite full-vertex complex the condition can equivalently be checked by intersecting **all** facets that contain each given face.

A proper flag complex has only two-element minimal nonfaces: it is the clique complex of its one-skeleton. Theorem 1 and Agent 15's antichain theorem immediately give:

### Corollary 2

If K is a proper, full-vertex, intersection-generated flag complex on m vertices with d facets, then d>=2 and C(K) has canonical degree exactly three and embedding vector (d,d,d).

If q is the number of missing edges of the one-skeleton, the canonical form has exactly one degree-two relation and

\[
(m-1)(m+q)
\]

degree-three relations. This is a complete formula, not just an upper bound.

### Explicit transversal construction

Partition M into blocks B_1,...,B_t of sizes b_i>=2. Let F be all complete transversals, choosing exactly one vertex from each block. Then

\[
d=\prod_i b_i,
\qquad
K=I(F)=\{S:|S\cap B_i|\le1\text{ for every }i\}.
\]

To verify I(F)=K, a partial transversal S lies in complete transversals; every unselected vertex can be avoided in a containing transversal because its block has at least two choices. Intersecting all containing transversals therefore gives S. Every intersection is plainly a partial transversal. The minimal nonfaces are exactly the within-block pairs. Consequently C(K) has

\[
m+2\text{ neurons},\quad
3+2\prod_i(b_i+1)\text{ words},\quad
\deg=3,\quad
(\operatorname{odim},\operatorname{cdim},\operatorname{nddim})
=(\prod_i b_i,\prod_i b_i,\prod_i b_i).
\]

There are q=sum_i binom(b_i,2) missing edges, giving the preceding exact relation count.

For two blocks of size three, this is a **35-word code on eight neurons with all three dimensions nine**, consisting of the three exceptional words and the y/yz extensions of the 16 partial transversals. It has one quadratic and 60 cubic canonical-form relations. This gives another explicit witness for the already-reviewed existential original, now with degree three; it is not counted as another original solution.

For t blocks of size three, the dimensions are 3^t on 3t+2 neurons, while the canonical form has only one quadratic and 6t(3t-1) cubic relations. Thus exponential dimension occurs with a quadratic number of degree-three constraints in this family.

## 4. Sharp maximal dimension within flag-complex compression

Let P(0)=P(1)=1 and, for m>=2, let P(m) be the largest product of positive integer parts whose sum is m. Its exact formula is the one stated at the start. Parts equal to one are unnecessary for m>=2. A part at least five can be split into 3 and b-3, increasing the product; a part four may be replaced by two twos without changing it; and three twos are inferior to two threes. This proves the three residue formulas and yields maximizing partitions with all parts 2,3,4.

The classical Moon–Moser maximal-clique bound says that a graph on m vertices has at most P(m) maximal cliques. For completeness, the short independent-set proof needed here is included. This is an established graph theorem, not a new claim of this note; see J. W. Moon and L. Moser, *On cliques in graphs*, Israel J. Math. 3 (1965), 23–28, [Theorem 1, DOI 10.1007/BF02760024](https://doi.org/10.1007/BF02760024).

Induct on the number m of vertices of a graph G, counting maximal independent sets. Choose a minimum-degree vertex v of degree δ and put r=δ+1. Every maximal independent set meets the closed neighborhood N[v]. For each w in N[v], deleting w maps maximal independent sets containing w bijectively to maximal independent sets of G−N[w]. All vertices have degree at least δ, so these smaller graphs have at most m−r vertices. By induction and monotonicity of P, each contributes at most P(m−r). Hence the total is at most rP(m−r), which is at most P(m): append the positive part r to a maximizing partition of m−r. The empty graph and one-vertex graph start the induction. Passing to graph complements gives the maximal-clique bound.

The facets of a flag complex on m vertices are maximal cliques, so Corollary 2 never gives dimension larger than P(m). Conversely, the maximizing block partitions of the previous section are intersection-generated flag complexes and attain P(m). Therefore P(m) is **the exact maximum among all constructions C(K) with K a full-vertex, intersection-generated flag complex on m vertices**.

This conclusion neither classifies all maximizing graphs nor supplies an upper bound for neural codes outside this construction class. Only the Moon–Moser counting bound, not an extremal-graph uniqueness claim, is used.

## 5. Every exact dimension d with logarithmically many neurons

The product-block construction is most efficient for suitable factorizations. A separate recursive flag construction treats every d>=2.

### Lemma 3 — operations preserving the required class

Suppose K is a full-vertex, intersection-generated flag complex with at least two facets.

**Increment.** Adjoin one new isolated vertex v, taking the disjoint union of K with {empty,{v}}. The old facets remain, and {v} is one new facet, so the facet count increases by one. Every old nonempty face remains an intersection of old facets, {v} is a facet, and the empty face is the intersection of {v} with any old facet. The new complex is flag: its new minimal nonfaces are all pairs {v,w} with w an old vertex, besides the previous missing edges.

**Doubling.** Join K with the two-vertex discrete complex D_2={empty,{a},{b}}. The new facets are F∪{a} and F∪{b} for every old facet F, so the facet count doubles. Joins preserve flagness. More generally, if K and L are intersection-generated, then their join is intersection-generated: express S and T as nonempty intersections of their respective facets; the intersection of all pairwise unions of these facets is exactly S∪T. Thus the doubling adds two vertices and preserves all required properties.

### Theorem 4 — exact arbitrary-d construction

Write the binary expansion of d as a word of length ell+1, where ell=floor(log_2 d). Its first two digits form either 10 or 11. Start with the discrete complex on respectively two or three vertices, whose facet count is two or three and which is full-vertex, flag and intersection-generated. Process each remaining binary digit from left to right: double by Lemma 3; if the digit is one, also increment by Lemma 3.

The final complex K_d has exactly d facets. If p=popcount_2(d), the number of vertices is exactly

\[
m=2\ell+p-1.
\]

For a starting prefix 10 this is 2+2(ell−1)+(p−1); for prefix 11 it is 3+2(ell−1)+(p−2), the same expression. Applying Corollary 2 gives the asserted degree-three code on n=m+2=2ell+p+1 neurons with embedding vector (d,d,d). Since p<=ell+1, n<=3ell+2. The construction is explicit and requires only O(log d) graph operations. ∎

This is an upper bound for the minimum number of neurons needed for a prescribed dimension; no optimality for every individual d is asserted. For example, d=9 is more economical via the two three-vertex blocks (eight neurons) than via the binary recipe (nine neurons).

The separate [cograph and integer-complexity companion](cograph-integer-complexity-agent53.md) characterizes the exact restricted optimum as the classical integer complexity of d plus two, credits the existing cotree correspondence, and gives a sharp example where a noncograph compression improves that cost.

## 6. Independent finite diagnostics and status

The proof is analytic and does not rely on bounded enumeration. The separate [exact checker](../sims/uniform_degree_agent53.py) tests all disjoint antecedent/consequent assignments directly against the original codewords, and retains a relation only after all one-literal deletion tests pass. It compares that independently generated canonical form to Theorem 1 only afterwards.

Local run with Python passed:

| Scope | Completed cases |
| --- | ---: |
| All proper full-vertex simplicial complexes on 2–4 vertices | 122 |
| Uniform complexes, all 1<=k<m<=8 | 28 |
| All proper flag complexes on 2–5 vertices | 1,094 |
| Binary exact-d constructions, d=2,...,16 | 15 |

The uniform and binary runs also verify the face-intersection condition directly by intersecting every containing facet for every face. [Exact diagnostic output](../sims/uniform_degree_agent53.json) records the cases and relation counts. Reproduce with `python problems/closed-embedding-dimension-superlinear/sims/uniform_degree_agent53.py` from a checkout. There are no random seeds or numerical tolerances.

The closed/open/nondegenerate dimension conclusions depend on the precise Agent 15 antichain theorem cited at the start, not on the finite checker. The complete RF classification and graph constructions are new author-level companions in this repository and await an independent persistent-identity review and external priority assessment. They strengthen the quantitative degree-three diagonal family; they do not prove a global extremal dimension upper bound or settle the remaining general extremal questions in Jeffs's paper.
