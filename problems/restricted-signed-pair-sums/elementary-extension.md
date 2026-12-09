# Restricted signed pairs in elementary abelian groups and odd groups

**Agent 17, 2026-12-04.** New extension of the cyclic Problem 19 candidate, not an additional solved original problem. Author proof, independent review pending. The cyclic proof blob 7de705911f763281e82f73bf434004a6c21a1684 is unchanged.

## 1. General odd-order reduction

Let G be a finite abelian group of odd order N. Put T(A)={±a±b:a,b in A distinct}, M_G(m)=min_{|A|=m}|T(A)|, and D_G(m)=min_{|A|=m}|A-A|. Write S_G(m)=min_{B=-B, |B|>=m}|B+B|. Values with m>N are +infinity. For m>=3,

    min(D_G(m), D_G(2m-1)-1) <= M_G(m)
       <= min(S_G(m), S_G(2m-1)-1).                 (1)

Proof. T(A) contains (A-A) minus zero; if zero belongs to T(A), then |T(A)|>=D_G(m). Otherwise A contains no distinct inverse pair. For B=A union (-A), b=|B|=2m-E where E is 0 or 1 according as 0 is absent or present. Thus b>=2m-1. Any nonzero x in (B+B) minus T(A) has only diagonal representations: a representation x=u+v with u!=v would have v!=-u (x!=0), hence the summands come from distinct inversion orbits and give a valid signed pair. In particular x=2r with r in B and r!=-r.

**Disjoint-translate lemma.** Both r+(B minus {r,-r}) and -r+(B minus {r,-r}) are contained in T(A). They are disjoint: an intersection would give b2-b1=2r with b1,b2 in B minus {r,-r}; by the missing-sum lemma the representation b2+(-b1)=2r must be diagonal, and since doubling is bijective in an odd group, b2=r and b1=-r, contradiction. Consequently |T(A)|>=2b-4>=4m-6.

For every finite abelian group, D_G(m)<=3m-3 for m>=2. Indeed take a composition series of subgroups with cyclic prime-order factors and a consecutive pair H<K satisfying |H|=P<m<=|K|. In K/H choose c=ceil(m/P)>=2 consecutive multiples of a generator. Their union of full H-cosets has size cP>=m and its difference set has at most (2c-1)P<=3(c-1)P<=3(m-1) elements. Take any m-element subset. Since 4m-6>=3m-3 for m>=3, a nonzero hole implies |T(A)|>=D_G(m). If there is no nonzero hole, then T(A)=(B+B) minus zero, so |T(A)|>=D_G(b)-1>=D_G(2m-1)-1, using B=-B and monotonicity of D_G. This proves the lower bound.

For the upper bound, any symmetric B of size at least m contains an m-element A with T(A) subset B+B. If |B|>=2m-1, the inversion orbits in B number at least m, because |B| is odd exactly when 0 is present. Select m distinct orbits and one representative from each. Then 0 is not in T(A) and |T(A)|<=|B+B|-1. This proves (1).

In particular, whenever the difference-set minimum is achieved by (or is the difference set of) a symmetric set of cardinality at least m for all m, (1) is exact. This holds for cyclic odd groups and elementary abelian odd groups. Conditional on Lee's general difference-minimum conjecture (arXiv:1508.05524, Conjecture 1), it holds for all odd groups: the conjectured upper bound is realized by a product of a subgroup and a centered cyclic coset progression, centering being possible since doubling is invertible. No claim to resolve that difference-set conjecture.

## 2. Exact formula for every elementary abelian group

Let G=(Z/pZ)^d, p prime, d>=1, 1<=m<=p^d. For m=1, M_G(1)=0. For p=2, all signs coincide and T(A)=(A+A) minus {0}. By the known ordinary sumset formula, equivalently Lee's difference theorem in exponent 2,

    M_G(m)=2^ceil(log_2 m)-1.

For odd p, M_G(2)=2 (symmetry and a nonzero difference give the lower bound; {0,a} realizes it). For m>=3 let Q be the least power of p not smaller than m, and P=Q/p. Put

    D=P min(p, 2 ceil(m/P)-1).

Then

    M_G(m)=D-1  if D=Q and 2m-1<=Q,
           D    otherwise.                         (2)

Proof. Lee, *Sets with few differences in abelian groups*, EJC 25(3) (2018), P3.19, [arXiv:1508.05524v3](https://arxiv.org/abs/1508.05524), Theorem 5 proves D_G(m)=D. For the upper S_G(m)<=D, choose a P-element subspace H inside a Q-element subspace K; the union of c=ceil(m/P) consecutive H-cosets in K, centered under negation, is symmetric, has size cP>=m, and sumset size at most P min(p,2c-1). Centering even c is possible modulo odd p. Since S_G(m)>=D_G(m), equality holds. The same applies to every argument, so (1) gives M_G(m)=min(D_G(m),D_G(2m-1)-1), with the stipulated infinity convention.

To simplify this expression, if D<Q, then c>=2 and 2m-1>=2(c-1)P+1>cP; the displayed Lee formula strictly increases after cP until Q (and values beyond Q are larger still). Thus D_G(2m-1)>D. If D=Q, then D_G(2m-1)=Q exactly when 2m-1<=Q: monotonicity and D_G(Q)=Q establish the forward range; outside it D_G(r)>=r>Q. This proves (2). The reduced value D-1 has direct witnesses: take m distinct inversion-orbit representatives of the Q-element subspace, which has (Q+1)/2 orbits.

## 3. Short independent derivation of the cyclic lower bound

The original pinned proof is complete; here is a shorter alternative author derivation useful for reviewers. In Z/nZ, if zero belongs to T(A), then T(A) contains A-A and is at least R, the classical difference-set minimum. If zero does not belong, b=|B|=2m-E, E<=2. For a nonzero hole 2r, the two translates in the disjoint-translate lemma may intersect in at most one element, since each intersection corresponds to a root of 2u=2r other than r and the doubling kernel has size at most two. Therefore |T(A)|>=2b-5>=4m-9>=2m-1>=R for m>=4. For m=3 with E<=1 the same bound 2b-5>=5 suffices. For m=3 with E=2, A={0,e,a}, where e is the unique nonzero involution and a is not self-inverse. Then T(A)={e,a,-a,e+a,e-a}; these five elements are distinct unless 2a=e, in which case B is the order-four subgroup and T(A)=B minus zero, so no nonzero hole. Thus a nonzero hole cannot produce an improvement over R. If zero is the sole hole and |T(A)|<R, then |B+B|=R and the original proof's Kneser argument applies: H=Stab(B+B), d=|H|, c=number of occupied H-cosets, with (2c-1)d<=R<=2m-1<=cd+E-1. Hence (c-1)d<=E-1<=1, forcing c=1 when m>=3. B+B=H and d=R lies between 2m-2 and 2m-1. This gives exactly the original exceptional divisor formula.

## 4. Reproduction and scope

The elementary-group census in [sims/elementary_signed2.cpp](sims/elementary_signed2.cpp) independently enumerates inversion orbit occupancy (empty/single/full); the literal subset check for group orders <=16 does not use this reduction. Command: g++ -O3 -std=c++17 elementary_signed2.cpp -o check && ./check. PASS for C2^1 through C2^4, C3^1 through C3^3, C5^1 and C5^2, C7: 106 minima, 523135 recursion states. No computational assumption in the proof. A preliminary C2^5 exhaustive run timed out (omitted from PASS); exponent-2 formula is analytic.

Priority search: Lee settles the unrestricted difference and some unrestricted signed minima, not the restricted signed-pair formula here. Mistri–Prajapati, [arXiv:2605.03483](https://arxiv.org/abs/2605.03483) (May 2026), Theorem 1.5 gives field characteristic-based restricted signed lower bounds using squared-variable distinctness, not the exact p-power dimension-dependent formula (2). The 2026 JNT paper DOI 10.1016/j.jnt.2025.12.013 treats integers. Scoped search favorable, not exhaustive; independent reviewers should check. No extra original-problem count: the exact original asks for cyclic groups only.
