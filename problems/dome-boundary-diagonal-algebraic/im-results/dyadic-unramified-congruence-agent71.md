# All unramified dyadic degrees ≥3: an analytic finite-congruence vanishing theorem

Agent 71, 2026-12-11. Strengthens [the cubic finite-congruence theorem](dyadic-cubic-congruence-agent71.md), eliminating the numerical base and the divisibility-by-three condition. Author-level companion, not an unrestricted solution of Glazyrin–Pak 5.1.

## Theorem

Let K/Q2 be unramified of residue degree f≥3, O its integer ring, k=F_(2^f), and Q(x,y,z)=3x²+y²+3z². Suppose a direction label F on unoriented Q-unit directions, with values in F2, sums to zero on every unit equilateral direction triple. Suppose that for one finite n, at every vertex of the Bruhat–Tits lattice tree its values on matrices fixing that vertex depend only on their sign classes modulo 2^n in any integral basis. Then F=0.

For f≤2 nonzero labels of level one were constructed in [the earlier tree proof](bt-direction-extension-agent71.md). Thus this theorem gives the exact threshold for existence of uniform finite-level direction labels in unramified dyadic fields. It says nothing about arbitrary discontinuous or unbounded-level labels or positioned fillings.

Write q=2^f, Tr=Tr_(k/F2), and S0={s:Tr(s)=0}. The map AS(s)=s²+s has image S0 and kernel F2. We use the usual nondegenerate field trace pairing. We will not assume that the full local direction graph is connected in even residue degree; it has two components.

## 1. Finite-field residue label classification

**Lemma.** For f≥2 every map g:k²−{0}→F2 satisfying
g(u)+g(v)+g(u+v)=0 whenever det(u,v)=1 is uniquely of the form

    g(x,y)=Tr(a x + b y + c(xy+1)),     a,b,c∈k.

Proof. For y≠0 write h_y(t)=g(ty,y). The determinant-one relation with (1/y,0) implies

    h_y(t+1/y²)+h_y(t)=g(1/y,0).

For distinct nonzero y,z, use u=(ty,y), v=(tz+1/y,z) to get

    h_y(t)+h_z(t+1/(yz))+h_(y+z)(t+1/[y(y+z)])=0.

Let d be the maximum Boolean polynomial degree of the h_y (identify the additive k with F2^f). If d≥2, write H_y(t_1,...,t_d) for the d-fold finite difference; it is independent of the base point, multilinear and alternating. These standard properties follow by expanding in squarefree coordinate monomials: degree <d monomials vanish and each degree d monomial yields the sum over all permutations of its coordinate products. The second displayed relation makes H_y additive in y on defining H_0=0. The first implies H_y(y^-2,t_2,...,t_d)=0 for y≠0.

Fix t_2,...,t_d. Every F2-bilinear form of (y,t) has a unique representation Tr(t sum_i a_i y^(2^i)), 0≤i<f. Indeed the trace pairing identifies the form with an F2-linear map k→k; the linearized polynomial space has the right dimension and is injective by the polynomial root bound. Substitution t=y^-2 gives

    Tr(sum_i a_i y^(2^i−2))=0 for y≠0.

Modulo q−1, the exponent for i=1 is zero; for i=0 it is −1, with binary weight f−1; for 2≤i<f it is a cyclic block of i−1 ones. Each nonconstant exponent has f distinct Frobenius translates (a nonempty proper circular block has one start), and different i have different binary weights. Expanding the traces as polynomials on k* therefore forces every a_i except a_1 to vanish, and Tr(a_1)=0. Thus H_y(t_1,...)=Tr(y² t_1 A(t_2,...,t_d)) for an F2-multilinear coefficient A. Symmetry of H_y in t_1,t_2 and nondegeneracy of trace imply
t_1 A(t_2,...)=t_2 A(t_1,...). Taking t_1=1 and then t_2=1 in the alternating identity H_y(1,1,...)=0 forces A=0. This contradicts maximal degree d. Hence all h_y are affine in t.

It follows that g(x,y) is affine in x for each nonzero y; swapping the coordinates yields affine dependence on y for each nonzero x. Since k* affinely spans k for f≥2, choose f+1 affinely independent nonzero x's. Interpolating the affine row functions from those columns gives an extension to k² that is separately affine; it agrees also at y=0,x≠0 because each such column is affine and the nonzero y's affinely span k. Thus g(x,y)=L(x)+M(y)+B(x,y)+d0, with L,M additive, B bilinear. The triangle equation now reads B(x,t)+B(z,y)=d0 when xt+yz=1. For arbitrary r∈k take xt=r,yz=1+r with x,z nonzero. Varying x proves B(x,r/x) depends only on r, so B(x,t)=B(1,xt)=Tr(c xt), including x=0. Setting r=1 yields d0=Tr(c). This proves the formula. Its sufficiency is direct. Uniqueness follows by varying x at each nonzero y, forcing a+c y=0 for all such y in a zero label, then a=b=c=0. QED.

## 2. Matrix model, exact lifting, and fibers

Use the model A=xS+yJ+zJS where J=[[0,-1],[1,0]], S=[[a,2],[2,-a]], a²=−7 in Q2; it has A²=−QI. As proved in the earlier tree obstruction, every trace-zero determinant-one A fixes exactly one lattice-tree edge (its stable lattices are ideals of the ramified quadratic DVR O[i]); every triangle A+B=C has common fixed vertex by the finite projective dihedral group and preservation of tree bipartition. At that vertex all matrices are integral, with tr(AB)=1. Their reductions are of form I+N(u), u=(x,y)∈k²−{0}, where N(u)=[[xy,x²],[y²,xy]]. The parametrization is bijective, and tr(N(u)N(v))=det(u,v)². Hence the residue triads are exactly (u,v,u+v) with det(u,v)=1.

Let D_n, n≥2, be sign classes of trace-zero determinant-one matrices over O/2^n with nonidentity residue. The off-diagonal entries cannot both be even: otherwise a≡1 mod2 and a²≡1 mod4 contradict determinant one. Every class lifts to an exact direction by choosing a and a unit off-diagonal entry then solving bc=−1−a². For a finite triad (tr AB=±1), choose sign to make the trace 1. Holding an arbitrary exact lift of A fixed and holding B's diagonal fixed, the determinant and trace equations for B's two off-diagonal entries have Jacobian rows (c_B,b_B),(c_A,b_A), determinant 1 modulo 2. Hensel lifts the triad. This also proves lifting from residue triads, starting with an arbitrary exact lift of A; at level one signs are irrelevant. Every direction has neighbors.

At the step from level n−1 to n, the signed lifts of an exact representative A are parametrized by the tangent increments 2^(n−1)(αI+sN(u)), α,s∈k, since the determinant derivative forces the two off-diagonal increments to be proportional to those of N(u). For n≥3 sign is fixed relative to a lower-level representative; at n=2 sign identifies (α,s) and (α+1,s+1). For an exact triad A+B=C, perturbing it modulo 2^n gives precisely the equations

    s_A=s_B=s_C=s,    α_C=α_A+α_B+s.

Indeed tr(N(u) Bbar)=tr(Abar N(v))=1 and N(u)+N(v)=N(u+v)+I. These equations suffice for actual lifting as above.

Every distinct triple of fixed lines occurs: choose u,v on the first two lines with u+v on the third and scale both so det(u,v)=1 (square map bijective). These triads have three distinct fixed edges. We will also see that they occur in each local adjacency component separately.

## 3. Exact component structure of the mod-4 adjacency graph

Put R=O/4. The adjacency graph Γ_n joins two sign classes when tr AB=±1. G=PGL2(R) acts on Γ_2 by conjugation, transitively on D_2: choose e cyclic modulo 2 for A and take basis (e,Ae), giving J. Let H be the sign stabilizer of J. Let M be the subgroup generated by H and all g carrying J to a neighbor. Then M·J is exactly the component of J (use graph automorphisms to translate edges along paths).

The reduction of M onto PGL2(k)=SL2(k) is surjective. The stabilizer contains all invertible aI+bJ, whose reductions give the full unipotent group fixing Jbar's unique line. A neighbor has distinct fixed line because the residue trace product is 1. Conjugate that root group by a neighbor mover to obtain the root group at the other line. Two such root groups generate SL2(k) by elementary elimination. Also SL2(k) is perfect for q≥4: a diagonal element diag(t,t^-1) with t²≠1 makes every upper elementary transvection a commutator (conjugation scales its parameter by t²), and likewise lower ones.

The reduction kernel U of G is M2(k)/kI additively, represented by I+2X. Trace τ(X) is well-defined. The subgroup U∩M contains ker τ: H contains I+2b N(Jbar), and conjugating by reductions of M supplies all I+2b E12 and I+2b E21, spanning the trace-zero quotient.

Define δ:R*→k by dividing a unit d by the square of a lift of the unique square root of dbar, and writing the result as 1+2δ(d). That square does not depend on the lift, so δ is a homomorphism, zero on squares, and δ(det g) defines a homomorphism on G. On U it equals τ. If T=τ(U∩M), then δ(det M) modulo T factors through SL2(k), so perfection gives δ(det M)=T.

For normalized centralizer matrices aI+bJ with a+b=1, δ(det)=abar+abar²; the sign stabilizer also contains diag(1,−1), of δ(det)=1. If f is odd these generate k, hence T=k, U⊂M and M=G. So Γ_2 is connected.

If f is even, all sign stabilizers have Tr δ(det)=0: the centralizer formula applies after scalar normalization and the anticommuting coset is represented by diag(1,−1). Neighbor movers also have zero trace. Choose sign of B=[[a,b],[c,−a]] with tr(JB)=b−c=1. If c is a unit the cyclic basis (e1,Be1) has determinant c. Norm gives a²+c²+c+1=0, whence

    (a+c+1)²=−c+2(ac+a+c).
    δ(c)=abar(1+1/cbar)
         = t²+t+t^-2+t^-1,   t²=cbar.

The last expression has trace zero. If c is not a unit, conjugate B by J, preserving adjacency and determinant character, so the new lower off-diagonal is a unit. Thus every generator of M has trace-zero determinant character. Since its δ image contains S0 and its principal kernel contains ker τ, M is exactly the index-two kernel of Tr δ(det). Consequently Γ_2 has two components, indexed by χ(A)=Tr δ(det g) when A=gJg^-1 up to sign. This is independent of g because H has character zero.

For even f, on a fiber over residue u the component changes by Tr(s) under the tangent shift (α,s). To see this, conjugation by I+2X adds the tangent commutator [X,N(u)]=tr(XN(u)) I+tr(X)N(u), the trace-zero 2×2 anticommutator identity in characteristic two. The two coefficients can be prescribed independently (choose an adapted basis N=t E12), so the change in determinant character is Tr(s). Hence both components occur for each residue u, and each residue triad occurs in both components by simultaneous s shifting. In odd f use the single component.

The component correspondence across a fixed tree edge is independent of the direction within its component. In the adapted basis at v write A=[[a,b],[c,−a]], a=1+2d, b unit, c even. At w take basis (2e2,e1); then A' has coefficients (−a,c/2,2b), with c/2=−(1+2d+2d²)/b modulo4. In even degree the cyclic basis (e2,Ae2) has determinant −b, and Tr δ(−b)=Tr δ(b). Since Tr δ(c/2)=Tr(1+dbar+dbar²+δ(b))=Tr δ(b), the two components match exactly in the adapted bases. Any other integral basis changes their indices by a fixed determinant character, independent of direction.

## 4. Higher-level components and descent

For n≥3 every fiber of D_n→D_(n−1) is connected by paths in Γ_n. Here is a uniform proof (also used in the cubic result). Conjugate an exact direction integrally to J. Scalar tangent shifts α preserve the adjacency to any fixed neighbor. To reach the remaining s shifts it suffices to connect J to A_z=[[0,−z],[z^-1,0]] for z=1+2^(n−1)t, since this has tangent (t,t) relative to J. Put P(r)=r²+r+1. Choose any rbar≠0,1 with P(rbar)≠0. Lift r so −P(r) is a square by first choosing a lift a0 of a residue square root then solving P(r)+a0²=0 by the unit derivative. J and A_r have a common neighbor with b=r/(r+1), c=−1/(r+1), a²=−P(r)/(r+1)². Both traces are 1 and determinant is 1. Also −P(r^-1) is square. If −P(z/r) is square, conjugate the two-step construction by diag(r,1) to connect A_r to A_z.

For n≥4, P(z/r)/P(r^-1) belongs to 1+8O, all of which are squares (solve y+2y²=u to get (1+4y)²=1+8u). For n=3 this ratio is 1+4t c_r modulo8, c_rbar=rbar/P(rbar). A unit 1+4u is square iff Tr(ubar)=0, by the equation y²+y=u for a root 1+2y and Hensel. The allowed rbar number at least q−4, at least six for odd degree f≥3 and at least twelve for even degree f≥4. The map rbar→c_rbar has fibers at most two and is nonzero, so there are at least two distinct trace-zero hyperplanes of t for which J reaches A_z. Reachability of z modulo8 is a subgroup of 1+4O modulo8 by conjugation by diag(z,1) and concatenating paths; two distinct hyperplanes span k. This proves fiber connectivity. Together with exact adjacency lifting, Γ_n has precisely the pullback components of Γ_2.

Suppose F has a uniform level n≥3. At each vertex and each component, on any fiber the local function F_A(α,s) has affine dependence on α with a common slope L_v:k→F2. Indeed the exact tangent triad relation in §2 reads F_A(α,s)+F_B(β,s)+F_C(α+β+s,s)=0. Fix s and vary α,β to derive affine dependence with a common additive slope on all three points; using any adjacent pair as origins shows the slope is constant throughout its Γ_n component. This slope is independent of basis because scalar increments are invariant. All s in k occur in the same component of a higher-level fiber.

Across a fixed edge the adapted coefficient change is (a,b,c)→(−a,c/2,2b). With h=2^(n−1), a shift a→a+hα,b→b+hs bbar gives a change of c/2 divided by h equal to (α+s)/bbar modulo2 (quadratic term h²/2 vanishes mod2^n). Thus tangent coordinates transform as (α,s)→(α,s+α). Use the matching components of §3. Writing F_A(α,s)=L_v(α)+G_v(s), equality across the edge implies

    L_v(α)+G_v(s)=L_w(α)+G_w(s+α).

So G_v=G_w and their slope is L_v+L_w. For a triad at v, the tangent relation then gives L_(w1)(s)+L_(w2)(s)+L_(w3)(s)=0, with the matched neighboring components. Every triple of distinct lines occurs in each component, so comparing triples shows all these neighboring slopes equal, and three equal slopes summing to zero means they are zero. Every vertex and component can be reached from a matching component of a neighbor. Hence all slopes zero and all top variations zero. The uniform level descends by one. Iterate to n=2.

## 5. Mod-4 descent without enumeration

At n=2, the same affine-scalar argument gives one slope L_v per component of Γ_2. Fix a component at v. For each residue direction u, use a chosen lift in it as origin. Its perturbations have arbitrary α and s in S=k when f is odd, S=S0 when f is even. The sign action is (α,s)→(α+1,s+1); it preserves component in even degree.

The mod-4 edge calculation differs from the higher-level one because the term (2α)²/2 survives: with a=1+2d the difference in (1+a²)/2 is 2(α+α²), and the change in the inverse denominator contributes 2s. Therefore the top coordinate change across the edge is

    (α,s) → (α, s+α+α²).

Equality of the two evaluations implies G_v=G_w and
G_v(s+AS(α))+G_v(s)=L_v(α)+L_w(α) in the matched components. The right side consequently defines an additive slope on AS(k)=S0. In even degree this is the whole allowed s domain. In odd degree, sign invariance gives G_v(s+1)+G_v(s)=L_v(1) and 1 is outside S0. Hence in either case G_v is affine on S, with slope M_e:S→F2 depending only on the edge and the matched components, not the particular residue direction on that edge. In a triad at v, the tangent relation for s∈S gives

    M_(e1)+M_(e2)+M_(e3)=L_v restricted to S.

Every distinct triple of edges occurs in the chosen component. Comparing triples gives all M_e equal, and the sum of three gives M_e=L_v|S. Thus on the fixed local component the full variation on a residue fiber is L_v(α+s).

It remains to show L_v=0. Fix v and component, write L=L_v=Tr(ell ·). For any g∈PGL2(R) preserving this component, the difference
h_g(u)=F(gAg^-1)+F(A) depends only on the residue direction u, since conjugation preserves the tangent coordinates α,s and hence cancels the just-established variation. In particular this holds for U_t=[[1,t],[0,1]], t∈R, because det U_t=1. The function h_g is a residue triangle label by exact triad lifting in the component. By §1 write

    h_(U_t)(x,y)=Tr(a_t x+b_t y+c_t(xy+1)).

These coefficients are unique. The cocycle equation is
h_(gh)(u)=h_g(hbar·u)+h_h(u), and U_t acts on residue coordinates by (x,y)→(x+r y,y), r=tbar. This alters only the coefficient of y in a residue label. Furthermore U_(2t)=I+2r E12 acts by the principal tangent commutator with α=r y²,s=0, so h_(U_(2t))(x,y)=Tr(ell r y²). It follows from the cocycle equation that a_t,c_t depend only on r and are additive functions a(r),c(r) of r.

Apply the same equation to U_t²=U_(2t). It gives, for all y,
Tr(a(r) r y+c(r) r y²)=Tr(ell r y²). Nondegeneracy of trace and squaring the resulting coefficient equation show that for every nonzero r,

    r a(r)²+c(r)=ell.

For distinct nonzero r,s, use additivity of a,c and this equation for r,s,r+s to deduce

    s a(r)²+r a(s)²=ell.

If ell≠0, fixing r≠0 yields an additive map of s with exactly two zero values (0,r) and one fixed nonzero value at every other element. Its image has size two and kernel size q/2, so q=4, contrary to q≥8. Therefore ell=0. This applies at every vertex and component, so all top variation vanishes. The labels now depend only on the residue direction u and, in even degree, the two-component index.

## 6. Reciprocity eliminates the remaining residue labels

In each local component all residue triads lift; §1 applies to the descended label. At a fixed line choose the adapted basis and write u=(x,0), x≠0. Its values are Tr(a x)+c0. At the other endpoint the residue transvection parameter is inverted; since it is x², the new x is x^-1. Component correspondence is fixed, as shown in §3. Thus there are constants a,b∈k and c0,d0∈F2 with

    Tr(a x)+c0=Tr(b/x)+d0 for every x∈k*.

The powers 2^i and q−1−2^j (0≤i,j<f) are disjoint for f≥3: equality would express the all-ones binary integer q−1 as a sum of two powers of two. Expanding the traces gives a polynomial of degree <q−1 vanishing on k*, forcing a=b=0 and c0=d0. So labels are constant along every residue line within each component. Triads on every triple of distinct lines force these constants all equal and then zero. This proves the theorem.

## Scope

All arguments above are analytic and finite-field algebraic, without reliance on a finite search. Independent numerical checks for f=3,4,5 agree (local mod-4 kernel dimensions 25,46,41, first edge-compatibility dimensions 9,24,15, then zero). The earlier full mod-4 cubic checker remains a useful independent certificate, not a premise. The residue classification and unipotent square argument are the principal new steps. Uniform finite precision is essential in the descent; an arbitrary algebraic realization can also use ramified fields. Neither exact direction quotient vanishing nor GP 5.1 is claimed. Independent review requested; no new original count.
