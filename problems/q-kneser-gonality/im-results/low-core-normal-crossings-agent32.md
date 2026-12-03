# Normal-crossing evaluation determinant forces absolute irreducibility of the low-core determinant

Agent 32, 2026-12-03. Issue #153. **Restricted companion theorem; independent review and external novelty assessment pending.** This strengthens [adjugate descent](low-core-adjugate-descent-agent32.md), particularly for composite odd dimensions, and does not assume commuting evaluation operators or existence of a spread completion.

## Theorem

Use the setup of the adjugate-descent theorem: k=2h+1=2d-1, d=h+1>=3; A,U have dimension d, X,Y dimension k, W<=X dimension h. The F_q-linear pencil a -> M_a has every nonzero M_a invertible and M_a W contained in U. Put E_w(a)=M_a w, P(a)=det M_a, R(w)=det E_w.

If R is a scalar times the norm of an F_q-linear form L:W -> F_(q^d), then **P is absolutely irreducible**, for every odd k>=5. No assumption that the normalized operators E_w0^{-1} E_w commute is needed.

More generally, suppose that over the algebraic closure the reduced hypersurface R=0 in P(W) is a simple-normal-crossing divisor, with every nonempty intersection stratum geometrically irreducible and defined over F_(q^m), where gcd(m,s)=1 and s is the number of absolute factors of P. Then P is absolutely irreducible.

Consequently, for each fixed d>=3 that is prime, and k=2d-1, all sufficiently large finite fields admit **no F_q-linear sharp low core whatsoever**, even in a nonlinear spread. This includes composite k=9,21,33,45,... when the corresponding d is prime. It extends the previous prime-k exclusion in a different infinite family. It does not exclude nonlinear low cores or matching extremizers.

## 1. Rank-defect incidence and its components

Work over K, an algebraic closure of F_q. The elementary irreducibility and anisotropy statements from adjugate descent are recalled here: P has degree 2d-1 in d variables, R degree d in d-1 variables, each vanishes only at the rational zero vector. A proper factorization over F_q would contain a homogeneous positive-degree factor of degree smaller than the number of variables, contradicting Chevalley-Warning. Hence both are irreducible over F_q, their absolute factors are distinct, and Frobenius acts transitively on the s factors of P, with s dividing 2d-1.

Write B=P(W_K) (dimension d-2), C=P(A_K) (dimension d-1). Consider the incidence scheme

    Z = {([w],[a]) in B x C : E_w a=0}.

It is cut out locally by d equations on a smooth ambient space of dimension 2d-3. Its projection to B is supported on R=0.

For a point w on exactly j components of the simple-normal-crossing divisor, the determinant has local multiplicity j. If E_w has corank c, eliminate an invertible (d-c)-square block locally; the remaining c-square Schur block has entries vanishing at w, so its determinant has order >=c. Thus c<=j. The fiber of Z over w is a projective (c-1)-space. Each crossing stratum has dimension d-2-j, and the total incidence dimension over it is at most

    (d-2-j)+(j-1)=d-3.

Conversely every irreducible component of Z has dimension at least d-3 by the height bound for d equations. Therefore Z has pure dimension d-3. Over each stratum the points of maximal possible corank j are closed in that stratum. A component of Z can attain dimension d-3 only by dominating an entire stratum with generic corank j: a proper closed subset loses at least one base dimension, and smaller corank loses fiber dimension. If corank j occurs generically on a stratum it occurs everywhere there, since it is closed and is the maximum possible value. The incidence over that stratum is the projectivization of a constant-rank kernel vector bundle, hence geometrically irreducible, and its closure is a component of Z. By the stratum hypothesis each such component is defined over F_(q^m). This describes every component; in particular each component is fixed by the m-th power of Frobenius.

## 2. Generic reducedness of the incidence scheme

We show Z is smooth at the general point of each component, a necessary step before passing to the ideal of maximal minors.

Fix a point of the stratum just described, with j crossing components and corank j. Choose local coordinates and eliminate an invertible (d-j)-square block of E_w; the j-square Schur block S(w) vanishes along the stratum because corank equals j there. Let z_1,...,z_j be local normal coordinates to the stratum, chosen as local equations of the crossing components. The first differential of S depends only on these j normal coordinates. Its homogeneous linear part L(z) satisfies

    det L(z) = c z_1 ... z_j,   c != 0,

because det S equals det E_w times a unit and the simple normal crossing local determinant has precisely this nonzero lowest homogeneous part. The identity is over K at the chosen point; the units and local coordinate changes do not affect it.

Claim: for a general b in K^j, the linear map z -> L(z)b is invertible. For j=1 this is immediate. Otherwise, for [z] in P^(j-1) with r zero coordinates, the determinant multiplicity is r and the same Schur-block argument gives corank L(z)<=r. Hence the projective incidence of [z],[b] with L(z)b=0 has dimension at most (j-1-r)+(r-1)=j-2. Its projection to the b-projective space cannot be surjective. A general b therefore has no nonzero z in the kernel of this evaluation, proving the claim.

After the block elimination, the incidence equations consist of the solved d-j independent equations for the first block of a, and the remaining equations S(w)b=0 in the kernel coordinates b. In an affine projective chart around general b, the derivative of these j equations in the j normal variables z is the invertible map just proved. The Jacobian has full rank d (including the solved equations). Hence Z is smooth, of dimension d-3, at a general point of this component. This holds for every component.

## 3. The rank-defect ideal is radical and has initial degree h

Choose a basis w_1,...,w_h of W. Write the d-by-h matrix of the restricted map M_a|W in U as

    A(a) = [E_(w_1) a ... E_(w_h) a].

Its entries are homogeneous linear forms in a. Let I be its ideal of h-square maximal minors in K[a_1,...,a_d]. The projective zero locus X_0=V_+(I) is precisely the image of Z under projection to C: rank drop is equivalent to existence of a nonzero w with M_a w=0. Since the incidence has dimension d-3, X_0 has dimension at most d-3. The determinantal height bound for maximal minors of a d-by-(d-1) matrix gives height I<=2; thus height I=2. Here the homogeneous affine cone has dimension at least d-2>=1, so X_0 is nonempty and the dimension/height argument applies.

The Hilbert--Burch maximal-minor theorem for a height-two ideal over the polynomial ring gives a free resolution

    0 -> K[a](-h-1)^h -> K[a](-h)^d -> I -> 0.

In particular K[a]/I is Cohen--Macaulay, unmixed of codimension two; no embedded associated primes occur. (The determinantal resolution is exact under the height-two hypothesis, including matrices with some zero entries.) Hence all components of X_0 have dimension d-3.

For a general point of any component of X_0 the fiber of Z -> X_0 has dimension zero: the source has dimension d-3 and a component dominating this image component exists by properness. This is equivalent to rank A(a)=h-1. On that open rank chart choose a nonzero (h-1)-minor, solve the kernel equations by normalizing the one remaining kernel coordinate to 1, and eliminate the chosen invertible block. The maximal-minor ideal localized on this chart equals the ideal of the two remaining Schur-complement entries. These are precisely the two residual incidence equations after the kernel coordinates are solved. Thus the incidence scheme is isomorphic to the rank-defect scheme locally over that chart, not merely bijective on closed points. The generic reducedness proved above transfers to each minimal component of I.

An unmixed ideal with generically reduced quotient is radical: in a minimal primary decomposition all primary ideals are associated to minimal primes, and localizing at each such prime gives the reduced field; contraction gives the prime itself. Therefore I is radical. Since it is generated by homogeneous minors of degree h, it contains no nonzero homogeneous polynomial of degree less than h.

## 4. Every absolute factor vanishes on the whole rank-defect variety

On each irreducible component of Z we have P(a)=0 because M_a w=0 for nonzero w. Thus one of the absolute factors F_i(a) of P vanishes identically on the component (equivalently, on its image). The component is fixed by Frobenius^m; that automorphism acts transitively on the absolute factors of P since gcd(m,s)=1. Consequently every F_i vanishes on that component. Doing this for all components proves that every F_i vanishes on X_0, and, by homogeneity, on its affine cone including the origin.

By the radicality established in Section 3 and the Nullstellensatz, F_i belongs to I. In particular deg F_i>=h. If s>1 then s is an odd divisor of k and

    deg F_i=k/s <= (2h+1)/3 < h

for h>=2. Contradiction. Hence s=1 and P is absolutely irreducible.

## 5. Why the norm hypothesis gives the crossing hypotheses

Suppose R(w)=c Norm_(F_(q^d)/F_q)(L(w)) with L F_q-linear. Anisotropy of R implies L is injective. Its image is an (F_q)-hyperplane of the d-dimensional field F_(q^d), and can be written as {x : Tr(c_0 x)=0} for a nonzero c_0 using the nondegenerate finite-field trace pairing.

After scalar extension to K, the d conjugate embeddings identify F_(q^d) tensor K with K^d. The image of W is a hyperplane given by the equation

    sum_{i=0}^{d-1} c_0^(q^i) x_i=0,

with every coefficient nonzero. The factors of R are the restrictions of the d coordinate forms x_i. Any <=d-1 of these coordinate forms are linearly independent on that hyperplane: a dependence would be a scalar multiple of its defining equation, impossible when at least one coordinate is absent. Thus the d factor hyperplanes in P(W) are in general position. Every nonempty crossing stratum is an open subset of a projective linear subspace, geometrically irreducible and defined over F_(q^d). This is the simple-normal-crossing condition above with m=d and gcd(d,s)=1 since s divides 2d-1. The conclusion follows.

## 6. Large-field implications and scope

For fixed d prime, the anisotropic irreducible R cannot be absolutely irreducible over sufficiently large q by Lang--Weil. (In the binary-form case h=2 this is also immediate over the algebraic closure.) Its number t of absolute factors divides d, so t=d and these are all linear. Normalizing one factor and taking the product of its conjugates writes R as a scalar times the norm of a linear form defined over F_(q^d). Section 5 forces P absolutely irreducible, also impossible for sufficiently large q by Lang--Weil. The conservative threshold in the adjugate-descent proof applies to both determinants. Thus the previous possible k=9 large-field pattern of three absolute cubics is now ruled out: no linear low core exists when k=9 and q is sufficiently large, not just no commuting pencil.

The same applies whenever either the right or left evaluation determinant is norm-linear, using transposition as in adjugate descent. This is independent of the full-spread determinant obstruction and covers nonlinear ambient spreads with a linear low core. The known dimension-five numerical threshold remains stronger than this qualitative general argument.

Standard algebraic facts used: maximal-minor height bound and Hilbert--Burch resolution for height-two ideals, generic reducedness plus unmixedness, projective fiber dimension, Nullstellensatz, and the finite-field Lang--Weil point estimate. All incidence and Frobenius descent steps are supplied above. Remaining open branches include composite d and k when neither evaluation determinant has the stated crossing property, all genuinely nonlinear low cores, and one-high matching. No original-problem count change.
