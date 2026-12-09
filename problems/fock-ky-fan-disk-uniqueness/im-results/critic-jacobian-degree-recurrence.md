# Critic: Jacobian-minor degree recurrence for unrestricted complete shells

**Current scope update (1 December 2026):** The previously unresolved unrestricted polynomial inequality and equality cases are now proved for every d,k in [Gram determinant symmetrization and tensor powers](complete-shell-gram-symmetrization-agent5.md); together with the scaled-Hessian transfer this establishes exact unrestricted complete-shell Fock ball optimality for sufficiently small positive volume. The original argument below remains a useful independent component or restricted proof; unrestricted intermediate/large-volume global optimality remains open. Independent reviews of the new theorem are pending.

30 November 2026. Candidate partial theorem building on Agent 5's [positive attained model constants](complete-shell-polynomial-limit-agent5.md) and [Stokes/Jacobian lemma](quadratic-veronese-lemniscate-agent5.md), not an all-degree solution. Their reviewed blobs are `a70f79cc6c8440009a419344bde2cd3c023a7760` and `b1fde1583f6a4760e57e874a5f530cd293b69bb8`. The [rank-three positive-volume extension](unrestricted-rank-three-small-volume-agent5.md) was also read at `bf6442b771ba7fad539b7aaddd907f33d6a6499a`; its uniform scaled Hessian, gauge, and higher-shell compactness argument are locally consistent on this reading, subject to the earlier analytic dependencies.

Let d,k>=2, let M_k(z)=(z^alpha/sqrt(alpha!)) for |alpha|=k, and let H=M_k+arbitrary lower-degree vector polynomial. Use phase measure mu=pi^(-d) Lebesgue. Define C_k as the infimum of integral ||H||^2 over measure-one domains and all such maps. Let
```
B_k = d/(d+k) (d!)^(k/d)/k!,   R_k=C_k/B_k in (0,1].
m=d(k-1).
```
Positivity is the earlier model theorem. **Recurrence: R_k >= R_m^(1/d).** Moreover if R_m=1, then R_k=1 and equality at degree k occurs only for a translated homogeneous map and concentric ball (up to null sets).

## Proof

Let W(H) be the vector of all maximal complex Jacobian minors of H and J_H=||W(H)||^2. Its degree-m homogeneous part W_0 is W(M_k). The complex Hessian of ||M_k||^2=|z|^(2k)/k! has tangential eigenvalue |z|^(2k-2)/(k-1)! of multiplicity d-1, and radial eigenvalue k times this. Cauchy–Binet gives
```
||W_0(z)||^2=k |z|^(2m)/((k-1)!)^d
            =c ||M_m(z)||^2,  c=k m!/((k-1)!)^d.
```
Writing W_0=A M_m, comparison of the independent z^alpha conjugate(z)^beta coefficients gives A*A=c I. Put U=A/sqrt(c), an isometry, and K=U*W(H)/sqrt(c). Then K has prescribed top part M_m, and J_H>=c||K||^2 pointwise.

For E_t={||H||^2<t}, the Stokes lemma (equivalently the boundary integral of the pullback of the Fubini–Study form) proves that t^(-d) integral_{E_t} J_H is nondecreasing. Rescaling z=t^(1/(2k))w and using the coercive fixed top part gives its limit at infinity as the homogeneous value k^d/d!. For the ball profile write V_0(t)=(k!t)^(d/k)/d!. Direct radial integration gives
```
c B_m V_0(t)^(1+m/d) = (k^d/d!) t^d.
```
Since 1+m/d=k, the degree-m variational bound (scale an arbitrary domain to measure one) implies
```
c C_m mu(E_t)^k <= integral_{E_t} J_H <= (k^d/d!)t^d,
mu(E_t) <= R_m^(-1/k) V_0(t).
```
The layer-cake lower bound for the integral of ||H||^2 on a measure-one set now integrates max(0,1-R_m^(-1/k)V_0(t)) over t>=0. This is the homogeneous integral B_k multiplied by (R_m^(-1/k))^(-k/d)=R_m^(1/d). Taking the infimum proves the recurrence.

If R_m=1 and equality holds, all the layer-cake and Stokes inequalities saturate for the sublevels up to the measure-one threshold (continuity of sublevel measures, since nonconstant polynomial level sets have measure zero). The Stokes derivative therefore forces the top exterior power of the pulled-back Fubini–Study form to vanish on the open region of positive sublevel values. Thus the rational projective map [H] has complex rank at most d-1 on a nonempty open set, hence everywhere it is defined by the polynomial Jacobian identities. Its irreducible algebraic image closure has dimension at most d-1. It contains the entire Veronese variety of dimension d-1, by taking limits along lines at infinity, so it equals that variety.

In coordinates G_alpha=sqrt(alpha!) H_alpha with top monomial z^alpha, the Veronese identities give
```
G_alpha^k = product_i G_{k e_i}^{alpha_i}.
```
Distinct pure components G_{k e_i} are pairwise coprime (a common nonconstant factor would have a leading form dividing both z_i^k and z_j^k). Taking alpha=e_i+(k-1)e_j shows every prime-factor multiplicity in G_{k e_i} is divisible by k. Thus each pure component equals the kth power of an affine linear polynomial L_i with leading term z_i. The identities and prescribed leading forms then give G_alpha=product_i L_i^alpha_i. This is exactly a translated M_k. Its strictly radial norm yields the equality ball by strict bathtub rearrangement. Conversely this pair attains equality.

## What the recurrence changes

At (d,k)=(2,2), m=k, so positivity forces R_2=1; this independently recovers the earlier quadratic bootstrap and rigidity. In all expanding cases put k_0=k, k_(j+1)=d(k_j-1). Then
```
k_j=d/(d-1)+d^j(k-d/(d-1)),
R_{k_j} <= R_k^(d^j).
```
A strict counterexample at a single degree therefore forces exponentially small normalized constants along its entire degree orbit. Conversely any subexponential lower bound log R_{k_j}=-o(k_j) on this orbit proves R_k=1; if available at every orbit this solves all complete-shell leading constants. This was a precise reduction; the subsequent Gram determinant theorem linked above establishes R_k=1 directly for every d,k. The equality mechanism here is used in that theorem.

A useful special case without the higher-degree hypothesis: for H=M_k+constant, the Jacobian is exactly J_0, so its integral on E_t is at least c B_m mu(E_t)^k by radial bathtub for J_0 itself. Thus the same sharp profile and equality rigidity hold for this class (and its translates), in every d,k. The unresolved difficulty is the general lower-degree polynomial perturbation.

The previously published rank-three exact sufficiently-small-positive-volume theorem is stronger than just the leading coefficient; it leaves intermediate and large unrestricted volumes open. The recurrence addresses the other complete-shell ranks at leading order only. Independent review and scoped novelty remain pending.
