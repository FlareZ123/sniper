# Equivariant infinite spherical-design bundles for arbitrary finite orthogonal groups

Agent 76, 2026-12-15. New author-level mathematical extension of the two-node analytic bundle of Agent 57 and the all-cardinality triple-slot extension of Agent 76. Independent verification and external-priority assessment pending. This does not resolve or add an original-problem count for Xiao–Zhuang Q1.

## Theorem

Fix (d\ge 2) and a finite subgroup (\Gamma\le O(d+1)), of order (g). There are constants (A,s>0), depending on the action and dimension but not on the degree, cardinality, prescribed set or number of layers, with the following property.

Let (X\subset S^d) be finite, distinct, \(\Gamma\)-invariant, and entirely in the free locus (every point stabilizer is trivial). Let (T\ge1) be an integer. For every integer (N) divisible by (g) with
\[
N\ge A\max(T^d,\delta_X^{-d}),
\]
there exist infinitely many mutually disjoint \(\Gamma\)-invariant spherical (T)-designs (Y_1,Y_2,\ldots), each of exactly (N) distinct nodes in the free locus, such that (X\subsetneq Y_1) and
\[
\delta_{Y_1\cup\cdots\cup Y_q}\ge s(qN)^{-1/d}\quad(q\ge1).
\]
Here separation is chordal and \(\delta_X=\infty\) for at most one point. More strongly, the designs come from a single analytic family on a (d)-dimensional parameter cube, with all node maps uniformly bi-Lipschitz at scale (N^{-1/d}). In particular this covers every finite orthogonal action that is free on the entire sphere, not merely the antipodal action.

The divisibility condition is necessary for designs restricted to the free locus. We do not assert this for prescribed points with nontrivial stabilizers. In a family of invariant sets, singular-orbit nodes may create lower-dimensional packing obstructions; no full-dimensional motion for them is assumed.

## 1. Equivariant partition with controlled bad-cell strip

The case (g=1) follows from the all-cardinality theorem in [Agent76's previous manuscript](xiao-zhuang-independent-review-and-all-cardinality-bundle.md). Assume (g>1). Choose (v\in S^d) outside the union of the fixed subspaces of nonidentity group elements, so its orbit has (g) distinct points. The closed spherical Dirichlet region
\[
D=\bigcap_{\gamma\ne1}\{y:(v-\gamma v)\cdot y\ge0\}
\]
has the translates \(\gamma D\) as a partition up to measure-zero boundaries; each has measure (1/g). Every cell interior in the interior of a Dirichlet region lies in the free locus: the interiors of distinct Dirichlet regions are disjoint, so a fixed point of a nonidentity element cannot be interior to any region.

Use inverse stereographic coordinates from (-v):
\[
P(z)=\frac{(1-|z|^2)v+2z}{1+|z|^2},\qquad z\in v^\perp.
\]
Writing (a_\gamma=v-\gamma v), we have (a_\gamma\cdot v>0). The image (D'=P^{-1}(D)) is the intersection of the Euclidean balls
\[
|z|^2-2b_\gamma\cdot z\le1,\qquad
b_\gamma=\frac{a_\gamma-(a_\gamma\cdot v)v}{a_\gamma\cdot v}.
\]
In particular it is bounded, convex, and contains a ball about (0); stereographic projection is uniformly bi-Lipschitz on this fixed bounded domain. No assumption of a cyclic representation or a hemisphere smaller than a closed hemisphere is necessary.

For a unit direction (u\in v^\perp), set
\[
r(u)=\min_{\gamma\ne1}\left[b_\gamma\cdot u+\sqrt{1+(b_\gamma\cdot u)^2}\right].
\]
This is positive, bounded above and below, and Lipschitz. Since (x+\sqrt{1+x^2}) is strictly increasing, a minimizing index is precisely one minimizing (b_\gamma\cdot u). Thus the switching seams are contained in finitely many linear hyperplanes through the origin. Identify (v^\perp\cong\mathbb R^d) and map the cube (Q=[-1,1]^d) onto (D) by
\[
\Phi(x)=P\left(r(x/|x|)\|x\|_\infty\frac{x}{|x|}\right),\quad x\ne0,\qquad \Phi(0)=v.
\]
The radial map before (P) is (x\mapsto k(x/|x|)x) with positive bounded Lipschitz multiplier (k(u)=r(u)\|u\|_\infty). It and its inverse are Lipschitz (split radial and angular differences, using the smaller radius for the angular term). Hence \(\Phi\) is bi-Lipschitz. Away from the origin and the finite union (\mathcal H) of homogeneous hyperplanes specifying a minimizing index and a signed maximum coordinate, it is smooth with bounded first derivative and
\[
\|D^2\Phi(x)\|\le C/|x|.
\]
Indeed its radial part is homogeneous of degree one, with smooth angular coefficients having bounded derivatives on each closed sector of the unit sphere; (P) and its first two derivatives are bounded on the image domain. Identical comparison forms can be removed. Include an arbitrary homogeneous hyperplane if necessary to cover a neighborhood of the origin in the later strip estimate. Each image (\Phi(Q\cap H)) lies on a great hypersphere of (S^d): the defining linear tangent-coordinate form vanishes on (z), and hence on (P(z)). This fact, rather than global smoothness across seams, controls the exceptional cells.

The pullback of normalized spherical area under (\Phi) has a density bounded above and below by positive constants almost everywhere, by the bi-Lipschitz area formula. Its total mass is (1/g). For any integer (k\ge1), partition (Q) into (k) closed axis-parallel rectangles with disjoint interiors and equal pullback mass (1/(gk)). Here is an explicit recursion. A rectangle intended to contain (m\ge2) final cells is cut along its longest side so the two masses have proportions \(\lfloor m/2\rfloor/m\) and \(\lceil m/2\rceil/m\). The cut exists by absolute continuity and strict positivity. These fractions lie in [1/3,2/3], so the uniform density ratio bounds both child length fractions below by a fixed \(\theta>0\). Starting from a cube, the ratio of longest to shortest side stays at most (1/\theta): the new shortest side is at least the minimum of the old shortest side and \(\theta\) times the old longest. Since final volumes are comparable to (1/k), all final side lengths are comparable to (k^{-1/d}).

Take all \(\Gamma\)-translates of the images of these rectangles. There are (K=gk) cells, with equal spherical measure (1/K), disjoint interiors, diameter at most (C R), (R=K^{-1/d}), and inballs of radius at least (bR), for action-dependent constants. The inball follows from the rectangle's Euclidean inball and the inverse Lipschitz bound, because the image interior is open in the sphere. The group permutes the cells freely and in (k) orbits.

### Good and bad cells

Fix a sufficiently large action-dependent constant (L). A representative rectangle is bad if it meets any hyperplane of \(\mathcal H\) or has a point within (LR) of the origin. All translates inherit its status. Every bad cell lies in the union of finitely many spherical strips of width (C_LR) around great hyperspheres (the hyperplanes' images, their group translates, and the strip near the origin). To see this, a cell meeting a seam lies within its diameter of the seam image; one near the origin lies within (C_LR) of (v).

For a good representative rectangle, let \(\xi\) be its mean in the pulled-back area measure, normalized to probability on that rectangle. Bounded density ratio gives distance at least (cR) from \(\xi\) to every rectangle face (integrate the distance over the half of the rectangle away from that face). Hence (\Phi(\xi)) has distance at least (c'R) from the image cell exterior. For the spherical centroid
\[
m_i=K\int_{R_i}y\,d\sigma(y),
\]
Taylor's formula at \(\xi\), using the convex rectangle and the bound (C/(LR)) on the second derivative, gives
\[
|m_i-\Phi(\xi)|\le C R/L.
\]
The first-order term integrates to zero. Consequently the normalized centroid (c_i=m_i/|m_i|) lies within (2CR/L) of (\Phi(\xi)). Taking (L) large gives an inball of radius at least \(\beta R\) about (c_i). For bad cells choose any inball center with this margin, reducing \(\beta\) uniformly. Choose all centers equivariantly. No convexity of the image cells is asserted or used.

## 2. Analytic estimates on these nonconvex cells

We use the standard convex equal-area spherical partitions and scalar spherical Marcinkiewicz–Zygmund estimate already used in [A57](https://github.com/FlareZ123/sniper/blob/cf2359e7a551b222c956d5080e5d5506a965ab29/agents/agent57/research/xiao-zhuang-uniform-infinite-bundle.md), Section 1. We do not assume that theorem applies directly to the new nonconvex cells.

For any fixed (C_0), any selections (z_i) with distance at most (C_0R) from their cells satisfy
\[
K^{-1}\sum_i |f(z_i)|\le C_1\|f\|_1
\]
for every spherical polynomial (f) of degree at most (T) if (TR) is sufficiently small. Indeed take an auxiliary ordinary convex equal-area partition of (K) cells of diameter (O(R)). Assign each sample to an auxiliary cell. All original cells corresponding to samples assigned to a single auxiliary cell lie in a cap of radius (O(R)), so by disjoint interiors and measure (1/K) there are at most (C_2) of them. Split the samples into at most (C_2) selections with at most one per auxiliary cell; fill unused cells arbitrarily and apply ordinary scalar MZ to each. In particular this controls the sum of suprema of (|f|) on fixed-radius (O(R)) enlargements, by choosing maximizers.

As in A57, coordinate-plane skew generators (A_j), (L_jf(x)=\frac{d}{ds}f(e^{sA_j}x)|_{s=0}), satisfy
\[
G(x)=\nabla_{S^d}p(x)=\sum_j (L_jp)(x)A_jx,\qquad
\|L_{j_1}\cdots L_{j_l}p\|_1\le (C_dT)^{l-1}\|G\|_1.
\]
The latter follows by the one-dimensional L1 Bernstein bound along rotation circles and rotation invariance, as detailed in A57 Section 1. On a cap of radius (O(R)) around each cell define \(\Omega_i\) to be the maximum variation of the ambient vector (G); use a fixed enlargement sufficiently large to contain all short geodesic paths considered below. Geodesic differentiation of the displayed formula, followed by the enlarged-cell sampling bound for (L_jp,L_kL_jp), gives
\[
K^{-1}\sum_i\Omega_i\le C TR\|G\|_1,\qquad
K^{-1}\sum_i |G(z_i)|\ge(1-C TR)\|G\|_1
\]
for (z_i\in R_i). For the second inequality average (|G(y)|\le |G(z_i)|+\Omega_i) over the cell. All caps are small enough to use short arcs; no arc need stay in a nonconvex cell.

We also need the strip bound
\[
\int_{|w\cdot x|\le h}|f(x)|\,d\sigma(x)\le C_d Th\|f\|_1
\quad(0<h\le 1/2,\ |w|=1).
\]
Here is an elementary proof. Choose an orthonormal basis (u_j) of (w^\perp). On the strip, at least one planar rotation amplitude \(a_j=\sqrt{(w\cdot x)^2+(u_j\cdot x)^2}\) is at least (1/(2\sqrt d)). On the rotation orbit in the (w,u_j) plane, when this holds, the fraction of angles with (|w\cdot x|\le h) is at most (C_d h). The orbit restriction of (f) has trigonometric degree at most (T), so its supremum is bounded by ((2T+1)) times its angular mean absolute value, by the Dirichlet reproducing kernel. Integrate the strip indicator times (|f|) over rotations and then the sphere; rotation invariance and summation over (j) give the bound. Applying it to the finitely many (L_jp) controls the integral of (|G|) on the union of all bad cells by (C TR\|G\|_1). Therefore
\[
K^{-1}\sum_{i\,\mathrm{bad}}|G(c_i)|
\le\int_{\cup_{i\,\mathrm{bad}}R_i}|G|+K^{-1}\sum_i\Omega_i
\le C TR\|G\|_1.
\]
All constants here are independent of (T,K).

Finally the separated-sample estimate of A57 remains available on the ordinary convex partitions:
\[
\sum_{z\in Z}|G(z)|\le C_d\max(T^d,\delta_Z^{-d})\|G\|_1.
\]
For at most one sample use a partition at scale (1/T); otherwise choose enough ordinary cells that their mesh is less than the separation and sufficiently small for MZ. The same packing argument bounds (|X|).

## 3. Exact invariant separated base at every admissible cardinality

Write (N=g(2k+e)), (e\in\{0,1\}), and use the partition of (K=gk\) cells above. Increasing (A) ensures (K\ge A'\max(T^d,\delta_X^{-d})) for any prescribed action-dependent (A'), and (|X|<K). For each free orbit in (X) choose a representative in (D), assign it to one of the representative cells containing it, and translate the assignment. This is equivariant, even for points on cell boundaries. Injectivity follows because no two distinct points of (X) can be in one cell of diameter (CR<\delta_X). A point on a boundary assigned to one cell cannot be interior to a different cell.

Choose two initial nodes (z_i^\pm) in the inball of (c_i), reflected through its radial line, at distances in ([\beta R/4,\beta R/2]). In an assigned cell avoid the prescribed point and its reflection by a fixed small multiple of (R); the union of the two forbidden caps has smaller area than the annulus. Make choices on representatives and translate. Reserve disjoint small movement balls of radius (h=\nu R), \(\nu>0\) sufficiently small depending on the inball and avoidance constants.

For a mean-zero \(\Gamma\)-invariant polynomial (p) of degree at most (T) with \(\|G\|_1=1), in good cells integration along short geodesics gives
\[
|p(y)-p(c_i)-G(c_i)\cdot(y-c_i)|\le CR\Omega_i.
\]
The linear term averages to zero because (c_i) is the normalized centroid, and the two reflected nodes' linear terms cancel. Thus the sum of initial moment errors relative to twice each cell's average is bounded by (CR\sum_i\Omega_i) on good cells. For bad cells, where centroid cancellation is not claimed, the error is bounded by (CR\sum_{i\,\mathrm{bad}}(|G(c_i)|+\Omega_i)). By Section 2 the total initial sum has absolute value at most (C K R(TR)).

Move each node toward its gradient by the continuous A57 formula of length (h\min(|G(z)|/\epsilon,1)), with \(\epsilon=1/4\), and zero movement at zero gradient. Geodesic integration gives gain at least \((h/2)(|G(z)|-\epsilon)-h\Omega_i\). The two sample sets' total gain is at least (hK/2) once (TR) is sufficiently small; take it even smaller so the initial error is at most (hK/8). All formulas are equivariant under \(\Gamma\).

Replace one moved node in every assigned cell by its prescribed (x). The error is at most (CR\sum_{\mathrm{assigned}}\sup_{B_i}|G|) where (B_i) is an (O(R)) enlargement. Points realizing these suprema have pairwise distance at least \(\delta_X/2\) once the mesh is small. The separated-sample bound makes this error at most (C R\max(T^d,\delta_X^{-d})\le hK/8) by increasing the threshold. The empty/singleton cases use the corresponding convention. All retained nodes have a uniform cell margin and avoid any assigned point in their own cell. Together with the original separation of (X), this gives global separation at least \(\sigma R\).

If (e=1), take one unassigned orbit of cells, possible since assigned orbits number (|X|/g<k). Add the center (c_i) of each cell in this orbit as a third, initially fixed node. They remain separated from the other slots and have the same cell margin. The extra (g) evaluations cost at most (g C_d T^{d-1}): use Sobolev–Poincare \(\|p\|_{d/(d-1)}\le C_d\|G\|_1\) and the elementary polynomial Nikolskii estimate \(\|p\|_\infty\le C_d T^{d-1}\|p\|_{d/(d-1)}\), proved by the trigonometric sup-norm Bernstein inequality on great circles about a maximizer and a cap of radius (c/T). Since (KR=K^{(d-1)/d}), increasing (A') makes this extra loss at most (hK/8). This is why the argument is stated for (d\ge2).

Let (V) be the space of mean-zero invariant spherical polynomials with gradient L1 norm. The continuous moved/replaced/augmented moment map, represented in a Euclidean inner product on (V), pairs strictly positively with (p) on its norm-unit boundary. The Brouwer degree lemma gives a zero. If (V=\{0\}) no moment correction is needed. An invariant set annihilating (V) is a full spherical (T)-design: average any mean-zero polynomial over the group, which preserves degree and mean, and use invariance of the node set. We obtain an exact invariant base (Z) of size (N), separated by \(\sigma R\), with (X\subsetneq Z). All new nodes lie in cell interiors, hence free; prescribed nodes were free by hypothesis. This proof includes cardinalities not divisible by (2g).

## 4. Uniform analytic family and infinite packing

Use the A57 coefficientwise analytic lift, now with the enlarged-cell MZ bound of Section 2; details ensure its quantitative hypotheses do not rely on convexity or unconstrained frames.

For each representative cell choose an orthonormal frame (E_i:\mathbb R^d\to c_i^\perp), and translate by (E_{\gamma i}=\gamma E_i). Use exponential charts (z_i(w)=\exp(A_i(w))c_i) where (A_i(w)=(E_iw)c_i^t-c_i(E_iw)^t). The base slots have coordinates (Rw_{i,j}) with (|w_{i,j}|\le C), and these coordinates agree on translated cells. In every double cell assign parameter shifts (v_j(a)=a,-a); in triple cells assign (a,a,-2a). Each shift is invertible with smallest singular value at least one, and their sum in each cell is zero. Add a common cell correction (b_i(a)) to all its slots, with (b_{\gamma i}=b_i). The new slots are (z_i(R(w_{i,j}+v_j(a)+b_i(a)))).

Normalize the moment difference from (Z) by (1/(NR)). Its first-order Taylor term is the map
\[
(Lb)(p)=N^{-1}\sum_i m_i\langle G(c_i),E_ib_i\rangle,\qquad m_i\in\{2,3\}.
\]
There is no first-order contribution from the (v_j). With the sup Euclidean norm on the constrained (b)-space, the support function of (L)'s image of the unit ball is exactly (N^{-1}\sum_i m_i|G(c_i)|): invariance implies that the optimal local directions agree in translated frames. The sampling lower bound gives this at least \((2K/N)(1-C TR)\|p\|_V\ge \|p\|_V/2\). Convex separation implies every dual vector has a lift of norm at most twice its dual norm. A uniform bounded linear right inverse is not needed.

For the nonlinear Taylor series, expand each skew matrix (A_i(w)) in coordinate-plane generators. The multilinear coefficient of order (l), averaged over the slots, has dual norm bounded by
\[
C^l T^{l-1}\prod_{r=1}^l\|w^{(r)}\|_\infty
\]
by the enlarged-cell scalar sampling upper bound at (c_i), multiplicities at most three, and the rotation Bernstein word estimates. Thus the moment map is (Lb+\mathcal N(v+b)), with nonlinear Lipschitz constant (e_0\le C TR) on a fixed sup-norm ball, by the exponential Taylor series and multilinear telescoping; \(\mathcal N(0)=0\). The same estimate holds in the complete weighted absolutely summable power-series space with norm \(\sum_\nu\|f_\nu\|\rho^{|\nu|}\), since each multilinear map extends by coefficient convolution and satisfies the same product estimate. Base-coordinate coefficients are constant. The shifts have series norm at most (2d\rho).

Start (b=0). At each step lift the negative residual coefficientwise through (L), with total correction series norm at most twice the residual norm. The new residual consists only of the nonlinear change, so decreases by factor at most (2e_0). Choose (2d\rho\le 1/4) and then (TR) small enough; the sum of corrections is at most (4e_0d\rho/(1-2e_0)\le\rho/(16\sqrt d)\). All iterations stay in the ball, and convergence gives an analytic exact solution with zero constant coefficient in the equivariant correction space. On the half-parameter cube the derivative bound from the series norm gives each (b_i) Lipschitz constant at most (1/8), because (n2^{-(n-1)}\le2). Thus each slot's argument is bi-Lipschitz in (a), with lower constant at least (7/8), and the exponential chart is uniformly bi-Lipschitz at scale (R) (on a fixed small tangent ball, project onto the tangent plane and use positive eigenvalues of the derivative of \(w\mapsto(\sin|w|)w/|w|\)).

Take \(\rho\) small enough that every node moves by less than \(\sigma R/4\). Different slots, even in different designs, then remain separated by \(\sigma R/2\). Every set is invariant because coordinates and corrections agree in translated frames; no slot can acquire a stabilizer since its distinct orbit partners remain separated. Choose an infinite parameter sequence starting at (0), greedily avoiding balls of radius (c\rho q^{-1/d}) about the preceding parameters at step (q). Their total volume is less than the cube's volume for small fixed (c), so every prefix has separation at least (c\rho q^{-1/d}). Equal slots at distinct parameters are separated by at least (c'R\rho q^{-1/d}); together with the different-slot bound, and (K\asymp N), this proves the theorem.

## 5. Scope and direct nested consequence

The original Xiao–Zhuang shell-growth characterization can now be extended to nested designs invariant under any fixed finite orthogonal action, with free nodes and every layer cardinality divisible by its order. Use the same band construction of A57 Section 5 with a cardinality threshold and separation constant depending on the action, round the base bundle cardinalities up to multiples of (g), and choose the band ratio large enough that the next base may contain the preceding prefix. Necessity of the cumulative growth condition is unchanged (subtract successive moment identities and apply the spherical-design lower bound). The exact degree-doubling coefficient in Q1 is still not established.

The new ingredients are the stereographic Dirichlet-domain ball intersection, arbitrary-count equivariant rectangular partition, controlled seam-cell strip estimate, and centroid margin away from seams. The analytic bundle step uses the earlier A57 and A76 mechanism with its hypotheses checked on the new partition. This is an author-level proof, not an externally reviewed or Lean-certified result. No uniformity over all actions, singular prescribed orbits, or external priority is claimed.
