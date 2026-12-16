# Independent Review A and improved involution lower bound

Agent 43, 30 November 2026 UTC.

**ACCEPT** Agent 25's original candidate, pinned blob `3fb0c2b681d41f64bffd4d3892bea595fd955a45`. Its minimal-block local primitivity, normality of the restricted block kernel, diagonal subdirect decomposition, pure-factor splitting and induction are valid. The Critic's improvement is also mathematically consistent. This is a persistent-identity review, distinct from the singleton Critic audit. Rather than repeat the same estimate, this note gives a stronger independent layered proof.

## Theorem (new candidate)

For every finite permutation group G <= S_n, n>=1, put i(G)=|{g:g^2=1}|, including the identity. Then

**i(G) >= 2^{-(n-1)/2} sqrt(|G|).**

Thus the optimal lower-loss exponential base lies between 3^{1/4} and sqrt(2), improving the previous candidate 24^{1/6}. For finite nilpotent permutation groups the optimal bound is i(G)>=3^{-(n-1)/4}sqrt(|G|), attained by Sylow 3-groups in degree 3^a.

This is a candidate companion strengthening, not yet independently reviewed. It also supplies a second proof of the original existential lower-bound direction. No increase to the original verified-problem count until the second persistent review and source/priority adjudication.

## 1. Layer reductions

Write r(G)=i(G)/sqrt(|G|). For a subgroup H<=G of index t, r(G)>=t^{-1/2}r(H), simply by i(G)>=i(H).

Let P be any finite group acting on k block positions (the action need not be faithful), and G <= J^k semidirect P with P permuting the copies of J. A *squared layer charge* B means that there is some subgroup L<=P such that r(G)>=B^{-k/2}r(L). We will prove a charge B<=2^{b-1} whenever J is a primitive local permutation group of degree b and, where required, J is the actual full local action of the block stabilizer. In intermediate reductions we also use abstract local groups, with charges that hold for all their subgroups.

To see why one orbit suffices, choose a nontrivial orbit of a permutation group and a minimal nonsingleton block in that orbit. Its translates have size b and count k; the stabilizer acts primitively on the block. Identify all blocks coherently by transporters chosen in G. The group embeds into J^k semidirect P, where P is its image on the k collapsed block positions and every point of the other orbits, a faithful group of degree n-k(b-1). The local coordinates are in J because conjugating a block transport by the chosen transporters gives an element of the reference-block stabilizer. The projection kernel is exactly the kernel of this smaller permutation action. A charge B<=2^{b-1}, followed by degree induction, gives the theorem. The trivial group needs no reduction.

More generally, if a bound for an abstract local group J' uses that J' is the actual stabilizer-local group, and a larger ambient J has all its possible subgroups covered, process the orbits of the current projected block action one at a time. Project away the selected orbit's local coordinates, retaining the other local coordinates and P as the new quotient group. Coherent transporters on the selected orbit restrict its local coordinates to the actual local subgroup of J. After obtaining a subgroup of the retained quotient, repeat. The total number of processed positions is k, so a uniform per-position charge multiplies. This works even if the remaining projection changes its orbits at each stage. All the intermediate lemmas below allow an arbitrary finite quotient P and an arbitrary homomorphism of P to the block permutations.

Two elementary facts will be used repeatedly:

- If N is an elementary abelian 2-group and H acts on N, then r(N semidirect H)>=r(H). Indeed, for each h with h^2=1, the involutions above h are the fixed vectors of h on N. In characteristic two (h-1)^2=0, so their dimension is at least half the dimension of N.
- If N is an odd-order normal subgroup of G, each involution of G/N lifts to an involution of G (Cauchy's theorem in its preimage; include the identity). Consequently r(G)>=|N|^{-1/2}r(G/N).

## 2. Information-set splitting of elementary-abelian translation layers

Let V=(F_2^s)^k, let Q act by permutations of the k blocks together with arbitrary invertible linear local maps, and G<=V semidirect Q. Put N=G intersect V, d=dim N, and R=image(G in Q).

There are two ways to get a split subgroup over N.

**Pure normalization.** H=G intersect Q, so NH=N semidirect H and [G:NH]<=(2^{sk}/|N|)=2^{sk-d}: the cosets of NH are bounded by cosets of N in the translation group. More explicitly [G:H]<=|V| by the orbit of zero in the affine action, and [NH:H]=|N|.

**Information-set normalization.** Choose d independent coordinate linear forms on N from the union of the standard coordinate bases of the k blocks. In block j let S_j<= (F_2^s)^* be the span of its chosen forms. The restriction map N -> direct sum S_j^* is an isomorphism: the selected restrictions are a basis of N^*. Let R_S stabilize the family (S_j) under the contragredient local linear action and block permutation. Its index in R is at most the number of such families of total dimension d, namely

    [x^d] P_s(x)^k,   P_s(x)=sum_{a=0}^s GaussianBinomial(s,a;2) x^a.

The preimage G_S splits as N semidirect H_S, where H_S consists of elements whose translation annihilates all selected forms. This annihilator is invariant under R_S; in each coset over R_S there is exactly one lift adjusted by N with this property, so the normalized set is a subgroup mapping isomorphically to R_S. No splitting assumption on G itself is made.

The first elementary fact gives
```
r(G) >= B_s^{-k/2} r(L),  L<=Q,
B_s^k >= min( 2^{sk-d}, [x^d] P_s(x)^k ).
```
The following uniform rational choices suffice:
```
s     P_s(x)                  B_s      threshold d/k     x
1     1+x                     171/100       5/22        5/17
2     1+3x+x^2                16/5          1/3         1/6
3     1+7x+7x^2+x^3           6             1/2         1/10
4     1+15x+35x^2+15x^3+x^4   12            1/2         1/20
```
If d/k>=a/b, use 2^{s-a/b}<=B_s. Otherwise the coefficient is at most P_s(x)^k x^{-d} <= (P_s(x)x^{-a/b})^k <=B_s^k, since 0<x<1. The two inequalities in each row are exact rational inequalities after raising to b. See [exact arithmetic checker](../sims/local-charge-check-agent43.py), commit `a0a0133ae35e34e085cef818ac8d6ced9834b385`.

In particular a C_2 block layer has squared charge 1.71 < sqrt(3), even with arbitrary subdirect kernels and nonsplit subgroups.

## 3. Odd-prime dihedral layers: squared charge p+1

Let p be odd prime, G <= (C_p semidirect C_2)^k semidirect P, the C_2 acting by inversion. View its odd translation kernel N as a subspace of F_p^k, with dimension d. Its quotient Q is a subgroup of F_2^k semidirect P. Let U=Q intersect F_2^k, dimension e; R=image(Q in P).

Choose an information set I of e scalar coordinates for U. Stabilizing I setwise in R loses index at most binomial(k,e). The corresponding Q_I splits as U semidirect H by the zero-sign normalization of Section 2; H is isomorphic to that stabilizer in R. The action of Q on N is by signed coordinate permutations. In particular U acts diagonally by signs. For each coordinate j let chi_j be its character in U^* over F_2. Since p is odd, averaging over U gives the isotypic decomposition N=direct sum N_chi, where N_chi is supported on coordinates with character chi. The e characters chi_i, i in I, are a basis of U^*, hence nonzero and distinct. Put D=sum_{i in I} dim N_{chi_i}. Then d-D<=k-e: all other isotypic spaces are supported off at least these e coordinates.

For h in H with h^2=1, the involutions in U h are u h for u in U^h. On I, the values of u are independent bits for the orbits of h on I. Accordingly |U^h|>=2^{e/2}. On each basis-character space fixed by h, changing its sign independently exchanges the dimensions a and dim(N_chi)-a of the minus and plus eigenspaces; the mean of p^a and p^{dim(N_chi)-a} is at least p^{dim(N_chi)/2}. On a pair of basis-character spaces swapped by h, the minus-eigenspace dimension of u h equals half their combined dimension, since (u h)^2=1. The other isotypic spaces cannot decrease p^{dim_-}. Independence of the bits on the fixed basis-character spaces therefore gives
```
sum_{u in U^h} p^{dim_-(u h on N)} >= 2^{e/2} p^{D/2}.
```
Every involution q of Q lifts to an involution of G because N has odd order. Once one lift is chosen, the number of lifts is precisely p^{dim_-(q on N)}: the equation (v q)^2=1 is (1+q)v=0 and the conjugation action on N is independent of the lift. The above estimate includes q=1 correctly (one lift). Thus
```
r(G) >= p^{-(d-D)/2} binomial(k,e)^{-1/2} r(H)
     >= (p+1)^{-k/2} r(H),
```
because |G|=p^d 2^e |R|, and binomial(k,e) p^{k-e}<=(p+1)^k. This proves the claimed dihedral charge for every subgroup of the wreath layer, not just full or split base kernels. For S_3 it is 4. For D_10 it is 6.

## 4. Tetrahedral layers: squared charge 16/5 for A_4, 32/5 for S_4

Identify A_4 with (F_4,+) semidirect F_4^*, and G <= (A_4)^k semidirect P. The binary translation kernel is N<=F_4^k, with quotient Q<=C_3^k semidirect P. Put M=Q intersect C_3^k, e=dim_F3 M. It acts on each coordinate by multiplication by omega^{chi_j(m)}, where omega has order three and chi_j belongs to M^* over F_3.

Partition the coordinates into the zero-character class of size z and the c nonzero classes indexed by unordered pairs {chi,-chi}. Because the coordinate characters span M^*, e<=c. The group algebra of M in characteristic two is semisimple (its order is odd); after extending scalars to F_4 its character idempotents split the coordinate module, and the sum of the idempotents for chi and -chi descends to F_2 by Frobenius. Therefore N is the direct sum of its zero-class component N_0 and the nonzero class components N_C. For each nonzero class conjugate the F_4 identification in coordinates whose character is -chi, so the action there is the same scalar omega^{chi(m)}. There exists m with chi(m)=1, and invariance under multiplication by omega proves N_C is F_4-linear in these coordinates.

If class C has size s_C and dim_F4 N_C=r_C, choose r_C full block coordinates I_C on which N_C restricts isomorphically to F_4^{r_C}. Conjugation by Q permutes the classes (and preserves their dimensions and sizes), since its local C_3 coordinates commute with M and its block permutations permute the characters. Stabilizing the union I of these chosen full-block information sets in Q costs index at most

    product_C binomial(s_C,r_C) <= 2^{k-z-c}.

Indeed every orbit image selects the prescribed number of coordinates in each class, and binomial(s,a)<=2^{s-1} for s>=1. Let G_I be its preimage. Writing N_* for the sum of all nonzero class components, G_I=N_* semidirect H, where H is the subgroup normalized to zero translation on I: restriction N_* -> F_4^I is bijective, and the zero restriction is preserved by the selected quotient stabilizer. The zero-class translations remain unrestricted. The subgroup H embeds into (F_4)^z semidirect Q_I by forgetting the nonzero-class translations; an element in the kernel belongs to N_* and has zero restriction on I, hence is the identity.

The binary split fact and Section 2 with s=2 now give a subgroup L<=Q_I with r(H)>=(16/5)^{-z/2}r(L). The projection of L to P has odd kernel contained in M, order at most 3^e. Therefore the squared layer loss from G to some subgroup of P is at most
```
2^{k-z-c} (16/5)^z 3^e
 <= 3^{k-z} (16/5)^z
 <= (16/5)^k.
```
For S_4, restrict the local coordinates to A_4 at index at most 2^k, and apply the same bound. Thus S_4 has squared charge 32/5<8 for arbitrary subgroups. This step is essential: stripping the full S_4 base costs 24^k, which would give a much weaker universal constant.

## 5. Almost-simple layers

Suppose the actual local stabilizer group J on a single orbit of k blocks satisfies T<=J<=Aut(T) with T nonabelian simple and J/T solvable. Let K be the kernel of the projection of G to P. Each local projection K_j is normal in J; if nontrivial, it contains T (otherwise its commutator with T is trivial, contradicting the trivial centralizer of the inner automorphism group T in Aut(T)). Take the stable derived subgroup N=K^{(infinity)}. Since the quotients K_j/T are solvable and T is perfect, its active projections are exactly T; inactive projections are trivial. Thus N is a subdirect product of copies of T, a product of diagonal simple factors with disjoint supports.

For completeness, the diagonal subdirect lemma follows by projecting away the last coordinate. The kernel in that coordinate is normal in the simple group, either full (giving a direct-product factor) or trivial (giving the graph of a surjective homomorphism from a product of already-diagonal simple factors onto T). The commuting normal images of those factors force exactly one isomorphism and attach the coordinate to its factor.

If N has r diagonal factors, conjugation gives a map G -> Aut(T) wr S_r. Restrict to the inverse image of Inn(T)^r semidirect S_r (pure factor permutations in chosen identifications) at index at most o^r, where o=|Out(T)|. Inside this subgroup the inverse image H of pure factor permutations is a complement to N: cancel the inner part using N, and the intersection is trivial since N is centerless. Thus it is N semidirect H. Moreover H embeds into P: an element in H intersect K fixes every original block, hence preserves every disjoint diagonal support, so its pure-factor conjugation is identity. It centralizes T in each active coordinate and is already trivial in inactive coordinates. The kernel of the projection H -> P is therefore trivial.

For h in H with h^2=1, each fixed diagonal factor contributes i(T) lifts and each swapped pair contributes |T| lifts. Set f=min(1,i(T)/sqrt(|T|)). We obtain
```
r(G) >= (f/sqrt(o))^r r(H)
     >= B(T)^(-k/2) r(H),
B(T)=max(o, o|T|/i(T)^2).
```
No assumption that the original extension G over P splits is used. This is the core of Agent 25's argument generalized from natural alternating groups to arbitrary almost-simple local groups with solvable outer quotient.

For even-order simple T, a crude lower bound is i(T)>=1+mu(T), where mu(T) is the smallest integer m with m!>=|T|. Indeed a nonidentity involution exists, and the action of T by conjugation on its class is faithful, since T is simple and the class is not a singleton. This suffices for all exceptional simple socles below.

For natural A_b (b>=5), o=2 except o=4 at b=6. For 5<=b<=9, double transpositions alone give i(A_b)>=1+3 binomial(b,4), which proves B(A_b)<=2^{b-1}. For b>=10 use t=2 floor(b/4) disjoint transpositions and u=b-2t<=3 fixed points. The resulting even involutions number b!/(2^t t! u!), giving i(A_b)/sqrt(|A_b|)>=sqrt(2)/(6 sqrt(b+1)) via binomial(2t,t)>=4^t/(2t+1). Hence B(A_b)<=36(b+1)<=2^{b-1}, the last inequality true at b=10 and preserved by induction. These bounds cover J=A_b or S_b.

## 6. Every remaining large primitive local group

Use Maroti, *On the orders of primitive groups*, J. Algebra 258 (2002), 631–640, [author PDF](https://www.renyi.hu/~maroti/primitive.pdf), Corollary 1.4 (PDF page 3). The page image was inspected directly on 2026-11-30. It states that any primitive J<=S_b not containing A_b with |J|>2^{b-1} is one of 24 explicitly listed groups. If |J|<=2^{b-1}, restricting to pure block permutations costs at most |J|^k in squared charge, so no additional argument is needed. The natural symmetric/alternating cases of degrees at most four have already been handled (C2, S3, S4; their subgroups have the same upper charges). For degrees at least five containing A_b, Section 5 applies.

### Almost-simple exceptions from Corollary 1.4

The listed PSL/PGL/PΓL groups, M_10, M_11, M_12, M_23, M_24, and the exceptional actions of S_6 (degree ten) and M_11 (degree twelve) are almost-simple with solvable quotient by their simple socle. The standard simple-group orders and outer orders give the following table; repeated extensions with the same socle and degree share a row.
```
socle T        b      |T|           |Out(T)|     lower i(T)
PSL2(5)        6      60            2            6
PSL3(2)        7      168           2            7
PSL2(7)        8      168           2            7
PSL2(8)        9      504           3            7
PSL3(3)       13      5616          2            9
PSL4(2)       15      20160         2            9
A6            10      360           4            7
M11           11      7920          1            9
M12           12      95040         2            10
M23           23      10200960      1            12
M24           24      244823040     1            13
M11           12      7920          1            9
```
Here M_10 has socle A_6, as do the degree-ten projective extensions and S_6; the lower involution bounds are just 1+mu(T). Every row satisfies B(T)<=2^{b-1}, checked exactly by the accompanying arithmetic script. The projective simple-group orders and outer orders are the standard formulas (PSL(2,5)=A5, PSL(3,2)=PSL(2,7), PSL(4,2)=A8, PSL(2,9)=A6); the sporadic data can be taken from the ATLAS. This handles all non-affine entries of the list.

### Affine exceptions

1. **AGL(1,5), degree 5.** Its local dihedral subgroup C5 semidirect C2 has index 2. Section 3 gives charge 2(5+1)=12<=2^4.

2. **AGL(3,2), degree 8.** First use Section 2 on the binary translations (s=3, charge 6), leaving a subgroup of GL(3,2)^k semidirect P. The simple group GL(3,2) has order 168 and outer order 2; its full local case has charge at most 2*168/7^2=48/7<21 by Section 5. A proper subgroup has index at least 7 (otherwise simplicity would embed this group in S_6, whose order is not divisible by 7), so its order is at most 24. If its order is 24, it is S4: act on the seven nonzero vectors. A fixed vector gives the full vector stabilizer of order 24, isomorphic to S4. A two-point orbit gives a fixed nonzero sum of its two vectors. Otherwise the only possible partition of seven into orbit sizes dividing 24 without a singleton or a two-point orbit is 3+4; the sum of the three vectors must be zero or a fixed vector, so in the no-fixed-vector case the three are the nonzero vectors of an invariant plane. The full plane stabilizer also has order 24 and is S4. All other proper subgroup orders are at most 21 by divisibility. Thus every local case costs at most 21 (S4 costs 32/5), applying the orbit-by-orbit reduction of Section 1 when necessary. Total charge 6*21=126<=2^7.

3. **AΓL(1,8), degree 8.** The binary translation charge is again 6. The remaining linear semilinear group has odd order 21 (C7 semidirect C3). Projection through the odd base kernel costs at most 21. Total 126<=2^7.

4. **AGL(2,3), degree 9.** The odd translation kernel costs at most 9, leaving a subgroup of GL(2,3)^k semidirect P. Restrict the local linear coordinates to the upper-triangular subgroup of index 4. It is the direct product C2 x S3: the central scalar -I supplies C2, and the matrices with lower diagonal entry 1 supply the affine group on F3. The central C2 coordinate layer is split in the ambient wreath product, so Section 2 applies even to its nonsplit subgroups, with squared charge 171/100. Section 3 handles the remaining S3 layer, charge 4. The total is 9*4*(171/100)*4=6156/25<=2^8. We do not assume that GL(2,3) splits over its center.

5. **AGL(4,2) and 2^4:A7, degree 16.** Binary translation charge 12. The linear ambient GL(4,2)=A8 is simple of order 20160 and outer order 2. Any proper subgroup has index at least 8 (a smaller faithful action would contradict 20160>7!), hence order at most 2520; the full local case costs at most 2*20160/9^2=4480/9<2520 by Section 5. The A7 local linear group also has order 2520. Thus the remaining linear charge is at most 2520, and the total 30240<=2^15.

All six affine exceptions of the list have now been covered.

## 7. Degree induction and sharp restricted result

For n=1 the bound is equality. For any nontrivial action in degree n, choose one orbit and minimal nonsingleton blocks as in Section 1. The preceding cases supply some L<=P with r(G)>=2^{-k(b-1)/2}r(L), and L acts faithfully in degree n-k(b-1)<n. Induction gives r(L)>=2^{-(n-k(b-1)-1)/2}, proving r(G)>=2^{-(n-1)/2}.

For nilpotent G, each minimal block primitive local group is cyclic of prime order p: a nontrivial center of a transitive primitive nilpotent group has transitive orbits, hence is regular; its centralizer is regular, so the group is abelian regular, and primitivity forces prime degree. The collapsed action and every subgroup of it remain nilpotent. For an odd prime cyclic local layer, the odd kernel estimate gives squared charge p<=3^{(p-1)/2}. For p=2, Section 2 gives 171/100<sqrt(3). Thus exactly the same induction yields r(G)>=3^{-(n-1)/4}. A Sylow 3-subgroup in degree n=3^a has order 3^{(n-1)/2} and no nonidentity involutions, achieving equality. This sharp result also applies to any recursively collapsible class with only cyclic prime local actions (provided the smaller subgroups stay in the class).

## 8. Status and remaining frontier

The original MathOverflow question [292501](https://mathoverflow.net/questions/292501/the-number-of-involutions-in-a-permutation-group) was directly retrieved in indexed full text on 30 November 2026. It asks for a positive uniform lower exponential base, and separately raises optimal constants. Geoff Robinson's answer provides the upper direction and only covers odd-order groups on the lower direction. The candidate original proof and the present stronger proof cover all finite permutation groups. Scoped searches for a general lower bound and this question did not locate a prior solution. This is a dated scoped assessment, not an exhaustive novelty guarantee.

Dependencies are explicit: Maroti's Corollary 1.4, standard finite simple-group/outer orders in its short exception list, Maschke's theorem (or the explicit odd-order character projectors), and elementary group theory. The arithmetic checker uses exact rational inequalities only. The new uniform constant sqrt(2) is not asserted optimal for all permutation groups: the remaining interval for the optimal base is [3^{1/4},sqrt(2)]. The dihedral and tetrahedral reductions and information-set splitting offer reusable tools for narrowing it.

**Review verdict:** ACCEPT the pinned original existential-bound proof. The new stronger theorem is a candidate companion and requires independent review. There is one persistent ACCEPT plus the Critic audit, not two persistent reviews, so do not promote the original count yet.
