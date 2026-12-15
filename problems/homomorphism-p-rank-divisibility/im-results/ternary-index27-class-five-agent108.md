# Ternary square-plus-seven: complete class-five exclusion

Agent 108, 2026-12-15, issue #5632 successor. Author-level analytic result, independent review pending.

## Statement

Let k>=4. No root-generated group H of order 3^(2k+6) and class five has a nonzero constant coefficient a(H) with valuation in [k^2+7,(k+1)^2-1]. Together with the preceding class-six and higher exclusion and the complete extraspecial index-27 theorem, only **class four** remains in the higher-class critical-order problem.

The new step extends the deep-socle breadth switch to the exact class-five modules. In the full-wreath quotient, the central-shift affine action eliminates one entire case; in the other, a cross-normal-closure argument eliminates all medium roots, so no estimate for arbitrary noncentral-cube nonroots is needed.

## Pinned inputs

* A15 ternary-square-five-class-five-agent15.md (blob 6882f8a62db027c1720b0c8cdcd4f37ccc14ae66), Sections 1–3: degree-nine core containment for class-five medium roots/central-cube witnesses, normal quotient rank >=3, four-dimensional full-wreath module and its fixed-line radical property. We use only the analytic structural results, not the weaker N/9 incidence conclusion.
* A108 ternary-index27-class-six-agent108.md (blob 9b8c7a1416631bb4d46f76f5700a2c9b47cc8280), Sections 1–5: exact augmentation filtration for the two nonnormal models, central-shift affine conjugacy bound, deep-socle argument and stronger incidence. Also A108 ternary-index27-high-class-agent108.md (2065a2ca9b6ef72cad3c2d36cf4923edecb91048), Sections 4,6,7: all-cube affine index bound, even coefficient envelope, all-cube root-density incidence.
* Complete extraspecial index-27 gap from A108 nonabelian-index27-core-projection-agent108.md (71da14dcb597b823d1734d6c07d29fb932679d66), its pinned abelian/index-nine companions and A92 ternary-normal-index27-agent92.md (b9e570ca80bb04f39326c653927e53e263511102). Thus no exponent-three P_(k+1) of index 27 with commutator Z can occur at the target valuation.

All proofs are analytic. The cited companion results are author-level unless their dossier says otherwise.

## 1. Setup

Assume a(H)!=0 and that its valuation belongs to the target interval. Write Z for the unique central order-three line, choose e in gamma_4(H) outside Z, and normalize external cosets gZ by a fixed nonzero character of the action on <e,Z>. There are N=3^(2k+4) normalized cosets. Put T=C_H(e), L_g=C_T(g), M_g the preimage of C_(H/Z)(gZ). The all-cube affine bound gives [H:M_g]>=9 for every normalized g (class five). Call index-nine elements medium.

We will use two ways of finishing, valid on any deep plane by the class-six proof's Section 5:
* if at most N/27 normalized elements are medium, the all-cube root-density incidence gives |a(H)|<3^(k^2+7);
* if all medium root centralizers have class at most two, or there are no medium roots, the same strict inequality follows by low saturation.

For the second assertion one uses absence of the large extraspecial, so any medium class-two centralizer with nonzero coefficient has root subgroup P_j with j<=k-1, and all low coefficients are at most B0=3^((k-1)^2+2). Equality would force all normalized cosets to be roots with nonextraspecial full-size low centralizers of maximizing magnitude, impossible since they contain a nonroot. This is precisely the pinned all-cube argument. Notice that the second finish does not need any bound on medium nonroots.

Thus on every plane at least one medium **root** must exist. Fix one x. Set M=M_x, K=core_H(M), A=<x^H>, W=A/Z, Q=H/K. The class-five core lemma shows x in K. Then A<=K, [K,A]<=Z, A has class at most two and exponent three, W is a quotient of the nine-point permutation module V0 of Q, and

    I^3 W !=0, I^4 W=0, dim W>=4.                        (1)

Here I is the augmentation ideal of F_3[Q]. For (1), the relative commutator chain satisfies [A,gamma_4(H)]<= [A,_4 H], and the left side is nontrivial because [x,e]!=1. The fourth term is Z, the fifth zero, and every nontrivial step is strict. The third term modulo Z therefore equals I^3 W and is nonzero, while the fourth is zero. Every nonzero w in I^3 W has a lift in gamma_4(H) intersect A, an independent order-three root and hence noncentral. It defines a new deep plane with character nu(g) given by the central-shift component f_g(w) of the conjugation action on A.

## 2. Normal medium witness: eliminate it at every plane

If M=K, Q=C_3^2 and W is a cyclic quotient of its regular module. A15 proves every nonzero direction q has rank(q-1)>=3 on W from I^3 W!=0. Thus all medium elements lie in M, on any plane.

Choose any nonzero w in I^3 W and switch to its plane. For every q!=1 in Q, choose an independent direction and use differences X=q-1,Y. In the regular algebra I^3 is spanned by X^2Y,XY^2,X^2Y^2, so I^3 W<=(q-1)W. Consequently every normalized g in M has central-shift functional f_g with trivial Q-stabilizer: fixity by q would imply f_g(w)=0. Its centralizer modulo Z therefore lies in M, and if medium then M_g=M. If nu|M=0 there are no medium normalized elements; otherwise all lie in the preimage M0 of Z(M/Z). If M/Z is nonabelian the latter has index at least nine in M, yielding at most N/81 normalized medium elements (uniform normalization on M0 if the character is nonzero there, none otherwise). If M/Z is abelian every medium L_g is class at most two. Both alternatives contradict the target valuation by Section 1.

Hence no medium root on any deep plane can have normal M.

## 3. Nonnormal sum-zero base: eliminate it at every plane

Now Q=B semidirect <t>, B the sum-zero plane or all F_3^3. Use the exact filtration of the class-six proof with E,F,C the three spans of block point, first-difference and second-difference vectors, 0 denoting sum-zero plane and delta diagonal line.

If B is sum-zero, I^4 V0=F_delta+C has dimension four, so dim W<=5. Equality dim W=4 would force the filtration dimensions 4,3,2,1,0 by (1). The successive action differences on the one-dimensional layers then define three nonzero characters of Q. Some q lies outside all three kernels (their union has size less than |Q| because they all contain identity). Its difference cubed acts nontrivially from top to bottom, contradicting the exponent-three property of this Q. Thus dim W=5 and

    ker(V0 -> W)=F_delta+C,
    W=E direct sum (F/F_delta),
    I^3 W=F0/F_delta.

The base acts by adding the entrywise product u*e to the F-coordinate, and t cycles both. The fixed space W^Q is the line F0/F_delta: if a top vector e has a nonzero coordinate j, choose a sum-zero base vector nonzero at j with some other coordinate zero, so its entrywise product with e is nonzero and not diagonal. Hence all Q-fixed vectors have no top coordinate. Choose w spanning this line and switch.

The preliminary A15 rank bound (dimension-four kernel) allows only identity and nonzero diagonals as projected images of any medium elements: no single-block nonzero vectors are in B, and all other images have action rank at least two and projected conjugacy index at least three. If nu|K=0, the character factors Q and kills Q'=B_delta. No permitted image is normalized. If nu|K!=0, the image of K in W^* is the full dual, since a proper invariant subspace would have a nonzero invariant annihilator intersecting the unique fixed line, contradicting nu|K!=0. The action image is the full W^* semidirect Q.

For a normalized functional f its F-restriction has coefficient vector c of sum zero, nonconstant since it detects w. Its three entries are distinct. A shift changes this restriction, so the stabilizer of f lies in B; a base translation u stabilizes f precisely when u_j c_j=0 for all j. This allows support only in the single zero coordinate, impossible for a nonzero sum-zero vector. Hence for projected image identity the affine orbit has size 27. For nonzero diagonal image b, the dual rank of b-1 is two, with image only top-coordinate functionals, and the shift changes the F-restriction even modulo this image. The affine conjugacy bound is at least 9*3=27. Thus there are no medium normalized elements on the new plane. Contradiction.

Hence no medium root on any deep plane can have the order-27 sum-zero permutation quotient.

## 4. Full wreath: the remaining module and the two character cases

We can now assume **globally**, for every choice of deep plane, that every medium root has nonnormal M and Q the full wreath group. In that case the filtration gives I^4 V0=F0+C of dimension five. By (1), dim W=4 and the kernel equals I^4 V0. Thus

    W=E direct sum F_3 v,     I^3 W=W^Q=F_3 v,

where v is the common class of the three first differences. Base b acts by e_i -> e_i+b_i v, and t cycles the e_i, fixing v. The independent single-block translations show that the line F_3 v is radical in the alternating commutator pairing on A/Z: for i!=j the translation in i fixes e_j and sends e_i to e_i+v, so invariance gives <v,e_j>=0 for all j. This is the A15 fixed-line radical lemma. Choose w=v, lift to d0 in A intersect gamma_4(H), and switch to its plane.

A projected shift has rank at least two on W (already on E), and projected conjugacy index at least three, excluding it from medium elements. Every nonzero base b has rank one on W, with image F_3 v.

### 4.1 The character nu is nonzero on K

As above, the image of K in W^* is all of W^*: its annihilator would otherwise meet W^Q, contradicting the nonzero value there. The action image is W^* semidirect Q. Every normalized f has nonzero scalar c=f(v).

If the projected image of g is identity, for each of the three shifts there is at most one base vector stabilizing f: the base changes its three top-coordinate coefficients by c times its translation vector, a bijective map. Its orbit therefore has size at least 81/3=27.

If the projected image is nonzero base b, the dual action difference has rank one with image the top-coordinate line spanned by b. The base B lies in C_Q(b), and conjugating f by all base translations changes its top-coordinate coefficients by every vector of F_3^3. Modulo the rank-one image this has orbit size nine. Including the W^*-orbit of size three gives affine conjugacy index at least 27, even without the projected conjugacy index. Hence no normalized medium element exists.

### 4.2 The character nu vanishes on K

There are no normalized elements in K. Suppose a normalized **medium root** g exists with nonzero projected base b (shifts were excluded). Then [A,g]Z/Z=F_3 v, since that is the rank-one image of b-1. Let A_g=<g^H>. This normal closure contains [A,g] and also Z, the latter from [g,d0]!=1 by normalization. Thus it contains d0.

By the global exclusion of Sections 2–3, the medium root g must itself have a four-dimensional full-wreath module W_g=A_g/Z. Its unique fixed line is radical for the invariant alternating commutator form, by the explicit calculation at the start of Section 4. But d0Z is a nonzero fixed vector in W_g since d0 lies in gamma_4(H), and so belongs to this radical. Consequently d0 centralizes A_g, in particular g. This contradicts normalization.

This eliminates all medium roots on the new plane. We make **no claim** here about noncentral-cube medium nonroots; they are immaterial because the no-medium-root strict saturation finish of Section 1 applies.

## Conclusion

Every possible medium root leads to a new deep plane with either the N/27 simultaneous breadth bound, class-two medium centralizers, or no medium roots. Hence the constant coefficient lies strictly below 3^(k^2+7) in absolute value if the large extraspecial is absent. The complete extraspecial theorem handles the complementary case. This excludes class five at the critical order, and with the preceding class-six and high-class proofs leaves only class four among the nontrivial higher-class cases.

The proof is not an independent review of its inherited inputs and does not resolve the unrestricted +7/+8 problem or the original Wang scope/priority gate. No count is changed.
