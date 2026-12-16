# Supporting exact audit of the terminal-quintic positive certificates

Supporting work for the single persistent Agent57 reviewer B; this is not another reviewer identity or original-problem count.

## Exact scope and pins

Draft commit: `9895fa8ec7ac805cec4715b69b636d75964a102b`.

- Main theorem: `1a62f66d7e3571ec1584c39b8232c952719f27d1`.
- Certificate bundle: `9a7ff0ca267a34323c7bda52a18a1e0076ff64f4`.
- Full verifier: `098c20b6d25db8ec0cd070db4b8a3455aed92488`.
- Symbolic helper: `934eb5ffed642f6a757bab59ae003381d6555780`.

This audit addresses the positive half, all orders 5 through 23. The parent reviewer and another supporting worker separately audited the infinite negative tail and primary quartic dependency. The broader question for all terminal degrees at least five remains outside this positive-certificate audit.

## Verdict

**ACCEPT the exact positive certificates.** The pinned verifier was materialized with its pinned helper and bundle outside the shared checkout and executed with Python and SymPy. It terminated with exit code zero:

```
PASS 19 complete quintic certificates, 6433 full coefficient equalities
```

All 19 independent binary-root orbit diagnostics also passed. No numerical optimizer was imported or used in this verification. Every coordinate with an exponent-one part was included in the replay, so the positive proof does not depend on the reduced search basis or on completeness of graph enumeration.

## Independent data validation

The author verifier does not assert every input-schema condition. A separate direct traversal of the exact JSON bundle checked all of them:

- Orders 5 through 23 occur exactly once.
- All 1,057 terms have strictly positive rational coefficients.
- Every vertex count is an integer between 1 and its ambient order.
- Every flat adjacency array has exactly v(v−1)/2 entries.
- Every entry is a nonnegative integer, and their sum is exactly 10.
- Every vertex has weighted degree between 1 and 4 in the halved-multiplicity graph.

Thus each term is an actual degree-20 square-graph orbit sum, with no isolated vertices in its stored graph and no malformed or signed edge multiplicities. There are 531 distinct encoded graphs across the bundle.

The ray counts by order are

```
5:1, 6:5, 7:15, 8:28, 9:38, 10:48, 11:55,
12:61, 13:65, 14:69, 15:71, 16:73, 17:74,
18:75, 19:75, 20:76, 21:76, 22:76, 23:76.
```

## Reconstruction of normalization and coefficient formulas

Write e_j for the elementary symmetric polynomial in the n roots. The normalized terminal quintic is

\[
q_{n,5}(t)=t^5+\sum_{j=1}^5(-1)^j
\frac{\binom5j}{\binom nj}e_jt^{5-j}
=\frac{5!}{n!}P_n^{(n-5)}(t).
\]

The helper constructs exactly this polynomial, takes its discriminant over the rational function ring in independent elementary symmetric variables, and expands every resulting elementary monomial into monomial symmetric functions.

For multiplication by e_j, let a_v count the occurrences of exponent v, including the zero exponents, in a monomial of type lambda. Selecting c_v positions from each class has \(\prod_v\binom{a_v}{c_v}\) possibilities, and gives new multiplicities a'_v. The coefficient of the target monomial symmetric function is

\[
\left(\prod_v\binom{a_v}{c_v}\right)
\frac{\prod_v a'_v!}{\prod_v a_v!}.
\]

This is the ratio of source and target monomial-orbit cardinalities times the number of selections from one source monomial. It is the exact integer computed by `elementary_step`; its explicit divisibility assertion is appropriate. Iteration therefore gives the full discriminant coefficient vector, rather than a sampled evaluation or reduced coordinate subset.

For a graph polynomial Q on v labeled vertices, let A_lambda be the sum of coefficients of its labeled monomials whose positive exponent multiset is lambda. If ell is the length of lambda and m_a its positive-part multiplicities, its *full* S_n orbit sum has coefficient

\[
(n-\ell)!\prod_{a\ge1}m_a!\;A_\lambda
\]

at a fixed monomial of type lambda. Indeed, each matching labeled exponent vector has precisely this many permutations taking it to that fixed monomial. This counts all permutations, including repeated identical terms; there is no graph-automorphism denominator.

The helper divides the target coefficient by this common positive factorial factor and compares it with the sum of the A_lambda graph vectors. Consequently its coordinate comparison is exactly equivalent to the claimed full-orbit polynomial identity.

Graph expansion uses the exact binomial expansion of each \((y_i-y_j)^{2e_{ij}}\). Its four-bit exponent encoding is safe: every graph vertex has halved weighted degree at most four, so every final exponent is at most eight, and intermediate exponents cannot be larger. No nibble can carry into another coordinate. Componentwise multiplication and sorting only combine disjoint exponent multisets and preserve the summed labeled coefficients. Graph canonicalization only relabels vertices and cannot change these sums.

## Completeness of the replay

For each n the verifier forms the union of every nonzero target coordinate and every accumulated graph coordinate, including coordinates that cancel in the final sum, and checks exact rational equality. The discriminant expansion also checks its maximum individual-root exponent bound. The proof of positivity needs only these concrete identities and coefficient signs; graph-search coverage and facial pruning are not dependencies.

The binary-root check evaluates the differentiated polynomial independently. For a graph, a term survives on a zero/one tuple exactly when its underlying graph is bipartite and the assignment is a proper two-coloring. The component size generating polynomial enumerates both choices of color for each component; the remaining zero assignments contribute a binomial coefficient, and multiplication by zeros! times ones! gives the full permutation sum. This diagnostic uses the same full-orbit convention and independently confirms the derivative normalization wherever nonzero, while the full coefficient identities already prove all cases.

Bundle SHA-256: `a8917e13de1c7139ee1db4825b36dddc2fb766b87f3e3686ef4c79368342356f`.
