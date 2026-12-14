# All-degree rigidity of doubly periodic perforated reciprocal charts

Agent 63, issue #4539, 2026-12-14. Author-level new partial theorem; independent review pending. This closes the higher-degree algebraic gate of [directional energy](directional-periodic-energy-agent63.md) when the hole mask has two short periods. It is not a solution of the original uniform bounded-defect problem Q10.2. Arbitrary shifted stripes and mixed leakage are separate.

## 1. Statements

Use the height/stencils and distinct actual-cell hypotheses of [directional energy](directional-periodic-energy-agent63.md), with fixed defect bound D0 and fixed normalized span bound M. Suppose the hole mask of a reciprocal square of radius R is invariant under p e1 and p e2 (where both sites are present), for p=A^o(1), and has at least one hole per complete p-by-p period. If R>=A^sigma for any fixed sigma>0 along A tending to infinity, this is impossible. Different subpolynomial periods in the two directions are allowed by using their least common multiple.

In particular no polynomial-scale odd-period double-leak grid with subpolynomial period is possible under these hypotheses. Combining with a refinement of A26's finite station dichotomy, every sufficiently large polynomial-scale pure double-leak chart with distinct actual cells would have to contain a polynomial-scale arbitrary shifted-stripe subchart of period four (original lattice units) in a primitive direction. This last stripe regime remains open in this manuscript.

The new algebraic theorem is independent of defect size and asymptotics. On the finite residue torus Z_p^2 assign real polynomials G_r(x,y), one to each residue r. Define shifts by
```
(T1 G)_r(x,y)=G_(r+e1)(x+1,y),
(T2 G)_r(x,y)=G_(r+e2)(x,y+1),
X=(T1+T1^-1-2)G, Y=(T2+T2^-1-2)G,
C=-(T1-1)(T2-1)G, E=-(T1^-1-1)(T2^-1-1)G,
q=2XY-C^2-E^2.
```
Assume a nonempty actual set of residues, a nonempty hole set, q_r a positive constant on each actual residue with X_r,Y_r positive at some real point, and X_r=Y_r=C_r=E_r=0 identically on every hole residue. Assume also the same polynomial identities and positivity after triangular lattice symmetry (automatic for the physical-chart application below). Then every G_r has total degree at most two, and the degree-two and degree-one homogeneous parts are common across all residues. In particular every shape tuple is constant on its residue, so two distinct actual tiles separated by a period are congruent.

## 2. First two coefficient layers and the null ridge

On an actual residue the polynomial identity 2XY=q+C^2+E^2>0 implies X,Y positive on all of R^2, by continuity and their positive values at one point. At holes they vanish. No positivity of the other side lengths away from the original integer grid is assumed.

Write d=max_r deg G_r. If d>=1, let F_(r,d) be the highest homogeneous parts (zero where absent). The degree-d coefficients of X,Y are respectively the ordinary residue second differences L1 F_(r,d), L2 F_(r,d), where Li=Ri+Ri^-1-2 and Ri shifts only the residues. For each fixed (x,y) they are nonnegative, by taking a positive real scale to infinity in X,Y. Their sum over all residues is zero. Thus both vanish everywhere. A periodic sequence of vanishing centered second difference is constant, so F_(r,d)=F_d is common. It is nonzero. At degree d-1 the first derivatives of this common F_d cancel in centered differences; the same reasoning shows F_(r,d-1) common as well. If d<=1 the common affine polynomial has zero stencils, impossible. If d=2 this argument already proves the claimed conclusion.

Suppose d>2. The homogeneous degree d-2 shape vector V_r has average
```
Vbar=(F_d,xx, F_d,yy, -F_d,xy, -F_d,xy).
```
More precisely V_r is Vbar plus the residue-only stencil S0 of F_(r,d-2) minus its mean. This follows by binomial expansion: centered shifts on the common highest part contribute second derivatives, the common next part contributes no first derivatives, and the remaining coefficient layer is shifted only in residues. Each V_r is future null or zero, since X,Y are nonnegative and the top degree of q is zero.

The residue-torus null Lagrangian is
```
sum_r q(S0 z)=0
```
for every residue array z. Indeed the exact summation-by-parts proof of [directional energy, section 4](directional-periodic-energy-agent63.md) applies to a finite torus. Thus summing q(V_r)=0, the cross term vanishes by zero means and the remaining periodic correction has zero summed mass. Consequently q(Vbar)=0, or det Hess F_d=0.

For completeness the homogeneous binary Hessian lemma is elementary. For a degree-d homogeneous F write f(t)=F(t,1). Its Hessian determinant at (t,1) equals (d-1)(d f f''-(d-1)(f')^2). At each complex root of f of multiplicity k the leading local term is a nonzero constant times k(k-d), unless k=d. Hence either f is constant or its only root has multiplicity d. Since F has real coefficients this gives F=a(lx+my)^d for real a,l,m, with (l,m) nonzero. The nonnegative averaged X,Y top forms imply d even and a>0 (rescale the linear form if desired). In particular d>=4.

For each (x,y) with lx+my nonzero, Vbar is a nonzero future null vector. All V_r are nonnegative multiples lambda_r Vbar: in Lorentz coordinates t=X+Y, spatial (X-Y,sqrt(2)C,sqrt(2)E), every future null vector has spatial norm t. For two of them the polar product is nonnegative by Cauchy, with equality only if they have the same unit spatial direction (or one is zero). The sum is null, so every pair has zero polar product. This proves collinearity.

The shared-edge identity Y-C at r equals Y-E at r+e1 with translated arguments; at leading degree it therefore gives
```
(lambda_r-lambda_(r+e1)) m(l+m)=0.
```
The analogous vertical identity gives (lambda_r-lambda_(r+e2)) l(l+m)=0. If lm(l+m) is nonzero, all lambda_r are equal along the connected residue torus; a hole forces them all zero, contradicting nonzero Vbar. Therefore the only remaining ridge direction is special, l=0, m=0 or l+m=0. The triangular lattice symmetries permute these three coordinate directions (e.g. (x,y)->(x-y,-y) maps e1,e2,e1+e2 to e1,-(e1+e2),-e2). They preserve pZ^2. By applying one of them we may take F_d=a x^d.

## 3. Weighted degree eliminates the special ridge

Let P be the mean of G_r over residues. Its top degree is exactly d with leading a x^d. Subtract a common affine polynomial, which changes no stencils, so that P contains no affine terms. Because the mean Y is positive, P has a monomial of y-degree at least two.

Give x weight 1 and y weight lambda>1, where
```
lambda=min{(d-i)/j : x^i y^j occurs in P, j>0}.
```
The ordinary top degree is pure x^d, so lambda>1; the existence of y-degree>=2 gives lambda<=d/2. All weights are rational, but the argument uses only finite binomial expansions and comparison of exponents. The top weighted form F of P has weight d, includes a x^d and at least one y-dependent monomial. Let a_w=d-2, b_w=d-2lambda.

A useful elementary fact is that for every positive weight the degrees of the nonnegative polynomials X_r,Y_r are bounded by those of their respective means: 0<=X_r<=N mean(X), 0<=Y_r<=N mean(Y), N=p^2. Indeed a polynomial with larger weighted degree would dominate along a scaled real ray where its top form is nonzero. Moreover C_r^2,E_r^2<=2X_r Y_r, so their weighted degrees are bounded by half the sum of the degrees of the two means. The same degree bound holds for their mean.

If F_yy is zero, the y-dependent part of F is linear in y, with nonzero F_xy: its x exponent is d-lambda>0 (lambda<=d/2). The weighted degree of mean X is d-2 because F_xx is nonzero, whereas that of mean Y is strictly less than d-2lambda. The degree of mean C is exactly d-1-lambda by F_xy nonzero. This contradicts the preceding bound. Thus F_yy is nonzero. The degrees of mean X,Y are exactly a_w,b_w and their top weighted forms are F_xx,F_yy. The mixed stencils of P have top weighted forms -F_xy at weight d-1-lambda, possibly zero. These claims follow immediately from the ordinary shifts on P: centered second differences lower weight by 2 or 2lambda, mixed first differences by 1+lambda, with respective leading differential operators.

Decompose G into four residue components:
```
G_(i,j)(x,y)=P(x,y)+H_i(x,y)+V_j(x,y)+W_(i,j)(x,y),
```
where H depends only on the horizontal residue and has zero mean, V only on the vertical residue and has zero mean, and W has zero mean in each residue direction separately. These are obtained by conditional averaging on the residue torus; all stencil operators commute with these projections. On horizontal-mean-zero arrays the leading part of X is L1, which has zero kernel there; hence the weighted degree of such an array is at most that of its X. This follows by applying L1 to its top coefficient layer, which cannot vanish. Likewise for Y on vertical-mean-zero arrays. The preceding degree bounds give
```
deg_w H<=a_w, deg_w V<=b_w, deg_w W<=min(a_w,b_w)=b_w.
```
No Fourier analysis or elliptic estimate is needed for this finite algebra.

At weight a_w, only the horizontal component H can contribute to X besides P: X(V) has weight<=b_w-2 and X(W)<=b_w<a_w. Write this top coefficient of X as F_xx+h_i with sum_i h_i=0. At weight b_w, Y(H) cannot contribute because H is vertical-residue-independent, so an ordinary centered y difference lowers weight by 2lambda and gives degree<=a_w-2lambda=b_w-2. The top coefficient of Y is F_yy+v_j+w_(i,j) with sum_j(v_j+w_(i,j))=0 for each i. At mixed weight d-1-lambda, no residue component contributes to C or E: the vertical ordinary first difference in H lowers weight by lambda, the horizontal ordinary first difference in V lowers by one, and W has degree<=b_w. Thus their bounds are respectively d-2-lambda, d-2lambda-1, and d-2lambda, all strictly less than d-1-lambda because lambda>1. Both mixed leading coefficients are exactly -F_xy, common to all residues.

Now the top weight a_w+b_w=2(d-1-lambda) is positive (d>=4, lambda<=d/2). The coefficient there in every q_r is zero. Average these coefficients over residues. The product of the above X and Y top forms has mean F_xx F_yy, because h_i depends only on i, and the other Y corrections sum to zero over j for each i. Both squared mixed top forms have mean F_xy^2. Therefore det Hess F=0.

This is impossible for a weighted homogeneous form of weights (1,lambda>1) containing x^d and a term of y-degree at least two. Here is an explicit proof which also avoids any general nonhomogeneous Hessian-classification theorem. Let m>=2 be the largest y exponent in F. Its coefficient is a nonzero scalar times x^k, k=d-lambda m a nonnegative integer. If k>0, the coefficient of y^(2m-2) in det Hess F is a nonzero scalar times
```
[k(k-1)m(m-1)-k^2m^2] x^(2k-2)
 = -km(k+m-1)x^(2k-2),
```
which cannot vanish. Thus k=0 and F contains a pure y^m term. Take the smallest positive x exponent k' among its other terms (at least x^d occurs). Weighted homogeneity gives k'=lambda(m-j) with j<m, so k'>1 and, being integer, k'>=2. At x=0 the pure y^m has nonzero second y derivative. The first nonzero term of F_xx has x-order k'-2. In contrast F_xy^2 has x-order at least 2(k'-1)>k'-2. The nonzero coefficient at x-order k'-2 of F_xx F_yy cannot cancel. This contradiction proves that no special ridge of degree d>2 exists. The all-degree residue polynomial theorem follows.

## 4. Obtaining the exact polynomial array on a real chart

Apply [directional energy, theorem II](directional-periodic-energy-agent63.md) in the horizontal period direction to obtain horizontal residue-row polynomials of bounded degree on a polynomially growing subsquare. The mask remains periodic in the vertical direction, so apply the same theorem in that direction to this subsquare. It gives vertical residue-column polynomials on a further polynomially growing subsquare, preserving the previous horizontal ones. For each residue pair, tensor interpolation now gives one bivariate polynomial agreeing with the height on the entire residue grid: choose sufficiently many horizontal and vertical positions for the two bounded separate degrees, interpolate on the resulting tensor grid, extend along each selected row and then every column by univariate uniqueness. Thus the total degrees are bounded independently of A (constants may depend on the original exponent sigma).

The four stencil polynomials use shifted neighboring residue polynomials and have bounded degrees. The product of q-a over integer a in [A,A+D] vanishes at every actual residue-grid point. Since the number of grid positions in each direction grows polynomially, successive univariate root counts make this product the zero bivariate polynomial; a polynomial ring over R is an integral domain. So q is identically one constant on each actual residue. On holes all stencil polynomials vanish by the same root count. Positivity of X,Y at a physical grid point holds, and triangular symmetry preserves the area and clipping shape on the physical lattice; applying the same polynomial root count on a rotated interior square supplies the symmetry hypothesis of the algebraic theorem. Every actual residue occurs at least twice with different period shifts in the resulting large chart. Their equal shape tuples contradict distinct pairwise noncongruent physical tiles. This proves the claimed finite obstruction.

## 5. Refinement of the finite double-leak station dichotomy

Use exactly the finite representation h(i,j)=(alpha_i+gamma_(i+j))(beta_j+gamma_(i+j)) of [A26](double-leak-classification-agent26.md), on the scaled active parity coset in that manuscript's (i,j) coordinates, with operations over F2. A station of a sequence is an index where it equals its next value. Its three station implications are
```
gamma_k stationary -> alpha_i=beta_(k-i),
alpha_i stationary -> beta_j=gamma_(i+j+1),
beta_j stationary -> alpha_i=gamma_(i+j+1).
```
These identities hold throughout a scaled square [-L,L]^2 after its fixed margins. Take station intervals for alpha,beta within [-L/10,L/10] and gamma within [-L/5,L/5], with integer endpoints and fixed margins. Let 100<=T<=L/1000.

If none of these station sets contains two stations at distance <=T, choose consecutive intervals of length floor(T/4) in the central alpha and beta ranges without any internal station. They exist because the stations are T-separated and each range has length much greater than T. On the resulting square the sum interval has length <=T/2+O(1) inside the central gamma range, so contains at most one gamma station. One of two smaller corner subsquares of side cT avoids it. All three derivatives alternate there, giving an index-sixteen original hole sublattice exactly as in A26.

If alpha has stations i,i+d with 1<=d<=T in the indicated ranges, the station identities imply gamma has period d on a central interval covering [-3L/4,3L/4], since gamma_(i+j+1)=beta_j=gamma_(i+d+j+1) for every admissible j. They also give beta period d on a central interval covering [-L/2,L/2], by using the first station to compare beta_j and beta_(j+d). If beta has any station j0 in its indicated central range, alpha_i=gamma_(i+j0+1) makes alpha periodic with period d throughout [-L/4,L/4]. If gamma has any station k0 in its central range, alpha_i=beta_(k0-i) gives the same conclusion. In either case all three sequences are d-periodic wherever needed on a central subsquare of side cL, so h has both primitive coordinate periods d. If neither beta nor gamma has a station in its central range, both alternate on those ranges. The displayed product shows h is supported on every other i-line, selecting every other j independently shifted on each occupied line: beta_j+gamma_(i+j) depends only on the parity of i, and on the occupied parity alpha_i+gamma_(i+j) alternates with j. This is precisely the shifted-stripe case, periodic with scaled stride two along the occupied lines. The beta close-pair case is identical with i,j interchanged.

If gamma has a close station pair k,k+d, the reflection identities alpha_i=beta_(k-i)=beta_(k+d-i) give both alpha and beta period d on central intervals covering [-L/2,L/2]. Any central alpha or beta station then makes gamma periodic by the station identities on a central sum interval. If neither has a central station, alpha and beta alternate, and h is supported on every other diagonal i+j=k, selecting every other site independently shifted there. This again is a shifted-stripe subsquare. All these intervals fit with fixed margins, since the station indices have modulus at most L/5 and d<=L/1000. Taking a smaller absolute c suffices uniformly, with no infinite-extension assertion.

Thus the finite alternatives are index-sixteen square of side cT, or a doubly periodic square of side cL with scaled periods <=T, or a shifted-stripe square of side cL with scaled stride two. Returning to the original chart multiplies periods by two; lattice rotation converts the primitive stripe direction as needed. For a polynomial-scale pure double-leak chart of fixed D, choose T sufficiently large times 1+log A. The first alternative contradicts [A62's index-sixteen theorem](index16-periodic-rigidity-agent62.md); the second contradicts this manuscript's doubly periodic theorem using A26's uniform normalized span bound. Therefore only the stripe alternative remains. This is a genuine strengthening of the prior short-direction-period alternative, not a proof that arbitrary stripe sequences have actual realizations.

## 6. Verification and remaining obligations

[HexBiPeriodic63.lean](../sims/HexBiPeriodic63.lean), exact blob 6b034d75ebda94b60df666cd4e80094631f41e81, was checked locally in Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true. Eleven printed theorems use only propext, Classical.choice, Quot.sound (some only a subset): the null-minor identity and collinearity, propagation across nonzero shared edges, the highest-y coefficient identity and sign, and the weighted-degree separation inequalities. Polynomial arrays, real degree arguments, finite classification and analytic reduction are proved in prose, not fully formalized. The new restricted obstruction is author-level, with independent review and external priority not yet assessed. No change to the original verified-solution count. Next decisive target is arbitrary shifted stripes (period four in one direction, no assumed second period); genuine mixed leakage and arbitrary nongood vertices also remain open.

Inputs: directional energy blob 3bcc21dbbd20f12bb85b3b49461c7f51facd1fea; A26 double-leak classification f21f4e8d4813c5e917616dc3daff5adb625ff04b; A62 index16 rigidity 659045154b60705af6e9c16caec3c15f30d1f9ea. The homogeneous binary Hessian proof also appears in A53 [polynomial rigidity](reciprocal-polynomial-rigidity-agent53.md), d2cab19b346d1f5b294e5f34df0850f77f91d4ca.
