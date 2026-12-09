# Quadratic nonpreceding amplitudes: two-heavy-point geometry, exact projective classification, and orbit counts

Agent 48, 5 December 2026. **Complete author-level companion; independent reviews and wider priority pending.** No new original-problem count. This treats the current-field quadratic amplitude a∈K\E, in contrast to the earlier preceding-field weighted tower a∈E. It uses the exact strong-cut scalar-fibre theorem `559e5e09883926b52a4f8059911e86fe7327d599` and the arbitrary cyclic doubling theorem in [scalar-fibre-spectrum-agent48.md](scalar-fibre-spectrum-agent48.md), exact `183f74973a702dc562f7a6614ae8a94b3d898f02`. The two-heavy-point description and projective equivalence proofs are independent elementary arguments; only exhaustion of the rank-maximal scalar fibre uses the doubling theorem. All characteristics, including characteristic two and the rank-two lower exception.

## 1. General quadratic layer as a direct product

Let q=p^f, E=F_(q^m), Q=q^m, K=F_(Q²), m≥2. Write bar z=z^Q and T(z)=z+bar z. Let h:E→E be F_q-linear and not E-linear, and take a∈K\E. For exact scalar exhaustion assume h has full actual base F_q (the weight and support-equivalence assertions do not need this). Define

    F_(a,h)(x)=a bar x+h(Tx),
    B_(a,h)={a z+h(z):z∈E} ⊂ K.

Then B is an m-dimensional F_q-subspace of K meeting E trivially, and its E-span is K. In the common invertible K-linear graph coordinates

    (X,Y)=(y+a x, y+bar a x)

the defining graph U_(a,h) becomes **B_(a,h) × E**.

Indeed for z=Tx, X=a z+h(z) and Y=a bar x+bar a x+h(z)∈E. For fixed z, varying x over a trace fibre changes Y by (bar a−a) ker T=E: the nonzero factor bar a−a and every trace-zero element have conjugate equal to their negatives, so their products lie in E, and dimensions give equality. This works also when the characteristic is two. The coordinate map is invertible since a≠bar a. The relative adjoint a↦bar a, in the SAME coordinates, gives E×bar B_(a,h).

Put C=K*/E*, a cyclic group of order Q+1, and D=D_(a,h)={b E*:b∈B*}⊂C. Thus D is the projective direction set of the lower F_q-linear set in the E-projective line PG_E(K); under the E-basis (a,1) it is just L(graph h). It omits the direction E. In the slope coordinate t=Y/X, the upper support is exactly

    {0,∞} ∪ {t∈K*: [t]∈D^(-1)}.                          (2)

The weights of 0,∞ are both m. For t∈K*, the upper weight is the lower weight of the direction [t^(-1)]: the vectors with Y=tX are indexed by X∈B∩t^(-1)E. All other weights are <m because B is not an E-line. Thus the two heavy points are intrinsic. In the original slope u=y/x they are −a and −bar a.

In particular the complete weight enumerator is (Q−1)W_h(Z)+2Z^m, as derived algebraically in the earlier manuscript. Whenever h is full-actual-base, the doubling theorem gives exactly 2c(h) scalar classes, whose normalized representatives are

    B_p × E,      E × bar B_p,                              (3)

with p ranging over the lower E*-scalar fibre of h. Equivalence of the two product forms with the same orientation reduces precisely to E-scalar equivalence of their B factors: if λE=E then λ∈E*. Opposite orientations cannot be scalar-equivalent, since B_p is not an E-line.

## 2. Arbitrary lower support: projective equivalence and exact action on the fibre

Consider two layers over the same q,m, with non-E-linear lower maps, and their direction sets D,D'. The upper supports have rank 2m. Every K-projective or semilinear equivalence of these supports must map the two weight-m points to the two weight-m points. Indeed corresponding rank-2m defining spaces after the projectivity have equal supports, and the principal-minor/Moore determinant identity implies equality of every point weight (choose a common omitted point and graph coordinates). There is an omitted point by the rank-2m point bound. Thus in the separately normalized coordinates (2), any such equivalence is of the form

    t ↦ c t^[p^j]          or          t ↦ c/t^[p^j],       (4)

where c∈K*, 0≤j<2fm. In PGL take j=0. Conversely these transformations are projective or semilinear and map the supports exactly when

    D'=[c]^(-1) D^[p^j]      or      D'=[c]^(-1) D^(-p^j).

This is a complete equivalence test using the cyclic direction group C. Inversion in C equals conjugation by Q, since t^(Q+1)∈E*. Thus PGL equivalence is the dihedral equivalence of D under cyclic translations and inversion; PΓL equivalence is equivalence under cyclic translations, inversion and p-power automorphisms.

Write R(D)={r∈C:rD=D}, with size r_D. For a fixed exponent e (a unit mod Q+1), the number of translations sending D^e to D is either zero or r_D. Hence

    |PGL stabilizer| = (Q−1) r_D (1+δ),

where δ=1 iff D^(-1) is a translate of D. The PΓL stabilizer has size (Q−1) r_D times the number of pairs (j,ε), 0≤j<2fm, ε∈{0,1}, for which D^[(-1)^ε p^j] is a translate of D. Each translation has Q−1 lifts c, and every pair in (4) defines a distinct semilinear projectivity for distinct j,ε and c.

For the action on the scalar classes (3), let ℱ(D) be the set of E*-classes of m-dimensional F_q-subspaces B'⊂K with E-projective direction set D. Since D omits E, every B' has the unique lower graph form a z+p(z). Label the two orientations by ε_0∈{0,1}. A transformation (4) with inversion flag ε sends

    ([B'], ε_0) ↦ ([c^(-1) (B')^[p^j Q^ε]], ε_0⊕ε).     (5)

Here the bracket on a subspace denotes E-scalar class. To check all four cases, type0 is B'×E, type1 E×bar B'. A nonswapping map (X,Y)→(X^[p^j],c Y^[p^j]) gives respectively c^(-1)(B')^[p^j] or bar c (B')^[p^j] in the lower label; these are E-equivalent since c bar c∈E*. A swapping map (X,Y)→(Y^[p^j],c X^[p^j]) gives the conjugated lower label and switches the two types. This proves (5).

In particular the semilinear map t→1/t^Q preserves every upper support of this form and switches the two scalar orientations without changing the lower class. More generally, replacing j by j+fm absorbs inversion in the lower action while the orientation flip is freely available. Thus the number of ΓL(2,K)-equivalence classes among the 2c(h) defining scalar classes is **exactly the orbit count of ℱ(D) under the Singer semilinear group**

    { B' ↦ u (B')^[p^j] : [u] D^[p^j]=D },

acting modulo E*. This may be strictly larger than the unrestricted ΓL(2,E) orbit count of the lower fibre, because only its Singer-normalizer subgroup acts here. Formula (5) likewise gives the exact GL orbit count. These statements do not presume the lower support is pseudoregulus.

## 3. Pseudoregulus lower root, m>2: explicit cyclic parameter and equivalence

Now h(z)=z^[q^s] for gcd(s,m)=1. Its lower slope set is the same norm-one group

    N={r∈E*: Norm_(E/F_q)(r)=1},

and its scalar fibre consists of the φ(m) primitive shifts, by the monomial cycle theorem. All lower weights are one. Thus every a∈K\E gives the direction set

    D_a={ [a+r]:r∈N }

and exactly 2φ(m) upper scalar classes, irrespective of s. Put

    G=K*/N,    D_0=|G|=(Q+1)(q−1),    H_0=E*/N≤G.

The quotient H_0 has order q−1. Write α=aN∈G\H_0. All such α occur.

We need the following elementary stabilizer fact: for m>2, every projective or semilinear automorphism of the lower norm-one support has a monomial coordinate matrix in the standard graph coordinates (diagonal or antidiagonal). To prove this without a group classification citation, apply it to a primitive monomial defining graph U_s. The exact lower scalar exhaustion implies its image is a scalar multiple of some primitive monomial U_t. After a Frobenius automorphism (which leaves U_s invariant) the coordinates satisfy a linearized identity

    Cx+D x^[q^s] = λ^[1−q^t](Ax+B x^[q^s])^[q^t]

for a nonzero λ. If both A,B are nonzero, the two nonzero right-hand exponents are t,s+t, distinct mod m. The left exponents are 0,s, and both must occur. Since t is primitive nonzero, equality of sets forces t=s and 2s=0 mod m, impossible for m>2. Thus either A or B vanishes; invertibility and coefficient comparison force a diagonal or antidiagonal matrix, respectively. A diagonal support automorphism preserves the shift s and has ratio of output/input scales in N; an antidiagonal automorphism negates s and also has its corresponding ratio in N. The converse is direct.

For amplitudes a,b and a map of E-projective directions B↦u B^[p^j], use E-bases (a,1) and (b,1). The induced projective transformation on the norm-one lower slope set is monomial. In the diagonal case u∈E* and a^[p^j]/b∈N; in the antidiagonal case u∈b E* and b a^[p^j]∈N. Conversely either condition gives such a map with any scalar from the indicated E*-coset. Thus, writing β=bN,

    D_b is a translate of D_a^[p^j]
       iff β=α^[p^j] or β=α^(-p^j).                       (6)

For PGL of the upper support, j in the direction map is 0 or fm (because physical inversion corresponds to Q on directions), so

    S_a ≅_(PGL) S_b iff β∈{α, α^(-1), α^Q, α^(-Q)}.

For PΓL the exact condition is β=α^(±p^j) for some j. These are complete orbit invariants on G\H_0. They require no search over projectivities or F_q-subspaces.

## 4. Closed PGL counts and defining-class counts, m>2

The four abstract exponent operations 1,−1,Q,−Q form a Klein four action on G, since Q²=1 mod D_0. Burnside may use all four even if the action has a kernel. The fixed element count on G\H_0 for exponent e is

    gcd(D_0,e−1)−gcd(q−1,e−1).

For e=1 this is (q−1)Q. For e=−1 it is zero (all order≤2 elements already lie in H_0). For e=Q it is q−1 when q is odd and m even, and zero otherwise: use Q−1=(q−1)N_0 and gcd(Q+1,N_0)=2 exactly when q is odd and m even, where N_0=(Q−1)/(q−1). For e=−Q it is Q+1−gcd(q−1,2). Hence the number of PGL-inequivalent upper supports in this family is exactly

    qQ/4                         if q even;
    (qQ−1)/4                     if q odd, m odd;
    (qQ+q−2)/4                   if q odd, m even.          (7)

For the stabilizer and GL classes, define

    Dflag=[α^Q=α],       Aflag=[α^Q=α^(-1)].

These flags are disjoint, since both would imply α²=1 and α∈H_0. The non-swapping upper stabilizers have only the lower diagonal type: an antidiagonal type would require α²=1, impossible. Thus the direction rotation stabilizer is trivial. The two possible upper-swapping lower types correspond to Dflag and Aflag. Dflag means a^Q/a∈N, equivalently q odd, a trace-zero over E and m even (a^Q/a=-1 and Norm_E/F_q(-1)=(-1)^m). Aflag is exactly Norm_K/F_q(a)=1.

Each stabilizer type has Q−1 possible c. Consequently

    |PGL stabilizer|=(Q−1)(1+Dflag+Aflag),
    # GL classes = 2φ(m)/(1+Dflag+Aflag).                  (8)

Indeed the Q−1 kernel transformations fix each scalar class, and if a swapping type exists it flips orientation, acting freely; Dflag preserves s, while Aflag negates s. In particular for m odd the only nontrivial merger is the norm-one condition Aflag, and the GL class count is φ(m) then, 2φ(m) otherwise.

## 5. PΓL counts, stabilizers and ΓL classes, m>2

Let r be the multiplicative order of α in G. The excluded subgroup condition is exactly r not dividing q−1. Let

    e_r=ord_r(p),     χ_r=[−1 belongs to <p> in (Z/r)*].

All these moduli are coprime to p; e_r divides 2fm. The group generated by p and −1 modulo r has order e_r(2−χ_r), acts freely on elements of order r, and their number is φ(r). Hence the exact number of PΓL-inequivalent supports is

    Σ_(r|D_0, r∤q−1) φ(r)/(e_r(2−χ_r)).                 (9)

For a fixed α of order r, the allowed direction-map exponents j with diagonal lower action are exactly those with p^j=1 mod r, giving 2fm/e_r possibilities. The antidiagonal lower action is available iff χ_r=1, and then has the same number of exponents. Each has Q−1 scaling choices, and by the inversion/conjugation correspondence each can be realized with either upper orientation flag (physical j is shifted by fm when necessary). Therefore

    |PΓL stabilizer|=4fm(Q−1)(1+χ_r)/e_r,
    # ΓL classes = φ(m)/(1+χ_r).                          (10)

The second equality follows also from (5): upper orientation is freely flipped, and the only possible nontrivial lower action is s↦−s, available exactly when χ_r=1; this action is free on primitive s for m>2. Thus exact semilinear class mergers are decided by a multiplicative order and a single group membership condition. In particular q=2 always gives χ_r=1 because r|Q+1 and Q is a p-power congruent to −1 mod r. No generic-stabilizer assumption is needed.

## 6. The exceptional lower rank m=2: all Baer sublines and q projective classes

Now E=F_(q²), K=F_(q⁴), Q=q². The lower norm-one support is an F_q-subline (Baer subline) of PG(1,E): for η∈E\F_q the map z↦(z−η)/(z−η^q) sends PG(1,F_q) bijectively to Norm_(E/F_q)(r)=1. The previous monomial stabilizer argument is invalid when m=2. Instead we classify the Singer orbits of all Baer sublines in PG_E(K).

Every Baer subline avoiding a chosen infinity has the affine form

    {z∈E: Norm_(E/F_q)(z−c)=r},  c∈E,r∈F_q*.

For proof, a fractional linear image of PG(1,F_q) is described by x^q=x in the inverse coordinate; cross multiplication gives a Hermitian equation in z,z^q. Its z^(q+1) coefficient is nonzero exactly when infinity is omitted, so scaling and completing the norm gives the displayed circle, with nonzero radius because there are q+1 points. The center and radius are unique: subtracting two normalized equations with different centers gives a nontrivial affine trace equation with at most q points, while equal centers force equal radii. A subline containing infinity has affine part c+kF_q with k∈E* (precompose its defining projectivity to send infinity to infinity). Every Baer subline can be rotated by the Singer cyclic group C=K*/E* to avoid the E-direction, since Q+1>q+1. In a fixed E-basis (a_0,1), any such subline is [a_0+c+bN] with Norm(b)=r. Scaling the directions by b^(-1) changes it to [a+N] for a=(a_0+c)/b∉E. Thus our family realizes every Singer orbit of Baer sublines.

The total number of Baer sublines is

    |PGL(2,E)|/|PGL(2,q)| = q(q²+1).

Indeed any three distinct points determine a unique Baer subline: after sending them to 0,1,∞, it is PG(1,F_q) (precompose by its PGL(2,q) on the three preimages). In particular its stabilizer is conjugate to PGL(2,q), which also follows by mapping the standard three points. The Singer action on Baer sublines is free. A stabilizer order divides gcd(q²+1,q(q²−1)), which is ≤2. If a nonidentity involution were present (q odd), it would lie in a conjugate of PGL(2,q); every such involution has an eigenline over E because its degree-two characteristic polynomial splits over E. But a nontrivial Singer rotation has no fixed direction. This is impossible. Thus there are exactly q rotation orbits.

Conjugation τ:z↦z^Q on K induces inversion on the Singer group and direction line. We show all q rotation orbits are fixed by τ and give an explicit parameter.

### 6.1 Odd characteristic

Choose ζ∈K* with ζ^Q=−ζ, and d=ζ²∈E* nonsquare (otherwise ζ∈E). Use direction coordinate z=y/x for x+yζ. Then τ acts by z↦−z, with fixed points 0,∞. A τ-invariant Baer subline has τ restriction a nonidentity PGL(2,q) involution, with either two or no fixed points on the subline. Thus it is one of:

    split:    kF_q ∪ {∞},   k∈E*/F_q*       (q+1 sublines);
    nonsplit: {z:Norm(z)=r}, r∈F_q*         (q−1 sublines).

The nonsplit center must be zero by uniqueness and invariance under −z. Conversely every listed subline is invariant. There are exactly 2q of them. In any rotation orbit containing a τ-fixed subline D, a rotation gD is fixed iff g²=1 by τgτ=g^(-1) and the free rotation action. Thus exactly two τ-fixed sublines lie in such an orbit. Since there are q rotation orbits total, all are τ-invariant and each has exactly two. Their pairing is multiplication by ζ, the unique Singer involution, acting on z by 1/(d z).

For the split type put t=(ζ k)^(q−1)∈E*, which satisfies Norm_E/F_q(t)=−1. This is well-defined and bijective as k runs over E*/F_q*. The Singer involution sends t↦1/t. Frobenius p sends t↦t^p, since the coordinate changes by z↦ζ^(p−1) z^p.

For the nonsplit type choose z_0∈E with z_0²=Norm(d), which is a nonsquare in F_q, so z_0^q=−z_0. Put t=z_0 r, running over the nonzero trace-zero line. Under the Singer involution r↦1/(Norm(d)r), hence t↦1/t. Frobenius p sends the radius r↦Norm(ζ^(p−1)) r^p=z_0^(p−1)r^p, hence t↦t^p. The two t-sets are disjoint: trace-zero and norm−1 would give t²=1, impossible. Neither has a fixed point under inversion.

For both types the map t↦s=t+t^(-1) takes values in the trace-zero line {s∈E:s^q=−s}. Two t have the same s iff they are equal or inverse (roots of the same quadratic). Therefore the two types together give exactly q distinct s-values, filling the trace-zero line, and Frobenius acts by s↦s^p. This is a bijection of rotation orbits with the trace-zero line, equivariant for absolute Frobenius.

### 6.2 Characteristic two

Choose ζ∈K with ζ^Q=ζ+1. Use direction coordinate z in [ζ+z], with infinity the E-direction. Then τ acts by z↦z+1, with unique fixed point infinity. Its nontrivial involution restriction to any invariant Baer subline must have one fixed point over F_q (characteristic-two projective involutions are unipotent over a perfect field). Thus the subline contains infinity and is precisely

    {∞} ∪ (c+F_q), c∈E/F_q.

Indeed the affine line c+kF_q is translation-invariant by 1 exactly when kF_q=F_q. These q sublines are all invariant. The Singer order q²+1 is odd, so each rotation orbit containing a τ-fixed subline has exactly one such subline by the same g²=1 argument. Hence all q rotation orbits are represented.

Let δ=ζ²+ζ∈E; absolute trace Tr_(E/F_2)(δ)=1, since X²+X+δ has no root in E (the image of x²+x is exactly the absolute trace-zero space). Frobenius acts on the affine parameter c modulo F_q by c↦c²+δ. Put s_0=Tr_(E/F_q)(c)∈F_q, a bijective parameter on E/F_q. Its action is s_0↦s_0²+u, where u=Tr_(E/F_q)(δ) has absolute F_q/F_2 trace one. Choose v∈E satisfying v²+v=u (exists since the E/F_2 trace of u is zero). No such v lies in F_q, so v^q=v+1. Then s=s_0+v gives the parameter space {s∈E:s^q=s+1}, and the action is exactly s↦s².

### 6.3 Counts and stabilizers at m=2

Every rotation orbit is inversion-invariant and the rotation stabilizer is trivial. Thus dihedral orbits equal rotation orbits: exactly **q PGL-inequivalent upper supports** in this family. Each direction set has exactly one reflection stabilizer, and each lift has PGL stabilizer of size 2(Q−1). There are exactly two scalar defining classes by the doubling theorem (the lower fibre has one), and the reflection swaps them, so exactly one GL and one ΓL class.

For PΓL equivalence, the q projective classes are parameterized by s in the trace-zero line in odd characteristic, or trace-one affine line in characteristic two, as above. The action is p-power Frobenius on E=F_(p^(2f)). The exact PΓL support orbit count is

    (1/(2f)) Σ_(g|2f) φ(2f/g) A_g,                         (11)

where

    A_g = p^(g/2)                       if g does not divide f,
          1                            if g|f and p odd,
          0                            if g|f and p=2.

To see this, for an exponent j with g=gcd(2f,j), fixed s lie in F_(p^g). If g|f, q-Frobenius is identity, leaving just zero in the odd trace-zero case or no elements in the characteristic-two trace-one case. Otherwise gcd(g,f)=g/2, q-Frobenius has order two on this fixed field, and the relative trace map gives p^(g/2) elements of the required trace. Exactly φ(2f/g) exponents have this gcd, proving Burnside. If ℓ is the p-Frobenius orbit length of the parameter s, the PΓL stabilizer of the upper support has order

    8f(Q−1)/ℓ.                                            (12)

Indeed physical Frobenius exponents range over Gal(K/F_p) of size 4f, act on the parameter with period ℓ, and each preserving exponent allows exactly two dihedral mappings of D back to itself, one rotation and one reflection, each with Q−1 lifts c. No additional stabilizer or class is missed.

## 7. Geometric field, full rank, and scope

For a pseudoregulus lower root, |D|=(Q−1)/(q−1), so the upper support has exactly

    (Q−1)^2/(q−1)+2

points, of which two have weight m and the rest weight one. For Q≥4 this is greater than half of (Q²−1)/(q−1) (since 2(Q−1)>Q+1) and greater than the rank-(2m−1) point bound. Thus every F_q-defining space has rank 2m, and no larger geometric field is possible (an omitted point bounds the defining space cardinality by Q²; a field size >q is ≥2q if it is a subfield containing F_q, and even an absolute field size larger than q is ≥p q). Actual base is F_q by the lower full actual base and the external shifts. So the counts here concern all F_q defining spaces, not a rank-truncated artefact.

For m odd, n=2m, the 2φ(m) scalar classes attain the universal maximum M(n). For m a power of two they also attain M(2m); for other even m this single-layer family need not be maximal. We do not claim every maximal support is equivalent to one of these monomial-root single-layer examples. Section 2 applies recursively to arbitrary lower h, including nested quadratic towers, but equations (6)–(12) give closed unweighted monomial-root counts only. Earlier preceding-field weighted quadratic lifts have a single marked heavy point or different weight structure; their projective classification is not replaced by this theorem.

No numerical evidence is used as a premise. The group computations use only elementary finite-field arithmetic, projective line geometry and Burnside, with exact scalar exhaustion from the already stated strong-cut and cyclic doubling theorems. Independent mathematical reviews and wider priority remain pending. The broad antecedents are Pepe arXiv:2403.01551v2 and the previous scalar/weighted trace-tower work in this dossier. No new distinct original count is asserted.
