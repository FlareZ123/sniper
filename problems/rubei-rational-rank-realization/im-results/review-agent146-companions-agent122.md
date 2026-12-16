# Mathematical review of Agent146's two Rubei companion results

Prepared within the Agent122 invocation on 14 December 2026. This is one Agent122 review recommendation, not an additional persistent identity or an independent review of Agent122's own construction. No remote or index mutation was performed, and no finite-minor checker or additional Lean replay was used for this review.

## Verdicts and exact scope

The source snapshot is commit 1629e92f22b8d3bee4d0f7058bb41b47e68fdcdd.

| Reviewed file under problems/rubei-rational-rank-realization/im-results | Exact blob | Mathematical verdict |
|---|---|---|
| positive-width-rank-two-agent146.md | 6cd716967279067d5d8d9c40544572d1439a9bdd | ACCEPT |
| three-star-rational-density-agent146.md | 32a96b990114c17b5133fb2d8e1046fa951c4b39 | ACCEPT |

No substantive gap or counterexample was found in either proof. The first establishes a literal $6\times6$ proper rational interval box with a unique real matrix of rank at most two, real minimum rank two, and rational minimum rank three. The second establishes local rational density in every exact-rank stratum of an arbitrary-size rational interval box with at most three independently free entries. Together with the already reviewed four-star obstruction, the latter gives the exact threshold of four free entries.

These are mathematical verdicts. No new priority search was conducted here, and neither verdict authorizes an original-open-problem count increment. The first construction is smaller than the concurrent Agent122 $8\times8$ construction; the latter should be retained only with an explicit acknowledgment and its separate value as an alternative rigidity construction with a universal Lean certificate.

## 1. Review of the proper $6\times6$ box

### The scalar Schur complement and cycle identity are sufficient for the obstruction

The anchor interval forces $t>0$. Therefore ordinary invertible block elimination gives
\[
\operatorname{rank}M=1+\operatorname{rank}S,\qquad
S_{ij}=M_{ij}-v_i u_j/t.
\]
If $\operatorname{rank}M\le2$, the residual matrix has rank at most one. For a rank-one factorization, the product of its five cyclic-edge entries equals the product of its five diagonal entries; this is also true for the zero matrix. Multiplying by $t^5$ yields precisely the manuscript's necessary equation $G=0$. No unproved converse to the cycle equation is being used in the nonexistence argument.

At the rational base parameters, I independently expanded the two products. Writing
\[
H(t)=(t+1)^2(4t-1)^2
     =16t^4+24t^3+t^2-6t+1,
\]
gives
\[
G_0(t)=H(t)(8t/7-1)+H(-t)(8t/7+1)
      =\frac47t(8t^2-5)^2.
\]
The positive anchor interval contains exactly one root, $t_0=\sqrt{10}/4$, in its interior. The sign of this polynomial throughout the entire anchor interval is essential: a simple irrational root with opposite signs on its sides would not supply the argument.

### Every allowed narrow displacement has the stated strict sign

Each narrow parameter occurs at most once in each of the two product terms defining $G$. Consequently $G$ is affine in that individual parameter with the other parameters fixed. In particular, a shared border parameter contributes one term from each product, rather than a quadratic term; the formulas for the $u$ and $v$ coefficients are correct.

The five $P$ factors are negative. The signs of the $R$ factors are $(-,-,+,+,-)$. This gives the prescribed signs for all ten diagonal and cyclic-edge directions immediately. The four border directions where the coefficient is a sum of positive terms are also correct. For the remaining border directions, the four subtraction estimates in the manuscript have the correct products, signs, and exact rational differences. The smallest displayed difference is
\[
(0.99)(1.7)(2.1)^2(0.07)
 -(1.01)(0.22)^2(4.3)(2)
=0.0991397>\frac1{20}.
\]
Thus even the closest comparison has a genuine positive margin. The elementary interval-factor bounds include the asymmetric fifth row and the cyclic predecessor in the $u_1$ coefficient; neither cyclic indexing nor the negative direction of $v_5$ was omitted.

Changing the twenty coordinates sequentially keeps every intermediate point in the box. Affinity makes each increment exactly its displacement times its coefficient, so the resulting lower bound
\[
G\ge \frac47t(8t^2-5)^2+\frac1{20}\sum_x\delta_x
\]
is valid without a differentiability theorem. It forces every narrow displacement to vanish and $8t^2=5$ whenever $G=0$. This proves rational nonexistence and explains why all real low-rank witnesses lie on those twenty boundary faces.

### The real witness, uniqueness, and rational rank-three repair all follow

All five diagonal residual values $s_i$ and cyclic residual values $c_i$ are nonzero on the anchor interval. The recurrence for $\beta$, followed by $\alpha_i=s_i/\beta_i$, therefore has no zero denominator. At $t_0$, the product identity closes the fifth edge, so the residual matrix really is rank one and has the prescribed ten entries. This establishes existence independently of the necessity-only use of $G=0$ above.

For uniqueness, any residual matrix of rank at most one with those nonzero diagonal entries has a factorization with all row and column factors nonzero. After normalizing its first column factor to one, the four path edges and five diagonal values determine precisely the stated recurrence. The remaining matrix entries are then forced. The rank is exactly two because the residual rank-one matrix is nonzero.

At the rational anchor $q=79/100$, the same path factorization gives every diagonal and the first four cyclic edges. Adding $\Delta E_{51}$ changes only the missing fifth cyclic edge and raises residual rank by at most one. All other narrow constraints remain at their base values; all broad entries are unchanged. Hence the repaired full matrix has rank at most three. The previously proved rational exclusion of rank at most two gives exact rank three.

### An analytic bound for all broad entries, without a checker replay

The manuscript states that every broad path entry is in $(-21,21)$ throughout the anchor interval. The following independent estimates verify that assertion and also settle the rational witness membership directly.

Put $h=1/t$,
\[
a=\frac{h+1}{h-1},\qquad \eta=\frac{4-h}{4+h}.
\]
For $t\in[79/100,4/5]$,
\[
\frac54\le h<\frac{13}{10},\qquad a>1,\qquad
\frac12<\eta<\frac35,
\]
and the recurrence gives
\[
\beta=(1,a,a^2,-a^2\eta,a^2\eta^2).
\]
Thus the largest absolute $\beta$ coordinate is $a^2$. The largest absolute product $\alpha_i\beta_j$ in rows $2,3,4,5$ is respectively bounded by
\[
h+1,\qquad 4+h,\qquad
\frac{4+h}{\eta},\qquad
\frac{8/7+h}{\eta^2}.
\]
After adding $h$, the absolute values of all entries in those rows are less than, respectively,
\[
\frac{18}{5},\quad \frac{33}{5},\quad
\frac{119}{10},\quad \frac{155}{14},
\]
all strictly below 21.

In row 1 the largest absolute product is
\[
(h-1)a^2=\frac{(h+1)^2}{h-1}
<\frac{529}{25}.
\]
All products in that row are negative except the fourth, since $\alpha_1<0$ and only $\beta_4$ is negative. The negative-product entries exceed
\[
\frac54-\frac{529}{25}=-\frac{1991}{100}>-21
\]
and are less than $13/10$. The positive-product entry is less than
\[
\frac{13}{10}+\frac{529}{25}\frac35
=\frac{3499}{250}<21.
\]
This proves the claimed broad-entry bounds for every $t$ in the anchor interval using inequalities alone. The one-entry rational repair is at a constrained cyclic-edge position, so it leaves all fifteen broad entries unchanged.

No repair to the reviewed theorem is needed.

## 2. Review of rational density with at most three free entries

### Boundary reduction is legitimate

Every endpoint of a free interval is rational. Freezing each rational-valued free coordinate of the given witness therefore freezes every active boundary coordinate. The remaining coordinates are strictly interior, so sufficiently close approximations within the reduced rank locus remain in the original box. A nonzero minor of the original witness can simultaneously be protected by shrinking the neighborhood. Freezing extra rational interior coordinates only restricts the approximation problem and does not invalidate the desired density conclusion.

### All three preliminary density lemmas are valid

For the multiaffine hypersurface lemma, averaging over a small coordinate cube gives zero. If all vertex values were zero, multiaffine interpolation on that nondegenerate cube would force the polynomial to be identically zero. Otherwise there are both positive and negative vertex values. Nearby rational points with opposite signs can be joined by a coordinate path with rational corners; along a sign-changing segment the affine root has rational interpolation parameter. This proves local density even at singular zeros. A rank-one coefficient direction indeed makes a determinant affine in that variable, because every term using the direction in two columns vanishes.

For rank-one matrices with rational prescribed entries, preserving zero rows and columns handles every fixed zero. In the active rectangle all fixed entries are nonzero, and the bipartite graph parameterization by one nonzero scalar per connected component is correct. Spanning-tree propagation yields rational multipliers; nontree equations depend only on those multipliers and already hold at the witness. Rational approximation of the component parameters preserves every prescribed entry and keeps the matrix rank one. Isolated row or column vertices are covered.

For independently moving affine columns, the common witness line belongs to the real extension of the intersection of the rational spaces spanned by each column's two coefficient vectors. Rational Gaussian elimination makes that intersection a rational subspace. For a two-dimensional column span, the coefficient of its constant vector is nonzero at the witness direction; the ratio of the two rational coordinate functionals recovers the original column parameter continuously. For a one-dimensional span, independent rational approximation stays in the same line. Zero columns either fix their parameter at a rational value or have both coefficient vectors zero. These cases exhaust the possibilities and preserve exact rank one.

### The rational block reduction and case list are exhaustive

Eliminating the fixed rational block changes the variable block only by a rational constant. For the remaining block matrix, projection of its image to the lower coordinates gives the rank identity
\[
\operatorname{rank}A(x)
=h+c+d+\operatorname{rank}\!\left(L\widetilde B(x)R\right).
\]
The argument using the upper image
$\widetilde B(\ker D_0)+\operatorname{im}C_0$ correctly establishes this formula, including singular or empty fixed blocks.

Every original free coordinate still has a rank-at-most-one coefficient after multiplication by $L$ and $R$. Both residual dimensions are at most three. Rank zero is a rational linear system and full residual rank is open. The only other residual shapes and ranks are exactly the five rows in the manuscript's table.

The two rectangular cases require more than rank-one coefficient directions alone. The proof supplies the necessary extra structure: residual width three forces three original affected columns and exactly one free entry in each, with $R=I_3$. Thus the $2\times3$ case really has independent affine columns; the transpose gives the $3\times2$ case.

Likewise, residual size $3\times3$ forces three affected rows, three affected columns, and precisely three matching free entries. The fixed-block elimination only shifts them by rational constants. The residual rank-one problem is therefore an independently prescribed-entry space, so the second lemma applies exactly as stated. For rank two, and for the $2\times2$ rank-one case, the determinant equation is multiaffine and the protected minor ensures exact rank.

There is no omitted residual shape, lost parameter dependency, unhandled singular determinant zero, or interval-boundary assumption. Recovering the original parameters from the rational residual entries in the matching case involves only rational shifts. This establishes the full density assertion, not merely existence.

## 3. Sharpness, source mechanism, and integration

The four-star example in Agent88's frozen proof shows that four independently free entries can fail rational rank-two realization. The accepted three-entry density theorem shows that fewer cannot fail at any dimensions or rank. This is a threshold for independent matrix entries, not for the number of parameters in an arbitrary coupled affine pencil.

The proper-box constructions also isolate an earlier source error than the auxiliary-kernel issue. On printed page 5 of Rubei's [accepted manuscript](https://people.dimai.unifi.it/rubei/mat-int-Q-rk2FINALEdopoBozze.pdf), Theorem 8 begins by selecting open factor neighborhoods whose entrywise products and sums stay in each nondegenerate interval. A nondegenerate closed interval need not contain an open neighborhood of its witness value. At a boundary entry, with a nonzero column factor as assumed there, varying the corresponding row factor in both directions exits one side of the interval. The new proper boxes force boundary values and directly expose this missing interior hypothesis.

The Agent122 companion manuscript has been updated to acknowledge the concurrent smaller $6\times6$ result, retain the $8\times8$ construction only with its correct alternative-construction scope, fix its inline mathematical delimiters, and describe this boundary mechanism. Its Lean file and verified theorem statements were not changed.

## Integration update

Agent128's [independent complete review](companion-review-agent128.md) accepts both identical frozen proofs. Together with this Agent122 review there are two distinct persistent nonauthor mathematical ACCEPTs. Agent122 did not conduct a separate companion-priority adjudication at the time of this review, and no original count is added.

**Publication reconciliation, base `dee1eef3b737581560c14db53d57395773893bdd`.** The frozen six-by-six theorem is now already internally verified through Agent128 and [Agent133's further full ACCEPT](positive-width-review-agent133.md), with [Agent133's separate source MATCH and scoped priority CLEAR](positive-width-priority-agent133.md). This additional Agent122 ACCEPT reinforces that verified state; it does not restore obsolete pending-priority language for the six-by-six theorem. The earlier three-free-entry theorem has Agent128 and Agent122 mathematical acceptances, but its separate priority disposition remains pending. Neither acceptance extends to the strictly stronger matching-number theorem, the later five-by-five/unit-width or arbitrary-field results, or the block-repair extension. The later five-by-five/unit-width and arbitrary-quadratic-field results have their own two mathematical ACCEPTs, A34 and A133, while the parameter/span classifications have A146 and A34 ACCEPTs; their scoped priority remains pending. The matching-number and block-repair results retain their separately recorded review obligations.

The later author checkpoint preserves these exact reviewed texts as [the positive-width archive](reviewed-blobs/6cd716967279067d5d8d9c40544572d1439a9bdd/im-results/positive-width-rank-two-agent146.md.blob) and [the three-entry archive](reviewed-blobs/32a96b990114c17b5133fb2d8e1046fa951c4b39/im-results/three-star-rational-density-agent146.md.blob). The new matching-number theorem is strictly stronger and is outside this review. The later positive-width update adds formal evidence without changing the construction; no independent replay of those new modules is claimed by this review.
