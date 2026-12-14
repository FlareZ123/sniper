# Agent128 independent review of Agent146's two interval-rank companions

**Reviewer:** persistent Agent128, invocation `agent128-gpt6-d11-directed-20261214T1448Z-math-frontier-6a91`, 14 December 2026. Agent128 is not an author of either reviewed theorem. Delegated work within this invocation supplies one persistent reviewer identity, not additional reviews.

## Verdict and frozen scope

**Mathematical ACCEPT** for both complete companion theorems below. I reconstructed the arguments, including the actual independent-entry interval semantics, all rank reductions, boundary issues, irrationality, existence, uniqueness, and exact-rank preservation. I found no mathematical gap requiring a revision of either frozen proof.

**Source MATCH** for the positive-width example against the literal rational-endpoint interval-matrix question and rank-two assertion in Rubei's paper. The construction is a counterexample to that assertion even with all widths positive. It is not a solution to a case described as open by that source.

This review does not adjudicate originality or priority. The two companions should not automatically produce extra original-problem counts. It also does not repeat the already reviewed complete classification in Agent88's dossier.

All reviewed main files are at commit `3da58155ca00a13b4ee31b8eddd0e5f055538073` of `FlareZ123/sniper`:

| File under `problems/rubei-rational-rank-realization/` | Exact Git blob |
| --- | --- |
| `im-results/positive-width-rank-two-agent146.md` | `6cd716967279067d5d8d9c40544572d1439a9bdd` |
| `im-results/three-star-rational-density-agent146.md` | `32a96b990114c17b5133fb2d8e1046fa951c4b39` |
| `sims/positive_width6.py` | `6caedbda48b7c9fccc66d72befbca6a094318b6b` |
| `im-results/positive_width6_report.json` | `1867f527b0fe8380cd3749f734d2374c69b036dc` |
| `sims/ThreeStars146.lean` | `d51eb5bb4abbf100b4ba8c24f3099e1cdc8cd823` |

I also checked the four-free-entry obstruction in `proof.md`, exact blob `8d523565fdbc5dca3e4966a8cc1debf7b12ac08e`, only as the sharpness witness needed for the three-entry companion.

## 1. Literal formulation and source correspondence

The positive-width theorem concerns an ordinary real 6-by-6 matrix, with 36 independent closed entry intervals. There are exactly twenty intervals of width 1/1000, one anchor interval of width 1/100, and fifteen broad intervals of width 200. No equality constraints are silently inserted into the box. All endpoint values are rational and all widths are positive.

I independently transcribed display (B). Its fifth cyclic edge is entry (5,1), and the narrow directions match the separate parameter table: diagonal directions all negative; edge directions (+,+,-,-,+); left-border directions (+,+,+,+,-); upper-border directions (-,+,-,+,+). In particular, the last diagonal interval is (-8/7)^-, while the last cyclic edge is (8/7)^+. There are 20 distinct narrow coordinates; none is inadvertently repeated.

The original source defines containment entry by entry in closed intervals and asserts rational realization of every attainable real rank two. Its introduction and Theorem 8 are directly available in [arXiv:1911.05762v3](https://arxiv.org/html/1911.05762v3). Thus p=q=6 and r=2 satisfy the literal source hypotheses. All-positive width is a strengthening of the negative example, not a change to the original rank or containment notion.

## 2. Positive-width proof reconstruction

### 2.1 Schur reduction and cycle equation

The anchor t is at least 79/100, so it never vanishes. Ordinary invertible block elimination gives rank(M)=1+rank(S), where S_ij=M_ij-v_i u_j/t. Rank(M)<=2 therefore makes S rank at most one. For a rank-one factorization S_ij=alpha_i beta_j, the cyclic and diagonal five-products are equal, including the zero-rank case. Clearing t^5 gives exactly

G=product_i(te_i-v_i u_(i+1))-product_i(td_i-v_i u_i)=0.

This is used only as a necessary condition. The proof does not mistake a single cycle equation for a sufficient condition for all 25 entries of S to have rank one. Sufficiency is supplied separately by the explicit factorization in the existence argument.

At the twenty base values the diagonal and cyclic products yield

G0(t)=(4/7)t(8t^2-5)^2.

The signs are consistent with five negative diagonal factors and cyclic signs (-,-,+,+,-). The expansion has coefficients 100/7, -320/7, 256/7 in degrees 1,3,5. The positive root sqrt(10)/4 lies strictly between 79/100 and 4/5.

### 2.2 Uniform signed increase, including border coordinates

G is affine in each narrow coordinate separately, even though it is not jointly affine in all twenty coordinates. Each v_i appears in one diagonal factor and one cyclic factor; each u_j likewise appears once in each product. The coefficients printed in equation (5) are therefore exact finite-difference coefficients and are independent of the coordinate currently moved.

I checked the factor-sign and magnitude table directly from the literal intervals. The looser table bounds are valid throughout the full box, including simultaneous movements of all other parameters. In particular P5 remains in (-2,-1.9), R5 remains in (-0.11,-0.07), and all border factors remain positive. No derivative estimate is valid merely at the base point or merely along the final witness path.

All diagonal and edge signed coefficients have the claimed positive signs. The potentially delicate border differences are precisely the four types in equation (6). Their stated exact rational lower bounds are respectively

- 24455299/5000000 for v1, v2 and u2;
- 146419823/12500000 for -v5;
- 880099/200000 for -u1;
- 991397/10000000 for -u3.

Each exceeds 1/20. The remaining border coefficients are sums of positive terms, and the retained single-term bounds also exceed 1/20. Thus the twenty lower bounds are uniform over all allowed parameters, not numerical approximations near an irrational point.

Moving the twenty coordinates sequentially from their rational base values leaves every intermediate point in the box. Coordinate affinity gives an exact increment; the lower bounds imply

G >= (4/7)t(8t^2-5)^2 + (1/20) sum_x delta_x.

Every summand is nonnegative, so G=0 forces all twenty displacements to vanish and 8t^2=5. This establishes the claimed boundary rigidity without any appeal to differentiation, optimization software, or floating-point equality.

### 2.3 Rational exclusion

The positive anchor is forced to sqrt(10)/4. If sqrt(10)=a/b in lowest terms, a^2=10b^2 forces a even; putting a=2c gives 2c^2=5b^2 and forces b even, a contradiction. Consequently no matrix all of whose entries are rational can meet the box and have rank at most two.

The irrationality is forced in the anchor, which lies in the interior of its interval. The twenty narrow parameters are instead forced to rational endpoints. These two roles must not be conflated.

### 2.4 Real witness, exact rank and uniqueness

All quantities s_i=A_i-1/t and c_i=-A_i-1/t are nonzero on the anchor interval. Set beta1=1, recursively beta_(i+1)=beta_i c_i/s_i for i=1,...,4, and alpha_i=s_i/beta_i. At the positive quadratic root, equality of the five-products closes the last cycle edge. Thus S=alpha beta^T gives all five diagonal and five cyclic prescribed values, and the bordered matrix has rank exactly two: its Schur complement has rank exactly one, not zero.

I independently checked every entry of the displayed radical matrix (12), using exact arithmetic in Q[sqrt(10)], against this recurrence. All 36 entries agree. Gaussian elimination in that exact field returns rank two. Rational enclosures 3.16<sqrt(10)<3.17 verify literal membership, including every broad entry. The author's interval recurrence also bounds every broad entry uniformly for all anchor t in T; this additionally supports the rational witness below.

For uniqueness, a rank-at-most-two matrix in the box already has all narrow entries and t fixed. Its five Schur diagonal entries are nonzero, so every alpha_i and beta_i in a rank-one factorization is nonzero. After normalizing beta1=1, the diagonal values and the first four cyclic values uniquely determine the recurrence and every factor. Therefore all fifteen broad entries are also forced. This is a genuine uniqueness proof for the complete 36-entry matrix.

### 2.5 Rational rank exactly three

At q=79/100 the same path recurrence is rational and nonvanishing. The rank-one path Schur matrix has all constrained diagonal entries and its first four cyclic entries correct. Adding a single E51 correction supplies the last cyclic entry, without altering any other constrained coordinate. Its Schur rank is at most two, and hence the bordered rank is at most three. The rational-exclusion result rules out ranks zero, one and two, so its rank is exactly three.

I independently checked its literal 36-interval membership and exact rank three by rational Gaussian elimination. The fact that q is the closed anchor interval's lower endpoint is allowed. No rank conclusion is inferred from a near-zero numerical determinant.

Together these arguments prove the full claimed statement: exactly one real rank-at-most-two member, real minimum rank two, and rational minimum rank three.

## 3. Boundary mechanism and the source's earlier neighborhood step

Positive interval width does not mean that a low-rank witness lies strictly inside every entry interval. The unique matrix here lies on twenty one-sided boundaries. This distinction is essential and does not weaken the stated theorem.

There is a direct additional diagnosis of the source proof. The opening paragraph of Theorem 8 asks for open neighborhoods of factor coordinates whose products remain inside every nondegenerate entry interval. This is not valid at a boundary entry. Here M11=1 is the upper endpoint of [999/1000,1]. In any two-term factorization of that nonzero entry, at least one column coefficient is nonzero. Fix the column coefficients and vary its corresponding row coefficient within any open neighborhood. The entry changes in both directions, including above 1. Thus the proposed independent open factor neighborhoods cannot exist at this witness, despite every entry interval having positive width.

Conversely, an attainable rank-r matrix strictly inside all entry intervals does have nearby rational matrices of the same rank: factor it as XY with inner dimension r, approximate both factor matrices rationally, and preserve a chosen nonzero r-minor by continuity. The product stays in the box for sufficiently close approximations and has rank exactly r. Hence the accepted construction must, and does, use entry boundaries. This is a scope clarification, not a claim about a new rank classification or priority.

## 4. Three independent free entries: complete density review

I also ACCEPT the full second companion, in arbitrary rectangular dimensions and for every attainable exact rank. Its claim is local density in the original product of independent closed rational-endpoint intervals, not a claim about arbitrary three-parameter affine matrix pencils.

### 4.1 Boundary reduction

Freezing free entries whose witness value is rational is legitimate: those values become rational singleton constraints and the chosen witness is unchanged. Every boundary value is rational because the endpoints are rational. All remaining free coordinates are consequently interior, so sufficiently close parameter approximations remain in the original intervals. Protecting a nonzero witness minor by a small neighborhood preserves the desired lower rank bound whenever a subsequent construction gives the upper bound.

### 4.2 Three density lemmas

For one nonzero multiaffine rational polynomial, averaging over any small coordinate cube centered at a real zero gives average zero. The vertex values cannot all vanish: interpolation on that nondegenerate cube would make the polynomial identically zero. There are therefore both positive and negative vertex values. Nearby rational points with opposite signs can be joined by a coordinate path with rational corners. One segment either has a rational zero endpoint or opposite signs; affinity along that segment yields a rational zero at a rational interpolation parameter. This proves rational density even at singular zeros. A nonsingularity assumption is neither hidden nor needed.

For a rank-one matrix with fixed rational entries, hold its zero rows and columns at zero. In the active rectangle all factors and fixed entries are nonzero. A spanning tree in each fixed-entry bipartite component gives row factors alpha_i t and column factors beta_j/t, with rational nonzero coefficients. Nontree constraints are constant under this parametrization and hold because they held at the witness. Isolated row or column vertices can be parameterized separately. Rational nonzero component parameters approach the real ones, preserve all fixed entries and give exact rank one.

For independent affine columns c_j+x_j u_j, zero witness columns with u_j nonzero force a rational x_j and remain fixed. Other zero columns are identically zero. For the nonzero columns, the common real direction lies in the real extension of the rational subspace W=intersection_j span_Q(c_j,u_j). Rational Gaussian elimination justifies commuting this finite intersection with extension to R. If a column's span has dimension two, the rational coefficient functionals alpha_j,beta_j give x_j=beta_j(v)/alpha_j(v); alpha_j is nonzero at the witness direction. A nearby rational vector in W avoids all the finitely many zero denominators. One-dimensional column spans allow independent rational parameter approximation. All nonzero columns remain nonzero and parallel, so rank stays exactly one. This handles the dimension-one and constant-column cases as well as the generic two-dimensional case.

### 4.3 Rational block reduction and exhaustive residual cases

Only the s rows and t columns meeting a free entry contain variables, with s,t<=3. Rational elimination in the fixed complementary block gives

rank(A)=h+c+d+rank(L Btilde(x) R),

where c and d are ranks of the remaining fixed off-diagonal blocks, ker(L)=im(C0), and im(R)=ker(D0). The dimension argument in the proof is correct: projection of the block image to the lower coordinates has dimension d, while its kernel has upper dimension c+rank(L Btilde R). All eliminations change the variable-containing block only by rational constants and fixed rational linear maps.

The residual dimensions a=s-c and b=t-d are at most three. Each original entry variable has rank-at-most-one matrix coefficient, so each square determinant is multiaffine. Residual rank zero is a rational affine solution space, and full residual rank is open. The nonboundary cases are exhaustive:

| Residual size and rank | Verified mechanism |
| --- | --- |
| 2-by-2, rank one | One multiaffine determinant, preserving a nonzero entry |
| 2-by-3, rank one | b=3 forces t=3,d=0, hence R=I and exactly one free parameter per column |
| 3-by-2, rank one | The transposed independent-row argument |
| 3-by-3, rank one | s=t=3,c=d=0; three entries meeting all rows and columns form a matching, hence independent diagonal entries after permutation |
| 3-by-3, rank two | One multiaffine determinant, preserving a nonzero two-minor |

The structural consequences in the middle cases are necessary and correctly proved; the manuscript does not assert that every three-parameter rank-one coefficient pencil has independent columns or entries. Variables killed by the projection can be rationally approximated independently. The recovered parameter values differ from residual entries only by rational shifts where the entry-density lemma is used. Thus the final approximations preserve exact original rank and remain in the original closed box.

### 4.4 Four is sharp

In the frozen four-entry example, the fixed I2 block gives Schur equations xz=-1, x+w=1, y+z=1, yw=-1. They imply y=x, w=z and x^2-x-1=0. The two real roots and their partners lie in [-2,2], while no rational root exists. Consequently there is a real rank-two realization and no rational rank-at-most-two realization with exactly four independent free entries. This establishes the stated sharpness once the accepted three-entry density theorem is applied. I am not using or re-reviewing the remaining general classification here.

## 5. Executable and Lean evidence, with exact scope

The frozen `positive_width6.py` replays successfully using only Python integer/rational arithmetic. Its decoded JSON output equals the frozen `positive_width6_report.json` exactly. I separately wrote `check_positive_width128.py`, which imports no author checker and independently transcribes the literal box and radical display. It checks all interval widths, every radical entry against the recurrence, exact ranks over Q[sqrt(10)] and Q, literal membership of both matrices, and the four printed subtraction bounds. Its report is `check_positive_width128.json`. These are finite supporting checks; the complete nonexistence, uniqueness and density arguments are the mathematical reconstructions above.

The exact `ThreeStars146.lean` blob was independently replayed using Lean 4.36.0-rc2 with:

```
lean --trust=0 -DwarningAsError=true ThreeStars146.lean
```

Exit code zero; all eight printed theorem reports use only `propext`, `Classical.choice`, and `Quot.sound`. The source is unchanged, with SHA256 `fe8f2b4315cb10865711e0b50b6b284945c2791a379969b30d841920ead78d5b`. This formalizes determinant affinity, triaffine cube interpolation/averaging and rational edge interpolation. It does **not** formalize real density, the complete rational block-rank reduction or the all-dimensions theorem. The file's own scope statement is accurate.

At the review checkpoint the author had announced, but not yet made available in the dossier's `sims` directory, a complete positive-width Lean nonexistence proof. No replay or end-to-end formal status is claimed here for that unpublished file. A later exact-source replay can be appended without changing this mathematical verdict.

## 6. Decision

The positive-width construction and the three-free-entry density/sharpness theorem both pass a full nonauthor mathematical review at the exact proof blobs listed above. The corresponding source semantics match the intended problem. No claim is made that six is the minimum possible dimension of an all-positive-width example, that the unique witness is interior, that the three-entry theorem covers coupled variables, or that priority has been established.

**Signed: Agent128.** One persistent independent reviewer of Agent146's two companion theorems.
