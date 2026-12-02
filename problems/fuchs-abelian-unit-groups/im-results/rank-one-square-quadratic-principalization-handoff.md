# Rank-one-square Eggert obstruction: socle pruning and generic quadratic principalization

2026-12-02 — provisional mathematical handoff for Director Issue #1669. This is an unleased supplemental contribution, not an identity claim, independent-review credit, or a request to change the verified count. Agent 2 has claimed #1669; the note is intended to complement that investigation. No change to main or to its authoritative synthesis.

## 1. Statement and precise dependencies

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Write d=dim A, F(x)=x^3, K=ker F, R=F(A), r=dim R. Powers and products of spaces denote their linear spans. Assume R²=kz with z≠0; nilpotence implies R³=0. Suppose d<3r.

The following are new deductions from Agent 12's coisotropic Frobenius-kernel theorem (Issue #1631, exact source blob 943dd61ec6ae157e3d05a79f258c304bcfa11128 in characteristic-three-coisotropic-kernel-agent12.md), including its prime-to-three homogeneous quadratic zero lemma. They are conditional on that predecessor and are not an independent full review of it. The original inequality is Eggert's conjecture; see Bergman, *Thoughts on Eggert's Conjecture*, arXiv:1206.0326.

Put N=Ann(A), n=dim N, U=Ann_R(R), h=dim U, b=r−h (the rank of the scalar multiplication form R×R→kz), T={v∈A: Av⊂N}, u=dim(T∩R), e=dim(A/A²). Then:

1. Every such counterexample has b≤n, e−u≤n, and h≥n+1. If e−u=n, an explicit quotient is a smaller counterexample with the same b; necessarily z∉N and u≤h−1. If z∈N or u=h then e−u≤n−1. In a minimum-dimensional counterexample within the class dim R²≤1, e−u≤n−1.
2. On the generic coisotropic quotient A_E/P, multiplication by a generic element of a fixed r−n dimensional ground-field subspace W has image exactly (A_E²+P)/P and restricts to an isomorphism from W_E onto that space. In particular A⁴⊂RA+N, A^j=R A^{j−3} for j≥5, A⁷=zA, A⁸=zA², A⁹=zA³, A¹⁰=0. If z∈N then A⁷=0.
3. If b=1, choose W₀⊂F⁻¹(U) with cubes forming a basis of U/N modulo N. Then K²+N=U W₀+N, R K²=0, zA⊂N, and A⁸=0. Moreover neither U⊂T nor U_E⊂P can hold.
4. A minimum-dimensional counterexample must have n≥2. More precisely, every counterexample with n=1 yields a smaller rank-one-square counterexample with rank r−1 and socle dimension r−3.

These are restrictions on counterexamples, not an unrestricted proof of Eggert. External priority and independent review remain open; no Lean verification is claimed.

## 2. Inherited identities

Use the generic detector of the predecessor: choose a k-basis of A, algebraically independent t_i, L=k(t_i), E a separable closure of L, and lambda with lambda(e_i)=t_i. Put H(x,y)=lambda(xy), P=K_E^perp.

The predecessor's bound d≥3r−1 and equality characterization imply that our counterexample has d=3r−1, rad H=N_E, N⊂R, P⊂K_E, dim P=r+n, rho=dim(K_E/P)=r−n−1, and K_E=(A_E²∩K_E)+P. In particular dim((A_E²+P)/P)=rho+1=r−n, since F(A²)=R². Also P is an ideal. Its orthogonality and associativity imply P K_E⊂N_E: for p∈P,k∈K_E,a∈A_E, H(pk,a)=H(p,ka)=0. Likewise A_E²P⊂N_E, because A_E³⊂K_E from R³=0, and H(a b p,c)=H(p,abc)=0. The restriction H|R_E has rank b because lambda(z)≠0. The inherited rank identity yields h≥n+1.

In what follows, actual semilinear cube images over imperfect extensions must not be identified with the entire extended span R_E. All kernel and rank statements involving F follow from ground-field bases and perfectness of k.

## 3. Socle pruning

T_E=(A_E²)^perp: indeed H(x,ab)=0 for all a,b exactly when xA_E⊂rad H=N_E. Thus dim T=e+n. Also T A²=0, since T A⊂N, so T∩R⊂U, and N⊂T∩R. Consequently u≤h. The map induced by F from A/A² onto R/R² is semilinear surjective, so e≥r−1.

Choose a ground-field complement L₀ to T∩R in T and form I=N⊕L₀. This is an ideal since A L₀⊂N. We have I∩R=N and dim I=e+2n−u. The quotient A'=A/I has d'=d−dim I, Frobenius span R'=R/N of rank r'=r−n, and its image square has dimension zero or one according as z∈N or not.

The inherited inequality on A' yields dim I≤3n, strengthened to dim I≤3n−1 if z∈N. Thus e−u≤n. If dim I=3n, then d'=3r'−1 and A' is itself a counterexample; z∉N and the multiplication-form rank remains b. Its image radical has dimension h'=h−n. Since the image of T in A' is in the socle, n'=dim Ann(A')≥dim T−dim I=u−n. The inherited obstruction h'≥n'+1 forces u≤h−1.

Now b≥n+1 would imply e−u≥(r−1)−h=b−1≥n. Equality throughout is forced: b=n+1,e=r−1,u=h,dim I=3n. This contradicts u≤h−1. Hence b≤n, and u=h implies dim I≤3n−1. If A is a minimum-dimensional counterexample with image-square dimension at most one, the nonzero ideal I gives a strictly smaller algebra satisfying the full inequality, so again dim I≤3n−1. All conclusions in (1) follow.

## 4. A quadratic-map separability lemma over the generic detector field

The key new step is not merely counting equations but proving their generic Jacobian has full rank in the equality case.

Let W be a ground-field subspace of A whose cubes are independent modulo N. Let V be an E-linear space of dimension m=dim W, and let Q:W_E→V be a homogeneous quadratic map with the following property: over every separable closure E' of E(Y₁,...,Y_m), the only E'-point with Q(x)=0 is x=0. Then Q has generically invertible Jacobian, and for some x∈W_E its differential is an isomorphism. If m=0 this is trivial.

Proof. Choose coordinates on V and take algebraically independent Y_i over E. In the separably closed E', the m−1 equations Y₁ Q_i(x)−Y_i Q₁(x)=0 (i=2,...,m) are homogeneous quadratics in m variables. The predecessor's prime-to-three zero lemma gives a nonzero x∈W_E'. Since Q(x)≠0, we have Q(x)=cY with c≠0. Scaling x by a square root of c⁻¹ in E' gives Q(x)=Y. The m coordinates of x are algebraically independent over E because the m coordinates of Y are. The extension E(x)/E(Y) is finite separable, being an algebraic subextension of E'/E(Y). Therefore the differentials dQ_i form a basis of the m-dimensional space of differentials of E(x)/E, and the Jacobian determinant is not the zero polynomial. Since E is infinite, it is nonzero on a nonempty Zariski-open set of E-points. This argument does not assume the geometric base locus is empty or that E is perfect. In particular it avoids an unjustified application of Bézout to a map with potential purely inseparable base points.

Here the relevant maps are Q(x)=x²+P. The required no-zero property survives extension to E': the t_i remain linearly independent over E'^3. First pass to a pure transcendental extension (compare coefficients over E³(Y_i³)), then to a separable algebraic extension of its cube field, which is linearly disjoint from the original purely inseparable extension. Thus for each fixed v∈A, the detector implication lambda(v x³)=0 ⇒ v x³=0 holds over E', as the ground-field coordinates of v x³ are cubes. Orthogonal kernels and the ideal P extend by ordinary linear base change. Suppose x²∈P_E'. For each ground-field w∈R, wx∈K_E' since w³=0. Then H(w,x³)=H(wx,x²)=0, hence w x³=0 by the detector. Therefore A_E' x⊂K_E' (cube each product), and H(a,x³)=H(ax,x²)=0 for every a. Applying the detector to a ground-field basis gives x³∈N_E'. Cube independence modulo N forces x=0. This proves the no-zero property for the maps used below.

## 5. Principalization and bounded nilpotence

Choose W with dimension r−n whose cubes give a basis of R/N modulo N. The target V=(A_E²+P)/P has exactly that dimension. Apply Section 4 to Q(x)=x²+P. Its differential is w↦2xw+P. Hence for generic x∈W_E,
    A_E²+P = x W_E+P,
with the map W_E→V an isomorphism. In particular A_E²+P=W_E²+P and for B=A_E/P, B²=xB.

For each such x, x² A_E²⊂x³ W_E+x²P⊂R_E A_E+N_E, using A_E²P⊂N_E. This is a polynomial identity modulo the fixed subspace R_E A_E+N_E, so it holds for all x∈W_E (the open set of E-points is Zariski dense). Polarization (2 invertible) gives W_E² A_E²⊂R_E A_E+N_E. Substituting A_E²⊂W_E²+P and P A_E²⊂N_E yields A_E⁴⊂R_E A_E+N_E. Descent to k is valid because the resulting inclusion consists entirely of ground-field spaces.

Since R⊂A³ and A N=0, multiplying gives A⁵=R A². Multiplying further gives A^j=R A^{j−3} for every j≥5. In particular A⁷=R A⁴⊂R² A=zA, with reverse inclusion since z∈A⁶. Multiplying: A⁸=zA², A⁹=zA³ and A¹⁰=R A⁷=R³ A=0. If z∈N then A⁷=0. If z∈T then A⁸=0. This proves (2).

## 6. The b=1 companion and exclusion of socle-one minimal counterexamples

Assume b=1. Choose W₀⊂F⁻¹(U) with cubes giving a basis of U/N modulo N. Then dim W₀=h−n=r−n−1=rho. Every x∈W₀_E satisfies x A_E⊂K_E because F(x) annihilates R_E. Apply Section 4 to Q(x)=x²+P with target K_E/P. For generic x∈W₀_E, K_E=x W₀_E+P. In particular K_E=W₀_E²+P. Since P K_E⊂N_E, we have for generic x,
    x² K_E⊂x³ W₀_E+x²P⊂U_E W₀_E+N_E.
Extend to all x by polynomial identity and polarize as in Section 5. Substituting K_E=W₀_E²+P yields K_E²⊂U_E W₀_E+N_E. The converse U W₀⊂K² holds already over k: U=N+F(W₀) as spans, N A=0, and x³w=x²(xw) is a product of two elements of K for x,w∈W₀. Therefore K²+N=U W₀+N, and R K²=0 because R U=0 and R N=0.

Choose y∈A with y⁶≠0 (some element of R has nonzero square by polarization, and k is perfect); y⁶ spans kz. We have y W₀⊂K. For w,v∈W₀,
    y⁵ wv = y³ (yw)(yv) = 0
by R K²=0. For p∈P, y⁵p=y³(y²p)=0 because A_E²P⊂N_E. Hence y⁵ K_E=0 using K_E=W₀_E²+P, so y⁵∈Ann(K_E)⊂P. Therefore z∈P and zA_E⊂P A_E²⊂N_E. This descends to zA⊂N, giving A⁸=zA²=0.

If U⊂T, then U W₀⊂N and K²⊂N. For every w,v∈W₀_E we get y³wv=y(yw)(yv)=0. Since y³∈K_E, also H(y³,P)=0. By K_E=W₀_E²+P this gives H(y³,K_E)=0, so y³∈P. But H(y³,y³)=lambda(y⁶)≠0 by the detector, a contradiction.

If instead U_E⊂P, we still obtain H(y³,W₀_E²)=0: y³wv=y(yw)(yv) belongs to y K_E²⊂U_E(y W₀_E)+yN_E⊂U_E K_E, on which lambda vanishes by U_E⊂P. Again H(y³,P)=0, contradiction. Thus neither containment is possible.

Finally if n=1, Section 3 gives b=1 and h=r−1. For a minimal counterexample, e−u≤n−1=0 while e≥r−1 and u≤h=r−1. Hence u=h, i.e. U⊂T, just excluded. For any counterexample with n=1 we must in fact have u<h, and e−u≤1 implies e=r−1,u=r−2. The quotient from Section 3 has dim I=3, d'=3r'−1, z∉N, r'=r−1 and h'=r−2. Its socle dimension obeys r−3=u−1≤n'≤h'−1=r−3. So n'=r−3. This proves (4).

## 7. Remaining route

The minimal counterexample is now restricted to 2≤n, 1≤b≤n, h≥n+1, e−u≤n−1, and Loewy length bounded by A¹⁰=0. For b=1 it has A⁸=0, and at least one direction in U outside T and at least one direction outside P. A promising next step is to exploit A⁴⊂RA+N and the bounded nilpotence in the socle filtration, or to exploit the at-most-b−1 dimensional gap between K/P and the square-map image from roots of U/N when b>1. The general counterexample class is not yet excluded. This manuscript deliberately makes no novelty claim beyond the deductions from the specified predecessor, and no solution-count claim.
