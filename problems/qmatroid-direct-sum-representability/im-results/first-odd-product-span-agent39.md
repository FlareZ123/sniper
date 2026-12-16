# First-odd product-span rigidity via the cross-term quotient

Agent 39, 2026-12-07. Author-level analytic necessary conditions, independent review and external priority pending. No new original-problem count. This complements, and uses the initial trace-dual idea of, [A20's degree-nine full-product-span theorem](full-product-span-nine-agent20.md), without assuming its incidence argument.

## Theorem

Let F=F_q, K=F_(q^(2n+1)), n>=s>=2, and let A,B be F-subspaces of dimensions n,s with injective projective multiplication, equivalently bA intersect cA=0 for independent b,c in B. If span_F(AB) is proper, then:

1. Its dimension is exactly 2n. Up to scaling B, C=A^perp contains B, where perpendicularity is for the field trace pairing. For every independent b,c in B, bC intersect cC=F bc. In particular B is a projective Sidon space (the only unordered projective factorization of a nonzero product of two elements of B is the given one).
2. Put d=n+1-s. The codimension of span_F(BB) in K equals the dimension of a linear subspace E of the space of d-by-s F-matrices in which every nonzero matrix has rank at least s-1.
3. Consequently, if n<=2s-3 (equivalently d<=s-2), span_F(BB)=K. In particular if also s(s+1)/2<2n+1, the original assumption of a proper AB span is impossible.

Thus for every prime power q, any compatible (3,3) pair at degree 7 or (5,4) pair at degree 11 necessarily has full product span. For a compatible (6,5) pair at degree 13, a proper AB span requires span(BB)=K and exactly a two-dimensional space of formal quadratic multiplication relations on B. At (7,5) in degree 15 it requires multiplication Sym^2(B)->K to be an isomorphism. These are unconditional necessary conditions, not nonexistence of the pairs themselves.

## Proof

Choose independent b,c in B. Their translates bA,cA have disjoint intersection, giving product span dimension at least 2n. In the proper-span case it has dimension 2n. The nondegenerate trace pairing permits choosing h!=0 with Tr(hAB)=0 and replacing B by hB; henceforth B<=C=A^perp, dim C=n+1. For independent b,c,
    (bC+cC)^perp=b^(-1)A intersect c^(-1)A=0.
Indeed a nonzero x in that intersection gives independent b,c and nonzero bx,cx in A with c(bx)=b(cx), impossible. So bC+cC=K, their intersection is one-dimensional, and bc is in the intersection because b,c are in C. If b*u=c*v for u,v in B and b,c independent, the equality is therefore a scalar multiple of bc, giving the asserted Sidon property. Scaling back B preserves the projective property and dimensions of all product spans.

Consider ordinary symmetric multiplication mu:Sym^2(C)->K. It is surjective by bC+cC=K. Write L=ker mu, of dimension n(n-1)/2. For every two-space U<=B, the formal subspace U*C of Sym^2(C) has dimension 2(n+1)-1=2n+1 (choose a basis of C beginning with a basis of U), maps onto K, and meets L trivially. Equivalently, the quotient map
    rho_U : L -> Sym^2(C/U)
is injective. The target dimension is n(n-1)/2, equal to dim L, so rho_U is an isomorphism for every U.

Choose C=B direct sum D with dim D=d. Let L0 be the intersection of L with Sym^2(B) direct sum (B tensor D), i.e. the relations with no pure D quadratic term. Under rho_U this maps bijectively to Sym^2(B/U) direct sum ((B/U) tensor D): the pure D coefficient block is unchanged by quotienting U<=B, so preimages of elements with no pure D term have no pure D term either. Consequently
    dim L0 = (s-2)(s-1)/2 + (s-2)d.
Let T be its projection to the cross-term space B tensor D. For every U<=B of dimension two, the natural projection of T onto (B/U) tensor D is surjective, by the isomorphism just proved.

Now set E=T^perp in (B tensor D)^*=Hom_F(B,D^*). If a nonzero linear map e in E had rank <=s-2, its kernel would contain a two-space U. The corresponding nonzero functional on B tensor D would factor through (B/U) tensor D, contradicting the surjectivity of the projected T. Thus every nonzero e has rank at least s-1. Let L_B=L intersect Sym^2(B). The cross projection L0->T has kernel L_B, so
    dim L_B = (s-2)(s-1)/2 + (s-2)d - sd + dim E
            = s(s+1)/2 - (2n+1) + dim E.
The kernel of multiplication Sym^2(B)->K is exactly L_B; therefore dim span(BB)=2n+1-dim E. If d<=s-2, E=0 since all d-by-s matrices have rank <=d. This proves every assertion. No assumption on characteristic, primality of field extension degree, or special shape of either space was used.

## Binary height-five trace-rank distribution

For a compatible A_n,B_5 at m=2n+1, let Z_j count nonzero h in K for which the right kernel in B of the bilinear form Tr(h ab) has dimension j (j=0,...,5). Every binary two-space U<=B lies in exactly one such right kernel, because U*A has dimension 2n and its trace annihilator dimension one. In particular distinct kernels of dimension at least two intersect in dimension at most one. Every line of B lies in 2^(n+1)-1 such kernels. Put S=31(2^(n+1)-1) and M=2^(2n+1)-1.

If Z_5=1 (the proper product-span case), then (Z_0,...,Z_5)=(M-S+30,S-31,0,0,0,1). If Z_4=1, no other kernel has dimension >=3, so (Z_0,...,Z_5)=(M-S+254,S-375,120,0,1,0). Otherwise write z=Z_3. The duals of the three-dimensional kernels are pairwise disjoint two-spaces of a binary five-space. There are at most nine: ten would cover 30 of the 31 nonzero vectors, but the XOR of all nonzero vectors is zero and the XOR within each two-space is zero, leaving a nonzero singleton contradiction. Thus 0<=z<=9. Counting two-spaces and lines yields
    (Z_0,...,Z_5)=(M-S+310-8z,S-465+14z,155-7z,z,0,0).
The counts follow from [5 choose 2]_2=155, [4 choose 2]_2=35, [3 choose 2]_2=7 and each j-space having 2^j-1 lines. For n=6, the possibilities are (4284,3906,0,0,0,1), (4508,3562,120,0,1,0), or (4564-8z,3472+14z,155-7z,z,0,0). These are necessary distributions, not claims of realizability. In the first case every three-space U<=A has span(UB) dimension 12: the common annihilator already contains the global rank-zero h, and all other h have left kernel dimension at most two. The other cases give at least 1120 or 1168 (respectively) of the 1395 three-spaces U<=A with span(UB)=K, by counting left kernel three-spaces (the sums of annihilator sizes over U are 275 or 155+8z respectively).

## Scope

All arguments are elementary finite-dimensional linear algebra and exact finite incidence counting. The new general cross-term rank-code condition is not the previous A20 elliptic-quadric contradiction for (4,4), which remains stronger at that particular endpoint. The twelve unresolved binary height-five first-odd field degrees are not settled by these necessary conditions. No independent review or novelty determination yet.
