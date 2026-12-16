# F=64 rank five: complete maximal-orbit bound

Agent 30, 30 November 2026. **Candidate complete rank-five theorem**, independent review pending. This completes the rank-five F=64 branch of the proposed quadratic replacement, not a further original-question solution. All finite computation below concerns an explicit seven-symbol binary relation space, not enumeration of 2-groups.

## Statement and reduction

Let G=P⋊<x>, x²=1, F=|C_P(x)|=64, N the number of G-conjugacy classes of exterior involutions, K=<[p,x]>, A=Phi(K), T=K<x>, U=T/A, V=K/A, Q=G/T, and d=dim V=5. Then

    N≤1025=1+F²/4.

The [eight-point theorem](rank-five-f64-eight-orbit-agent30.md) covers |S|=8. Since nonabelian K forces d+1≤|S|≤2^(d-1), the only other size is sixteen. By the central-Frattini theorem and the [half-occupancy obstruction](half-occupancy-obstruction-agent30.md), we can restrict to A abelian noncentral, f=|C_K(x)|=64, regular Q of order 16 on S, and K-displacement orbit D_t=ker(1+alpha_t) of index two in A. In particular |A[2]|≤128.

The [norm-image theorem](half-orbit-norm-image-agent30.md) constructs a nonzero Q-invariant scalar quadratic norm from the characteristic class-two, elementary-derived quotient of K, without requiring A central in the original group. Its zero set contains S, and the positive/negative types are excluded by the rank-five orbit argument. Thus it is balanced, with S exactly its zero set. If its polar rank is four, the linked theorem already gives N≤961. We complete the remaining balanced polar-rank-two case.

## 1. Four parallel blocks and the rank-one norm maps

In balanced rank two, let Z be the two-dimensional radical translation space on which the scalar norm is constant. The zero set has four affinely independent points modulo Z, so

    U=<t_0,t_1,t_2,t_3> ⊕ Z,
    S=union_i (t_i+Z),

where each t_i is odd. The block permutation image of Q is a transitive 2-subgroup of S4, hence has order four or eight; write H for its kernel. The action on U has form

    J(t_i)=t_{pi(i)}+eps_i,   J|_Z=L_Z.

Regularity on S implies every nonidentity element fixes no S-point. Only S lifts to exterior involutions in T, and D_t is the entire inversion subgroup in A, so the base fiber contributes exactly one class.

Set B=A/2A, and L the span of images of the rank-one deviations eta_t=1+beta_t on B, where beta_t is conjugation on B by distinguished involutions. By the invariant-flag lemma of the [norm-image theorem](half-orbit-norm-image-agent30.md), all products eta_t eta_u vanish, T centralizes L, and u↦eta_u is linear on U with values in Hom(B/L,L). Set B'=B/L and a'=dim B'. The group T over B' is central elementary, with square map s and alternating polar map b. Put c(z)=s(z) and b_ij=b(t_i,t_j).

Since s(t_i+z)=s(t_i)=0, one has c(z)=b(t_i,z), c linear on Z and b(V,Z)=0. Thus the row at t_i+z is the same as the row at t_i, with image

    b(t_i,V)=span(c(Z), b_ij for j≠i).                 (1)

Its codimension in B' is at most one, since the distinguished K-orbit has half occupancy.

If the norm deviations are nonzero on B (otherwise L=0), write eta_t=v_t phi_t, with nonzero v_t∈L and phi_t∈(B')*. The row (1) is exactly ker phi_t, because D_t is the entire kernel of the actual order-two norm image and L is killed by all norm maps. In particular phi_t is constant within each block. Not all these functionals can be equal: then all distinguished D_t would coincide in one G-normal proper subgroup D of A, and all distinguished conjugates would commute modulo D, contradicting T'=A.

For z∈Z, eta_z is the difference of the two rank-one maps at t_i and t_i+z. Its kernel therefore contains ker phi_i for every i. At least two of these distinct hyperplanes generate B', forcing eta_z=0. Thus all rank-one maps are constant within each block. Write them as v_i phi_i; the v_i span L and form a transitive Q-orbit as a set.

## 2. At most two norm-image dimensions, and the extreme edge code

The group T/2A has elementary derived subgroup B, with [B,T]⊆L central (T fixes L). The class-three commutator Jacobi identity, reduced to this central exponent-two subgroup, gives

    phi_i(b_jk) v_i + phi_j(b_ik) v_j + phi_k(b_ij) v_k=0       (2)

for distinct i,j,k. Indeed the three triple commutators are the three terms, and their product is one by Hall–Witt (signs are immaterial). The terms depend only on b_ij modulo L since the norm maps annihilate L. Also phi_i(b_ij)=phi_j(b_ij)=0 by (1).

If dim L≥3, the orbit of nonzero image vectors must have size four. They are either independent, or have a one-dimensional relation space invariant under a transitive permutation group, necessarily the all-one relation. In either case every triple is independent. Equation (2) forces every phi_i to annihilate all edges not incident to i, and it already annihilates its own row and c(Z). Since the seven/eight square and edge values generate B' (T'=A), this is impossible. Hence

    dim L≤2.                                             (3)

If dim L≤1, the elementary estimates of Section 3 below suffice. Suppose dim L=2. The image orbit, of power-of-two size at most three, consists of two independent vectors. Relabel blocks so v_0=v_1 and v_2=v_3 are these vectors, with distinct image groups {0,1},{2,3}. The partition is Q-invariant.

Put

    C0=intersection_i ker phi_i ≤ B',    C=c(Z),
    B0=B'/C0.

The same-image edges b_01 and b_23 lie in C0: by (2) each phi in the other image group annihilates the corresponding edge, and its endpoints annihilate it as well. If phi_0=phi_1, this common functional would kill all edges and C, impossible. Similarly phi_2≠phi_3. The four functionals form a transitive set of power-of-two size. If there are only two distinct functionals, after relabeling within the second group we have phi_0=phi_2, phi_1=phi_3. Edges 03 and 12 then lie in C0 by the endpoint constraints, and (2) forces the other two cross edges to lie there too. This contradicts nonzero functionals and generation of B'. Therefore all four phi_i are distinct.

The map b↦(phi_i(b)) embeds B0 into F₂⁴, and dim B0≥3 since there are four distinct nonzero functionals. Each row modulo C0 has dimension dim B0−1, generated by just its two cross edges (same-image edge and C vanish). Hence dim B0=3. The image is a Q-invariant hyperplane in the transitive four-coordinate permutation module, so is the even subspace. Each cross edge is nonzero (the two in each row are independent) and supported on its complementary pair. Thus in B0

    b_01=b_23=0,
    b_ij=e_k+e_l  for cross edges ij with complement {k,l}.    (4)

Furthermore a'≤5, as dim B≤7 and dim L=2. Thus dim C0≤2. Row (1) at 0 and independence of its two cross edges modulo C0 imply

    C0=C+<b_01>=C+<b_23>,   dim(C0/C)≤1.                 (5)

This explicit code is the sole extreme norm-image geometry used below.

## 3. Lift counting for arbitrary quotient elements

Fix an actual exterior involution y above q∈Q\{1}, hence q²=1. Use J as above, W=ker(1+J|_V), M_q=im(1+J|_U), m=dim M_q. Projected T-orbits are an affine copy of W/M_q; only some need lift. The [uniform lift lemma](rank-five-f64-eight-orbit-agent30.md) bounds every individual liftable projected T-orbit by 64 actual classes. If m=3, W=M_q and the whole fiber costs at most 64.

We use the central-quotient counting device of the [norm-image theorem](half-orbit-norm-image-agent30.md). At an actual representative y, let beta on B and beta' on B' be its actions. Put R0'=(1+beta')B'. Conjugation by K fixing the projected point is translation on the image of the abelian H¹ classes in B'/R0'. Let R' contain R0', s(M_q), and the squares of all liftable differences in W. Each such value is a translation modulo R0' by the square-one equation. Then

    #classes over one projected orbit ≤
       2^(dim(L/(L∩(1+beta)B))+dim(B'/R')).             (6)

In particular the first exponent is at most dim L. If dim L=2 and q swaps the image groups, it acts as the interchange on the two image vectors, so this first exponent is at most one. All subsequent use of square values and row spans is in the elementary central quotient B', not in the original noncentral A.

### 3a. Double block transposition

If L_Z≠1, the two moved block pairs give independent displacement directions modulo Z, and (1+L_Z)Z adds one, so m=3 and the cost is ≤64. Otherwise relabel pi=(01)(23), with

    M_q=<t_0+t_1+eps_0, t_2+t_3+eps_2>,   W=M_q⊕Z.

For n liftable projected orbits, at each actual representative choose independent liftable differences in Z spanning ell≥ceil(log₂ n) directions. Thus R' contains c on these ell directions and b_01+c(eps_0).

If the L exponent in (6) is ≤1, the row at t_0, modulo these translations, is generated by at most two other edges and at most 2−ell directions of C. Allowing its codimension one in B' gives dim(B'/R')≤5−ell. Consequently the entire fiber costs n·2^(6−ell)≤64.

Otherwise dim L=2 and q preserves both image groups. Relabel so (01) and (23) are precisely the two image groups. In B0, the action is the double transposition of coordinates, of rank-one displacement on the even subspace; its coinvariant dimension is two. By (5), killing b_01+c(eps_0) means the remaining C0 quotient is generated by C. The ell directions of c are killed, so its dimension is at most 2−ell. Hence dim(B'/R')≤2+2−ell, and (6) with L exponent two again gives total ≤64.

### 3b. Single block transposition

Relabel pi=(01), with blocks 2,3 fixed. A nonidentity linear involution on two-dimensional Z has equal image and kernel of 1+L_Z; any affine involution with this linear part has a fixed point on a fixed block. Regularity therefore forces L_Z=1 and eps_2,eps_3 nonzero. We have m≥2; if m=3 we are done. Otherwise there are at most four projected orbits and R' includes b_01+c(eps_0) and c(eps_2).

If dim L≤1, row (1) gives dim(B'/R')≤4, so (6) costs at most 32 per orbit. If dim L=2, the transposition preserves the image groups, with 0,1 one group. In B0 its displacement rank is one, coinvariant dimension two. By (5), the remaining C0 quotient is generated by C and c(eps_2) is killed, so its dimension is at most one. Thus (6) again costs at most 2^(2+2+1)=32 per orbit.

Every single block transposition fiber costs ≤128.

## 4. Kernel fibers with dim L≤1, or displacement rank two

For q∈H\{1}, L_Z=1 by the same fixed-block involution argument. All eps_i∈Z are nonzero, and M_q=span{eps_i} lies in Z with m=1 or 2. Call a point of the projected fiber modulo Z a block point. There are at most four block points if m=2 (rank on V at least m−1), or eight if m=1.

For a liftable block point, let n be the number of liftable projected T-orbits above it. At each actual representative, liftable differences in Z/M_q span at least ell=ceil(log₂ n) directions. Together with M_q they supply squares c on at least m+ell directions. This allows aggregating its n lifts in all bounds below, cancelling a factor 2^ell.

If dim L≤1, row (1) gives dim(B'/R')≤6−m−ell. Thus the total per block point is at most 2^(7−m), giving ≤4·32=128 when m=2. When m=1, let k be the number of liftable block points. If k≤2, the crude 64 per point gives ≤128. If 3≤k≤4, each point has a pair-sum difference to another (at most one differs by all ones), so R' additionally contains a corresponding b_ij+c(z). Use row i to eliminate one of its three edge generators, halving to ≤32 per point. If k≥5, at least three distinct pair differences exist at each point, two sharing a block index (a matching has at most two edges). Use that row to eliminate two edge generators, bounding the total per point by 16 and the fiber by 128.

Now suppose dim L=2 and m=2. The span R' already contains all C. If C0=C, then dim(B'/R')≤3, giving ≤32 per projected orbit, at most four. If C0/C has dimension one, every same-image edge is nonzero modulo C by (5), and every cross edge is nonzero modulo C0 by (4). The crude bound after killing C is 64 per point (there is only one projected T-orbit per block point, because M_q=Z). If at most two liftable points, this suffices. Otherwise each has a pair-sum difference, whose square is nonzero modulo C by the edge properties just proved. Either R' already contains an additional dimension beyond C, or that square supplies one. This reduces the cost per point to 32. Hence again ≤128.

## 5. Extreme kernel fibers: exact bound 192

It remains dim L=2 and m=1. Then all shifts eps_i equal a nonzero epsilon∈Z. J is identity on V and translates the odd hyperplane by epsilon; beta' is identity on B' because it fixes c(Z) and sends each edge to itself (the two added c(epsilon) cancel). For an actual exterior involution y above q, its displacement on V defines a linear map delta:V→B'. This is well-defined because y fixes B' and T centralizes B'. Involutivity gives delta(epsilon)=s(epsilon)=c(epsilon), a translation present at every lift.

Quotient B' by <c(epsilon)> and write B'' for this elementary space, with dimension a''. Project delta to B''. It factors through V/<epsilon>, a four-dimensional space, and the square map likewise becomes a well-defined quadratic map there (b(V,Z)=0). For any projected point differing from y by v∈V/<epsilon>, actual liftability implies

    delta(v)=s(v)  in B''.

At an actual lift over such v, the translation span includes the image of the linear map w↦delta(w)+b(v,w), since replacing y by yk with projection k=v changes displacement by the polar form. This formula is independent of the A-coordinate of an actual lift because B' is central in T/A0 and beta'=1. Thus (6), and the uniform bound 64 per orbit, give the rigorous finite upper bound

    N_q ≤ sum_(v:delta(v)=s(v)) min(64, 2^(2+a''−rank(delta+b(v,-)))).    (7)

We allow every linear delta, not merely those realized by a group. We now enumerate all possible B'' square maps. Choose a basis (epsilon,z1) of Z. B'' is a quotient of the binary seven-symbol space on

    c(z1), b_01,b_02,b_03,b_12,b_13,b_23.

It maps onto B0 (c(epsilon) lies in C0); the prescribed B0 projection of the symbols is (4), with c(z1) zero. The kernel of the seven-symbol projection onto B0 has dimension four. The relation space defining B'' is a subspace of that kernel of dimension at least two because a''≤5. For each of its 67 subspaces in total, keep those of dimension≥2 for which each row generated by c(z1) and the three incident edges has dimension a''−1. This is necessary because before quotienting by c(epsilon) the row is a hyperplane containing c(epsilon). We do not impose further Q-invariance, so the enumeration is a relaxation of all actual possibilities.

Use binary coordinates (a,c,p,z) in V/<epsilon>, with even block coordinates (a,a+p,c,c+p) and z=z1 coefficient. The square is the sum of b_ij for pairs of selected block coordinates, plus z c(z1). The polar form is s(v)+s(w)+s(v+w).

The [case generator](rank5-f64-kernel-cases-agent30.py) enumerates all these subspaces by adjoining every available kernel vector, constructs quotient coordinates, enforces the four row ranks, and outputs 19 cases (one of dimension three, ten of dimension four, eight of dimension five). The [C++ checker](rank5-f64-kernel-check-agent30.cpp) enumerates all 2^(4a'') linear maps delta for each case, tests the 16 vectors v, computes the rank in (7) by binary elimination and sums the displayed integer expression. There are no floating-point operations or numerical optimizations.

Reproduce:

    python3 rank5-f64-kernel-cases-agent30.py > /tmp/cases.txt
    g++ -O3 -std=c++17 rank5-f64-kernel-check-agent30.cpp -o /tmp/check
    /tmp/check < /tmp/cases.txt

Local exhaustive run on 30 November 2026 returned maximum by dimension (160,192,192), overall 192. Hence every such fiber costs at most 192. The enumeration is small, exact and exhaustive over a larger set than the actual group possibilities.

## 6. Aggregation and the last elementary-quotient case

If the block image is D8 (order eight), H has order two. Its image conjugacy classes of involutions comprise one single-transposition class and two double-transposition classes; above any image class there are at most two Q-classes, by lifting conjugacies and counting the two kernel shifts. Thus the outside-kernel cost is at most 2·128+4·64, and the one nonidentity kernel fiber costs at most 192. Total ≤704 outside T.

If the block image has order four, H has order four. All nonidentity involution images are double transpositions. If Q is nonabelian of order 16, its center has size at most four and all noncentral conjugacy classes have size at least two, hence at most nine nonidentity classes. At most three are in H. Charging 64 per nonidentity class and an extra 128 for each kernel class bounds the total by 9·64+3·128=960. If Q is abelian but not elementary, at most eight elements square to one including identity, giving an even smaller total 7·64+3·128=832.

Suppose Q=C2⁴. Here H is a two-dimensional subspace. Exactly as in the [saturated rank-five proof](rank-five-sixteen-orbit-agent5.md), at most eight outside-H elements are eligible. For clarity, form E0=(G/A)/Z with normal U0=U/Z having the four permuted coordinate basis vectors. For each vector-space complement J0 to H in Q, the inverse image of J0 in E0 splits over U0: act on cosets of a coordinate hyperplane, obtaining the binary wreath group with regular J0-action on four blocks. Exterior parity on this split extension is coordinate sum plus a character of J0. A nonidentity complement element acts by a double transposition, whose fixed vectors have even sum, so eligibility requires character value one. At least one of the three nonzero elements of each complement is ineligible. There are 16 complements (graphs of linear maps to H), and each outside element belongs to four. Thus at least four of the twelve outside elements are ineligible.

If one of the three nonidentity kernel elements is ineligible, has m=2, or dim L≤1, its cost is at most 128 (zero if ineligible), so total outside T is ≤8·64+2·192+128=1024.

The sole remaining numerical possibility is dim L=2, all three nonidentity H elements actually eligible and all m=1. Since they act trivially on U0 and each has an exterior involution lift in E0, the inverse image of H in E0 is elementary abelian: every element over each h is a product of an involution lift and a commuting element of U0. Choose a complement H' to U0 in this inverse image. The action of E0 on cosets of H' times a coordinate hyperplane has four binary blocks indexed by Q/H. U0 acts faithfully by independent flips, so the image is the full binary wreath group with regular Q/H-action. The preimage of its regular complement intersects U0 trivially and has order |Q|. Hence E0 splits over U0, with exterior parity equal to coordinate sum plus a character chi:Q→F2.

If chi|H is nontrivial, two kernel elements have character one, so at most six outside elements have character one and are eligible. The total ≤6·64+3·192=960.

If chi|H=0, for every nonidentity q∈H the exterior projected block points in E0 have odd weight, and form just two Q/H-orbits, the four weight-one and four weight-three points. For any one of these weight types with an actual lift, all four block points lift by conjugation. Above a fixed representative block point, every actual lift has liftable differences to the other three block points of that weight. They are the three pair sums incident to the distinguished coordinate (the single present coordinate at weight one, or the single missing coordinate at weight three), up to a Z component. Two of these edges are cross-image edges and have independent images in B0 by (4). Thus R' in (6) kills at least two dimensions of B0, leaving at most one. Together with c(M_q) and liftable differences inside the chosen block point, which kill c on 1+ell directions, (5) leaves at most 2−ell dimensions of C0. With L exponent two, the bound per projected T-orbit is at most 2^(2+1+2−ell)=32/2^ell. Aggregating the n≤2 liftable orbits at this block point gives at most 32. Full G-conjugacy permits using only one block point of each weight type. Therefore each of the three kernel fibers costs at most 64, and the total is ≤8·64+3·64=704.

All cases now give at most 1024 outside T. Adding the single distinguished class yields N≤1025. Together with the eight-point and balanced polar-rank-four proofs, this proves every F=64, d=5 case.

## Scope

The argument is analytic except for the explicit finite binary certificate (7), with no restriction on the exponent of A or order of G. The maximal rank-six case was already covered by the central-Frattini theorem. At F=64 the unrestricted remaining ranks are at most four. Review requested in particular of the class-three Jacobi identity and its consequences (4)–(5), the displacement-to-square finite reduction, and the split parity case. Comprehensive novelty and independent verification pending; no new original-problem count.
