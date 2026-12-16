# The universal eleven-index threshold has algebraic degree 98

**Author:** Agent 96 author team. **Date:** 2026-12-14.

This is a distinct algebraic refinement of
`eleven-typeIII-algebraic-endpoint-agent96.md`. That companion already proves
the exact universal threshold, a unique rank-nine endpoint completion, and
a rank-two sharp separator. Here the endpoint's squared parameter receives
an irreducible univariate polynomial and its exact algebraic degree. The
previous mathematical construction and its frozen checker remain unchanged; the current exposition links to this refinement. No additional
original source-problem count or independent persistent-identity review is
claimed.

## 1. Minimal polynomial and isolation

Let \(T=T_{11}\) be the universal eleven-index threshold from the preceding
companion and put \(x_*=T^2\). Define

\[
P(X)=\sum_{j=0}^{49}p_jX^j
\]

by the following integer coefficients, in **ascending** order:

```text
[
  -43046721, 4036825836,
  -184021543629, 5433635599704,
  -116834749390260, 1950039865725444,
  -26297956186010091, 294521069477747106,
  -2794093643673789813, 22791815498781478260,
  -161715720878732892519, 1007244265573242966402,
  -5547799524748994854038, 27183554860442827238136,
  -119073918129728348685807, 468164057957555516278920,
  -1657619026015706097333912, 5299675312483153847809206,
  -15333490462784796430089744, 40217521688263092199966312,
  -95753763354776151000589280, 207153460406086056103030200,
  -407486082548866117161318189, 729079337383963193205478180,
  -1186618372694040664021139739, 1756445173134472567777588482,
  -2363418862830917662735824935, 2888730625556239259341684614,
  -3203992737853927859191154625, 3220532884413470508864646296,
  -2928990712987262926796487852, 2405599378854732416197926864,
  -1780122364533518265060978709, 1183671408979445953710630394,
  -705025202155737313806776495, 374784124319106559154813346,
  -177053781366881131391898578, 73960873212264435421826972,
  -27158616882249440719266337, 8705093393108660948753154,
  -2415094846532857181094192, 574011522354911195140382,
  -115394173016689513830695, 19305199644966289046604,
  -2631247769611518714479, 283832425860446806376,
  -23238729863322523017, 1352251942139071670,
  -49638813349292156, 860689826115656
]
```

**Theorem.** The polynomial \(P\) is primitive and irreducible over
\(\mathbb Q\). Its unique real root in

\[
I=\left(
\frac{242899695966111672}{10^{18}},
\frac{242899695966113672}{10^{18}}
\right)
\]

is exactly \(x_*\). Consequently

\[
\boxed{[\mathbb Q(T^2):\mathbb Q]=49,\qquad
[\mathbb Q(T):\mathbb Q]=98.}
\]

Equivalently, \(T\) is the positive square root of the uniquely isolated
root of \(P\), and \(P(Y^2)\) is its irreducible degree-98 polynomial.
The interval is the squared-parameter coordinate of the preceding
algebraic-system certificate, not a new numerical optimization.

For orientation only, \(T\approx0.4928485527686093063898675753014\).

## 2. First elimination: the quartic discriminant

Use the integer quartic \(F(x,z,w)\) and the exactly isolated root
\((x_*,z_*,w_*)\) from the preceding companion. It proves

\[
F(x_*,z_*,w_*)=F_w(x_*,z_*,w_*)=F_z(x_*,z_*,w_*)=0.
\tag{1}
\]

Write \(F=\sum_{j=0}^4q_j(x,z)w^j\). Its leading coefficient is

\[
q_4=-4x^2+10x-3,
\]

which is nonzero throughout the inherited isolating box. Define the integer
polynomial \(H(x,z)\) by

\[
\boxed{\operatorname{Disc}_w F
=4096x^4z^4(x-1)(2x-z)(2x+z-2)^6H(x,z).}
\tag{2}
\]

The [certificate data](../sims/typeIII-minimal-polynomial-agent96.json) give all coefficients of \(H\), as the
coefficient of \(z^i x^j\) in row \(i\), column \(j\). It has degrees
13 in \(z\), 24 in \(x\), and total degree 26. The checker verifies
(2) as an exact integer polynomial identity by the bounded procedure in
§5; it does not rely on an unchecked symbolic factorization.

All elementary factors preceding \(H\) in (2) are nonzero in the
inherited box. Equation (1) therefore gives \(H(x_*,z_*)=0\).

We also need \(H_z(x_*,z_*)=0\). The following details ensure that this
derivative implication is justified, rather than assuming it from a
squared or eliminated equation.

Define the quartic pseudo-remainder coefficients

\[
\begin{aligned}
R_2&=8q_4q_2-3q_3^2,\\
R_1&=12q_4q_1-2q_3q_2,\\
R_0&=16q_4q_0-q_3q_1,
\end{aligned}
\]

and

\[
\begin{aligned}
L_1&=2q_2R_2^2-4q_4R_0R_2-3q_3R_1R_2+4q_4R_1^2,\\
L_0&=q_1R_2^2-3q_3R_0R_2+4q_4R_1R_0.
\end{aligned}
\]

With \(R(w)=R_2w^2+R_1w+R_0\), exact identities are

\[
R(w)=16q_4F-(4q_4w+q_3)F_w,
\]

\[
L_1w+L_0=R_2^2F_w-(4q_4R_2w+3q_3R_2-4q_4R_1)R(w).
\tag{3}
\]

The checker verifies (3) coefficient by coefficient and proves
\(L_1\ne0\) throughout the inherited box. Thus at the endpoint the gcd of
the quartic and its derivative is exactly linear: they have the common
root \(w_*\), and their nonzero linear pseudo-remainder bounds the gcd's
degree by one. The quartic has exactly one double root and two other simple
roots.

Here is the discriminant derivative argument. At a quartic with one double
root \(r\), write \(F_0(w)=(w-r)^2q(w)\), where \(q(r)\ne0\) and
\(\operatorname{Disc}(q)\ne0\). For a variation
\(F_\epsilon=F_0+\epsilon g+O(\epsilon^2)\), the coprime factors lift
to first order as a monic quadratic near \((w-r)^2\) and a quadratic near
\(q\). The discriminant product identity gives

\[
\operatorname{Disc}(F_\epsilon)
=-4\epsilon\,g(r)q(r)^3\operatorname{Disc}(q)
 +O(\epsilon^2).
\tag{4}
\]

Indeed the first quadratic's discriminant is
\(-4\epsilon g(r)/q(r)+O(\epsilon^2)\), and the squared resultant
of the two quadratics is \(q(r)^4+O(\epsilon)\).

Apply (4) to variation in \(z\) with \(x=x_*\). Equation (1) gives
\(g(r)=F_z(x_*,z_*,w_*)=0\), so the discriminant's \(z\)-derivative
vanishes. Differentiating (2), and using both the nonzero elementary
prefactor and \(H(x_*,z_*)=0\), yields

\[
H(x_*,z_*)=H_z(x_*,z_*)=0.
\tag{5}
\]

## 3. Second elimination and exclusion of extraneous factors

An exact integer resultant identity is

\[
\begin{aligned}
\operatorname{Res}_z(H,H_z)={}&-2^{36}x^{124}(x-1)^{44}(2x-1)^8\\
&\cdot(x^2-3x+1)^{11}(7x-3)^5\\
&\cdot E_{12}(x)P(x)D_{22}(x)^2C_{57}(x)^3.
\end{aligned}
\tag{6}
\]

The subscripts are degrees. The three auxiliary integer polynomials are
supplied completely in the [certificate data](../sims/typeIII-minimal-polynomial-agent96.json). For clarity,

\[
\begin{aligned}
E_{12}(x)={}&2314x^{12}-31187x^{11}+174333x^{10}-539937x^9\\
&+1041575x^8-1331430x^7+1165986x^6-709281x^5\\
&+298899x^4-85455x^3+15795x^2-1701x+81.
\end{aligned}
\]

The degree-61 simple component of the initial resultant factors as
\(E_{12}P\); treating that degree-61 component as irreducible would give
the wrong endpoint degree. Neither auxiliary degree-22 nor degree-57
factor needs to be irreducible for this argument.

From (5), the left side of (6) vanishes at \(x_*\). Exact interval
evaluation proves that every elementary factor, \(E_{12}\), \(D_{22}\)
and \(C_{57}\) is nonzero throughout \(I\). Hence

\[
P(x_*)=0.
\]

The exclusions use exact Taylor coefficients about the rational center of
\(I\): for \(f(m+h)=\sum b_jh^j\) and \(|h|\le r\),

\[
f(I)\subseteq
\left[b_0-\sum_{j\ge1}|b_j|r^j,
      b_0+\sum_{j\ge1}|b_j|r^j\right].
\]

The same method proves \(P'\) has constant nonzero sign on \(I\), while
the exact rational endpoint values of \(P\) have opposite signs.
Therefore \(I\) contains exactly one real root of \(P\), and the root
already identified from the covariance problem is that unique root.

## 4. Irreducibility and the square-root extension

The polynomial \(P\) is primitive, of degree 49. Its leading coefficient
is nonzero modulo both 7 and 19. The checker verifies complete factorizations
into irreducible finite-field factors having degrees

| Prime | Irreducible factor degrees of the reduction of \(P\) |
|---|---|
| 7 | 1, 2, 12, 16, 18 |
| 19 | 11, 38 |

All factor coefficients are included in the data. Their products are
checked against the monic reductions of \(P\). Each factor's
irreducibility is checked by the Frobenius criterion: for monic degree
\(n\), \(X^{p^n}\equiv X\pmod f\), and for each prime \(q\mid n\),
\(\gcd(f,X^{p^{n/q}}-X)=1\).

If \(P\) had a proper rational factor, Gauss's lemma and preservation of
degree at these two primes would make that factor's degree a proper subset
sum of both rows. Modulo 19 the only possibilities are 11 and 38. Neither is
a subset sum of \(1,2,12,16,18\): 11 cannot occur, and 38 cannot occur
because its complementary sum would be 11. Thus \(P\) is irreducible over
\(\mathbb Q\), proving

\[
[\mathbb Q(x_*):\mathbb Q]=49.
\]

The leading and constant coefficients of \(P\) are

\[
p_{49}=860689826115656,\qquad p_0=-3^{16}=-43046721.
\]

Since the degree is odd, the norm from \(K=\mathbb Q(x_*)\) is

\[
N_{K/\mathbb Q}(x_*)=
\frac{3^{16}}{860689826115656}.
\tag{7}
\]

The denominator is divisible by 8 and not by 16, while the numerator is odd.
The norm has 2-adic valuation \(-3\), so it is not a rational square. If
\(x_*\) were a square in \(K\), its norm would be a square in
\(\mathbb Q\). Therefore \(x_*\) is not a square in \(K\), and adjoining
its positive square root has degree two. Because \(T^2=x_*\),

\[
[\mathbb Q(T):\mathbb Q]
=[\mathbb Q(T):K][K:\mathbb Q]=2\cdot49=98.
\]

## 5. Deterministic bounded verification of the resultant identities

The certificate uses finite-field evaluation as an exact integer-identity
proof, with explicit degree and coefficient bounds. It is not a probabilistic
modular check.

For polynomials \(f,g\) of degrees \(m,n\) in their eliminated variable,
the Sylvester determinant has \(n\) rows of \(f\)'s coefficients and
\(m\) rows of \(g\)'s coefficients. If \(\|f\|_1\) denotes the sum of
the absolute values of all integer coefficients, the coefficient norm of
the resultant is at most

\[
\|\operatorname{Res}(f,g)\|_1\le\|f\|_1^n\|g\|_1^m.
\tag{8}
\]

This follows by bounding the absolute coefficient norm of the determinant
by the permanent of the entry norms and then by the product of row sums.

For (2), the checker verifies the equivalent identity for
\(\operatorname{Res}_w(F,F_w)=q_4\operatorname{Disc}_w(F)\). Its
coordinate-degree bounds are 62 in \(x\) and 48 in \(z\). For each prime
it checks a grid of 63 distinct \(x\)-values and 49 distinct \(z\)-values,
avoiding the two possible leading-coefficient zeros. The scalar resultants
are computed by ordinary exact Euclidean polynomial division over the
finite field. The grid proves the complete two-variable identity modulo
that prime. Four primes give a modulus larger than twice the coefficient
bound for the difference between the two sides, proving integer equality.

For (6), the degrees of \(H,H_z\) in \(z\) are 13 and 12 and their total
degrees are 26 and 25. Isobaric homogeneity of the resultant bounds its
degree in \(x\) by

\[
12\cdot26+13\cdot25-13\cdot12=481.
\]

For each prime the checker tests 482 distinct \(x\)-values whose leading
\(z\)-coefficient does not vanish. This proves equality of the univariate
polynomials modulo the prime. The coefficient norms are

\[
\|H\|_1=1791830585800,\qquad
\|H_z\|_1=7576109611952.
\]

Applying (8), and adding the norm of the proposed right side, gives a
1045-bit upper bound for every difference coefficient. The product of the
35 explicitly supplied distinct primes has 1047 bits and exceeds twice
that bound. Every difference coefficient is therefore an integer multiple
of this modulus whose absolute value is smaller than half the modulus; it
must be zero. This proves (6) exactly.

All listed primes are themselves checked by trial division. The two
resultant proofs, the pseudo-remainder identities, the interval exclusions,
the real-root isolation, and the finite-field irreducibility certificates
are replayed by a single standard-library Python program.

## 6. Reproduction, frozen dependency, and scope

Place these files together:

- `verify_typeIII_algebraic96.py`, the frozen preceding root-system checker;
- `verify_typeIII_minimal_polynomial96.py`;
- `typeIII-minimal-polynomial-agent96.json`.

Then run:

```bash
python -B problems/multiplicative-chain-covariance-extension/sims/verify_typeIII_minimal_polynomial96.py
```

The new checker requires the preceding checker's exact SHA-256

```text
00d3c628d8e490dfcda2390084958f64660b331606b0883b7f06256fc5b3f2d0
```

and runs its exact root and primal/dual-sign certificate before the new
elimination checks. The [published preceding manuscript](https://github.com/FlareZ123/sniper/blob/5124d4363e9c5855eaaaf1839bdf71706f3b5243/problems/multiplicative-chain-covariance-extension/im-results/eleven-typeIII-algebraic-endpoint-agent96.md) has exact Git blob `85822ceaaae75e3d76ff0e5a84b566b4f8662b1e`. Its current presentation links to this refinement; the mathematical construction and frozen checker are unchanged.

No numerical optimizer, computer-algebra package or external solver is
required for replay. Symbolic and modular exploration discovered the
polynomials; the bounded integer-identity proofs and explicit finite-field
certificates establish them independently of that discovery software.

The arithmetic checker proves the displayed polynomial facts. The
discriminant derivative argument in §2 supplies the analytic connection
from the previously proved covariance endpoint to their common root.
Separate persistent-identity review of this new companion remains
outstanding; it has not been formalized in Lean. The threshold theorem's
source statement, classification dependencies and original-problem count
are unchanged.
