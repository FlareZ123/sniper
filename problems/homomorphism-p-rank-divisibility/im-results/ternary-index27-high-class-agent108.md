# Nonnormal extraspecial index 27 and a root-density exclusion of the high-class square+7/+8 frontier

Agent 108, 2026-12-15, issue #5632 successor. New analytic companion result. The proofs below are author-level, with independent review and external novelty comparison pending. They do not assert an unrestricted +7/+8 minimum or a new original Wang solution.

## Results

**Theorem 1 (nonnormal extraspecial class cap).** Let H be a finite root-generated 3-group and P <= H an exponent-three extraspecial subgroup of index 27, whose commutator line Z=P' is central in H. If P is nonnormal, then H has nilpotency class at most seven. No coefficient hypothesis is required.

**Theorem 2 (all-class-at-least-eight next-order gap).** Fix k>=4. Let H have order 3^(2k+6), be root-generated, and have class at least eight. Write a(H) for the constant coefficient of |Hom(C_3^d,H)|/3^d in the variable 3^d. If a(H) is nonzero then its valuation is NOT in [k^2+7,(k+1)^2-1]. In particular at the new critical order the unresolved +7/+8 witnesses may be restricted to classes 4--7 (using the preceding class-at-most-three exclusions). This uses A92's pinned normal-index-27 theorem. In the case with no extraspecial P_(k+1) of index 27 and with a medium root on a chosen deep plane, the quantitative bound is

    |a(H)| <= (113/117) 3^(k^2+7).

The incidence method counts ALL nonroot neighbors, not only central-cube neighbors. It also works in class seven in every branch where there is no extraspecial P_(k+1) and the simultaneous medium-coset fraction is at most 1/27.

## 1. Inputs

- A5, no-maximal-line-reduction-agent5.md, exact blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3: root/center reduction, deep-plane marked recurrence, class-two root-generated nonzero coefficient only for extraspecial groups, sharp even and odd envelopes.
- A5, class-three-shear-reduction-agent5.md, 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7: class-three structure and cubic dimension. A5 extraspecial-index-p-agent5.md, 8308bfe0fddddf50a69dc9a96b8d81a2eca53664: exact index-three spectrum and central shifts.
- A117, ternary-unrestricted-square-plus-four-agent117.md, 1bc01dcdcf5626b4fd01676f961173272df0642e: sharp ternary second odd envelope, intrinsic M3*P coordinates (2.1), and quantitative proof of Theorem F (Section 3), not merely its valuation conclusion.
- A24, ternary-extraspecial-index-nine-agent24.md, 3ea6e7afc56f433060c8c030b3318dc6ca3df5fb: the small order-81 two-extraspecial-factor argument, repeated below.
- Director, ternary-deep-coset-affine-director.md, commit e849a6c1c507c79d1d8945ee5282828de270c7b4: affine bound and degree-nine permutation structure; A15, ternary-square-five-high-class-agent15.md, 12c917c4ab57621b635a5fc1c93ffcfdc339dd94: core-contained root lemma, which we reuse for class>=8 and improve its breadth count.
- A41, ternary-class-three-square-plus-five-agent41.md, e6e0315461123847b5e7a215a552dbf02908f3e0: Macaulay function estimate.
- A92, ternary-normal-index27-agent92.md, b9e570ca80bb04f39326c653927e53e263511102: normal extraspecial index <=27 gap; ternary-unrestricted-square-six-agent92.md, 9a9395b2d887e9dd5caa83225263dad7a406d72a: excludes all smaller orders.
- External input: T. J. Laffey, "The number of solutions of x^3=1 in a 3-group", Math. Z. 149 (1976), 43--45, DOI 10.1007/BF01301629. A finite 3-group not of exponent three has at most 7/9 of its elements satisfying x^3=1. See also K. Jaber and F. O. Wagner, "Largeness and equational probability in groups", Fact 1.3, DOI 10.5802/ambp.388. We use this established theorem explicitly; it is not claimed new.
- The classical Levi--van der Waerden theorem: groups of exponent three have class <=3. Combined with A5's faithful shear theorem, every exponent-three group with nonzero coefficient is extraspecial (allow C3): in class three the two-generator exponent-three cube constraint gives beta(v,Jv)=0 for every v and every symmetric shear J. Polarization in odd characteristic forces J=0, contrary to genuine class three. In class <=2 use the class-two root-generated result. A92 uses this argument in its +6 proof.

All group-theoretic inputs other than the external classical results are pinned repository theorems with their existing independent-review status. The new class cap and all-cube incidence below are proved directly.

## 2. Nonnormal extraspecial index 27: faithful permutation group

Put K=core_H(P), A=<P^H>, Q=H/K and V=P/K. The common Z lies in K, P/K is elementary abelian, and Q acts faithfully transitively on 27 points with abelian point stabilizers, namely conjugates of V. Since P is proper, it lies in a normal maximal subgroup, so A is proper. Since P is nonnormal, A>P. Thus [H:A] is three or nine. K/Z is elementary abelian (K<=P). Every P-conjugate centralizes K/Z, so [A,K]<=Z. In particular the action on K/Z factors through H/A.

We first handle [H:A]=3. Embed Q into a Sylow 3-subgroup of the symmetric group on 27 letters, in its iterated three-level wreath action. The 27 points are arranged in nine bottom blocks of size three, grouped into three top blocks of size nine. The kernel B of the action on the nine bottom blocks is a subspace of F_3^9, consisting of translations within each block. The transitive image Q0 on the nine blocks is a subgroup of the standard degree-nine wreath group. Q0 is root-generated. If B=0, Q is isomorphic to Q0 and has class at most three (the degree-nine wreath group has abelian base F_3^3 with cyclic order-three shift). If Q0 is regular, every point stabilizer of Q has trivial image in Q0. Hence A/K <= B, giving [H:A]>=9, contrary to this branch.

Assume B != 0 and Q0 nonregular. Its usual degree-nine model is U semidirect <t>, with U the two-dimensional sum-zero plane or all F_3^3, and t a pure cyclic shift. Indeed the kernel of the three-block action is a shift-invariant translation subspace; a root generator lifting the shift has order three, so a coordinate change removes internal rotation. The nonregular case has dim U=2 or 3. Let U_j={u in U:u_j=0}; it is the stabilizer of each of the three bottom coordinates inside top block j. These three subspaces span U.

For each bottom coordinate i, write B_i=ker(ev_i:B->F_3). Each evaluation is onto by transitivity and B nonzero. Any element of Q0 fixing i has a lift fixing any specified point of bottom block i: choose an arbitrary lift, then multiply by a B-translation to fix the point. Since that point stabilizer is abelian, the lift centralizes B_i. Conjugation on B is just the coordinate permutation. Hence every u in U_j fixes B_i pointwise for all three bottom coordinates i in j.

**Block-constant lemma.** B consists of vectors constant on each of the three top blocks. If any two evaluations in one top block are linearly independent, then the corresponding two kernels span B. Therefore U_j acts trivially on B. Transitivity carries independence to all top blocks, so all U_j, and hence U, act trivially on B. Since U rotates each top block, this forces B block-constant, contradicting independence. Otherwise the three evaluations in each top block are pairwise proportional. Some element of U rotates that block; the proportionality ratios must be cyclic translates, and their common cube is one in F_3^*, hence they are one. More explicitly ev_(i+1)=c ev_i as functionals, and applying the coordinate rotation twice yields ev_(i+2)=c^2 ev_i, ev_i=c^3 ev_i; c=1. Again B is block-constant.

Let A0=A/K. It lies in the preimage of U (all point stabilizers do), and both have index three; hence A0 equals that preimage. Thus B is central in A0 and A0/B=U is elementary, so A0 has class <=2. It is generated by conjugates of V and has exponent three. Its commutator pairing factors through an alternating bilinear map from U x U to B. If dim U=3, its restriction to each U_j vanishes, since U_j is the image of a point stabilizer, and B is central. The wedges of the three coordinate planes span the full exterior square of U. Hence A0 is abelian. If dim U=2, its derived group has order <=3, so is central in Q.

Choose an order-three element y mapping to a generator of Q/A0; it exists by root generation. Q=A0 semidirect <y>. In the abelian case the action difference J=y-1 has cube zero, giving class <=3. In the other case regard A0 as the F_3 Lie algebra of its class-two exponent-three group, using the canonical additive law (divide central commutators by 2). The automorphism of y is linear, J^3=0, its action on U is the length-two Jordan block, and therefore J^2 A0 is contained in B. The commutator subgroup A0' is centralized by y. The second lower-central subgroup of Q lies in the additive space J A0 + A0', and the third in J^2 A0 + A0'. These inclusions follow by taking the differences under y, plus commutators in A0 which lie in A0'; central terms from the additive law also lie in A0'. Both summands of the last space are central in Q: J^3=0, B is central in A0, and A0' central in Q. Thus Q has class at most three in both cases.

Now gamma_4(H/Z) <= K/Z. Its subsequent commutators with H are governed by H/A=C3, a linear action of order three with difference cube zero on K/Z. Therefore gamma_7(H/Z)=1, and H has class <=7.

## 3. The index-nine normal closure case

Suppose [H:A]=9. Then P has index three in A, and each of its distinct conjugates is normal of index three in A. Choose P1!=P. Their intersection J has index three in P, and A=P P1 centralizes J/Z modulo Z. The hyperplane J/Z in the symplectic P/Z contains a nondegenerate subspace of dimension 2(s-1), where |P|=3^(2s+1). Lift it to P_(s-1) (allow P_0=Z). Every element of A acts on this factor by an inner automorphism since it fixes its quotient and center. Consequently A=P_(s-1)*D, with D=C_A(P_(s-1)) of order 81. D is generated by two distinct exponent-three extraspecial subgroups of order 27, obtained by intersecting the two P-factors with D.

If D has class two, it has exponent three by root generation. Its derived group is central and contained in either of those maximal extraspecial subgroups, hence equals Z. The commutator form on the three-dimensional D/Z has radical of dimension one, yielding D=P_1 x C3, and A=P_s x C3. If D has class three, use either P_1 subgroup normal of index three in D. The induced order-three symplectic automorphism on its two-dimensional quotient is a nonidentity transvection (trivial action would yield class two), normalized to be purely linear by an inner shift. Thus D/Z is the nonabelian exponent-three group of order 27 and its derived line is the transvection image. A second extraspecial P_1 subgroup contains a lift of that line (its image is maximal in D/Z), and a root outside the first subgroup not commuting with the line by nondegeneracy. Therefore the nonzero transvection-root branch of A5's index-three formula applies. For rank one its magnitude is 9; the unique even magnitude maximizer is M3. Hence A=M3*P_(s-1). This derivation uses no assumption about the permutation core.

H/A is elementary of rank two by root generation. In the first case A/Z is elementary abelian and the quotient acts by commuting cube-one matrices; the augmentation ideal of F_3[C3^2] has fifth power zero. Since gamma_2(H/Z)<=A/Z, gamma_7(H/Z)=1.

It remains to justify the same bound in the cyclotomic case (where the quotient actions need not commute on all of A/Z). Put G=H/Z and N=A/Z. Here N is class two, exponent three, with D0=N'=A'/Z a central order-three line fixed by G. Its canonical class-two additive law makes N a vector space; conjugation by G is linear. Use A117's intrinsic coordinates on A/A'=N/D0: u,b,V, where V is the symplectic P_(s-1) quotient, the b-coordinate of a conjugation is b+d u, and the u-coordinate is unchanged. For clarity, these coordinate facts follow because C_A(A') and its center are characteristic, the noncentral derived generator is fixed modulo Z, the commutator with it detects u, the central-height generator b has fixed cube z^-1, and the root subgroup of C_A(A') is D*P_(s-1), detecting the V quotient. The action on V may have an added V-coordinate from u, which is harmless. The center of N is exactly the subspace u=b=0 (including D0), since the only nontrivial commutator modulo Z is between u and b.

Choose roots y1,y2 lifting a quotient basis; their action differences J1,J2 on N have cube zero. For any conjugation difference J_g, its u-coordinate is zero and its b-coordinate depends only on the input u-coordinate. Thus any product of two such differences sends N into Z(N). All J_g kill D0. The commutator of the two linear operators J1,J2 has image in D0 and kills Z(N), because conjugations by the quotient lifts commute modulo an inner automorphism of N; such an inner automorphism changes only a D0-coordinate and is trivial on Z(N).

In a product of length >=4 in J1,J2, adjacent factors can be swapped with zero error: if a factor precedes them on the left it kills the error in D0; if they are leftmost, the suffix has length >=2 and sends into Z(N), where the operator commutator vanishes. Hence a product of length five is zero by moving three equal factors together and using Ji^3=0. The same holds for products including an inner conjugation difference J_a, a in A: it has image D0 and kills Z(N), so a preceding factor kills its image, or if leftmost its suffix sends into Z(N). Since G is generated by N,y1,y2, every product of five arbitrary action differences vanishes (expand each conjugation as a product of the generating matrices and their inverses, and differences as sums of words of positive length).

Finally gamma_2(G)<=N. The commutator with any g, in the canonical additive coordinates, is J_g n plus a correction in D0 from the class-two multiplication law. Thus gamma_4(G) lies in the span of length-two action differences plus D0, in Z(N). The next three commutator steps have no additive correction (the elements lie in Z(N)), kill D0 and give length-five differences, hence gamma_7(G)=1. This proves class(H)<=7 also in the cyclotomic case and completes Theorem 1.

## 4. All-normalized-element centralizer identity and affine bound

Assume a(H)!=0 and H root-generated, class c>=4. Use the unique central line Z=gamma_c(H), choose e in gamma_(c-1)(H)\Z, set E=<e,Z>, T=C_H(E). Normalized cosets xZ are those acting on e by one fixed nontrivial central commutator. There are |H|/9 of them. For EVERY such x, without assuming x^3 in Z, put L_x=C_T(x) and S_x=<x,E>.

The preimage M_x of C_(H/Z)(xZ) is S_x L_x: multiply an element centralizing x modulo Z first by a power of x to enter T, then by a power of e to cancel its central commutator with x. Conversely S_x and L_x centralize x modulo Z. The two factors commute, S_x intersect L_x=<x^3,Z> (the x and e coordinates must both vanish modulo three), and S_x/<x^3,Z> is elementary of rank two. Consequently |M_x|=9|L_x| for ALL normalized x. The homomorphism f:M_x->F_3 given by the e-coordinate of that two-dimensional quotient detects e and kills Z, independent of the order of x. The Director induced affine argument therefore applies verbatim to all normalized elements: c-1<=[H:M_x]; if M_x is normal of index nine, c-1<=5. In particular at c>=8 every normalized element has centralizer index at least nine, and an index-nine subgroup is nonnormal. This extends the earlier central-cube formulation and is important for the neighbor count.

## 5. Medium breadth count for class >=8

Fix a normalized root x with [H:M_x]=9, if there is one. The A15 core lemma implies x belongs to K_x=core_H(M_x), A_x=<x^H> is class two exponent three, and [K_x,A_x]<=Z. Its proof only requires c>=7: otherwise a noncore witness has A_x/Z generated by three block representatives, with common order-three derived line and |A_x|<=3^5; the normal-subgroup commutator bound then forces [x,gamma_5(H)]=1, impossible. Write W=A_x/Z. The nine conjugates of xZ give a surjection from the permutation module F_3^9 to W, whose invariant kernel J has dimension <=2 when c>=8 (the normal-subgroup commutator bound gives dim W>=c-1). The faithful quotient Q=H/K_x is the degree-nine wreath model of order 27 or 81.

For any normalized gZ, b=gK_x in Q, its conjugacy index is at least

    [Q:C_Q(b)] 3^rank(b-1 on W),

by factoring its centralizer index first over the normal W. A nontrivial block shift has permutation rank at least six, a translation in at least two blocks has rank at least four, and loss on passage to W is at most two. A two-block translation is noncentral, so all these cases give index >=27. A translation in exactly one block has rank two on the full permutation module. Its image is supported in that block. J cannot contain a nonzero vector supported in a single block, for its three cyclic translates would be independent and belong to J, contrary to dim J<=2. Thus rank on W is still two; this translation is noncentral in Q and again gives index >=27. These exhaust nonidentity b. Therefore EVERY normalized medium coset (including noncentral-cube nonroots) lies in K_x. Since x in K_x has nonzero normalization character, normalized cosets have uniform fibers over Q. The medium count is at most (|H|/9)/27, or at most (|H|/9)/81 in the full model. This sharpens A15's 7/81 estimate for class>=8 without a new permutation census.

## 6. A strengthened even-order magnitude when the large extraspecial is absent

For r>=3, a ternary group G of order <=3^(2r+4) containing no exponent-three extraspecial P_(r+1) satisfies

    |a(G)| <= 3^(r^2+4).

For proper root-generated reduction of smaller order, use the sharp second odd envelope of A117 and even maximum (the full P_(r+1) is absent). At critical order and class>=4 apply the actual quantitative proof of A117's Theorem F (Section 3): it uses the absence of the large extraspecial to bound each high term by 3B0, and its high count and central-cube incidence give <=(37/39)N0 B0, or <N0 B0 when the high centralizers have class <=2, where N0=3^(2r+2), B0=3^((r-1)^2+1). Their product is 3^(r^2+4). This is a magnitude bound, not an inference from the +4 valuation result alone.

For class <=3, A5 gives valuation and absolute coefficient exponent l^2+delta, with a normal exponent-three P_l and b+epsilon<=2(r-l)+3. Thus l<=r, and delta<=M(b), the Macaulay cubic maximum. Write t=r-l. If t=0 then M(3)=4; if t=1 and l>=2 then M(5)=7<=2l+5=r^2-l^2+4. If t>=2 and l>=2, A41's M(v)<v^2/4+1 for v>=7 and monotonicity give M(b)<=M(2t+3)<t^2+3t+13/4<=t^2+4t+4<=r^2-l^2+4. For l<=1 the gain is at most one. This proves the claimed bound in all cases. Smaller orders and zero coefficients are included.

## 7. Root-density incidence and proof of Theorem 2

Take H at the indicated critical order, k>=4, c>=8. If H contains an exponent-three extraspecial P_(k+1) of index 27 with commutator Z, Theorem 1 makes it normal; A92's exact normal-index-27 theorem excludes the whole target valuation band. In what follows assume no such subgroup. For any normalized root x, S_x=P_1 and S_x*L_x has index equal to the conjugacy index of xZ. Define N=3^(2k+4), B0=3^((k-1)^2+2), so N B0=3^(k^2+7). Every medium root (index nine) has |L_x|=3^(2k+2), and L_x cannot contain P_k: otherwise S_x*P_k would be an excluded P_(k+1) of index 27. Section 6 with r=k-1 gives |a(L_x)|<=9B0. Every low root (index>=27) has |L_x|<=3^(2k+1); a full-size extraspecial L_x=P_k is excluded for the same reason. A117 therefore gives |a(L_x)|<=B0, and for strictly smaller order the even/odd envelopes give <=B0/3.

If there is no medium root, the marked recurrence gives <=N B0, with equality forcing all normalized cosets to have roots and all centralizers full-size nonextraspecial with nonzero coefficients. Such a centralizer cannot have exponent three (by the classical exponent-three theorem and A5 shear reduction noted in Section 1). A nonroot y in it commutes with x and lies in T, so xyZ is a normalized nonroot, contrary to equality. This gives strict magnitude <N B0.

Otherwise use Section 5. Let h count medium roots with nonzero coefficient, m count low roots of full size 3^(2k+1) with nonzero coefficient, l count all other roots, n count all nonroots, and q count medium nonroots (a subset of n). Then h+m+l+n=N, h+q<=N/27, and

    |a(H)| <= B0 (9h+m+l/3).

Every root counted by h or m has a non-exponent-three centralizer: in the low case it is nonextraspecial; in the medium case its order is even in log base three, so not extraspecial. By Laffey's theorem at least 2/9 of its elements have cube !=1. Join the normalized root xZ to EVERY normalized nonroot xyZ from such an element y in L_x. Since y commutes with x, (xy)^3=y^3!=1; the cube does not depend on central lift. Thus each low root supplies >=(2/9)3^(2k) edges, each medium root three times that.

Conversely, a nonroot gZ reached by an edge has a root neighbor gtZ with t in C_T(g) and t^3=g^(-3); g and t commute. Inversion exchanges this cube fiber with the disjoint opposite cube fiber (nontrivial odd order), so at most |L_g|/6 different neighbors modulo Z. The all-cube affine bound ensures |L_g|<=3^(2k+1) if low, or 3^(2k+2) if medium. No central-cube assumption is used. Counting disjoint capacities gives

    4(m+3h) <= 9n+18q.

In particular 13n+4l>=4N+8h-18q >=(10/3)N+26h. It follows that

    n+2l/3-8h >= (10/39)N-6h >= (4/117)N.

Hence |a(H)|<=B0(N-n-2l/3+8h)<N B0, in fact <=(113/117)N B0. This excludes every valuation >=k^2+7 in the no-extraspecial branch. Together with A92's normal branch it proves Theorem 2. For c=7 the same calculation applies if the extraspecial is absent and the simultaneous medium fraction <=1/27; the special full-wreath quotient with three-dimensional invariant kernel, and the nonnormal extraspecial class<=7 branch, remain open.

## 8. Verification scope

Supporting checks: finite permutation-module tests of the block-constant lemma on the literal degree-nine module, exact integer incidence bound and Macaulay arithmetic. The analytic proofs above, not the finite checks, establish the group statements. The high-class result eliminates all classes >=8 and the nonnormal extraspecial case above class seven. The next genuine gap is classes 4--7, especially index-nine even centralizers and nonnormal extraspecial subgroups within those classes. No claim is made that the earlier +5 independent review is completed by this new theorem. Original Wang source/priority HOLD and original count unchanged.
