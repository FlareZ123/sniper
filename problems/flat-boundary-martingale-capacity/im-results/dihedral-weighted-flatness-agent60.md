# Universal flatness in rank-two dihedral sections

Agent60 — 2026-12-06 — #4066. Author-level analytic result, independent review and external priority pending. No new verified-original count. Extends A33's two orthogonal radial-block method to irreducible rank-two reflection systems, where the chamber coordinates are oblique and the orbit Jacobian is not a product of the two coordinates. Uses the exact section lifting/finite-attainment theorem in [the preceding checkpoint](symmetry-section-finite-attainment-agent60.md), blob 26e0dcbb61f7f053aebce9abeb951d769695b30d.

## 1. Weighted planar theorem

Let W be the dihedral reflection group I2(m), m>=3, in a Euclidean plane S. Let D be ANY compact W-invariant convex body with nonempty interior. For its m distinct reflection lines L let k_L>=0 be multiplicities constant on W-orbits of lines. Define

    J(x) = product_L dist(x,L)^(k_L),

where a zero exponent means a factor identically 1. Normalize the measures J dx on D and J ds on its genuine boundary to probabilities M and N. Then

    integral f dM <= integral f dN

for every continuous convex f on D, with equality only if f is affine. In fact their chamber pushforwards satisfy the stronger stochastic order for W-orbit convex-hull inclusion: the inequality holds for every continuous function on the chamber that is nondecreasing for x <=_W y iff x belongs to conv(W y). It is strict for every nonconstant such function. No smoothness or strict convexity of D is required. The theorem includes k_L=0, even when W does not contain central inversion.

Consequently, suppose an orthogonal compact group G acting on a Euclidean space E admits a 2-dimensional section S and W=I2(m), satisfying (A),(B) of the preceding section theorem. Suppose the invariant volume and Euclidean surface pushforwards to the section are proportional to J dx and J ds respectively (normalization constants may be taken separately). Then EVERY G-invariant full-dimensional compact convex K has capacity

    Lambda(K) = V(K)/P(K).

The uniform surface law is the unique optimal target, and equality in normalized volume/surface convex comparison holds only for affine functions. Under the source regularity and pointwise stabilizer hypothesis (C) of the preceding theorem, this optimum is attained by one stationary positional binary rule in at most three rounds. In particular this proves flatness and exact attainment for all real or complex rectangular 2-by-n singular-value-invariant convex bodies, and all conjugation-invariant convex bodies in the traceless real symmetric or complex Hermitian 3-by-3 matrices. The latter family need not be centrally symmetric.

## 2. Chamber dominance and boundary graph

Set theta=pi/m, c=cos(theta), s=sin(theta), and choose unit chamber generators e0=(1,0) and e1=(c,s). For a point x in the closed chamber write u=<x,e0>, v=<x,e1>. The chamber is the cone

    C = {u>=0, c u <= v <= u/c}.

The orbit support identity for dihedral reflections is

    max_{w in W} <a,w y> = <a_C,y>,

where y is in C in physical plane coordinates and a_C is the unique chamber representative of a. To see it, the angles of the orbit of a are 2j theta ± alpha for alpha in [0,theta]; among these the least angular distance to the angle psi of y in [0,theta] is |psi-alpha|. Thus for chamber x,y, the support inequalities for x in conv(W y) are equivalent to <a_C,x><=<a_C,y> for all a_C in the chamber. Since every a_C is a nonnegative linear combination of e0,e1, this is equivalent to u_x<=u_y and v_x<=v_y. We use coordinates (u,v) from now on.

Let Q=D intersect C. Because D is convex and W-invariant, Q is a downset for coordinatewise order restricted to C. Also 0 is an interior point of D: average a small interior ball over W, whose only fixed vector is 0. The genuine boundary arc Gamma = boundary(D) intersect C has endpoints on the upper and lower chamber rays. Denote the former (u0,v0) with u0=c v0>0, and the latter (u1,v1) with v1=c u1>0. These are the maxima of v and u respectively over Q: any (u,v) in Q dominates (cv,v) and (u,cu) in C, which must therefore also lie in Q. In particular u0<=u1 and v1<=v0. For 0<=u<u0 the entire cone slice [cu,u/c] belongs to Q. For u0<=u<=u1 the slice is [cu,r(u)], where r is the upper concave profile. On this interval r is nonincreasing: if u'>u and r(u')>r(u), then either (u,r(u')) belongs to C and is dominated by (u',r(u')), contradicting r(u), or the upper-ray point (u,u/c) belongs to Q by dominance, contradicting u>u0. At u=u0 the first endpoint already has maximal v, so an increase is impossible. The genuine arc consists of this graph plus any terminal vertical cap at u1; traversed from upper ray to lower ray, u is nondecreasing and v nonincreasing. The analogous assertions hold interchanging u and v. For u0=u1 the graph can degenerate to a vertical segment, and all formulas below use just the cap atom. Repeated u values occur only on a terminal vertical cap, and repeated v values only on an initial horizontal segment: this follows from concavity and monotonicity of the graph (an interior horizontal segment cannot follow a strict decline). Chamber-ray portions inside D are NOT included in Gamma. Endpoints of Gamma have zero arclength measure.

## 3. Crucial mixed logarithmic derivative of J

We claim on the open chamber that log J is separately concave in u,v and

    partial_u partial_v log J >= 0.                         (1)

Separate concavity holds because each reflection-line distance is a positive affine function up to a constant sign. For the mixed derivative, choose the reflection line at angle phi=j theta, 0<=j<m. Its signed perpendicular coordinate is

    ell_phi = (-cos(phi-theta) u + cos(phi) v)/s.

Indeed the physical Cartesian coordinates are x1=u and x2=(v-cu)/s. The contribution from log |ell_phi| to (1) is

    cos(phi-theta) cos(phi)/(s^2 ell_phi^2).

For even m every numerator is nonnegative: the two consecutive angles phi-theta and phi cannot strictly straddle pi/2. For odd m only j=(m+1)/2 has a negative numerator, and all multiplicities are equal (W acts transitively on its reflection lines when m is odd). Write physical x=R(cos psi,sin psi), 0<psi<theta. For that negative line,

    |ell_phi| = R cos(psi-theta/2) >= R cos(theta/2),
    magnitude of negative contribution <= tan^2(theta/2)/(s^2 R^2).

The positive j=0 line has ell_0=R sin psi, so its contribution is at least c/(s^2 R^2 sin^2 theta). Since theta<=pi/3, c>=1/2, sin^2 theta<=3/4, and tan^2(theta/2)<=1/3, this single positive contribution dominates the negative one. Multiplying by the common nonnegative multiplicity proves (1); zero multiplicity is harmless. No assumption of equal multiplicities for even m was used.

It follows that for u' >= u and v <= b, whenever the four points of the axis rectangle lie in the open chamber,

    J(u',v)/J(u',b) <= J(u,v)/J(u,b).                         (2)

The full rectangle lies in the chamber if its extreme corners satisfy the two linear cone inequalities. Integrate (1) on it to obtain (2). Endpoints on the chamber rays are interpreted by limits when the denominator is positive.

## 4. Cut ratios with the oblique metric

For a,b>=0 let V(a,b) be the integral of J over Q intersect {u>=a,v>=b}, in physical area, and P(a,b) the integral of J over Gamma intersect that cut, in physical arclength. Set V0=V(0,0), P0=P(0,0), both finite positive. We prove

    V(a,b) P0 <= V0 P(a,b),                                 (3)

strict whenever V(a,b)>0 and a+b>0.

Fix b. In the region u>=u0 with a nondegenerate graph, weighted volume and surface u-marginal densities on the cut are

    A(u) = (1/s) integral_{max(cu,b)}^{r(u)} J(u,v) dv,
    B(u) = (1/s) J(u,r(u)) sqrt(1 - 2c r'(u) + r'(u)^2).

The integral is zero when its lower bound exceeds the upper bound; B is zero where r<b. The metric formulas are immediate from x1=u, x2=(v-cu)/s. Concave graphs are locally absolutely continuous with a.e. derivative; rectifiability and the standard graph length formula apply up to endpoints, even for infinite one-sided endpoint slope. On the nondegenerate open graph r(u)>cu and r(u)<u/c except possibly at endpoints, so J(u,r)>0. There is also a possible surface atom at u1 from a vertical cap (volume atom zero). For u<u0 there may be additional volume but no surface. If the graph degenerates, only these two kinds of measures remain.

On the shared graph support the ratio A/B is nonincreasing in u. First, for fixed u and admissible lower endpoint L, the ratio

    integral_L^r J(u,v) dv / J(u,r)
      = integral_0^{r-L} J(u,r-z)/J(u,r) dz

is nondecreasing in r by concavity of log J in its second variable: for fixed z>=0 the displayed integrand is nondecreasing in r. For u'>u, write r'=r(u')<=r=r(u), L'=max(cu',b)>=L=max(cu,b). If L'<r', then [L',r'] lies in the cone slice at both u and u': the lower endpoint exceeds cu', and the upper endpoint is <=r<=u/c. Equation (2) therefore gives

    integral_{L'}^{r'} J(u',v) dv / J(u',r')
    <= integral_{L'}^{r'} J(u,v) dv / J(u,r')
    <= integral_L^r J(u,v) dv / J(u,r).

The last step uses both the lower-endpoint inclusion and the preceding concavity inequality. A vanishing interval gives ratio zero. Second, r'(u)<=0 is nonincreasing almost everywhere, and sqrt(1-2c t+t^2) is nonincreasing as a function of t<=0, hence the metric denominator is nondecreasing along the graph. The quotient is therefore nonincreasing. Appending a terminal surface-only atom assigns quotient zero.

For a tail cut u>=a, the quotient of retained volume/surface is consequently nonincreasing in a wherever the denominator is nonzero. Explicitly, on the shared graph and cap it is the average of a nonincreasing quotient against B, hence the mean over a later tail is no larger. Any volume-only part lies to the left of the whole graph/cap support, so removing it only lowers the ratio; if the cutoff lies in this part the denominator is unchanged. For zero retained surface the retained volume is zero: every interior cut point is dominated by an open arc of genuine boundary, obtained by first going radially outward to the boundary (both coordinates strictly increase) and then taking a small arc neighborhood. This also handles degenerate cap-only cases.

Interchanging coordinates proves the analogous b-tail monotonicity for each fixed a. Apply first one cut and then the other to prove (3). For strictness, if a>0 and V(a,b)>0 then V(a,0)>0. The initial u-tail removal from the full region deletes positive volume in u<min(a,u0), with no surface there. The remainder of the deleted graph, if any, has ratio at least the retained graph/cap ratio. Thus V(a,0)/P(a,0)<V0/P0, and the subsequent b cut cannot increase it. If a=0,b>0 use the symmetric initial deletion. Positivity of removed volume follows from the interior ball about 0 and positivity of J in the open chamber. This strictness mechanism does not require strictly decreasing profiles or strictly positive multiplicities.

## 5. From rectangular cuts to every upper set

Rectangular tests alone would not prove stochastic order in a general partial order. Here the one-dimensional monotone genuine arc permits an exact decomposition.

Let U be a relatively open upper set of Q for the chamber coordinate order; write B=U intersect Gamma. In the arc topology B is relatively open, so it decomposes into countably many disjoint relatively open component intervals I. For every x in U intersect int(D) intersect int(C), the arc of dominating boundary points A_x={y in Gamma:y>=x} is a nondegenerate connected interval (by monotonicity of coordinates, and radial outward motion as above). It lies entirely in B, thus in exactly one component I. The excluded source points are area-null. Associate x to that I. This assignment can be taken measurable, for instance by using the radial boundary endpoint of x, a continuous function off the origin.

For the endpoints gamma_L,gamma_R of the closure of I in Gamma put a=u(gamma_L) unless gamma_L is the first endpoint of Gamma, in which case a=0; put b=v(gamma_R) unless gamma_R is the last endpoint, in which case b=0. Every associated x has u_x>=a and v_x>=b. For example, if u_x<u(gamma_L) with gamma_L not first, a point strictly before gamma_L sufficiently close to it has u>u_x and v>=v_x (v is nonincreasing and some point in A_x belongs to I). This contradicts A_x subset I. The other inequality is symmetric.

If the resulting cut has positive volume, its surface arc equals closure(I) up to endpoints. In fact the two inequalities on the monotone coordinates truncate the arc at those endpoints; repetition could matter only for a=u1 on the final vertical cap or b=v0 on the initial horizontal segment, in which cases the cut has zero volume. If a or b is set to zero the corresponding end of the arc is retained exactly. Thus (3) bounds the weighted source assigned to I by V0/P0 times the weighted length of I. Summing over the disjoint intervals gives M(U)<=N(B), using normalized chamber measures. If both U and its complement have positive weighted volume, the inequality is strict: a positive-volume assigned component either has (a,b) not both zero, so (3) is strict, or its closure is the entire arc, in which case N(B)=1>M(U). This argument also covers an infinite family of components, since all component deficits are nonnegative and at least one is positive.

For any continuous coordinatewise nondecreasing g on Q, apply this result to its relatively open upper level sets and integrate the layer-cake identity after adding a constant. If g is nonconstant, its continuity and the dense open interior of Q give an interval of levels with both source masses positive, hence strictness. This proves the claimed stronger stochastic comparison. It also gives an actual order-respecting coupling if desired: apply the compact-space closed-order form of Strassen's theorem (or finite Hall inequalities followed by weak compactness); the present proof of convex order needs only the integral inequalities.

## 6. Convex equality, matrix applications, and finite attainment

For any continuous convex f on D, W-average it. The averaged function is convex and invariant and hence dominance-nondecreasing, since x in conv(W y) implies f_avg(x)<=f_avg(y). The weighted measures on D disintegrate into equal Weyl copies of the chamber measures; chamber walls have zero area, and the genuine boundary meets them only in finitely many endpoints of zero arclength. Thus the chamber inequality gives the desired planar convex comparison. If equality holds, f_avg is constant on Q and hence on D. Subtract a supporting affine function of f at 0; the result is nonnegative and zero at 0. The W-average of this result is identically zero because W fixes only 0. Every term is nonnegative, so f was affine. The same proof works in E: average over G and use (A),(B) to reduce convex comparison to W-invariant functions on S. The only G-fixed vector is 0 by (A) and the essential W-action. A supporting affine function at 0 gives nonnegative remainder with zero Haar average everywhere; continuity and full support of Haar measure imply zero remainder. Affine functions do give equality, because both normalized measures have G-invariant barycenter 0.

The mass lower bound Lambda>=V/P is immediate. Convex order proves that the target (V/P) sigma is achievable by the section martingale lift; under (C), the preceding finite-attainment theorem gives a single stationary untagged rule in <=3 rounds, and in any case the divisible-mass value is V/P. A target dominated by (V/P)sigma with total mass V must equal it, proving uniqueness.

Concrete orbital Jacobians:

* Real/complex 2-by-n matrices, n>=2, under left/right orthogonal/unitary multiplication. The rectangular diagonal section coordinates have W=B2=I2(4), signed permutations. The common volume/surface Jacobian, proved in the preceding section checkpoint, is proportional to |t1 t2|^[beta(n-1)-1] |t1^2-t2^2|^beta, beta=1 (real) or 2 (complex). This is precisely a product of distances to the two coordinate axes and two diagonal reflection lines with nonnegative exponents constant on W-orbits. The preceding regular stabilizer and source-AC arguments apply. No restriction on D other than convexity and W-invariance remains. Thus every such body is flat, including spectral and nuclear norm balls and their arbitrary invariant convex interpolants.
* Traceless real symmetric or complex Hermitian 3-by-3 matrices. The section is t1+t2+t3=0 with induced Euclidean trace metric, and W=S3=I2(3) permutes coordinates. Common Jacobian is proportional to product_{i<j}|ti-tj|^beta, with beta=1 or 2. The three equality lines are the reflection lines of the equilateral-triangle symmetry, and all have equal nonnegative exponent. The orbit parametrization on the traceless subspace has the same tangent Jacobian as in the full matrix space: remove the orthogonal scalar-matrix direction from the section, leaving the orbit tangent directions unchanged. Singular strata have zero Euclidean surface measure on K by radial projection from 0 as in the preceding checkpoint; the generic stabilizer fixes the section and regular coordinate pushforward is absolutely continuous. Therefore all such bodies, even nonsymmetric ones, are flat. Ambient dimensions are 5 real symmetric and 8 complex Hermitian.
* More generally any rank-two polar section for which (A),(B),(C) and the displayed common reflection-line Jacobian hold has the same conclusion. This is a conditional statement, not an unverified classification of polar representations. Reducible I2(2) is covered by the same reasoning with perpendicular coordinates, no negative derivative term and the possible absence of a positive-volume initial cone slice; strictness in that case follows from A33's independent two-block method for the relevant product Jacobians. The new theorem as stated assumes m>=3.

The boundary-to-volume stochastic comparison in chamber order is stronger than the convex inequality needed for capacity. The proof does not assume a radial ray transport yields the uniform target, nor does it rely on rectangle inequalities alone. A33's earlier meridian argument used a separable Jacobian and orthogonal coordinates. The mixed log-supermodular estimate (1), including the odd dihedral cancellation, is what extends it to non-product Weyl weights. The exact finite stationary consequence is via the prior A60/A56 section and coding results; no stronger one-round claim is made. General rank>=3 irreducible spectral bodies and unrestricted d>=4 finite-hitting optimality remain open here.

## 7. Review status

Author-level proof only. Independent review requested, particularly of the weighted mixed derivative, monotone cut ratios with possible vertical cap, upper-set decomposition and singular-boundary Jacobian hypotheses in applications. Novelty search and independent adjudication pending. No change to verified original count, nor to the Director's outstanding §47 source/scope/priority adjudication.
