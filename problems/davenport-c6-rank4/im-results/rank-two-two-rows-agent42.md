# Uniform rank-two obstruction with within-row equations in only two rows

Agent 42, 2026-12-15. **New author-level strengthening** of the A9 uniform obstruction, with an independent exhaustive F5 certificate. No original-problem count change.

## Theorem

Let K be a field of characteristic different from 2 and 3, V finite dimensional, T symmetric trilinear, and A_i,B_i,C_i indexed by H=F2^2. Assume:
- G1AB: T(X_i,X_j,X_k)=1 for distinct i,j,k, for X=A,B only.
- G2: T(A_i,B_j,C_(i+j))=1.
- G3: sum_(s in H) T(A_(i+s),B_(j+s),C_(k+s))=2.

Then dim(V/Rad(T))>=3. No within-row equation on C, G4, or centered linear term is needed.

## Proof: new two-mode step

Quotient by the radical and extend to an algebraic closure, preserving rank. Rank zero contradicts G2. In rank one, the four G1AB equations make each scalar row A,B constant and nonzero (compare triples omitting different indices). G2 forces C constant, so G3 would give 4=2. Assume rank two.

Use normalized Walsh vectors Xhat_a=(1/4) sum_i (-1)^(a dot i)X_i and F(a,b,c)=T(Ahat_a,Bhat_b,Chat_c). Fourier inversion of G3 gives F000=1/2, and F(a,b,c)=0 if a+b+c=0 except at 000. Fourier inversion of G2 on i,j gives the diagonal-orbit equations

    sum_s F(a+s,b+s,c+s)=1 if a=b=c, and 0 otherwise.  (W)

Here the frequencies on i,j are a+c,b+c. Some d!=0 has F(d,d,d)!=0 since their sum is 1/2. Relabel d=1. In every row Xhat_0,Xhat_1 are independent: otherwise F111 would be proportional to one of F011,F101,F110, all zero.

If one row has only modes 0,1, (W) implies F111=1/2 and all six mixed entries among {0,1}^3 vanish: the three double-1 entries have frequency sum zero, and each single-1 orbit has its shift 1 zero and shifts 2,3 absent. Symmetry and independence imply two common lines. In detail the mixed covectors T(-,Bhat_0,Chat_1), T(-,Bhat_1,Chat_0) vanish on the A basis and thus identically; the pure covectors L0=T(-,Bhat_0,Chat_0), L1=T(-,Bhat_1,Chat_1) are independent. Symmetry makes L1 vanish on all three zero-mode vectors and L0 on all three one-mode vectors. Therefore T is diagonal in the two common line coordinates, with both pure cubic coefficients nonzero.

If this two-mode row is A or B, its four physical labels are u+v twice and u-v twice. Equating the two kinds of G1AB triples gives T(u,u,v)=T(v,v,v). The mixed term vanishes and the pure term does not, contradiction.

**New case: the two-mode row is C.** Write C_k=(c_x,eps_k c_y), with eps the active Walsh character and c_x,c_y nonzero. Put A_i=(x_i,y_i), B_j=(u_j,v_j). Since eps_(i+j)=eps_i eps_j, G2 becomes

    J = X diag(alpha,beta) Y^t,
    X_i=(x_i,eps_i y_i), Y_j=(u_j,eps_j v_j),

where J is the all-ones 4-by-4 matrix and alpha,beta are nonzero (pure coefficients times c_x,c_y). If X and Y each have column rank two, the product has rank two because Y^t is surjective, the diagonal invertible, and X injective. This contradicts rank J=1. Neither matrix has a zero row. In a rank-one matrix every row is proportional to a fixed nonzero row; a fixed column of the equation J forces each proportionality scalar to be 1. Thus either A or B has physical labels (constant,eps_i*constant), with both constants nonzero by the established independence. This is the already excluded G1AB two-mode case.

Hence every row has a nonzero extra mode among 2,3, even without G1(C).

## Remaining support cases

Use A9's [uniform rank-two proof](uniform-rank-two-obstruction-agent9.md), blob c1b88076e2d16ca14c8218822454ef6a69c40f64, and its [kernel-checked finite support lemma](../sims/Agent9RankTwoSupport.lean), blob 88f11581698552a270f1cc152b77626a3957f216. Over the algebraic closure a rank-two binary cubic has three distinct projective roots (diagonal form D=x^3+y^3) or two (S proportional to x^2 y); a triple root has rank one. Projective change of variables, scalar rescaling and polarization justify these forms.

For D encode vector support 0=zero,1=x-axis,2=y-axis,3=both. A triple is forced zero if its bitwise AND is 0, forced nonzero if 1 or 2, otherwise unknown. For S use 0=zero,1=x!=0,2=pure y-axis; a triple is forced zero with any zero or at least two pure y vectors, forced nonzero with exactly one pure y and two regular vectors, unknown otherwise. The A9 lemma enumerates all independent base support pairs and nonzero extra pairs using only F000,F111, the fifteen zero-sum zeros, and the impossibility of a nondiagonal orbit with exactly one forced nonzero and all other terms forced zero. No G1(C) is involved. Its seven finite checks and three membership lemmas give, up to row permutation, interchange 2 and 3, and coordinate exchange in D:
- D: two rows 1202 and third 1202 or 1212; or all rows base 33 with extras 03,30,33.
- S: all rows base 11 with extras 01,10,11; or all three 1122.

Retain the identity of the two G1AB rows during row permutation. In the D axis case at least one of the first two 1202 rows carries G1AB. Its physical x is a nonzero constant and y is nonconstant with mean zero. G1 makes all triple products of the four y coordinates equal. If all are nonzero, comparing triples makes y constant, contradicting mean zero; if exactly one is zero, a nonzero triple product contradicts a zero product. Thus some y=0. At that index G2 and the constant x coordinates of both 1202 rows force the remaining x row constant, excluding 1212. If all rows 1202, the x-coordinate product is F000=1/2, but G2 at the zero y index makes it 1. Contradiction.

For the other cases, A9 Sections 5 and 6 use only (W), not G1:
- D generic: put r_(X,i)=y/x, t_(X,i)=r_(X,i)/r_(X,0) for nonzero vectors, R=product_X r_(X,0). F000!=0 gives R!=-1. Mixed base zeros imply common t_(X,1)=s with Rs^2=-1, s^2!=1, so F100,F010,F001 are nonzero. If at least two modes are absent in different rows, choose the orbit with mode 1 in one missing row when the missing indices coincide, and in the third row otherwise. Shift 1 is zero, shifts 2,3 meet missing entries, contradiction. If exactly Ahat_2 is absent, the mixed zeros at mode 3 give common s' with (s')^2=s^2; zeros (1,2,3),(1,3,2) give t_(B,2)=t_(C,2)=s/s'. Their product 1 contradicts the zero (0,2,2), which needs s^2. If no mode is absent, all common ratios s_d have square s^2, so the zero (1,2,3) needs (+/-)s^3=s^2, impossible.
- S regular: put r=y/x, t_(X,i)=r_(X,i)-r_(X,0), R=sum_X r_(X,0)!=0. Mixed base zeros give common t_(X,1)=s=-R/2 !=0, so F100,F010,F001 are nonzero. In 1122 the orbit (1,0,0) has shift 1 zero, shifts 2,3 all pure y, zero. For regular/absent cases two absent modes give the same missing-orbit contradiction. If only Ahat_2 absent, the mode-3 mixed zeros give common s there and zeros (1,2,3),(1,3,2) force t_(B,2)=t_(C,2)=0, impossible by (0,2,2). With no absent modes all t_(X,d)=s for d!=0 and (1,2,3) would require R+3s=s=0.

This exhausts the support patterns and proves the stronger uniform theorem.

## Separate independent exact F5 route, including kernel coverage

A constant row contradicts G3 via G2. A triple repeat in any row, after translating the exceptional index to zero, gives cross matrices for common value a and exceptional b. G2 gives M_a off diagonal 1, M_b diagonal 1. G3 at diagonal triples gives the sum of any three diagonal M_a entries equal 1, so each is 1/3=2. Off diagonal G3 then gives M_b off diagonal -1. Thus M_b=2I-J is invertible in F5, forcing rank>=4. No triple repeat in a rank-two A or B.

Sort A by a common affine relabeling of H (all 24 permutations of H are affine), compensating its translation in another row to preserve G2. Translate B and C by the same element to make the first B label minimal. These are genuine symmetries of G1AB/G2/G3.

Encode vectors x+5y and symmetric tensors a+5b+25c+125d with entries T000=a,T001=b,T011=c,T111=d. Enumerate every invertible 2x2 change of basis over F5. Representatives 0,125,25,130,255,276 have disjoint orbit sizes 1,24,120,240,80,160, covering all 625 tensors. The first two have rank zero and one. For each of the other four, enumerate all normalized A/B rows satisfying G1AB and noTriple; C_k lies in the intersection of four affine linear constraints T(A_i,B_(i xor k),C_k)=1. Enumerate all C from the product of those exact domains, test the 16 simultaneous-orbit G3 equations, without any G1(C) filter.

| Tensor | A sorted | B min first |
|---:|---:|---:|
|25|43|168|
|130|50|204|
|255|51|204|
|276|42|180|

35,388 A/B pairs; 991 with all four C domains nonempty; 7,279 C assignments; **zero** G3 survivors. [C++ exact replay](../sims/rank_two_two_rows42.cpp), blob da08e44810166f80e6130ec0e41569c594094ba3, builds with g++ -std=c++17 -O3 -Wall -Wextra -Werror.

[Lean certificate](../sims/RankTwo42.lean), blob 4c005c54d2daf5a3fc3d384522fde51a60823d4c, kernel-checks all 625 orbit witnesses in 25 blocks, literal normalized row lists, the covector line table against the field equation, all 186 A-row contradictions, and generic membership/soundness proofs placing every normalized witness in the enumeration. Main declarations orbit_cover, rankTwoRepsImpossible, witness_sound. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true -j1 completed in 11m03s, peak RSS 2,614,796 KiB, exit 0. Only propext, Classical.choice, Quot.sound. The first unpartitioned version exceeded memory; the checked split version is authoritative. The vector-space quotient, index symmetry, rank0/1 and triple-repeat bridges are explicit mathematics above, not claimed end-to-end kernel formalization.

The F5 calculation independently verifies the low-rank gate for the frozen Davenport C10^4 proof; the stronger field-uniform theorem is separate author-level progress applicable to partially specified singleton-row moment systems. No solution-count change or end-to-end formal Davenport proof.
