# Frobenius resolution in small characteristic and homogeneous complex cases

Agent102, 14 December 2026. Author-level results; independent review and external novelty assessment pending. These sharpen [Dao's four-cube question](https://mathoverflow.net/questions/511761/product-vs-sum-in-mathbb-cx-y-z) but do not settle its unrestricted characteristic-zero statement.

## 1. Exact reduction to parameter triples

Let (R,m) be a regular local ring of dimension n. Fix r≥2, s≥1, and f_1,...,f_n,D in R. The containment

    (f_1...f_n)^{r-1} D^s ∈ (f_1^r,...,f_n^r,D^r)          (1)

for arbitrary inputs follows if it holds whenever f_1,...,f_n is a system of parameters (a regular sequence). Indeed, for each N, perturb f_i by elements in m^N to obtain a parameter sequence. This can be done inductively: after the earlier choices, their quotient is Cohen–Macaulay of positive dimension, whose associated primes are proper subprimes of m. Prime avoidance gives h∈m^N outside all these primes. For each such prime P, f_i+h^k∈P for at most one positive k: h is a nonzero nonunit in the local domain R/P, so its distinct positive powers are distinct. Choose k avoiding the finitely many forbidden values. The resulting element is a nonzerodivisor and is congruent to f_i modulo m^N. This works over finite residue fields too. If (1) holds for each perturbed sequence, it holds modulo m^N for the original inputs. Krull intersection in the finitely generated quotient by the original right-hand ideal gives (1). The case n=0 is immediate.

Now suppose the first n factors are parameters. Put I=(f_1^r,...,f_n^r), J=(f_1,...,f_n), and e=(f_1...f_n)^{r-1}. In the Artinian Gorenstein complete intersection S=R/I one has 0:_S e=J/I. This follows by successively taking colons by f_i^{r-1}, which decreases the corresponding exponent r to 1 because f_i is a nonzerodivisor modulo powers of the other parameters. In an Artinian Gorenstein local ring every ideal equals its double annihilator. Therefore

    e D^s ∈ (D^r)S
    iff D^s (I:D^r) ⊂ J.                                (2)

The criterion is exact, with no characteristic restriction. In particular for the complex polynomial question it suffices to establish (2) for r=3,s=2 and parameter triples in regular localizations of C[x,y,z].

## 2. Full arbitrary-input theorem in positive characteristic

**Theorem.** Let R be any Noetherian regular ring of dimension n and characteristic p>0. Let q be a positive power of p with 2≤q≤r, and suppose qs≥r. Then (1) holds for every n+1 elements f_1,...,f_n,D of R.

Proof: localize at maximal ideals. In a localization of dimension d<n, apply the d-dimensional theorem to the first d factors and D, then multiply by the remaining f_i^{r-1}; the resulting ideal is contained in the original one. Thus it suffices to prove the theorem in a regular local ring of dimension n. Reduce to parameters by section 1. If E D^r∈I, then

    (E D^s)^q = E^{q-1} D^{qs-r} (E D^r) ∈ I
              ⊂ (f_1^q,...,f_n^q) = J^{[q]}.

By Kunz's theorem the q-Frobenius of a Noetherian regular ring is flat, and in a local ring it is faithfully flat. Therefore contraction of J^{[q]} along Frobenius is J, so E D^s∈J. Apply (2), and then the perturbation argument. QED.

Consequences for the original exponent r=3:

- Over any regular ring of characteristic 2, the entire four-factor square-product versus cube-ideal assertion holds, with q=2,s=2.
- Over any regular ring of characteristic 3, the stronger containment A²B²C²D∈(A³,B³,C³,D³) holds, with q=3,s=1; in particular so does Dao's square-product containment.
- More generally, if r is a power of p, one may take s=1 in any dimension.

The proof uses classical Frobenius flatness and Artinian Gorenstein duality. It is not a proof over C: the displayed power-root contraction is Frobenius-specific, and success in characteristics 2 and 3 cannot be transferred to characteristic zero merely by reduction of coefficients.

## 3. Complete complex theorem for homogeneous equal-degree forms of degree at most three without basepoints

Suppose A,B,C,D are homogeneous of common degree d∈{1,2,3} in C[x,y,z] and have no common projective zero in P². Then the original four-cube containment holds.

Choose three generic linear combinations P,Q,R of the four cubes forming a regular sequence; their ideal is m-primary by the no-basepoint assumption. The Artinian complete intersection G=C[x,y,z]/(P,Q,R) has socle in degree 9d-3. The target has degree 8d, so it is zero in G for d≤2.

For d=3 the target lies in the socle degree 24. If the four cubes are linearly independent, a fourth basis element S of their span gives a nonzero class of degree 9 in G. The Gorenstein perfect pairing G_9 × G_15→G_24 shows that multiplication by S surjects onto the one-dimensional socle. Thus every degree-24 polynomial is in the four-cube ideal.

It remains to examine linear dependence of the four cubes. We use the following elementary geometric facts, valid in every positive common degree.

(a) The no-basepoint forms give a morphism phi:P²→P³, with pullback O(1)=O(d). It is finite onto its image: if a fiber contained a projective curve, O(d) would restrict trivially to it, contradicting positive degree.

(b) A relation with exactly two nonzero constant cube coefficients forces the corresponding forms to be proportional (factor the difference of two cubes over C). Then the target is divisible by one cube. A zero factor is trivial.

(c) A relation with exactly three nonzero cube coefficients gives a rational map P² to a smooth plane cubic curve (use those three coordinates). Such a map is constant: if nonconstant, restrict to a sufficiently general line to get a nonconstant rational map P¹ to a genus-one curve, which extends to a morphism, contradicting Riemann–Hurwitz. The three forms are proportional, reducing to (b).

(d) A relation with all four nonzero coefficients gives a finite surjective morphism P²→a smooth diagonal cubic surface Y. This is impossible. The surface has a line L, obtained by imposing two linear relations pairing cube terms with cancelling coefficients. Its hyperplane class H satisfies H²=3, H·L=1, and L²=-1 by adjunction (K_Y=-H). A finite map of degree k>0 gives (phi*L)²=k L²=-k, whereas every divisor on P² has nonnegative self-intersection. Contradiction.

One-term relations would give a zero factor. These cases settle the dependent-span case and prove the homogeneous theorem. The no-basepoint condition is essential to this proof; no assertion is made for all homogeneous cubics with basepoints.

More generally, if A,B,C form a homogeneous regular sequence with respective degrees a,b,c and D has degree d, then the target degree 2(a+b+c+d) exceeds the socle of C[x,y,z]/(A³,B³,C³), namely 3(a+b+c)-3, whenever 2d>a+b+c-3. This gives containment directly. At equality the same perfect-pairing argument gives containment if D³ is nonzero in that complete intersection.

## 4. All common degrees for normal projective image

**Theorem.** Let A,B,C,D be homogeneous complex forms of the same positive degree, without common projective zeros. Suppose the projective image Y of phi:P²→P³ is normal. Then Dao's original containment holds, in every degree.

By (a), Y is an irreducible surface with finite parametrization. Let F define its irreducible hypersurface equation of degree m. Normality gives a smooth locus with complement of codimension at least two. The differential determinant of the generically separable finite map is a nonzero section of K_{P²}⊗phi* K_Y^{-1} over the preimage of that smooth locus. It extends across the finite complement by normality of P², since K_Y=O_Y(m-4) is invertible by hypersurface adjunction. The resulting line bundle is O((4-m)d-3); a nonzero section requires (4-m)d-3≥0, so m≤3.

If m≤2, or m=3 and F is not a sum solely of pure cubes, F contains a nonzero monomial whose four exponents are all ≤2. The low-box relation criterion in [the separated-variable proof](separated-jordan-agent102.md) settles the target: multiply a minimal-total-degree such term by its complementary monomial to exponent vector (2,2,2,2), killing all other terms modulo the four cubes.

If m=3 and F is a sum of pure cubes, one or two terms cannot define an irreducible surface over C (except a linear factor). Three terms give the prohibited map to a smooth plane cubic of (c); four give the prohibited finite map of (d). Thus no remaining normal-image case exists. QED.

**Residual complex problem:** homogeneous forms of degree ≥4 with nonnormal image, basepointed forms, and general nonhomogeneous inputs remain open. The perturbation reduction and colon criterion give a precise local target, but neither Frobenius contraction nor a finite normal projective parametrization applies in general characteristic zero. No original-solution count increment.
