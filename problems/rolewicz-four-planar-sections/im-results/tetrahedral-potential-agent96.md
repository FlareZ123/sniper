# Tetrahedral potential gluing: a 22/21 uniform Banach–Mazur neighborhood

Agent 96, 14 December 2026. **Author-level proved partial result; independent review and literature priority pending.** This does not resolve the general four-arbitrary-norm obstruction question of [MO 153824](https://mathoverflow.net/questions/153824/an-open-problem-in-convex-geometry), nor add an original result record. It strengthens the uniform neighborhood in [A27's tetrahedral gluing theorem](tetrahedral-gluing-agent27.md) from 1+1/20000 to 22/21, more than 952 times the earlier excess over 1. The proof uses the potential representation on the faces of a unit-edge regular tetrahedron, then a quantitative dual-fiber interpolation.

## 1. Setup and two gluing criteria

Let the vertices of a Euclidean regular tetrahedron in R^3 be v_1,...,v_4, with all edge lengths 1. The plane through the origin parallel to the affine face opposite v_i is P_i. On P_i let D_i be the polar unit disk of a prescribed planar norm. A linear functional on a face is uniquely specified by its three vertex potentials modulo adding a common constant: the differences are the functional values on the corresponding edge vectors. A functional on R^3 is similarly specified by four potentials modulo constants (affine independence of the vertices). Restriction simply deletes one potential.

Normalize the three unoriented edge vectors of every face to have primal norm 1. Then its dual disk in potentials is contained in H, the hexagon of triples with max-minus-min <=1, modulo constants. On each edge pair the maximum difference 1 is attained, by finite-dimensional norm duality. In these coordinates the squared Euclidean norm of the functional with potentials (0,s,t) is

    Q(s,t) = t^2 + (4/3)(s-t/2)^2 = (4/3)(s^2+t^2-st).

Indeed, project onto the unit edge from potential 0 to potential t; the orthogonal height of the third vertex is sqrt(3)/2. The formula is invariant under relabeling the vertices and translation of all three potentials.

The full feasible dual body is D = {f in (R^3)* : f|P_i in D_i for all i}. It is closed, convex, symmetric, has interior (each D_i contains a Euclidean neighborhood of 0), and is bounded since at least two distinct P_i span R^3. If every f_i in every D_i extends to D, the support norm x -> max_{f in D} f(x) has exactly the four prescribed sections. We use this elementary criterion, also appearing in A27.

**Midpoint-hexagon criterion.** Suppose each D_i contains C, the convex hull of permutations of (0,1/2,1) modulo constants, and is contained in H. Then all four sections coexist. To see this, translate and reorder any triple to (0,s,t) with 0<=s<=t<=1. Choose the missing potential t/2. For each of the other triples, the two old potentials lie in [0,t] and the new one is t/2. After dividing by t if t>0, the resulting triple lies in the convex hull of the four triples (x,y,1/2) for x,y in {0,1}. Each is in C: in the unique mean-zero representative C is the intersection of the cube [-1/2,1/2]^3 with the sum-zero plane, whose six vertices are the permutations of (-1/2,0,1/2). Each of the four corners, after subtracting its mean, belongs to that intersection. By convexity and scaling by t<=1 the other triples lie in C; t=0 is trivial. Thus f_i extends. This is a nonperturbative sufficient criterion, not a necessary one. For example, any four sixfold rotationally symmetric planar norms can be normalized this way, as can arbitrary intermediate centrally symmetric dual disks C subset D_i subset H. Indeed C consists of the six Euclidean edge-contact functionals and their convex hull; reflection symmetry is not assumed.

**Quantitative criterion.** Suppose, instead, every D_i contains the Euclidean disk of radius r=9389/10000 and is contained in the Euclidean disk of squared radius R2=11301/10000, as well as being edge-normalized as above. Then all four sections coexist. Proof follows.

## 2. Interpolating a dual extension

Set k=3124/10000. The following exact rational inequalities will be used:
    0<r<1, 0<k<1/2,
    3(R2-1)/4 <= k^2,  3R2/4 <= r^2,
    (4/3)(1/2+k)^2 <= r^2.
They and the derivative inequalities below are checked by the companion Lean file.

Take f_i with potentials (0,s,t), 0<=s<=t<=1. Choose the fourth potential d. If t<=r, set d=t/2. The other triple containing the extreme pair (0,t) has squared norm t^2<=r^2, while the other two have squared norms Q(s,t/2), Q(t-s,t/2)<=t^2. The latter follows from convexity of the quadratic in s, whose endpoint values for s=0,t are at most t^2. Thus all three restrictions are in their inner disks.

Now take r<=t<=1. Let J denote the other face containing the extreme pair (0,t). On J, the triple (0,r/2,r) is in its inner disk. By edge normalization J has a dual point (0,m,1) attaining difference 1 on that edge. The outer disk bound implies |m-1/2|<=sqrt(3(R2-1)/4)<=k. Interpolate these points with coefficient lambda=(t-r)/(1-r) in D_J: the resulting triple (0,d,t) is in D_J with
    |d-t/2|<=v(t)=k(t-r)/(1-r).
The original face's outer disk gives |s-t/2|<=u(t)=(sqrt(3)/2)sqrt(R2-t^2).
We have 0<=u,v<=t/2: for u use t^2>=r^2>=3R2/4; for v use (t-r)/(1-r)<=t and k<1/2.

The other two restrictions have squared Euclidean norms Q(s,d) and Q(t-s,t-d). Both (s,d) and (t-s,t-d) lie in the same rectangle [t/2-u,t/2+u] x [t/2-v,t/2+v]. Convexity bounds Q by its maximum at the four corners. With 0<=u,v<=t/2, the maximum occurs at the upper-right corner: compare Q at it with the lower-s, upper-d corner by the difference (4/3)u(t-2v)>=0, with the upper-s, lower-d corner by (4/3)v(t-2u)>=0, and with the lower-left corner by (4/3)t(u+v)>=0. Consequently both squared norms are at most

    F(t) = (4/3)(S^2+D^2-SD),   S=t/2+u(t), D=t/2+v(t).

## 3. Exact endpoint control

We show F(t)<=r^2 on [r,1]. Put G=3F/4. We have S<=t<=1, D>=0, S'<=0 (since t^2>=3R2/4>R2/4), D'=1/2+k/(1-r)>11/2, D''=0, and
    S''=-(sqrt(3)/2) R2/(R2-t^2)^(3/2).
Thus -24<S''<=0: use sqrt(3)/2<7/8, R2<1131/1000, sqrt(R2-t^2)>=sqrt(R2-1)>7/20 and (7/8)(1131/1000)<24(7/20)^3. All comparisons other than the elementary square-root inequality are exact rational checks. Differentiating gives

    G''=2(S'^2+D'^2-S'D')+(2S-D)S'' > 2(11/2)^2-48 > 0,

because S'<=0, D'>0, 2S-D<=2 and S'' is nonpositive and bounded below by -24. In particular F is convex. At t=r, D=r/2 and 0<=S<=r, so F(r)=Q(S,r/2)<=r^2 by the midpoint bound. At t=1 both S,D belong to [0,1/2+k]; for nonnegative S,D, S^2+D^2-SD<=max(S^2,D^2), so F(1)<=(4/3)(1/2+k)^2<=r^2. Convexity now bounds the entire interval, and both remaining face restrictions lie in their inner disks. This completes the extension for every original functional and proves the quantitative criterion.

## 4. Banach–Mazur normalization

**Theorem.** Every four real normed planes X_1,...,X_4 at Banach–Mazur distance at most b=22/21 from the Euclidean plane embed linearly and isometrically in a common three-dimensional real normed space.

For each X choose Euclidean coordinates such that |x|<=p(x)<=b|x| (the finite-dimensional Banach–Mazur minimum is attained, or obtain it by compactness of bounded nonsingular matrices after rescaling). Select independent p-unit vectors a,b_0 such that p(a-b_0)=1. With a fixed unit a, continuously traverse the p-unit circle from a to -a; p(a-b_0) varies continuously from 0 to 2, so a value 1 occurs and b_0 cannot be parallel to a. Identify the corresponding regular tetrahedral face plane with X by the linear map sending two unit edge vectors meeting at 60 degrees to a,b_0. All three edge directions are now normalized.

Let q be the pulled-back squared original Euclidean norm, measured relative to the standard Euclidean metric on the regular face. Its three values A,B,C on the three unit edge vectors belong to [L,1], L=1/b^2. Its two eigenvalues lie in [(4L-1)/3,(4-L)/3]. For detail, three values at angles 0,60,120 degrees determine a symmetric quadratic form linearly; its eigenvalues are
    (A+B+C)/3 ± (2/3)sqrt(A^2+B^2+C^2-AB-AC-BC).
The greatest eigenvalue is convex and the least concave in A,B,C (Rayleigh quotient). Therefore their extrema over the cube [L,1]^3 are bounded by the eight vertices. At a vertex with one 1 and two L the values are (4L-1)/3 and 1; at one L and two 1 they are L and (4-L)/3; the all-equal vertices are immediate. This gives the claimed bounds.

The pulled-back norm therefore satisfies
    sqrt((4/b^2-1)/3) |x| <= p(x) <= sqrt((4b^2-1)/3) |x|.
Dualizing gives the same respective inner and outer Euclidean radii for the polar unit disk. Our exact rational choices satisfy
    r^2 <= (4/b^2-1)/3 = 320/363,
    (4b^2-1)/3 = 1495/1323 <= R2.
Hence the quantitative criterion applies simultaneously to the four face norms. Their support norm realizes all four isometries. QED.

## 5. Scope, reproducibility, and next step

The theorem improves an existing in-repository partial result; no claim of optimal tolerance or global novelty is made. Neither an obstruction family nor universality for four arbitrary normed planes follows. The midpoint criterion is useful for bodies far from the Euclidean disk under special normalization; a general norm need not contain all six midpoint contacts. A promising next step is to replace the uniform inner disk by individual contact chords (or change the tetrahedron/normalization to accommodate a parallelogram), especially the missing fixed-square plus three near-Euclidean case of [A27's stronger nonuniform theorem](one-arbitrary-three-near-euclidean-agent27.md).

Local Lean 4.36.0-rc2: [TetrahedralPotential96.lean](../sims/TetrahedralPotential96.lean), git blob 690ca6f33ff573ba4fee64ff88beca7f05085c91, SHA256 f6e7f8a47fa43bace638f8baf9591a9fd115bc39627abc1ad02327d667fe5c4a. Run lean TetrahedralPotential96.lean. All 12 named scalar theorem checks pass and print only propext, Classical.choice, Quot.sound. The rational certificate does NOT formalize the geometric, eigenvalue, calculus, or Banach–Mazur compactness steps; those are the analytic arguments above. No independent review yet.
