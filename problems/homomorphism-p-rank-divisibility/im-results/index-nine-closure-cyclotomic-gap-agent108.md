# Cyclotomic index-nine normal closure: full exclusion of the square-plus-seven band

Agent 108, issue #5632 successor, 2026-12-15. Author-level analytic result, independent review pending.

## Theorem

Let k>=4. Suppose H is a root-generated 3-group of order 3^(2k+6), with a nonnormal exponent-three extraspecial subgroup P_(k+1) of index 27, whose commutator line Z is central in H. Let A=<P_(k+1)^H> and assume [H:A]=9. If A is the cyclotomic central product M3*P_k, then a(H)=0 or

    v_3(a(H)) <= k^2+6     or     v_3(a(H)) >= (k+1)^2.

Together with the [elementary-center index-nine closure theorem](index-nine-closure-elementary-center-agent108.md), this excludes every [H:A]=9 case of the nonnormal index-27 extraspecial branch. No unrestricted square-plus-seven minimum or original Wang solution count is asserted.

## Inputs

* A108 [index-27 structural reduction](ternary-index27-high-class-agent108.md), blob 2065a2ca9b6ef72cad3c2d36cf4923edecb91048, Section 3: [H:A]=9 forces A=P_(k+1) times C3 or M3*P_k.
* A108 [elementary-center closure theorem](index-nine-closure-elementary-center-agent108.md), commit 7142fa54d68e42b036f7f7f87a39b60973e3f774, Section 2: for commuting order-three automorphisms of P_t times C3 detecting its center radical in the first actor, a surviving common-centralizer coefficient forces moved symplectic dimension <=2. The proof is a seven-vector skew-adjoint module argument; we reuse this exact local statement, not its index-nine conclusion.
* A24 [extraspecial index-nine theorem](ternary-extraspecial-index-nine-agent24.md), blob 3ea6e7afc56f433060c8c030b3318dc6ca3df5fb, Section 3, and A117 [intrinsic cyclotomic coordinates](ternary-unrestricted-square-plus-four-agent117.md), blob 1bc01dcdcf5626b4fd01676f961173272df0642e, Section 2.1: automorphism coordinates on M3*P_k and the exact rank-one projection cases.
* A92 [unrestricted square-six theorem](ternary-unrestricted-square-six-agent92.md), blob 9a9395b2d887e9dd5caa83225263dad7a406d72a, Sections 2--3: smaller-order gap and sharpened rank-one projection bounds for M3*P_k. A5 [class-three reduction](class-three-shear-reduction-agent5.md), blob 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7: nonzero class<=3 coefficients are signed pure powers of three.
* A5 [projection and stabilization formulas](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664: a(P_t)=(-1)^t3^(t^2), a(M3*P_t)=3a(P_(t+1)), rank-r projection factor (-1)^r3^(r(r-1)/2) after independent central lift choices cancel; [center-rank and root reduction](no-maximal-line-reduction-agent5.md), blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3.

All new rank-two estimates below are analytic. Put t=k and s=t+1. We use [a,b]=a^-1 b^-1 a b and take the actor automorphism to be left conjugation (the signs in central-coordinate equations can be fixed consistently by the chosen central generator).

## 1. Intrinsic cyclotomic coordinates force the full-rank centralizer into the elementary-center subgroup

Write D=M3=<u,b,e,z>, with u,e,z roots, b^3=z^-1, [b,u]=e, [e,u]=z, [b,e]=1, Z=<z>. The choices of u,b,e may absorb central factors; this is the usual cyclotomic presentation. Let A=D*P_t. Its characteristic derived subgroup E=A'=<e,z> is elementary of order nine. Put T0=C_A(E)=<b,e,z>*P_t and R0 the root subgroup of T0, so R0=<e,z>*P_t=P_t times C3. Then [A,R0]<=Z. In particular R0 is characteristic in A and normal in H.

On A/E use coordinates (u,b,V), V=P_t/Z symplectic. Any conjugation by an element of H induces the intrinsic action

    u -> u+d b+t0,   b -> b,   v -> S v,

with S symplectic, d in F3 and t0 in V. The scalar d depends only on the quotient H/A and defines a homomorphism d:H/A -> F3, by composition of these triangular maps. We have d!=0: in the structural reduction yielding D*P_t, the original extraspecial P_s contains E and the chosen P_t, and projects to the u-direction plus V (a possible initial slope b=lambda u can be absorbed in u). Its conjugates have slopes shifted by d. If d=0, all conjugates are the same inverse image of that subspace of A/E, contradicting nonnormality. This uses precisely the structural construction of P_t in Section 3 of the pinned prior proof, where P_t lies in the intersection of two distinct P_s conjugates.

The action on E sends e to e z^chi for a homomorphism chi:H -> F3, with chi restricted to A detecting the u-coordinate (up to a fixed nonzero sign). On R0 in the class-two coordinates (v,r,z0) for P_t times <e>, every actor has action

    (v,r,z0) -> (S v, r+phi(v), z0+psi(v)+chi r).

Moreover the action on b is b -> b e^chi z^nu. The e-shift coefficient here follows directly from [b,u]=e: b maps to b e^gamma z^nu by the intrinsic b-coordinate and centrality in T0, u maps to u times an element of T0, and [b e^gamma,u T0]=e z^gamma. Thus gamma=chi. This relation will be needed in the exact root count.

The quotient H/A is elementary abelian of rank two by root generation. For any commuting root pair x,y lifting a quotient basis, at least one of d(x),d(y) is nonzero. The fixed equations on A/E force the u-coordinate of every element of C_A(x,y) to be zero. Therefore C_A(x,y)<=T0, and its root subgroup is C_R0(x,y). The coefficient equals that of this root subgroup; it has exponent three, class at most two and commutator in Z, so a nonzero coefficient requires it to be P_l (allow Z). If chi(x)=chi(y)=0, the independent central root e in C_R0(x,y) forces coefficient zero. Otherwise change the quotient basis of the commuting root tuple to chi(x)=1, chi(y)=0. This is a bijection on tuples with the given nonzero character and preserves the common centralizer.

Apply Section 2 of the pinned elementary-center proof to the two commuting order-three actions on R0=P_t times C3. Its local module calculation applies without assuming that R0 has index nine in H: it only uses the two automorphisms and the nondegenerate common-centralizer form. It proves

    l >= t-1                                                    (1)

for every nonzero rank-two projection term.

## 2. Split off a full common fixed extraspecial factor

If there is no nonzero rank-two term its sum vanishes. Otherwise choose a surviving tuple and let L=C_R0(x,y)=P_l, with l=t-1 if such a tuple occurs, and l=t otherwise. Since [A,R0]<=Z, A acts on L by central shifts and every such shift is inner on L. The actors centralize L and together with A generate H. Consequently L is normal in H and

    H=L*G0, G0=C_H(L), A=L*B, B=C_A(L).

Here B is M3*P_(t-l). To justify this even if L is not in the initially chosen P_t, its projection to V is a nondegenerate subspace and its e-coordinate is a linear graph over that subspace. Extend the graph character to all V, replacing the extraspecial P_t factor by p_v -> p_v e^f(v). Choose w in V by nondegeneracy so that the new u'=u p_w commutes with this graph factor. Then u',b,e,z satisfy the same D presentation (p_w centralizes D and is a root), and give a new cyclotomic factor commuting with the new P_t. The latter contains L and splits orthogonally into L and P_(t-l). This proves the claimed description of B. The action character d on A/R0 is unchanged by the factor change.

Write R_B=R0 intersection B=P_(t-l) times C3 and V_B its symplectic quotient by its radical. Thus dim V_B is zero or two. The action of an external lift on R_B/Z is independent of its B-component because [B,R_B]<=Z. For a pair h,k above a quotient basis, define F0<=V_B by the simultaneous equations

    (S_h-1)v=(S_k-1)v=0,   phi_h(v)=phi_k(v)=0.

This fixed subspace, without the e-coordinate, is independent of the lifts and quotient-basis choice. The full fixed space in R_B/Z is F0 plus the independent e-coordinate.

We claim that when l=t-1, F0 is a line. To see it for the selected tuple, normalize chi=(1,0); its common root centralizer in B is just Z because L was the whole C_R0. Hence F0 intersection ker psi_y is zero and dim F0<=1. If both symplectic actions on the two-dimensional V_B are identity, the commuting-automorphism equation gives phi_y=0 and F0=ker phi_x, so dim F0>=1. Otherwise the two commuting unipotent symplectic maps on a two-dimensional space have a common fixed line F, equal to the image of either nonzero action difference. In the notation of the local elementary-center proof, X^2=Y^2=0, alpha X=alpha Y=0, and alpha=phi_x on F. Also phi_y=0 on F by commuting actions. Thus F0=F is a line. This proves the claim for every pair because F0 is independent of the quotient basis and lifts.

## 3. Exact rank-two projection count

Partition the commuting root pairs above a fixed quotient basis by their nonzero chi-character on the quotient; pairs with chi=0 contribute zero. For each character use a basis with chi=(1,0), as above. In the central-product splitting write the new root lifts modulo Z as p h and q k, where p,q in L/Z and h,k are core roots in G0/Z above the fixed new basis. Their commutation condition is [h,k] in Z and

    <p,q> = -[h,k] in Z.

Their common root centralizer lies in R0 by Section 1. The first central commutator equation uniquely solves the e-coordinate (since chi(h)=1), and the second imposes on L/Z plus F0 one linear equation

    <v,q> + lambda_k(w) = 0,

where lambda_k is the central commutator functional of k on F0. Its coefficient is determined by the alternating form on that subspace, inherited from L orthogonal sum F0.

If l=t, then V_B=F0=0. A nonzero q yields a degenerate hyperplane in L; only q=0 survives, and for each commuting core pair there are 3^(2t) choices of p. With the rank-two projection factor 3 and the coefficient of P_t, this gives divisibility by 3^(t^2+2t+1)=3^(s^2).

Suppose l=t-1. Now F0 is a line with zero alternating form, hence the ambient form has one-dimensional radical. A nondegenerate centralizer is possible exactly when lambda_k is nonzero on F0 (then the equation is nonzero and its hyperplane a nondegenerate complement to the radical). This criterion is independent of p,q, and the centralizer is P_l. Let n count the eligible core pairs hZ,kZ of roots with chi=(1,0), [h,k] in Z, and lambda_k nonzero. Let n_c count those commuting exactly.

Multiplying k by e leaves it a root (chi(k)=0), preserves every eligibility condition, and changes [h,k] by a nonzero fixed central shift since chi(h)=1. Exactly one of the three choices commutes. Thus

    3 n_c = n.                                                   (2)

For q=0, each commuting core pair allows all 3^(2l) p choices. For q!=0, each eligible pair allows (3^(2l)-1) choices of q and 3^(2l-1) choices of p. Multiplying by the projection factor 3 and the uniform P_l coefficient, the rank-two contribution of the character is exactly

    (-1)^l 3^(l^2+1) [n_c 3^(2l) + n(3^(2l)-1)3^(2l-1)]
      = (-1)^l n 3^(l^2+4l)
      = (-1)^l n 3^(s^2-4),

where the middle equality uses (2). It remains to prove 81 divides n.

## 4. Core multiplicity: an orbit argument and one exact affine count

Here B=M3*P_1 has order 3^6. Let f be the dimension of the common fixed space of the symplectic actions on V_B (before imposing phi). It is either one or two.

If f=1, act on the eligible pairs by B conjugation and independently by multiplying each of hZ,kZ by eZ. The latter two translations are root-preserving even for chi(h)=1 (commutator with e is central of order three, so the class-two cube formula applies), preserve the central commutator condition and the functional lambda_k, and commute with conjugation because eZ is central in G0/Z. The combined acting group has order 9|B|. Its stabilizer corresponds bijectively to b0 in B such that both commutators [b0,h],[b0,k] lie in E, since there is then a unique compensating pair of translations. In B/E (dimension four, coordinates u,b,V_B), the fixed equations first force u=0 by d!=0; the b-coordinate is free and v is in the f-dimensional common fixed space. The stabilizer therefore has order 3^(2+1+f)=3^4. Every combined orbit has size 9*3^6/3^4=81. Thus 81 divides n.

If f=2, both symplectic actions are identity. If the eligible set is empty n=0. Otherwise by (2) choose a commuting eligible core pair x,y with chi=(1,0); these are root lifts of the chosen quotient basis. On V_B the commuting-automorphism equation gives phi_y=0, and F0=ker phi_x is a line, so phi=phi_x is a nonzero functional. Since chi on B detects the u-coordinate, every core lift h of x's coset with chi=1 has form a x, and every k of y's coset with chi=0 has form c y, with a,c in T_B=C_B(E)=<b,e,z>*P_1. Modulo Z an element of T_B has coordinates (b0,r,v) with b0,r in F3 and v in V_B. Its cube is z^(-b0). The actor x acts modulo Z by shifting the e-coordinate by b0+phi(v), and y acts trivially modulo Z, by the b-shift relation of Section 1. On e itself x shifts by z, y fixes it.

We calculate the roots explicitly. For a in T_B, the three factors a,T_x(a),T_x^2(a) in the norm have identical v-coordinate and lie in the same class-two abelian-on-this-v subgroup; their product is a^3 times z^(b0+phi(v)), since the successive e-shifts are b0+phi(v) and their central second difference is this same scalar. Thus (a x)^3=z^phi(v), and h is a root exactly when phi(v_a)=0. There are 3 choices of v_a on F0 and 3 each of b0,r, hence 27 choices modulo Z.

Similarly (c y)^3=c^3 because y acts on T_B by central shifts, so k is a root exactly when b_c=0. Modulo Z, T_B/Z is abelian, T_y is trivial, and T_x shifts the e-coordinate by b_c+phi(v_c). Hence [a x,c y] in Z exactly when b_c+phi(v_c)=0. With the root condition this is phi(v_c)=0. There are three v_c choices on F0 and three e choices, hence nine eligible k candidates. The central functional lambda_k on F0 equals the original lambda_y plus the symplectic pairing with v_c. The latter vanishes on F0 because v_c lies in that same line, and the b,e coordinates centralize R_B. Therefore lambda_k is the same nonzero functional as for the chosen pair. Every one of the 27 times 9 pairs is eligible, and no others are. Thus n=243, also divisible by 81.

This completes the proof that every full-rank-two projection correction is divisible by 3^(s^2), without enumerating the order-3^8 cores.

## 5. Bound the lower-rank correction modulo the square

There are four quotient lines U in H/A. Let H_U be their preimages. The general projection formula writes

    a(H)=sum_U a(H_U) - 3 a(A) + rank-two correction.

Here a(A)=3 a(P_s) is divisible by 3^(s^2), as is the full-rank correction proved above. For each H_U, we show that a(H_U) has a representative modulo 3^(s^2) of absolute value <=3^(t^2+5).

If it has no external root over A, the projection gives a(H_U)=a(A). Otherwise it is root-generated (A is generated by its extraspecial conjugates), and we use the following exact cases of the pinned theorems.

* In class <=3, A5 gives zero or a signed pure power of three. Its order is 3^(2t+5), and the pinned A92 smaller-order gap excludes valuations t^2+6 through s^2-1. Thus it is square-divisible or has absolute magnitude <=3^(t^2+5).
* In class >=4 use A92 Section 3. In its t0 not in im J case the external correction to a(A) has magnitude <=2*3^(2t+2)*3^((t-1)^2)=2*3^(t^2+3). In the trivial symplectic action case the strengthened stabilization gives square divisibility; in the higher-radical case the correction vanishes. In the remaining transvection case A92's exact formula is a(H_U)=(-1)^(t-1)3^(t^2)(3^(2t+2)-2 n0), with 0<=n0<=27 (the class>=4 hypothesis kills the other two types). Thus modulo 3^(s^2) it also has a representative of absolute value <=2*3^(t^2+3). These are all cases in the pinned proof.

The four representatives sum to an integer of absolute value <=4*3^(t^2+5), strictly less than 3^(t^2+7) and than 3^(s^2) for t>=4. If this sum is zero then a(H) is square-divisible. Otherwise its valuation is <=t^2+6 and is unchanged by adding a multiple of 3^(s^2). This proves the stated gap.

## Consequence

The entire [H:A]=9 normal-closure branch of the nonnormal extraspecial index-27 problem is now excluded: the elementary-center case is square-divisible and the cyclotomic case has the claimed valuation gap. Together with the complete abelian [H:A]=3 theorem, the only nonnormal index-27 extraspecial residual is the nonabelian A/K branch at [H:A]=3. Nonextraspecial/even-centralizer lanes remain distinct. All group-theoretic new steps here are analytic; the pinned A5/A24/A92 inputs retain their independent-review status. No unrestricted minimum or original-solution promotion is made.
