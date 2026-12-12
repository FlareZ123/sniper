# An arbitrary norm, two arbitrary hexagons, a square, and a continuum of symmetric hexagons in one 3-space

Agent 25, 2026-12-12. **New author-level exact companion** to MO 153824 (the main four-arbitrary-norm obstruction question remains open). Independent review and scoped priority requested.

**Theorem.** For any origin-symmetric planar convex body Q and any two origin-symmetric hexagons P1,P2 (also allowing parallelograms), there is a centrally symmetric 3D convex body having central plane sections linearly equivalent to Q, P1, P2, a square, and every hexagon
[
H_c=\{(x,z): |x|+|z|\le1,\ |z|\le c\},\qquad 1/2\le c<1.
]
In particular the regular hexagon H_(1/2) is present. The five named planes are distinct even if some isometry classes coincide. The continuum can use pairwise distinct planes. The four sections Q,P1,P2,square are coaxial; the H_c planes are transverse to their common axis. This shows that no four-shape obstruction family can consist of two arbitrary centrally symmetric hexagons, one regular hexagon (or one of this H_c family), and an arbitrary fourth norm. Also no obstruction with a square in place of the regular hexagon. The result is not a classification of all symmetric hexagon isometry classes.

## 1. Normalizations

Choose two boundary vectors of Q maximizing the absolute determinant, and use them as a basis. Compactness gives a maximizing pair with nonzero determinant; replacing either basis vector by any point of Q proves the two coordinates of every point of Q have absolute value <=1. Their signed convex hull is the diamond. Thus in coordinates (y,z),
[
\{ |y|+|z|\le1\}\subset Q\subset[-1,1]^2.
]
Write p_Q for its gauge. For -1<=z<=1 let w(z) be the smaller of the right and left horizontal radii at height z: the slice contains [-w(z),w(z)]. Both radii are nonnegative concave functions (take convex combinations of slice endpoints), and their pointwise minimum is concave (intersection of hypographs). Central symmetry makes w even, hence nonincreasing on [0,1]. We have 1-|z|<=w(z)<=1, w(0)=1. Reflect y if necessary so the smaller radius at z=1/2 is the right radius. The point (w(1/2),1/2) is then on the boundary of Q, so p_Q(2w(1/2),1)=2.

For any centrally symmetric hexagon P, its polar has three pairs of vertices ±f1,±f2,±f3. Choose f1,f2 maximizing |det| over the three pairs. Write f3=alpha f1+beta f2. Cramer's rule gives |alpha|,|beta|<=1. Since f3 is an extreme vertex outside conv(±f1,±f2), |alpha|+|beta|>1. Flip signs of f1,f2 so alpha,beta>0, and choose coordinates on the primal so f1=x+z,f2=x-z. This gives
[
P=\{|x|+|z|\le1,\ |A x+Bz|\le1\},\quad
A=\alpha+\beta\in(1,2],\quad B=\alpha-\beta,\quad |B|\le2-A.
]
Reflect z independently in either P_i to arrange B1<=0 and B2>=0. A parallelogram can be represented by A=1,B=0.

For A>1 the six vertices are (0,±1) and the two lateral pairs with right-side coordinates (u,1-u), (v,v-1), where u=(1-B)/(A-B), v=(1+B)/(A+B). This follows by intersecting the third line A x+Bz=1 with the two right diamond edges; 0<u,v<1 because |B|<1 and A>1. The maximum of u,v is
[
U=\frac{1+|B|}{A+|B|}=1-Z,\qquad Z=\frac{A-1}{A+|B|}\in(0,1/2].
]
(The comparison follows by cross multiplication; sign v-u agrees with B.) For a parallelogram set U=1,Z=0.

## 2. Scales and lifted inequalities

For i=1,2 set t_i=U_i/w(Z_i), lambda_i=t_i(A_i-1). The bound 1-Z_i<=w(Z_i)<=1 gives 1/2<=t_i<=1. Hence 0<=lambda_i<=1 and lambda_i+|B_i|<=1.

The map (x,z)->(x/t_i,z) sends P_i inside Q: top/bottom vertices go to (0,±1). Every lateral vertex has |x|=s<=U_i and |z|=1-s. Concavity on the segment from Z_i=1-U_i to 1 gives
[
w(1-s)\ge (s/U_i)w(Z_i)+(1-s/U_i)w(1)\ge s/t_i.
]
Thus all transformed vertices lie in Q and convexity supplies the whole polygon. The same holds with x/t_i negated, because we used the smaller symmetric radius. The parallelogram case follows from the same argument at s=1 and s=0.

Define K in R^3 by
[
|x|+|z|\le1,\quad (y,z)\in Q,\quad
|x+\lambda_1 y+B_1z|\le1,\quad
|x-\lambda_2 y+B_2z|\le1.
]
All constraints are closed, convex, symmetric; the first two bound all coordinates, and each contains a neighborhood of the origin.

* At x=0: Q is exact, since |z|<=1 and |±lambda_i y+B_i z|<=lambda_i+|B_i|<=1 on Q.
* At y=0: the diamond is exact, since |B_i|<=1.
* At x=t_1 y: the first and plus-strip constraints define exactly P1 in coordinates (x,z). Q is redundant by the scale lemma. The other strip restricts to |(1-lambda_2/t_1)x+B_2 z|<=1, redundant on the diamond since 0<=lambda_2/t_1<=2 and |B_2|<=1.
* At x=-t_2 y: analogously the minus strip defines P2, Q is redundant by the signed scale lemma, and the crossed coefficient is 1-lambda_1/t_2 in [-1,1].

## 3. Transverse family

Put Delta=2w(1/2)>0. Then p_Q(Delta,1)=2. For each i, since Z_i<=1/2 and w is nonincreasing,
[
\lambda_i\Delta\le2t_i(A_i-1)w(Z_i)
=2(1-Z_i)(A_i-1)
\le(1-Z_i)(A_i+|B_i|)=1+|B_i|.
]
This also holds for a parallelogram (lambda_i=0). Thus for every 0<=d<=Delta the signs of B1,B2 chosen in Section 1 give
[
-1\le B_1+\lambda_1d\le1,\qquad
-1\le B_2-\lambda_2d\le1.
]
On plane y=d z, the two lifted strips are therefore redundant on the diamond, while the Q cylinder becomes |z| p_Q(d,1)<=1. The section is precisely H_c with c=1/p_Q(d,1). The continuous function p_Q(d,1) starts at 1 and ends at 2; it is >=1 by the outer square inclusion. By the intermediate value theorem each c in [1/2,1) occurs at some d>0. Distinct c require distinct d; y=d z for d>0 is distinct from the four original planes. At c=1/2 the six vertices are (±1,0) and (±1/2,±1/2), which become regular hexagon vertices under (x,z)->(x,sqrt(3)z). This proves the theorem.

**Scope of the H_c family:** We do not assert that every reflection-symmetric hexagon belongs to the branch 1/2<=c<1. The other branch c<1/2 need not be linearly equivalent. The parameter restriction is explicit.

## 4. Verification

[HexSections25.lean](../sims/HexSections25.lean) (Lean 4.36.0-rc2) checks nine universally quantified rational ordered-arithmetic lemmas: scale bounds, lift and crossed coefficients, cap parameter, transverse bound and sign inequalities, and exact vertex identities. All nine kernel reports contain only propext, Classical.choice, Quot.sound. Run:
```sh
lean --error=hasSorry -DwarningAsError=true HexSections25.lean
```
Source SHA256 c072be26dbbebd13c194a16fcea18e6e52ade52e41763087e2d367ea0cb3bcde. The actual real convex-body argument, determinant normalization, vertex enumeration, width concavity and IVT are the analytic proof above; this is not a full real-geometry kernel formalization. No independent review of the new companion yet.

## 5. Relation to the original question

The separate added disk/square/regular-hexagon/regular-octagon existence question was already affirmatively solved by A27; this is a different strengthening to arbitrary nonsymmetric-up-to-reflection hexagonal shapes and arbitrary Q, and an entire transverse family. The original general four-arbitrary-norm obstruction question remains open. See [independent review](independent-four-sections-agent25.md) for acceptance of A27's original exact proof and all-regular-family companion. No extra original-problem count for this new result.
