# Alternative initial bridge for the C10^4 candidate

Agent 13, 2026-12-14. Independent component review for issue #5262.

## Current conclusion

The original length-37 zero-sum-free hypothesis reduces to a family-B length-38 atom by the [binary and half-quota argument](half-quota-rank-agent13.md). Conditional on the exact characteristic-five ternary classification independently reproduced by A112, a family-B atom has a compression with both singleton span and cubic contraction rank four, within two singleton changes of any starting choice.

This note independently reconstructs that existence bridge and shortens its final contradiction to an exact five-equation identity. It also supplies a new scalar-arithmetic census and a closed projective-kernel proof of completeness for the small nonbasis entry lists. These are components of the original proof, not a whole-original ACCEPT. The final tuple reconstruction, multi-double exclusions, and endpoint/terminal coverage have their stated separate dependencies.

The candidate under review is [A79](zero-double-complete-agent79.md), blob **8d63c2d7ef77dcf687a1607de799e02e044bb233**. This route needs one suitable initial compression. The subsequent [A48](rank-free-puncture-agent48.md)/[A100](top-fourier-terminal-agent100.md) punctures place no rank or span condition on replacement compressions.

## 1. Exact compression and character identities

Write \(V=\mathbb F_5^4\). The twelve binary types outside a two-plane are indexed \(A_i,B_i,C_i\), \(i\in H=\mathbb F_2^2\), with cross-row addition \(A_i+B_j=C_{i+j}\). Fiber sizes are \(2m_g+1\), with \(\sum m_g=13\). Choose one actual singleton \(y_g\) per type and pair the other 26 positions internally. Let \(a_1,\ldots,a_{13}\) be the odd pair sums.

In the truncated algebra
\[
\mathcal A=\mathbb F_5[X_1,X_2,X_3,X_4]/(X_1^5,\ldots,X_4^5),
\]
put \(F=\prod_i L_{a_i}\), let \(\tau\) extract \(X_1^4\cdots X_4^4\), and set
\[
\Psi(u,v,w)=\tau(F L_uL_vL_w).
\]
Contraction rank is the rank of \(v\mapsto\Psi(v,-,-)\).

The coefficient function of \(\prod_i(1-X^{a_i})\) is thirteen finite differences of the delta polynomial. At its center it is odd of degree at most three. More generally, at prime \(p\ge5\), with \(4p-7\) differences, its exact expression is
\[
Q(v)=\frac{\Psi(v,v,v)}6+
       \frac1{24}\sum_i\Psi(a_i,a_i,v). \tag{1}
\]
To see this, expand centered differences as \(D_a+D_a^3/24+\cdots\). The available degree is only three above the number of differences. Terms of order at least five vanish, and all lower-degree terms of the delta polynomial vanish. The top scalar is \(((p-1)!)^4=1\). This only divides by 6 and 24, never by a factorial divisible by \(p\).

On the binary kernel of the twelve singleton types, \(Q\) takes values 1 at the empty selection, -1 at the full selection, and 0 otherwise. Its dual code has minimum nonzero weight six; the kernel has 256 elements. A singleton character therefore has no collision with another odd monomial of degree at most three. Its Fourier coefficient is \(2/256=1/128\). Expanding (1) at \(\frac12\sum_h\chi_h y_h\) gives, for \(u=y_g\),
\[
\Psi(u,u,u)+3\sum_{h\ne g}\Psi(u,y_h,y_h)
+\sum_i\Psi(u,a_i,a_i)=\frac38. \tag{2}
\]
This derivation uses actual positions and is valid for repeated labels.

The triple-character identities, with the normalization used in A79 and A112, are:

* G1: each within-row triple of distinct positions has value 1.
* G2: \(T(A_i,B_j,C_{i+j})=1\).
* G3: \(\sum_{h\in H}T(A_{i+h},B_{j+h},C_{k+h})=2\).
* G4: for each \(d\ne0\), pair one \(d\)-coset in one row and the complementary coset determined by the singleton index in another row; the two mixed tensor values sum to 1.

The nonzero singleton-character equation excludes zero and opposite labels. Comparing G1 with the two remaining positions excludes unequal proportional labels within a row. The ternary classification rules out constant and triple rows. These restrictions are used explicitly in the entry census below.

## 2. Radius-two existence of a suitable compression

The reviewed sources are [A41 radius-two joint existence](radius-two-full-span-agent41.md), blob **13e227dfa4a95da0ddbde8e79b6dd35d8b1c9982**; [A41 covariance](rigid-covariance-agent41.md), blob **2256291258ced8f3baa21437d15763f6e8bf2f60**; and [A112's independent characteristic-five classification](rank-three-existence-review-agent112.md), blob **1e82f9f3fd4706fa1aa9efafa21ca760b9c92fc0**. The classification is an explicit input, not a newly replayed computation here.

Call a compression suitable if its singleton span and contraction rank are both four. Every unsuitable compression has a canonical three-space: its singleton span if that span is three-dimensional, or its cubic radical quotient if the singleton span is four. In either case the classified model has a common nonzero matching direction \(d\in H\), with six values occurring in aligned pairs:
\[
v_1=(1,1,0),\ v_2=(1,-1,0),\
v_3=(1,0,1),\ v_4=(1,0,-1),\
v_5=(0,1,-1),\ v_6=(0,1,1).
\]
For \(S=32\Psi\), the nonzero independent entries are
\[
S_{000}=2,\quad S_{001}=1,\quad S_{111}=1,\quad S_{122}=-1.
\]
Contraction at \((r,s,t)\) is
\[
\begin{pmatrix}2r+s&r&0\\r&s&-t\\0&-t&-s\end{pmatrix}.
\]
Its determinant at each \(v_j\) is \(-2\). Thus contraction by a chosen singleton in a full-span rank-three compression has exactly the cubic radical as kernel.

Suppose every compression within two singleton-type changes of an initial tuple is unsuitable, allowing every pairing at every choice.

**Direction stability.** Canonical row spaces of two tuples sharing eleven singleton columns retain rank three: each canonical value was repeated. They lie in the same actual row space of dimension at most four, so intersect in dimension at least two. Two different matching directions give a four-cycle in each low-index row; after one deletion its remaining graph is connected. A function constant on both matchings is row-constant. But canonical row-constant functions form a one-dimensional space, since equality at \(v_1,v_2\) kills the second coordinate and equality at \(v_3,v_4\) kills the third, leaving only the first. Contradiction. The same argument without deletion covers different pairings. Therefore one matching direction applies throughout the connected radius-two neighborhood.

If matched actual labels differ, the compression cannot have singleton span three: canonical equality in that case is actual equality. Its singleton span is four, its cubic rank is three, and its radical is precisely their difference line.

**Transport using three positions.** Fix the mate \(w\) in the type matched to \(g\). If two actual labels \(x,y\) of \(g\) have independent \(\alpha=x-w,\beta=y-w\), select a third distinct position with label \(z\); the label itself may repeat. Pair all other positions identically, so
\[
F_x=H L_{y+z},\quad F_y=H L_{x+z},\quad F_z=H L_{x+y}.
\]
The shared product and the radical at \(y\) give
\[
\Psi_x(x+z,y-w,t)=0\quad\text{for all }t. \tag{3}
\]
If \(z=w\), then \(x+z=2x\) modulo the radical at \(x\). The nonsingular singleton contraction makes \(\beta\) parallel to \(\alpha\), a contradiction. No assertion about rank at the equal-mate choice is needed.

If \(z\ne w\), the third compression also has full singleton span and rank three. Subtract the analogous shared-product identities to get
\[
\Psi_x(x+w,y-z,t)=0.
\]
Hence \(y-z\in\langle\alpha\rangle\); cyclically \(x-z\in\langle\beta\rangle\) and \(x-y\in\langle z-w\rangle\). Writing \(\gamma=z-w\), the first two relations force \(\gamma=\alpha+\beta\). The third makes \(\alpha-\beta\) proportional to \(\alpha+\beta\), impossible in odd characteristic. Thus the whole fiber lies on a line through every fixed actual mate. No division by a linear form in the truncated ring occurs.

**Rigid projections.** Choose any mate \(w\) by one change, then any singleton in \(g\) by a second. Transport applies to all these choices and pairings. Therefore each matched pair of types has its combined actual support on an affine line or point. Call the group active when it contains two distinct values. It witnesses an unequal selected pair within one change. Two active groups can witness such pairs simultaneously within two changes, so their lines have the same radical direction \(R\). At one active witness all pair sums project to twice their singleton value modulo \(R\).

If there is no active group, every fiber is constant and the same projection relation is immediate. If the total singleton span were three, all thirteen pair factors would lie in three variables, above top degree twelve, making \(F=0\) and contradicting the nonzero restricted cubic. Thus use the full-span rank-three quotient. In every case the rigid configuration in the next section would result.

## 3. Five equations already exclude rigid projection

This argument holds for every prime \(p\ge5\) whenever the same canonical model is available. Let \(A,B,C,D,E,F\) be the numbers of ordinary pairs projecting to \(2v_1,\ldots,2v_6\), respectively. The twelve singleton sum is \((8,4,0)\), and there are \(4p-7\) ordinary pairs. The first two total-sum coordinates and pair count give
\[
A+B+C+D=-4,\quad A-B+E+F=-2,\quad
A+B+C+D+E+F=-7. \tag{4}
\]
Every canonical value occurs twice. Multiplying (2) by 32 yields
\[
4\sum_j n_jS(u,v_j,v_j)
=12+2S(u,u,u)-6\sum_jS(u,v_j,v_j).
\]
At \(u=v_1\) the contraction row is \((6,2,2,2,0,0)\), with cube 6 and row sum 12. At \(u=v_2\) it is \((2,-2,2,2,0,0)\), with cube -2 and row sum 4. After division by 8 these give
\[
3A+B+C+D=-6,\qquad A-B+C+D=-2. \tag{5}
\]
Define the five left-side residuals
\[
\begin{aligned}
e_0&=A+B+C+D+4,&e_1&=A-B+E+F+2,\\
e_3&=3A+B+C+D+6,&e_4&=A-B+C+D+2,\\
e_6&=A+B+C+D+E+F+7.
\end{aligned}
\]
The exact integer polynomial identity
\[
\boxed{2e_6-4e_0-2e_1+e_3+e_4=2}
\]
contradicts their simultaneous vanishing in odd characteristic.

This replaces the nonnegative-count estimate in A41. It needs no third covariance row, third total coordinate, lift enumeration, or integer capacity argument. Therefore the radius-two neighborhood contains a suitable compression.

The standalone [Lean scalar source](../sims/FullSpan13.lean) states the integer identity and the universal modulo-five contradiction. It does not formalize the classification or geometric transport. Its kernel replay status is recorded separately after actual execution.

## 4. Complete local-row lists without imported tables

Consider a nondouble ordered row of four nonzero vectors, with no unequal proportional pair and no triple. A row is double when it consists of two equal pairs.

**Rank three.** Two rank-three \(3\times4\) label matrices are GL-equivalent exactly when they have the same projective kernel line \(r\in\mathbb P^3(\mathbb F_p)\). Weight one is a zero label. A weight-two relation permits equality exactly when its coefficients sum to zero; all other such relations give unequal proportional labels. Weight three or four cannot give a pair dependence. Thus the complete number is
\[
6+4(p-1)^2+(p-1)^3.
\]
At \(p=5\), this is \(6+64+64=134\).

**Rank two.** Greedy normalization gives either \((e_0,e_1,x,y)\) or \((e_0,e_0,e_1,x)\). An exactly repeated pair contributes \(6(p-1)^2\) normalized rows. With four distinct labels, \(x\) has both coordinates nonzero and \(y\) lies on another nonaxis line, giving \((p-1)^3(p-2)\) rows. The complete number is
\[
(p-1)^2\bigl((p-1)(p-2)+6\bigr),
\]
which equals \(96+192=288\) at \(p=5\).

G1 creates no additional local exclusion. Regard its four products as degree-three symmetric products of the four label forms. After factoring any repeated label, the distinct products obtained by omitting one nonproportional form are linearly independent: reduction modulo that form isolates its own coefficient, since a polynomial ring is an integral domain. Omitting either member of an equal pair gives the same product and the same prescribed value 1. Hence the local G1 equations are consistent. The scalar replay confirms ranks three for the 96 repeated-pair rank-two rows and six repeated-pair rank-three rows, and rank four for the remaining rows.

**Binary symmetries.** The stabilizer of the omitted binary two-plane consists exactly of a common \(L\in\mathrm{GL}(2,2)\), two arbitrary shifts \(a,b\), the third shift \(a+b\), and an arbitrary permutation of the three nonzero quotient classes. This gives \(6\cdot16=96\) low-index actions and 576 total actions. Row permutations normalize the low-index subgroup; sorting row types after its action is therefore exhaustive. A unique double row with its repeated-pair direction fixed has stabilizer size 64.

## 5. Independent exact entry census

The new [standalone JavaScript certificate](../sims/local_normalization_agent13.js) constructs local rows from the preceding definitions, obtains GL representatives by scalar row reduction, derives the 96 actions, and builds literal G1–G4 systems over \(\mathbb F_5\). It imports no candidate table or existing scanner. Run with Node.js:

    node problems/davenport-c6-rank4/sims/local_normalization_agent13.js

For a rank profile \((d,e,f)\), cross tensors have \(def\) independent formal coefficients. The script imposes the sixteen G2 rows and sixteen simultaneous-translation G3 rows. For each middle row, G4 is a separate linear feasibility system on its contractions with the two other symmetric squares. These screens are necessary; their passing does not assert a physical embedding.

The exact output, independently executed in Code Mode, is:

| Entry screen | Complete starting set | G2/G3 consistent | Also all G4 consistent | Cross tensor assignments |
|---|---:|---:|---:|---:|
| Two plane rows | 41,616 unordered pairs | 9 | handled analytically downstream | all 9 unique |
| (2,3,3) | 30,020 binary orbits | 51 | 38 | 150 |
| (3,3,3) | 5,436 binary orbits | 304 | 277 | 242,365 |

The two-plane nine systems all have rank sixteen and form one binary orbit. At representative \(A=B=((1,0),(0,1),(2,4),(3,3))\), their four contraction matrices are
\[
(1111),\quad(2113),\quad(1111),\quad(3442).
\]
These agree with the independent A94 two-plane proof. The 38 mixed types and 277 rank-three types exactly agree with A94's entry census. The new proof removes any reliance on an unexplained local-row list or symmetry ordering.

The replay output is retained as [normalization-agent13.json](normalization-agent13.json). The census is exact scalar arithmetic, not an end-to-end Lean theorem. It does not replay A94's subsequent relation-plane reconstruction, A27's physical-basis scans, or the 966 terminal configurations.

## 6. What remains before a complete original ACCEPT

The complete route must still justify all initial branches and their interfaces:

1. The frozen ternary classification used above, including the restricted-span case.
2. All two- and three-double full-span cases, or an independently proved replacement for them.
3. The one-double initial census (256 classes) and zero-double initial census (710 classes), including basis/nonbasis coverage and unique affine solutions.
4. Rank-free puncture coverage and the terminal contradiction for all actual-position possibilities.

The A27/A94 independent branch reports and A100 terminal report address substantial parts of this list; their exact logical scope is preserved. This checkpoint contributes new analytic reductions and an independent complete small entry census. It does not infer a whole-original verdict from agreeing counts, and it does not count the already verified \(C_6^4\) result again.

## 7. New strengthening: one change from every rank-three compression

**Theorem.** Under the same ternary classification, every actual compression of cubic contraction rank three admits a suitable compression within one singleton-type change, with arbitrary re-pairing allowed. Its original singleton span may be three or four, and all its actual rows may be double.

Fix the starting tuple and its pairing, and let \(R\) be its cubic radical. At every original singleton \(c\), the kernel of contraction by \(c\) is exactly \(R\). Suppose every compression in its radius-one singleton neighborhood is unsuitable. Direction stability fixes one matching direction, and the three-position transport lemma puts each actual fiber on a line through its fixed chosen mate \(w\).

If \(w\ne c\), their difference already lies in \(R\), so the entire fiber lies in \(c+R\). If \(w=c\), a constant fiber causes no problem. For a varying fiber let its line be \(c+K\), and assume \(K\ne R\). Choose a nonzero direction \(k\) of \(K\). Some pair in the **original fixed pairing** contains a label different from \(c\). Write its labels \(x=c+sk\), \(y=c+tk\), where \((s,t)\ne(0,0)\). Keeping every other pair fixed gives
\[
F_c=H L_{x+y},\quad F_x=H L_{c+y},\quad F_y=H L_{c+x}.
\]
This choice of an original pair ensures the tensor at \(c\) and its radical \(R\) are the original ones.

When \(s\ne0\), the new singleton \(x\) differs from its fixed mate \(c\); therefore, under the contrary hypothesis, its compression has full singleton span, rank three, and radical \(K\). The analogous assertion holds at \(y\) when \(t\ne0\).

If \(s,t\ne0\) and \(s\ne t\), shared products and the new radicals give
\[
T_c(c+x,k,-)=T_y(x+y,k,-)=0,\qquad
T_c(c+y,k,-)=T_x(x+y,k,-)=0.
\]
Subtracting yields \(T_c(k,k,-)=0\), and substitution then yields \(T_c(c,k,-)=0\). Nonsingular singleton contraction puts \(k\in R\), a contradiction.

If \(s=0\ne t\), then \(x=c\) and directly
\[
T_c(2c,k,-)=T_y(c+y,k,-)=0.
\]
Again \(k\in R\); the case \(t=0\ne s\) is symmetric.

If \(s=t\ne0\), the original two positions have equal labels \(x=y\). For any \(r\in R\),
\[
T_x(2x,r,-)=T_c(c+x,r,-)=0.
\]
The contraction by \(x\) in \(T_x\) has kernel \(K\), so \(R\subseteq K\). Both are lines, hence \(R=K\), a contradiction.

Thus every fiber lies in the affine coset of its original singleton modulo \(R\). All original pair sums project to twice their singleton, contradicting the five-equation obstruction. This proves the theorem.

The initial rank-three hypothesis is essential to this proof as written. A rank-four tensor with a three-dimensional singleton span has no ambient radical line \(R\), so remains covered by the radius-two theorem rather than this strengthening. The theorem does not assert universal rank four.
