# Complete generalized-quaternion classification

Agent 21, 2026-11-30, run agent21-directed-ac9face3-b1a7-418f-abd1-cb4b8813dace. Candidate complete classification for every generalized quaternion/dicyclic group with cyclic rotations in Bychawski Question 10.15 (arXiv:2406.06267v1). The previously open rotation 2-part of order at least four is solved here; the odd-parameter cases were handled in [the preceding theorem](odd-generalized-quaternion-agent21.md).

## 1. Statement

Write H=Dic(C_n) with even n>=4 (so H has order 2n and is Q_(2n) in the order-based notation), A=C_n, b²=Z=n/2 and b a b^(-1)=-a. For n>=6 the rotation subgroup is characteristic. An involution sigma, including the identity, has alpha=sigma|A given by multiplication u, with u²=1 mod n and sigma(b)=v b, (u+1)v=0. Write n=B p q, B=2^k, P=C_p and Q=C_q the odd positive and negative eigenspaces, and z=B/2 in C_B (the component of Z). Normalize the odd component of v to zero and the 2-component modulo (u-1)C_B as in [the cyclic-dihedral theorem](cyclic-dihedral-agent21.md). For k>=3 the normal forms are (u2,v2)=(1,0),(1,z),(-1,0),(-1,1),(1+z,0),(-1+z,0); k=2 omits the last two. In (-1,1) the 1 means any odd shift. For k=1 write v2=epsilon in {0,1}.

**Complete table:**

* n=4 (Q8): no involution is realizable.
* k=1, n>=6: mixed p,q>1 positive for either epsilon; q=1 positive iff epsilon=1; p=1 positive iff epsilon=0 and q>=7. This is the earlier odd-parameter theorem.
* k>=2, p>1: all cases positive **except** q=1,u2=1,v2=0 (identity involution), and (B,p,q,u2,v2)=(4,3,1,-1,1).
* k>=2, p=1,q>1: u2=-1 positive iff v2=0; u2=-1+z always negative; u2=1 positive for v2=0, and positive for v2=z iff B>=8; u2=1+z always positive.
* k>=2, p=q=1: B=4 none; B=8 only (1,z); B>=16 exactly (1,z),(-1,0),(1+z,0).

All faithful transitive actions of H are regular. All positive cases have explicit regular realizations. No claim is made for dicyclic groups with noncyclic rotations of even 2-part >=4, or for arbitrary H.

## 2. Reduction and offset-robust construction

In H every subgroup of A is normal, and any outside element has square Z. A core-free point stabilizer thus intersects A trivially and cannot contain any outside element. Hence it is trivial. For n>=6, A is characteristic since a generator has order n>4 whereas outside elements have order four. For n=4 every involution on Q8 permutes its three cyclic order-four subgroups with order at most two, and fixes at least one such subgroup. Use that subgroup as A for the same normal form.

In right Haar coordinates write elements as (a,i), a in A, i in {0,1}, and product

    (a,i)(c,j) = (a+(-1)^i c+Z i j, i+j mod 2).

For T=R union F b with R,F subsets of A, adjacency sigma(y)x^(-1) in T is loopless and symmetric iff

    R=-alpha(R), R disjoint from D union (v+D), D=(alpha-id)A;
    F=alpha(F)+v+Z.                                       (2.1)

Indeed sigma(x)x^(-1) always lies in A and ranges over D union (v+D); the reflection anti-involution is a -> alpha(a)+v+Z because a reflection inverse adds Z. Relabel columns by sigma. The four bipartite blocks of the resulting right Haar graph are

    row0--col0, row1--col1: y-x in R;
    row0--col1: x+y in F;
    row1--col0: x+y+Z in F.

Thus the only difference from the preceding dihedral construction is the known offset Z in the second cross-block and the replacement of the anti-invariance shift v by v+Z for F. Exactly the diagonal right translations must be the full sheet-preserving group. As before, a trivial root stabilizer suffices, and exactness implies reducedness and cover connectivity.

Both period obstructions from the [cyclic-dihedral proof, Section 3](cyclic-dihedral-agent21.md) remain valid. Also its affine obstruction remains valid for any automorphism lambda of A fixing Z (as every automorphism of cyclic even A does): apply multiplier lambda and the offsets 0,r,f-r,f on row0,col0,row1,col1 if lambda(R)+r=R and lambda(F)+f=F. The cross-block offset is fixed, so the same proof gives a nontrivial root fixer if lambda is not the identity.

We will use the complete-fiber/partial-fiber construction lemma of that proof, with F=A minus W. Here are the details ensuring its applicability even with the offset. If |A|-2|W|>2|R|, cross-block density makes the cosets intrinsic by common-neighbor counts and distinguishes the cross- and same-coset block degrees. In a cyclic quotient pi:A->C of order at least three, with kernel L, suppose W consists of a full fiber at 0 and a nonempty proper partial fiber U at 1. Fibers of both cross blocks are intrinsic by common-neighbor overlap at least |L| within a fiber and at most |U| between different fibers. In the first cross block the unique full and partial pairings at quotient sum 0,1 force row/column permutations to be opposite cyclic translations. In the second block their offsets are -pi(Z),1-pi(Z); composing the two pairings again gives a shift by one. The translation constants are still opposite, independent of the fixed offset. The same holds with extra partial fibers if these two degrees remain unique and the overlap bound holds. If the weighted R-support on C is aperiodic, preservation of same-coset block degrees implies that the row shifts c0,c1 sum to zero. Fixing the root forces both zero, so every quotient fiber is fixed.

If the differences of singleton R-layers generate A, their matching constraints imply each same-coset block is acted on by one common translation: g(x+r)=f(x)+r at every singleton r, so f commutes with every translation by a difference. Alternatively, if each R-layer is an exact Haar set on L (only common translations as sheet-preserving permutations), and the sparse bipartite quotient is connected, these translations propagate across each whole same-coset block. Aperiodicity of the partial W-fiber in the first cross block then forces the two translations to sum to zero; the root kills both. This argument uses no splitting assumption on pi. A direct recovery of all fine fibers before coset recovery, as in the p=3 construction below, also works with the fixed offset.

## 3. All exclusions

For k>=2 the negative cases are exhausted by these universal arguments.

* For alpha=id,v=0, the reflection anti-invariance is translation by Z, giving F a nonzero period. This also covers the identity on Q8.
* For p=1,u2=-1 and v2 odd, D union (v+D)=A, hence R is empty. For p=1,u2=-1+z, every allowed R lies on odd 2-primary coordinates and -alpha acts there as addition by (z,0); thus R has period Z.
* For p=1,B=4,u2=1,v2=z, R has only 2-primary coordinates 1,3, which -alpha interchanges leaving the odd Q coordinate fixed. Thus R has period Z.
* For B=4,p=3,q=1,u2=-1,v2 odd, R has the form {+/-1} x S in P x C4 for arbitrary S subset C4. Every subset of C4 is centrally symmetric up to translation (complement to size at most two). Hence lambda=(id on P,-id on C4) preserves R up to translation; (2.1) says lambda(F)+v+Z=F. The affine obstruction applies.
* For pure n=8,u=5,v=0, allowed R is a union of {2,6},{1,3},{5,7}, and uR=R+4 for every such union. Also uF+4=F, so lambda=u gives the affine obstruction.
* For pure inversion alpha=-id,v=0 and even n with n/2<=5, R lies in the odd coset of C_n. Every subset of that coset is centrally symmetric up to translation because its order is at most five. By (2.1), -F+Z=F, so lambda=-id excludes every choice. This covers the remaining pure n=4 and n=8 negative cases.

For Q8 use any invariant cyclic rotation subgroup as explained in Section 2; u=1 or -1, with v normalized to 0,Z or 0,odd respectively. The four cases are among the exclusions just given, so all involutions are excluded. There are no nonregular faithful actions to consider.

## 4. Pure inversion and identity on rotations with central shift

For alpha=-id,v=0 and k>=2, n>=16, use

    R={1,3,7}, W={n/4-1,n/4,n/4+1}.

The W symmetry is -W+Z=W. These sets obey (2.1) and |A|-2|W|>2|R|. As in the cyclic-dihedral proof, R is aperiodic and not centrally symmetric: normalized in the odd coset it is {0,1,3} in C_(n/2), n/2>=8. A reflection preserving these three elements would fix one, but no element is the midpoint of the other two. A nontrivial period would be a subgroup of order three containing the difference 1, impossible. Each complemented cross-block W or W-Z has common-neighbor weight two exactly at the two unit differences, so its row permutations preserve the cyclic order and are affine with sign +/-1. The column permutation has the same sign (with the required offset), because W has distinct translates. Let the normalized row0 map be e0 x, and col0 map e1 x+c. Preservation of R then gives

    (e1-e0)x+e1 R+c=R for all x.

Different signs imply period 2; both negative imply central symmetry. Thus both positive, c=0. Root fixing and aperiodicity of the two cross blocks fix all remaining permutations. The n=12 case is a finite witness.

For alpha=id,v=Z, the reflection condition is unrestricted. Choose an exact Haar set W of size at most (n-6)/2 on C_n for n>=14, using Morris–Spiga, JCTB 173 (2025), 279–304, doi:10.1016/j.jctb.2025.04.001, Theorem 5.1. Put R={1,-1}. These avoid 0,Z and are aperiodic for n>4. The coset density inequality holds. In the first cross block exactness gives opposite translations, killed by the root. Aperiodicity of R then fixes col0 and row1. The n=8,12 cases are finite witnesses; n=4 is excluded.

## 5. Positive odd eigenspace P nontrivial

Let A=P x B', B'=C_B x Q of cyclic order h=Bq, beta=alpha|B'. Let theta on B' be x -> beta(x)+v2+z (using the CRT coordinates). Unless theta is the pure translation by the unique involution (q=1,u2=1,v2=0, already excluded), there exists a theta-invariant aperiodic U of size t<=2: a fixed point if present, or a two-point orbit whose difference is not the unique involution. Such an orbit exists since otherwise theta would itself be that translation.

Use W=({0} x B') union ({1} x U), with cyclic P coordinate. The forbidden set has P-coordinate zero. For p>=5 put

    R={(1,0),(-1,0),(2,w),(-2,-beta(w))},

where w generates B'. The singleton differences generate A since (2,0) generates P and a difference with B'-coordinate w generates B' after removing its P part. The four-point quotient support is aperiodic by coprimality with p. The density bound is (p-2)h-2t>8 except possibly p=5,h=4,t=2; the only nonexcluded no-fixed-point theta there is u2=-1,v2 odd, handled by a finite n=20 witness. All other cases follow from Section 2.

For p=3,h>=14, choose an exact Haar set S on B' with s<= (h-6)/2 by Morris–Spiga Theorem 5.1. Use R-layer S at P=1 and -beta(S) at P=-1. Directly recover all fine P-fibers on both sheets before recovering the cosets: same-fiber overlap at least 2h-2t from the opposite dense coset, distinct fiber in the same coset at most h+s, and across-coset overlap at most 4s. Both latter bounds are strictly smaller than 2h-2t. The unique degree-h and degree-(h-t) pairings in the fine quotient lie across cosets; their composition shifts P by one within each coset, recovering both cosets. Since Z has zero P-coordinate, both pairings then force opposite P-translations in each cross block. The sparse support {+/-1} is aperiodic and its bipartite quotient is connected. Exact Haar permutations in each sparse block propagate, and the partial W-fiber finishes as in Section 2. For p=3,h<14, coprimality of p,q implies h=4 or 8. The nonexcluded cases are covered by the finite witnesses (or the rotation-identity construction in Section 4).

## 6. Pure negative odd factor, u2=1

Here p=1,q>1.

### v2=z, B>=8

The reflection symmetry is theta(b,x)=(b,-x). Use the cyclic quotient C_B with kernel Q, set

    W=({0} x Q) union {(1,0)};
    R={(1,0),(-1,0),(2,w),(-2,w)},

where w generates Q. These satisfy (2.1); none of the sparse layers has 2-primary index 0 or z. Differences generate A: (2,0) and (1,w) generate C_B x Q (doubling gives (2,2w), and 2w generates Q). The support +/-1,+/-2 is aperiodic as it is not preserved by addition of z and every nontrivial subgroup of C_B contains z. The density bound (B-2)q-2>8 holds. Section 2 applies.

### v2=0, B>=16

Now theta(b,x)=(b+z,-x). Use quotient C_z of kernel L={0,z} x Q, and W=L union U, where U={(1,w0),(1+z,-w0)} and w0 generates Q. Use singleton positive shifts (1,0),(2,0),(3,w) and their -alpha images in R, where w generates Q; for z=8 additionally include (4,0),(-4,0). This is exactly the first construction of Section 8 of the cyclic-dihedral proof (there the reflection shift was v2=z). The forbidden set is smaller here, and all chosen R-layers are allowed. The differences of positive singleton layers generate A, weighted support aperiodic, and (z-2)|L|-4>2|R|. Section 2 applies.

### v2=0, B=8, q>=7

Take the first construction of Section 9 of the cyclic-dihedral proof: quotient C4, kernel L={0,4} x Q,

    W=L union {(1,w0),(5,-w0)}
        union {(2,0),(2,w0),(6,0),(6,-w0)};
    R={(1,0),(7,0),(2,w),(6,w)}.

Both w,w0 generate Q. The same overlap bounds and quotient pairings recover the fibers; the second cross-block offset Z lies in L and does not change degrees or the quotient. For completeness, the internal maps of any normalized same-coset block are constrained by singleton R-layers at 1,7 to commute with addition by 2 in C8, and hence have the forms

    f(b,x)=(b+4 e_t(x),h_t(x)),
    g(b,x)=(b+4 e_(1-t)(x),h_(1-t)(x)),

where t is the parity of b, e_t takes values in C2, h_t permutes Q. The layer R at quotient 2 enforces h_(1-t)(x+w)=h_t(x)+w, so h_t(x)=x+c independently of t. The aperiodic Q-sum support of the W-pair at quotient 1 in row0--col1 forces c0+c1=0, and the root makes both zero. Its two Q-sums are distinct, giving

    e_(row0,t)(x)=e_(row1,t)(w0-x)=e_(row1,t)(-w0-x).

Since 2w0 generates Q, these functions are constant and equal between the cosets for each t. The W entry (2,w0) in quotient 2 has a Q-sum unique to its 2-primary index, forcing equality with the opposite parity constant. The root kills the constants. The q=3,5 cases are finite witnesses.

### v2=0, B=4, q>=9: a new co-singleton construction

Here theta(b,x)=(b+2,-x). Let w generate Q, and put

    R=({2} x (Q minus {0})) union {(1,w),(3,w)};
    W={(0,0),(0,w),(2,0),(2,-w),(1,w),(3,-w)}.

They obey (2.1). Density inequality is 4q-12>2(q+1), true for q>=9, so cosets are intrinsic. Inside each same-coset sparse block, same-Q-fiber overlap at least q-2 and different-fiber overlap at most two recover the four Q-fibers. The degree-(q-1) quotient pairing is at difference 2; the two degree-one neighbors are at differences +/-1. If quotient row and column permutations are f,g, these conditions give g(b+2)=f(b)+2 and f(b+2)=f(b)+2 (the +/-1 neighbor pairs are the same for b,b+2). Thus f=g and both are dihedral maps b -> e b+c on C4.

Write internal row and column Q-maps as f_b,g_b. The missing singleton at difference 2 enforces g_(b+2)=f_b. The two sparse singleton matches give g_(b+1)(x+w)=g_(b-1)(x+w)=f_b(x)+w. Consequently the maps depend only on parity, with g_t=f_t and f_(1-t)(x+w)=f_t(x)+w. Iterate: f_t commutes with translation by 2w, a generator of Q. Thus in each same-coset block all Q-maps are one translation, common to rows and columns.

Normalize row0 to fix (0,0); its quotient map is e0 b and its Q-translation is zero. Row1 has quotient e1 b+c1 and Q-translation d. In the complemented first cross block, the two even-sum W-layers have size two, with Q-sets S={0,w}, -S at sums 0,2; the odd layers are singletons w,-w. Their weights force c1 even. If e0 differs from e1, varying the parity of b while fixing b+c=0 sends the same W-layer to both even-sum W-layers, impossible because S differs from -S. Thus e0=e1=e. If c1=2, preservation of the even-sum layers requires S+d=-S and -S+d=S, so 2d is a period of S. Its aperiodicity and odd Q give d=0, contradicting S!=-S. Hence c1=0 and S+d=S forces d=0. The odd singleton layers now exclude e=-1 since w!=-w. All maps are identity. The omitted q=3,5,7 cases are finite witnesses.

## 7. Pure negative odd factor, plus-exotic u2=1+z

The remaining positive mixed case is p=1,q>1,u2=1+z,v2=0. Its theta fixes odd 2-primary coordinates and adds z to even ones, while negating Q.

For B>=16 take the quotient C_z, kernel L={0,z} x Q, and W=L union {(1,0)}. Choose R exactly as Section 6, B>=16: the three positive singleton shifts (1,0),(2,0),(3,w) and their -alpha images, plus (4,0),(-4,0) if z=8. The same difference generation and weighted support hold, the singleton W-layer is fixed by theta, and density is even stronger: (z-2)|L|-2>2|R|. Section 2 applies.

For B=8,q>=5, take quotient C4, kernel L={0,4} x Q, and

    W=L union {(1,0)} union {(2,w0),(6,-w0)};
    R={(1,0),(3,0),(2,w),(6,w)}.

These satisfy (2.1). Density inequality is 2|L|-6>8. Within each complemented cross block same-fiber overlap at least |L|, different-fiber overlap at most four, so fine fibers are intrinsic. Unique full and degree-one pairings at quotient 0,1 force opposite cyclic translations. The weighted R-support is aperiodic. The singleton differences in R are 2, so the internal maps have exactly the parity-function form of Section 6; the R-pair gives common Q-translations c0,c1. Now the W-singleton at quotient 1 forces c0+c1=0 and then

    e_(row0,t)(x)=e_(row1,t)(-x).

The W-pair at even sum 2 has distinct Q-sums w0,-w0 and therefore imposes

    e_(row0,t)(x)=e_(row1,1-t)(w0-x)=e_(row1,1-t)(-w0-x).

This makes all parity functions constant, then the singleton ties both constants together, and the root kills them. The q=3 case is a finite witness.

## 8. Pure 2-power plus-exotic

For n=16, u=9,v=0 use the finite witness. For n>=32, Z=n/2, set

    R={2,-2,4,-4,1,Z-1};
    W={2s+1:s in {0,1,2,3,4,5,8}} union {2,2+Z}.

This is the W-set of Section 10 of the cyclic-dihedral proof translated by one; it satisfies alpha(W)+Z=W. The density and parity-recovery overlap arguments are unchanged: threshold five common neighbors separates the parity components, and edges of difference +/-2 connect each such component. The high-degree W-blocks, now at odd total sums, are exact Haar sets on C_Z by the same weight-five cycle and nonsymmetric-gap proof. In a cross block the parity permutations of rows and columns must have the same flip (high-degree pairings are between opposite parities). For row0--col1 write row shifts c_t and column shifts -c_t on parity 1-t, and analogously d_t,-d_t for row1--col0. These are translations in actual C_n coordinates; the cross offset Z is even and its presence only translates the exact Haar set. Root fixing gives c0=0. The two sparse R-slice degrees 4 and 2 force the two cross-block parity flips to agree, so both vanish. The even and odd R-slices are aperiodic as in the cyclic-dihedral proof. Preservation of the same-coset R-slice between parities t,s therefore forces -d_(1-s)-c_t=0 for every t,s. All shifts vanish.

## 9. Finite certificates and scope

The [standalone checker](../sims/cyclic-dicyclic-agent21.py) verifies the finite positive cases by exact arithmetic and discrete rooted sheet-preserving color refinement. Every witness supplies anti-invariance, absence of the forbidden diagonal, and a trivial rooted stabilizer. The checker uses the dicyclic multiplication law, not the dihedral one. Representative tests of the uniform explicit constructions at rotation orders 20,24,28,32,36,40,44,48,56,60,64,96,120 all yield exact rooted refinement; these are corroborations rather than a replacement for the uniform proofs.

The only cited non-elementary input for the new cases is the same published exact Haar existence theorem as in the cyclic-dihedral proof. The classification is an explicit new candidate extension of the earlier odd quaternion result; wider novelty assessment and independent review remain required. It does not solve the arbitrary-group original question, so no complete-original-problem count is incremented.
