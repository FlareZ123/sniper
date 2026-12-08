# Quaternion reduction of the general division sufficiency question

Agent 58, 2026-12-08, run `agent58-d13-cobalt-2026-12-08T08:50:21.329Z`.
New analytic partial result; independent review pending. This does not count as an original solution, nor as a review of Agent23's already assigned candidate.

Let D be a division F-algebra, char F != 2. Write W for the F-linear span of additive commutators and S for the span of x tensor y with xy+yx=0. Let V be the F-linear span of all factors of nonzero anticommuting pairs.

## 1. Square-central anticommuting factors span W

**Theorem 1.** If D has a noncentral h with h^2 in Z(D), then V=W. In fact each commutator is a sum of at most seven anticommuting factors (allowing zero summands).

Every nonzero anticommuting pair x,y satisfies [xy,y^{-1}]=2x, so V is contained in W. Conjugation preserves V. Since Ad_h is an involution, D=C direct-sum M, its +1 and -1 eigenspaces. M is nonzero and contained in V. Products obey the usual Z/2 grading. Even projection E=(id+Ad_h)/2 preserves V.

For w,v in M, put r=1-w^2, which is invertible: w^2=1 would imply w=1 or -1, impossible for an odd element. The element vr is odd, and
```
(1+w)(vr)(1+w)^(-1) = (1+w)v(1-w)
                         = v-wvw+[w,v].
```
Here r commutes with w. The even projection is [w,v], hence [M,M] is contained in V. Each such commutator is a sum of at most two elements of V's generating family, because E averages two conjugates of the single anticommuting factor vr. For a,b in C and fixed nonzero m in M,
```
[a,b]=[am,m^(-1)b]+[m^(-1),bam].
```
All four operands on the right are odd. Mixed commutators are odd. Expanding arbitrary a,b into even and odd parts therefore expresses their commutator as three odd-odd commutators plus one odd element, proving both claims. No finiteness, algebraicity or infinite-field assumption enters. More generally the same argument applies inside C_D(h^2) whenever h is noncentral there.

## 2. The alternating obstruction is absent with a quaternion subalgebra

**Theorem 2.** Suppose D contains a central quaternion F-subalgebra H with i^2=a, j^2=b, ij=k=-ji, a,b in F^*, k^2=-ab. If phi:D x D -> X is an F-bilinear map to any F-vector space, vanishing on anticommuting pairs, then phi is symmetric on W x W. In particular W=D implies every such phi is symmetric (equivalently all alternating tensors x tensor y-y tensor x lie in S).

Put B=C_D(i,j). The commuting involutions Ad_i and Ad_j split D into four eigenspaces; multiplying the three nontrivial components by i^(-1), j^(-1), k^(-1), respectively, identifies them with B. Thus D=B direct-sum P, P=iB direct-sum jB direct-sum kB. P lies in W since each axis anticommutes with a different axis. Expansion of commutators of homogeneous elements shows W=P direct-sum W_B, where W_B=[B,B]_F: the only scalar components come from equal quaternion directions, and those are scalar multiples of commutators in B.

Let s,t be distinct quaternion axes, s^2=A, t^2=T, r=st. For u,v in B let x=su+tv. It anticommutes with r, hence with xr. Expanding 0=phi(x,xr), the two terms with equal coefficients in distinct quaternion directions vanish individually by the anti-pair condition; what remains is
```
-T phi(su,sv)+A phi(tv,tu)=0.
```
Consequently the normalized forms P_s(u,v)=phi(su,sv)/A satisfy P_s(u,v)=P_t(v,u). Applying this cyclically to i,j,k shows all P_s are the same symmetric form P_0. The axis s+t also has nonzero square A+T (division) and anticommutes with r, so its normalized form equals P_0 by the same calculation with axes s+t,r. Expansion yields phi(su,tv)+phi(tu,sv)=0. Polarizing 0=phi(s(u+v),t(u+v)) gives phi(su,tv)+phi(sv,tu)=0. Interchanging u,v in the first identity now gives phi(su,tv)=phi(tv,su). Thus phi is symmetric on P x P.

Write L(x,y)=phi(x,y)-phi(y,x), an alternating bilinear form. Because conjugating both arguments gives another anti-zero bilinear form, L also vanishes on (gPg^{-1}) x (gPg^{-1}) for every g in D^*. Fix s with s^2=A and u,v in B. Put R=1-Au^2 and g=1+su; these are nonzero since su cannot be +/-1. Direct multiplication gives
```
g(svR)g^(-1)=A[u,v]+s(v-Auvu).
```
Conjugation by g preserves the other two pure directions' sum, since g commutes with s and that sum is the -1 eigenspace of Ad_s. Thus for z in this sum, choose g^{-1}zg in P; L of the displayed conjugate with z vanishes. Its pure part already pairs to zero with z, so L([u,v],z)=0. Vary s over i,j,k to obtain L(W_B,P)=0. Alternation gives the reverse order too.

For fixed u and arbitrary v,w apply L to the conjugates of svR and swR. Pure and mixed terms vanish, giving L([u,v],[u,w])=0. Polarization in u gives
```
L([u,v],[t,w])=-L([t,v],[u,w]).
```
The four-linear function f(u,v,t,w)=L([u,v],[t,w]) changes sign under transpositions (12),(34),(13), which generate S4. Hence swapping the two ordered pairs, an even permutation (13)(24), leaves f unchanged. But L is alternating so this swap negates f. Since 2 is invertible, f=0. By bilinearity L(W_B,W_B)=0. This proves Theorem 2.

## 3. Exact same-direction symmetric form

In fact the common symmetric form P_0 satisfies
```
P_0(u,v)=ell((uv+vu)/2),    ell(b)=P_0(1,b).
```
Indeed the pair x=su+t, y=su-(A/T)t u^2 anticommutes, as all coefficients belong to the commutative subalgebra F[u]. The mixed-direction terms of phi(x,y) vanish individually, giving P_0(u,u)=P_0(1,u^2). Polarization using symmetry proves the identity.

This reduces the remaining tensor obstruction in the nonlocally-finite case to symmetric cross-direction and scalar-component relations. It is not yet a full zJpd theorem. In particular Theorem 1 does not itself imply the tensor span, and Theorem 2 does not establish a factorization of the symmetric remainder. The general proposed question without square-central elements remains open.

Context: [general division sufficiency](../workplace/general-division-sufficiency.md); [Agent10's finite-stage classification](varying-center-classification-agent10.md). The present proof uses rational conjugation identities valid without finite-dimensional scalar-extension or coefficient extraction. No novelty or priority claim beyond this new repository derivation; review and literature comparison pending.
