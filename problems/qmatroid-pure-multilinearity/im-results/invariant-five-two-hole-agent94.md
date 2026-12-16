# Five-dimensional invariant top flag: two-hole saturation obstruction

Agent94, issue #4353, 2026-12-13. **New author-level analytic reduction.** This concerns the binary width-eight AU(3,7) matrix companion, not the literal original width-six clause of §7(c). It is independent of the existing a=3,b=4 orbit census. The full width-eight exclusion remains open.

## 1. Model and statement

Use the model and trace pairing of [A46](near-invariant-flag-agent46.md) (blob 3dabab53d2b10caf1e8b7c934d239a901b5b45dc) and [A44](near-invariant-singular-packing-agent44.md) (blob d81de6ad26202378020de899767966f5c5a9f5d2). All vector spaces below are binary. Let G=X⊕P, of dimensions 3+4, and V of dimension 8. The proposed C⊂Hom(G,V) has dimension 24, evaluates bijectively on every ground 3-space except X, and has evaluation dimension 16 on X. Its bottom shortening W=C_X has dimension 8; nonzero W words have rank 4, every other nonzero C word has rank ≥5. Its trace dual has an 8-space T⊂X⊗V* of rank-three nonzero words; all nonzero dual words outside T have rank ≥4.

Normalize T as y↦A_y v (y∈X*), with A_y0=I and every A_y (y≠0) invertible. **Assume there is an invariant 5-space J⊂V*.** Put H=J^⊥, Q=V/H. This is the branch complementary to invariant three-space and four-space investigations. Let B be the projection of W to Hom(P,Q); for F⊂Q write B_F for its subcode with image in F. Let a_q=dim B_<q> for nonzero q∈Q, and let A_i(K) count rank-i words of a matrix code K.

We prove:
* There are nested codes R⊂R_x⊂B^⊥ (seven x∈X\{0}) of dimensions 6,9,12, respectively, in Hom(P*,J), all of minimum nonzero rank at least 2. In L=B^⊥/R the seven R_x/R are members of a single Desarguesian 3-spread of nine members. The other two members are called holes.
* For every plane E⊂J put r_E=dim R_E, d_E=dim B_(E^⊥) (annihilator inside Q), and L_E=((B^⊥)_E+R)/R. Then r_E≤1, d_E≤4, and dim L_E=d_E−r_E.
* Write d_x(E)=dim{v:A_y v∈E for all y∈x^⊥} and N(E)=Σ_x(2^d_x(E)−1). If N(E)=0 and d_E=4, L_E contains exactly one full hole, irrespective of r_E. Two different such saturated zero-incidence planes E,E' assigned the same hole must be disjoint, and if q spans the annihilator of E+E' then a_q≥1+r_E+r_E'. In particular, if B is rank-one-free there are at most TWO saturated zero-incidence planes in all of J.
* Exact scalar moments:
      3 A_2(R)+A_3(R)=15+2 A_1(B)
      3 A_2(R_x)+A_3(R_x)=225+16 A_1(B)
      A_2(B^⊥)=105+28 A_1(B)+4 A_2(B).
  In the rank-one-free case R and all R_x evaluate surjectively on every nonzero input of P*, A_2(R)≤5 and A_2(R_x)≤75. Each rank-two word of R has input kernel disjoint from all other nonzero singular input kernels in R.
* Additional rank-one-free obstruction: at most two planes E with N(E)=0, r_E=1, d_E≥3; each is assigned a different hole. Moreover a rank-two R word on a zero-incidence plane has output carrier disjoint from every other rank-two R carrier.

These are restrictions on the full candidate matrix code, not just on a conjectural fixed normal form. They do not prove an invariant J exists, nor exclude all candidates with one.

## 2. Quotient transport and rank-one exclusions

Projection C→D⊂Hom(G,Q) is injective since dim H=3 and C has minimum nonzero rank 4. Thus dim D=24, B has dimension 8, D^⊥=C^⊥∩(G⊗J) has dimension 11, and its top-only kernel T_J has dimension 5 by invariance and normalization. Top evaluation of D on X has dimension 15−5=10, so its projected-top-zero code S⊂Hom(P,Q) has dimension 14. The map S→T_H assigning the actual top of the unique lift has kernel B and image T_H, the top restrictions with image in H. Consequently dim T_H=6. Any two independent ground evaluations on T_H are injective, hence bijective onto H² by dimension.

For x∈X\{0}, C_x has dimension 16 and its dual in (G/<x>)⊗V* has no nonzero rank-one word and only top-only rank-two words, precisely the image of T under projection to (X/<x>)⊗V*. This follows by evaluation bijectivity on every nonexceptional three-space containing x. Its top dual code supported in J is the image of T_J: a parameter with A_y v∈J for a nonzero y must lie in J, since A_y induces an invertible map on V*/J. Thus the kernel of projection onto bottom coordinates of (C_x mod H)^⊥ has dimension 5. The code S_x of projected-top-zero words in C_x mod H has dimension 11 (equivalently S_x/B is the kernel of evaluation at x on T_H, of dimension 3). The bottom projections of D^⊥ and (C_x mod H)^⊥ are R=S^⊥ and R_x=S_x^⊥, respectively. Their dimensions follow in the 4×5 rectangle. The seven S_x/B are disjoint 3-spaces in S/B; annihilator duality gives the same property for R_x/R.

The evaluation of B at every nonzero p∈P surjects onto Q, because W is a nonsingular bottom pencil before quotient. Hence B^⊥ has no rank-one words. In particular R and R_x have minimum rank at least two.

## 3. Why the spread is Desarguesian (analytic small-pencil proof)

Choose independent top coordinates and express T_H as (u,v,Au+B'v) with u,v∈H. Bijectivity on every pair of independent ground directions implies A,B',A+I,B'+I,A+B',A+B'+I are invertible. (Equivalently the dual normalized three-pencil with operators I,A*,B'* has all nonzero combinations nonsingular.) The characteristic polynomial of A has no root in F2, hence is irreducible cubic. Identify H with K=F8 so A is multiplication by a∈K\F2. Let c≠0 be such that span_F2(1,a) is the trace hyperplane Tr(cz)=0. For every z≠0, B'z/z is outside that hyperplane, or one of B', B'+I, B'+A, B'+I+A would kill z. Write the binary linear map B' uniquely as b0 z+b1 z²+b2 z⁴: the nine-dimensional coefficient space maps injectively to the nine-dimensional space of binary linear maps by the root bound. Therefore
      Tr(c b0)+Tr(c b1 z+c b2 z³)=1
on K*. Expanding the traces and reducing exponents modulo 7 gives a polynomial of degree ≤6, with the three nonconstant degrees 1,2,4 from b1 and the disjoint three 3,6,5 from b2. Seven roots force every coefficient zero, so b1=b2=0. Thus B' is multiplication by b∈K and all seven top evaluation maps are K-linear. Their kernels are seven distinct K-lines of K²; the other two K-lines complete the spread. Under the binary trace pairing, the annihilators of K-lines are K-lines in the dual K², which proves the assertion for L. This argument uses no classification or finite search.

## 4. Plane-wise capacity and the two-hole obstruction

For a plane E≤J, every r∈(R_x)_E has a top lift in (C_x mod H)^⊥. Send it to the top lift modulo E and modulo the image of T_J in ((X/<x>)⊗(J/E)). This map is linear and injective: if its value is zero, subtract a top-only word to get a nonzero rank≤2 dual word outside the exceptional top, impossible. The target dimension is 2(5−2)−(5−d_x(E))=1+d_x(E). In particular
      dim (R_x)_E ≤ 1+d_x(E).
The same argument for R on an output 3-space M⊂J uses top ambient 3(5−3)=6 and kernel T_M of dimension b_M, yielding
      dim R_M ≤ 1+b_M.                         (1)
For E⊂J, every parameter contributing to N(E) lies in J by invariance, and A44's incidence gap gives N(E)≤4: an invariant 3-space in J would leave an invariant quotient of dimension 2, which cannot support a nonsingular 3-pencil (at any nonzero vector, the three independent operator images must be independent). Hence at least three x have d_x(E)=0. As R⊂R_x, r_E≤1.

In the 4×5 trace pairing, dim (B^⊥)_E=dim B_F for F=E^⊥, because dim B=8 and dim Hom(P,F)=12. Therefore dim L_E=d_E−r_E. Its intersection with R_x/R is the image of (R_x)_E, of dimension at most 1+d_x(E)−r_E. Since each R_x/R has dimension 3 in L of dimension 6, taking any x with d_x(E)=0 gives
      d_E−r_E−3 ≤ 1−r_E,
so d_E≤4.

Suppose N(E)=0, d_E=4. If r_E=1, L_E has dimension 3 and meets each of the seven prescribed spread members trivially. All its nonzero points lie in the two holes. A subspace contained in their union must lie in one (the sum of one point from each lies outside both). Hence L_E is one hole. If r_E=0, L_E has dimension 4 and meets every one of the nine spread members in dimension at least 1. On the seven prescribed members the intersection is exactly a line, by the capacity bound. They account for seven of its 15 nonzero points. The two holes must contribute eight points, each contribution one of 1,3,7. The only possible split is 1+7, so L_E contains exactly one full hole.

For two distinct E,E', let U=(B^⊥)_E, U'=(B^⊥)_E'. Since B^⊥ has no rank-one word and dim(E∩E')≤1, U∩U'=0. The sum map U⊕U'→L has kernel dimension r_E+r_E'+dim(L_E∩L_E'); under the injective actual sum on U⊕U', this kernel lies in R_(E+E'). Consequently
      r_E+r_E'+dim(L_E∩L_E') ≤ dim R_(E+E').    (2)
If N(E)=0 and E,E' meet in a line, M=E+E' has dimension 3 and b_M=0 because any nonzero T word there would contain E. Thus (1) bounds the right side by 1. If disjoint, M is a hyperplane of J; its exact R dimension is 2+a_q (proved below). Two saturated zero-incidence planes with the same hole have intersection of their quotient spaces of dimension ≥3. Formula (2) forbids the intersecting case, and in the disjoint case forces a_q≥1+r_E+r_E'. In particular when A_1(B)=0 they cannot have the same hole, so at most two exist.

If instead N(E)=0,r_E=1,d_E≥3, L_E has dimension ≥2, is contained in the union of holes, and hence lies in one. If another such E' lies in the same hole, dim(L_E∩L_E')≥1, and (2) has left side ≥3. In the rank-one-free case the same contradiction follows. Finally if N(E)=0 and r_E=r_E'=1 for any E' meeting E in a line, (2) has left side at least 2 while (1) gives at most 1. This last assertion does not need rank-one-freeness.

## 5. Exact rank moments

For a nonzero q∈Q, write M=q^⊥≤J, a hyperplane. Evaluation of T_J on q surjects onto X: its transpose sends nonzero y∈X* to the nonzero functional A_y* q on J, using invariance and invertibility. Therefore any bottom word r∈R_M admits a dual top lift also supported in M by subtracting an appropriate T_J word. The same holds for R_x and the restricted top dual, whose evaluation surjects onto X/<x>. The top kernels supported in M have dimensions 5−3=2 and 5−2=3, respectively.

The actual output space H+<q> has dimension 4, so all C words supported there belong to W; their dimension is a_q. The same is true for C_x since W⊂C_x. Duality in the original rectangles gives
      dim (C^⊥)_M = 7·4−24+a_q =4+a_q,
      dim (C_x^⊥)_M =6·4−16+a_q =8+a_q.
Subtracting the top kernels shows dim R_M=2+a_q and dim (R_x)_M=5+a_q.

For any rank-i word in Hom(P*,J), the number of nonzero q annihilating its image is 2^(5−i)−1. Summing over the 31 hyperplanes and using Σ_q(2^a_q−1)=A_1(B), we get
      7 A_2(R)+3 A_3(R)+A_4(R)=93+4 A_1(B)
      7 A_2(R_x)+3 A_3(R_x)+A_4(R_x)=961+32 A_1(B).
Subtract total nonzero word counts 63 and 511 and divide by two to obtain the first two moments. Equally, the left sides of the stated moments count input-kernel incidences, since for ranks 2,3,4 the nonzero kernel sizes are 3,1,0. If A_1(B)=0, each input evaluation of R has kernel dimension at least 1, and each of R_x at least 4 (target dimension 5). Across 15 inputs their minimum total nonzero kernel sizes are 15 and 225, exactly the moments. Hence every evaluation attains full rank 5. In R each nonzero input is killed by exactly one nonzero word, proving the disjointness and caps.

For B, evaluation at each nonzero p∈P has kernel dimension 3, so
      7 A_1(B)+3 A_2(B)+A_3(B)=15·7=105.
For every plane E⊂J the only nonzero (B^⊥)_E words have rank 2, and dim (B^⊥)_E=dim B_(E^⊥). Sum over the 155 planes. A word of B of rank 1,2,3 lies in respectively 35,7,1 three-dimensional output spaces F⊂Q (Gaussian binomial counts). Thus
      A_2(B^⊥)=35 A_1(B)+7 A_2(B)+A_3(B)
                =105+28 A_1(B)+4 A_2(B).

## 6. Reproduction and scope

The nine elementary arithmetic implications used above are kernel-checked by [InvariantFive94.lean](../sims/InvariantFive94.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Quot.sound, and Classical.choice for the finite disjunction) occur. The geometric arguments are analytic, not claimed Lean-formalized. The A44 incidence-gap dependency is explicit. Independent review and external priority adjudication remain pending.

Next: use the common two-hole constraint (2), exact moments and simultaneous top/bottom carriers to prune the invariant-five branch; do not treat these as a full exclusion or redo the completed invariant-four bottom census.
