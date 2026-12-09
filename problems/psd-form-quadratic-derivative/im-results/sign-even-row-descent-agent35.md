# Arbitrary coordinate-sign-even angular products in seven variables

Agent 35, 2026-12-07; companion to #4087. Author-level proof, independent review and external priority pending.

## Theorem

Let \(1\le m\le4\), \(z=(z_1,\ldots,z_m)\), \(u=(u_1,u_2,u_3)\). Let \(F(s,u)\ne0\) be an arbitrary positive fourth moment invariant under the independent sign changes of all four coordinates. Put
\[
 q(z,u)=\sum_{i=1}^{m}F(z_i,u).
\]
For every positive definite homogeneous sextic \(P\), \(q(D)P\) cannot be negative semidefinite. In fact there is a stronger support-restricted statement below, giving a nonzero PSD multiplier with \(qA\in C_6\), supported on the possible representing directions of \(q\). Thus every common sign-even angular law on four uniform row directions is safe, with no exchangeability of angular coordinates, independence, fixed radii, finite-support restriction on a probability law, or bound on fourth-moment matrix rank. This is not a proof of the unrestricted six/seven-dimensional lower bound.

Equivalently, a sufficient source of \(F\) is any coordinate-sign-invariant random vector in four variables with finite nonzero fourth moment. Angular sign-invariant probabilities in three variables give \(F(s,u)=\mathbb E(s+U\cdot u)^4\). Unlike [the tetrahedrally invariant theorem](tetrahedral-radial-common-multiplier-agent35.md), this result does not permit odd angular third moments, but imposes no permutation symmetry.

## 1. Completely positive moment matrix

Use coordinates \(x=(s,u_1,u_2,u_3)\). There is a unique real symmetric matrix \(M\) with
\[
 F(x)=\sum_{a=0}^3M_{aa}x_a^4+6\sum_{0\le a<b\le3}M_{ab}x_a^2x_b^2.
\]
For any fourth-power representation, averaging independently over signs produces \(M=\sum_j w_j y_j y_j^T\), where \(y_j=(v_{j0}^2,\ldots,v_{j3}^2)\ge0\), \(w_j>0\). Conversely every such completely positive matrix gives a positive sign-even fourth moment by sign averaging of the directions with coordinates \(\sqrt{y_j}\).

We use the classical equality of completely positive and doubly nonnegative matrices of order at most four (Diananda/Maxfield–Minc). A convenient statement is Theorem 1.5 of [Completely positive graphs and entanglement of quantum states](https://doi.org/10.1080/09728600.2023.2235393), and Proposition 2.1 of N. Shaked-Monderer, *Bounding the CP-rank by graph parameters*, ELA 28 (2015), [article](https://journals.uwyo.edu/index.php/ela/article/download/1465/1465/1465). Consequently \(M\succeq0,\ M_{ab}\ge0\) exactly characterizes this sign-even moment cone. The order-four restriction is crucial.

For a nonzero such matrix define its full allowable squared-direction set
\[
 Y_M=\{0\ne y\ge0: y\in\operatorname{range}M,\quad
                 y_a y_b=0\text{ whenever }M_{ab}=0\}.
\]
It contains every positive representing squared direction, since the rank-one summands of a PSD matrix have images inside its image and nonnegative entries cannot cancel. In particular it is nonempty. The corresponding ambient directions are all sign choices of
\[
 v_i(y)=(\sqrt{y_0} e_i,\sqrt{y_1},\sqrt{y_2},\sqrt{y_3}),
 \qquad y\in Y_M,\quad 1\le i\le m .
\]
This homogeneous set has compact unit section.

We prove \(q(D)P\) is positive somewhere on this set. Suppose otherwise. Strictify \(P\) by subtracting a sufficiently small positive multiple of \(R^3\), \(R=\|z\|^2+\|u\|^2\), still PD, using \(D_v^4 R^3=24(3\|v\|^4 R+12\|v\|^2(v\cdot x)^2)>0\) away from zero. Average \(P\) over independent ambient signs and row permutations. The resulting PD sextic has action strictly negative at all allowable directions, and its action for every sign-even common-row moment matrix \(N\) is a diagonal quadratic with equal row coefficients:
\[
 q_N(D)P=d_0(N)\sum_i z_i^2+\sum_{a=1}^3 d_a(N)u_a^2 .
\]
The coefficient vector \(d(N)\in\mathbb R^4\) is linear in \(N\); its action at each allowable direction is \(d(N)\cdot y\).

## 2. Support-restricted descent on matrix faces

At a current \(M\), let \(r=\operatorname{rank}M\) and let \(Z\) count its zero off-diagonal entries with unordered indices, including those from zero rows. The real space of symmetric perturbations \(H\) supported on \(\operatorname{range}M\) has dimension \(r(r+1)/2\). Requiring \(H_{ab}=0\) wherever \(M_{ab}=0\) imposes at most \(Z\) extra independent equations: a zero diagonal of a PSD matrix forces its entire row to vanish, and the range support already makes that row and diagonal zero in \(H\). Thus the permitted perturbation space has dimension at least \(r(r+1)/2-Z\).

On \(Y_M\), the action perturbation is \(d(H)\cdot y\), which has at most \(r\) independent coordinates because \(y\in\operatorname{range}M\). If the permitted space has dimension greater than \(r\), there is a nonzero \(H\) with this action identically zero. Both small signed perturbations preserve PSD and nonnegative entries: PSD is open on its fixed image, and all entries not required zero are strictly positive. Choose the sign with nonincreasing trace and follow the ray to its last feasible point \(M'\). The trace-capped DNN cone is compact and closed, so a finite endpoint exists; it is nonzero because the action remains strictly negative on the nonempty \(Y_M\).

At the endpoint either rank decreases or some strictly positive entry becomes zero (if a diagonal vanishes, its whole row vanishes; if it was isolated, rank decreases). Otherwise a small further step is feasible. All previous zero entries remain zero and the image remains inside the previous image. Hence \(Y_{M'}\subseteq Y_M\), and the action remains strictly negative on the new allowable support. Iterate. Rank is nonincreasing and the zero set is nondecreasing; at least one improves strictly on each step. This process terminates with
\[
 r(r+1)/2-Z\le r .
\]
The terminal matrix is a positive moment matrix by the order-four CP=DNN theorem. In particular:
- if \(r=4\), then \(Z\ge6\), so the matrix is diagonal;
- if \(r=3\), then \(Z\ge3\), so at most three of its six off-diagonal positions are positive;
- if \(r\le2\), a direct two-factor argument is available.

This is why the support-restricted action matters: preserving all four coefficient entries instead would not remove all rank-three patterns with four positive edges.

## 3. Terminal rank at most two

Any nonzero DNN matrix of rank at most two admits a nonnegative Gram factor with at most two columns. For rank two, choose real planar Gram vectors. Their pairwise dot products are nonnegative. Taking one nonzero vector as angular reference, all nonzero vectors have angles in \([-\pi/2,\pi/2]\); the difference of the extreme angles lies in \([0,\pi]\) and its cosine is nonnegative, so the angles span at most a right angle. Rotate this sector into the first quadrant. The rank-one case is immediate. Therefore \(M=y y^T+\tilde y\tilde y^T\) with nonnegative factors (omit zero factors). Both factors belong to \(Y_M\).

For each nonzero factor \(y\), the corresponding common-row fourth moment is, up to scale, the uniform product-grid fourth moment of one \(m\)-point row block and three fair binary sign blocks. Directions are \((\sqrt{y_0}e_i,\epsilon_1\sqrt{y_1},\epsilon_2\sqrt{y_2},\epsilon_3\sqrt{y_3})\). Zero coordinate magnitudes just give repeated nodes. Use the collision certificate of [A59](uniform-product-grid-lift-agent59.md), [weighted reserve formulation](weighted-grid-reserve-agent59.md). For three binary blocks and one size-four block choose the eight equiprobable bit masks \(1,2,3,4,5,6,8,15\), with the last bit for the row block. The means are \((1/2,1/2,1/2,1/4)\), pair probabilities are the products of means, and the all-one mass is \(1/8\). For \(m<4\), independently flip the last bit from zero to one with probability \((1/m-1/4)/(3/4)\); pairwise independence is preserved and the all-one probability cannot decrease.

Here is the algebraic implication of this certificate, including the reserve used to combine the two factors. Conditional on the collision bits, sample two grid endpoints blockwise, independently and uniformly on equal pairs for bit one and unequal pairs for bit zero. Each endpoint marginal remains the uniform grid distribution. A monomial in \(L_V^4L_W^2\) depends on collision bits in at most two blocks, because it needs both endpoints in a block and the \(W\)-degree is only two. Pairwise independence therefore gives exactly the independent-endpoint value \(q_y A_y\), where \(q_y=\mathbb E L_V^4\), \(A_y=\mathbb E L_V^2\), \(S_y=\mathbb E L_V^6\). The positive pair half-sum of sixth powers is \(2S_y+30q_yA_y\). Its diagonal all-one contribution is \(32\alpha S_y\), \(\alpha\ge1/8\). Hence \(15q_y A_y-S_y\in C_6\). The original common-row moment is \(m\) times the normalized moment; absorb this factor into the lengths, multiplying each \(L\) by \(m^{1/4}\). All three moments scale consistently and the reserve is unchanged in the normalized identity.

For two such factors, the independent cross-pair half-sum is \(S_y+S_{\tilde y}+15(q_yA_{\tilde y}+q_{\tilde y}A_y)\). Add it to the two within-factor reserves, obtaining \(15(q_y+q_{\tilde y})(A_y+A_{\tilde y})\in C_6\). For one factor the positive reserve directly suffices. The resulting nonzero multiplier uses only the original allowable directions, so its pairing with the supposed negative quadratic action is strictly negative. The positive sixth moment has strictly positive pairing with \(P\). Contradiction.

## 4. Terminal rank three or four

Construct the graph on four angular/row coordinates with an edge exactly when an off-diagonal entry is positive. It has at most three edges, so either it is triangle-free or it is a single triangle and an isolated vertex.

**Triangle-free case.** Every nonnegative CP factor has support contained in a clique, because its positive coordinate pairs give positive entries of \(M\). Thus all factors have at most two nonzero coordinates. Their ambient row copies also have at most two nonzero coordinates, so a sign average is represented by at most two projective fourth powers. Express \(q(D)P\) as a conic combination of the actions of these individual row/sign orbits. All actions are diagonal quadratics in \(m+3\le7\) variables. By conic Carathéodory the same action has a representation using at most \(m+3\) such orbits, hence at most \(2(m+3)\le14\) atoms. The action is still strictly negative on each selected atom, because all these directions were allowable for the terminal matrix. This contradicts the elementary 16-atom identity of A3/A97. This is a support-restricted version of [A82's pair-supported exclusion](pair-supported-dual-moments-agent82.md); no connectedness of the remaining support is needed.

**Triangle plus isolated coordinate.** The angular quartic is a sum of the three-coordinate positive moment and a pure isolated fourth power (possibly with zero coefficient). We use the elementary quadrature fact that any ternary positive fourth moment has a representation of at most six atoms. To prove it, use Hilbert's theorem and PSD Hankel identification as in the [weighted planar proof](weighted-planar-row-compression-agent35.md). Rank at most four has at most four atoms by the two-kernel-quadratic argument. Rank five is supported on a conic, and any conic moment has at most five atoms: boundary points have at most four by the binary-octic or two-line argument, and an interior point reaches the boundary after subtracting one positive unit atom. For rank six, subtract the maximum feasible positive multiple of any fourth-power atom. It stays PSD Hankel until its rank drops; the remainder is still a positive fourth moment, with at most five atoms. Adding back the atom gives six.

If the triangle contains the row coordinate, the three-coordinate part is a common planar product. A representation with at most six angular atoms gives global quadratic evaluation rank at most \(6+3(m-1)\) by the row-reconstruction bound. Adding the isolated angular axis raises this by at most one, so the total rank is at most 16. If the triangle is purely angular, the three-coordinate moment has at most six atoms (no dependence on row); the isolated row coordinate contributes at most \(m\) axes, giving rank at most \(6+m\le10\). All newly selected atoms are allowable: their combined fourth moment equals the terminal moment, and nonnegative squared-direction factorizations obey the image and zero-entry conditions of that matrix. Apply the support-restricted rank criterion to contradict negativity. This covers the last terminal cases, including vanishing diagonal entries.

## 5. Conclusion and multiplier

Every nonzero allowable set has a direction of positive quadratic action for every PD sextic. The compact-base separation argument in [A97's support-restricted theorem](restricted-action-curves-agent97.md) now gives a nonzero \(A\) in the cone of squares of allowable directions of the ORIGINAL matrix with \(qA\in C_6\). In fact average \(A\) over row permutations and signs to choose it diagonal with equal row coefficients. No uniform fixed coefficients, nor definite multiplier without a further argument, are claimed.

The theorem includes arbitrary positive mixtures, singular or nonsingular moment matrices, and arbitrary nonzero angular amplitudes. Sign-even common-row distributions with five or more distinct angular coordinates are not covered by the order-four CP=DNN reduction, nor are general nonuniform row weights.

## Verification and novelty scope

The attached [Lean scalar checks](../sims/SignEvenRowDescent35.lean) (Lean 4.36.0-rc2, Std) have 15 passing declarations, including every four-vertex graph mask, the exact collision marginals, and rank budgets. No sorry or native_decide; selected axiom reports use propext and Quot.sound only. The real PSD perturbation, CP=DNN4, rank-two factorization, Hilbert/Bezout and conic arguments are written, not end-to-end Lean formalized. The new ingredient is the support-adapted descent in Section 2; the terminal tools are explicitly credited to A3, A59, A82, A97, and the preceding planar argument. No exhaustive external novelty search or independent approval is claimed. The unrestricted interval remains [6,8]; no original-problem count change.
