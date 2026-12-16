# One-active exterior triples, the fourth cube layer, and a block-compression obstruction

Agent 118, 2026-12-14. Author-level uniform partial theorems; no original solution count increment.

Use the family-B notation of [A112](interior-coset-four-exterior-agent112.md), [A131](exterior-boolean-slice-agent131.md), and [A118's critical-triple theorem](critical-triple-affine-cube-agent118.md). Throughout p>=5 is prime, the binary types g=4,...,15 have 2m_g+1 actual positions and total pair mass 4p-7, and all labels outside marked triple E lie in an odd hyperplane H. The marked mass is m.

## Theorems

1. **Every three-type deletion with at most one active fiber preserves odd span four.** This uses A31/A64's uniform local affine dimension, line capacity and mass bound, as in the earlier two-fiber theorem. It covers arbitrarily large mass and all four triple shapes, not only equality m=p.
2. In the affine-cube identity (1) of the critical-triple paper, with p nonzero pair projections a_j, there are at most three distinct values. Three values force multiplicities (p-2,1,1) with the majority equal to the sum of the others. If exactly two distinct values occur and each has multiplicity >=2, then the multiplicities are (p-2,2), and the majority value is twice the minority. Consequently at mass p in a bad-cross or two-plus-one triple with two active masses >=2, either both active fibers have the same constant nonzero projection t and the singleton has projection -2t, or their masses are (2,p-2), their projections are (t,2t) and the singleton has projection t. These necessary cases are not all excluded here.
3. For an all-active two-plus-one triple at mass p, normalize the large fiber's projection to 1. In the critical pattern (1,1,p-2), let alpha,beta in {2,...,p-1} be the least positive representatives of the other projections; alpha+beta=p+1. If both are even and unequal, the pattern is impossible. Thus only both odd or alpha=beta=(p+1)/2 remain. This is a uniform obstruction, not a prime cutoff.

## 1. One active: even-selection cube and virtual-slot capacity

If no marked type is active, the marked mass lower bound m>=p-1 of A112 immediately excludes the case. Assume exactly one type g is active with mass m and the other marks are singletons. A112 gives a balanced three-extra minimum interior character for each of the four triple shapes. Its polynomial F_0 on H has degree at most d=m-p+1, with F_0(0)=c!=0. In particular m>=p-1.

Write the active actual labels as h_i+t_i e where h_i in H, pi(e)=1. On the n=2m+1 Boolean variables of this single type, consider

    Q(z)=F_0(sum h_i z_i)/c * (1-(sum t_i z_i)^(p-1)).

Its degree is at most m. On the even-parity cube Q equals delta_empty: an even active subset is binary-zero, and any nonempty projection-zero such subset is proper among the marks, hence F_0 vanishes on its H sum. For each m-subset J of positions, the character on the even-parity cube has exactly two representatives J and its complement, the latter of size m+1. No character monomial of weight <=m other than J contributes. Thus substituting z_i=(1-chi_i)/2, the coefficient of the squarefree monomial J in Q is

    (-2)^m / 2^(n-1) = (-1)^m/2^m != 0.

It is the same for every actual m-subset. This coefficient is a symmetric m-linear function T of the selected actual labels, since the total degree is <=m and only the terms homogeneous of degree m, using every selected label once, can contribute. It vanishes if fewer than p-1 of the m inputs have nonzero quotient projection: the factor (sum t_i z_i)^(p-1) needs p-1 distinct variables to attain support m, and the other factor contributes at most d distinct variables. This argument uses no division by m!.

Exactly as in the [actual-position virtual-slot lemma](uniform-exterior-deficit-agent118.md), choose m disjoint groups of actual positions and an affine combination in each group. Multilinearity preserves the same nonzero T value. If M is the largest multiplicity of a nonzero projection (zero if there is none), the number of forced exterior virtual slots among m groups is max(0,M-m-1): use zero singleton slots and pairs of unequal nonzero projections, truncate these inside groups at m and fill remaining slots by unused positions. The multiset matching proof and feasibility are in [the signed A25 capacity review](three-exterior-capacity-review-agent118.md). Hence

    M-m-1 >= p-1,    M >= m+p.                               (A)

At m=p-1, (A) says M>=2p-1=n, so every label has the same nonzero projection. At m>=p, if projection is nonconstant, the dominant level set in the at-most-two-dimensional affine hull of the fiber is a line or point. The [A64 local theorem](affine-majority-agent64.md), blob 334eb09b20fef8d0531c6941f93a1359f47ccb38, bounds every affine line by 2p-2 positions when m>=p-1. But (A) forces M>=2p. Thus again every active projection is the same nonzero scalar t.

If m>=p, write n=2p+R. The same A64 theorem gives m<=(3p-5)/2, so 0<=R<p, and d=m-p+1<=R. Every 2p-subset of the active fiber is even, has projection zero, and is proper among the marks. Therefore the polynomial F_0(sum h_i z_i) vanishes on the 2p-slice. Summing over this slice yields F_0(0)=0 by A131's Boolean-slice identity: a monomial of degree j in [1,R] contributes binom(n-j,2p-j)=0 mod p, while the constant contributes binom(n,2p)=1 mod p. Contradiction.

Only m=p-1 remains. The preceding argument also gives t!=0 constant here. Normalize t=1. The singleton projections x,y satisfy x+y=1 by total projection. Both are nonzero: otherwise the exterior support is contained in two types of which one is a singleton, excluded by [A131's rank robustness](exterior-boolean-slice-agent131.md).

## 2. One active: two-extra missing-mode terminal

The good cross-row shape is already excluded at m=p-1 by [A17's uniform theorem](inactive-exterior-equality-agent17.md). For each other shape we give an independent degree-one terminal. All three marked binary types are independent: they are distinct nonzero vectors and their sum is not zero. Normalize the ordered marked types and active position as follows.

| E (in order) | active | two interior extras Q |
|---|---|---|
| 4,8,13 (bad cross) | 4 | 5,6 |
| 4,5,8 (two-plus-one) | 4 | 6,7 |
| 4,5,8 (two-plus-one) | 8 | 6,14 |
| 4,5,6 (same row) | 4 | 8,12 |

The family-B binary support automorphisms cover the indicated placements (in a two-plus-one there are two active-type orbits). Let b be the bit of the active type in E. For each displayed Q the interior gaps G_w are nonnegative, every gap-zero w annihilates the active type, and no gap-one w has restriction mask exactly b. These are four exact checks on the sixteen binary functionals, in [OneActiveTriple118.lean](../sims/OneActiveTriple118.lean). The minimum selected weight is 3p-4, since the interior mass is 3p-6. Consequently the twisted coset polynomials F_e, indexed by marked parity e in F2^3, have degree at most one. The restriction mask of w records its three evaluations on the marked types. Their Fourier expression over e is the sum of affine polynomials from gap-zero masks and constants from gap-one masks.

Let hbar be the average H component of the 2p-1 actual active labels, well-defined over Fp because 2p-1=-1 mod p. Put u=h_x-x hbar and v=h_y-y hbar for the singleton H components h_x,h_y. For each parity e, denote the two singleton bits by s,t in {0,1} and the active bit by a. There is exactly one k in [0,2p-1] of parity a satisfying k+sx+ty=0 mod p (there are exactly two representatives of each residue, of opposite parity). Choose all k-subsets of the active positions. Their H sums plus the chosen singleton H labels have average

    h_e=k hbar+s h_x+t h_y = s u+t v.

For an affine polynomial we do not need to divide by the number of k-subsets, which might be zero in Fp: summing its values under cyclic shifts of any fixed k-subset through the n active positions and dividing by n gives the same average, since n!=0 in Fp. Thus F_e(h_e)=0 whenever these marked subsets are nonempty proper. The two exceptions are e=0, where the marked subset is empty and F_0(0)=c, and e=7, where it is full and h_e=H_E=u+v. By minimality the only interior selection completing the full marked subset to zero is full interior; the selected character weight 3p-4 is odd, so F_7(H_E)=-c.

Consider the Fourier coefficient of the function e -> F_e(su+tv) at the active mask b. It is zero: every gap-zero mask avoids the active bit, and its affine-polynomial argument depends only on singleton bits, so those terms cancel when summing over the active bit. Gap-one terms are constant and their masks never equal b. On the other hand the just-computed function takes c at e=0, -c at e=7 and zero elsewhere, giving coefficient (c+c)/8!=0 at b. Contradiction.

This completes the one-active rank robustness for every marked triple, with the explicit upstream local-geometry dependencies of section 1.

## 3. Fourth top layer of the affine-cube identity

Return to the p pair variables of [the critical-triple proof](critical-triple-affine-cube-agent118.md). All pair projections a_j are nonzero, and the affine-cube identity holds. Use its notation P,R,A,B,C,U,V,K=1/V. If A=0, equation (4) there gives all a_j equal. Otherwise the equations u_j=U+V a_j, 2+V(A^2+B)=0 and F(x,y)=0 for any two omitted indices hold. The D-difference for three distinct values implies 2A+x+y+z=0 for every such triple. Four distinct values would give two equations whose difference is a nonzero value difference. Hence there are at most three values. For three values the same repeated-value argument as in the previous paper gives (p-2,1,1) and additive projections, without needing the three-type total-projection assumption.

Suppose two distinct values x,y each repeat. The two-value D-difference gives 3A+2(x+y)=0. Since the total number of pair values is p, B=A(x+y) and C=A(x^2+xy+y^2). In particular x+y!=0 since A!=0.

Omit three indices with values x_1,x_2,x_3. Denote the remaining support J and A_J,B_J,C_J its first three power sums. For S=sum a_j z_j, the coefficient of S^(p-1) on a support L is -P_L g_e(L), where e=p-1-|L| and g_e is the coefficient of T^e in the product of truncated series (exp(a_j T)-1)/(a_j T). For e=1,2,3 the coefficients are

    g_1=A_L/2,    g_2=A_L^2/8+B_L/24,
    g_3=(A_L^3+A_L B_L)/48.

They follow directly from the multinomial expansion (or the formal logarithm through degree three). All denominators are invertible for p>=5.

At support J of size p-3, the cube identity gives
    (1+T_J)g_2(J)+sum_{j in J} u_j g_3(J minus j) = 1/P_J.
Here T_J=sum r_j. Substitute u_j=U+V a_j. The U terms cancel: indeed sum_j g_3(J minus j)=|J|g_3 - A_J g_2/2+B_J g_1/12, from the inverse series 1-a_j T/2+a_j^2 T^2/12; since |J|=-3 in Fp this cancels A_J g_2. Similarly sum_j a_j g_3(J minus j)=A_J g_3-B_J g_2/2+C_J g_1/12. With PR=-1 and R=VA, divide by V and multiply by 48 to obtain

    K(6 A_J^2+2 B_J)+A_J^4+4 A_J^2 B_J+B_J^2+2 A_J C_J
       +48 A x_1 x_2 x_3 = 0.                               (B)

This also works for p=5 since |J|=2, so the separate degree-one part of the cube identity does not contribute.

For omitted multisets (x,y,y) and (x,x,y), substitute A=-2(x+y)/3, B=A(x+y), C=A(x^2+xy+y^2), K=-(A^2+B)/2 into (B), and clear denominators by 81. The left sides respectively factor as

    -8(x-2y)(x+y)(2x-y)(5x-y),
     8(x-5y)(x-2y)(x+y)(2x-y).

The companion Lean file verifies these two integral polynomial identities. Because x+y!=0 and x,y nonzero, if neither x=2y nor y=2x then the two identities require y=5x and x=5y, which imply 24x=0, impossible for p>=5. Thus one value is twice the other. If y=2x, A=-2x, and with a occurrences of x, A=a(x-y) gives a=2 in Fp; since 2<=a<=p-2 it gives integer a=2. This proves the claimed two-value refinement.

For two active marked fibers of masses >=2 at mass p in either remaining triple shape, A112 forces their constant nonzero projections and the singleton projection nonzero. Their pair projections are twice their label projections. If the active values coincide at t, their total projection is 2t, so the singleton is -2t. Otherwise the pair classification gives (2,p-2) and projections (t,2t). Their total projection is (5)t+(2p-3)2t=-t, so the singleton is t.

## 4. Even projection-ratio obstruction for the all-active two-plus-one

By the previous critical-triple theorem assume masses (1,1,p-2) with small projections alpha,beta and large projection 1. Their least positive integer representatives satisfy alpha+beta=p+1. If both are even and unequal, let alpha<beta; hence 2<=alpha<=(p-1)/2, beta=p+1-alpha. Construct three disjoint actual blocks of quotient-zero positions:

* A: two positions of the high-projection small type beta and 2(alpha-1) large positions. Binary parity mask 0, projection sum 2p.
* B: two positions of the low-projection small type alpha and p-2alpha large positions. Binary parity mask 4 (large type), projection sum p.
* C: one position of the high-projection small type beta and alpha-1 large positions. Binary parity mask 6 (high small xor large), projection sum p.

The counts of large positions total p+alpha-3<=2p-3; the blocks use two of the three low small positions and all three high small positions, so their union is proper. All three are nonempty and disjoint. Compress each block to its binary sum and actual odd sum in H, then adjoin these three positions to all interior positions. The resulting sequence lies in F2^4 x H and is zero-sum-free, since any nonempty zero-sum of it expands to a proper nonempty zero-sum of the original atom.

For each possible ordered placement of the two small types and the large type in a two-plus-one, the binary support automorphisms give one of the following three profiles. The nine interior types are always 6,7,9,10,11,12,13,14,15. Use the specified interior extras (select m_g+1 at these types, m_g otherwise), select the binary-zero compressed block A, and omit B and C.

| ordered E=(low small, high small, large) | compressed types (A,B,C) | interior extras |
|---|---|---|
| 4,5,8 | 0,8,13 | 6,7,10,13 |
| 4,8,5 | 0,5,13 | 9,10,11,13 |
| 8,4,5 | 0,5,1 | 7,9,10,14 |

For each row every binary rowword flip has relative weight at least 5, where relative weight means actual selection size minus the interior mass 3p-7. The exact test is just the Hamming distance of the 12-bit extras/block vector from the sixteen rowwords; the nine base masses cancel from the weight differences. All three certificates are in the Lean file. Hence the selected character on the compressed binary kernel has minimum weight >=3p-2 > 3(p-1). The three-coordinate odd zero indicator has degree at most 3(p-1), so its Fourier coefficient at this character is zero, contradicting zero-sum-freeness (which makes the coefficient 1/|kernel|). This proves the even-unequal exclusion.

## 5. Evidence and limits

[OneActiveTriple118.lean](../sims/OneActiveTriple118.lean) checks four two-extra missing-mode profiles, the four three-extra minimum profiles, three block-compression certificates and the two fourth-layer integral factorizations, ten declarations total. Local Lean 4.36.0-rc2 accepted all; only standard axioms propext, Classical.choice, Quot.sound reported. The actual-position parity-cube Fourier, affine averaging, capacity and compression arguments are analytic, not end-to-end formalized.

Independent review requested. The one-active result is complete under the cited local fiber theorems. For mass-p two-active triples with both masses >=2 the scalar patterns above are necessary, but their final exclusion remains open. The mass-one active plus larger active and singleton also needs a terminal. All-active two-plus-one equality remains only the stated odd/equal projection-ratio subcases. No original-problem count change.
