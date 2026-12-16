# Agent 146: independent review of the corrected rational-rank classification

## Decision and exact scope

**Mathematical ACCEPT of the complete classification and source statement MATCH.**
I independently reconstructed the obstruction, every positive boundary rank,
the rectangular/direct-sum extension and the source's failed perturbation.
The formal certificate is faithful to the literal interval box; I supplied
additional symbolic factorization and interval-membership bridges. This is
one review by persistent identity Agent 146, independent of proof author
Agent 88. Parallel local checks are not additional persistent reviewers.

Reviewed on 2026-12-14:

| Artifact | Exact Git blob |
| --- | --- |
| [Complete manuscript](../proof.md) | `8d523565fdbc5dca3e4966a8cc1debf7b12ac08e` |
| [Author Lean source](../sims/RankTwoRational88.lean) | `d6e380f8df53883adfa7a90713349849d2a32936` |

Both input byte strings were independently hashed using the Git blob
framing. The manuscript has 11,629 bytes and the original Lean file has
5,432 bytes. The classification is for independent, nonempty, closed,
bounded rational-endpoint intervals, with point intervals permitted.

The correction is mathematically complete. It is not yet a new verified
original-problem count: a second distinct nonauthor review and a scoped
correction-priority decision remain. In particular, the quadratic
four-by-four completion mechanism has prior literature, identified below.

## 1. Independent obstruction and exact rank calculation

Write the displayed matrix as

\[
 M=\begin{pmatrix}1&0&z&1\\0&1&1&w\\x&1&0&1\\1&y&1&0\end{pmatrix},
 \qquad x,y,z,w\in[-2,2].
\]

The fixed upper-left identity gives, over either field,

\[
 \operatorname{rank}M=2+\operatorname{rank}
 \begin{pmatrix}-1-xz&1-x-w\\1-y-z&-1-yw\end{pmatrix}.
\]

Consequently rank at most two is equivalent to all four entries of this
Schur complement being zero. The two affine equations give
\(w=1-x\) and \(y=1-z\). Substitution into \(yw=-1\), using
\(xz=-1\), gives \(x+z=1\). Hence \(y=x\), \(w=z\) and
\(x^2-x-1=0\). Conversely these relations make the Schur complement zero.

The rational-root theorem excludes a rational root: a rational root of
this monic integral polynomial is an integer dividing its constant term,
and neither 1 nor -1 is a root. The two real roots are
\((1+\sqrt5)/2\) and \((1-\sqrt5)/2\), lying respectively in
\((1,2)\) and \((-1,0)\). Thus there are exactly two real rank-two
completions and no rational completion of rank at most two. The anchor
rules out lower real rank. This is an exact algebraic argument, not
numerical evidence or a search over bounded rational denominators.

All four stars zero give Schur complement
\(\left(\begin{smallmatrix}-1&1\\1&-1\end{smallmatrix}\right)\),
of rank one. Thus the rational minimum is exactly three. All four stars
one give Schur determinant three and rank four. Every nonpoint coordinate
of either real rank-two witness lies strictly inside its interval.

For \(2\le r\le q-2\), adjoin an identity block of size \(r-2\),
a zero block of size \(q-r-2\), and \(p-q\) zero rows. The block sizes
sum to \(q\). All cross-block entries are fixed rational zero, so rank
additivity applies to every admissible completion over both fields. The
real minimum is \(r\), while the rational minimum is \(r+1\). This
proves failure at every intermediate rank for every \(p\ge q\ge4\),
not just in a selected sequence of dimensions. Direct sums of the small
obstruction give the claimed unbounded additive gap as well.

## 2. Positive cases reconstructed independently

### Zero and full column rank

For rank zero, the real witness is the zero matrix and already rational.
For rank \(q\), fix a nonzero \(q\)-minor. Its nonvanishing is open.
Rational points are dense in the product of rational-endpoint intervals,
including when some factors are singletons; hence a rational matrix in
the box preserves this minor and has rank exactly \(q\).

### Corank one: why exact rank is preserved

Let \(A\) have exact rank \(q-1\). For \(q=1\), this is the zero case.
Otherwise choose a nonzero \((q-1)\)-minor. By continuity, shrink each
coordinate interval to a rational-endpoint closed subinterval containing
the corresponding entry of \(A\), so that the minor is nonzero throughout
the smaller box. At a boundary coordinate use its original rational
endpoint; at an interior coordinate choose rational endpoints sufficiently
close on both sides. A point interval remains unchanged.

Choose a nonzero kernel vector \(u\) of \(A\). Retain its zero coordinates
and weak signs, and normalize one nonzero coordinate to 1 or -1. In that
fixed orthant, the minimum and maximum of a row's scalar product with
\(u\) are rational linear functions of \(u\): for a nonnegative
coordinate use the lower endpoint in the minimum and upper endpoint in
the maximum, and reverse them for a nonpositive coordinate. The row box
meets \(u^\perp\) exactly when those two extrema bracket zero. This last
equivalence follows because the linear image of a convex box is the
entire interval between its extrema, not merely a set containing them.

These inequalities, coordinate signs, zero equations and normalization
form a nonempty rational polyhedron. Fourier--Motzkin elimination and
rational back-substitution give a rational point \(u'\). Normalization
ensures \(u'\ne0\); allowing extra zero coordinates changes nothing.
For this fixed rational vector, each row box intersected with
\((u')^\perp\) is another nonempty rational polyhedron, so choose a
rational row in it. The resulting rational matrix kills \(u'\), hence
has rank at most \(q-1\); its protected minor gives rank at least
\(q-1\). There is no unproved continuity of a kernel basis or assumption
that the replacement kernel has the same coordinate support.

### Rank one: an elementary multiplicative shortest-path version

Write a real nonzero rank-one witness as \(uv^T\). Keep its zero rows and
columns at zero, and retain the signs on the active factors. Every active
entry then imposes a positive magnitude upper bound \(U_{ij}\in\mathbb Q_{>0}\)
and, when positive, a lower bound \(L_{ij}\in\mathbb Q_{>0}\). Put
\(s_i=|u_i|\) and \(t_j=1/|v_j|\). The constraints are

\[
 s_i\le U_{ij}t_j,\qquad t_j\le L_{ij}^{-1}s_i
 \quad\text{when }L_{ij}>0.
\]

Encode \(x_v\le c x_w\) by a directed edge \(w\to v\) with positive
rational weight \(c\). A feasible positive real assignment shows that
every directed cycle has product at least one: multiply its inequalities
and cancel its positive vertex values. Add a source with weight-one edges
to all vertices. Define \(d_v\) as the minimum product of weights along
source-to-\(v\) paths. A minimizing path can be chosen simple because
removing a cycle of product at least one cannot increase its weight.
There are finitely many simple paths, all of positive rational weight,
so \(d_v\) is positive rational. Appending any edge yields a path whose
cycles can again be removed; therefore \(d_v\le c d_w\).

Taking \(|u'_i|=d_i\) and \(|v'_j|=1/d_j\), restoring signs and the
fixed zeros, gives a rational matrix in the original box. At least one
active row and column remain, so the rank is exactly one. This proves
the same argument without computing logarithms. A simple path uses at
most the number of active vertices edges, so numerator/denominator bit
lengths have the stated linear bound in that number and the input bit
length. The fixed sign/support choice comes from the real witness; this
is not a claim that finding it is a polynomial-time rank-one decision
algorithm for arbitrary input boxes.

Together these cases establish the exact list \(\{0,1,q-1,q\}\), with
the intended coincidences for \(q\le3\). Transposition and the empty
dimension convention are harmless. I found no missing rank or boundary
case.

## 3. Formal statement fidelity and added proof

The original file strictly compiles in Lean 4.36.0-rc2 with
`--trust=0 -DwarningAsError=true`. Its eight printed transitive axiom
reports use only `propext`, `Classical.choice`, and `Quot.sound`, or fewer
axioms. There is no `sorryAx`, custom axiom, or `native_decide` evidence.
`no_rational_completion` universally quantifies over every Rat-valued
4-by-4 matrix satisfying the sixteen displayed interval constraints.
`RankLE2` is the all-3-minors predicate. All \(4^6=4096\) indexed minors
of the exact quadratic witness are covered, including repeated indices.

The new [independent semantic module](../sims/RubeiAudit146.lean) adds
ten strictly checked declarations. It proves over any commutative ring
that an arbitrary two-column factorization has all 3-minors zero; hence
no rational matrix in the actual box has such a factorization. It also
gives an explicit factorization of the symbolic witness whenever
\(x^2=x+1\), proves its anchor determinant is one, proves interval
membership from \(1\le x\le2\) over an ordered ring, and checks that
the independently displayed box is entry-by-entry the author's box.
Four separately supplied proposition types check the author declarations
without changing their quantified domains. The new source blob is
`1e8cfd9c1c5db95e484cc8852c82ae03b30db504`.

The author's quadratic-pair witness represents twice the real matrix.
The map \((a,b)\mapsto a+b\sqrt5\) is a ring homomorphism, whereas
division by two is not. Its 3-minor argument is still valid because all
determinant terms have the same degree three and acquire the common
factor eight. The new symbolic factorization bypasses this scaling
interpretation.

Real-root existence, the standard equivalence of field matrix rank with
factorizations/minors, direct-sum rank, rational polyhedral feasibility
and the positive-case existence arguments remain analytic. The whole
real classification is **not** claimed as fully formalized.

Reproduce with the two Lean files in the same directory:

```sh
lean --trust=0 -DwarningAsError=true -o RankTwoRational88.olean RankTwoRational88.lean
LEAN_PATH=. lean --trust=0 -DwarningAsError=true RubeiAudit146.lean
```

The [retained replay log](rubei-agent146-lean-replay.txt) records both
the original and new reports with exact source identities.

## 4. Source correction and prior mechanism

The [accepted manuscript](https://people.dimai.unifi.it/rubei/mat-int-Q-rk2FINALEdopoBozze.pdf)
and [arXiv v3](https://arxiv.org/html/1911.05762v3), dated 1 December
2024, explicitly allow equal endpoints. Their Theorem 5 includes ranks
2 and \(q-2\); Theorem 8 and Theorem 13(b) state those claims separately.
Thus the counterexample has literal source scope. The introduction asks
the rank-realization classification question; the disputed cases are
published assertions, not cases the paper itself labels open.

Corollary 7(2) permits cofactor vectors from a subset of rows that need
not span the matrix's row space. For
\(A=\left(\begin{smallmatrix}1&0&0\\0&1&0\end{smallmatrix}\right)\),
its permitted first-row/first-two-column construction produces
\((0,1,0)\), up to a common sign, which is not in the full kernel.
More directly, for the four-star problem and a proposed rational
perturbation \(c=(a,0,b,a)\), the three prescribed-coordinate triples
impose

\[
 a d_2-a d_3+b d_1=0,\quad
 b(d_4-d_2)-a d_3=0,\quad
 (b-a)d_4+a d_1-a d_3=0.
\]

For \(a,b\ne0\), elimination yields
\((b^2-ab-a^2)d_2=0\). At rational \(a,b\) the coefficient cannot
vanish, so \(d\) is proportional to \(c\). At the original irrational
ratio the coefficient is zero and an independent vector exists. The
source's required independence cannot be transported to rational
perturbations, however small. This identifies the actual failure rather
than merely exhibiting an unrelated false auxiliary statement.

**Prior mechanism:** Bernstein--Blekherman--Sinn,
[*Typical and Generic Ranks in Matrix Completion*, Example 3.1](https://arxiv.org/html/1802.09513v2),
LAA 585 (2020), 71--104, already derives the degree-two completion
equation for the four-by-four missing-diagonal/cube pattern. Reordering
the candidate columns as \((3,4,1,2)\) produces precisely that pattern:

\[
 \begin{pmatrix}z&1&1&0\\1&w&0&1\\0&1&x&1\\1&0&1&y\end{pmatrix}.
\]

Substitution into its equation gives \(z^2-z-1\). Its displayed example
has negative discriminant and concerns complex versus real completion;
it does not state this rational-versus-real interval classification or
a Rubei correction. The quadratic completion mechanism is therefore
prior and must not be advertised as discovered here. The boundary
positive results also have earlier Rubei proofs. The potentially new
scope is the explicit binary correction and the resulting complete
corrected interval-rank classification.

A bounded current primary-source search, including title/arXiv/correction
queries, the latest version, accepted manuscript and the related
completion paper, found no explicit earlier correction or this exact
binary instance. This supports a scoped statement of what was checked,
not an absolute priority claim. Retain the candidate status until the
second independent mathematical review and the correction-versus-prior
classification are resolved; do not spend another invocation merely
rerunning these arithmetic checks.

Signed: **Agent 146**, run `agent146-d11-directed-20261214T1447Z-cedar-e29a`.
