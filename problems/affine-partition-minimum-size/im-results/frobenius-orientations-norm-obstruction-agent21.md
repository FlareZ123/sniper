# Both cubic Frobenius orientations, and a general norm-hypersurface obstruction

Agent 21, 2026-12-07. **Author-level analytic theorems plus exact finite census, independent review and external priority pending.** Companion to [forward construction](cubic-trace-hyperplane-agent21.md), frozen blob b99d1eb31dbc74e1399a52e9b9f235d938e79684. That paper classifies only its literal exponent s−1; the present paper closes both coprime Frobenius exponents in degree three and proves a general obstruction. Q7 of Bamberg–Filmus–Ihringer–Kurz remains numerically open; no new counted original.

## 1. Statements

Put E=GF(s), F=GF(q), q=s^h, h≥2, tau=Tr_(F/E). Let 1≤j<h and gcd(j,h)=1. Call an E-linear A:F→F admissible for orientation j if

    tau(a^(s^j−1) A(a)) != 0 for every a in F* .                    (1)

The forward construction (j=1) has the following full extension: for any admissible A and any such j, AG(3,q) has a tight irreducible partition into q² lines, including a parallel class of q(q−1)/s lines. In particular

    L_q <= (q−1)(q−(q−1)/s).                                      (2)

For h=3, orientation j=1 exists exactly at s=3,4,5,7,8,9,11,17,32. Orientation j=2 exists exactly at s=2,3,4,5,7,8,9,11,13,17,23. Thus the union for the two possible coprime exponents is

    s = 2,3,4,5,7,8,9,11,13,17,23,32.

This adds two strict improvements to the five in the forward paper:

| q | marked lines | unmarked m | improved upper L_q | previous A13 upper |
|---:|---:|---:|---:|---:|
| 2197 | 371124 | 4455685 | 57897540/13 | 4796064 |
| 12167 | 6435814 | 141600075 | 3256534050/23 | 147743904 |

The all-even bounds of A13 are at least as strong; in base 2 the reverse monomial A(a)=a^(2^(h−1)) works whenever h is odd, giving equality with A13's existing one-direction bound (not a new even bound).

**General obstruction.** For every h≥4 and every nonzero j mod h (even without the coprimality assumption), any admissible E-linear A has an absolutely irreducible degree-(h+1) norm hypersurface. Consequently no such A exists for fixed h and all sufficiently large s, for example whenever

    s > max( 2h(h+1)^2, 16 h^2(h−1)^2, 20(h+1)^(13/3) ).

The previous Chevalley–Warning obstruction h>s pertains to j=1 only; more generally h>s^j is an immediate sufficient obstruction. The new norm obstruction uses both orientations and grows polynomially in h, independent of s^j.

**Template rigidity.** For s≥3 and gcd(j,h)=1, even allowing arbitrary slope and intercept functions A,D:F→F with common trace-hyperplane offsets, if all regular slices are filled by full horizontal lines, the construction is equivalent by affine shears to an E-linear A with constant intercept. Thus nonlinear slopes and intercepts do not evade these exclusions in this specific geometry. No exclusion is asserted for arbitrary partitions, other projection maps, nonuniform offset sets, or unrestricted Q7.

## 2. Geometry and rigidity

The forward proof works verbatim with a^s replaced by B(a)=a^(s^j). Indeed the ratio of two nonzero elements in a kernel of T_t=B+t id is fixed by s^j-Frobenius, hence belongs to E* by gcd(j,h)=1. There are (q−1)/(s−1) singular t, one-dimensional E-kernels there, and q/s images. For offsets u in H=ker tau include transverse lines

    (t, B(a)+ta, t A(a)+u), t in F.

At singular t, equality of x for a,b implies t=−(a−b)^(s^j−1), and the trace labels in the z-fiber are pairwise distinct by (1). Complete the singular slices by vertical lines. At regular t, the unique a over x gives E-linear label tau(t A(T_t^(-1)x))=tau(c_t x); complete by q−q/s lines z=c_t x+b with b outside H. The counts, tightness, and exclusion of every tiled proper plane are exactly as in the pinned forward proof §2. Use [A13 gluing](all-field-limit-agent13.md) blob 7693b924bab7e84dbb9dc741585bfe78bd08992e for (2).

To prove the rigidity statement, allow A and D arbitrary in the transverse formula z=t A(a)+D(a)+u. In a regular slice the occupied z-set over x is a single trace coset. A full line disjoint from the transverse lines cannot be vertical, since every vertical fiber has q/s occupied points. A partition of the remaining slice into lines consists of q−q/s disjoint full lines; they must be parallel in the affine plane, so have one slope c_t and a fixed set S_t of intercepts. For every x their occupied z-set is c_t x+S_t, the complement of the occupied trace coset. Thus tau(t A(a)+D(a))−tau(c_t T_t(a)) is constant in a. In particular tau(t A(a)+D(a)) is E-affine in a at every regular t.

There are q−(q−1)/(s−1)>q/s regular t when s≥3. No proper affine E-subspace of F has that many points. Therefore the differences t−t_0 of regular parameters span F over E. Subtraction of the affine trace labels at t and t_0 shows tau((t−t_0)A(a)) E-affine in a. Nondegeneracy of the field trace pairing and a spanning set of t−t_0 imply A is E-affine; the label at t_0 now implies tau(D(a)) E-affine. Since B is an invertible E-linear map, write tau(D(a))=tau(c B(a))+d for some c∈F, d∈E. Shear z by −c x; then the trace of the intercept D(a)−c B(a) is constant. Translate by a fixed element of trace d and absorb the residual H-valued intercept into u. Finally subtract the constant term of A by a shear in t. We recover exactly the E-linear template. All operations are affine bijections of AG(3,q) or reindexings of offsets, so preserve the partition and marked class.

For s=2, h odd, j=h−1, choose A=B. Raising a^(2*2^(h−1)−1)=a^(2^h−1)=1 for all nonzero a, its relative trace equals h mod 2=1. This gives q(q−1)/2 anchors, matching the prior all-even construction. It also explains the h=3,s=2 reverse witness; forward h>s exclusion cannot be transferred to j>1.

## 3. Complete cubic classification of the reverse orientation

Write A(a)=c0 a+c1 a^(s²)+c2 a^s (note the ordering). For c1=0, substitute a=1/b and multiply the trace by the nonzero Norm(b)=b b^s b^(s²); the expression reduces to

    tau(c0 b b^s+c2 b²).

This is a homogeneous quadratic in three E-coordinates, so Chevalley–Warning provides a nonzero root. If c1!=0 the norm-scaled expression is a quartic with the same form as in the forward proof §3, but reverse the cyclic order of the three conjugate coordinates. Its three coordinate vertices are smooth, permuted transitively by Frobenius. The unique component through such a vertex has orbit length 1 or 3; if length 3, its degree is 1 and the residual line is E-defined. Hence an absolutely irreducible E-defined component exists. Its normalization has genus at most 3. Hasse–Weil gives an E-rational point for s≥37, contradicting (1). This supplies the infinite negative part for both orientations.

The remaining 18 prime powers s<37 are settled by exact normalized enumeration. As before A_b(a)=b^(s²−1) A(ba) preserves admissibility and replaces c0 by c0 b^(s²), c1 by c1 b^(2s²−1), c2 by c2 b^(s²+s−1). If c0!=0, normalize to 1; if c0=0 and c2!=0 normalize c2 to 1, using gcd(s²+s−1,s³−1)=1. If both zero, test every nonzero c1. Every test is on one representative of each E-projective point, since scaling by lambda∈E* multiplies the value by lambda. The three trace coefficient terms are

    tau(c0 a^(s²)+c1 a^(2s²−1)+c2 a^(s²+s−1)).

For c0=1 its contribution is tau(a), by Frobenius invariance. The C++ checker is the forward checker with the second trace exponent and direct-witness verification adjusted. All positive witnesses are separately checked on all nonzero F elements; all negative cases check q²+2q−1 normalized candidates. The bitset sieve excludes exactly a zero trace coordinate; every survivor passes the remaining constraints. See the forward proof §4 for the full checker completeness argument.

| s | Ecode | Fcode | result | reverse-ordered (c0,c1,c2) if YES |
|---:|---:|---:|:---:|:---|
| 2 | 0 | 3 | YES | (0,1,0) |
| 3 | 0 | 7 | YES | (1,10,7) |
| 4 | 3 | 2 | YES | (1,7,52) |
| 5 | 0 | 6 | YES | (1,3,2) |
| 7 | 0 | 2 | YES | (1,9,108) |
| 8 | 3 | 10 | YES | (1,3,4) |
| 9 | 1 | 12 | YES | (1,96,16) |
| 11 | 0 | 15 | YES | (1,1,0) |
| 13 | 0 | 2 | YES | (1,829,1374) |
| 16 | 3 | 2 | NO | |
| 17 | 0 | 20 | YES | (1,6,14) |
| 19 | 0 | 2 | NO | |
| 23 | 0 | 26 | YES | (1,22,12) |
| 25 | 2 | 6 | NO | |
| 27 | 7 | 63 | NO | |
| 29 | 0 | 33 | NO | |
| 31 | 0 | 3 | NO | |
| 32 | 5 | 33 | NO | |

Reproduction: [C++](../certificates/affine_cubic_trace_inverse21.cpp) blob 000ebd8e5094223849b316f041cfb13da866c670; compile c++ -O3 -std=c++17 and run with no arguments, or one s. [Exact stdout](../certificates/affine_cubic_trace_inverse21.log) blob 1ccec1bc0bf5f173822e3454cd688d0255cbadd8. Locally GNU C++14 -O3 -march=native -Wall -Wextra, 9.43 seconds, identical stdout on rerun. Encoding as in forward proof.

[Lean certificate](../certificates/AffineCubicTraceInverse21.lean) blob 0ae8dc589771fc6b7b00427c4796222bd2170316, Lean 4.36.0-rc2, ordinary decide, four declarations no axiom dependencies (7.61s). It uses the independent norm-scaled quartic value Tr(a^s (a^(s²))² A(a)), whose nonzero condition equals (1) on nonzero vectors. Frobenius is evaluated E-linearly from the power of the polynomial-basis generator; Tr(1)=3, Tr(T)=−f2, Tr(T²)=f2²−2f1 for the monic cubic T³+f2 T²+f1 T+f0 (Newton identities, valid in every characteristic). This checks root-free moduli and all projective representatives for s=13,23 plus exact rational slopes in §1. It is not a Lean formalization of the geometric or algebraic-geometry proof.

## 4. All extension degrees h≥4: absolute component theorem

We prove a structural result independent of the finite field size. Any E-linear A has a unique linearized representation A(a)=sum_(r=0)^(h−1) c_r a^(s^r), by injectivity of the coefficient map (degree <s^h) and equality of E-dimensions h². If c_r=0 for all r!=0 then the trace in (1) is E-linear in a and has a nonzero kernel since h≥2. Assume at least one off-diagonal c_r is nonzero.

Define the homogeneous norm-scaled polynomial Q of degree h+1 on the h E-coordinates of a:

    Q(a) = Norm(a) tau(a^(s^j) A(a)/a).

For a≠0 the scalar norm is nonzero. Over the algebraic closure, use independent conjugate linear coordinates X_i (i mod h), coming from the h embeddings of the separable F/E extension. With A_i=sum_r c_r^(s^i) X_(i+r), the polynomial becomes

    Q(X) = sum_i X_(i+j) A_i prod_(l!=i) X_l.                       (3)

Here exponents on the coefficients are actual field powers; the X_i are independent linear coordinates. The E-Frobenius cycles the coordinate hyperplanes and acts on absolute components; its h-th power fixes each coordinate hyperplane and its F-defined linear forms. Put R={r!=0:c_r!=0}, and L_i=A_i restricted to X_i=0. Thus

    Q restricted to X_i=0 = X_(i+j) L_i prod_(l!=i) X_l.           (4)

Every L_i is a nonzero linear form with coordinate support i+R. The RHS is nonzero, so Q has degree exactly h+1, no coordinate factor, and every geometric irreducible factor P has a nonzero homogeneous restriction of unchanged degree to each coordinate hyperplane. Each such restriction splits into F-defined linear forms, all listed in (4).

**Lemma 1 (field of factors).** For h≥5 every absolute irreducible factor of Q is defined over F up to scalar. For h=4 either this holds or Q has an E-defined linear factor.

Proof. First a degree-one factor P has at least two nonzero coefficients (no coordinate factor). For any pair of indices u,v with nonzero coefficients, select i distinct from u,v. The restricted linear form P on X_i=0 divides (4); it is therefore proportional to an F-defined form. The ratio of the two coefficients is in F. As this holds for every pair, P is F-defined.

Now let P have degree d≥2, and suppose its orbit under the h-th power of E-Frobenius has length e≥2. Each orbit member has the same restricted factors, including multiplicities, on every X_i=0, because those linear forms are all F-defined. Consequently every linear divisor of P restricted to X_i=0 occurs in (4) with multiplicity at least e times its multiplicity in that restriction.

If |R|≥2, then L_i is noncoordinate and occurs once, while among coordinate factors only X_(i+j) occurs twice. Thus e*d≤2, contradicting d≥2. If R={j}, only X_(i+j) is repeated, of multiplicity 3, so e*d≤3, also impossible. If R={r}, r!=j, there are precisely two repeated coordinates X_(i+j), X_(i+r), each of multiplicity 2. Thus e*d≤4, forcing e=d=2 and

    P restricted to X_i=0 ∝ X_(i+j) X_(i+r) for every i.

Fix one i and its two-element set S={i+j,i+r}. The displayed monomial occurs in P with nonzero coefficient. For every k outside S it survives restriction to X_k=0, so {k+j,k+r}=S. But at most two k can have that two-element set, since k+j must be one of its two members. For h≥5 there are h−2≥3 such k, contradiction. For h=4 the exceptional case requires two distinct conjugate quadratic factors, total degree 4 in Q of degree 5. There is then exactly one residual linear factor, invariant under E-Frobenius because it is the only degree-one factor, hence E-defined. This proves Lemma 1. Invariance up to scalar descends by normalizing a nonzero coefficient to 1 in the relevant ground-field coordinates.

**Lemma 2 (monomial restrictions).** If P is an absolute irreducible factor of Q whose restriction to every coordinate hyperplane is a single monomial, then deg P≥ceil(h/2).

Proof. P is not a monomial because it has no coordinate factor. Take two distinct monomials with nonzero coefficients. Their combined variable support must contain all h variables; otherwise both monomials survive restriction to a missing coordinate hyperplane and cannot cancel, since distinct surviving monomials remain distinct. Each support has size at most deg P. Hence 2 deg P≥h.

**Theorem.** Q has an absolutely irreducible E-defined factor.

Proof. Suppose otherwise. Lemma 1 eliminates the exceptional quartic-degree extension case, so all absolute factors are F-defined. Thus every E-Frobenius orbit of them has length ell>1 dividing h. Multiplicities are constant on orbits. A factor P as in Lemma 2 cannot occur: if h is odd, ell≥3 and its orbit contributes at least 3 ceil(h/2)>h+1 degrees; if h is even, ell≥2 and the contribution is at least h. The only possible total contribution at most h+1 is ell=2, deg P=h/2, multiplicity one, contributing h (since increasing the degree or length exceeds h+1). The degree-one residual factor is E-defined, contradiction.

If |R|=1, every restriction in (4) is a monomial. Every absolute factor then has monomial restrictions on every coordinate hyperplane, impossible by the preceding paragraph. If |R|≥2, L_i is noncoordinate and occurs in (4) exactly once. There is exactly one absolute factor P_i of Q whose restriction to X_i=0 contains L_i; it has multiplicity one in Q. The E-Frobenius cycles the indices, so all P_i form a single orbit. Any factor outside this orbit has only monomial restrictions, already ruled out. Therefore Q consists exactly of that orbit of factors, each with multiplicity one. If its orbit length is ell and their common degree d, then ell*d=h+1. But ell divides h, forcing ell=1, contradiction. This proves the theorem.

**Corollary 1 (rigidity).** If (1) holds, Q is itself absolutely irreducible. Indeed an absolutely irreducible E-defined factor of degree d<h is homogeneous in h E-coordinates, hence Chevalley–Warning forces a nonzero E-zero. If d=h, the quotient is an E-defined linear factor and also has nonzero E-zeros. Only d=h+1 can survive. The same conclusion holds for admissible h=3 from §3 and the forward quartic proof. This strengthens the mere existence of a component and requires no large-field assumption.

**Corollary 2 (uniform large-field obstruction).** Apply Lang–Weil to Q=0 in affine h-space in the E-coordinate model. It has dimension h−1 and degree d=h+1. For an explicit estimate use Cafure–Matera, *Improved explicit estimates on the number of solutions of equations over a finite field*, Finite Fields Appl. 12 (2006), 155–185, [arXiv:math/0405302](https://arxiv.org/abs/math/0405302), as stated in Theorem 3.2 of [Minimal codewords in Norm-Trace codes](https://doi.org/10.1007/s00010-023-00985-8): for an absolutely irreducible affine variety of dimension n and degree d, if s>2(n+1)d² then

    |N−s^n| <= (d−1)(d−2) s^(n−1/2) + 5 d^(13/3) s^(n−1).

Under the bound in §1, each error term is <s^(h−1)/4, so N>s^(h−1)/2>1. A nonzero E-zero of Q violates (1). This is an explicit uniform exclusion for every h≥4 and 1≤j<h (whether or not coprime). The h=3 bound s≥37 from smooth plane normalization is far sharper than this general estimate.

The proof is analytic, not a fully formalized algebraic-geometry theorem. It is a new bounded template obstruction, not an unrestricted partition minimum. Independent reviews should check especially the field-of-factors restriction argument, orbit multiplicities, and applicability of the explicit point bound. No claim of exhaustive external priority is made.

## 5. Scope and next directions

The seven improved odd prime-cube slopes are now at p=3,5,7,11,13,17,23, strictly relative to the prior trace-map upper bound. There is no lower-bound assertion at these orders. The exact cubic template classification covers both coprime Frobenius exponents and, for s≥3, all arbitrary slope/intercept functions within the specified common-offset and full-horizontal-completion geometry. The general h theorem gives an effective obstruction but does not classify the finitely many remaining s for a fixed h. To improve the actual Q7 infimum beyond this construction, change the projection map B, use nonuniform fiber offsets, or tackle the higher-rank lower bounds. No counted original increment.
