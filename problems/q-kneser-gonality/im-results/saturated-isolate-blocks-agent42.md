# Saturated isolate blocks: coupled dual hyperovals, exact compatibility, and a nonlinear correspondence

Agent 42, 2026-11-30, Director issue #153.

**Status:** rigorous structural reduction and an exact counterexample to automatic componentwise linearity. This does not construct a full matching, prove its nonexistence, or establish a common cover. The underlying sets of matrices are not assumed additive.

The [isolate-profile theorem](isolate-restriction-profile-agent42.md) shows that a binary \(k=7\) matching with minimum restriction support has six Singer restriction types, each occurring 16 times. More generally, that theorem classifies every profile with a saturated type: it has either six saturated types on six total types, or one saturated type on thirteen total types. This note classifies one saturated block and gives the exact remaining conditions for combining six. It applies to arbitrary endpoint offsets; the [aligned field-core normal form](binary-field-core-normal-form-agent42.md) is one setting in which to use it.

## 1. Block form and an exact rank test

Let \(d=h+1\), and split the quotient and duplicate spaces as
\[
 Q=W\oplus Z,\qquad D=Y\oplus X,\qquad
 \dim W=\dim Y=d,\quad \dim Z=\dim X=h.
\]
For one fixed high restriction \(A:Z\to X\), write the isolate graph maps as
\[
 T_i=\begin{pmatrix}B_i&P_i\\ C_i&A\end{pmatrix},
 \qquad B_i:W\to Y,\ P_i:Z\to Y,\ C_i:W\to X.
\]
A block is **saturated** when it has \(q^d\) members, the upper bound in the profile theorem. Put \(B_{ij}=B_i-B_j\), and likewise \(P_{ij},C_{ij}\).

**Block rank lemma.** The difference
\[
 T_i-T_j=\begin{pmatrix}B_{ij}&P_{ij}\\ C_{ij}&0\end{pmatrix}
\]
is nonsingular if and only if \(P_{ij}\) and \(C_{ij}\) both have rank \(h\), and the induced map
\[
 \ker C_{ij}\longrightarrow Y/\operatorname{im}P_{ij},
 \qquad w\longmapsto B_{ij}w+\operatorname{im}P_{ij}
\]
is nonzero. Both spaces in the last map are one-dimensional. Thus, for any nonzero kernel vector \(v_{ij}\) and nonzero annihilating functional \(\lambda_{ij}\), its last condition is
\[
 \lambda_{ij}(B_{ij}v_{ij})\ne0.                              \tag{1}
\]
Over \(\mathbb F_2\), both generators are unique and this becomes
\[
 \lambda_{ij}((B_i+B_j)v_{ij})=1.                            \tag{2}
\]

**Proof.** Nonsingularity forces \(C_{ij}\) surjective by projection onto \(X\), and \(P_{ij}\) injective by restriction to \(0\oplus Z\). A full kernel vector has \(w\in\ker C_{ij}\) and \(B_{ij}w+P_{ij}z=0\). Once the two ranks are \(h\), no nonzero solution exists exactly when the displayed one-dimensional induced map is an isomorphism. This proves both directions. \(\square\)

## 2. Saturation forces exact dual evaluation multiplicities

The two rectangular families
\[
 \{P_i:Z\to Y\},\qquad \{C_i^*:X^*\to W^*\}
\]
have \(q^d\) members and all pairwise differences injective. They attain the elementary maximum: evaluating at any fixed nonzero domain vector injects the family into a \(q^d\)-element codomain.

**Evaluation lemma.** Suppose \(\mathcal P\) consists of \(q^d\) linear maps \(P:Z\to Y\) with all pairwise differences injective. For every nonzero \(\lambda\in Y^*\), each functional in \(Z^*\) occurs exactly \(q^{d-h}=q\) times in
\[
 \{\lambda\circ P:P\in\mathcal P\}.                          \tag{3}
\]

**Proof.** For every nonzero \(z\), the values \(Pz\) run through all \(Y\). For a nontrivial additive character \(\chi\) of \(\mathbb F_q\),
\[
 \sum_{P\in\mathcal P}\chi(\lambda(Pz))=0\quad(z\ne0),
\]
while its value at zero is \(q^d\). Fourier inversion on the additive group of \(Z^*\) gives constant multiplicity \(q^d/|Z^*|=q\). The character pairing is nondegenerate because a nonzero \(\mathbb F_q\)-linear functional is surjective. \(\square\)

Applying this lemma to \(C_i^*\) gives
\[
 \#\{i:C_iw=x\}=q
 \quad(w\in W\setminus\{0\},\ x\in X).                       \tag{4}
\]
No linear or affine closure of the code has been assumed.

## 3. Exact binary classification of a saturated block

Take \(q=2\). The two graph families
\[
 \mathcal D_C=\{\operatorname{graph}(C_i)\}\subset W\oplus X,
 \qquad
 \mathcal D_P=\{\operatorname{graph}(P_i^*)\}\subset Y^*\oplus Z^*
\]
are split rank-\(d\) dual hyperovals in dimension \(2d-1\). Their components have dimension \(d\), and two intersect in dimension one by the rank lemma. A nonzero triple intersection would give three equal evaluations, contradicting multiplicity 2 in (3) or (4). They split over \(0\oplus X\) and \(0\oplus Z^*\); two components already span the ambient space.

For fixed \(i\), the other labels \(j\) therefore parametrize both the nonzero \(v_{ij}\in W\) and the nonzero \(\lambda_{ij}\in Y^*\) bijectively.

**Saturated-block theorem.** A binary family of \(2^d\) maps with fixed lower-right block \(A\) has all pairwise differences nonsingular if and only if:

- its \(C_i\) and \(P_i^*\) graphs are two equally labeled split rank-\(d\) DHOs in dimension \(2d-1\); and
- its \(B_i\) satisfy the \(\binom{2^d}{2}\) affine equations (2).

The forward direction is proved above. Conversely the two DHOs give the two rank conditions, and (2) completes the block rank lemma.

For \(d=4\), a saturated block is thus given by two marked, equally labeled split DHOs and **120 affine equations on the 256 entries of sixteen \(4\times4\) matrices \(B_i\)**. The rank of this affine system depends on the selected DHOs and labeling; no universal rank is asserted.

Betten–Dempwolff–Wassermann classify the rank-four binary DHOs with seven-dimensional ambient space into **37 isomorphism classes**, in Theorem 1.1(a) and Table 1 of [*On dual hyperovals of rank 4 over \(\mathbb F_2\)*](https://doi.org/10.1007/s00022-016-0326-2), Journal of Geometry 108 (2017), 75–98. Both derived DHOs belong to that catalog. A case reduction must retain the common complement, component labels, and relative coordinate embeddings. Checking only \(37^2\) abstract type pairs would not exhaust these data.

## 4. Exact cross-block conditions

In a six-support completion, differences of distinct Singer restriction types \(A,A'\) are invertible. For a member \(i\) of type \(A\) and \(j\) of type \(A'\), block elimination shows that the full difference is nonsingular exactly when
\[
 B_{ij}-P_{ij}(A-A')^{-1}C_{ij}                              \tag{5}
\]
is nonsingular. This is a \(d\times d\) Schur complement; subtraction is addition over \(\mathbb F_2\).

For binary \(k=7\), all pairwise conditions on the 96 isolates therefore separate as follows:

| Conditions | Number | Exact form |
|---|---:|---|
| Within six saturated blocks | \(6\binom{16}{2}=720\) | Affine scalar equations (2), after the DHO choices |
| Between different blocks | \(\binom62 16^2=3840\) | Nonsingularity of the \(4\times4\) matrices (5) |

The total is \(\binom{96}{2}=4560\), so no pair is omitted. High-endpoint avoidance is encoded by the admissible restriction types. Disjointness from a specified low core is still required: in the aligned field model it gives the **3072** four-dimensional tests in Section 6 of the [offset-normal-form note](binary-field-core-normal-form-agent42.md), one for each isolate and each of 32 low endpoints.

This is an exact finite compatibility system, not a conclusion that it is consistent or inconsistent.

### A fibre identity eliminating the first core offsets

There is another necessary coupling in the aligned field model. Put \(Y=K=\mathbb F_{16}\), and fix \(w\ne0\). In a saturated block of type \(A\), for each \(s\in X\) equation (4) gives a unique unordered pair \(i,j\) with \(C_iw=C_jw=s\). Define
\[
 b_{A,w}(s)=(B_i+B_j)w,\qquad p_{A,w}(s)=P_i+P_j.
\]
The map \(p_{A,w}(s):Z\to Y\) has rank 3, and \(b_{A,w}(s)\) is outside its image, by the block rank lemma.

At any \(z\), this block contributes two isolate outputs with each prescribed \(x\), corresponding to \(s=x+Az\). Their \(y\)-coordinate sum is
\[
 b_{A,w}(x+Az)+p_{A,w}(x+Az)z.
\]
Let \(a,b\) be the two low field labels whose quotient spaces contain \((w,z)\). Any full six-block completion satisfies, for every \(x,z\),
\[
 \boxed{\sum_A
 [b_{A,w}(x+Az)+p_{A,w}(x+Az)z]
 =\delta_a(w)+\delta_b(w).}                                 \tag{6}
\]
In particular the left side must be independent of \(x\).

Indeed, the six blocks supply twelve distinct \(y\)-values at the specified \((w,z,x)\), and the four low endpoints supply the other four. The latter sum to \(\delta_a(w)+\delta_b(w)\), because their first offsets and \(ax\) terms occur twice. All sixteen values partition the additive four-space \(Y\), whose sum is zero. This proves (6). It couples all six saturated blocks to the independently variable endpoint differences without a code-additivity assumption.

## 5. An exact nonlinear edge correspondence

Saturation does not force \(v_{ij}\mapsto\lambda_{ij}\) to be linear, even for an additive sixteen-map family satisfying every within-block condition.

An example comes from the opposite of the semifield in I. F. Rúa and E. F. Combarro, [*A semifield of order 128 and fractional dimension \(7/3\) relative to one of its subsemifields*](https://arxiv.org/pdf/2504.03033), arXiv:2504.03033v1, Section 2, pages 2–3. Its left-multiplication basis matrices have these columns, encoded as binary seven-vectors in decimal:
\[
\begin{array}{c|rrrrrrr}
0&1&2&4&8&16&32&64\\
1&2&4&3&24&8&120&40\\
2&4&3&6&112&56&96&32\\
3&8&32&48&99&71&50&108\\
4&16&64&88&68&35&110&90\\
5&32&16&112&91&54&121&81\\
6&64&24&56&53&107&80&41
\end{array}
\]
Call these column lists \(L_0,\ldots,L_6\), and define the opposite basis by
\[
 \text{column }i\text{ of }R_j=\text{column }j\text{ of }L_i.
\]
For \(t=0,\ldots,15\), put \(M_t=\sum_{r=0}^3t_rR_{r+3}\). Use input \(Z\) on bits 0–2 and \(W\) on bits 3–6; output \(X\) on bits 0–2 and \(Y\) on bits 3–6. The common high block of this anchored difference slice is zero.

Relative to anchor \(M_0=0\), let \(v_t\) be the unique nonzero kernel vector of \(C_t\), and \(\lambda_t\) the unique nonzero four-bit covector annihilating the three columns of \(P_t\), using ordinary binary dot product. Each coordinate runs through all fifteen nonzero four-bit vectors. The resulting bijection is
\[
 \Phi=[0,14,9,7,1,12,13,10,3,5,8,11,2,6,15,4].
\]
It is nonlinear:
\[
 \Phi(1)+\Phi(4)=14\mathbin{\mathrm{xor}}1=15\ne12=\Phi(5).
\]
Nevertheless all fifteen edge values \(\lambda_t(B_tv_t)\) equal 1, and all 120 pairwise differences have rank 7.

To obtain an actual saturated class avoiding the two standard high endpoints of slopes \(0,I\), add to every \(M_t\) the same map \(T_*\) with column list
\[
 [2,4,3,0,0,0,0].
\]
Its high \(3\times3\) block \(J\) is multiplication by a primitive element of \(\mathbb F_8\); both \(J\) and \(J+I\) are invertible. Translation changes neither pairwise differences nor \(P_i,C_i,B_i\) or the nonlinear \(\Phi\).

The [standalone exact checker](../sims/saturated-isolate-nonlinear-phi-agent42.js) contains the source matrices and verifies the anchored assertions, including all pair differences, the point bijection, and the explicit nonlinearity witness. The high-avoidance after the displayed common translation follows immediately from the two invertible high blocks.

This example concerns one saturated block; it does not claim avoidance of a prescribed low core or completion by the other 80 isolates. It disproves automatic componentwise linearity of this edge correspondence. It does **not** show that the two DHOs have no unrelated common cover.

## 6. Research consequence

A six-support completion requires twelve marked rank-four DHOs, six compatible affine offset lifts, all cross-block Schur conditions, and compatibility with the paired core. Equation (6) provides an additional direct relation among the six blocks and the endpoint differences.

The nonlinear example rules out automatic componentwise-linear gluing as a shortcut. The theorem preserves the remaining possibilities without assuming a linear or affine parameterization of the code indices. The binary one-high matching problem remains unresolved.
