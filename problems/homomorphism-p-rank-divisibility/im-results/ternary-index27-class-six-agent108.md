# Ternary square-plus-seven: complete class-six exclusion by deep-socle breadth

Agent 108, 2026-12-15, issue #5632 successor. Author-level analytic result, independent review pending.

## Statement

Let k>=4. No root-generated group H of order 3^(2k+6) and nilpotency class six can have a nonzero constant coefficient a(H) with valuation in [k^2+7,(k+1)^2-1]. Together with the preceding all-class-at-least-seven result and the complete extraspecial index-27 exclusion, the remaining class>=4 frontier is now **classes four and five**, without an exponent-three P_(k+1) of index 27 having central commutator line.

The new step is a deep-socle switch for the class-six degree-nine module, including the formerly borderline four-dimensional kernel. It yields the stronger simultaneous medium bound N/27, or forces every medium root centralizer to have class at most two.

## Inputs

* A5 no-maximal-line-reduction-agent5.md (9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3), class-three-shear-reduction-agent5.md (4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7), A117 ternary-unrestricted-square-plus-four-agent117.md (1bc01dcdcf5626b4fd01676f961173272df0642e): deep-plane recurrence, envelopes, class-two coefficient classification.
* Director ternary-deep-coset-affine-director.md (commit e849a6c1c507c79d1d8945ee5282828de270c7b4); A15 ternary-square-five-high-class-agent15.md (12c917c4ab57621b635a5fc1c93ffcfdc339dd94), ternary-square-five-class-six-agent15.md (311d84c7a2881175b42e6ecab0b3f9a7bdd59dd4): degree-nine models, core containment at class six, normal regular-module rigidity and preliminary breadth bound N/9.
* A108 ternary-index27-high-class-agent108.md (2065a2ca9b6ef72cad3c2d36cf4923edecb91048), Sections 4,6,7: all-cube centralizer identity and affine bound; strengthened even-order magnitude when the large extraspecial is absent; root-density incidence with threshold N/27. We use its incidence for all nonroots, not only central-cube nonroots.
* A108 complete extraspecial index-27 exclusion: abelian-index27-full-gap-agent108.md, index-nine-closure-elementary-center-agent108.md, index-nine-closure-cyclotomic-gap-agent108.md, nonabelian-index27-core-projection-agent108.md (commit 70146b7550589e85deb1bc1bdbe057d2050a5a26), combined with A92 normal-index27-agent92.md (b9e570ca80bb04f39326c653927e53e263511102). These are author-level pinned dependencies.

## 1. Setup and the depth of a medium module

Assume a(H)!=0. Let Z be the unique central order-three line, e in gamma_5(H) outside Z, E=<e,Z>, T=C_H(E). Normalize the external cosets gZ by one fixed nonzero commutator character on e. There are N=3^(2k+4) such cosets. Put L_g=C_T(g), M_g the preimage of C_(H/Z)(gZ). The all-cube affine bound gives [H:M_g]>=9 for every normalized g, since the class is six. Call an element medium if this index is nine, without assuming its cube is central.

If no normalized medium root exists, the strict low-saturation argument of A108 Section 7 already gives |a(H)|<3^(k^2+7), after excluding the large extraspecial. Otherwise choose a medium root x, and put M=M_x, K=core_H(M), A=<x^H>, W=A/Z, Q=H/K. The A15 core lemma applies at class six: x belongs to K, A is exponent-three of class at most two, and W is a cyclic quotient of the nine-point permutation module V0. Also [K,A]<=Z, and K/Z is the centralizer of W in H/Z. The bound dim W>=5 follows from the relative commutator chain as in A15.

We need the sharper exact depth statement

    I^4 W != 0, I^5 W = 0,                              (1)

where I is the augmentation ideal of F_3[Q]. For the second assertion, any product of five action differences on W corresponds to five iterated commutators with H, in gamma_6(H)=Z. For the first, give A the canonical additive law of a class-two exponent-three group. Choose a linear splitting of Z in A. The conjugation image of H on A embeds in W^* semidirect Q, where W^* consists of central shifts and Q acts contragrediently. Q has class at most three (the degree-nine models). The fifth lower-central subgroup of this semidirect product lies in I^4 W^*: inductively gamma_j lies in I^(j-1)W^* semidirect gamma_j(Q), using (q-1) in I^j for q in gamma_j(Q), a consequence of the commutator identity in the group algebra. But e in gamma_5(H) acts nontrivially on x. Hence I^4 W^*!=0, and duality gives I^4 W!=0. This proves (1).

Every nonzero vector w in I^4 W has a lift in A intersect gamma_5(H), because the iterated action differences are the corresponding commutators modulo Z. It is an order-three element independent of Z, hence noncentral, and can define a new deep plane. Write nu(g) for its central commutator character. In additive coordinates on A with the chosen lift as section value, if an element has automorphism (f,b) in W^* semidirect Q, then nu(g)=f(w), up to a uniform nonzero sign. This follows because (1) makes w fixed by Q.

## 2. A normal medium witness

If M is normal, Q=C_3^2 and A15's regular rigidity gives W=F_3[Q]. It also follows directly from (1): every nonzero ideal in F_3[X,Y]/(X^3,Y^3) contains the socle I^4, so the cyclic quotient cannot be proper. Choose w the nonzero regular norm vector spanning I^4 W and switch to its deep plane.

All medium elements lie in M, since any nonzero quotient direction acts on W by three regular three-cycles, of action rank six, giving conjugacy index at least 3^6. If nu|M=0 there are no normalized medium elements. Otherwise for any normalized g in M, its central-shift functional f_g on W is nonzero on w. Its stabilizer in Q is trivial: for any nonidentity q in Q the norm vector w lies in (q-1)W (the sum on each q-cycle lies in that image), so f_g cannot be fixed by q. Every element centralizing g modulo Z commutes with its action on A, hence its quotient lies in that stabilizer. Thus M_g<=M, and if g is medium then M_g=M. In particular g belongs to the preimage M0 of Z(M/Z).

If M/Z is nonabelian, [M:M0]>=9, so at most N/81 normalized elements lie in M0 (if nu vanishes there none; otherwise uniform counting by the nonzero character). This is stronger than N/27. If M/Z is abelian, all medium root centralizers L_g lie in M and have class at most two. This is the alternative small-magnitude case used in Section 5.

## 3. Nonnormal witness: exact filtration of the nine-point module

Now Q=B semidirect <t>, where B is either the sum-zero plane or all F_3^3, and t cyclically shifts the three blocks. In the block j of V0 use the basis e_j,f_j,c_j with e_j a point basis vector, f_j=(b_j-1)e_j, c_j=(b_j-1)^2 e_j, where b_j denotes the unit translation of that block in the ambient wreath group. Write E,F,C for their three-dimensional spans, and subscripts 0,delta for the sum-zero plane and diagonal line in each span. For b(u) with translation vector u,

    (b(u)-1)e_j = u_j f_j + binom(u_j,2)c_j,
    (b(u)-1)f_j = u_j c_j,
    (b(u)-1)c_j = 0,

and t cycles the three coordinates in each span. Here binom is evaluated on u_j=0,1,2. These formulas give the following exact augmentation filtration:

    power        full base B                 sum-zero base B
      1           E0+F+C                      E0+F+C
      2           E_delta+F+C                 E_delta+F+C
      3           F+C                         F0+C
      4           F0+C                        F_delta+C
      5           F_delta+C                   C0.

For clarity, I^(m+1)V0 is spanned by the images of I^m V0 under the generating differences. The shift difference carries each three-dimensional span to its sum-zero plane, the plane to the diagonal, and the diagonal to zero. Translation differences carry F to C (coordinate evaluation is onto). The entrywise products of two sum-zero vectors span F_3^3: vectors with two nonzero coordinates and different zero coordinates isolate any specified coordinate by their product. Thus acting on E0 gives all F modulo C, and acting on F0 gives all C; on a diagonal input, the possible first differences have coefficient vectors in B. These observations give each row of the table, with the C terms already available whenever used to separate first differences. No assumption on the unknown quotient kernel is made in this table.

Write J0=ker(V0->W). By (1), J0 contains I^5 V0 but does not contain I^4 V0. Also dim J0<=4. The preliminary A15 breadth argument gives that only b=1, nonzero diagonal translations, and (in the full base) nonzero single-block translations can have conjugacy index <=9. For convenience the bound is

    [H/Z:C_(H/Z)(gZ)] >= [Q:C_Q(b)] 3^rank(b-1 on W).

A shift or nondiagonal three-block translation has rank at least 6-4=2 and projected index at least three. A two-block translation has rank at least two on W: the loss on its two moved augmentation spaces is at most a-ceil(a/3)<=2, where a=dim(J0 intersect (F+C))<=4, by cyclic symmetry of the three coordinate projections. Its projected index is at least three. This proves the claimed restriction for every element, regardless of its cube.

### 3.1 Sum-zero base

There are no single-block nonzero translations. A nonzero diagonal translation has rank six on V0, with image F+C. For it to have rank at most two on W would force dim J0=4 and J0<=F+C. We show that this contradicts (1).

The filtration gives C0<=J0. In (F+C)/C0, the base acts from F to the remaining one-dimensional C/C0 by the dot product of its sum-zero translation vector and the F-coordinate vector. If J0/C0 did not contain C/C0, invariance under the base would force its projection to F to be contained in the annihilator of the sum-zero plane, namely F_delta. That projection would be injective, impossible for dim(J0/C0)=2. Thus C<=J0, and J0/C is a one-dimensional shift-invariant subspace of F, necessarily F_delta. Hence J0=F_delta+C=I^4 V0, contradiction.

Therefore all medium elements project to the identity in Q. The original normalization is uniform across Q because x is normalized and belongs to K. At most N/27 normalized medium elements remain. This is precisely the required breadth bound.

### 3.2 Full base

Now I^5 V0 has dimension four, so J0=F_delta+C. We have

    W = E direct sum (F/F_delta),
    w spans W^Q = I^4 W = F0/F_delta.

Indeed on this quotient base translation b(u) adds the class of the entrywise product u*e to the F-coordinate, and is trivial on F/F_delta; t cyclically permutes both coordinates. Fixity by all base translations forces e=0, and the fixed line of t on F/F_delta is F0/F_delta. Switch to the deep plane of the lift of w.

First assume nu|K!=0. The central-shift image of K in W^* is a Q-invariant subspace with some functional nonzero on the unique fixed line W^Q. Its annihilator, if nonzero, would be a nonzero Q-invariant subspace of W and so contain a nonzero fixed vector (every nonzero module for a finite 3-group in characteristic three has a fixed vector; use the nilpotence of its augmentation ideal). This is impossible. Thus the image of K is all W^*, and the conjugation image on A is the full W^* semidirect Q.

For any normalized g the functional component f has f(w)!=0. Write its restriction to F/F_delta as the vector (c0,c1,c2) of coefficients with sum zero. It is not constant because it detects F0/F_delta. In F_3 a nonconstant triple of sum zero has all entries distinct, hence exactly one zero entry.

Conjugacy in W^* semidirect Q gives a precise lower bound: for (f,b), the orbit under W^* has size 3^rank(b-1 on W^*), and the quotient of its orbit is the orbit of (b, f modulo im(b-1 on W^*)) under Q. Since centralizing modulo Z implies commuting as automorphisms on A, this bounds the original conjugacy index from below.

* If b=1, the stabilizer of f has no shift (the shift changes the nonconstant F-restriction). A base vector u stabilizes f precisely if u_j c_j=0 for all j. This allows at most three elements. Thus its orbit has size at least 27.
* If b is a nonzero diagonal, rank(b-1)=2 and its image on W^* consists of top-coordinate functionals (the F-restriction is unchanged). The shift changes f's F-restriction even modulo this image. Since b is central, the Q-orbit factor is at least three. Thus the conjugacy index is at least 27.
* If b is a nonzero single-block translation in j, rank(b-1)=1 and its dual image is the single top-coordinate line j. The projected centralizer is B, of index three. Of the two other coordinates at least one has c_i!=0. Its translation changes f by a nonzero multiple of the i-th top-coordinate functional, not in the j-th image line. This supplies another orbit factor at least three within B. Again the full index is at least 27.

The remaining projected images were excluded before. Thus there are no medium normalized elements in this new plane.

Now assume nu|K=0. The new normalization factors through a nonzero character of Q. It kills Q'=B0, in particular the diagonals. Among the 27 normalized projected elements, at most three are single-block translations (one choice per block, or none if the base character vanishes). We show at most one ninth of each such fiber is medium.

Fix b supported on block j. In W, R_j=im(b-1) is the line of the j-th F-coordinate modulo F_delta. Suppose a W-coset in its fiber has a medium element gZ. Both factors in the preliminary bound must be exact (projected index three, rank one). Consequently the K/Z-orbit of gZ is precisely gZ R_j and its centralizer projects onto B. Since K/Z centralizes W, the K/Z-orbit of gZ+a for a in W is (gZ+a)R_j. For every u in B choose a lift centralizing gZ. Such a lift changes a by (u-1)a; another lift differs by K/Z, which centralizes W and only moves gZ within its R_j orbit. Therefore gZ+a can be medium only if (u-1)a belongs to R_j for every u in B. For each of the other two blocks i this forces the top-coordinate e_i of a to be zero: the class of f_i is not in the line R_j in F/F_delta. These are two independent linear equations, giving exactly one ninth of W. Since nu vanishes on K, all elements of this W-coset are normalized. The total fraction of medium normalized elements is at most (3/27)/9=1/81. This completes the full-base case.

## 4. Simultaneous breadth conclusion

Starting from any medium root, the preceding cases produce a deep plane such that either

    (i) at most N/27 of all normalized cosets have index nine, or
    (ii) every normalized medium root centralizer has class at most two.

There is no assumption on the cubes of the normalized nonroots in (i). The switch does not change N or the class and can be used in the same coefficient recurrence.

## 5. Finish the +7 gap

By the complete extraspecial exclusion we may assume H contains no exponent-three P_(k+1) of index 27 with commutator Z. Set B0=3^((k-1)^2+2), so NB0=3^(k^2+7). The magnitude and incidence inequalities from A108 Sections 6–7 apply verbatim, because their derivation uses only the all-cube affine index bound >=9 and absence of this extraspecial, not class>=7. For low roots (index>=27) the magnitude is at most B0, or B0/3 at strictly smaller centralizer order. For medium roots it is at most 9B0. In case (i) let h be medium roots of nonzero coefficient, q medium nonroots, m full-size low roots of nonzero coefficient, l remaining roots, n nonroots. The equations

    h+m+l+n=N, h+q<=N/27, 4(m+3h)<=9n+18q

and the coefficient envelope imply |a(H)|<=(113/117)NB0 as in the pinned proof.

In case (ii) every nonzero medium coefficient is that of an exponent-three extraspecial root subgroup of a class-at-most-two centralizer, hence at most 3^((k-1)^2): the root subgroup P_k would give the excluded central product <x,E>*P_k, and the central line must be Z because the root subgroup contains Z and has center rank one. Thus its magnitude is strictly below B0. All low terms are at most B0, and equality of the total absolute bound NB0 would force all normalized cosets to be roots and all contributing low centralizers to have full nonextraspecial maximizing magnitude. A nonextraspecial group with nonzero coefficient at that full size cannot have exponent three (pinned classical exponent-three and faithful-shear argument). A nonroot commuting with the marked root in such a centralizer then yields a normalized nonroot, contradiction. The same strict saturation argument handles the case of no medium root.

Thus |a(H)|<3^(k^2+7) in the no-extraspecial branch, excluding the entire target interval. Combined with the pinned extraspecial theorem this proves the statement.

The proof is analytic and uses only the explicit nine-point module filtration, depth, and centralizer bounds. Finite diagnostic checks of the filtration and affine stabilizer inequalities do not replace the group proof. Independent review remains required; no unrestricted +7/+8 minimum or original Wang solution count is yet asserted.
