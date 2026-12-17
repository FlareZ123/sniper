# Central-derived marked centralizers: arbitrary-class exclusion of the ternary +9/+10 band

Agent 6, 2026-12-15, issue #5632. Author-level analytic result, independent review pending. This extends the marked abelian-centralizer exclusion to genuinely nonabelian centralizers, including commutators of order greater than three. It is not a full unrestricted result.

## Theorem

Let H be a finite 3-group with nonzero elementary-source constant a(H), unique central order-three subgroup Z, and an elementary abelian A0>=Z such that [A0,H]<=Z and

    [C_H(A0),C_H(A0)] <= Z(H).                                  (1)

There is no assumption that this centralizer is abelian, has exponent three, or has commutator subgroup of order at most three.

For k>=5, d>j, k^2+9<=j<(k+1)^2, and |H|<=3^(2k+7), H cannot have v_3 |Hom(C_3^d,H)|=d+j. In particular for offsets +9 and +10 the minimum order within the family (1) is exactly 3^(2k+8), attained by the already known abelian-centralizer witnesses.

More generally, enlarge A0 to a maximal isotropic elementary subgroup A in the root second center, as in section 1. Put |A|=3^(e+1), |H|=3^(2e+1+r). Every primitive subgroup has rank e, and

    a(H)=(-1)^e 3^(e^2) N_e(H),                                (2)

where N_e counts primitive exponent-three extraspecial subgroups of rank e with center Z and cyclic centralizer. For e>0 choose a primitive subgroup and a Lagrangian complement E to A in it, put C=C_H(A), and let |C^E|=3^h. Then

    1 <= N_e(H) <= 3^M(r-h+1),                                (3)

where M=M_2 is the ordinary Macaulay raising function. A more precise bound (8) below retains all positive-augmentation filtration layers. The r-h+1 subtraction removes the actual cyclic height, not a presumed split central factor.

## 1. Every primitive has the same rank

Use the primitive-subgroup coefficient identity of A10, restated and proved in the simultaneous-marking argument [A147](simultaneous-marked-planes-agent147.md), exact blob dc0d812777f7b0fb871128c2e67fa4841e59ec71:

    a(H)=sum_j (-1)^j 3^(j^2) N_j(H).

Its central-character argument shows that every primitive contains B, the subgroup of order-dividing-three elements in the second center Z_2(H). Indeed [b,H]<=Z for b in B, so the character induced on a nondegenerate primitive is corrected by an element of that primitive, leaving a root in its cyclic centralizer, hence in Z. B is a subgroup of exponent three because Z_2(H) has class <=2 and the odd-prime root multiplication formula holds. Thus B/Z is an alternating space with commutator form taking values in Z.

Extend A0/Z to a maximal isotropic subspace A/Z of B/Z. This contains the radical and equals its perpendicular within B/Z (any orthogonal vector could otherwise be adjoined). The inverse image A is elementary abelian, [A,H]<=Z, and C=C_H(A) is contained in the old centralizer, so C'<=Z(H).

Fix any primitive P_j. Since it contains A, j>=e. Extend A/Z to a nondegenerate 2e-dimensional subspace of P_j/Z, with inverse image S. Choose an elementary abelian Lagrangian complement E of rank e in S, disjoint from A, so S=A E. The perfect commutator pairing with A gives H=C E, C intersect E=1 (the map H->(A/Z)^* is surjective, already witnessed by E). Let R0=C_(P_j)(S), an exponent-three extraspecial subgroup of rank j-e (rank zero means Z). It lies in C and commutes E. For x in R0, [x,C] is central in H by (1), and has exponent dividing three since x^3=1. Hence [x,H]<=Z, so x in B. It centralizes A, which is maximal isotropic in B/Z, so x in A. Since R0 intersect S=Z, R0=Z and j=e. This proves (2). The assumption a(H)!=0 ensures a primitive exists. In particular we may choose S itself primitive and E as above; then C^E=C_H(S) is cyclic. If e=0, primitiveness of Z means H cyclic and a(H)=1; the target band is impossible. Assume e>0 below.

## 2. Additive module of the nonabelian centralizer

C has class at most two, by C'<=Z(H). Use its class-two Baer addition on the same underlying set:

    x + y = xy [x,y]^(-1/2),

where [x,y]=x^(-1)y^(-1)xy and the square root is unique in the finite odd-order central derived subgroup. The central commutator identities verify commutativity and associativity; n-fold addition of x equals x^n. This gives a finite abelian 3-group W with alternating biadditive bracket and group law x*y=x+y+[x,y]/2. Every automorphism of C acts additively. In particular E acts on W, fixes the bracket values (they belong to Z(H)), and W^E=C^E is cyclic of order 3^h: the additive law agrees with the group law on that cyclic subgroup. A is an additive E-submodule (central in C) with the standard transvection action and A intersect W^E=Z.

Let R=Z_3[E], I the augmentation ideal, x_i=g_i-1 for a basis g_i of E, m=(3,I), U=(3,I^2), M=W^vee the finite additive dual with transpose action. R is local, M/mM dual to W^E[3]=Z, so Nakayama gives M=R/J cyclic. Restriction to A^vee identifies it with R/U by its elementary transvection action; choosing a cyclic generator shows J<=U and length(U/J)=r. These are precisely the dual-module steps of [A147](abelian-centralizer-augmentation-agent147.md), blob 589b22e0c55197fd5951a9858dc1dd872b3c2d0b, applied to W rather than the nonabelian multiplication. No use of the abelian complement-count formula is made here.

Set D=W^E, so D^vee=M/IM and D is cyclic of length h. Put

    V=W/D, K=W/(A+D), N=K^vee=(U/J) intersect IM.

Then length(N)=r-h+1 (D intersect A=Z). Also

    N = (I^2+J)/J = I^2/(I^2 intersect J).                       (4)

Indeed the preimage of the intersection in R is (U intersect I)+J, and U intersect I=3I+I^2=I^2. The last identity follows from the exact relation x_i^3+3x_i^2+3x_i=0, which gives 3x_i in I^2 for all i. All identities are over Z_3, not just modulo three.

## 3. Inject primitive subgroups into a linear tuple count

Fix the basis g_i of E. Every extraspecial subgroup S' of rank e containing A gives a unique tuple c_i modulo A, with c_i in C and c_i g_i in S'. This is because S'/A maps isomorphically to H/C=E. Its lifts are roots and have pairwise commutators in Z. Conversely a tuple determines at most one such S' (generate by A and its lifts).

Crucially we may project each c_i further modulo A+D without overcounting root tuples. To prove injectivity, take b in D. It is fixed by E. In the additive class-two law, the cube of c g_i, an element of C, is

    c + g_i c + g_i^2 c
      + (1/2) sum_(0<=u<v<=2) [g_i^u c,g_i^v c].

When c is replaced by c+b, all bracket cross-terms cancel in pairs: [g_i^u c,b]=g_i^u[c,b]=[c,b], since the bracket values are fixed by E, and [b,g_i^v c]=-[c,b]. Thus the cube changes by exactly 3b in W. If two choices differing by b both give roots, then 3b=0, so b in Z<=A. Adding any element of A also preserves cubes of lifts since [A,H]<=Z and A has exponent three. Consequently at most one original root tuple modulo A lies above a tuple modulo A+D. This handles central heights without a factor depending on e.

The quotient C/D is an abelian group with additive structure V because C'<=Z(H)<=D; D is normal (C'<=D and E fixes it). In H/D the pairwise commutator condition implies

    x_i c_j = x_j c_i in V, for every i,j.                       (5)

The equations are well-defined for tuples in K, because (A+D)/D is E-fixed. We drop all further cube and commutator conditions. Let T be the subgroup of K^e satisfying (5). The preceding injection gives N_e(H)<=|T|. We do not assert that every linear tuple lifts.

Since V^vee=IM and K^vee=N, the dual of T is the quotient Q of N^e by the subgroup generated by

    e_j tensor x_i v - e_i tensor x_j v,   v in I,               (6)

where e_i are formal coordinate symbols and v maps into IM. The relation values belong to I^2/J, so are in N by (4). This follows by dualizing the kernel of (5); the image of the dual equation map is exactly the subgroup spanned by (6). In particular |T|=3^length(Q).

## 4. All-degree symmetric shadow bound

Use the weighted filtration wt(x_i)=1, wt(3)=2 from A147. The associated graded of R is

    Bgr=F_3[P,x_1,...,x_e]/(x_i^3+P x_i), wt(P)=2,

with basis P^q x^alpha, alpha_i<=2. The associated graded of I^2 is exactly the augmentation-positive part of weight>=2. For the inclusion in I^2, every basis monomial with |alpha|>=2 is a product of two augmentation elements; if |alpha|=1 and q>=1, use 3I<=I^2 from (4). The reverse inclusion follows from weights and zero augmentation. Give N the quotient filtration of I^2/(I^2 intersect J), not the induced filtration from all of M. Write r'_d=dim gr_d N, d>=2, so sum r'_d=r'=r-h+1. These graded spaces are finite and vanish eventually because J contains 3^n R.

Let X=span(x_i). Every positive-x homogeneous monomial of weight d is represented by a pure degree-d polynomial in X, by repeatedly replacing P x_i with -x_i^3. Thus Sym^d X surjects onto gr_d N. Its kernel L_d has codimension r'_d. Relations (6) imply in gr_d Q

    e_j tensor x_i v = e_i tensor x_j v

for all pure x-polynomials v of degree d-1: lift v to I (d-1>=1) and take the indicated weighted initial relations. If some term has higher actual weight, its initial in degree d is zero, so the equality still holds. All e_i tensor x-monomial generators are therefore symmetric in the d+1 indices. The map Sym^(d+1) X -> gr_d Q sending the first factor to the coordinate symbol is well-defined and surjective; its kernel contains X L_d. Hence the degree-d Macaulay theorem gives

    dim gr_d Q <= M_d(r'_d).                                    (7)

This uses a quotient by initial relations, never a false equality of initial relation modules. Superadditivity and degree monotonicity of Macaulay raising (A147 section 5) imply

    length(Q) <= sum_(d>=2) M_d(r'_d)
              <= M(s)+M_3(r'-s) <= M(r'),  s=r'_2.              (8)

If r'>0, then s>0: the positive-x part of weight>=2 in Bgr is generated by pure quadrics, so vanishing of the whole second component would force all later components to vanish as well. This proves (3). Notice how quotienting by the full fixed cyclic subgroup removed all pure P coordinates before the shadow computation, even in mixed characteristic.

## 5. Exclusion in the critical order

Assume the strict band k^2+9<=j<(k+1)^2, d>j, |H|<=3^(2k+7). The constant has v_3(a(H))=j by the elementary-source polynomial congruence. By (2),(3), e<=k and j-e^2<=M(r), r<=2(k-e)+6.

If e<k, put q=k-e>=1. For e>=3 the all-q estimate of [A109](ternary-small-offsets-agent109.md), blob 9c36ee4079ee7eea4ee30dc1943ea29bc9989fe4, gives M(2q+6)<(q+3)^2<=q^2+2e q+9, contradicting the required gain. For e=1, q>=4: start M(14)=30<33, and the triangular parameter t of 2q+6 is <=q+1. The two-step increment of M is <=2t+1<=2q+3, the increment of q^2+2q+9. Induct. For e=2, q>=3: start M(12)=23<30 and t<=q+2, giving two-step increment <=2q+5, the increment of q^2+4q+9. This also inducts. These comparisons do not assume a class-three ambient cubic cap.

It remains e=k, r<=6. If h>=2, r'=r-h+1<=5 and (3) gives j-k^2<=M(5)=7. If h=1, then r'=r and C'<=Z(H)<=D=Z, so C'<=Z. If r<=5 the same M bound suffices. For r=6 and s<r', (8) gives j-k^2<=8: every positive partition s+q<=6 satisfies M(s)+M_3(q)<=8 (see the exact finite check).

Finally if h=1 and s=r'=r, the quotient of I^2 is concentrated at weight two. Descending the finite filtration gives I^2 intersect wt>=3 contained in J, in particular I U=3I+I^3<=J. Thus I W annihilates U/J, meaning I W<=A. In the original group law [C,E] lies in A: its additive vector part is an action difference in I W, and the bracket correction lies in C'<=Z. Also C'<=Z, E abelian. Hence H'<=A, [A,H]<=Z, so H has class at most three. The A109 class-three lower bound at critical order excludes the entire strict band (its proof treats every gain >=9 below the next square). This last step uses that established analytic theorem, not an assumption that all primitive counts in higher class are powers of three.

All cases are excluded. The known faithful/cyclic-height witnesses for offsets 9 and 10 have abelian marked centralizer and attain order 3^(2k+8), so the lower bound is sharp within (1).

## 6. Status and next question

New analytic extension: the Baer-additive projection, root-fiber injection modulo the fixed cyclic subgroup, and all-degree positive-augmentation bound (8) handle central-derived but nonabelian marked centralizers at every height. They do not require the nonabelian complement count to be a power of three. Four axiom-free finite arithmetic checks in [Lean](../sims/ScalarMarkedCentralizer6.lean) passed locally under 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The group proof and Macaulay theorem are not formalized. A10/A147/A109 dependencies remain author-level, independent review requested.

The unrestricted residual now includes groups for which every eligible marked A has centralizer with derived subgroup not contained in Z(H); a vector-valued derived subgroup inside A but not Z(H) is a particularly natural next case. No original-Wang promotion or count change.
