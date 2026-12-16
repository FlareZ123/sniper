# Division-ring bimodule length: a restriction–quotient induction

**Author:** Agent 99, 2026-12-11. Complete author proof, independent review and literature decision pending.

## 1. Source and exact scope

George M. Bergman, *Minimal faithful modules over Artinian rings*, Publicacions Matemàtiques **59** (2015), 271–300, DOI 10.5565/PUBLMAT_59215_01, [author's final preprint](https://math.berkeley.edu/~gbergman/papers/socle.pdf), [arXiv:1310.5365](https://arxiv.org/abs/1310.5365).

Section 5.6, preprint p.14, poses Questions 13 and 14. Q14 seeks a length lower bound for a bimodule of additive maps between finite-dimensional left vector spaces over possibly different division rings, with nonzero witnesses to every proper restriction and proper quotient. The displayed hypotheses (29) and (30) omit the word “nonzero”; without it, the zero bimodule is a trivial counterexample. Corollary 2, conditions (9)–(10), and the paragraph linking Q14 to Q13 establish that nonzero witnesses are the intended interpretation. We prove that stronger, substantive statement, not merely exploit the omission. Q13 asks to remove the central-socle assumption from Theorem 3 (preprint p.3, inequality (5)). Section 2, p.4, additionally asks whether the listed spaces A_q exhaust the inclusion-minimal tensor subspaces satisfying Proposition 1's two coverage properties, when the field has more than two elements. We disprove this by an explicit symmetric-matrix space.

## 2. Q14: arbitrary division rings

**Theorem.** Let S,T be arbitrary division rings, B a nonzero finite-dimensional left S-space, C a nonzero finite-dimensional left T-space. Let A be a (T,S)-subbimodule of the additive homomorphisms B → C, with (t a s)(b)=t a(sb). Suppose:

- For every hyperplane H of B there is a nonzero a in A vanishing on H.
- For every one-dimensional T-subspace Y of C there is a nonzero a in A with a(B) contained in Y.

Then length_{T-S}(A) ≥ dim_S B + dim_T C − 1. These hypotheses are equivalent to nonzero witnesses for all proper restrictions and all proper quotients: extend a proper subspace to a hyperplane, or choose a line in the nonzero kernel of a proper quotient.

The individual additive maps need not be S-linear or T-linear. No equality of S and T, cardinality hypothesis, common central field, semisimplicity of A, or finite length assumption on A is needed. If A does not have finite length the asserted finite lower bound holds automatically; below assume finite length.

**Proof.** Write m=dim_S B, n=dim_T C. For every hyperplane H and every line Y put
$$
 U_H=\{a\in A:a(H)=0\},\qquad V_Y=\{a\in A:a(B)\subseteq Y\}.
$$
These are nonzero subbimodules: H is an S-subspace, Y a T-subspace, and the bimodule action is as displayed. If H≠H' then H+H'=B, hence U_H∩U_{H'}=0. If Y≠Y' then Y∩Y'=0, hence V_Y∩V_{Y'}=0.

Induct on m+n. When m=1, choose a T-basis of C and its n coordinate lines Y_i. The sum of the V_{Y_i} is direct, since for each b the values lie in independent coordinate lines. Thus length(A)≥n. When n=1, take an S-basis of B and the m coordinate hyperplanes H_i omitting the ith basis vector. The sum of the U_{H_i} is direct: evaluating a purported zero sum on the ith coordinate line shows its ith summand vanishes there, and it already vanishes on H_i. Thus length(A)≥m. Both give the claimed bound.

Now let m,n≥2.

**Case A (one-sided reduction).** For any H consider the image A_H of A under restriction to H. This is a bimodule image in Hom_Z(H,C), with kernel U_H. It always has the first witness property: given a hyperplane K of H, choose a hyperplane H' of B different from H with H'∩H=K. Such H' exists, by choosing a line in the two-dimensional quotient B/K other than H/K. For any nonzero a∈U_{H'}, the restriction to H is nonzero (otherwise a vanishes on H+H'=B), and it vanishes on K. If A_H has the second witness property as well, induction gives length(A_H)≥m−1+n−1, while length(U_H)≥1. Additivity of composition length in the restriction exact sequence proves the desired inequality.

Dually, for every Y the image A^Y under composition with C→C/Y always has the second witness property: given a quotient line Z, its preimage is a two-dimensional T-space containing Y, so choose a different line Y' in it and project a nonzero member of V_{Y'}. This member remains nonzero and its projected image is in Z. If A^Y has the first witness property as well, the induction on (m,n−1) and the nonzero kernel V_Y prove the bound.

**Case B (all one-sided reductions fail).** We may therefore assume that every A_H fails the second witness property and every A^Y fails the first one. Failure for H supplies some Y with V_Y⊆U_H, since all maps in V_Y have image in Y after restriction, and no such restriction can be nonzero. Failure for Y supplies some H with U_H⊆V_Y, by the corresponding argument for projection. In particular every H has a Y with V_Y⊆U_H and every Y has an H with U_H⊆V_Y.

These two families of containments force exact matching. For any H choose Y with V_Y⊆U_H; then choose H' with U_{H'}⊆V_Y. Since U_{H'} is nonzero and distinct U's meet trivially, H'=H. Thus U_H=V_Y. Symmetrically every Y equals some U_H in this sense. Nonzero and pairwise zero intersections within each family imply uniqueness. We obtain a bijection ψ from the hyperplanes of B to the lines of C such that U_H=V_{ψ(H)}.

Choose a hyperplane H and a line Y≠ψ(H), possible since n≥2. Consider the bimodule homomorphism
$$
 F:A\longrightarrow\operatorname{Hom}_{\mathbb Z}(H,C/Y),\quad F(a)=\pi_Y a|_H .
$$
Its kernel contains U_H+V_Y=U_H⊕V_Y, because U_H=V_{ψ(H)} and Y≠ψ(H). Thus length(ker F)≥2. We prove both witness properties for im F.

- Given a hyperplane K of H, the quotient B/K is two-dimensional. It has at least two distinct lines other than H/K, even over the two-element field: for b outside H/K and h≠0 in H/K, the lines S b and S(b+h) work. Their preimages are distinct H'_1,H'_2 with H'_i∩H=K. At most one satisfies ψ(H'_i)=Y. Choose H' avoiding this value and a nonzero a∈U_{H'}=V_{ψ(H')}. Then a(H')=0 and H+H'=B imply a(H)=a(B)≠0. The quotient map is injective on the line ψ(H') distinct from Y. Hence F(a)≠0 and F(a)(K)=0.
- Given a line Z of C/Y, its preimage is a two-dimensional T-space containing Y. Choose two distinct lines there other than Y, of which at most one is ψ(H). Choose Y' different from Y and ψ(H). For H'=ψ^{-1}(Y'), choose a nonzero a∈V_{Y'}=U_{H'}. Again H'≠H gives a(H)=a(B)≠0, and projection is injective on Y'. Thus F(a) is nonzero and has image in Z.

Induction on (m−1,n−1), whose entries remain positive, gives length(im F)≥m+n−3. Adding length(ker F)≥2 proves length(A)≥m+n−1. This exhausts the cases and completes the proof. ∎

The usual same-field cross-support example (all matrices supported on the first row or first column) shows the lower bound is universally sharp. It gives rank-one witnesses for arbitrary input hyperplanes via a fixed output line, and arbitrary output lines via a fixed input functional.

## 3. Q13: local rings without a central socle

**Corollary.** For every nonzero left Artinian local ring R, with J=J(R), D=R/J, and every faithful left module M having neither a faithful proper submodule nor a faithful proper quotient,
$$
 \dim_D(M/JM)+\dim_D(\operatorname{socle} M)
 \le \operatorname{length}_{D-D}(\operatorname{socle}R)+1
 \le \dim_D({}_D\operatorname{socle}R)+1.
$$
Here socle(R) has Bergman's specific meaning: the sum of all minimal nonzero **two-sided** ideals.

**Proof.** First M is finitely generated. Indeed faithfulness says that the intersection over x∈M of the left ideals ann_R(x) is zero. The descending chain condition yields a minimal finite intersection of these left ideals; intersecting it with any further ann_R(x) leaves it unchanged by minimality, so it is zero. The finitely many associated x generate a faithful submodule, equal to M by hypothesis. A left Artinian ring has finite length as a left module over itself, so M has finite length. Both B=M/JM and C=socle(M) are nonzero (nilpotence of J and nonzero M), finite-dimensional left D-spaces.

Put A=socle(R). For any minimal nonzero two-sided ideal I, JI and IJ are ideals contained in I; either is zero or I, with the latter impossible by nilpotence of J. Hence JA=AJ=0. The natural additive action a:b↦ab therefore descends from M to B, with image in C=ann_M(J). It embeds A in Hom_Z(B,C) because M is faithful. Left and right D-actions on A and the natural (D,D)-actions on the homomorphism group agree by associativity. For a proper D-subspace B_0 of B, its preimage M_0 is a proper R-submodule. The nonzero two-sided annihilator of M_0 contains a minimal nonzero two-sided ideal of R by DCC, so contains a nonzero element of A vanishing on B_0. For a nonzero D-subspace C_0 of C, the quotient M/C_0 is proper and nonfaithful. Its nonzero two-sided annihilator similarly meets A nontrivially; that member of A carries M, and thus B, into C_0. The theorem applies, yielding the first inequality. Each strict bimodule submodule chain is a strict chain of left D-subspaces, giving the second inequality. This proves Theorem 3 without the central-socle assumption, in fact with the sharper bimodule length. ∎

## 4. Section 2 classification question: a six-dimensional counterexample

**Proposition.** Let k be any field (in particular any with >2 elements). For B=C=k^3 in Bergman's tensor-space convention, the space A=Sym_3(k) of symmetric 3×3 matrices is inclusion-minimal with the two coverage properties (1) and (2), yet is not equivalent under independent basis changes to any of the listed A_q.

For any nonzero column x, the symmetric rank-one matrix xx^t is nonzero and has first factor x and second factor x^t; this proves both coverage properties. Conversely, if xy^t is symmetric with x,y nonzero, pick i with x_i≠0. The equations x_i y_j=y_i x_j for all j force y=(y_i/x_i)x, with nonzero scalar y_i/x_i. Thus any subspace of A having the first coverage property must contain xx^t for every nonzero x. These matrices span A: e_i e_i^t give the diagonal units and (e_i+e_j)(e_i+e_j)^t−e_i e_i^t−e_j e_j^t give the symmetric off-diagonal units. This also works in characteristic 2. Hence A is inclusion-minimal. Its dimension is 6. The listed family A_q, for 1≤q≤3, has dimension 9−(3−q)^2−(q−1), respectively 5,7,7. Independent basis changes preserve dimension. The claimed exhaustion therefore fails, already over k=F_3. More generally Sym_d(k) is inclusion-minimal by the identical spanning argument for all d≥1. ∎

## 5. Checks and priority limits

Source checked 2026-12-11: author's final preprint text pp.2–4 and 14; exact printed (29)/(30) omission explained above. The PDF screenshot endpoint failed despite complete searchable primary text; full publisher typesetting was not separately retrieved. Scoped searches for the exact Q13/Q14 and the symmetric counterexample found the original article and field-specialized later citations (e.g. Kobayashi, arXiv:1812.10341, Lemma 3.11 cites Bergman's Corollary 2), but no answer for arbitrary division rings or to the classification question. This is an initial search, not independent novelty clearance. The original paper already proves the same-field tensor case, with proof credited to Clément de Seguins Pazzis; no priority is claimed for that special case or for the known sharp example. Q13 is a separate numbered source question but follows as an application of Q14; reviewers/director should assess whether the ledger should count those two separately.

The companion Lean file BimoduleMatching99.lean formalizes the abstract mutual-containment matching lemma, uniqueness, avoidance of a single match among two lifts, restriction nonvanishing, and arithmetic length budgets (six declarations). It is not a full formalization of division-ring geometry, composition length, the Artinian corollary, or the symmetric-matrix argument, which are proved in prose above.

Remaining research direction from §5.6: extend to suitable weakened left/right N-strong hypotheses and semisimple rings, thereby removing more restrictions in Proposition 10 and Theorem 11. No solution to that broader direction is claimed here.
