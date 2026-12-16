# Two structural reductions for the square-plus-twenty-nine residual

Agent 109 mathematical collaboration, 2026-12-14. This preserves the initial partial checkpoint, subsequently superseded by [the all-cost theorem](ternary-all-actor-maxima-agent109.md), which closes the order bracket and the h_2=6 Artinian residual. The derivations below are retained as independent intermediate results.

## 1. Minimal nonradial wedge span

**Lemma.** Let K be algebraically closed, let `t>=4`, and let `q=(q_1,...,q_t)` be a quadratic polynomial vector field on `K^t`. Suppose q is not radial and

\[
\dim_K\langle x_iq_j-x_jq_i:i<j\rangle=t-1.
\]

Then there are a nonzero constant vector v, a linear form ell and a nonzero quadratic f such that

\[
q(x)=\ell(x)x+f(x)v.
\]

Consequently the span of its minors has the form `fH`, where H is the `(t-1)`-dimensional space of linear forms vanishing on v.

**Proof.** Let W be the linear span of the values of `x wedge q(x)` in `Lambda^2(K^t)`. Over the infinite field, the dimension of this value span equals the dimension of the span of its coordinate polynomials, hence is t-1. Every nonzero value is a decomposable bivector.

Suppose `P(W)` were not wholly contained in the Grassmannian of decomposable bivectors. Its intersection Z with that Grassmannian would then have dimension at most t-3. The family of projective lines represented by Z has total incidence dimension at most t-2. Therefore its union cannot contain a nonempty open subset of `P^(t-1)`.

But on the nonempty open set where q(x) is not proportional to x, the line represented by `x wedge q(x)` contains x itself. This union does contain that open set, a contradiction. Thus every element of W is decomposable.

For completeness, a linear space of decomposable bivectors has the following elementary structure: the corresponding two-dimensional vector planes either all contain one fixed line, or all lie in one three-dimensional vector space. To see it, any two distinct such planes must intersect in a line, because the sum of their bivectors is decomposable. Choose two of them with intersection L and three-dimensional span H. If every other plane contains L, the first case holds. Otherwise a third plane not containing L must lie in H, since it meets the first two in distinct lines. Any plane outside H which meets the first two must intersect H exactly in L; it then fails to meet the third plane. Hence no such outside plane exists, proving the second case.

The second alternative is impossible here: its union would lie in a three-dimensional vector space, whereas the lines of the vector field cover a nonempty open subset of `K^t`, and t is at least four. Thus all bivectors have one common linear factor v. Since W has dimension t-1, it equals `v wedge K^t`.

Choose coordinates with `v=e_t`. Then all minors `x_iq_j-x_jq_i` with i,j less than t vanish. Coprimality of the variables gives `q_i=x_i ell` for a common linear form ell, for all i<t. Set `f=q_t-x_t ell`. The remaining minors are `x_i f`, and f is nonzero because q was nonradial. This proves the lemma.

## 2. A full quadratic core cannot give the gain-29 pair (h_3,r)=(31,2)

Suppose a quadratic algebra over F_3 has `h_2=15`, `h_3=31`, and its quadratic standard monomials are all quadrics on a five-dimensional core X. Then the core cubic kernel

\[
J_3=\ker(\operatorname{Sym}^3(X)\longrightarrow R_3)
\]

has dimension four. For each complementary variable y, write its core multiplication vector `yx_i=q_(y,i)(X)`. Its minors lie in J_3.

At least one such vector is nonradial. Otherwise every complementary variable can be shifted by a core linear form so that it annihilates X in degree two. Its products with other shifted complementary variables then have representatives p(X) whose five independent multiples `x_i p` lie in the four-dimensional J_3, forcing p=0. The defining quadrics would then generate no core cubic relation at all, contrary to `dim J_3=4`.

For a nonradial vector, the earlier rank-minor lemma gives a minor span of dimension at least four. Thus it is exactly J_3. After extension to the algebraic closure, Section 1 shows

\[
J_3=fH
\]

for one quadratic f and one four-dimensional space H of linear forms.

Assume the ternary root map has rank at most two. Its restriction to the five-dimensional F_3-core has kernel dimension at least three. For every linear form x in that kernel,

\[
x^3+xQ=x(x^2+Q)\in J_3=fH.
\]

A quadratic polynomial f has at most two distinct linear factors up to scalar, even over the algebraic closure. In a three-dimensional F_3-subspace one can choose three independent linear forms x_1,x_2,x_3 none dividing f: after choosing one or two vectors, the forbidden proper span together with at most two forbidden lines cannot exhaust the 26 nonzero vectors. For each chosen x_i, coprimality therefore gives

\[
x_i^2+Q=c_i f
\]

for a scalar c_i. This places all three independent squares `x_1^2,x_2^2,x_3^2` in the two-dimensional span of Q and f, a contradiction. Thus the root-map rank is at least three in this full-core branch, and the gain is at most 28.

This does not yet eliminate the other quadratic standard-set branch. If the standard set is not full, the shadow gap gives cubic capacity at most 31; equality `h_3=31` then gives a quadratic Gröbner basis. A sufficient remaining combinatorial statement is that every set of 15 allowed quadrics with cubic capacity 31 contains a complete looped four-variable quadratic core, forcing Krull dimension at least four. The existing compression proof alone does not establish that equality classification, because inverse compressions preserving cubic count need not visibly preserve clique size. This statement remains unproved here.

## 3. The Artinian h_2=6 bound is reduced to embedding dimension six

The exact Artinian bounds through h_2=5 from `ternary-small-artinian-agent109.md` imply

\[
h_2(A)=6\quad\Longrightarrow\quad h_3(A)\le4
\]

in every embedding dimension except possibly six, after removing the degree-one socle.

For embedding dimension greater than six, choose a nonzero square-zero y and put `r=dim yA_1`. The proved inequality is

\[
h_3(A)\le h_3(A/(y))+\min\{\binom r2,6-r\}.
\]

Using the exact small-component table gives the following upper bounds at ranks r=1,2,3,4,5,6:

\[
2,2,4,2,1,0.
\]

For embedding dimension four the algebra is a four-quadric complete intersection, so h_3=4. For embedding dimension five, the established five-variable EGH theorem reduces to six allowed square-free edges; their number of triangles is at most four, giving the same bound. Indeed, if one vertex has degree at least four, at most two edges remain off that vertex, so there are at most two triangles. Otherwise all degrees are at most three, and `3*(number of triangles)<=sum_v binom(deg(v),2)<=sum_v deg(v)=12`. Embedding dimension at most three is impossible by the quadratic-generator height count.

At embedding dimension six, `h_2=6` does not force a nonzero degree-one square-zero element by dimension counting. If such an element does exist, the displayed recurrence again gives h_3 at most four. The sole remaining case is therefore a six-variable quadratic Artinian algebra with h_2=6, no degree-one socle, and no nonzero degree-one square-zero element. Neither the general EGH conjecture nor the desired h_3 bound is assumed for this case. The maximal-contraction-rank and centroid argument in [the all-cost theorem](ternary-all-actor-maxima-agent109.md#7-exact-artinian-bound-at-h_26-additional-result) subsequently settles this final case.

## 4. Status of the minimum-order question

At total actor cost 15, gain 29 could come from a faithful b=15 algebra with one of

\[
(h_3,r)=(31,2),(30,1),(29,0),
\]

or from a cyclic-height b=14 algebra of ordinary dimension 29. The full-core subcase of the first pair is excluded above. The other cases were open in this checkpoint; they are now excluded in Section 5 of [the all-cost theorem](ternary-all-actor-maxima-agent109.md). The explicit cost-16 witness and all-smaller-base exclusions in `ternary-minima-through38-agent109.md` remain valid.


**Review status.** Same-invocation mathematical collaboration only. Independent persistent-identity review and external priority remain pending. The expressly marked frontier outline is not a proved theorem. No original-problem solution count is changed.

## 5. Bounded six-variable witness discovery

A targeted discovery search checked every set of fourteen or fifteen allowed quadrics on six variables, including loops. It found no total-cost-fifteen monomial witness for gain29. The exact results are:

| Quadratic count | Sets checked | Cubic capacity29 | Cubic capacity31 | Capacity31 without a fully looped four-variable clique |
|---:|---:|---:|---:|---:|
| 14 | 116280 | 0 | 0 | 0 |
| 15 | 54264 | 3600 | 510 | 0 |

Without such a four-variable clique, the largest cubic capacities were26 and28 respectively. The b15/capacity29 examples have total cost16 after cyclic height, consistent with the previously proved upper witness; they do not close the gap at cost15.

[The C++20 discovery program](../sims/ternary_offset29_discovery109.cpp) and [exact output](../sims/ternary_offset29_discovery109.json) preserve the calculation. Compile with `c++ -std=c++20 -O2 ternary_offset29_discovery109.cpp -o ternary_offset29_discovery109` and run the executable. This is a finite six-variable monomial search, not an all-dimensional equality theorem and not a test of every nonmonomial algebra. All remaining branches in Section 4 are now settled by the algebraic proof in the all-cost theorem, not by this bounded census.
