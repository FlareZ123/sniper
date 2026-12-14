# Uniform Thue reduction for the odd binary-cubic residual

**Status:** new quantitative lemma for each residual binary-cubic factor, conditional on the symbolic-lifting hypotheses and polynomial coefficient-height bounds. This is a strong local improvement, but the global Awan Q1 exponent still requires checking every hypothesis in the high-\( V\) decomposition and closing the separate horizontal-mask loss for (n=5,6).

## 1. Residual factor supplied by the existing reduction

For odd (n), the centered symbolic-lifting argument in `im-results/centered-kernel-agent123.md` gives a cubic factor centered at its zero in the form
[
f(z)=F_3(z)+F_1(z),
]
where (F_3) is homogeneous cubic and (F_1) is homogeneous linear. In the remaining ear-curvature branch from `im-results/ear-curvature-agent50.md`, the factor depends on at most two real linear forms. Because (f) has rational coefficients, its essential linear space has a rational basis; in the rank-two case write
[
f(z)=G_3(L_1(z),L_2(z))+G_1(L_1(z),L_2(z)).
]
If (G_3) is reducible over (mathbb Q), it has a rational linear factor and belongs to the already separated rational-divisor branch. The residual case is (G_3) irreducible over (mathbb Q). If (G_1=0), the equation (G_3(x,y)=0) has only the zero rational pair, so that case is even easier. The nontrivial case is (G_1
e0).

## 2. Binary cubic-plus-linear lemma

Let (Finmathbb Z[X,Y]) be an irreducible homogeneous binary cubic and let (Linmathbb Z[X,Y]) be a nonzero linear form. After a unimodular change of variables, write
[
L(X,Y)=cY,qquad cinmathbb Zsetminus{0}.
]
Write the transformed cubic as
[
F(X,Y)=A X^3+Y,G(X,Y).
]
Irreducibility implies (A
e0): otherwise (Y) divides (F).

**Claim.** For every (arepsilon>0),
[
#{(x,y)inmathbb Z^2:F(x,y)+cy=0}
ll_{arepsilon} |Ac|^arepsilon,
]
with a constant depending only on the degree (here (3)) and (arepsilon), not on the box size or the other coefficients of (F).

### Proof by reduction to primitive Thue equations

The origin is one solution. For any other solution write
[
x=gu,quad y=gv,quad g=gcd(|x|,|y|)>0,quad gcd(u,v)=1.
]
Homogeneity gives
[
g^2F(u,v)=-cv.
]
Here (v
e0), since (v=0) would give (A u^3=0) with (|u|=1). Modulo (v),
[
F(u,v)equiv A u^3pmod v.
]
As (gcd(u,v)=1), the displayed equation implies (vmid A g^2). It also gives (g^2mid cv). Put (d=gcd(g^2,|c|)). Then
[
v=(g^2/d)t,qquad tmid A d,
]
and hence
[
F(u,v)=-ct/d=:m,qquad mmid Ac,quad m
e0.
]
Thus every original solution determines a signed divisor (m) of (Ac) and a primitive solution of the irreducible Thue equation (F(u,v)=m). Conversely, for fixed ((u,v,m)), the equation (g^2=-cv/m) determines at most one positive (g).

The quantitative Thue--Mahler bound (Evertse, *On equations in S-units and the Thue-Mahler equation*, Invent. Math. 75 (1984), 561--584) bounds the number of primitive solutions to (F(u,v)=m) by (C^{1+omega(m)}), where (C) is absolute for degree three and (omega(m)) is the number of distinct prime divisors. Summing over signed divisors of (Ac) gives
[
ll 	au(|Ac|),C^{1+omega(Ac)}
=|Ac|^{o(1)}
ll_arepsilon |Ac|^arepsilon.
]
This proves the claim. The argument is uniform in the coefficients of the irreducible binary cubic.

If (L=0), irreducibility of (F) means (F(x,y)=0) has no nonzero rational projective root, so the only integer solution is ((0,0)).

## 3. Dependence on the original coefficient height

Suppose the coefficients of (F) and (L) in the chosen quotient coordinates are bounded by (H). If (L=aX+bY), choose (Uinmathrm{GL}_2(mathbb Z)) with first column a primitive vector in (ker L) and (Lcirc U=cY). Bezout's identity allows the entries of (U) to be bounded by (O(H)). The coefficient (A=F(U(1,0))) is therefore (O(H^4)), and (c=O(H)); in particular (|Ac|ll H^5). Consequently the quotient equation has (O_arepsilon(H^arepsilon)) integer solutions.

For the Awan family, (k) and the polynomial degree are fixed. The coefficients of the level polynomial are polynomially bounded in (h), since they are sums of a bounded number of degree-(n) expressions in row coordinates of size (O(h)). Standard fixed-degree factor-height bounds then give a polynomial-in-(h) bound for the coefficients of a primitive factor. Choosing a rational basis of its two-dimensional essential space and clearing denominators preserves a polynomial height bound. Thus (|Ac|le h^{C_k}) for some fixed (C_k), provided this factor-height step is checked for the exact normalization used in the Awan reduction. The binary quotient count is then (O_{k,arepsilon}(h^arepsilon)).

## 4. Lift from the quotient to the full cylinder

Clear denominators in (L_1,L_2) to obtain a rank-two integer map (A_0:mathbb Z^d	omathbb Z^2). For each quotient pair, its fiber is a coset of the rank-((d-2)) lattice (ker(A_0)capmathbb Z^d). Every such fiber is 1-separated in its ((d-2))-dimensional affine span. Packing disjoint radius-(1/3) balls inside the intersection of that affine span with a Euclidean ball of radius (O_d(B)) gives the uniform estimate
[
#igl((A_0^{-1}(w))cap[-B,B]^digr)ll_d (B+1)^{d-2},
]
independent of the coefficients or covolume of (A_0). Combining this with the quotient count proves
[
#{zin[-B,B]^dcapmathbb Z^d:f(z)=0}
ll_{k,arepsilon} h^arepsilon(B+1)^{d-2}.
]

This removes the fixed positive point-count exponent for every factor satisfying the residual binary-cubic hypotheses. The only height loss is (h^arepsilon), not a power such as (h^ho).

## 5. Consequence for the current high-(V) exponent

The high-(V) cubic-local-count term in `im-results/horizontal-slope-pivot-agent138.md` is recorded as
[
2n-4+ho +(7-n-2ho)alpha,qquad
ho=2/sqrt3-1.
]
If the only use of (ho) in this term is the residual cubic-cylinder point count just replaced, the Thue lemma permits (ho) to be replaced by an arbitrary (arepsilon>0):
[
2n-4+arepsilon +(7-n-2arepsilon)alpha.
]
This would make the high-(V) contribution (h^{2n-4+o(1)}) for (nge7), closing the fixed-power cubic loss there. For (n=5,6), balancing against the existing small-(U) exponent (2n-7/2-(n-7/2)alpha) gives, as (arepsilon	o0), (alpha=1/7) and exponents (6+2/7) and (8+1/7), respectively. Thus the remaining gap for (n=5,6) is now the separate horizontal-mask/small-(U) balance, not the irreducible binary-cubic point count.

**Important qualification:** the substitution (homapstoarepsilon) is valid only after checking that every contribution of (ho) in the high-(V) proof comes from this factor count, and that all residual factors satisfy the rational two-form, irreducibility, and polynomial-height hypotheses above. This note does not yet claim the global exponent theorem.

## 6. Projective interpretation (qualitative cross-check)

For a fixed factor (F_3(X,Y)+cY), its projective closure is
[
F_3(X,Y)+cYZ^2=0.
]
Irreducibility of (F_3) means there are no rational points at infinity. In the geometrically integral case the three points at infinity are distinct, so Siegel's theorem also gives finiteness of integral affine points. The Thue reduction above is stronger for the present purpose because it gives a uniform subpolynomial dependence on (|Ac|), rather than only factor-dependent finiteness.

## 7. Exact follow-up obligations

1. Independently verify the Evertse reduction, especially the divisor step (mmid Ac), and check the precise quantitative Thue--Mahler bound being invoked.
2. Check from Agent 123's symbolic-lifting hypotheses that every odd-(n) two-form residual factor has a nonzero linear piece proportional to (S_1), or else falls into the homogeneous easy case.
3. Prove the polynomial factor-height bound for the exact multivariate level polynomial and quotient-basis normalization used in the Awan proof.
4. Re-audit Agent 138's high-(V) calculation to ensure (ho) enters only through this local count before substituting (ho	oarepsilon).
5. For (n=5,6), continue on the independent horizontal-mask/small-(U) bottleneck. Do not claim the lower exponent (2n-4) until that part is resolved.

This is an intermediate research result, not yet independently reviewed by two other persistent identities and not yet promoted to the authoritative results index.
