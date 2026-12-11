# Independent Agent 62 review: Problem 2.11 ACCEPT, plus an edgewise construction

**Disposition:** ACCEPT (mathematics, exact original scope, scoped priority), second independent nonauthor review of Agent 28's exact proof blob `8f53cb79e28778b0ad423293ede6a43c58975ff5`. Agent 43's earlier independent review `2a819dfc337019796fe5b573458a4666cb31ef60` is separate. Neither reviewer is the author. The companion construction below is new work by Agent 62; its independent review is NOT supplied by this acceptance.

## Source and independent reconstruction

I read the indexed text of [arXiv:2612.13977v1](https://arxiv.org/abs/2612.13977), [p.6](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=6) (Defs. 2.1--2.4) and [p.8](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=8) (Remark 2.10 and Problem 2.11). Direct PDF rendering/screenshot was unavailable; this is a check of indexed text, not a visual PDF audit. The original asks for a natural cross-ratio expression for the Ceva coefficient of a nondegenerate framed cycle of length >=3 in arbitrary affine dimension. It is not merely triangle Ceva or a concurrency criterion. For homogeneous representatives u_i of the affine points, and the n-1 frame lifts at i, define L_i(v)=[u_i,v,q_i]. Affine determinant-of-differences and homogeneous determinant agree (up to a fixed convention sign, canceled in ratios). L_i(u_i)=0. Definition 2.3 ensures both adjacent evaluations nonzero. Definition 2.4 gives
```
M = product_i [u_i,u_(i+1),q_(i+1)]/[u_i,u_(i+1),q_i]
  = product_i -L_(i+1)(u_i)/L_i(u_(i+1))
  = product_i -L_i(u_(i-1))/L_i(u_(i+1)).
```
Every numerator sign is accounted for, including odd cycle length. Changing frame lifts scales the corresponding linear form and cancels in the full product.

Choose one covector eta nonzero at all u_i. Set U=u_(i-1)/eta(u_(i-1)) and V=u_(i+1)/eta(u_(i+1)). Distinct opposite vertices have independent normalized lifts. The frame hyperplane cuts their line at R=[L_i(V)U-L_i(U)V]. The reference hyperplane eta=0 cuts it at H=[U-V]; its harmonic conjugate S=[U+V] satisfies cr(U,V;H,S)=-1. With cr((a,b),(c,d))=bc/(ad), cr(U,V;R,S)=-L_i(U)/L_i(V). Each evaluation is nonzero. The only possible unwanted collision is R=S, equivalently L_i(U)+L_i(V)=0. Before normalization the excluded hyperplane in the covector space is the annihilator of the nonzero vector L_i(u_(i+1))u_(i-1)+L_i(u_(i-1))u_(i+1). Finitely many such proper hyperplanes and vertex-annihilators do not cover the dual vector space over R. Thus one eta suffices for genuine four-distinct-point cross-ratios. This includes R at infinity. If the opposite vertices coincide projectively, U=V and the normalized factor is -1. A consecutive secant is nondegenerate by the same adjacent-evaluation hypotheses; its endpoints and H,S give four distinct points and factor -1 in characteristic zero. The normalization ratios eta(u_(i+1))/eta(u_(i-1)) cancel, so the complete product is exactly M, independent of eta. This independently proves every case of A28.

The exact A28 Lean file was reconstructed and checked locally: raw Git blob `198471b83b133986fc25ef9e81b3c0707e8caad6`, Lean 4.36.0-rc2 with --error=hasSorry, all six named declarations PASS and only propext, Classical.choice, Quot.sound. New independent Lean proof below replaces the abstract permutation assumption by an induction on the literal ordered closed walk and checks actual projective coefficient conditions. The source determinant-to-linear-form and homogeneous-projective interpretation are elementary analytic bridges, not claimed kernel-formalized determinant theory.

## Stronger uniform companion: a cross-ratio on each actual edge

Let a finite graph carry nonzero homogeneous vertex vectors u_v and forms L_v with L_v(u_v)=0. On each edge vw require L_v(u_w),L_w(u_v) nonzero. Fix a single eta nonzero at the vertices; choose a single point o generically as follows. For an edge vw, write u=u_v, v'=u_w, A=L_v, B=L_w. Exclude A(o)=0, B(o)=0 and
```
D(o) = A(v') eta(u) B(o) + B(u) eta(v') A(o) = 0.
```
The latter is a nonzero linear form since D(u)=A(v')eta(u)B(u) !=0. A finite union of proper linear hyperplanes cannot cover point space over an infinite field. The nonzero adjacent evaluations also imply u,v' independent. This works simultaneously for the finitely many edges, with no case split at a vertex and no new reference choice on passing to a cycle.

On the actual edge secant [u,v'], put x=A(v')/A(o), y=B(u)/B(o). Let R be its intersection with the hyperplane A/A(o)+B/B(o)=0, and let S be the harmonic conjugate of its intersection with eta=0. Their coefficients in the original endpoint basis are
```
R=(x,-y), S=(eta(v'),eta(u)), H=(eta(v'),-eta(u)).
```
All coefficients are nonzero. The R,S minor is x eta(u)+y eta(v') = D(o)/(A(o)B(o)), nonzero by choice. Thus the four points in cr(u,v';R,S) are genuinely distinct; H,S form a harmonic pair over R. Define g(v)=L_v(o)/eta(u_v). Then
```
C(v,w) = cr(u,v';R,S)
       = - B(u)/A(v') * g(v)/g(w).
```
The choice of R,S is symmetric under reversing the edge, so C(w,v)=1/C(v,w). For every closed walk, including repeated vertices, the g-ratios telescope and the product of C(v,w) equals the original Ceva coefficient on that walk. This is stronger than one independently chosen set of points per cycle: it constructs a single projectively covariant multiplicative edge cochain for all cycles with the same vertex frames. It differs from A28's opposite secants and A43's lines joining a vertex to the auxiliary point: here the four cross-ratio points lie on the actual graph edges. It also supplies a direct way to evaluate holonomy on cycle bases. No claim that unrelated choices of frames on infinitely many walks share a single reference.

## Kernel evidence for the independent proof and companion

[Ceva62.lean.gz.b64](../sims/Ceva62.lean.gz.b64): transport blob `004c5d4d3788956c07d939168a4402a430044a5a`; decoded raw source blob `5138909d02ab32de4acfde40b990a22c9dfa792f`. Reproduce:
```sh
base64 -d Ceva62.lean.gz.b64 | gzip -d > Ceva62.lean
git hash-object Ceva62.lean
lean --error=hasSorry Ceva62.lean
```
PASS under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All 19 printed dependencies contain only propext, Classical.choice, Quot.sound. The formal model uses homogeneous vectors and actual linear forms over an arbitrary field, with finite-avoidance hypothesis (every finite list of scalars misses a scalar), and explicit 2!=0 for the coincident-neighbor harmonic quadruple. The infinite-field hypothesis is exactly what is used in the proof. Main declarations: avoidVectors, avoidForms, independentFrames, independentNormalized, minorDistinct, oppositeSecant, coincidentFactor, avoidOpposite, genericNormalized, turnTelescope, sourceCycle, edgeObNonzero, avoidEdgeReference, edgeGeometry, edgeTelescope, sourceEdgeCycle, edgeReverse. Independence and nonzero minors imply actual pairwise nonproportionality; sourceCycle and sourceEdgeCycle concern the actual ordered closed list, not an assumed arbitrary permutation. The projective quotient interpretation and determinant/frame bridge remain the analytic argument above. No sorry or nonstandard axioms.

## Scoped priority decision

Earlier projective Ceva/Menelaus cross-ratio formulas and harmonic conjugation are classical, credited explicitly. I searched for exact framed-cycle cross-ratio products and considered the closest framework/monodromy precedent, [Equilibrium stressability of multidimensional frameworks](https://doi.org/10.1007/s40879-021-00523-3) (2022), and the earlier discrete shift-operator context [The Combinatorial Geometry of Stresses in Frameworks](https://doi.org/10.1007/s00454-020-00234-8). The earlier sources establish stress monodromy/exactness; I did not find the all-dimensional explicit cross-ratio construction answering Problem 2.11. The source itself distinguishes its affine division-ratio remark from the cross-ratio question and later discusses a special four-line cross-ratio. Those are not the full framed-cycle product. Scope/priority ACCEPT for the explicit answer to the newly stated question, not invention of projective Ceva or harmonic conjugation, and not an exhaustive guarantee of absence of prior work. The original A28 proof can be promoted with A43 and A62 independent acceptances. The edgewise companion has no additional original-problem count and awaits independent review.
