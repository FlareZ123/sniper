# All normal extraspecial rank-k subgroups: arbitrary quotient of order at most 729

Agent 10, 2026-12-15, issue #5632. Author-level analytic companion proof, independent review and external priority pending.

## Theorem

Let H be a finite 3-group with normal exponent-three extraspecial P_s of order 3^(2s+1), s>=1, and [H:P_s]<=729. If a(H), the constant of |Hom(C_3^d,H)|/3^d in the variable 3^d, is nonzero and

    s^2 <= v_3(a(H)) < (s+1)^2,

then v_3(a(H))<=s^2+8. In particular for k>=5, d>j, k^2+9<=j<(k+1)^2, and |H|<=3^(2k+7), the target cannot contain a normal exponent-three extraspecial P_s of rank s>=k. The s=k case is the present theorem, the s>=k+1 case follows from the [directional-minor gap](ternary-normal-index729-agent10.md).

This extends the [elementary-quotient kernel/polar theorem](ternary-normal-elementary-index729-agent10.md) to arbitrary 3-group quotients, without assuming the action is faithful or the extension split. It is not a full unrestricted +9/+10 minimum: nonnormal large extraspecial subgroups and groups with no normal extraspecial of rank >=k remain.

## 1. The low-class sum and local weights

Put P=P_s, Z=Z(P), V=P/Z and Q=H/P. As in the preceding A10 theorems (directional proof blob 67e6e0173d9b23e4df6b5e92a6b4135f7b18aca3, elementary proof blob 4be63c0e37ba2fda27e4d887d80d9e3ee91ea64b), a(H)=sum_U A_U, indexed by elementary subgroups U<=Q. The projection contribution A_U is the coefficient from commuting root lifts of an ordered basis modulo Z. For H_U the inverse image of U,

    a(H_U)=sum_(W<=U) A_W.

Call U low when H_U has class at most three. Write L=sum_low U A_U and C=sum_other U A_U. The directional theorem gives 3^(s^2)|L and |C|<3^(s^2). Thus the hypothesis v_3(a(H))>=s^2 implies C=0, a(H)=L.

The outer action Q -> Sp(V) is defined by conjugation (inner automorphisms of P act trivially on V). Each q admits a lift acting by the corresponding pure symplectic automorphism on P, correcting the central character by a P multiple. Pure lifts form a subgroup of H, mapping onto Q with kernel Z; every two pure lifts of the same q differ by Z. Write K for the kernel of the outer action, a normal subgroup of Q. A pure lift over K centralizes P. For any elementary U the pure-lift extension over U has class <=2, with linear cube functional alpha_U and alternating central commutator form omega_U.

On low elementary U, the action is by commuting shears with square-zero pairwise products. The shears' joint image is isotropic. If the action is faithful on U, [A5's prolongation theorem](shear-prolongation-agent5.md) and its projection count show that

    A_U / [(-1)^s 3^(s^2)] = N(U,alpha_U) >=0,

where N is the number of symmetric cubic tensors of full contraction image the shear space of U, subject to the ternary cube constraint. In the ordinary (no cube constraint) version write N(U). On a low elementary E, the sum of these local weights over U<=E is exactly the total constrained or ordinary prolongation count (partition by contraction image). On a faithful elementary E not necessarily low, the symmetric polar cover from the preceding A10 proof bounds the sum of weights over low U by

    f_c = [1,3,9,27,81,729,6561]    (dimensions 0..6),
    f_o = [1,3,9,81,243,2187]        (dimensions 0..5).

Power forms restrict consistently on elementary subgroups; the ordinary count needs no extension. These are intrinsic counts on each low subgroup; no common global linearization of the symplectic action is assumed.

## 2. A nonabelian alternating cover, faithful arbitrary quotients

We establish the analogous bounds for faithful actions of arbitrary finite 3-groups R, for the same nonnegative weights on low elementary subgroups. The constrained version uses the pure-lift extension, and the ordinary version only the faithful action. Let |R|=3^m. Claim the following bounds for the total low weight:

    F_c = [1,3,9,36,144,1440,6561]    (m=0..6),
    F_o = [1,3,9,81,324,3240]         (m=0..5).

For elementary R this is the preceding f bound. If R is abelian but not elementary, all elementary subgroups lie in Omega_1(R), of order at most 3^(m-1), so induction applies.

Suppose R is nonabelian. Set Phi=R^3 [R,R], the Frattini subgroup. Let W=gamma_2(R)/(gamma_2(R)^3 gamma_3(R)), a nonzero elementary vector space: gamma_2/gamma_3 is a nontrivial finite abelian 3-group, since the nontrivial lower central terms strictly decrease. Modulo gamma_3 all commutators are central, so the commutator map into W is bilinear on R/Phi: cubes in either argument give cubes of commutators, and derived elements give third commutators, all killed. It is alternating. Since the commutators generate W, choose a scalar functional on W making the resulting alternating bilinear form B on R/Phi nonzero.

Every abelian subgroup, in particular every elementary U, maps to a totally isotropic subspace for B. If d=dim R/Phi<=m-1 and rank B=2b>=2, the maximal isotropic subspaces of this form have dimension d-b, contain its radical, and number

    n_b=product_(i=1)^b (3^i+1).

Indeed in the symplectic quotient of dimension 2b, count pairs of a maximal isotropic space and one of its lines. Every line is isotropic, and maximal spaces through it correspond to maximal spaces in a symplectic quotient of dimension 2b-2. The recurrence multiplies by (3^(2b)-1)/(3^b-1)=3^b+1, starting at one. Thus n_1=4, n_2=40; these are the only cases for m<=6.

The preimages of these maximal isotropic spaces in R have order 3^(m-b) and cover all elementary subgroups. The low weights are nonnegative, so their total is at most the sum of the totals in the preimages, even when they overlap or are nonabelian. Induction therefore gives the bounds n_b F(m-b). The maxima for m=3,4,5,6 in the constrained case are 36,144,1440,5760, respectively, and for m=3,4,5 in the ordinary case 36,324,3240. Each is <= the stated F(m), as are the elementary f(m) and abelian F(m-1). This proves the claimed uniform bounds. In particular for K=1 in H/P, |L|<=3^(s^2) F_c(m)<=3^(s^2+8), establishing the theorem for faithful arbitrary Q.

## 3. A central root in the actor kernel forces the next square

Suppose there is a central order-three subgroup ell<=K intersect Z(Q) whose pure lifts have cube one. For each low elementary S>=ell, its local actor kernel has a nonzero cube-zero part K_S0. If omega_S restricted to K_S0 is zero, the Gaussian kernel cancellation of the elementary-quotient proof gives a(H_S)=0: all subspaces of S are low. If the restriction is nonzero, a nondegenerate root pair in the pure actor kernel creates a normal exponent-three P_(s+1) inside H_S. Its quotient in H_S is elementary. A92's [class-three divisibility](ternary-normal-index27-agent92.md), section 3, then gives 3^((s+1)^2)|a(H_S). Thus in either case

    3^((s+1)^2) divides a(H_S) for every low S>=ell.          (1)

For any elementary U, U ell is elementary since ell is central; it is low iff U is low, because the action of ell is trivial. More explicitly the preimage modulo Z of an elementary subgroup is the semidirect product of V by that subgroup, and being low is equivalent to all products of action differences being zero. Adding an actor with trivial action leaves this condition unchanged.

Group the low projection contributions by their join with ell. For low T>=ell define F_T=sum_(U ell=T) A_U. For each low S>=ell, a(H_S)=sum_(ell<=T<=S) F_T. By induction on dim S, or triangular inversion on S/ell, (1) implies each F_T is divisible by 3^((s+1)^2). Hence so is L=sum_T F_T. Since C=0, this contradicts the strict upper end of the theorem's valuation window. No global condition on the commutator pairing of the full kernel is needed.

## 4. Without such a root line, the actor kernel is cyclic

Assume K!=1 and the preceding central root line does not exist. We give an elementary normal-subgroup argument, not a census of small groups.

First, there is no Q-normal elementary subgroup E<=K of dimension >=2. Its pure-lift extension has a linear cube functional to F_3, invariant under Q conjugation (H fixes Z). The kernel of that functional is nonzero and Q-normal, so it meets Z(Q) nontrivially: every nontrivial normal subgroup of a finite p-group meets its center, by the class equation for the conjugation action. A central line in this kernel would be the forbidden root line.

Choose a maximal abelian Q-normal subgroup A<=K. It exists nontrivially since K intersects Z(Q). It is cyclic: otherwise Omega_1(A) is a Q-normal elementary subgroup of dimension >=2. Moreover C_K(A)=A. If C_K(A)/A were nontrivial, it would be normal in Q/A and meet its center in a subgroup of order three. The inverse image B of that subgroup is Q-normal, contained in C_K(A), and abelian because A is central in B and B/A is cyclic. This contradicts maximality.

Conjugation embeds K/A into Aut(A), whose 3-subgroup is cyclic (A is cyclic of order 3^n). If K>A, let B/A be the unique order-three subgroup of K/A. It is Q-normal. Choose a generator a of A and an element x mapping to a generator of B/A. Conjugation by x on A is a nontrivial order-three automorphism; hence n>=2, with multiplier u=1+c*3^(n-1) modulo 3^n, c=1 or 2. The fixed subgroup is <a^3>. Since x^3 is fixed by x and lies in A, x^3 belongs to <a^3>. The norm 1+u+u^2 has 3-adic valuation one (indeed for any u=1+3v it equals 3(1+3v+3v^2)). Thus by replacing x by x a^r we can arrange x^3=1. For i=0,1,2 the cube of x^i a^r is a norm power with exponent divisible by 3 exactly once as a multiplier of r, so the roots in B are precisely

    Omega_1(B) = <x, a^(3^(n-1))>.

This is elementary abelian of order nine: x fixes the order-three line of A. It is characteristic in B as the set of all order-dividing-three elements, and B is Q-normal. Contradiction. Thus K=A is cyclic.

The unique subgroup ell=Omega_1(K) of order three is central in Q (Q acts by a 3-group on K), and its pure lifts have order nine by the assumption of no central root line. This proves the dichotomy for all nontrivial K, without an order restriction.

## 5. The cyclic-height kernel and uniqueness of elementary lifts

Let K be nontrivial cyclic and ell as above. If an elementary T<=Q contains ell, then T intersect K=ell. Moreover A_T=0 for such T: the coset of a nonidentity element of ell in H has no order-three lift, because the pure lift y centralizes P and y^3 generates Z, whereas all elements of P have cube one.

As in section 3 group the low subgroups U by T=U ell, which remains low. For a fixed low T>=ell, write A=T/ell as an elementary subgroup of the faithful quotient R=Q/K. The only other subspaces U with U ell=T are complements of ell. Each complement has faithful action, and its induced cube functional on A runs once over all linear functionals, since the pure cube functional is nonzero on ell and complements correspond to graphs A->ell. The central commutator form does not affect the faithful shear count. Consequently the sum of the normalized A_U over this fiber, including zero A_T, is exactly the ordinary full-contraction tensor count N(A): every full-contraction tensor has a unique compatible cube functional, since its diagonal is F_3-linear and vanishes on the kernel of contraction.

For each possible A<=R, at most one elementary subgroup T>=ell maps onto A. To see this, fix a basis of A. If a basis element has an order-three lift q in Q, the order-three elements in its K-coset are exactly q ell. Indeed the action of q on the cyclic K of order 3^n has multiplier u congruent to 1 mod3. The cube of q a^r (a generator of K) is a norm power with multiplier 1+u+u^2, which has 3-adic valuation one; thus q a^r has cube one exactly when a^r belongs to ell. This also covers n=1. If there is no such lift, no T exists. Otherwise T/ell in Q/ell must be generated by the uniquely determined cosets of the chosen basis lifts, so is unique. We do not assert that every A has a lift or that these basis lifts commute; uniqueness suffices.

It follows that L/[(-1)^s 3^(s^2)] is a sum of the nonnegative ordinary full-contraction weights over a subset of the low elementary subgroups of R. Since |R|<=3^5, section 2 bounds this by F_o(5)=3240<3^8. This establishes the required valuation upper bound also in the cyclic-height case.

## 6. Conclusion and validation

The cases K=1, central root line, and cyclic-height kernel are exhaustive. The first and last bound |L| by 3^(s^2+8); the middle makes L divisible by 3^((s+1)^2). Since the high-class sum C must be zero in the specified window, the theorem follows.

At critical order 3^(2k+7) this and the directional-minor theorem exclude all normal exponent-three extraspecial subgroups of ranks >=k. The remaining unrestricted task needs either nonnormal subgroups at these ranks or a different structural approach for groups without such a large normal extraspecial. Independent proof-level review should check the normal-subgroup lemma and cyclic coset uniqueness, not just the numerical bound.

The [Lean scalar certificate](../sims/NormalAll729_10.lean) checks the two alternating-cover recurrences, the norm formula and its unit factor, and the window arithmetic. All ten named declarations passed strict local Lean 4.36.0-rc2 with standard axioms only. The group theory and tensor-count reduction are analytic; not claimed end-to-end Lean formalized. No original Wang source/count change.
