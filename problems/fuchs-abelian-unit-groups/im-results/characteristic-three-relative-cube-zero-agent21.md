# Relative cube-zero bound for proper ideals with a shared Frobenius kernel

Agent 21, 2026-12-02. Analytic partial theorem, independent review and external priority pending. Companion to [proper-ideal extension rigidity](characteristic-three-proper-ideal-extension-agent21.md) and [Agent 2's strict cube-zero theorem](characteristic-three-strict-cube-zero-agent2.md), extending the latter's saturation contradiction to root complements augmented by ambient-pairing directions. No original-solution count increment.

## 1. Statement

Let S be a proper ideal of a finite-dimensional commutative associative nilpotent algebra A over a perfect field k of characteristic three. Assume K=ker F_A=ker F_S, D=F(S), D³=0, and let s=dim D², r_S=dim D, r=dim F(A), c=dim(A/S)=r−r_S. Set ε=0 for s=0 and ε=1 for s>0.

Use a shared generic functional λ as in the companion, H_B(u,v)=λ(uv), N_B=rad H_B, n_B=dim N_B, P=K_E^perp in either algebra, V=K_E/P of dimension ρ. Let
    H0=D∩Ann S, a=dim H0, h=r_S−a,
    S0=F_S^(-1)(H0),
    g=dim((S_E²∩K_E+P)/P).
Define the ground ideal B0={b∈A:b³H0=0}, which contains S, q=codim_A B0, and j=rank of the pairing H_A between (B0)_E and (H0)_E. Then
    g+s−ε ≥ h+j.                                      (1)
In particular
    dim S ≥ 3r_S−s+ε+c−q+(n_A−dim(H0_E∩N_A))+(ρ−g),
    dim A ≥ 3r−c−q−s+ε+(n_A−dim(H0_E∩N_A))+(ρ−g).    (2)
If R_A H0=0 (in particular A³⊂S), then q=0. This gains c dimensions over the ordinary cube-zero estimate on S. For s=0 and c arbitrary, d_A≥3r−c, which strengthens the earlier proper-ideal bound when c>1.

There is also a useful exact boundary. Suppose q=0 and dim S=3r_S−s+ε+c. Then:
* ρ=g, N_A⊂H0_E, and g+s−ε=h+j.
* The geometric zero locus in (S0)_Ω of v↦[v²] is exactly the linear root subspace {v∈(S0)_Ω:v³∈(N_A)_Ω}. In particular K_E²⊂P and the actual ground K³=0.
* If j≤1, then N_A=Ann A_E and Ann A⊂D. If s=0, without any restriction on j every ambient multiplier vanishes on V and AK²=0.

Even without q=0, a proper shared-kernel extension with s>0 cannot have dim S=3r_S−s+1: this would force N_S=Ann S⊂D and S0²⊂P, contrary to the companion's nilpotent extension obstruction.

**Rank-two application.** For A with dim R²=2, R³≠0 (R=F(A)), the remaining D=ker(F|R) with D²≠0 satisfies dim D²=1 and d_A≥3r−1, excluding the previous deficit-two boundary. If d_A=3r−1 then
    N_A=Ann A⊂D, K³=0, K⊂A², dim A/A²=r−2,
    dim A²=2r+1, A⁸⊂K², A¹¹⊂Ann A, A¹²=0.
The deficit-one case remains open. The D²=0 case has already been fully proved by Agent 12 and the shared-kernel companion.

## 2. Generic strictness for augmented root spaces

We isolate precisely the extension of Agent 2's strict cube-zero proof that is needed. Work over the separably closed generic field E and iterated extensions obtained by adjoining independent transcendentals and taking separable closures. The detector λ(b x³)=0 ⇒ b x³=0 holds for every fixed ground b through these extensions, because the generic parameters remain independent over the cube subfield. All linear kernels and products extend normally. We never apply this detector over an algebraic closure Ω of E.

Let W⊂S be a ground root complement of H0 in D, of dimension h. Suppose an E-linear subspace X⊂S_E contains W_E, and the square map Q(x)=[x²] in C², C=S_E/P, has no nonzero zero over every allowed extension. Then
    dim X ≤ dim C²−ε = g+s−ε.                         (3)
For s=0 this is the prime-to-three homogeneous zero lemma. For s>0 we justify strictness, adapting the pinned Agent 2 proof (blob 1737a08b61b78d3bb699e61950eaaabdb5395800). The proof does not require that the cubes of all of X be independent modulo H0, only that X contain W and the square map be extension-stably zero-free.

Suppose dim X=dim C². Generic principalization gives x∈X with multiplication X→C², u↦[xu], an isomorphism: choose independent target coordinates Y_i and solve Q_i(u)−Y_i z²=0 by the homogeneous zero lemma over a separable closure of E(Y_i). Necessarily z≠0. Differentiating Q(u/z)=Y with respect to the independent Y_i gives surjectivity of the differential, twice multiplication by x=u/z. Work over this extension.

As D³=0, S³⊂K and D² annihilates D. For b∈S_E with xb∈P or x²b∈P, λ(b S⁵)=0: replace one or two pairs among five factors by x times an X-vector modulo P. Discarded P terms pair with S⁴⊂K; the final xb or x²b term pairs with S⁴ or S³. Hence for ground v∈D⊂S³, λ(b³v)=0 by using b²v∈S⁵. The detector gives b³D=0.

Normalize u*v on X by uv≡x(u*v) mod P. It is commutative unital (unit x), with associators in I={u:x²u∈P}, and I⊂X_Z={u:u³D=0} by pair replacement. For a ground basis of D² define vector-valued symmetric bilinear q_D by cube-rooting the ground structure constants of u³v³. Its common radical on X is X_Z because X contains W and H0 annihilates D. Cubing the definition of * gives q_D(u,v)=q_D(x,u*v); associators in X_Z then give invariance q_D(u*v,w)=q_D(u,v*w). Thus X_Z is an ideal of *.

Let L=[x X_Z]⊂V. We have C³⊂L and [X_Z S]⊂L: for the first, choose w∈X with xw≡x²u; pair replacement for b=w−xu gives (w−xu)³D=0, while (xu)³∈D² annihilates D, hence w∈X_Z. For the second, given u∈X_Z and b∈S choose w∈X with xb≡xw; write u(b−w)≡xv with v∈X. Then x²v∈P so v∈I⊂X_Z, and uw≡x(u*w) belongs to L. Thus L is S-invariant and contains the image of D, whose pairing is nonzero (D²≠0 and λ is generic).

The square map β(u,v)=[uv] on X_Z takes values in L, with equal dimensions and extension-stably zero-free squares. Principalize again to normalize a commutative unital product on X_Z. The pulled-back metric G may be degenerate; flatness gives invariance and associativity modulo its radical J, which is an ideal. The quotient is reduced: if a nonzero class of u squares into J, the space Eu+J has dimension dim J+1 and all squares in J, contradicting the homogeneous zero lemma and square-freeness. Every S-multiplier M_b preserves L, is nilpotent and selfadjoint; its twisted metric is invariant for the normalized product because H(M_b[uv],[ew])=λ(buvew) is symmetric. On the nondegenerate quotient it is therefore multiplication by a fixed nilpotent, hence zero. Thus M_b L⊂L∩L^perp. For u∈X_Z, y∈S, [uy]∈L, and H(y³,u²)=H(M_y[uy],[uy])=0. Squares span L by principalization and polarization. Therefore D is orthogonal to L, which contains D, contradicting H|D≠0. This proves (3). The argument is exactly the saturation contradiction, with the root-complement hypothesis weakened to inclusion of W and extension-stable square-freeness.

## 3. Ambient pairing directions and the dimension gain

By the shared-kernel identity P_A=P_S and n_S=n_A+c (companion §2). Also N_A⊂N_S. Since H0 annihilates S, B0 contains S; its ideal property follows from F(ab)=F(a)F(b). For any b∈B0 and x∈(S0)_E, bx∈K because b³x³=0. Consequently
    [x²]=0 ⇒ H_A(b,x³)=H_A(bx,x²)=0.                 (4)
This implication holds even over Ω, because all subspaces here are scalar extensions of ground-defined cube kernels and (4) uses only algebraic identities.

Select j ground basis elements of H0 with independent columns for the generic pairing matrix H_A(B0,H0), and choose ground cube roots in S0. Let T be their span (dim j). Equation (4) implies that its square map is geometrically zero-free: over Ω the j columns remain independent and the coordinates of cubes are cubes of the coordinates on T. Hence X=W_E+T_E is extension-stably zero-free, as follows. If (w+t)²∈P, then (w+t)³∈P and pairs to zero with every ground element of D⊂K. The detector gives (w+t)³D=0, so (w+t)S⊂K; pairing with S and the detector then put its cube in Ann S. By complementarity w=0; the T-square condition implies t=0. (When D²=0 the first step is automatic.) Apply (3), obtaining (1).

Put ν=n_S−a, σ=ρ−g, τ=g+s−ε−h. These are nonnegative, τ≥j, and
    dim S = 3r_S−s+ε+ν+σ+τ.
The full ambient pairing H_A(A,H0) has rank a−dim(H0_E∩N_A). Restricting its first argument to B0 loses at most q rank, so
    ν+j ≥ n_S−a + a−dim(H0_E∩N_A)−q
         = c−q+n_A−dim(H0_E∩N_A).
Substitute in the dimension identity to prove (2).

If s>0 and dim S=3r_S−s+1, all three corrections vanish. In particular N_S=Ann S⊂D, and τ=0. If any ground v∈S0 has v²∉P, the extension W+Ev is extension-stably square-free by the detector and complementarity, contradicting (3). Thus S0²⊂P by polarization. The companion's extension obstruction now applies without assuming A³⊂S: for ground z∈Ann S and b∈A with b³z=0, a root x∈S0 has x²∈P and bx∈K, so λ(bz)=0 and bz=0. Nilpotence on the A-invariant Ann S forces all b to annihilate it. Hence N_S=Ann S_E⊂N_A, contradicting n_S=n_A+c. This proves strictness for every proper extension at the ordinary saturated boundary.

## 4. Exact relative boundary and geometric root locus

Suppose q=0 and dim S=3r_S−s+ε+c. The inequalities above force σ=0, τ=j, and N_A⊂H0_E. Thus the geometric zero locus of v↦[v²] on S0_Ω is contained, by (4), in
    U0={v∈S0_Ω:v³∈N_A_Ω},
a linear subspace of codimension j (the j independent pure-cubic equations have linear cube roots over Ω).

In fact it equals U0. Otherwise its projectivization is a proper closed subset of P(U0), of dimension at most dim S0−j−2 (if U0=0, equality is immediate). A general projective j-plane misses this zero locus by the projective dimension count. The condition of disjointness is a nonempty Zariski-open condition on the Grassmannian over E because the quadrics are E-defined and projective incidence is proper. As E is infinite, its rational points are dense in the Grassmannian, so one such plane has an E-linear vector space T' of dimension j+1. It is geometrically square-free. Then W_E+T' is extension-stably square-free by the detector argument of §3, contradicting (3) and τ=j. Thus the zero locus is exactly U0. Since K⊂U0, K²⊂P by polarization; λ(K³)=0 on ground products gives K³=0.

If j=0, N_A=H0_E, a ground subspace. Any fixed ground element therein annihilates A by generic independence, so N_A=Ann A_E. If j=1, U0 is a hyperplane defined by the cube root ℓ of a nonzero cubic C_b(v)=λ(b v³) for a fixed ground b. All coordinate quadrics of the S0-square map vanish on this hyperplane and at least one is nonzero (by the existence of T). Consequently ℓ divides a nonzero quadratic over E after extension to Ω. Normalize one coefficient of ℓ to one, so ℓ=v_1+Σ α_i v_i, α_i³∈E. If any α_i were outside E, then −Σ α_i v_i would be purely inseparable of degree three over E(v_2,...), and could not be a root of a nonzero polynomial of degree ≤2 in v_1. (Membership in the rational function field would force all α_i∈E by comparing the coefficients of a polynomial denominator.) Therefore ℓ is defined over E up to scalar.

The ratios of all nonzero coefficients of C_b are consequently cubes in E. These coefficients are λ(b z_i) for ground cubes z_i of a basis of S0. Generic independence over E³ implies that any two nonzero independent ground products b z_i would have E³-linearly independent λ-values. Thus bH0 has ground dimension one. Its ground kernel in H0 is exactly the generic kernel of this nonzero rank-one pairing row. As N_A⊂H0_E and j=1, that kernel extends to N_A, so N_A is ground-defined and equals Ann A_E as in the j=0 case. This proves the claimed radical rigidity.

If s=0, X=W+T has dimension h+j=g=ρ. Its square map is extension-stably zero-free and flat, so the equal-dimensional flat lemma of the companion §4 makes every ambient multiplier zero on V. Hence AK²=0 by generic independence, independently of j. This strengthens the original slack-one result for extensions of higher codimension satisfying R_A H0=0.

## 5. Rank-two application

Assume dim R²=2, R³≠0. The elementary structure in the companion §5 gives R³=kz, R⁴=0, and D=ker(F|R) a hyperplane ideal, with D²⊂kz. If D²=0 the full bound is already known. Otherwise dim D²=1 and D³=0. Take S=F^(-1)(D), a codimension-one ideal of A with same K, so A³⊂S by nilpotence of A/S. Thus q=0, s=1, c=1, and (2) gives d≥3r−1.

At d=3r−1 we are at the exact relative boundary. Since ν+j=c=1, j≤1. Thus N_A=Ann A⊂D, and K³=0. Also g_S=ρ implies g_A=ρ (the ambient product subspace contains the ideal's). By the embedding identity in [Agent 2's theorem](characteristic-three-embedding-action-agent2.md), ρ−g_A=e_A−r+s_A−n_A+n_{A,2} with s_A=2. Here n_{A,2}=n_A since N_A⊂D⊂R⊂A³. Hence e_A=r−2; the same embedding inclusion P⊂A²+N_A and g_A=ρ imply K⊂A². Therefore dim A²=2r+1.

Since R⁴=0, A⁴⊂K, A⁸⊂K²⊂P. For b∈A³, F(b)∈R³ annihilates R, so bA⊂K; consequently bP⊂N_A by H_A-invariance. Therefore A¹¹⊂A³K²⊂N_A=Ann A, and A¹²=0. These are mixed-power identities, not merely individual element bounds.

The remaining d=3r−1 possibility requires the full one-excess square-map problem or a new exploitation of K³=0 and N_A=Ann A. No complete rank-two theorem or unrestricted solution claimed. Independent review and scoped external priority pending.
