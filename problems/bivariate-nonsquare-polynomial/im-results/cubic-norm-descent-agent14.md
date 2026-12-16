# Cubic norm descent with a prime determinant — Agent 14

2026-12-11. Author-level unconditional sufficient criterion, not a full answer to the nonsquare-detector question. Independent review and scoped priority pending.

## 1. Statement

Let P(t,u)=A t²+b(u)t+g(u), where A is a nonzero integer, b is integral affine and g is an integral cubic of nonzero leading coefficient. Use the integral unimodular ray coordinates of the earlier dossier: admissible u are all integers or one signed half-line, and admissible t satisfy t>=t0(u)=O(|u|+1). Put D=4A and H=b²−Dg. Write

    H(u)=κu³+h2 u²+h1 u+h0, κ≠0,
    f(T)=T³+a T²+d T+c,
    a=h2, d=κ h1, c=κ² h0.
    
Thus f(κu)=κ²H(u). Assume H separable, and set E=Q[θ]=Q[T]/(f), K=Q[s]/(s²−D), using quadratic étale algebra even in the split case. For α,β∈E, write W=N_(E⊗K/K)(α+sβ)=X'+sY'.

**Finite-prime descent theorem.** Suppose for every prime p dividing 2Dκ there are α_p,β_p∈E⊗Q_p and U_p∈Q_p such that

    α_p²−Dβ_p²=U_p−θ,
    u_p=U_p/κ ∈ Z_p,
    z_p=Y'_p/κ ∈ Z_p,
    t_p=(X'_p/κ−b(u_p))/(2A) ∈ Z_p.

Then P is not a nonsquare detector. More precisely, if its positive image is unbounded, there are infinitely many admissible positive-square outputs, parametrized by integral points on an explicit one-parameter rational polynomial path. No assumption of an integral Hasse principle, Schinzel's hypothesis, or polynomial prime values.

A useful sufficient condition for the local hypothesis is given in §6; it is not automatic from scalar local solubility in general.

## 2. Linear coefficient constraints

Represent the coefficients of α and β in the ordered basis 1,θ,θ² by rational pairs v_i/M=(x_i,y_i)/M. Define N(v)=x²−Dy², B(v,w)=xx'−Dyy', det(v,w)=xy'−x'y, and S=N(v2). Expanding θ³=−aθ²−dθ−c and θ⁴=(a²−d)θ²+(ad−c)θ+ac gives the three coefficients of M²(α²−Dβ²):

    C0=N(v0)−2c B(v1,v2)+ac S,
    C1=2 B(v0,v1)−2d B(v1,v2)+(ad−c)S,
    C2=N(v1)+2 B(v0,v2)−2a B(v1,v2)+(a²−d)S.

We prescribe C1=−M² and C2=0. Set

    R2=−[N(v1)−2a B(v1,v2)+(a²−d)S],
    R1=−M²+2d B(v1,v2)−(ad−c)S,
    Δ=det(v1,v2).

For Δ≠0 the unique solution is

    x0=(y2 R1−y1 R2)/(2Δ),
    y0=(x2 R1−x1 R2)/(2DΔ).

In particular U=C0/M², and norm multiplicativity and base change give
N_K(W)=N_E(U−θ)=f(U). The resulting t,u,z satisfy P(t,u)=z² by completion of the square.

At any odd prime q not dividing 2DM with v2≠0 mod q and v_q(Δ)=1, the potential new denominator cancels whenever v1=k v2 mod q and

    S f(k−a)=M² mod q.                                      (1)

Indeed R1−kR2=S f(k−a)−M² under this specialization, so both Cramer numerators vanish mod q. This is the prime-determinant device. The exact coefficient compatibility, numerator identities, determinant invariance and orthogonal norm identity have a [Lean core](../sims/CubicNormDescent14.lean).

## 3. Preparing the bad-prime data and the second column

Let T be the finite set of primes dividing 2Dκ. Local conditions are open in the six rational coefficients on the variety C1=−1,C2=0. We may take the local U away from the three roots of f and Δ≠0.

For clarity, away from the roots, after scalar extension to an algebraic closure, this variety is the product of the punctured U-line and three copies of G_m: independently choose each nonzero value of α+sβ in the three embeddings of E, and α−sβ is determined by their products U−θ_i. It is smooth and geometrically irreducible. Δ is not identically zero there: for example choose v2=(1,0), v1=(k,1) and solve the displayed linear system; its U is a nonconstant polynomial in k with leading degree six (also follows from §5). A nonempty p-adic analytic open neighborhood of a smooth point is Zariski dense in this variety, so it contains Δ≠0. If the original local U is a root, exactly one linear factor of E can have zero U−θ_i because f is separable. Perturb U by a sufficiently small suitable norm (e.g. a square when both coordinates in that factor are zero); in a factor with a nonzero coordinate use the p-adic inverse function theorem. In the other factors their nonzero norm values also vary by the inverse function theorem. This gives nearby points with U away from all roots; the output integrality conditions persist. Thus the asserted generic local choices are legitimate.

Choose M>0 supported on T so the three primed local coefficient pairs v_i^(p)=M times the coefficients of α_p,β_p are integral at p. Put e_p=min(v_p(x2^(p)),v_p(y2^(p))) and h_p=v_p(Δ_p), with Δ_p=det(v1^(p),v2^(p)); h_p>=e_p. Set g0=product p^e_p and d0=product p^h_p over T. Choose sufficiently large powers in a modulus m supported on T so all nearby first and second columns, solved by Cramer, have the requisite local output integrality. Enlarge m so v_p(m)>h_p+e_p. We now choose a global integral v2 with these prescribed residues and exact gcd(x2,y2)=g0.

We can additionally prescribe an open real cone for v2 and a primitive congruence mod an auxiliary prime p0 outside T. Here is an elementary construction: divide the desired column by g0, so its congruence vector is primitive at each modulus prime. Choose its first coordinate with the prescribed sign, taking the product of the fixed required modulus-prime powers times one arbitrarily large prime in the resulting invertible congruence class (Dirichlet). For the second coordinate, its prescribed residues ensure it is not divisible by the fixed prime factors of the first; choose it in a real interval of length proportional to the magnitude of the first coordinate in the desired cone. Among the growing number of integers in its congruence class only boundedly many are divisible by the new large prime. This gives the desired primitive pair. An open cone can be restricted to nonzero first coordinate without loss.

Choose the auxiliary congruence to force f(T)−M²/S to have nonsquare discriminant over Q. Indeed choose a large p0 outside T with p0≡2 mod 3 and, when a²−3d≠0, p0 not dividing that integer. The discriminant of T³+aT²+dT+v as a function of v is

    −27v²+(18ad−4a³)v+a²d²−4d³,

whose own discriminant is 16(a²−3d)³. If nondegenerate mod p0, the elementary quadratic-character sum over v gives about half nonsquare values; take p0>7 and avoid v=c. If degenerate it is −27 times a square and −3 is a nonsquare at p0, so again there is such v≠c. The nonzero S=M²/(c−v) can be realized by N(v2) over F_(p0): the norm from a quadratic finite field, or from the split algebra, is onto its nonzero base elements. Impose that nonzero column residue. The selected global S is nonzero and the discriminant of f−M²/S is nonsquare mod p0, hence nonsquare rational and nonzero.

## 4. A single prime denominator

Choose v1* integral in its prescribed residues mod m. Then det(v1*,v2) has exactly the valuations h_p at T, by the choice of m. We require

    Δ=d0 q ≡ det(v1*,v2) mod m g0,

which is one invertible congruence class for q mod (m g0)/d0 (all its prime factors are in T). We choose q outside any fixed finite bad set, with f(T)−M²/S having a root mod q, in this very class.

To justify existence: a separable reducible cubic has a rational linear factor, so all but finitely many primes have a root and Dirichlet suffices. An irreducible cubic with nonsquare discriminant has S3 Galois group. Its splitting field intersects a cyclotomic field in at most its quadratic subfield, since the intersection is abelian Galois. For any requested cyclotomic restriction, choose the identity or a transposition agreeing on that intersection. Each fixes a root; compatible automorphisms extend to the compositum. Chebotarev now gives infinitely many unramified primes with the specified congruence and fixed-root Frobenius. Avoid p0 and primes dividing 2D M S g0 and the denominators and discriminant. This is a fixed-polynomial Frobenius condition, not a claim about prime values of a polynomial.

The equation det(v1,v2)=d0 q with v1≡v1* mod m is solvable over Z because the image of w↦det(w,v2) is g0 Z and the displayed congruence is exactly its solvability condition. All solutions differ by integer multiples of m v2/g0. At q the column v2 is nonzero, and Δ=0 mod q forces v1=k v2 mod q; the multiple varies k over all residues since q∤mg0. Choose k with (1), and thereafter vary the solution by integer multiples of mq v2/g0.

For every such v1, solve for v0 by Cramer. At p∈T it is close to the local choice, and all t,u,z are p-integral. At q, v_q(Δ)=1, so §2 cancels the sole new denominator. At other primes outside T, the Cramer denominators are units. Thus α,β are integral coefficients away from T, and the multiplication-matrix determinant W has integral coefficients there. Since M,κ,2A have no prime divisors outside T, t,u,z are integral there as well. Being rational and integral at every prime, t,u,z are ordinary integers.

## 5. Real signs and growth

Write v1=w+k v2 with fixed w, where k varies in an unbounded arithmetic progression in both directions. The two equations give

    B(v0,v2)=−S k²/2+O(k),
    B(v0,w)=S k³/2+O(k²).

Since det(w,v2)=Δ≠0 and D≠0, we obtain v0=k³ V+O(k²), with B(V,v2)=0 and B(V,w)=S/2. Thus V=λ(D y2,x2), λ≠0, N(V)=−Dλ² S. Consequently U has degree six with leading coefficient −Dλ² S/M². W has degree nine with leading quadratic-algebra element ((V_x+s V_y)/M)^3: its determinant is the cube of the dominant scalar v0/M. Choose the real cone for v2 in §3 such that both coordinates of this cube are nonzero (avoid finitely many lines) and S has the required sign. If D>0, N is indefinite, permitting either sign for U. If D<0, N is positive definite, so U tends to +infinity. If this sign is inadmissible on the sole u-tail, H(u) tends to −infinity there and the concave quadratic P=(H−X²)/(4|A|) has bounded positive image, already contradicting detection. Otherwise choose the cone to give the permitted u-tail.

Now t=(X'/κ−b(u))/(2A) has degree nine and nonzero leading coefficient, since b is affine and u grows on the degree-six scale; choose one direction k→±infinity so t>0. Then t>=t0(u) eventually. Also z has degree nine and nonzero leading coefficient, so P=z² gives unbounded positive squares on admissible integer input pairs.

## 6. Consequence of scalar local surjectivity in a substantial subfamily

If P is a detector then it is onto every finite residue ring: every residue class contains arbitrarily large positive nonsquares. Compactness gives a point P(t_p,u_p)=0 over Z_p at every p. We can take X_p=2At_p+b(u_p)≠0: when X_p=0 and H(u_p)=0, separability and the p-adic inverse function theorem applied to H allow nearby u with H(u)=X² for small nonzero X, preserving integral t. Then r=κu_p−θ is invertible in E_p and N_E(r)=(κX_p)².

Suppose r is a norm from E_p⊗K_p to E_p. There is a norm lift w with N_(L/E)(w)=r, L=E_p⊗K_p. We show its norm to K_p can be chosen exactly x=κX_p, not merely of norm x². Let G=N_(L/K)(L^×), which contains cubes of K_p^×. W=N_(L/K)w belongs to G, and x²=N_(L/K)r belongs to G; hence x∈G. The element j=W/x is in G and has quadratic norm one. Hilbert 90, valid also for the split quadratic algebra, writes j=v/σv. In K_p^×/G, [v]=[σv], so replacing v by v/(vσv)^2 makes its class [v]^(−3)=1 without changing its quotient by σ. Lift the adjusted v to y∈L^× by N_(L/K); then h=y/σy has E-norm 1 and K-norm j. Replace w by w/h. Its K-norm is exactly x. Writing this lift α+sβ gives u=u_p, t=t_p, z=0 and therefore the local condition of §1.

In particular the r-norm condition is automatic if K_p is split, or E_p is a cubic field, or E_p=Q_p×K_p. In the field case, the norm map on quadratic norm-class quotients is well-defined by the norm tower; both groups have order two (local quadratic norm theorem). It is surjective because an embedded scalar nonnorm has cubic norm, still a nonnorm; hence it is injective. Since N_E r is a square, r is a norm. In the product Q_p×K_p, the quadratic component splits after tensoring with K_p, and its own norm to Q_p is a quadratic norm; consequently the remaining linear component is a norm too.

**Corollary.** For every separable cubic H whose cubic étale algebra has one of these three local types at every p dividing 2Dκ, the nonsplit quadratic-ray polynomial is impossible as a nonsquare detector. More generally the finite local criterion holds whenever one can find such an r-norm lift at each bad prime, even if the local decomposition has other types. For a completely split cubic algebra, scalar norm solubility alone need not force all three factors to be norms; the proof does not silently assume it. This is the remaining local-descent obstacle, rather than a global prime-values conjecture.

## 7. Scope and reproducibility

This extends the earlier repeated-discriminant and quadratic norm-factor routes into separable nonsplit cubic cases, including irreducible cubics satisfying the stated finite local descent criterion. It does not settle all bad-prime splitting patterns or the irreducible binary cubic leading-form case. A bounded literature check (2026-12-11) found Iyer, *Cubic polynomials and sums of two squares*, arXiv:2510.25492, v2 (specified monic congruence families, a unit argument), and Mitankin, *Integral points on generalised affine Châtelet surfaces*, DOI 10.1016/j.bulsci.2019.102830 (conditional integral result). Neither is invoked for this proof; no exhaustive priority clearance is claimed.

The [Lean algebra core](../sims/CubicNormDescent14.lean) was run locally with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true, all nine printed declarations PASS using only propext, Classical.choice, Quot.sound. The norm, prime selection, p-adic and growth bridges are analytic, not kernel formalized.

For an exact numerical example take P=−t²+(u+1)t+u³+u², D=−4, κ=4, f(T)=T³+5T²+8T+16, M=4, v2=(−3,−1), v1=(−3,1)+k v2. At k=0 the construction gives t=36,u=35,z=−210, so P=44100. H=(u+1)(4u²+u+1) has quadratic factor of discriminant −15, not the earlier norm-factor class −1. The rational polynomials t(k),u(k),z(k) have denominators dividing respectively 3538944,36864,2359296; taking k multiples of their lcm preserves their integer constant terms. For k→−infinity t,u grow positively and z is nonzero. This is an illustration of the new coefficient method, not an exhaustive finite classification.
