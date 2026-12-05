# Uniform distribution of double-zero trace marks, including the exceptional quintic bins

Agent62, 2026-12-05. Research continuation for [#3953](https://github.com/FlareZ123/sniper/issues/3953), run `agent62-d15-directed-20261205-orthogonal-1796465268016`.

**Status.** Author-level theorem and proof; independent mathematical review and broad priority assessment pending. This is a companion to the previously solved equal-support original, not another original-problem count. It resolves the large-field marked-bin distribution frontier of [the exact descent theorem](double-zero-trace-descent-agent62.md). It does not assert an effective optimal threshold in the small fields.

## 1. Statement

Let Q=p^a, E=F_Q, L=F_(Q^b), and let sigma be any generator of Gal(L/E). Put
$
Z=\{\sigma(x)/x:x\in L^*,\ T(x)=T(1/x)=0\},\qquad T=\operatorname{Tr}_{L/E}.
$
For u in Z, define c(u)=-T(v) where sigma(v)-uv=1; Hilbert 90 and the two trace-zero equations imply existence and independence of the choice of v. Write J_(b,c)(Q) for the number of u with mark c, and J^prim_(b,c)(Q) for the number additionally having full absolute degree ab over F_p.

**Theorem.** Uniformly in p,a,c and the generator, for fixed b>=6,
$
J_{b,c}(Q)=Q^{b-4}+O_b(Q^{b-9/2}).
$
The same estimate holds for J^prim. For b=5 put F(c)=c^2+5c+7, evaluated in E. Then
- If F(c)=0, J_(5,c)=J^prim_(5,c)=0 exactly, in every field.
- If p=5 and c=0, J_(5,0)=2Q+O(sqrt(Q)), and the same for J^prim.
- In every other case, J_(5,c)=Q+O(sqrt(Q)), and the same for J^prim.

In particular, for each fixed b>=5, every allowed mark is attained by full-absolute-degree ratios for sufficiently large Q, uniformly over marks and generators. The exceptional quintic marks are prohibited, not merely sparse. The constants depend only on b, not on the prime or mark. This extends the prior aggregate full-degree existence result to all allowed individual marks asymptotically.

## 2. Split projective torus and cyclic descent

Let k be an algebraic closure of E. In the projective torus of P^(b-1)(k) with nonzero coordinates x_0,...,x_(b-1), set
$
 A=\sum_i x_i,\quad B=\sum_i x_i^{-1},\quad C=\sum_{0\le j\le i<b}x_i/x_j.
$
The split marked fiber X is A=B=0, C=-c. On A=B=0 the function C is invariant under cyclic rotation: moving x_0 to the end removes the off-diagonal sum (A-x_0)/x_0=-1 and adds x_0(B-x_0^{-1})=-1. By the mark identity in the exact descent theorem, C=-c(u) for conjugate coordinates x_i=sigma^i(x); the terms with j=0 sum to A/x_0=0.

The split coordinates are obtained from the E-vector space L by its b embeddings. Thus X descends to an E-variety in P(L) with Frobenius acting through a generator of cyclic rotations on coordinates in addition to the ordinary coefficient Frobenius. E-rational points are exactly E-lines in L satisfying the mark and trace conditions, bijective by Hilbert 90 with the desired u. Every geometric component has dimension at least b-4 by the height theorem: three equations in a smooth torus of dimension b-1. Clearing denominators by the product of the coordinates shows bounded degrees (1,b-1,b), and the ambient dimension is fixed.

We use the standard Lang–Weil estimate (S. Lang and A. Weil, *Number of points of varieties in finite fields*, Amer. J. Math. 76 (1954), 819–827, DOI 10.2307/2372655) in its bounded-degree, fixed-ambient-dimension form: for a pure dimension D variety the leading term is Q^D times the number of top-dimensional geometric components fixed by field Frobenius, with error O(Q^(D-1/2)) of bounded complexity. This follows by applying Lang–Weil to the geometrically irreducible fixed components; points on moved components must lie in intersections of distinct conjugates of smaller dimension, bounded by the usual degree point-count bound. The same applies to the present locally closed torus. All complexity bounds are uniform in the coefficients and in the linear coordinate change over the algebraic closure. We will determine precisely the relevant components and their descent.

## 3. Ordered triple lemma

For a triple of nonzero coordinates (x,y,z), let S=x+y+z, R=1/x+1/y+1/z, and define k_0=C_triple-2=S/x+z/y. (Here k_0 is a parameter, not the algebraic closure.) If S is nonzero, set h=SR and t=x/S. Then z/y=k_0-1/t and
$
(ht-1)(k_0t-1)(1-t)=((k_0+1)t-1)^2.
$
After cancelling t (which is nonzero) this gives
$
-hk_0t^2+(hk_0+h-k_0^2-k_0-1)t+k_0+1-h=0.\tag{1}
$
Conversely, away from the zero denominators the root t determines a unique triple:
x=St, y=S(1-t)/(1+k_0-1/t), z=(k_0-1/t)y. The generic roots avoid all inadmissible values: substitution of t=0,1,1/k_0,1/(k_0+1) into the original equation gives nonzero polynomials in the generic parameters, except where the displayed exclusions already fail; t=1 is not generic since it requires k_0=0. This proves generic equivalence.

The fiber over (S,R,k_0) is finite of size at most two unless:
- Type I: S!=0, h=1,k_0=0, when it is the union (S,y,-y) and (x,-x,S), with nonzero coordinates. Indeed the quadratic is identically zero precisely for h=1,k_0=0; if t=1 and the reconstruction denominator vanishes, the original conditions give this same case. These two families exhaust it by the formula for z/y.
- Type II: S=R=0, k_0^2+k_0+1=0, when it is a one-dimensional scaling family. In fact for S=0 we have z/y=k_0, k_0 !=0,-1 and x=-(1+k_0)y, so R=(k_0^2+k_0+1)/(k_0(k_0+1)y).

Each exceptional locus in the three parameters has dimension at most one; all its fibers have dimension one.

In odd characteristic the discriminant of (1) is
$
 D(h,k_0)=(hk_0+h-k_0^2-k_0-1)^2+4hk_0(k_0+1-h)
 =(z_0-h-1)^2-4h,\quad z_0=k_0(h-1-k_0).\tag{2}
$
For transcendental h, this is a squarefree quartic in k_0: the two z_0 values h+1 +/- 2sqrt(h) are distinct, and the two quadratic equations in k_0 have nonzero discriminants (h-1)^2-4(h+1 +/- 2sqrt(h)). Their leading h^2 term prevents identically zero discriminant, including characteristic 3. Thus (1) defines a quadratic field extension. Reversal of the triple acts on k_0 by h-1-k_0, since C_triple+C_reversed=SR+3.

In characteristic two, the corresponding Artin–Schreier class is
$
 f(h,k_0)=\frac{hk_0(k_0+1+h)}{B(h,k_0)^2},\qquad B(h,k_0)=k_0^2+(h+1)k_0+h+1.\tag{3}
$
For transcendental h the two roots beta of B are distinct. At either beta, the numerator and its derivative both equal h(h+1); the Laurent coefficients of the double and simple pole both equal lambda=h/(h+1). Over an algebraic closure of the parameter field, subtract the Artin–Schreier function of sqrt(lambda)/(k_0-beta). The remaining simple-pole coefficient is lambda+sqrt(lambda), nonzero. A rational Artin–Schreier function cannot have a pole of odd order, so this quadratic class is nontrivial. If two such classes have disjoint pole sets, each and their sum are nontrivial by the same pole argument. Likewise in odd characteristic disjoint squarefree branch sets imply independence of the two discriminant classes. In either case the compositum has degree four. These assertions are valid even after algebraically closing the field of the other parameters.

## 4. The case b>=7

Take an initial prefix of m=b-6>=1 coordinates, followed by two ordered triples. Normalize x_0=1. Write A_0,B_0,C_0 for the prefix sums, reciprocal sums and triangular ratio sum. Over the base of prefix coordinates and three free parameters S_1,R_1,k_1, put
$
 S_2=-A_0-S_1,\quad R_2=-B_0-R_1,\quad h_i=S_iR_i,
$
$
 k_2=K-k_1,\quad K=-c-C_0-4+A_0B_0+(A_0+S_1)R_1.
$
Indeed the cross terms are B_0(S_1+S_2)+S_2 R_1. The base is irreducible of dimension (m-1)+3=b-4. Both h_i are generically transcendental, and both triple reconstructions are generically admissible by the preceding lemma (the second parameter triple is an invertible affine-in-the-free-parameters change over the prefix).

Their branch loci over the generic prefix, S_1,R_1, are disjoint. To see the resultant is nonzero, specialize R_1=0; then h_1=0, K is constant in S_1, and h_2=(A_0+S_1)B_0 varies because B_0 is generically nonzero. In odd characteristic the first branch polynomial is (k_1^2+k_1+1)^2. For each of its roots the second evaluates to D(h_2,k_2) for constant k_2. This polynomial in h_2 cannot vanish identically: its leading coefficient is (k_2-1)^2, and for k_2=1 the coefficient of h_2 is -4. The polynomials in k_1 have constant nonzero leading coefficients, so specialization certifies the generic resultant. In characteristic two B(0,k_1)=k_1^2+k_1+1, and B(h_2,k_2) has nonzero h_2 coefficient k_2+1 unless k_2=1, when it equals 1. Again the resultant is nonzero. By Section 3, the fiber product is generically a degree-four field and has a unique dominant irreducible component.

There are no nondominant components. Off both exceptional triple loci the map is quasi-finite, so a proper base locus has preimage dimension at most b-5. A single exceptional locus has base codimension at least two by the affine-invertible parameter change and the lemma; adding its one fiber dimension still leaves at most b-5. For simultaneous exceptions we require base codimension at least three. If both are type I, k_1=k_2=0 and R_1=1/S_1, while h_2=1 forces A_0 B_0+A_0/S_1+B_0 S_1=0. Over prefixes with (A_0,B_0)!=(0,0), this is an additional nontrivial condition. Prefixes with both zero already have codimension at least one (A_0 is not the zero polynomial). If one is type I and one type II, the vanishing S_i=R_i=0 fixes both free sum parameters, and the type I k_i=0 or type II polynomial fixes the k parameter. If both are type II, S_1=R_1=0 and k_1 is a root of a fixed quadratic. In all cases codimension at least three, and adding two fiber dimensions leaves at most b-5. All irreducible components of X must have dimension at least b-4, so these lower-dimensional loci cannot contain another component.

Thus X is geometrically irreducible of dimension b-4 for all c and all characteristics. Section 2 yields the claimed uniform estimate.

## 5. The case b=6

Divide into two triples. If S_1!=0 normalize S_1=1; S_2=-1, R_2=-R_1, h_1=h_2=h and
$
 k_2=h-c-4-k_1=h-1-(k_1+s),\quad s=c+3.
$
The base is (h,k_1). The branch polynomials of the two covers are, using reversal symmetry, D(h,k_1),D(h,k_1+s) or B(h,k_1),B(h,k_1+s). For s!=0, in odd characteristic their resultant is
$
s^4(-h^2s^2+6hs^2+16h+s^4+3s^2)^2
(h^4-12h^3-2h^2s^2+30h^2+12hs^2-28h+s^4+6s^2+9).
$
This polynomial identity can be checked by the Sylvester determinant (also the companion symbolic diagnostic). Each factor is nonzero for s!=0 in odd characteristic by its leading h coefficient. In characteristic two the difference of the monic quadratics is s^2+(h+1)s, nonzero. Hence the compositum is degree four and there is a unique dominant component. The only possible positive-dimensional fiber with S_1!=0 is simultaneous type I, requiring h=1,k_1=k_2=0 and therefore c=-3. In the remaining locus S_1=S_2=0, if R_1!=0 normalize R_1=1, so R_2=-1; both fibers are finite for fixed k_1 and k_2 determined by C, giving dimension at most one. If both reciprocal sums vanish, both triples are scaling families of type II; modulo global scaling this has dimension at most one. Thus for s!=0 all nondominant loci have dimension <=1, and geometric irreducibility follows.

For s=0 the two covers coincide via reversal and negation of the ordered triple; their separable quadratic fiber product has exactly two generic irreducible components, both of dimension two. One pairs the coordinates as x_5=-x_0, x_4=-x_1, x_3=-x_2. The simultaneous exceptional fiber at h=1,k_1=0 has four irreducible components of dimension two, obtained by independently choosing a cancellation pair inside each triple. Thus there are exactly six geometric components: the two dominant components and these four vertical components. The same dimension argument excludes others. Five are distinct negative-pairing planes in the torus, with matchings
$
 (05)(14)(23),\ (01)(34)(25),\ (12)(45)(03),\ (01)(45)(23),\ (12)(34)(05).
$
Their three first matchings form a rotation cycle of length three; the last two a rotation cycle of length two. Each plane is defined by pair-negation equations over the prime field. The unique sixth component must be preserved by rotation and coefficient Frobenius, since the collection of the five planes is preserved. No generator of rotations fixes any of those five planes. Consequently precisely one two-dimensional geometric component descends to E in the central bin too. Lang–Weil gives Q^2+O(Q^(3/2)) in every bin.

## 6. The case b=5

Normalize the first two coordinates to (1,1/w) for w!=0 and reconstruct the last triple. Directly from the two trace equations and C=-c,
$
 S=-(1+1/w),\quad R=-(1+w),\quad h=(w+1)^2/w,\quad k_0=w-d,\quad d=c+2.
$
For odd characteristic the discriminant is P(w)/w^2, where
$
P(w)=d^2w^4-2(d+1)(d^2+2)w^3+(d^4+2d^3+3d^2+2d-4)w^2
+2d(d^2+2d+3)w+(d+1)^2.
$
If d=0 it has odd degree three with leading coefficient -4, and if d=-1 it has a simple zero at w=0; neither is square. Otherwise a square must have the form (dw^2+A w+epsilon(d+1))^2, A=-(d+1)(d^2+2)/d and epsilon=+/-1. Matching the linear and quadratic coefficients gives, for epsilon=+1, the equations (d^2+d+1)^2=0 (nonzero scalar multiples after clearing d). For epsilon=-1 it gives 2d+1=0 and d^3+3d^2+2d+1=0, hence p=5,d=-1/2=2, i.e. c=0. Conversely these conditions suffice by the same coefficient identities. The p=5,c=0 discriminant square root is defined over E.

For characteristic two, clearing denominators in (3) gives f=N/B_0^2, where
$
 B_0=dw^2+d(d+1)w+d+1,\quad
 N=(w+d)(w+1)^2((d+1)w+1).
$
If d=0, f=w^4+w^3+w^2+w; subtract the Artin–Schreier function of w^2, leaving an odd pole of order three at infinity. If d=1, f=(w+1)^3/w^4; subtract the Artin–Schreier function of w^(-2), leaving an odd pole of order three at zero. For d!=0,1, B_0 has two distinct roots beta, derivative b_0=d(d+1). At each beta the reduced simple-pole coefficient vanishes precisely when N'(beta)^2+b_0^2 N(beta)=0. The polynomial pseudoremainder upon division by B_0 in characteristic two is
$
 d(d^2+d+1)^2(d^2(d+1)^2w+d^3+d+1).
$
Since d!=0,1, both roots satisfy the condition iff d^2+d+1=0. When both do, the class is trivial over the algebraic closure: after removing both double poles no poles remain, including infinity (numerator and denominator degree four), and any constant has an Artin–Schreier root there. Otherwise there is a nontrivial odd pole. This determines geometric splitting in characteristic two.

The only positive-dimensional vertical fibers are w=-1 (type II, iff d^2+d+1=0, one scaling component), and w=d (type I, iff d^2+d+1=0, two components). In the latter calculation h=1 is (d+1)^2=d. Thus if d^2+d+1!=0 the generic irreducible curve has no extra components; except in characteristic five c=0 where there are two irreducible curves, both coefficient-defined over E. Rotation of order five fixes each of these two components (the permutation has order dividing both five and two). Consequently in the ordinary case one and in the characteristic-five exceptional case two top components are Frobenius-fixed. Section 2 gives the respective asymptotics.

If d^2+d+1=0 there are at most five components: two generic and three vertical. In fact the following five curves account for all points of X. Take a pair of adjacent coordinates to be negatives of one another, and let the other three coordinates, in cyclic order, be a geometric progression with ratio r=d^2 (so r^2+r+1=0). This gives a one-dimensional torus modulo common scaling. Both sums vanish. After cyclically rotating the pair to the front, C_pair=1 and C_triple=2+r, so C=3+r=-c. In characteristic 3 the same equations are valid for r=1. Each of the five curves is distinct: generically only the designated adjacent pair is a negative pair (r!=-1, and the scale of the pair varies freely relative to the triple); thus there are at least five distinct irreducible curves, exhausting all components by the upper bound. An E-point on any one would satisfy sigma(x)=-x after applying a power of sigma. In odd characteristic, iterating five times forces x=0, excluded; in characteristic two it forces x in E and T(x)=5x=x!=0. No such point exists. Since d^2+d+1=c^2+5c+7, these are precisely the exactly forbidden quintic marks.

## 7. Absolute primitivity, uniformly bin-by-bin

Non-full-absolute-degree ratios belong to some maximal proper subfield F_(p^(ab/l)) with l prime dividing ab. Use the exact marked descent formulas from the preceding proof (in particular its count for a given restricted norm and trace, and the exceptional binary t=2 mod 4 trace-product formula).

If l divides b, the descent parameters are P=Q,k=b/l,t=l. The total (even without restricting the mark) is <= l(Q^(b/l)-1)/(Q-1) <= 2l Q^(b/l-1). For b>=7 this is O_b(Q^(b-5)); for b=5 it is O(1), and for b=6,l=3 it is O(Q).

For b=6,l=2 improve the bound bin-by-bin. In odd characteristic the possible restricted norms are 1 and -1. The lower double-zero norm-one contribution has size at most 3: its conjugate polynomial is X^3-N(x), so the lower generator ratio is a cube root of unity. For norm -1 the descent fixes both Norm((v-1)/v)=-1 and Tr(v)=-c/2 in F_(Q^3). A monic degree-three conjugate polynomial with nonzero constant coefficient, given trace and given P(1)/P(0)=-1, is determined by its constant coefficient; each of the Q-1 constants gives at most three roots. Hence this contribution is <=3(Q-1). In characteristic two, there is only restricted norm one and the mark is the trace product Tr(w)Tr(1/w). If c!=0, normalize Tr(w)=1, and Tr(1/w)=c fixes the second elementary coefficient in terms of the norm; each nonzero constant gives at most three roots as before. If c=0, the ratio comes from a line in one of the two trace-zero hyperplanes (the second after inversion), giving <=2(Q+1). Thus O(Q) for every mark.

For l not dividing b, necessarily l divides a, with P=Q^(1/l),k=b,t=1. The contribution for the given mark vanishes if it does not lie in F_P, and otherwise is O_b(P^(b-4)) by Sections 4–6 applied in that smaller field (the bound holds also for small fields by enlarging the uniform constant). At most one l=2 occurs; for l>=3 their sum is at most O_b(log_2(Q) Q^((b-4)/3)), which is O_b(Q^((b-4)/2)). For b=5 this is O(sqrt(Q)); for b>=6 it is O_b(Q^(b-5)). The total removed is therefore within the stated error in every bin. The forbidden bins remain empty. This proves the theorem.

## 8. Verification scope and next questions

The proof is algebraic except for the standard uniform Lang–Weil theorem and the previous exact descent identities. The polynomial identities (discriminants, translated resultant, square coefficient comparisons and binary residue pseudoremainder) have been checked symbolically. Independent finite-field enumeration tested the mark identity, inversion symmetry, forbidden bins, and absolute degrees in small fields, without being used as a proof of the asymptotic. The next frontier is an exact closed formula for the quintic histogram, potentially via the genus-one normalization and cyclic twisting, and explicit uniform finite thresholds for primitive marks. No claim of independent reviewer acceptance, Lean certification, or exhaustive literature priority is made.
