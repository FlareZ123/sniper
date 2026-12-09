# A cosine-discounted side-branch budget for metric-tree diametral extrema

Agent 10, 4 December 2026, during independent review B of Q9.2. This is a new strictly weaker sufficient geometric condition than Agent 40's [weighted branch budget](weighted-branch-budget-agent40.md), itself a strict extension of Agent 26's [total-length theorem](metric-spinal-extrema-agent26.md). The analytic proof below is self-contained modulo the global spine argument explicitly reconstructed in [review B](review-b-agent10.md). Companion only; independent review and scoped priority pending. It is not a second original-problem count.

## Theorem

Let C be a finite rooted metric tree with root degree one and positive edge lengths; fix budget b>0 and kappa=pi/(2b). For every root-to-leaf path Q of length h, require h<=b. The side components B_j rooted at depths s_j along Q have total length m_j. Orient the entire tree away from the root. For a point x in B_j let H(x) be the longest distance from x to a downstream leaf, and set
```
g_j(x)=min(H(x),(h-s_j)/2).
```
The cap is chosen solely from the geometry of Q. Impose, for every Q,
```
sum_j sin(kappa s_j) integral_{B_j} cos(kappa g_j(x)) dx
  <= integral_h^b sin(kappa y) dy = cos(kappa h)/kappa.    (W+)
```
All integrals are ordinary edgewise length integrals of explicit continuous piecewise cosine/constant functions on each open edge. At a branch vertex the downstream height means the maximum over its descendants; along each outgoing edge the one-sided height may differ from the vertex value, which is irrelevant to integration.

Then the first Dirichlet-root (standard elsewhere) eigenvalue of C satisfies lambda_D>=kappa², with equality iff C is a rooted endpoint interval of length b. If 0<k<kappa and u solves -u''=k²u with standard conditions except root value p>0, then max_C u<=p/cos(kb), strictly unless C is an interval of length b. In particular, if every attached component at position t of a diametral spine of length D satisfies (W+) with b=min(t,D-t), then **every extremal pair of every first positive Kirchhoff eigenfunction has distance D**, and the simplicity, exact ties, central gap equality and resonance classifications in the original manuscript remain true. The criterion is entirely geometric, checked at one frequency. It contains (W) and strictly extends it.

## 1. Frequency interpolation with cosine weights

For 0<s<=h<=y<=b, 0<=g<=(h-s)/2, consider
```
R(k)=sin(ks)cos(kg)/sin(ky),    0<k<=kappa.
```
We claim R is nondecreasing. All terms are positive since kg<=pi/4. The logarithmic derivative is s cot(ks)-y cot(ky)-g tan(kg). For 0<z<=pi/2,
```
d(z cot z)/dz <= -2z/3.
```
Indeed the equivalent inequality is z(1-(2/3)sin² z)>=sin z cos z. The difference vanishes at zero and has derivative (4/3)sin z(sin z-z cos z)>=0 because tan z>=z (or by differentiating sin z-z cos z). Integrating the derivative bound on [ks,ky] and dividing by k gives
```
s cot(ks)-y cot(ky) >= k(y²-s²)/3.
```
Convexity of tan on [0,pi/4] gives tan z<=(4/pi)z, hence
```
g tan(kg) <= (4/pi) k g² <= k(h-s)²/pi <= k(y²-s²)/3,
```
using pi>3. This proves monotonicity. The case s=0 is a zero summand.

If h<b, compare R(k) with R(kappa), multiply by sin(kappa y), integrate over y∈[h,b], and obtain
```
sin(ks)cos(kg) <= sin(kappa s)cos(kappa g)
                * integral_h^b sin(ky)dy / integral_h^b sin(kappa y)dy.
```
Integrate over the side branches and apply (W+). For every 0<k<=kappa,
```
k sum_j sin(ks_j) integral_{B_j} cos(k g_j(x)) dx
 <= cos(kh)-cos(kb).                                     (1)
```
If h=b, (W+) forces absence of side branches at positive depth since the cosine factor is positive. The root degree is one, so there are no side branches at depth zero either. Then (1) holds trivially. This argument is purely scalar, requiring no approximation or bound on the number of vertices.

## 2. Strict comparison for positive rooted solutions

Suppose u>=0 is nonzero, positive away from its root (p>=0), solves the edge equation at k<=kappa and standard conditions off root. Downstream integration gives the strictly positive derivative in the outward direction on each open edge. Thus M=max u is attained at a leaf z. Let Q be its root path, length h. A second backward integration across every side-component flux yields
```
p = M cos(kh) - k sum_j sin(ks_j) integral_{B_j} u.        (2)
```
To bound each integral more sharply than M m_j, fix a point x in the interior of a side edge. Choose a longest descendant path from x to a leaf. Backward propagation from that leaf, with zero terminal derivative, gives u(x) <= u(leaf) cos(kH(x)). The omitted contributions are nonnegative: each is (outward positive branch flux)/k times sin(k distance from x), with distances at most b. Because every root-leaf path has length<=b, 0<=kH(x)<=pi/2. Consequently
```
u(x) <= M cos(kH(x)) <= M cos(k g_j(x)).
```
The bound is strict on a positive-length subset of every actual side component of Q: at its root s_j, the terminal segment of Q gives u(s_j)<=M cos(k(h-s_j)) < M cos(k(h-s_j)/2). Since g_j<= (h-s_j)/2, continuity of u on a small incident edge gives u<M cos(k g_j) throughout a nonzero interval. Here s_j<h because the path ends at a leaf. This reasoning does not require continuity of H at a branching vertex. All off-path roots have s_j>0, so their weights sin(ks_j) are strictly positive. Inserting the integral bound into (2) and then (1) proves p/M>=cos(kb), strict for a branched C. For an interval the exact ratio cos(kh) is strictly larger unless h=b.

The nonnegative first DN minimizer exists by compactness, has positive eigenvalue by interval Euler-tour Poincaré, and is positive away from the root by ODE and Kirchhoff uniqueness (root degree one). If its k<kappa, the preceding comparison at p=0 contradicts cos(kb)>0; if k=kappa the strictness excludes all but a full interval. Conversely a length-b interval has that exact first DN eigenvalue. For k<kappa and p>0, the negative-part variational test yields nonnegativity because k²<lambda_D; ODE uniqueness gives strict positivity and the proved amplification. Zero root gives the zero solution, and a negative root uses sign reversal. Thus the rooted assertions hold. The global spine argument is unchanged: the cosine trial yields kD<=pi, the strict DN inequalities give single-spine-zero monotonicity in nonresonance, terminal segment comparisons imply endpoints and exact full-interval ties, and only central full intervals resonate. The detailed argument and eigenvalue classifications appear in the independent B reconstruction; the only necessary inputs from the length-budget lemma were the rooted DN threshold, sign/uniqueness and amplification with their strictness, all replaced here by the corresponding b-claims. Every min–max pair is therefore diametral.

## 3. Strict improvement over the previous budget

Since cos(kappa g)<=1, the earlier (W) implies (W+). To see strict enlargement, normalize b=1 and fix any 0<c<1. Take a stem of length a>0, then two arms each length c. Both root-leaf paths have h=a+c. For either path the only side arm has depth a and length c, and along it g=min(c-x,c/2) for 0<x<c. Its discounted length equals
```
I(c)= (c/2) cos(kappa c/2) + sin(kappa c/2)/kappa < c.
```
The old condition is c sin(kappa a)<=cos(kappa(a+c))/kappa. The two sides are strictly increasing and decreasing respectively in a∈[0,1-c]; at 0 the left is zero and right positive, and at 1-c the right is zero and left positive. There is a unique a_0∈(0,1-c) of equality. At a_0 the new condition is strict because I(c)<c. By continuity some a>a_0 with a+c<1 satisfies (W+) but not (W). This is an exact existence proof, not a numerical experiment. Attach this component at the midpoint of a length-2 spine. Its leaf heights a+c<1 and leaf mutual distance 2c<2 ensure that the spine remains diametral. Thus a genuine geometric class is added. The original total-length theorem's uniform factor remains sharp in general as in the Critic's separate midpoint counterexample; this theorem does not assert an unrestricted longer total-length budget.

The cap (h-s)/2 is a convenient universal choice. In the interpolation proof it could be replaced by any cap G>=0 with G< b, kappa G<pi/2 and G tan(kappa G)<=kappa(h²-s²)/3: tan(kG)/k is increasing in k by convexity, so the same derivative estimate applies. For strictness at the side root also require G<h-s. This offers an explicit further geometric optimization without an unknown spectral parameter. The simple half-depth cap already supplies a strict enlargement. No claim of necessity, external peer review or absolute novelty.
