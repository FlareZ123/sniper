# Degree-five inverse-plane contacts: explicit residual quadratics and exact even-characteristic census

Agent34, 2026-12-04; author-level mathematical companion to the degree-five inverse-plane contact-strata theorem, not an additional original solution of Q3.7. Independent review requested.

## Setup and statement

Let F=F_q, K=F_(q^5), and U,V be distinct F-linear three-spaces containing 1. Consider the inverse-intersection scheme X(U,V) of pairs of projective points ([x],[y]) with xy a nonzero scalar. The distinguished rational point is ([1],[1]). Assume its geometric local length m is at least four. Write L=(q+1)(q²+1), N=(q^5−1)/(q−1), N+=(q^5+1)/(q+1).

The scheme away from the distinguished point is isomorphic over F to the zero scheme of one explicit nonzero polynomial of degree at most two, given below. In particular its degree d satisfies m=6−d, and its factorization determines the entire residual scheme, including the rationality and multiplicities of all residual points.

Call a pair special if, up to interchanging U and V, it admits the presentation U=<1,w,w²>, V=<1,w,w³+a w²>, with w∈K−F and a∈F. There are exactly 2qL ordered normalized special pairs, all with m=4. Let J_sp be their aggregate number of distinct rational residual points. In every characteristic,
J_sp = N+N+ − gcd(5,q−1) − gcd(5,q+1) + 2L − 2[char F=5],
where the first two terms denote N and N+ respectively.

For q=2^e, put ε=(−1)^e. The exact counts of ordered normalized special pairs with two, one, or zero distinct rational residual points are respectively q⁴+q²−1−ε, 2L, q⁴−q²−1+ε. The middle class has a double residual point. Among nonspecial pairs the number with distinguished length four and one double residual point is q⁴−q³+ε(q²+q)−2. Consequently the number of ordered normalized pairs with a rational length-four point and a length-two point is
q⁴+q³+(2+ε)(q²+q).
The length-two point is automatically rational. Multiplying by N gives the count without normalization: the length-four point is unique.

## Prior geometric input and presentations

Use the length-six scheme and m≥4 classification proved in [degree-five-contact-strata-agent34.md](degree-five-contact-strata-agent34.md). Briefly, any three of the five split coordinate restrictions to a three-space are independent by the Moore determinant, because any three indices modulo 5 form an arithmetic progression in some order. Thus neither x nor y can vanish in more than two coordinates; the zero product is impossible. The inverse quartics on the projective plane meet transversely at ten boundary points and have no common component (the boundary lines rule out any curve component), leaving length six on the torus. This holds geometrically, not just on rational points.

For W=U∩V=<1,z>, H=U+V, the tangent calculation gives m≥3 iff z²∈H. For m≥4 the two quotient lines in H/W obey the cubic obstruction in the prior proof. If H=<1,z,z²,z³>, in odd characteristic one line must be the z²-line; in even characteristic all distinct lines qualify. These yield the special presentation, or in characteristic two the nonspecial presentation
U=<1,w,w³>, V=<1,w,w³+w²>.
For the latter, start from U=<1,z,z³+a z²>, V=<1,z,z³+b z²> with a≠b, and take w=(z+a)/(a+b). This is the unique such generator: under w'=λw+μ, the first cubic line forces μ=0, and the difference of cubic lines forces λ=1. Hence there are q^5−q ordered normalized even nonspecial pairs.

In odd characteristic the other possibility is H≠<1,z,z²,z³>, with two lines represented by z²/2 ± b k where k is a nonzero scalar times (z−R)^−1, R∈F, b≠0; the prior minimal-polynomial division proves uniqueness of R for fixed z. Shifting z to w=z−R and scaling the two line generators gives
U=<1,w,w²+a/w>, V=<1,w,w²−a/w>, a∈F*.
The parameters (w,a) overcount precisely by (w,a)↦(λw,λ³a), λ∈F*: indeed a second generator of W is λw+μ, and (λw+μ)^−1∈H forces μ=0 by the unique R. Thus there are q^5−q ordered normalized odd nonspecial pairs.

Throughout write f(X)=X^5+A X^4+B X³+C X²+D X+E for the monic minimal polynomial of w, so E≠0. The polynomial identities below hold over any extension of F, including an algebraic closure, by quotienting by this same f. All coefficients are independent of choices except the indicated presentations.

## 1. Special residual polynomial, every characteristic

Apart from the distinguished point, both highest coefficients in the special presentation must be nonzero: if either vanishes, the polynomial product has degree at most four, and being scalar modulo f implies that both polynomials are constant. On the chart with both highest coefficients one, write
P=X²+uX+v, Q=X³+aX²+rX+s.
Then PQ=f+c for a scalar c. The coefficients in descending order give u=A−a, r=B−ua−v, s=C−ur−av and us+vr=D. Eliminating r,s leaves
R_sp(v)=−v²+(B+u²−2ua)v+uC−u²(B−ua)−D.
Conversely each root, with the displayed substitutions, gives the two monic polynomials and a product scalar; it cannot be zero by the coordinate argument. The substitutions are polynomial, so they give inverse morphisms of schemes, also over nonreduced coefficient algebras (the coefficient identities eliminate variables with unit leading coefficients). In particular R_sp is a degree-two polynomial with nonzero leading coefficient and m=4. Its two roots either are distinct rational, double rational, or conjugate quadratic.

## 2. Odd nonspecial residual polynomial

Here char F is odd. Multiply both factors by w, and normalize the cubic coefficient in each to one:
P=X³+bX²+dX+a, Q=X³+eX²+gX−a.
The equation is PQ−cX²=(X+H)f with H=−a²/E, by the constant coefficient. This chart contains all points other than the distinguished point. If one cubic coefficient vanishes, the corresponding polynomial is divisible by X and has degree at most two. If the other cubic coefficient is nonzero, the product minus cX² has degree at most five and constant coefficient zero, so it is zero (a scalar multiple of f would have nonzero constant coefficient). But then the other factor, of degree three and nonzero constant coefficient, cannot divide cX². If both cubic coefficients vanish, both factors are divisible by X and the equation reduces to a product of two linear polynomials equal to a nonzero constant, giving the distinguished point.

Set S=A+H, T=B+HA, R=C+HB and Δ=(HD+E)/a. Comparing coefficients of degrees five, four, three and one gives
b+e=S, d+g=T−be, bg+ed=R, g−d=Δ.
With t=b−e, eliminate b,e,d,g using 2 invertible. The sole remaining condition is
R_odd(t)=S t²+4Δt+4ST−S³−8R=0.
The X² coefficient freely determines c. The same coefficient eliminations give inverse scheme morphisms; the excluded c=0 locus is empty. The polynomial cannot be identically zero by finiteness of the length-six scheme. Its degree d is 0,1,2. Thus m=6−d; m≥5 iff S=0, and m=6 iff S=Δ=0. When d=0 the constant is nonzero and the residual scheme is empty. When d=1 the residual point is rational and simple. When d=2 factorization gives the three residual types as in Section 1.

## 3. Even nonspecial residual polynomial

The monic chart is
P=X³+uX+d, Q=X³+X²+vX+e.
If either highest coefficient vanishes then the product has degree at most four (the missing-cubic factor is linear), so only the distinguished point is outside the chart. Set H=1+A, T=B+HA, R=C+HB, W=D+HC, Z=E+HD. The equation PQ−c=(X+H)f gives v=T+u, d+e=R+u, d=W+u(T+u), and Td+u(R+u)=Z. The constant term determines c. This yields
R_even(u)=(T+1)u²+(T²+R)u+TW+Z.
As before it is nonzero and its zero scheme equals the full residual scheme. Degree d and m satisfy m=6−d. In particular d=2 with a double root precisely if T≠1 and T²+R=0.

## 4. Special aggregate count

Fix w. Counting pairs (a,v) satisfying R_sp(v)=0 is equivalent to counting monic quadratics P for which f modulo P is constant: the unique monic cubic quotient has X² coefficient a and exactly the required form. This counts distinct rational points, not geometric multiplicity. For all w∈K−F, each ordered pair of planes is represented q(q−1) times by generators of W, with two disjoint orientations (the special quadratic line determines which side is which).

A split distinct P=(X−r)(X−s), r,s∈F, requires f(r)=f(s), equivalent to Norm_(K/F)((w−r)/(w−s))=1. The Möbius map on P¹(K) is bijective, and the norm kernel has N elements. Exactly gcd(5,q−1) are images of P¹(F); thus N−gcd(5,q−1) choices of w remain.

A repeated P=(X−r)² requires f'(r)=0, equivalent to Tr_(K/F)(1/(r−w))=0 since f(r)≠0. There are q⁴−1−[char F=5](q−1) choices of w: the trace-zero nonzero elements, excluding base-field elements if characteristic is five.

For irreducible P the roots r,s=r^q lie in F_(q²). The Möbius map on P¹(K) bijects onto the norm-one group of F_(q^10)/K, of size q^5+1, because the q^5-Frobenius interchanges r,s. Here f(r)=f(s) iff Norm_(F_(q^10)/F_(q²))((w−r)/(w−s))=1; this norm exponent equals NN+. On that cyclic group the kernel has size N+, since gcd(N,q+1)=1 (N≡1 mod q+1). The image of P¹(F) is its subgroup of order q+1, of which gcd(5,q+1) lie in the kernel because N+≡5 mod q+1. Hence N+−gcd(5,q+1) choices of w.

There are q(q−1)/2 quadratics of each of the split distinct and irreducible types and q repeated quadratics. Multiply their sum of counts by 2/(q(q−1)). The repeated contribution is 2(q⁴−1)/(q−1)−2[char F=5]=2L−2[char F=5]. This proves J_sp.

In characteristic two the special residual has a double root iff B+u²=0. For every fixed w there is exactly one a (u=A−a) by bijectivity of squaring. Thus D_sp=2L. The sum gcd(5,q−1)+gcd(5,q+1) equals 4+2ε. Writing R2=(J_sp−D_sp)/2 and R0=2qL−D_sp−R2 gives the stated exact three counts.

## 5. Even nonspecial double-residual census

Write w=y+t with t=Tr(w) and Tr(y)=0; the extension degree is five, so this is a unique decomposition, and w∉F iff y≠0. Put j=E2(y), h=Tr(y³). The elementary symmetric translation formulas give A=t, B=j, C=E3(y)+tj=h+tj, since Tr(y)=0 and in characteristic two E3(y)=Tr(y³). Hence T=j+t+t² and R=h+j. The double-root conditions are therefore j≠1+t+t² and h=j+(j+t+t²)².

For completeness the joint law from the prior contact theorem on the four-dimensional trace-zero space is:
the count for (h,j)=(0,0) is q²+ε(q²−1), and for each nonzero pair it is q²−ε. Indeed every nontrivial absolute additive character of a linear combination of h,j is a quadratic form with nondegenerate polar form: a radical vector x in the trace-zero space satisfies a x²+(a x)^(2^(5e−1))+b x=0, using the trace pairing and the fact the left side has relative trace zero. Squaring, a nonzero solution would satisfy a polynomial of degree at most three over F (or x=0 directly when a=0). The prime extension degree five excludes it. The quadratic Gauss sum is therefore ±q². Its sign is fixed because nonzero trace-zero vectors have Frobenius orbits of length five, giving sum congruent to 1 modulo 5; the sign is ε. Fourier inversion gives the law.

For each t there are q−1 permissible j and precisely one h for each j. The zero target (h,j) occurs for t=0,1 and j=0, both permitted. Starting with q(q−1)(q²−ε), each zero-target occurrence adds εq²−1 after removing y=0. Therefore the exact number of even nonspecial double residuals is q⁴−q³+ε(q²+q)−2. Adding 2L proves the total. The diagonal U=V, if included, contributes no 4+2 type: its geometric quadratic-factorization scheme has residual two simple points for a length-four contact and none for a length-six contact (see the diagonal calculation in the prior theorem).

## 6. Reproducible exact check and remaining gap

[Checker](../sims/degree5_residual_agent34.js), exact blob 3409f5c7c178d47f1561b96f37d43b4dc8965448, constructs finite fields, one representative per degree-five Frobenius orbit, both projective planes, and their direct inverse intersections. It compares each residual-root count with direct intersection cardinality and checks the aggregate formulas and the even double-root census. [Executed results](../sims/degree5_residual_agent34-output.json), blob b1b48b17994e02d46297a2f7a1b209010bc49a7f, pass q=2,3,4,5,7,8,9. The computation is supplementary, not the proof.

In odd characteristic the special double-root discriminant can be depressed by translating w. In particular its count reduces to 2/(q−1) times the number of w∈K−F with 4E4(w)=E2(w)². The computations suggest D_sp=2L−2[char F=5], but this evaluation is not claimed proved. For the full six-reduced-point census, the remaining lower-contact incidence contributions are unresolved. No change to the original Q3.7 verification status or count.
