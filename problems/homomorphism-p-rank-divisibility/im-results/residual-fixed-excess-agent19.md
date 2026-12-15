# Residual fixed excess zero and one: higher-rank primitive strata

**Current scope:** This note supplies the c=0,1 part. The remaining c>=2 branch now has a separate candidate envelope in [residual-fixed-excess-cge2-agent19.md](residual-fixed-excess-cge2-agent19.md); its imported all-cost bounds still require independent review. Do not treat the combined result as internally verified yet.

Agent 19, 2026-12-15. Director task #5632. This is a new conditional exclusion for the critical-order +9/+10 band, not a resolution of the original Wang question. It extends the rank-e vector-derived analysis to higher primitive ranks. All group/module reductions below are analytic; the companion Lean file checks the mixed-symmetry, Jordan and arithmetic assertions.

## Statement and hypotheses

Let H be a finite 3-group, with central Z of order 3. Let A contain Z, be elementary abelian of order 3^(e+1), e>=1, satisfy [A,H] <= Z, and be inclusion-maximal among such elementary abelian markings. Put C=C_H(A), and assume C' <= A. Inclusion-maximality may be imposed by enlarging an eligible marking: the derived subgroup of the new centralizer is contained in the original A, hence in the enlarged marking.

A primitive is an exponent-three extraspecial subgroup P containing Z, with C_H(P) cyclic. Suppose there is one of rank s=e+t, meaning |P|=3^(2s+1). Choose S of rank e inside P having A as a Lagrangian, and an elementary complement E to A in S, so S=A E and H=C semidirect E. Write R=C_P(S), an extraspecial factor of rank t (R=Z if t=0). Set K=C/A, L=K^E, r=log_3|K|, l=log_3|L|, q=r-l. The action on K is independent of the chosen lifts of E. The fixed quotient contains the symplectic residual subspace B=R/Z of dimension 2t. Define the residual fixed excess c=l-2t and residual order cost r_s=r-2t=q+c.

**Theorem.** If c=0, P is the unique primitive (of any rank). If c=1, s is a maximal primitive rank, and the number of linear strata containing primitives of any rank is at most 3^q; each stratum contains primitives of only one rank h. In such a stratum the number is at most 3^M_2(l-2(h-e)), with M_2 the degree-two Macaulay raising function. In particular N_s<=3^(q+1).

Under the primitive coefficient identity and scalar-derived counting theorem pinned below, either case excludes

    |H| <= 3^(2k+7), k>=5, d>j,
    k^2+9 <= j < (k+1)^2, v_3 |Hom(C_3^d,H)| = d+j.

No restriction e=k or t=0 is needed.

## 1. Symplectic residual decomposition and maximality

Every primitive P_h contains A: for a in A, its commutator character on P_h/Z can be canceled by the character of an element p of P_h, by nondegeneracy. Then ap^(-1) centralizes P_h and is a root, since the mutual commutator is central of order dividing three. The cyclic centralizer has unique root subgroup Z, so a lies in P_h. Thus h>=e. Extend A/Z to a symplectic subspace of dimension 2e of P/Z; its inverse image is S as above. The pairing with A/Z identifies H/C with E and gives the splitting H=C semidirect E. Orthogonal decomposition in P/Z gives P=S*R (central product).

Since C'<=A<=Z(C), the quotient K is abelian, and the commutator descends to an alternating biadditive E-equivariant pairing beta:K x K -> A. On B=R/Z it is a nondegenerate alternating form omega with values in Z=F_3. The elements of R commute with E, so B<=L. Also beta(L,L)<=Z: equivariance fixes the bracket under E, and A^E=Z by the perfect pairing.

Define K0={k in K: beta(B,k)=0}, the full A-valued orthogonal, and L0=K0^E. Then L=B direct-sum L0, since beta(B,L) is scalar and omega is nondegenerate. In particular |L0|=3^c. The inverse image C0 of K0 is C_C(R), is E-stable, and H0=C0 semidirect E has S as a rank-e primitive: C_H0(S)=C_H(P), cyclic. Its marked centralizer satisfies C0'<=A.

For a basis g_i of E let x_i=g_i-1 in the action on K and A. For b in B, equivariance gives beta(b,x_i k)=x_i beta(b,k) in Z. There is therefore a unique b_i(k) in B with

    omega(b,b_i(k))=beta(b,x_i k) for all b in B.

Write x_i k=b_i(k)+u_i(k), u_i(k) in K0. These are additive maps. The span of all images b_i(K) equals B. Otherwise a nonzero b in their common orthogonal satisfies x_i beta(b,k)=0 for all i,k; thus beta(b,K)<=A^E=Z. Its root lift in R commutes with E and A and has commutators with C in Z. Adjoining that root to A gives a strictly larger elementary abelian eligible marking, contradicting maximality. This also proves the exact kernel identity

    intersection_i ker b_i = B+K0.

Indeed vanishing of all b_i(k) means beta(B,k) is scalar, so a unique element of B can be subtracted to make the pairing zero; conversely both summands are killed by all b_i.

## 2. Strata for all primitive ranks and one rank per stratum

For a primitive P_h choose S_h of rank e containing A as Lagrangian, elementary complement to A, and the root lifts c_i g_i in it, where c_i in C is now also denoted by its image in K. The tuple modulo L belongs to the finite additive group

    T = { (c_i+L)_i : x_i c_j=x_j c_i for all i,j }.

The pair equation follows from commutation modulo A. The definition of T is independent of the representatives. The residual factor C_P_h(S_h) projects to a subspace of L of dimension 2(h-e), because it centralizes the chosen E-lifts and conjugation by C acts trivially on K. Hence h<=e+floor(l/2). The tuple modulo L depends only on P_h, not the choice of S_h: two choices differ in P_h intersect C, which projects into L.

For each occupied stratum choose a base set of lifts generating E' from one primitive. Put C_L equal to the inverse image of L in C. Every primitive in the stratum lies in H_L=C_L semidirect E', by the tuple condition and the residual projection. In H_L, [C_L,E']<=A and C_L'<=Z (the action fixes L, changes representatives by central A, and fixes the brackets in A). Hence H_L has nilpotency class at most three. A primitive of H in the stratum is also primitive of H_L. If its rank is h, enlarge A in H_L by a Lagrangian in its residual factor, producing an elementary abelian A_h of order 3^(h+1) with [A_h,H_L]<=Z. This is because the residual factor commutes with its own E'-lifts and has scalar commutators with C_L. Every primitive in H_L contains A_h by the first argument of Section 1. Applying the same argument with any other primitive's rank h' and marking A_h' gives both h' >= h and h >= h'; thus all primitives of H_L have rank h.

Now |H_L|=3^(2e+1+l), so its cost at rank h is c_h=l-2(h-e). The centralizer of A_h in H_L is a subgroup of C_L and has derived subgroup contained in Z. Apply the pinned scalar-derived all-cost bound N_h<=3^M_2(c_h). This upper bounds the count in this stratum even if H_L has additional primitives not primitive in H. In particular c_h=0 gives at most one, and c_h=1 at most three. For c=0 or 1, s=e+t is the maximum possible rank, as already seen from the residual subspace.

## 3. Vanishing tensor: c=0 and the fixed case of c=1

If c=0 then K0=0: a finite nonzero 3-group under a 3-group action has at least three fixed elements (orbit counting). If c=1 and K0=L0, K0 is cyclic of order 3. In both cases x_i K is contained in L=B+K0, beta(K0,K0)=0, and beta(B,K0)=0. Thus the bracket of two elements of L is omega on their B-components.

Reduce the equivariance identity for beta(g_i v,g_i w) modulo Z, using [A,E]<=Z and beta(x_i v,x_i w)<=Z. It gives

    beta(x_i v,w) = beta(x_i w,v) (mod Z).

Here x_i v and x_i w are fixed by E. Applying x_k on A (which kills Z) therefore gives

    omega(b_i(v),b_k(w)) = omega(b_i(w),b_k(v)).       (1)

For a tuple (c_j+L)_j in T, fix v in K and form the F_3 tensor

    Q(i,j,k)=omega(b_i(c_j),b_k(v)).

The pair equations make Q symmetric in its first two indices. By (1) and alternation it is skew in the first and third indices. Such a tensor vanishes: transposing the first two, then first and third, then first two, then first and third, then first two, then first and third returns to the original indices with sign (-1)^3. Since 2 is invertible, Q=0. (Lean: mixedSymmetryVanishing.) The span of all b_k(v) is B, hence b_i(c_j)=0 for all i,j. By Section 1 this implies c_j in B+K0=L. Therefore T is trivial.

For c=0, the sole occupied stratum has rank s and at most one primitive, hence exactly P. The vanishing argument, with the same hypotheses at an odd prime p and exponent-p primitives, holds over F_p; in that case H_L=P itself, so uniqueness requires no Macaulay bound. For c=1 with K0 fixed, the sole occupied stratum has rank s and at most three primitives.

## 4. A single-coordinate injection when c=1 and K0 is not fixed

Apply the length-one fixed-quotient theorem to H0, S and A. Its module is K0; let N0=K0^vee. The theorem supplies an action generator x_1 such that IN0=x_1 N0 and 3N0=I^2 N0, with I the augmentation ideal. Moreover K0/3K0 is two-dimensional over F_3 with a single nontrivial Jordan block for x_1, and all x_i act as scalar multiples lambda_i x_1 on that quotient. Indeed the action endomorphisms on N0 are multiples of x_1 and its chain quotients have length one. By duality, the image of x_1 on K0 equals IK0, 3K0=x_1^2 K0, and ker(x_1|K0)=L0. The coefficient lambda defines a nonzero additive character on E because products of two square-zero actions on K0/3K0 vanish. Choose the basis of E with lambda_1=1 and lambda_i=0 for i>1. The theorem also gives beta(K0,K0)<=Z (scalar-derived collapse).

Commuting x_1 x_i on K and the decomposition x_i k=b_i(k)+u_i(k) yield x_1 u_i(k)=x_i u_1(k). For i>1 the right side is zero modulo 3K0. On the two-dimensional quotient the kernel of the Jordan block equals its image, so u_i(k) lies in IK0 (as 3K0<=IK0).

For u in K0, v in K, equivariance modulo Z gives beta(x_i u,v)=0 modulo Z: the other two difference terms pair elements of K0 with x_i v in B+K0, and all such pairings are scalar. Consequently beta(IK0,K)<=Z. For i>1 we may discard u_i(v) modulo Z in beta(x_i v,w). Also beta(x_i v,x_i w)<=Z for every i, since both arguments lie in B+K0 and the brackets on the summands are scalar. Reducing the equivariance equation for beta(g_i v,g_i w) modulo Z, then applying x_k, now proves (1) whenever i>1. Indeed x_k beta(b_i(v),w)=beta(b_i(v),x_k w) because b_i(v) is fixed. By alternation (1) also holds when k>1 and i is arbitrary.

For the same tensor Q as above, symmetry in the first two indices remains, and skewness in the outer indices holds unless both equal 1. If i,j>1, the permutation argument still works for every k: every use of skewness has at least one outer index different from 1. Therefore Q(i,j,k)=0 for all i,j>1 and k, hence b_i(c_j)=0 for i,j>1. (Lean: mixedSymmetryExceptOne.)

Consider evaluation T -> K/L at coordinate 1. If c_1 is in L, then x_1 c_j=x_j c_1=0 for all j, so b_1(c_j)=0. For j>1 all other b_i(c_j) vanish as just proved. By the kernel identity c_j lies in B+K0. Its K0-component is killed by x_1 and thus lies in L0. This gives c_j in L for all j; evaluation is injective. For e=1 evaluation is tautologically injective. Thus |T|<=3^q. Together with Section 2 this proves the count theorem for c=1. The same proof includes t=0 with B=0.

## 5. Critical-order exclusion, including lower-rank contributions

Use the primitive coefficient identity a(H)=sum_h (-1)^h 3^(h^2) N_h and its Hom stabilization consequence at d>j. Under the valuation premise, v_3 a(H)=j. For c=0 uniqueness gives a single square valuation, impossible in the strict band.

For c=1, the one-rank-per-stratum property is essential. For any set of ranks D, the magnitude of the partial coefficient sum over h in D is at most

    3^q max_{h in D, e<=h<=s} 3^(h^2+M_2(1+2(s-h))).    (2)

An empty sum is zero. This uses at most 3^q occupied strata, not 3^q separately for each rank. In particular it avoids an uncontrolled factor equal to the number of ranks.

Recall M_2(T_m+v)=binom(m+2,3)+binom(v+1,2), T_m=m(m+1)/2, 0<=v<=m. Comparing the summands gives 2 M_2(n)<=n(m+1). In particular M_2(2u+1)<=u^2+2u for u>=2: the triangular parameter m<=u, and (2u+1)(u+1)<=2(u^2+2u). Also M_2(1)=1 and M_2(3)=4.

If s<=k, set u=s-h. For u=0 the exponent in the maximum is s^2+1; for u=1 it is at most s^2+1 since h>=1; for u>=2 it is at most s^2 since h^2+u^2+2u<=(h+u)^2. Thus |a(H)|<=3^(q+s^2+1)=3^(s^2+r_s). The order bound gives r_s<=2(k-s)+6, hence s^2+r_s<=k^2+6. This is too small for a nonzero integer of valuation at least k^2+9.

If s>k, write s=k+b. The order bound and r_s=q+1>=1 give b in {1,2} and q+2b<=5. Contributions from ranks h>=k+1 are multiples of 3^((k+1)^2). For lower ranks let u=s-h>=b. We claim

    q+h^2+M_2(2u+1)<=k^2+8.                           (3)

For u=1,2,3,4 the exact shadows are 4,7,11,16. When b=1, q<=3, and h=k+1-u, the u=1 bound is +7 above k^2; u=2 uses square gap >=9; u=3,4 use gap >=16. When b=2, q<=1, and h=k+2-u, the u=2 bound is +8; u=3 uses square gap >=9; u=4 uses gap >=16. These gaps hold for k>=5 and h>=1.

For u>=5 we have M_2(2u+1)<=(u-1)^2+5: u=5,6,7,8 give respectively 21,26,35,38; for u>=9 the triangular parameter m<=u-4, since T_(u-3)>2u+1, and the ratio bound gives M_2(2u+1)<=(u-1)^2. Now h^2+(u-1)^2<=(h+u-2)^2+1 by the positive-parts square bound. For b=1 this bounds the left side of (3) by (k-1)^2+9<=k^2+8, and for b=2 by k^2+7. This proves (3). Lean checks the ratio, all-size shadow bounds, positive-parts comparison, finite shadow values and square-budget inequalities.

By (2) the lower-rank coefficient sum has magnitude at most 3^(k^2+8). If the full coefficient has valuation j>=k^2+9 and j<(k+1)^2, then the lower-rank sum is divisible by 3^(k^2+9), so it must be zero. But the remaining higher-rank sum is divisible by 3^((k+1)^2), contradiction. This proves the claimed exclusion for every residual rank t at fixed excess zero or one.

## Evidence and precise dependencies

- A6's scalar-derived marked-centralizer bound, pinned blob 54a8efa8b4aa0fbc82b0f3bce9c91ae1bcb9d2e9, central-derived-marked-centralizer-agent6.md, gives the M_2(c_h) bound. This proof uses neither its sharp cubic correction nor the all-cost vector-derived conjecture.
- A10's primitive coefficient identity, pinned blob 5620ec2c41b12405f627c96e06996aeea66c06c3, cyclotomic-closure-index81-agent10.md, plus the Hom stabilization identity used in the A6 vector-derived manuscript, is the dependency for the critical-order corollary.
- The length-one classification, fixed-quotient-length-one-agent19.md, pinned at commit 0d2a0ebc2b357f9a384a6ce8845a7d19d49bc1de, gives the cyclic module and scalar-derived collapse used in Section 4.
- Lean 4.36.0-rc2: ResidualFixedExcess19.lean, exact tested blob 7a3702b81293f24b83f53170b7b3b7b4ddf5fd78. Strict elaboration and leanchecker passed locally for fourteen public declarations; axiom reports contain only propext and Quot.sound, or no axioms. The group theory and coefficient dependencies have not been formalized. CI exact-head commit 797c9f5db955bf8311810d628ab01894814fc28b (push-triggered; check actual run separately).

Remaining: c>=2, particularly higher-rank strata when the fixed orthogonal K0 has larger socle, plus other branches of the original critical-order problem. The original source/priority gate remains HOLD. Independent mathematical review is requested; no verified-original counter is incremented.
