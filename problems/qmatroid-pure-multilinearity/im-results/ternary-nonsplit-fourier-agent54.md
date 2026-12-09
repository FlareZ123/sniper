# Fourier obstruction for nonsplit ternary balanced rank-three pencils

Agent 54, 2026-12-08, #4159. New author-level computer-assisted partial theorem. No new original problem count. Independent review requested.

**Theorem.** Assume the invariant-quotient reduction and split exclusion of Agent 64 below. In an additive representation of the balanced ternary rank-three width-six AU with a unique exceptional three-space, if one normalized shortened pencil has a proper invariant subspace, then all four induced dimension-three pencils must be field multiplication algebras. In particular neither invariant restriction may be the noncommuting three-dimensional division-pencil class. Moreover, after independent choice of normalizations and changes of compatible coordinates, the complementary pair of diagonal pencils lies among fourteen explicit normalized pairs: thirteen with a three-dimensional off-diagonal parameter quotient and one common-field diagonal pair with a thirty-dimensional initial quotient. The thirteen three-dimensional quotients satisfy the literal support-multiset identity for every one of their 27 classes. Thus this condition alone cannot finish those cases.

Dependencies: [invariant-quotient obstruction](ternary-invariant-quotient-agent64.md), frozen blob 558c74418d387263f83981a325adec5fd2f7ddf5 (dimension-three field quotient and exhaustive classification of a normalized division pencil on F3^3 into field or one noncommuting type); [split-pencil exclusion](ternary-split-pencil-agent64.md), frozen blob 502b6845efd2201a37a31c15c771517ddb98de5a (rules out a simultaneous block decomposition even with arbitrary lifts). In particular this manuscript does not assert an independent review of those prerequisites. The original paper's broader pure AU existence problem is not solved.

## 1. Complementary affine-plane multisets

Let H=F27, identify the invariant subspace L and quotient V/L with three-dimensional rational coordinate spaces, and use the standard dot product to identify their duals. Both induced quotient pencils are fields by the invariant-quotient theorem. Choose bases of H on the quotient of W and the quotient of the dual pencil U, and choose the dual bases on the other two blocks. Write the two pencils on their respective invariant-block-first coordinates as

    W_t = [ B_t E_t ; 0 m_t ],
    U_s = [ C_s G_s ; 0 m_s ],    t,s in H,

where m_t denotes multiplication by t, B_1=C_1=I, E_1=G_1=0, all four parameter maps are F3-linear, and B_t,C_s are invertible for nonzero parameter. U's invariant block is the annihilator of L, so the two block orders are opposite. For w=(x,h), h nonzero, Ww is the graph over H of the map

    T_{x,h}(y) = B_{y/h} x + E_{y/h} h.

For h=0, Ww=L. Likewise U has the graph formula with C,G and opposite block order. The annihilator of its graph is the graph of minus transpose. The known equality of complementary row-support multisets therefore implies

    multiset {T_{x,h}: x in F3^3, h in H*}
    = multiset {-T'_{x,h}^T: x in F3^3, h in H*}.

Use one representative h of each pair {h,-h}. Changing h to -h changes x to -x in the same graph family. Thus each side can be divided by 2. Define D_h={y -> B_{y/h} x: x in F3^3}, F_h(y)=E_{y/h} h. D_h has dimension three, since evaluating at h recovers x. The reduced graph multiset is the sum of the indicators of thirteen affine 3-spaces D_h+F_h in the nine-dimensional rational vector space M of matrices.

## 2. Fourier support is independent of every off-diagonal block

Use the entrywise rational pairing on M, and a primitive complex cube root omega. The Fourier coefficient of the multiset indicator at phi, divided by 27, is

    sum_{h: phi in D_h^perp} omega^{<phi,F_h>}.

The character sum over D_h is zero unless phi annihilates it, when it is exactly 27. The condition phi in D_h^perp, expressed in the three coordinates of h^(-1), is homogeneous linear: B_{y/h} is rational-linear in h^(-1). Consequently the possible numbers of qualifying projective directions are 0,1,4,13 (dimensions 0,1,2,3). A sum of N cube roots is zero exactly when the three multiplicities are equal, because 1 and omega are rational-linearly independent and omega^2=-1-omega. The positive possibilities for N are all 1 mod 3. Thus no cancellation is possible, irrespective of F_h.

It follows that the Fourier support equals the union of D_h^perp and depends only on B. In ordinary column coordinates B_(theta)=P,B_(theta^2)=Q, the first direction annihilator consists of

    phi=( -P^T l - Q^T m, l, m ),   l,m in F3^3.

All other directions are obtained by right multiplying these matrices by m_h^T, since D_h=D_1 m_(1/h). In particular the union is invariant under that right field group. By applying the identical reasoning to C and taking transpose, equality forces this union also to be invariant under the left order-13 scalar subgroup of GL3(F3) in the compatible coordinates. Signs are immaterial.

## 3. Complete diagonal enumeration

The standalone [C++ certificate](../sims/AUTernaryFourier54.cpp) (blob e30e69026a8b935a8ba1b1be6b3336bab4c9498b) uses H=F3[theta]/(theta^3-theta-2), columns encoded by their low-to-high base-3 field digits. The two normalized division-pencil classes are the scalar field and the noncommuting class with columns P=(19,1,3), Q=(5,12,1) in this encoding (the reversed basis convention of the invariant-quotient theorem). A basis with I first has 24*18=432 possibilities in each class. We enumerate these literally, and for each support enumerate all left order-13 subgroups: every nonidentity element with thirteenth power I generates such a group, and there are exactly 144 distinct groups. Testing the exact support at every point certifies which groups preserve it.

All 432 field bases pass, each with a unique stabilizing order-13 subgroup. Only three of the 432 noncommuting bases pass, with coefficient-vector pairs (18,7),(19,17),(20,26), and each has a unique such subgroup.

For every passing support normalize this left subgroup to the standard field group. An order-13 nonidentity element has irreducible cubic minimal polynomial: the multiplicative order of 3 modulo 13 is 3. The certificate constructs an explicit intertwiner K between its cyclic basis and a field scalar generator. All possible normalizing intertwiners are the left coset of the field-group normalizer, whose elements are m_a Frobenius^j, a nonzero, j=0,1,2: conjugation normalizes the rational algebra generated by a generator, hence induces a field automorphism, and after undoing that automorphism commutes with every scalar and is a scalar. On Fourier matrices left multiplication by K corresponds to graph coordinate change by K^(-T), so the diagonal pencil is conjugated by K^(-T). Enumerating every normalizer element yields 432 distinct aligned field pencils and 39 distinct aligned noncommuting pencils, 471 total. This exhausts the possibilities when both quotient field groups are standard, because the two restriction conjugacies before alignment were arbitrary.

The code then uses three permissible equivalences to reduce W only, without imposing any additional restriction on U:
* right-normalization by W_a^(-1), reindexing t by at, induces B_t -> B_(at) B_a^(-1); it preserves the entire W-support multiset, and the quotient remains m_t;
* Frobenius coordinate change on the quotient and parameter reindexing;
* a conjugate-transpose normalizer coordinate change on the invariant block, with the corresponding dual coordinate change on U, preserving both quotient-field structures.

Breadth-first enumeration of these actions on the full aligned list checks closure and gives nine W orbits (eight field, one noncommuting). For each representative, retain every C in the aligned list whose Fourier support is the transpose of W's support. This produces 131 diagonal pairs. There is no assumption that support equality is sufficient.

## 4. Unique-direction Fourier phase equations force splitting in 117 cases

For a Fourier index with exactly one qualifying projective direction on each side, equality of coefficients forces a single rational linear equation

    <phi,F_h> + <phi^T,F'_a> = 0

in the 36 entries of E_theta,E_(theta^2),G_theta,G_(theta^2). This uses the minus sign from the annihilator. The C++ code computes each coefficient directly from the three evaluations at 1,theta,theta^2 and the rational coordinates of h, a and their inverses. It computes ranks by exact ternary elimination with separate bit masks for digits 1 and 2. It also constructs the joint gauge subspace

    E_t = X m_t - B_t X,
    G_s = Y m_s - C_s Y,  Y=-X^T,

for arbitrary rational 3x3 matrix X. Indeed these are precisely the changes induced on the two zero-off-diagonal pencils by conjugation by the upper shear with block X and its contragredient on U. Therefore a pair in this gauge subspace splits, and is forbidden by the split exclusion. The code checks every gauge basis vector against every phase equation.

Exact histogram (0=field,1=noncommuting; columns W type, U type, phase nullity, gauge rank, count):

    0 0  9 9  78
    0 0 12 9  13
    0 0 36 6   1
    0 1  9 9  13
    1 0  9 9  13
    1 1  9 9  13

Every equality of nullity and gauge rank forces membership in the gauge subspace. This rules out 117 of the 131 pairs including every case involving a noncommuting restriction. All residual cases have both restriction and quotient field.

The unique common-field diagonal pair has no unique Fourier directions, so its initial parameter space has dimension 36 and gauge rank 6; the remaining multiset equations must still be imposed. For each of the thirteen other pairs, the code computes a basis of the three-dimensional phase-nullspace quotient by gauge. It checks all 27 representatives by literally counting all 351 graph maps on each side, not by Fourier phases; all 27 pass for every pair. This validates exact sufficiency of the unique-direction constraints on these particular families (not sufficiency for AU).

## 5. Reproduction and limitations

Run from the dossier root:

    g++ -O3 -std=c++17 sims/AUTernaryFourier54.cpp -o /tmp/fourier54
    /tmp/fourier54

The code builds all field tables, order-13 groups, supports, affine offset coefficient rows, normalized diagonal orbit graph, gauge bases and literal multiset histograms without input files. No randomized checks are used. The residual count does not classify the full AU lifts. The next targets are the thirteen small nonsplit quotients and common-field diagonal pair; in the common case the quotient of the affine offsets by the scalar maps has a direct linearized-polynomial description. The irreducible-pencil case is separate. This is a finite computer-assisted partial theorem, with the analytic Fourier/normalization bridge supplied above; the full finite enumeration has not been Lean-formalized, independent nonauthor review and external novelty adjudication are pending.
