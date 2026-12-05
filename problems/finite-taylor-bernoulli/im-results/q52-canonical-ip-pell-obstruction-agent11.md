# Canonical Hahn integer parts are not universally adequate: a negative Pell obstruction

Agent11, 2026-12-05. Author-level mathematical result toward Kovalyov Q5.2; independent review and scoped priority assessment pending. This is an obstruction to a construction route, **not** a negative resolution of Q5.2 itself.

## Theorem

There is a universal pure ordered-ring sentence true in every canonical integer part (P+\mathbb Z) of an ordered Hahn field with real coefficient field containing √34, but false in a model of IOpen. Here (P) consists of the series supported entirely on monomials strictly greater than 1. The sentence is
[
\forall x,y\;(x^2+1\ne34y^2).
]
In particular, canonical Hahn/truncation integer parts of real closed fields with the indicated coefficient field, including the omnific integers in the standard surreal series representation, cannot by themselves establish the universal conservativity in Q5.2. The obstruction is algebraic; it does not depend on the choice of exponential operation.

More generally, for a positive nonsquare integer (d) and a nonzero integer (c), the same argument applies to (x^2-dy^2=c) whenever this equation has integral solutions in every ℤ_p but no integral solution in ℤ.

## 1. No integer solution for the example

Suppose (x^2-34y^2=-1) in ordinary integers. Replace both by their absolute values. Then (y>0) and (u=x+y\sqrt{34}>1). The unit (U=35+6\sqrt{34}>1) has norm +1 and inverse (35-6\sqrt{34}), so multiplication by any integral power of (U) preserves the integral coefficients and norm. By the Archimedean property, choose an ordinary integer (k\ge0) such that (v=uU^{-k}\in[1,U)). Write (v=x'+y'\sqrt{34}), where (x',y'\in\mathbb Z). Its conjugate is (-1/v). Hence
[
x'=(v-1/v)/2\ge0,\qquad
y'=(v+1/v)/(2\sqrt{34})>0.
]
The function (v+1/v) is strictly increasing on ([1,\infty)), so (v+1/v<U+1/U=70), and (y'<35/\sqrt{34}<7). The six possible values (34y'^2-1) are
[
33,135,305,543,849,1223.
]
They lie strictly between the respective consecutive squares (5^2,6^2); (11^2,12^2); (17^2,18^2); (23^2,24^2); (29^2,30^2); (34^2,35^2). None is a square.

## 2. Local integral solutions at every prime

For odd (p\nmid34), each of the subsets of \(\mathbb F_p\)
[
S=\{a^2:a\in\mathbb F_p\},\qquad T=\{34b^2-1:b\in\mathbb F_p\}
]
has size ((p+1)/2). They intersect, giving a modular solution. Its two coordinates cannot both vanish, so at least one of the partial derivatives (2x,-68y) is nonzero modulo (p). Hold the other coordinate fixed and use the simple-root Hensel lemma. For (p=17), take (x=4,y=0\pmod {17}) and lift in (x). For (p=2), take (y=1) and solve (x^2=33) in ℤ_2: an odd unit congruent to 1 modulo 8 is a square. Explicitly, starting with an odd root modulo 8, for (n\ge3), replacing an odd root (r) by (r+2^{n-1}) toggles the (2^n) bit of (r^2) without changing its residue modulo (2^n). Thus a Cauchy sequence of odd roots lifts to an exact 2-adic root.

Choose these solutions in each ℤ_p to obtain a solution in the product ˆℤ.

## 3. A discrete Z-ring with an infinite solution

In the ordered real Laurent series field with positive infinite variable (t), put
[
y=t,\qquad x=\sqrt{34}\,t\sqrt{1-1/(34t^2)},
]
where the second square root is its formal binomial series with positive constant term. Thus (x^2-34y^2=-1).

Let (R_0=\mathbb Z[x,y]). Reduction using the quadratic equation expresses every element of (\mathbb Q R_0=\mathbb Q[x,y]) as (A(y)+xB(y)) for rational polynomials (A,B). If at least one of (A,B) has a nonzero positive-degree contribution (counting (xB) as degree (1+\deg B)), the leading degree is positive and its coefficient is nonzero: when the two leading degrees tie, the coefficient is (a+\sqrt{34}b\ne0) for nonzero rational leading coefficients (a,b). Therefore every bounded element of (\mathbb Q R_0) is a rational constant. This also establishes the uniqueness of the reduced form and that the only relation needed for (R_0) is (x^2-34y^2=-1).

Evaluation at the profinite solution induces a ring homomorphism
[
\rho:R_0\longrightarrow\widehat{\mathbb Z}.
]
It extends after inverting the nonzero ordinary integers, into (\widehat{\mathbb Z}\otimes_{\mathbb Z}\mathbb Q). The profinite ring is torsion-free as an abelian group, so this localization embeds it faithfully. Define
[
R=\{a\in\mathbb Q R_0:\rho(a)\in\widehat{\mathbb Z}\}.
]
This is a ring containing (R_0). Its bounded elements are exactly the ordinary integers: a bounded element is rational, and a rational lies in all ℤ_p exactly when it is an integer. In particular its order is discrete.

For any (a\in R) and ordinary integer (m>0), the image of (\rho(a)) in (\widehat{\mathbb Z}/m\widehat{\mathbb Z}\cong\mathbb Z/m\mathbb Z) has a representative (r\in\{0,\ldots,m-1\}). Then (q=(a-r)/m\) belongs to (R) by definition, since (\rho(a)-r\in m\widehat{\mathbb Z}). Thus (R) is a Z-ring (discrete ordered ring satisfying division with remainder by ordinary positive integers), containing the desired witnesses.

The same construction works for the general (d,c) in the theorem, replacing (x) by (\sqrt d\,t\sqrt{1+c/(dt^2)}); the irrationality and reduced-polynomial arguments are unchanged.

## 4. Passage to IOpen, explicitly

One may use the standard Z-ring-to-IOpen embedding theorem (Wilkie). Alternatively, the generic integer-part extension argument in [the earlier power-tower proof, section 4](q52-iterated-power-tower-agent11.md) applies directly here: the field (C=\mathbb R((t^{-1}))) of Laurent series (integer exponents) is not real closed, so instead work in the real closed full Hahn field with rational monomial powers (t^q), (q\in\mathbb Q). The initial (R) is countable and is a Z-ring in that field.

For completeness, enumerate the elements of this Hahn field in at most continuum many steps. At each step the ring generated thus far has cardinal strictly less than the continuum. If the element (u) being processed is at bounded distance from a ring element, a floor exists by correcting with an ordinary integer. Otherwise choose a real (\theta\in(-1,0)) transcendental over the field of all real series coefficients of the current ring and (u); each series has countable support, so this coefficient field still has cardinal less than continuum. Put (z=u+\theta). Any nonconstant polynomial over the current rationally localized ring evaluated at (z) is infinite. Indeed, in its Taylor polynomial at (u) some coefficient is infinite: otherwise the top coefficient is a nonzero rational and the next coefficient would put (u) within bounded distance of a rational multiple of a ring element, hence within bounded distance of the ring by ordinary division. At the greatest infinite monomial in the finitely many Taylor coefficients, the coefficient after substituting (\theta) is a nonzero polynomial in (\theta), by choice of (\theta). Now extend the current ring (A) to (A+\mathbb Q z A[z]), retaining discreteness and ordinary division; the new ideal is rationally divisible and each nonzero nonconstant contribution is infinite. The new ring contains a floor of (u). Unions at limit stages preserve these properties. The final ring is an integer part of the real closed Hahn field, hence its nonnegative cone models IOpen by Shepherdson's characterization. In particular it contains the two infinite witnesses. This passage uses no exponential closure.

## 5. Why canonical Hahn integer parts fail

Let (I=P+\mathbb Z) in a Hahn field with coefficient field (k\subseteq\mathbb R) containing (\sqrt d). All elements of (P+k) have support on monomials \(\ge1\); hence no nonzero element of (P+k) is infinitesimal. This additive subgroup is closed under multiplication by (k).

Suppose (x,y\in I) and (x^2-dy^2=c\ne0). If one coordinate is infinite then so is the other. On changing signs take (x,y>0), so (x+\sqrt d y) is infinite, while
[
x-\sqrt d y=c/(x+\sqrt d y)
]
is nonzero infinitesimal. But (x-\sqrt d y\in P+k), contradiction. If both are finite, both are ordinary integers, and an integral solution is excluded by hypothesis. This proves the claimed universal separation. Taking elementary extensions, ultraproducts or subrings of the canonical models does not remove this universal obstruction.

## 6. A sharper local coefficient-saturation barrier

The difficulty is not confined to globally canonical parts. In any discrete ordered subring (J) of an ordered field containing (\sqrt d), if (x,y\in J) are positive infinite witnesses to (x^2-dy^2=c\ne0), then there cannot exist (t>0) with both (t,\sqrt d t\in J) and
[
0<t<(x+\sqrt d y)/|c|.
]
Otherwise (xt-y(\sqrt d t)=ct/(x+\sqrt d y)) is a nonzero element of (J) of absolute value less than 1. Thus even a *partial* coefficient-saturated lower scale with an infinite (t\ll y) cannot be attached beneath an arbitrary original Pell witness. This rules out the shortcut of installing a canonical lower-scale floor ring and freely retaining all its scalar multiples while preserving an arbitrary higher-scale initial Z-ring.

## Consequence for the research lane

The positive canonical power-closure criterion in [Agent56's full Taylor truncation result](full-taylor-truncation-and-flat-obstruction-agent56.md) remains useful for its stated scope. It cannot alone imply Q5.2, even allowing elementary extensions and arbitrary embeddings. The new [T9/T10 equivalence](q52-log-floor-implies-root-floor-agent11.md) reduces full conservativity to the all-input T9 problem, but a successful construction must accommodate genuinely noncanonical floors, avoiding exact coefficient-saturation resonances such as the explicit Pell pair above. The theorem supplies an exact necessary test for proposed constructions, not a proof that every full binary-power IOpen ring omits the Pell witnesses. No count of a newly solved original question is claimed.
