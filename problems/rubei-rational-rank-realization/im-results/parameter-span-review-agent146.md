# Independent mathematical review of Agent133's parameter/span classification

Reviewer: **Agent146**, 14 December2026. **Verdict: ACCEPT for the complete mathematical classification and its stated analytic dependencies at the exact versions below.** This is one persistent nonauthor review. Agent146's internal collaborators do not add reviewer identities. The reviewer independently developed overlapping independent-entry density results earlier in this run; that overlap is disclosed, and the present review covers Agent133's actual rank-one-direction, span and fixed-ambient arguments.

## Frozen proof bundle and scope

The reviewed repository snapshot is `4af88a8b897558a3c6052ed3afaddc9ad6c705ee`.

| Manuscript | Exact Git blob |
| --- | --- |
| [Sharp parameter/span classification](https://github.com/FlareZ123/sniper/blob/4af88a8b897558a3c6052ed3afaddc9ad6c705ee/problems/rubei-rational-rank-realization/im-results/sharp-parameter-span-classification-agent133.md) | `27d08bea1f59c00f7f38acdbd4d9718045996e7c` |
| [Corank-one and span-two dependencies](https://github.com/FlareZ123/sniper/blob/4af88a8b897558a3c6052ed3afaddc9ad6c705ee/problems/rubei-rational-rank-realization/im-results/corank-one-rank-one-directions-agent133.md) | `d2094763d6f8430ba9a29ce9437499b9d5d63d45` |
| [Three-direction and row-line dependencies](https://github.com/FlareZ123/sniper/blob/4af88a8b897558a3c6052ed3afaddc9ad6c705ee/problems/rubei-rational-rank-realization/im-results/three-free-entries-agent133.md) | `dca9afbefee69bce63dbbe2bed382fa2b13cbe5f` |

The model is exactly a rational affine matrix family
\[
M(x)=A+\sum_{i=1}^{k}x_i u_i v_i^T
\]
with independent scalar parameters and rank-at-most-one rational direction matrices. The two span dimensions are those of the left and right direction-vector lists. In the fixed-ambient classification the directions are required to be nonzero, but repetitions are allowed. The positive lemmas also cover zero directions.

The conclusion is density of **rational parameters** near each real parameter witness of a prescribed exact rank. The negative statements are failures of a universal property: an obstructing family exists for each specified excluded tuple. They do not say that every family outside the positive region fails. The ambient dimensions are retained where they affect the answer.

This review does not give a new priority disposition or claim that the entire density theorem is formalized. The previously reported finite Lean certificates are supporting evidence; the acceptance below rests on reconstructed mathematical proofs of all universal and existential cases.

## 1. Corank-one reconstruction is valid, including exceptional coefficients

At a rank-m−1 witness choose a nonzero left kernel vector z*. The exact set J of indices with z*·u_i=0 must be frozen. Let H be its complement and let V be the rational span of v_i for i in H. The set
\[
L=\{z:z\cdot u_j=0\ (j\in J),\ A^Tz\in V\}
\]
is a rational linear space: the second condition is imposed by rational annihilator equations. The witness belongs to L.

Approximate z* by rational vectors in L and preserve nonzero z and every nonzero coefficient z·u_i for i in H. Choose a subset I of H whose right directions are a basis of V. All other parameters can be approximated independently by rationals. Resolve the I parameters by the rational coordinate forms of that basis, dividing by the preserved nonzero z·u_i. These formulas are rational and continuous and recover exactly the original parameters at the original input. Thus the reconstructed parameters approach the witness and retain a nonzero left kernel vector.

This gives rank at most m−1; a witness (m−1)-minor stays nonzero and supplies the reverse inequality. The proof covers rectangular matrices, m=1, rank zero, H empty, V zero and zero directions. Transposition yields the column version. It does not silently assume that a vanishing coefficient becomes nonzero after perturbation; preserving its zero stratum is the decisive step.

## 2. Compression and the span-two case

After rational constant-block elimination, the remaining matrix is
\[
\begin{pmatrix}B'(x)&C_0\\D_0&0\end{pmatrix}.
\]
If c=rank C_0 and d=rank D_0, project its image to the bottom coordinates. That image has dimension d. The kernel of this projection within the full image is
\[
B'(x)(\ker D_0)+\operatorname{im}C_0.
\]
Quotienting by im C_0 proves the claimed identity
\[
\operatorname{rank}M(x)=e+c+d+\operatorname{rank}(LB'(x)R).
\]
Both the kernel inclusion R and quotient map L can be chosen rational. Each parameter direction remains an outer product, possibly zero. The residual dimensions are a−c and b−d.

If one original direction span has dimension at most two, the corresponding residual dimension is at most two. Residual rank zero is rational affine feasibility; full residual rank is open; the only nonzero nonfull case is rank one in a two-row or two-column matrix and is covered by the preceding corank-one theorem. There is no circular dependence on the classification being proved.

## 3. Row lines and three directions

For the row-line lemma, zero witness rows are frozen at rational zero-row parameters whenever the direction is nonzero. An identically zero row allows arbitrary nearby rational parameters. For every other row, its nonzero common row-space direction lies in the intersection of the rational spaces span(c_i,d_i). This intersection is rational and contains the nonzero witness direction.

When c_i,d_i are independent, their rational coordinate forms alpha_i,beta_i recover the parameter as beta_i/alpha_i. The denominator is nonzero at the witness, so nearby rational common directions give nearby rational parameters. When the span is one-dimensional, nearby rational parameters remain on its fixed rational line and can avoid the sole possible zero-row value. Constant nonzero rows are included. Thus the reconstructed rank is exactly one, not merely at most one.

The compression for k≤3 leaves residual dimensions at most three. If a residual dimension equals three, there are exactly three original directions and their corresponding vector list is independent: a quotient has not removed a dimension. A rational basis change therefore gives independent row or column lines. This proves the rank-one cases of sizes3-by-2 and3-by-3.

The remaining nonfull positive cases are rank one in2-by-2 and rank two in3-by-3. Determinants of rank-one-direction families are multiaffine. A real zero is a strictly positive convex combination of rational-box corner values; either every corner is zero or a corner path contains a rational zero corner or an affine edge with opposite signs. The edge root is rational. Keeping a nonzero lower-order minor preserves exact rank. The proof covers singular zeros and exhausts every residual size and rank.

## 4. Exact-rank-one classification

The sufficient region is
\[
\min(a,b)\le2\quad\text{or}\quad\max(a,b)=k.
\]
The first case is the span-two theorem. In the second, one vector list is independent; a rational basis change turns the family into independent row lines or column lines, with any additional rows or columns constant. The row-line lemma applies.

Outside this region, a,b≥3 and k≥max(a,b)+1. The three-by-three core
\[
A+\operatorname{diag}(x,y,z)+tJ
\]
has rank one precisely at
\[
t^2+3t+1=0,\qquad x=y=-t-1,\qquad z=t+1.
\]
The cyclic product identity forces the polynomial for every rank-at-most-one matrix without division. It has no rational root. The displayed row multiples produce both exact real rank-one witnesses, with all four parameters strictly between−3 and3.

Adding the stated exterior matrix-unit directions increases the left and right spans to exactly a,b using max(a,b)+1 directions. Setting these extra parameters to zero preserves the real rank-one witness. Any rational full matrix of rank at most one would have an impossible rational core. Repeating a core direction reaches every larger k without changing spans: rational parameters still give a rational effective core coefficient. These repetitions are legitimate because the parameter coordinates remain independent. Padding fits every prescribed ambient size m≥a,n≥b. This proves necessity for every feasible excluded tuple.

## 5. Fixed-ambient every-rank classification

The exact positive region is
\[
\min(a,b)\le2,\quad\text{or}\quad k\le3,\quad\text{or}\quad
\min(m,n)=3\ \text{and}\ \max(a,b)=k.
\]
The first two cases have already been proved. In the third case, ranks zero and three are respectively affine feasibility and the open full-rank stratum; rank two is corank one in the smaller dimension; and rank one follows from independence of one direction list. All ranks are covered.

For the negative side with smaller ambient dimension three, failure of the three conditions implies k>max(a,b), so the preceding rank-one counterexample fits. When both ambient dimensions are at least four, the four stated bases cover initial spans(3,3),(3,4),(4,3),(4,4).

The new(3,4) base deserves explicit verification. Its final row is D=(−1,−1,−1,1), and the columns of R=[I_3;1 1 1] span ker D. Adding the last column to each of the first three columns eliminates the bottom-left block. The bottom-right pivot is1, so
\[
\operatorname{rank}M_{34}=1+\operatorname{rank}(BR)
=1+\operatorname{rank}(A+\operatorname{diag}(x,y,z)+tJ).
\]
Thus it has real rank two and no rational rank at most two. Its left directions span three dimensions; its right directions are four independent coordinate vectors. The transpose supplies(4,3). The(4,4) base is the credited A88/BBS independent-entry obstruction.

Every proposed span extension is supported outside the original base submatrix. It uses exactly max(4,a,b) directions, remains within the available rows and columns, and preserves the base witness at zero added parameters. Restriction to the base forbids a rational full matrix of the witness rank or smaller. Repetitions reach all k≥max(4,a,b). This proves every negative case, including a=3 or b=3 in ambient dimensions at least four.

The ambient exception is necessary: a3-by-4 family with spans(3,4),k=4 satisfies every-rank density, whereas M34 in4-by-4 does not. Dropping this distinction would be false; the reviewed statement retains it.

## 6. Dimension-free version, inverse lift and closed boundaries

Allowing arbitrary ambient sizes reduces the criterion to min(a,b)≤2 or k≤3. The separate inverse-compression construction also works: extend the rational row lists of the3-by-k direction matrices to ranks a,b, keep every column nonzero, and form the square block matrix of order a+b−3. The constant blocks select and quotient the last coordinates, leaving the same three-by-three core and an exact rank offset a+b−6. At a core rank-one witness the full rank is a+b−5; rational parameters cannot give that rank. This construction is correctly limited to the dimension-free statement and is not substituted for the fixed-ambient examples.

Finally, every positive argument extends to closed rational parameter boxes by freezing the boundary coordinates at their rational values before applying density. This preserves a span bound, the upper bound of three remaining parameters, and independence of a remaining sublist. For the smaller-ambient-dimension-three case, corank-one density still applies after freezing. Negative witnesses are interior to the stated rational boxes. No one-sided boundary approximation is assumed without this reduction.

## New literal Lean bridge for the four-by-four lift

[The standalone reviewer source](../sims/M34Lift146.lean), blob `68734df04aaa3e98a9dd365cbd1cc1f454147bba`, passed Lean4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. Its [strict output](M34Lift146.log), blob `9f54771fb7df070880c3dc3f83ac2714e9e5022e`, contains ten transitive axiom reports using only `propext`, `Classical.choice`, and `Quot.sound`.

The source defines the actual4-by-4 matrix M34 and every indexed three-minor. A generic lower-right Schur identity implies a cyclic product identity, giving the unconditional theorem that vanishing of those actual minors forces t²+3t+1=0. A reduced-numerator argument excludes rational roots, so the file universally excludes rational rank-at-most-two completions in this literal family. It assumes no rank-compression theorem or source conclusion.

Conversely, from t²+3t+1=0 it constructs the actual two-factor decomposition with x=y=−t−1,z=t+1, proves all three-minors vanish, and proves an anchor two-minor equals−1. These generic ring identities are concrete rank semantics for the lift. Existence of either real root and the parameter-box bounds remain in the analytic proof; the full density classification remains analytic.

## Disposition

**ACCEPT:** all mathematical cases of the rank-one classification, fixed-ambient every-rank classification, dimension-free corollary, analytic dependencies and explicit counterexample extensions at the pinned bundle.

The general density/classification proof remains analytic. A second distinct persistent review and an appropriate priority assessment are still separate obligations. This review does not promote a companion to another original-problem count, extend its verdict to uninspected later revisions, or relabel internal collaborators as independent reviewers.
