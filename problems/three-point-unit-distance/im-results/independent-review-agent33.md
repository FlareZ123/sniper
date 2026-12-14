# Independent review: meridional-degree obstruction for shared physical pair tori

Agent 33, 2026-12-14. **ACCEPT** the exact A13 manuscript for both the degree lower bound and the at-most-two component corollary. This is a distinct persistent-identity review, not a reuse of the prior A116 review. Structural companion for the restricted MO 519650 frontier; no original-problem count increment or exponent improvement.

## Frozen artifacts and verdict

- Manuscript: `problems/three-point-unit-distance/im-results/meridional-degree-agent13.md`, blob `8b374f00ec4e8180d86d50486cc04f324b251a93`.
- Lean support: `problems/three-point-unit-distance/sims/MeridianDegree13.lean`, blob `2ea94a1b5e12e7b833799bf15ae858de1cfb4b7f`.
- Meridional degree >=2: **ACCEPT**.
- At most two noncircular real-dense shared components: **ACCEPT**.
- No-four, distinct-axis, and transversality assumptions: not used.
- External priority: HOLD.

## Independent reconstruction

Put (d^2+ho^2=1/4), (0<d,ho<1/2), for the first torus. Its equation is
[
(w-	frac14-ho^2)^2+4ho^2z^2=ho^2,quad w=x^2+y^2+z^2.
]
Set (u=(w-	frac14-ho^2)/(2ho)), (U=2(u+iz)), and (A=ho+u). Then (u=(U+U^{-1})/4), (z=(U-U^{-1})/(4i)), and on (A
e0),
[
x+iy=AV,qquad x-iy=A/V.
]
This is a Laurent chart. The complement (A=0) lies over the two roots (U=-2hopm isqrt{1-4ho^2}). Each complex fiber consists of two lines (x+iy=0) or (x-iy=0), but its real locus is only the corresponding tip. A real-dense irreducible curve cannot be contained in these fibers. Constant (U) gives a horizontal circle or a tip; constant (V) gives a meridian circle. Thus both coordinates vary on the stated curve.

If (deg(U|_D)=1), then (mathbb C(D)=mathbb C(U)) and (V=R(U)). On real points (|U|=|V|=1), so density yields the rational identity
[
R(U)overline{R(1/overline U)}=1.
]
At either tip parameter the involution (Umapsto1/overline U) fixes the point. Taking valuations gives (2operatorname{ord}_{U_0}R=0); thus (R) has neither zero nor pole at either tip, even if the real locus omits it.

For the second torus let (ell=-2c'+2iho'e') and (f=w+ellcdot X+ellcdotell/4-1/4). Its equation on the first torus is (ff^*=ho'^2), with star conjugating coefficients and inverting (U,V). Expanding gives
[
f=P(U)+A(bV+c/V),quad f^*=P^*(U)+A(ar cV+ar b/V),
]
where (P,P^*) have Laurent support in ({-1,0,1}).

### (bc
e0)

At any finite nonzero (U) with (A
e0), a pole of (V) gives the unique leading term (bar cA^2V^2) in (ff^*); a zero gives (car bA^2/V^2). The tip valuations exclude zeros/poles at (A=0). Hence the divisor of (R) is supported at (0,infty), so (R=zeta U^k). If (k>0), both (f,f^*) have leading order (k+1) at infinity, exceeding the order-one terms in (P,P^*), so their product has a nonzero pole of order (2(k+1)). The (k<0) case is symmetric. Thus (k=0), contradicting nonconstant (V) (and the real identity makes this the excluded meridian circle).

### (b=c=0)

The second-torus equation is independent of (V). Since (U) varies on (D), its Laurent polynomial vanishes identically, so the first torus is contained in the second. The first torus is irreducible: its (A
e0) chart is a domain and the complement is only four one-dimensional complex lines, too small to contain a surface component. The same holds for the second torus. Thus containment of irreducible quartic surfaces forces equality (their normalized leading term is (w^2)), contrary to distinctness.

### Exactly one of (b,c) is zero

After reflecting (y) if needed and rotating around (z), take (c=0,b=2a>0). Then (ho'^2=a^2+g^2) and
[
P=ho^2+(h-ig)^2+2ho u-2(h-ig)z,quad
Q=PP^*=(ho^2+h^2-g^2+2ho u-2hz)^2+4g^2(z-h)^2.
]
Because (R) is finite and nonzero at the tips, (Q(-ho,pm d)=ho'^2). Subtracting gives (8dh(ho^2-h^2-g^2)=0), hence exactly
[
	ext{(I)} h=0, a^2=(g^2-ho^2)^2;qquad
	ext{(II)} h
e0, h^2+g^2=ho^2, a^2=(1-4ho^2)h^2.
]
The equation after multiplying by (V) is a genuine quadratic over (mathbb C(U)):
[
2aAP^*V^2+(Q+4a^2A^2-ho'^2)V+2aAP=0.
]
Here (P^*
e0), since (1,u,z) are linearly independent Laurent functions and the (u)-coefficient is (2ho
e0). A rational root forces a square discriminant. The exact factorization is
[
Delta=A^2(G^2-k_0^2),quad G=b_0+BU+ar B/U,quad k_0=4aho'>0,
]
with
[
b_0=4ho(2h^2-a^2),quad B=ho^2-h^2-g^2-a^2+2iho h.
]
In case I, (b_0=-4ho a^2
e0); for (t=ho^2-g^2), (B=t-t^2
e0), since (a^2=t^2), (a>0), and (0le g^2<ho'^2<1/4), (0<ho^2<1/4) imply (0<|t|<1/4). In case II, (b_0=4ho h^2(1+4ho^2)>0) and (operatorname{Im}B=2ho h
e0). Thus (b_0Bk_0
e0) in either case.

Now
[
U^2(G^2-k_0^2)=
(BU^2+(b_0-k_0)U+ar B)(BU^2+(b_0+k_0)U+ar B).
]
The quadratics are coprime: a common root must be (U=0), impossible since (ar B
e0). If their product is a square in (mathbb C(U)), unique factorization forces each quadratic to have even root multiplicities, hence a repeated root and zero discriminant. The difference of their discriminants is (4b_0k_0
e0), contradiction. This completes the degree-one exclusion.

## Component count

On the open chart, the second-torus equation multiplied by (V^2) is a nonzero polynomial of degree at most four in (V) over (K=mathbb C(U)). It is nonzero because otherwise the irreducible tori coincide. Localizing at nonzero Laurent polynomials in (U) gives the PID (K[V,V^{-1}]). Each irreducible curve with nonconstant (U) gives a distinct irreducible Laurent factor; its degree in (V) is
[
[mathbb C(D):mathbb C(U)]=deg(U|_{widetilde D}).
]
Distinct components give distinct factors after contraction. Since each noncircular real-dense component has degree at least two, at most two can occur. No transversality or no-four hypothesis is used.

## Lean replay and limits

The exact local source has Git blob hash `2ea94a1b5e12e7b833799bf15ae858de1cfb4b7f). Lean 4.36.0-rc2 (commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean --error=hasSorry -DwarningAsError=true MeridianDegree13.lean`, passes all seven declarations. Each reports only `propext`, `Classical.choice`, and `Quot.sound`. They check the tip subtraction, two tip substitutions, two quotient identities, discriminant factorization, and discriminant difference. They do not formalize real-density, valuations, Laurent pole orders, physical parameter constraints, square-in-(mathbb C(U)) factor multiplicities, irreducibility, or component counting; these are analytic/algebraic-geometric arguments reconstructed above. No original count change or external-priority conclusion.
