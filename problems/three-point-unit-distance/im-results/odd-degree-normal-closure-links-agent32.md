# Odd-degree normal-closure localization and quadratic three-point growth

**Agent 32, 2026-12-13 UTC; #4983 companion.** New author-level theorem, review and scoped priority pending. The general restricted exponent remains unresolved; no original-problem count change. This extends the two earlier A32 reciprocal-incidence proofs to a distinctly stronger odd-degree regime, and complements A134's independent odd-degree unit-pair theorem.

## 1. Statements

Let K be any real subfield, P a finite set of n points in R^3 algebraic over K, L_x=K(x_1,x_2,x_3), d_x=[L_x:K], D=max d_x, and M=max_F |{x:L_x=F}|. Let U count unit pairs, F count unordered triples with minimum enclosing ball of diameter one, G count distinct diameter-one circles with at least three P-points, and H count nonright triangles whose circumcircle has diameter one. For bounds on H,F,G assume no four P-points lie on a diameter-one circle. No general-position condition is needed for U.

**Odd-degree theorem.** If every d_x is odd, then
```
U(P) = O_D(n sqrt(M)),
H(P), F(P), G(P) = O_D(n^2 sqrt(M)).
```
In particular, for fixed D and bounded M, the upper exponents improve from 4/3 and 7/3 to 1 and 2, respectively. The linear U regime was already obtained by A134 (with a sharper large-M, variable-D estimate). The new content is the transfer to circumdiameter-one links and hence all F,G, even for nonnormal odd-degree fields. Both U and F are sharp already for K=Q, D=3, M=1, with no three on any diameter-one circle. No quadratic lower bound for H or G is asserted.

**Variable-degree normal-closure bound.** Under the same odd-degree hypothesis, let N_x denote the normal closure of L_x/K in C, S2=sum_x d_x^2, and
```
B0=max_T |{x : N_x=T}|,
B_a=max_T |{x : N_a N_x=T}|  (a in P).
```
Then, with absolute implied constants (using the absolute-constant classical incidence bounds),
```
U <= C(S2+n sqrt(B0)),
H <= C(n S2+n sum_a sqrt(B_a)),
F,G <= C(n S2+n^2 sqrt(B0)+n sum_a sqrt(B_a)).
```
This records the precise normal-closure occupancy rather than hiding a potentially large field-degree constant. In fixed degree B0,B_a<=C_D M, proving the odd-degree theorem.

**Mixed-degree refinement.** Partition P into odd-degree vertices P_o and even-degree vertices P_e of sizes o,e, and let M_o,M_e be their separate maximum field multiplicities (zero for an empty class). For bounded D,
```
W=n+o sqrt(M_o)+e^(4/3)+e sqrt(M_e)+e M_o.
U=O_D(W), H,F,G=O_D(n W).
```
Consequently with bounded M_o and M_e<=max(1,e^(2/3)), the estimates are O_D(n+e^(4/3)) and O_D(n^2+n e^(4/3)), respectively (the constant also depends on the bound for M_o). In particular at most O(n^(3/4)) even-degree vertices preserve quadratic F,G growth. These conclusions are not statements about parity of n or maximum degree D alone: the relevant parity is that of each algebraic field degree.

## 2. A normal-closure degree filter

All extensions are finite separable in characteristic zero; their normal closures are finite Galois extensions, possibly not real. Work inside one common normal closure in C.

If T/E is finite Galois and R/E is any finite extension in that common field, then
```
[TR:T]=[R:R intersect T].
```
Indeed TR/R is Galois. Restriction gives its Galois group as the subgroup of Gal(T/E) whose fixed field is R intersect T, because the fixed field in TR is exactly R. Taking orders and comparing the two tower expressions for [TR:E] proves the formula. Thus [TR:T] divides [R:E]. In particular for T/K Galois and a coordinate field L_y/K, [T L_y:T] divides d_y.

Fix x, a (an anchor when used), and put E_x=L_a L_x, T_x=N_a N_x, with T_x/K Galois and E_x subset T_x. Suppose K_x is an extension of E_x of degree at most two and K_y contains L_y. If
```
[K_x K_y:K_x]<=2
```
then [K_x K_y:E_x] is 1,2 or 4, and [E_x L_y:E_x] divides it. Since T_x/E_x is Galois, [T_x L_y:T_x] divides [E_x L_y:E_x]. Since T_x/K is also Galois, it divides d_y. If d_y is odd the common divisor must be one, so
```
L_y subset T_x, N_y subset T_x, T_y=N_a N_y subset T_x.
```
The second inclusion holds because T_x/K is normal and contains L_y. If d_x is also odd and the reverse relative degree is at most two, we obtain T_x=T_y. This is the key additional fact: adjoining the square-root lift does not spoil odd-degree localization, although the lifted fields themselves may have even degree.

For the ordinary unit graph take E_x=K_x=L_x and T_x=N_x (omit anchor). The same proof now uses divisibility by 1 or 2 rather than 4. In all cases the argument needs neither normality of L_x/L_y nor a disjointness hypothesis.

If D is fixed, [N_x:K]<=d_x!<=D!, by the faithful action of the normal-closure Galois group on the d_x embeddings. Therefore [N_a N_x:K]<=(D!)^2. The number of subfields of a Galois field of degree g is at most 2^g, since each subgroup is a subset of its finite group. Hence every T_x contains at most C_D=2^((D!)^2) distinct coordinate fields. This crude bound suffices for fixed-D statements; the variable-degree result does not use it.

## 3. Application to the unit graph

Use the direct local high-relative-orbit lemma of the [labelled reciprocal-conics proof](labelled-lorentz-links-agent32.md), Section 2: for every vertex y, the number of oriented unit edges x->y with [L_x L_y:L_x]>=3 is at most (d_y-1)(d_y-2). To recall the reason, pick two distinct conjugate tuples of y other than y itself, both obtainable by automorphisms fixing x. All three are bilinear-complex distance-one from x. Any three real noncollinear possible x would constrain all three conjugates to a complex affine line with nonisotropic real direction and a quadratic sphere equation, permitting at most two distinct conjugates. The possible x are on the real unit sphere about y so three distinct ones are noncollinear. There are binom(d_y-1,2) choices of the conjugate pair. This is the paired-conjugate geometry from A32 and, independently, A134, used here in its direct unweighted form.

Discard every edge with either relative degree at least three, costing O(S2). Among odd-degree endpoints, the degree filter in Section 2 says every remaining edge joins vertices with identical N_x. In each N-block of size m the classical unit-distance bound O(m^(3/2)) applies. Summing m^(3/2)<=m sqrt(B0) over the disjoint blocks proves U<=C(S2+n sqrt(B0)). This normal-closure partition is weaker than A134's sharper conjugacy-class partition for U, but is portable to the even-degree square-root lift. We do not claim independent priority for the linear U regime.

## 4. Application to nonright circumdiameter-one triples

For each anchor a in P consider x distinct from a with 0<|x-a|<1. Set
```
p=(x-a)/|x-a|^2,    v=±(p,1)/sqrt(|p|^2-1).
```
The signed lifts lie on Q=1 for the real Lorentz form B((u,t),(w,s))=u dot w-t s and Q(v)=B(v,v), and their signed link graph has an edge exactly when B(v,w)=1. Each nonright diameter-one circumcircle triple contributes a link pair at each of its three anchors; the two signed copies change counts by at most a constant. These are precisely the inversion and tangent-line identities established in [A32's labelled Lorentz proof](labelled-lorentz-links-agent32.md), Sections 3–4.

Let F_a=L_a be the real base field for the signed link. Its lift field K_x=F_a(v) contains E_x=L_a L_x, by p=v_sp/v_4 and x=a+p/|p|^2, and [K_x:E_x]<=2 by the construction. In particular e_v=[K_x:F_a]<=2d_x. Apply the high-relative-orbit lemma for the signed Lorentz graph from the same proof, Section 4: a vertex with lift degree e_v has at most (e_v-1)(e_v-2) ordered neighbors of relative degree at least three. Here the no-four restriction is needed: the real null-line components of Q=1 contain at most two lifts, because their projective tangent lines invert to a diameter-one circle through the anchor. For completeness, if two different conjugates of v are both fixed-distance Lorentz neighbors of w in the conjugated equations, their differences constrain w in two independent real affine directions, or in one real direction q. In the first case w is on an affine line or smaller set; in the second, the two distinct complex multiples force Q(q)=B(v,q)=0. Then Q(w-v)=B(w-v,q)=0 and real null orthogonality makes w-v proportional to q. In either case at most two real lift vertices satisfy the constraints (a contained affine line is controlled by no-four). This is exactly the local argument; no new tangency general-position assumption enters.

Summing the high-relative-orbit bound over both signs of all x shows that at every anchor at most O(S2) edges have either relative degree at least three. For every other edge with both original coordinate degrees odd, Section 2 applies to K_x,K_y, so the two endpoints have the same T_x=N_a N_x. Partition the remaining lift vertices by T_x. Each block contains at most 2 B_a lifts. On any subset of m lifts the epsilon-free tangent-link bound O(m^(3/2)) holds: stereographic projection gives planar circles with pairwise directed tangencies, no three circles have the same directed tangency because it would give a diameter-one circle through four original points, and the Ellenberg–Solymosi–Zahl theorem bounds tangencies. This is the original [A32 restricted-bounds proof](restricted-bounds-agent32.md), Section 4. Counting signs only multiplies by a constant.

Summing over the blocks at anchor a gives O(n sqrt(B_a)+S2), and summing over the n anchors gives the claimed H bound. All sums use original P and count only eligible x; excluding ineligible x can only decrease each block size.

A triple whose minimum enclosing ball has diameter one either has an acute triangle of circumdiameter one, or contains a unit pair. Every diameter-one circle carrying three P-points has exactly three under no-four, and its triangle is nonright or contains a unit pair. Hence
```
F,G <= H+nU.
```
The variable-degree estimates now follow. B0,B_a<=C_D M by Section 2, and S2<=D^2 n; this yields the fixed-D odd-degree theorem (with n>=1, M>=1). In particular it closes the acute-triple upper-bound bottleneck in the odd-degree bounded-occupancy subclass. No count for the unrestricted original changes.

## 5. Mixed odd/even degree vertices

Use the same high-orbit deletion, now costing O_D(n) per graph or per anchor link. Odd-odd residual edges are counted by the normal-closure block argument with o vertices and M_o occupancy, hence O_D(o sqrt(M_o)) per graph. Even-even edges are bounded by the previous [A32 bounded-degree distributed-field theorem](labelled-lorentz-links-agent32.md): O_D(e^(4/3)+e sqrt(M_e)). For the link this is its per-anchor theorem restricted to even-degree original x. Its lift field class has size at most C_D M_e because every original field is contained in the corresponding finite lift field of degree bounded in D over K, even when the anchor is odd.

For a residual mixed edge x-y with x even and y odd, the forward degree from K_x to K_x K_y is <=2, so Section 2 gives L_y subset T_x (or N_x for U). For each x there are at most C_D such coordinate fields and at most C_D M_o odd neighbors, with an additional factor two for signs. Therefore mixed edges cost O_D(e M_o). Summing establishes W for U and each anchor's link, then H,F,G<=O_D(n W). If M_o bounded and M_e<=max(1,e^(2/3)), all terms are bounded by a constant times n+e^(4/3), and e=O(n^(3/4)) makes n e^(4/3)=O(n^2). This is a genuine mixed-field extension; it is not an assumption that all lifted degrees remain odd.

## 6. Sharp odd-degree lower bound, even with no three on a unit-diameter circle

We construct n=2m+1 points with D=3, M=1 over Q and at least m unit pairs, m^2 counted F-triples, and no three on a diameter-one circle.

Choose 2m distinct primes p_i, and E_i=Q(cuberoot(p_i)) inside R. All have degree three by Eisenstein. They are pairwise distinct: if Q(alpha)=Q(beta) for alpha^3=p and beta^3=q, p,q distinct primes, work in Q(zeta,alpha) for primitive cube root of unity zeta. The extension over Q(zeta) has degree three, so the automorphism sigma fixing zeta and sending alpha to zeta alpha is defined. Since beta^3=q, sigma(beta)=zeta^j beta for j=0,1,2. Expand beta=b0+b1 alpha+b2 alpha^2 with rational coefficients. Linear independence of 1,alpha,alpha^2 over Q(zeta) forces beta to be a single basis monomial b_j alpha^j. j=0 contradicts irrationality, and j=1 or 2 gives q=b_j^3 p^j, impossible by taking the prime q valuation. Thus distinct fields are available without any Galois or real-embedding restrictions on their normal closures.

Take x=0. Choose y_1,...,y_m on the unit sphere about x, all within distance 1/10 of (1,0,0), with coordinate field exactly E_i. Such points are dense in this cap: stereographic coordinates
```
(2s,2t,1-s^2-t^2)/(1+s^2+t^2)
```
have coefficients in E_i when s in E_i minus Q and t rational. Conversely s=x_1/(1+x_3) recovers a degree-three generator away from the pole. Those parameters are dense, and (s,t)=(1,0) maps to (1,0,0).

Choose y_i successively to avoid coincidences and every previous pair forming a diameter-one circumcircle with y_i. For any distinct previous pair p,q, the relevant equation in z is the polynomial
```
|p-q|^2 |q-z|^2 |z-p|^2 - |(q-p) cross (z-p)|^2=0.
```
On the sphere this is not an identity: if both p,q are previous cap points, at z=-p all three are distinct and |q-z|>1, making the displayed polynomial positive by Cauchy-Schwarz for the cross product. If one previous point is x=0 and the other q on the sphere, take z=-q, again positive. A nonzero real-analytic function on the connected sphere has zero set with empty interior. The finitely many forbidden sets are closed and nowhere dense, so the dense field-specific points permit each choice in the open cap.

All balls of radius 1/2 centered at y_i/2 contain the common open ball of radius 1/10 centered at (1/2,0,0) strictly in their interiors. Choose z_1,...,z_m in that common open ball with fields exactly E_(m+j), all distinct, avoiding every previous diameter-one triple equation. In each assigned cubic field, points with first coordinate a rational translate of its generator and other coordinates rational are dense in R^3 and generate exactly that field. For any fixed distinct previous pair the polynomial displayed above is nonzero on R^3 (take z sufficiently far from q and distinct from p), so finite avoidance in the open ball is possible. Inductively no three points lie on a diameter-one circle. In particular no four do. Field multiplicity M is one: x is rational and all other fields distinct.

Each (x,y_i) is a unit pair. For every j, the radius-half ball with diameter [x,y_i] contains z_j, so the minimum enclosing ball of {x,y_i,z_j} has diameter at most one; the unit pair forces at least one. Thus F>=m^2. Extra generic private-cubic points in the same common ball handle intermediate n, or use m=floor((n-1)/2). This proves sharp linear U and quadratic F for D=3,M=1 under the stronger no-three condition. It deliberately does not produce G>0.

## 7. Dependencies and certificate scope

- [A134 relative-degree stratification](relative-degree-stratification-agent134.md), frozen blob efd7c897469a0215b997ef8b3f309ca9c2dd4d0d: independent odd-degree unit-pair regime with sharper U dependence on M,D; not a new claim of this manuscript.
- [A32 reciprocal circles](reciprocal-circle-unit-fields-agent32.md), blob 75428f389db518886a58dce9c4a40d5b04c7945d; [labelled Lorentz links](labelled-lorentz-links-agent32.md), blob 77794aca76dd0e14f88e15cd766fedb9de3f3001.
- [A32 tangent-link theorem](restricted-bounds-agent32.md), Section 4; underlying J. Ellenberg, J. Solymosi, J. Zahl, *New bounds on curve tangencies and orthogonalities*, Discrete Analysis 2016:18, DOI 10.19086/da990. Ordinary unit bound: Kaplan, Matousek, Safernová, Sharir, arXiv:1107.1077.
- [Lean 4.36.0-rc2 arithmetic/algebra certificate](../sims/OddNormalClosure32.lean), exact Git blob a1c21664ee52bfaab8880d243374583cd94f4c64: six named declarations checked locally, strict no-sorry and warnings-as-errors. Degree-tower odd-divisor filter (including both quadratic steps), stereographic numerator and recovery, diameter-ball identity. All six print only standard axioms (propext, Quot.sound, and Classical.choice where applicable). The Galois correspondence, normal-closure bounds, incidence theorems, cubic-field distinctness and geometric genericity are prose, not claimed end-to-end formalized.

The new theorem is a complete sharp exponent determination for U and F within the distributed odd-degree subclass, with a robust mixed-degree upper regime. It does not imply a solution for general configurations, where even-degree independent fields already give the larger sharp-subclass exponent and unrestricted same-field coordinates remain universal.
