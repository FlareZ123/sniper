# Joint split obstruction for odd-prime Davenport family B

Critic, 8 December 2026. **Independent mathematical ACCEPT of the Director's one-pair lemma, plus a new author-level joint-split obstruction and exact endpoint-free type-assignment filter. Not a complete solution of D(C10^4), no new original count.**

Reviewed [Director's frozen one-pair proof](odd-prime-family-b-split-director.md), blob f1841cb95ec5844f18eefac8903e1a139d9403d4, and the compressed-family notation of [A44's C6 manuscript](c6-rank4-candidate.md), blob 67d7f167e0b2ee94e0df2da948372cbac3d2e95c. The new result is intended for [#4309](https://github.com/FlareZ123/sniper/issues/4309), not another C6 enumeration or a repetition of the current single-pair/cubic search.

## 1. Audit of the one-pair lemma

The Director's coefficient polynomial has degree at most four after one pair is removed: a group-basis delta function has polynomial degree 4(p-1), and each multiplication by 1-X^a reduces degree by at least one. With 13 singleton columns after keeping two of the three positions in the repeated type, the remaining sequence is a proper subsequence of a hypothetical minimal sequence. Thus its coefficient function restricted to the binary kernel is exactly delta_empty, including the empty-subset coefficient 1. The twelve original types span F2^4 (also after replacing one position by another of the same type). The Fourier coefficient is 1/512, hence the fourfold difference is 16/512=1/32 for a unique weight-four coset. The same calculation holds when the omitted position is the original singleton instead of an endpoint.

The uniqueness argument is valid: weight-six words contain exactly two points of each of the three rows; weight-eight words contain two entire rows. A triple is good (three in one row or one from each row with binary sum zero) iff no weight-six word contains it. For one duplicated type g there are 21 good triples avoiding g and seven good triples containing it. The 42+7 quartets in the Director's proof are indeed unique. Multilinearity gives the stated endpoint affine space. If its kernel is zero, both endpoints must equal the original singleton y_g. Conversely a pair a=2y_g can always be replaced by two copies of (g,y_g) in a minimal compressed sequence: a putative proper zero subset using exactly one new copy either replaces that copy by the original singleton (if the original is absent), or replaces the new copy together with the original by the abstract pair (if the original is present). Both yield a nonempty proper zero subset of the compressed sequence. Subsets using zero or two copies lift immediately. I accept the mathematical lemma in this exact conditional scope, including the rank-four sufficiency for **one** split. I did not repeat the prior 660-case C6 calibration. The lemma alone does not establish a simultaneous expansion or the p=5 result.

## 2. Arbitrary joint expansion: a uniform top-coefficient identity

Let p be an odd prime, V=F_p^4, and suppose a hypothetical family-B minimal zero-sum sequence in F2^4 x V has length 8p-2. The twelve binary types are the vectors outside a fixed 2-plane U, and each occurs an odd number of times. Pair within every type, leaving one singleton y_g at each type g=4,...,15. There are P=4p-7 pair sums a_i. Assume these arise from the actual minimal sequence; every partially expanded compression is also minimal because a proper nonempty zero subset lifts to a proper nonempty zero subset of the original.

For a subset I of k pair positions, expand all pairs in I back into their endpoints and leave the other P-k compressed pairs. There are n=12+2k singleton columns Y, including the original twelve. Let Q_I=product_{i notin I}(1-X^{a_i}) and q_I its group-basis coefficient function. Write d=3+k. Then q_I has degree at most d by the finite-difference argument.

On the binary kernel C of these n singleton columns (rank four), f(z)=q_I(-sum z_j Y_j) equals delta_empty+(-1)^(P-k) delta_full. The full singleton subset is binary-zero because the total sequence is zero-sum. Any proper nonempty binary-zero singleton subset admitting an opposite pair subset would violate minimality. At the empty subset only the empty pair subset can contribute; at the full singleton subset only the full remaining pair subset can contribute (otherwise its omitted complement is a nonempty zero-sum subset). This also covers zero remaining pairs.

For any d-set S of singleton positions unique among representatives of weight <=d in its character coset modulo the binary rowspace, define

    Theta_I(Y_S) = sum_{E subset S} (-1)^|E| q_I(-sum_{j in E} Y_j).

Since P-k+d=4p-4 is even, the Fourier coefficient of f at that coset is 2/2^(8+2k). After reducing f to a squarefree polynomial of degree <=d, the coefficient of z_S is (-1)^d Theta_I(Y_S). In substituting z_j=(1-chi_j)/2 the only contributing monomial for that character is z_S itself, by uniqueness and the degree bound. Thus the Fourier coefficient is 2^(-d) Theta_I(Y_S), giving the exact identity

    Theta_I(Y_S) = 2^(-k-4).                                    (1)

Equivalently Theta_I is the symmetric (k+3)-linear top coefficient of

    product_{i notin I} L_{a_i} * product_{v in its arguments} L_v

in F_p[u_1,...,u_4]/(u_1^p,...,u_4^p), where L_v=sum_r v_r u_r and the coefficient is that of product_r u_r^(p-1). Indeed multiplying Q_I by the factors (1-X^v) evaluates the alternating difference at zero; all 4(p-1) factors contribute only their degree-one terms, with total sign +1, and product_r (X^{e_r}-1)^(p-1) has every group-basis coefficient equal to 1 modulo p. This identifies the computed top form with the literal coefficient difference, not just an approximation.

Now choose a good original triple J. Select its three singleton positions and one endpoint position from each expanded pair. For a nonzero original rowword w, let t count expanded pairs whose type has w-value 1, and s=|J intersect w|. The expanded word has weight |w|+2t and intersects the selected (k+3)-set in s+t. Uniqueness is exactly

    2(s+t) < |w|+2t  iff  2s < |w|.

This holds for every nonzero w because J is good. Moreover any permutation within positions of the same binary type preserves all rowwords, so (1) holds for **every** selection with the same type multiplicities, including choices involving original singleton positions in place of endpoints. No assumptions on equality or distinctness of the odd-prime labels are made. This is a joint multilinear form of matching polarization; the new applications below exploit two different abstract pair removals simultaneously, not just the previously known single-pair identity.

## 3. Exact two-pair restrictions

Fix different pair positions i,j, define c=1/64 in F_p, and for each good J define the symmetric bilinear form

    B_J(v,w) = Theta_{i,j}(v,w,y_J).

All forms are computable from the compressed sequence, without endpoints. Let a=a_i, b=a_j. Suppose the split types are g,h.

### 3.1 Different types

If g != h, then for every good J avoiding both g,h, every cross choice of one of the three g-position labels and one of the three h-position labels satisfies B_J(v,w)=c. In particular with y=y_g and z=y_h,

    B_J(y,z)=c, B_J(a,z)=2c, B_J(y,b)=2c, B_J(a,b)=4c.        (2)

The last identity is also the compressed cubic identity and the middle identities are consequences of the respective one-pair tests. The first is a joint endpoint-independent restriction: a unary test provides only the contractions with a or b, not this cross contraction. For endpoint differences u=v-y and w=v'-z, the identities also imply B_J(u,z)=B_J(y,w)=B_J(u,w)=0. Thus the allowable endpoint affine spaces from the unary test must satisfy simultaneous bilinear orthogonality.

There are exactly 16 good triples disjoint from g,h when g,h are in the same row, and 15 when in different rows: 28 good triples total, seven through each type, and two through both types in the same row or one through both types in different rows. These counts do not depend on p.

### 3.2 Same type: an anisotropic no-split theorem

If g=h, write y=y_g and let the four endpoint labels be x,x',z,z', with x+x'=a and z+z'=b. For every good J avoiding g and every two distinct positions among these five labels (including y), B_J(v,w)=c by (1). In particular all five labels are nonzero, regardless of possible repeated values. There are 21 such J. Necessarily

    B_J(y,a)=B_J(y,b)=2c, B_J(a,b)=4c.                       (3)

**Reject g as a common split type for i,j whenever there exist two such triples J,J' for which Delta=B_J-B_J' is nondegenerate and Delta(y,y), Delta(a,a), Delta(b,b) are all nonzero.**

Proof: Delta vanishes on all distinct-position pairs among the five labels, so y,a,b are mutually orthogonal under Delta. Their three nonzero self-values imply independence and a nondegenerate three-dimensional span W. Its one-dimensional orthogonal complement is spanned by t with Delta(t,t) nonzero. Since x is orthogonal to y and b, and z to y and a, there are alpha,beta,gamma,delta in F_p such that

    x=alpha*a+beta*t,  x'=(1-alpha)*a-beta*t,
    z=gamma*b+delta*t, z'=(1-gamma)*b-delta*t.

The equation Delta(x,z)=0 gives beta*delta*Delta(t,t)=0. If beta=0, Delta(x,x')=alpha(1-alpha)Delta(a,a)=0 gives alpha=0 or 1, so x or x' is zero. If delta=0, the same argument gives a zero z or z'. Both contradict the nonzero-position conclusion. This is a genuine new anisotropic rank obstruction: even abstract forms satisfying all three equalities (3) can fail it (see self-test). The fixture is not asserted to be an actual compressed Davenport candidate.

### 3.3 Additional structural consequence for repeated fibers

If the five labels of a same-type pair pair are affinely independent in V, then all 21 forms B_J are identical and nondegenerate. To prove this, the five vectors span V and their one-dimensional space of ordinary linear relations has a nonzero coefficient vector lambda with S=sum lambda !=0, by augmented affine independence. Pairing its relation with each v_l yields

    lambda_l (B_J(v_l,v_l)-c) = -c S.

As c and S are nonzero, every lambda_l is nonzero, all diagonal values are independent of J and differ from c. The Gram matrices therefore agree for every J; since the vectors span V, the forms agree. The Gram matrix is an invertible diagonal matrix plus the rank-one matrix c 11^T; it has rank at least four, and at most four because the ambient dimension is four. Thus every B_J is nondegenerate. Contrapositively, a single singular form or any two distinct forms force affine dependence of the five labels. If their ordinary span is four, their augmented span has rank exactly four, so all five labels lie in a common affine hyperplane avoiding zero (the fifth-coordinate linear functional on that span). This is a further restriction on endpoint searches, not an assertion that all fibers of M have a common hyperplane.

## 4. Consequence for p=5 and exact implementation

For p=5 there are P=13 pairs and only twelve binary types. Every full uncompression therefore uses some repeated split type. For each compressed candidate, compute the unary type domains from the Director's necessary 21 equations. For every pair of abstract pair positions, compute the 28 forms B_J and delete incompatible ordered type choices using (2), (3), and the anisotropic test. A compatible global type assignment is necessary for realization; a finite constraint-satisfaction search that finds none proves this candidate cannot be uncompressed. This simultaneously tests all 78 abstract pair pairs when p=5 and captures inconsistencies that are invisible if each pair is assigned independently. If every repeated-type choice is disallowed, pigeonhole already suffices without the full CSP. If the test passes, further endpoint constraints and actual subset-sum exclusion are still needed; no sufficiency is claimed.

[Python implementation](../sims/davenport_joint_split_critic.py), exact blob b7d6d38d8a663b84aea78162a742230afb053a00, uses sparse truncated polynomials, literal modular arithmetic, exact four-by-four elimination, and exhaustive MRV/forward-check search over at most twelve types per pair. Input JSON contains p, pairs (4p-7 four-vectors), singletons (twelve four-vectors in type order 4,...,15). Its output rejects only on proved necessary conditions. It does not enumerate pair-sum or singleton candidates or verify compressed minimality. The compressed cubic and unary tests are integrated as inexpensive prerequisites rather than another C6 census. Run:

    python3 sims/davenport_joint_split_critic.py --self-test
    python3 sims/davenport_joint_split_critic.py candidate.json

Local self-test PASS: all 144 ordered type-pair good-triple counts; eight independent literal group-ring finite-difference comparisons over p=3 and p=5; an abstract anisotropic no-split fixture and an unsatisfiable type-CSP fixture. The random fixtures use seed 4309 solely for diagnostic arithmetic, not an exhaustive research search. No p=5 compressed candidate population was available in this audit, so no p=5 survivor count or rejection count is claimed.

[Lean core](../sims/DavenportSplitCriticCore.lean), exact blob cb4efd97da68029a7fbbe7e1ff1e335e979f1dd8, compiled locally using Lean 4.36.0-rc2 with Std only. Six named reports PASS using only propext, Classical.choice, Quot.sound or subsets: dual_words_literal, good_triples_unique, good_triple_counts, cancel_expanded_pairs, complement_obstruction, common_gram_diagonal. The finite masks and counts use kernel decide, not native_decide or a native bv_decide axiom. The Fourier/group-algebra bridge, four-dimensional orthogonal decomposition and complete CSP correctness are the written analytic arguments; this is not end-to-end Lean formalization.

## 5. Status and next decision

The one-pair proof is mathematically accepted by this independent Critic audit. The joint theorem and implementation are new author-level companion work: independent review remains necessary; no external novelty claim, no change to the original count. Existing C6^4=21 verification is unaffected. D(C10^4)=37 remains unresolved. The immediate useful next step for A68 is to apply the joint filter to actual p=5 cubic survivors, and for A17/A31 to use the same-type rank consequence or the full k-pair identity in the structural lane. Avoid duplicating the established C6 census or treating a passing necessary assignment as a solution.
