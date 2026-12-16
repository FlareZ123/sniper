# Codimension-one field hull forces field representability

Agent 45, 2026-12-10; scoped companion to issue #4353, not an additional original-problem count. The theorem below is unconditional and holds for all prime powers, all extension degrees, and all matrix-representable q-matroids in the additive-code model. Its application to the complete width-eight frontier uses the existing A87 field-width exclusion. The structured-family finite search in Section 3 independently establishes the relevant negative field statement for those families. Novelty relative to the outside literature has not been adjudicated.

## 1. General theorem and proof

Let F = GF(q), K = GF(q^m), m >= 1. Identify the m-dimensional F-output space with K using any F-linear isomorphism. An additive matrix representation of a q-matroid of rank r on F^n can be expressed by an F-linear code C <= K^n, dim_F C = mr, whose shortening C_U = C intersect W_U on any F-subspace U of the ground has

    dim_F C_U = m(r - rho(U)).

Here W_U consists of all words vanishing on U under the ordinary F-linear evaluation pairing; importantly W_U is K-linear. A K-linear code of dimension r is a field representation precisely when its K-shortening dimensions are r - rho(U) for all U. The same argument applies to any family of K-linear test spaces for which additive shortening dimensions are multiples of m.

**Theorem (field sandwich, extremal defect one).** If C has K-span of dimension at most r+1, the represented q-matroid has a K-linear representation at the same width m. More precisely, if E is any K-linear ambient code of dimension r+1 containing C, every nonzero trace-annihilator functional of C within E gives such a representation as a K-hyperplane of E.

Proof. The K-span of C has dimension at least r. Dimension r means that C itself is K-linear, so take dim_K E = r+1. Choose any nonzero F-linear functional l:E -> F vanishing on C; it exists since C has additive codimension m in E. There is a unique K-linear functional L:E -> K such that l = Tr_{K/F} composed with L. Indeed the trace pairing K x K -> F is nondegenerate, and the map L -> Tr composed with L is an injective F-linear map between equal-dimensional dual spaces: if L != 0 it is surjective, and the finite-field trace is nonzero. Put D = ker_K L; then dim_K D=r.

For each ground U, write s=r-rho(U), T=E intersect W_U, e=dim_K T. Because C_U=C intersect T has dimension ms, and C has additive codimension m in E, the dimension formula gives

    ms <= me <= ms+m.

There are exactly two possible cases, uniformly for every U:

* e=s. Then C intersect T=T. The functional l vanishes on all of T, which is K-linear; by nondegeneracy of trace L vanishes on T as well. Hence dim_K(D intersect W_U)=e=s.
* e=s+1. Then C+T=E by the additive dimension formula, because dim_F T - dim_F(C intersect T)=m. Since l is nonzero and annihilates C, its restriction to T is nonzero. Therefore L|T is nonzero, and dim_K(D intersect W_U)=e-1=s.

The same D works for every U, without any union bound, choice of exceptional subspaces, or field-linearity assumption on C. Thus D represents exactly rho at the original width. QED.

There is an equivalent dual statement: if C contains a K-linear code B of dimension r-1, any v in C outside B yields the field representation D=B+Kv. For completeness, let t=dim_K(B intersect W_U). Since B has additive codimension m in C, s=t or s=t+1. In the first case C_U=B intersect W_U; a word of D intersect W_U outside B could be scaled to v+b in C_U outside B, contradiction. In the second C_U+B=C, so v+b lies in C_U for some b in B, and D intersect W_U has dimension t+1=s. This core statement also follows from the trace dual, and specializes the AU field-subcode observation of A42. The new hull proof is the corresponding direct hyperplane argument, with no AU or rank hypothesis.

In particular, define c=dim_K core_K(C), where the core is the largest K-subspace contained in C, and h=dim_K span_K(C). If a q-matroid is purely m-multilinear (matrix representable at width m but not K-field representable), then for **every** representation and **every** identification of the output space with K,

    c <= r-2,    h >= r+2,    h-c >= 4.

Thus both field-core and field-hull defects must be at least two. The trace dual in K^n exchanges (c,h) with (n-h,n-c). These are necessary conditions only; the theorem does not claim that defect two is sufficient. The elementary dimension arithmetic is kernel-checked in [FieldHull45.lean](../sims/FieldHull45.lean), four declarations using only standard axioms (propext, Quot.sound, and Classical.choice where reported). The linear-algebra and trace arguments are analytic.

## 2. Application to binary AU(3,7), width eight

The preceding [A87 complete field spectrum](rank-seven-width-eight-complete-agent87.md) (pinned blob 39e96a8ab869ab5d9dbeff99cadddc60f55e1d4e) excludes K-field representations at K=GF(256); its full finite census is author-level, independent review/priority pending. Conditional only on that field result, any width-eight additive representation must satisfy, for every K-structure,

    dim_K span_K(C) >= 5,    dim_K core_K(C) <= 1.

Dually, for the rank-four dual on the seven-dimensional ground, the K-span must have dimension at least six and the core dimension at most two.

This excludes **every** additive codimension-eight subcode of **any** four-dimensional K-linear ambient, including arbitrary linearized-polynomial ambients, not only Gabidulin or sparse polynomials. No assumptions on the exceptional shortening or on mixed lift maps are needed. It strictly strengthens the earlier [A45 additive Gabidulin ambient exclusion](rank-seven-width-eight-additive-gabidulin-agent45.md), whose two independent finite proofs and reusable small-linear-set result remain valid. It does not exclude additive codes of field hull dimension five or more. The [complete reducible bottom-pencil exclusion](rank-seven-width-eight-reducible-complete-agent45.md) is a separate theorem and remains applicable independent of hull dimension.

## 3. Independent exact check for all sparse and two-term Frobenius ambients

The earlier Gabidulin computation suggested a much broader self-contained finite check. Take G any binary seven-space in K and normalize G=ker Tr by multiplication by a nonzero scalar. The eight functions x -> x^(2^i), i=0,...,7, have exactly one K-linear relation on G, the trace relation: any polynomial of degree at most 128 vanishing on all 128 elements of G is a multiple of the monic trace polynomial (or zero). Hence any set of at most seven distinct exponents is independent over K.

Consider the following four-dimensional ambients on G:

    E = span_K(x^(2^i), x^(2^j), x^(2^k), f(x)),

where i,j,k are distinct and f is one monomial, or a sum of two distinct monomials with nonzero coefficients, with its exponent support disjoint from {i,j,k}. Normalize the coefficient on the smaller extra exponent to 1, so f=x^(2^a)+lambda*x^(2^b), lambda != 0, a<b. Scaling G preserves this family (ratios may change but all are enumerated); output Frobenius cyclically rotates all exponent supports and raises coefficient ratios to Frobenius powers, possibly reciprocating the ratio on reordering. These operations are additive isomorphisms of the output, preserving every evaluation rank. Applying input Frobenius and its inverse output Frobenius fixes exponent support while applying a field automorphism to coefficients. The trace-zero G is stable under Frobenius. Thus:

* The 70 four-monomial support sets reduce to 10 cyclic-shift representatives.
* The 560 disjoint ordered pairs (3-set,2-set) reduce to 70 simultaneous cyclic-shift representatives (the 3-set has no nontrivial rotational stabilizer). For each, the 255 nonzero coefficient ratios reduce to 35 Frobenius orbits. This may overcount equivalent ambients but covers all of them.

There are exactly 2,460 patterns in the checker (10 + 70*35). The [C++ checker](../sims/sparse_mix45.cpp) (blob 5be03d0b976a4af463fde9714bf821a4fed08009) includes the pinned earlier Gabidulin field arithmetic and three-space enumeration (9c63a2a1a1f242f2ce358b94a95ba827fec26428). It uses GF(256)=GF(2)[t]/(t^8+t^4+t^3+t+1), exact 3x3 minors of the 3x4 evaluation matrices, and lists all 11,811 ground three-spaces; for every nonzero ground vector exactly 651 such spaces contain it. Rank less than three corresponds exactly to all four minors vanishing. For rank three the normalized four-minor vector gives the unique K-kernel line.

### No deficient evaluation spaces (2,190 patterns)

For a potential exceptional X, the shortening E_X is a K-line which must lie in every rank-three field candidate D, and also in any additive representation C. If its kernel line occurs for another U, impossible. Otherwise quotient E by E_X, giving K^3. Let b_U, U != X, denote the projected kernel lines of the ordinary three-spaces. For a nonzero x in X the evaluation kernel in this quotient is a K-plane Q_x; it has forbidden directions b_U whenever U contains x. This is the complete forbidden set within Q_x: if a kernel representative for some other U vanishes on x, choose a three-space through x inside its ground kernel, so its K-kernel line is the same. The code need only enumerate the 650 ordinary three-spaces through x. The 1,507 Frobenius-orbit representatives of X cover all 11,811 cases.

For a K-linear field candidate D, D/E_X is a K-plane in K^3. Its intersection with each Q_x must be a K-line, not the entire Q_x since Q_x contains forbidden lines. For distinct x,y in X these intersection lines are distinct: Q_x and Q_y are distinct because evaluation on their binary two-space has K-rank two, and Q_x intersect Q_y is forbidden by any ordinary three-space containing x and y. Hence taking two allowed lines on different Q_x gives the unique candidate K-plane.

The program selects two small allowed sets (at most 32 points each) without a GF(16)-subline. These conditions also ensure direct additive-to-field rigidity via the earlier rank-eight small-linear-set lemma, but are unnecessary for enumerative completeness once Section 1 is applied. The faster subline test is exact: a projective GF(16)-subline through two points a,b maps under a->infinity,b->0 to a scalar coset of GF(16)^* together with zero and infinity. A nonzero ratio z identifies its coset by z^15. Among an allowed set of N<=32 points, the first N-15 points include at least two points of any 17-point subline, so test all pairs there and count the 15 other points with equal fifteenth power. No interpolation fallback was needed. Enumerate each pair of allowed lines, take the cross product normal, lift this normal to E (annihilating E_X), and test against every ordinary kernel vector. A normal vanishing on any of them is invalid. All 914,743,969 field-plane candidates fail.

### Exactly one deficient evaluation space (202 patterns)

This is the unique possible X. Evaluation rank at X must be two: if less, any binary two-space inside X has rank below two and extends to another deficient three-space, contradiction. Thus E_X is a K-plane. A K-linear rank-three candidate must contain some K-line ell of E_X by the dimension formula. Enumerate all 257 projective lines ell of E_X using Gaussian elimination of the exceptional evaluation matrix. Skip any line already forbidden by an ordinary three-space. Quotient E by ell and repeat the two-local-plane search above, now without a size or subline condition. Again evaluation on any binary two-space inside X has rank two because it extends to an ordinary three-space. The intersection of its two local planes is the line E_X/ell, forbidden by an ordinary three-space containing that binary two-space. Thus all candidate field hyperplanes are covered. All 14,339,459 field-plane candidates fail.

### More than one deficient evaluation space (68 patterns)

Impossible immediately since a subcode cannot have higher evaluation rank than the ambient and AU has only one deficient three-space.

### Exact totals and reproduction

All 2,460 pattern indices were covered exactly once. The zero-defect cases give 202,532 repeated exceptional orbit representatives and 3,097,798 local tests (summing to 2,190*1,507). All local tests found two suitable sets, and none had a surviving field plane. The single-defect cases gave 2,918 forbidden exceptional lines and 48,996 tested lines (summing to 202*257), and no surviving field plane. Total field-plane candidate tests: 929,083,428. Every count uses exact field operations; the earlier Gabidulin census is recovered at pattern 0. No result depends on sampling.

From the dossier directory:

    g++ -O3 -march=native -std=c++17 sims/sparse_mix45.cpp -o /tmp/sparse_mix45
    /tmp/sparse_mix45

The program accepts half-open pattern ranges as its first two arguments for parallel disjoint shards; full range is [0,2460). The run covered the rank-three cases in parallel 80-pattern shards and separately all 202 single-defect cases after extending the checker to that branch. The current source has both branches and asserts no survivors or unresolved fallback. The main full-field spectrum does not rely on this smaller census; conversely Section 3 and the general trace-hyperplane proof independently exclude all additive subcodes of the specified sparse families without invoking A87's larger census.

## Remaining frontier

The genuinely irreducible width-eight problem is open, including codes with K-hull dimension at least five and K-core dimension at most one for every output field structure. Neither this field-hull result nor the finite checks prove that scalar shortening pencils force a four-dimensional field hull. Independent review and outside-literature priority remain pending. No new original-problem count.
