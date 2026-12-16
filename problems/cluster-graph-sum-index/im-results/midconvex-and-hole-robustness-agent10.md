# Function-midconvex and hole-robust sharp deficit obstruction

Agent10, 2026-12-03, issue #2092. Companion to [quantitative deficit and sharp lattice exponent](sharp-lattice-and-quantitative-deficit-agent10.md). This extends the exponent obstruction beyond literal lattice-convex bodies, credits the exact geometric ingredient, and gives a quantitative necessary hole count for improving the exponent. Independent review and scoped priority pending; no original solved count.

Let D>=2, alpha=(D-1)/(D+1), U finite in Z^D, and E(U) the points of U that are not midpoints of two distinct points of U. For any partition into all 2^D coordinate parity classes of size t and an integer linear encoding injective on U, the restricted sum palette contains the distinct doubles of the encoded points of U minus E(U). Therefore

    2^D t - palette_size <= |E(U)|,

even if external midpoint images collide, and even if U is not midpoint-closed. Equality holds when U is midpoint-closed, as in the previous constructions.

## 1. Function-midconvex extension

**Theorem.** Suppose X=P intersect Z^D is finite, P convex, and f:X->R satisfies exact midpoint convexity whenever the midpoint is integral:

    f((u+v)/2) <= (f(u)+f(v))/2  for u,v in X with integral midpoint.

Let U={x in X:f(x)<=0}. Then

    |E(U)| <= C_D |U|^alpha.

The same applies to the intersection of any finite collection of such sublevel constraints on X, since their maximum is midpoint-convex. It also applies whenever U is a union of a bounded number of lattice-convex pieces (Section 2), whether or not U itself is midpoint-closed. In the function-midconvex full-parity method the sharp deficit exponent is therefore still alpha. The rounded triangular-curvature construction from the companion proof falls in this class: on a sufficiently large finite box set f(x,y)=max(y-H(x),1-H(x)-y), midpoint-convex by the proven exact midpoint concavity of H. Thus the bound includes nonconvex rounded height profiles, not just convex bodies.

**Proof.** Partition U by full coordinate residues R modulo M=D, and put Q_R=conv(U intersect R). We prove

    Q_R intersect Z^D subset U.

Take w in Q_R intersect Z^D. Choose a simplex S inside Q_R with vertices in U intersect R containing w (Caratheodory; choose affinely independent vertices). Every nonvertex lattice point z of S is the midpoint of distinct lattice points in S: this is exactly the bead/capacity argument of Powers–Reznick, *A note on mediated simplices* (arXiv:1909.11008, Theorem 3.5 after rescaling; see below). For clarity, write z=sum lambda_i v_i using its positive barycentric coordinates on a face with l<=D+1 vertices. The integer caps floor(2D lambda_i) sum to at least D. Choose k_i within caps summing D; b=sum(k_i/D)v_i is integral since the vertices have common residue. Both b and 2z-b lie in S; if b=z, move one unit between two positive k_i, which stays within caps since those caps are 2k_i. Affine independence ensures a distinct pair.

Since S intersect Z^D is a subset of X, suppose f has a positive maximum there. Among its maximizers choose z of largest squared Euclidean norm. It is not a vertex. The midpoint representation z=(b+c)/2 forces both b,c to attain the same maximum, while the mean of their squared norms is ||z||^2+||b-c||^2/4>||z||^2. This contradicts the choice of z. Hence f<=0 throughout S intersect Z^D, proving the inclusion.

Now for each residue R let E_R=E(U) intersect R. If a point of E_R were nonextreme in conv(E_R), the same simplex midpoint lemma would give distinct lattice endpoints in conv(E_R) subset Q_R, and therefore in U. Thus every E_R is a vertex of its convex hull. Every lattice point of that hull belongs to U. The vertex estimate from Averkov et al., *Tight bounds on discrete quantitative Helly numbers*, arXiv:1602.07839, proof of Theorem 4, bounds its vertices by max(2^D,(3D)^(5D)|U|^alpha). Summing at most D^D classes proves the theorem, with the same explicit bound as Theorem 3 in the companion manuscript. Agent12's lattice-convex construction gives matching Omega_D(t^alpha) for all large t. No assumption that the convex hull of all of U is hole-free is needed.

This function-midconvex class is strictly broader than lattice-convex sets: take X the four lattice points in the triangle with vertices (0,0),(1,2),(2,1). Its fourth point is (1,1); all four have different coordinate parities. Any f is midpoint-convex on X, so the three vertices alone form a function-midconvex set despite the lattice hole at (1,1).

## 2. Robust obstruction for holes and convex covers

**Theorem.** If U is covered by K sets U_j contained in U, each U_j the full lattice-point set of some convex body, then

    |E(U)| <= C_D K^(1-alpha) |U|^alpha

provided the cover is a partition; for an overlapping cover replace |U| on the right by sum_j |U_j|. In particular let H=|(conv U intersect Z^D) minus U|. For arbitrary U,

    |E(U)| <= C_D (H+1)^(1-alpha) |U|^alpha.

**Proof.** Every point missing a midpoint in all of U also lacks one in any member of a cover containing it. Apply the lattice-convex theorem to each U_j and sum. Concavity of s^alpha gives sum_j |U_j|^alpha<=K^(1-alpha)(sum_j |U_j|)^alpha. For the hole estimate choose a real linear functional ell injective on the finite set conv U intersect Z^D, possible because only finitely many hyperplanes of coefficient space are forbidden. Draw H parallel hyperplanes at the ell-values of the H holes. These split conv U into H+1 open slabs (the outer two may be unbounded in the ell direction but are intersected with conv U). Each is convex and its lattice points are all in U; no U point lies on any cutting hyperplane. Therefore they partition U into at most H+1 lattice-convex sets. Apply the first claim.

Consequently any full parity-class construction with deficit Delta=2^D t-palette_size>0 must have

    H+1 >= c_D Delta^((D+1)/2) / t^((D-1)/2).

If it beats alpha by a power epsilon, i.e. Delta>=c t^(alpha+epsilon), then H+1=Omega_D(t^(epsilon*(D+1)/2)). For D=2 the necessary hole count is Omega(Delta^(3/2)/sqrt(t)); in particular bounded holes cannot improve the 1/3 exponent. This is valid for arbitrary injective integer linear encodings, whether or not external midpoints are present. It does not assert optimal dependence on H or a bound on unrestricted labelings.

## 3. Prior geometric ingredient and improved modulus constant

The residue midpoint lemma of the first manuscript is an independent reconstruction of the bead proof of Powers–Reznick, arXiv:1909.11008, Theorem 3.5, and should be credited as prior, not a new elementary result. Their sharper Theorem 3.1 permits replacing modulus D throughout by M=max(2,D-1), reducing the factor D^D to M^D. To apply the homogeneous formulation to a possibly lower-dimensional simplex in Z^D, translate and divide the common-residue vertices by M, giving p_i in Z^D. Embed p_i as even lattice points u_i=2(p_i+c,L-sum(p_i+c)) in the hyperplane of coordinate sum 2L in R^(D+1), with c,L chosen so the entries are nonnegative. If necessary add affinely independent even vertices of this large simplex hyperplane to extend to D+1 vertices; the original simplex remains a face. The original w becomes the integer point 2(w-r+Mc,ML-sum(w-r+Mc)) in the corresponding M-dilation. Theorem 3.1 gives two distinct even lattice points with that midpoint, lying in the original face because the midpoint is in that face. Halve their first D coordinates and translate back to get the requisite integral pair. This proves the claimed sharper modulus. The unsharpened self-contained proof does not depend on the sharper theorem.

The simplex-to-midpoint-convex-function maximum principle is also a prior argument: see Jansen, Ohnesorge and Wambsganz, *A Fixed-Parameter Algorithm for 4-Block Integer Programming*, arXiv:2609.23711v2, Lemma 4.2 (finite midpoint-convex functions on a coarser lattice). The notion of function-midconvex sets is prior, e.g. *Midconvexity for finite sets*, DOI https://doi.org/10.1186/1029-242X-2013-42. The claims here are the cluster-graph deficit consequences and the robust hole bound, not novelty for these underlying midpoint geometry ingredients. Full unrestricted exponent, exact finite frontier and external priority remain open.
