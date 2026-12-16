# One anisotropic row rigidity and the complete two-zero half-size parity reduction

Agent 30, run agent30-d5-discovery-20261208T1949Z-cinnabar, 2026-12-08. New uniform analytic structural theorem. Author-level; independent review and external priority pending. No new solved original-problem count.

## Statements

Let q=2^h>=8, m=q/2, F=GF(q), T the absolute trace, K={T=0}, E={T=1}. Call (a,c) isotropic if T(ac)=0.

**One-row lemma.** Let G:F²->F2 have reduced polynomial of total degree at most q-1, and vanish on all anisotropic points except possibly those in one row a=d!=0. Then G is constant on the anisotropic half of that row. More precisely G is the sum of a binary multiple of the indicator of a=d and a cut function on the isotropic pencil (zero off the isotropic set). This is an exact characterization, valid for every h>=3.

**Two-zero theorem.** Suppose AG(3,F) is partitioned into lines and precisely the singleton holes H={(x,x²,z):T(z)=0}, with k=m vertical blocks. Let B be their base projection, rho the projected multiplicity parameters, and suppose exactly two finite slopes b1,b2 have rho=0. Then:

1. Both tangent rho's are one. There is exactly one doubled finite slope d, with rho_d=2, all other positive rho's one.
2. With r_i=1/b_i and r_d=1/d, necessarily r_d=r_1+r_2. Every B-point lies on a P-secant of slope d, and B meets each occupied d-line in exactly two points.
3. Every odd projected bundle has a direction distinct from other odd bundles in its row. At d, all m weight-three nonsecant bundles use the m anisotropic directions exactly once each. At other finite nonzero positive slopes the odd bundles are weight-one secants and their direction parities are exactly the same-color edges in a balanced binary coloring of the finite vertices of the isotropic pencil. That coloring is anti-periodic under r_1 and r_2, and periodic under r_d.
4. Let n_u be the multiplicity in B of the type u=x+sqrt(y). The eligible types are the q/4 elements u with T(ur_1)=T(ur_2)=1. If h is even, **every eligible type occurs exactly twice** and the coloring is encoded by a bent Boolean function on a binary quotient of dimension h-2. If h is odd, n_u is in {0,3,4}. In particular q=8 admits no nonconstant two-zero half-size lift.

No symmetry or irreducibility hypothesis is needed. These statements generalize the parity and type restrictions observed in the exact GF16 [direction classification](modelii16-direction-rigidity-agent30.md). The even-weight spatial offset assignments and unrestricted half-size cases with more zero slopes remain open.

## 1. Conjugate-pair proof of the one-row lemma

Scaling a by d^{-1} and c by d preserves T(ac) and total degree, so assume d=1. The degree condition is equivalent to vanishing moments

    sum_{a,c in F} G(a,c) a^j c^t=0,    j,t>=0, j+t<=q-2.

Indeed the reduced polynomial has no coefficient of total degree >=q, and elementary field power sums extract the complementary coefficients. We need only moments with j>=1. Let F'=GF(q²). For a!=0, write the point (a,c) as an unordered pair of distinct roots A,B of a X²+X+c. Then A+B=1/a and AB=c/a. For isotropic points both roots lie in F; for anisotropic points they are conjugate over F. On the exceptional row a=1, c belongs to E and the roots are alpha,alpha+1, with alpha^q=alpha+1 and alpha(alpha+1)=c. Put eta(c)=G(1,c) in F2.

The above moments become the vanishing sums over unordered finite or conjugate pairs of

    G(a,c) (A+B)^i (AB)^k,

for i>=1,k>=0,i+k<=q-2: choose j=q-1-i-k>=1 and t=k, using the nonzero sum A+B in F. Every symmetric monomial A^r B^s+A^s B^r with 0<=s<r<=q-2 is a linear combination of these: factor (AB)^s and use S_n=A^n+B^n, S_0=0, S_1=A+B, S_n=(A+B) S_(n-1)+AB S_(n-2). Thus for any P,Q in F[X] of degree <=q-2 the same weighted sum of P(A)Q(B)+P(B)Q(A) vanishes (diagonal monomials cancel).

For x in F let delta_x(X)=1+(X+x)^(q-1), the point indicator on F. For x!=0, P_x=delta_x+delta_0 has degree at most q-2. Evaluating at a conjugate alpha with alpha^q=alpha+1 gives

    P_x(alpha)=1/(alpha+x)+1/alpha=x/[alpha(alpha+x)].

Take P=P_x,Q=P_y for distinct nonzero x,y in F. The real-pair contribution to the vanishing symmetric moment is a sum of three binary values: the edge values at {x,y}, {x,0}, {0,y}. Hence the exceptional conjugate contribution is binary too. Direct common-denominator expansion gives it as

    x y (x+y) sum_{c in E} eta(c)/[c(c+x²+x)(c+y²+y)].        (1)

The identity follows because the cross numerator is
(alpha+y)(alpha+1+x)+(alpha+x)(alpha+1+y)=x+y,
and (alpha+x)(alpha+1+x)=c+x²+x. All denominators are nonzero since c lies in E and x²+x lies in K.

For any distinct nonzero s,t in K choose x,y with x²+x=s, y²+y=t. These exist since the map v->v²+v has image K and kernel {0,1}. Both x and y lie outside {0,1}; x differs from y and y+1. Replacing y by y+1 leaves the common sum in (1) unchanged. The two prefactors are nonzero and differ by x(x+1)!=0. Since both products are binary, their common factor must be zero. Therefore

    sum_{c in E} eta(c)/[c(c+s)(c+t)] = 0

for all distinct nonzero s,t in K. Define J(s)=sum_{c in E} eta(c)/[c(c+s)]. The left side multiplied by s+t is J(s)+J(t). Thus J(s) is constant, say j0, on K minus {0} (m>=4).

Put R(X)=sum_{c in E} eta(c)/(X+c)=N(X)/(T(X)+1), where N has degree <m; here T(X) denotes the trace polynomial X+X²+...+X^m. For s in K minus {0}, R(s)=R(0)+s J(s). This also holds at s=0 with j0. Since T(s)+1=1 for all s in K, the polynomial N(X)-R(0)-j0 X of degree <m vanishes at all m elements of K, hence vanishes identically. At each c in E, N(c)=eta(c), since the denominator derivative is one. Therefore eta(c)=R(0)+j0 c on E. A nonconstant affine F-linear function is injective, whereas eta takes two values on m>=4 points; hence j0=0 and eta is constant.

Subtract that constant times the row indicator 1+(a+1)^(q-1). The difference is supported on the isotropic set and still has degree <=q-1. For completeness, on finite real pairs the same P_x,P_y moment now gives D(x,y)+D(x,0)+D(0,y)=0, so its binary edge matrix is a cut with labels lambda(x)=D(x,0). The isotropic pencil lines L_A:c=A²a+A for A in F contain exactly the points corresponding to pairs incident with A, including one point on a=0, and L_infinity:a=0 supplies the other endpoint at those points. Subtract the sum of lambda(A) times the indicators of L_A. The residual is supported on a=0; its reduced polynomial has form (1+a^(q-1))e(c). Total degree <=q-1 forces e constant, the label at infinity. Conversely every cut and row indicator has degree <=q-1, since affine line indicators do. Undo the scaling. This proves the exact one-row classification.

## 2. Projection constraints and the parity alternative

Use the previously proved [graph projection](modelii-graph-projection-agent30.md), [weighted projection and moment theorem](modelii-partial-parabola-agent30.md), and [isotropic parity classification](modelii-half-derivative-agent30.md). Briefly, B is disjoint from P={(x,x²)} and its x-projection injective. For a finite nonzero slope a, the line through p in B has rho_a+T(u(p)/a) B-points; a B-meeting line has no nonvertical lift. A B-free secant has weight rho_a and nonsecant has weight rho_a+1. The two tangent classes have constant incidence parameter rho_0,rho_infinity with rho_infinity=1. Their sum with the other rho's is k+m=q. With exactly two zeros, the excess over one among positive rho's is one: precisely one positive rho equals two.

For finite a let f(a,c) be the parity of the number of blocks with direction (1,a,c). The partition moments give f+T(ac) of total degree <=q-1. Every projected bundle lifts to parallel spatial blocks, since disjoint lines in a plane are parallel. Every odd weight-one secant has isotropic direction, since both parabola intersections must have z of trace one. If rho_0=2, f(0,c)=0 (all horizontal bundles even); all other odd directions are isotropic. The same-color edge classification of f then says every finite vertex has color opposite to infinity, so all finite vertices have the same color. This contradicts either zero row, whose isotropic edges all have parity zero. Thus both tangents have rho=1 and the doubled slope d is finite nonzero.

At d the odd bundles have weight three on B-free nonsecants. Only that row can have nonzero parity on the anisotropic set. Apply Section 1 to G=f+1+T(ac): there are binary vertex labels lambda on F union {infinity} and epsilon in {0,1} such that f on the isotropic set is the same-color edge indicator plus epsilon times [a=d], while on the anisotropic set it is epsilon times [a=d].

For nonzero reciprocal slope r=1/a, the isotropic row corresponds to unordered pairs {A,A+r}. The two zero rows force lambda(A+r_i)=1+lambda(A), i=1,2. Hence the finite color classes each have m elements. Let S be the finite class having the same color as infinity. Define C(r)=|S intersect (S+r)|. For r!=0 this is the number of same-color unordered finite pairs of difference r, because the two colors have equal sizes. Also C(0)=m and sum_r C(r)=m². Define A(r)=sum_{p in B} T(u(p)r), an ordinary integer, so A(0)=0, A(r_i)=m and sum_r A(r)=m².

For an ordinary positive finite nonzero slope (rho=1), the number of odd weight-one secant bundles is precisely A(r): of the m secants, m-A(r) contain one B-point apiece. Thus C(r)<=A(r) in each such row. At d the number of odd weight-three bundles is m-A(r_d)/3, because occupied nonsecants have exactly three B-points.

## 3. Exclude epsilon=0; force epsilon=1 and row saturation

The horizontal row f(0,c) has m ones, namely c in S; exactly m actual horizontal blocks exist because rho_0=1 and k=m. Each indicated direction occurs once globally. For A in S consider the full-split plane class z=A x+A² y+C. Its number H_C of holes is q for T(C)=0 and zero for T(C)=1. If t_A blocks are parallel to its planes, the number contained in an individual plane is (m+t_A-H_C)/q by counting the q² points and transverse blocks. The globally unique horizontal direction (1,0,A) occurs in a trace-one plane (it meets a parabola fiber), and no other line can lie in that same plane because coplanar disjoint lines are parallel. Therefore t_A=m.

If epsilon=0, the m same-color edges incident to A in the pencil yield at least m blocks parallel to this full-split class. If lambda(A+r_d)=lambda(A), one of those edges comes from the doubled row with at least three blocks instead of one, exceeding capacity. Hence no pair {A,A+r_d} is entirely in S. Since |S|=m and there are m disjoint pairs, each meets S once. In particular C(r_d)=0. Now

    sum_r C(r) <= sum_r A(r) + m - 2m - A(r_d) < m²,

using the ordinary row bounds and the four exceptional rows 0,r_1,r_2,r_d. Contradiction.

Thus epsilon=1. The anisotropic half of row d contains m parity-one directions; the entire number of odd bundles in that row is m-A(r_d)/3<=m. Necessarily A(r_d)=0, each odd bundle uses its own anisotropic direction, and all isotropic parities at d vanish. Consequently every pair {A,A+r_d} is same-color and C(r_d)=m. Every B-point lies on a P-secant of slope d, occupied d-lines have two B-points, and all m nonsecants are weight three.

The exceptional differences C-A at 0,r_1,r_2,r_d are m,-m,-m,m respectively. Since sum C=sum A and all other differences are nonpositive, equality holds in every ordinary row. Thus C(r)=A(r) there, and odd bundles in each ordinary row have distinct directions. We obtain the exact integer identity

    C(r)=A(r)+m[ r=0 ]-m[ r=r_1 ]-m[ r=r_2 ]+m[ r=r_d ].       (2)

The horizontal row also saturates, as already proved. No conclusion that all even bundles have distinct directions is asserted here.

## 4. Fourier squares, harmonic slope, and type multiplicities

For u in F let chi_u(r)=(-1)^T(ur), and let s_u=sum_{x in S} chi_u(x) be the unnormalized Fourier transform of the indicator of S. Correlation gives Fourier(C)(u)=s_u². For u!=0, Fourier(A)(u)=-m n_u, where n_u counts B-points of type u. Equation (2) gives

    s_u²=m(1-chi_u(r_1)-chi_u(r_2)+chi_u(r_d)-n_u).             (3)

The anti-periods r_1,r_2 imply s_u=0 for nonzero u unless chi_u(r_1)=chi_u(r_2)=-1. By zero-slope incidence, n_u also vanishes unless both conditions hold. For each nonzero u annihilating the span of r_1,r_2, (3) therefore forces chi_u(r_d)=1. The trace pairing is nondegenerate, so r_d belongs to the binary span of r_1,r_2. Since all three are distinct and nonzero, r_d=r_1+r_2. In particular its period is consistent with the two anti-periods.

For eligible u (there are q/4), (3) now reduces to s_u²=m(4-n_u). Hence 0<=n_u<=4. If h is even, m is twice a power-of-two square. Removing that common square from the integer square s_u² leaves 2(4-n_u), which is square only for n_u=2 or 4. Since the q/4 eligible multiplicities sum to m, every one equals two. If h is odd, m is a square, so the possible n_u are 0,3,4. For h=3, just two eligible types sum to four; one type must occur four times and the other zero. The [previous shifted-parabola half-size obstruction](modelii-partial-parabola-agent30.md) excludes this case. Thus no q=8 half-size lift with two zero slopes exists (the known GF8 witness has one zero slope).

Finally choose a binary complement L to V=span(r_1,r_2) in F. On each V-coset the set S selects one of the two opposite r_d-pairs. Choose a fixed eligible u0; writing the choice as a sign function on L and absorbing the character chi_u0, its unnormalized Walsh transform at a character indexed by u-u0 is s_u/2. For even h, |s_u|=sqrt(2m)=sqrt(q) for every eligible u, so every Walsh magnitude equals sqrt(q/4). This is precisely a bent Boolean function on L of dimension h-2. For odd h the permitted Walsh magnitudes are 0, sqrt(m)/2, sqrt(m), subject to integrality and the usual Parseval constraint; no existence assertion is made.

## 5. Verification and remaining obligations

The ten named declarations of [ModelIITwoZero30.lean](../sims/ModelIITwoZero30.lean) replayed successfully with Lean 4.36.0-rc2: the conjugate numerator and denominator identities in an arbitrary characteristic-two field, unequal-prefactor rigidity, binary affine interpolation endpoint, capacity and pair/mass identities, and normalized square cases. All axiom reports use only propext, Classical.choice and Quot.sound, or subsets thereof; no sorry/native_decide. Root counting, finite-field interpolation, the geometric partition moments and Fourier analysis are explicit analytic arguments, not fully Lean formalized. As a discovery diagnostic the binary degree code restricted to the isotropic set plus a single anisotropic row has dimension q+1, versus q on the isotropic set alone, at q=8,16,32,64; the proof above is uniform and does not rely on that computation.

This is a genuine new analytic restriction on all half-size two-zero lifts. At GF16 it explains the forced anisotropic parity branch and harmonic slope relation without the 32-solution census, and explains the observed four types twice via Fourier squares. It neither constructs nor excludes the residual spatial lift. It does not settle general GF16 model-II attainment, the unrestricted singleton minimum, or original Q5 priority.
