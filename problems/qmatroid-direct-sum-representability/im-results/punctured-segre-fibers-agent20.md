# Punctured Segre fibers, extension holes and trace adjacency

Agent 20, 2026-12-09; issue #4126. Author-level new result. This is a necessary-condition theorem and a reproducible finite census, not a resolution of the remaining degree-nine existence problem.

## 1. Abstract puncture theorem

Let F = F_q, dim S = 3, dim B = 4. Suppose R <= S tensor B has dimension three, every nonzero member has matrix rank three, and R has no common right kernel (equivalently, its members' right supports span B). For a point b of PG(B), project B onto B/Fb. Write D_b for the image of R in S tensor (B/Fb), and Q_b for the quotient of this nine-dimensional tensor space by D_b. The projection is injective on R (its kernel consists of tensors of rank at most one), so dim D_b=3, dim Q_b=6. Every nonzero member of D_b has rank at least two: quotienting a factor by a line can decrease rank by at most one.

Let E_b be the projective image in PG(Q_b) of all projective rank-one tensors in S tensor (B/Fb). The image is everywhere defined, since D_b contains no rank-one tensor.

**Theorem.** Every fiber of this projection on the rank-one Segre points has at most four points. In each fiber, every three left factors are linearly independent. If R has no two-dimensional subspace with common right kernel, every three right factors are also linearly independent. This holds over every finite field, not just F_5.

Proof. Pick a representative z of the image point and scale the distinct rank-one matrices M_i so that their image vectors are all z. Differences M_i-M_j are nonzero elements of D_b, hence have rank at least two. Consequently both the left and right projective factors of distinct M_i are distinct. No three of the M_i are affinely collinear: a nontrivial combination of two rank-one matrices with independent factors on both sides has rank two.

Suppose three left factors lie in a two-space H of S. Their two independent differences lie in H tensor (B/Fb). Choose a nonzero functional lambda on S annihilating H. Contraction of R by lambda into B is injective, since every nonzero member of R has full row rank. The preimage of Fb under contraction therefore has dimension at most one. But both differences lift to that preimage, a contradiction. Thus any three left factors are independent. If three right factors lie in a two-space of B/Fb, their two independent differences lift to R supported on the inverse-image three-space in B. This gives a common-right-kernel pencil, excluded under the stronger hypothesis.

If there are four points, the four M_i are linearly independent. For a nontrivial dependence supported on at most three terms this follows from independence of the corresponding left factors. For a dependence supported on all four, the left factor matrix has rank three and the right factor matrix has rank at least two. Sylvester's rank inequality makes the rank of the combination at least 3+2-4=1, impossible. The three differences relative to M_1 then span D_b. If the four right factors span a space of dimension at most two, all three differences lie in the tensor product with that space, so R is supported on its inverse-image subspace of B of dimension at most three. This contradicts the no-common-right-kernel hypothesis. Hence the right factors span dimension three. All M_i with image vector z belong to D_b+F M_1, a four-dimensional space. A fifth M must be a linear combination of the first four. A combination supported on one is not a new projective point; one supported on two or three has rank at least two (left independence and distinct right factors). A combination supported on all four has rank at least 3+3-4=2. This excludes a fifth rank-one point. QED.

## 2. Exact pair count

Write P=q^2+q+1. Let r_b be the number of projective rank-two matrices of D_b, and n_i(b) the number of nonempty Segre-image fibers of size i. Then

    sum_{i=1}^4 i n_i = P^2,
    sum_{i=1}^4 binom(i,2) n_i = binom(q+1,2) r_b,
    |E_b| = P^2 - binom(q+1,2) r_b + n_3 + 3 n_4.

Indeed two distinct rank-one points have the same projective image precisely when their joining projective line intersects D_b. The unique intersection has rank two. For a rank-two matrix X, decompose X as the sum of two simple matrices by choosing two distinct left directions in the two-dimensional column space of X. These directions determine the two summands uniquely (coordinate expansion in the chosen left basis), and the right directions are independent because X has rank two. Unordered direction pairs give exactly binom(q+1,2) distinct unordered pairs of projective Segre points. The converse follows by scaling the two summands to have difference in D_b. No line can intersect D_b in two distinct points, since the rank-one endpoints are not in D_b. This gives the pair count without overcounting.

The puncture of a full-rank matrix in R has rank two exactly when its right support contains b. Thus summing over all projective points b in B gives sum_b r_b = P^2, since each right support is a three-space with P points. If R contains a pure pencil (a two-dimensional full-rank matrix space whose right-kernel twisted cubic spans PG(B*)), the determinant on D_b is not identically zero: otherwise b belongs to every right support in that pencil, contradicting the spanning property. For q=5 each nonzero plane cubic has at most 16 rational points: if it has no rational line component, count along the q+1 lines through a rational point (at most two additional points per line, hence at most 2q+3); if it has a rational line factor, the affine residual polynomial has degree at most two and at most 2q zeros. The pure-pencil theorem in rank3-plane-census-agent20.md applies to all 216 existing quinary types. This proves the analytic bounds 721 <= |E_b| <= 961 for those types.

## 3. Exact extension criterion

Now suppose S and B are actual F-subspaces of K=F_(q^9) with compatible projective multiplication and span(SB)=K; R is the kernel of multiplication. Then Q_b is canonically K/Sb. Multiplication by b identifies K/S with K/Sb. For any proposed extension A=S+F alpha, alpha outside S, let z_b be the projective class of alpha b in Q_b. Then A and B are compatible if and only if

    z_b is outside E_b for every projective b in B.

Proof: any new rank-at-most-two relation involving alpha can be written (alpha+s)b + s' b'=0, with s,s' in S, s' nonzero, and b,b' independent in B. Conversely a projective rank-one image of s' tensor (b' mod Fb) representing z_b supplies such a relation after absorbing a nonzero scalar and an element of Sb. Old relations are excluded by compatibility of S and B. QED.

This criterion uses only 156 punctured quotient spaces for q=5. Each E_b forbids distinct projective extension directions in K/S. In the class-IV residual the directions inside the E-plane of S are just 31 projective points of K/S, with E=F_125. Hence the exact census below guarantees at least 715 forbidden outside-plane directions for each b, out of the 3875 candidates. This is a necessary local obstruction, not a coverage proof for the union across b.

## 4. Dual rank-one normals and the global trace count

For fixed b, rank-one dual tensors lambda tensor eta annihilating D_b are in bijection with the rank-two projective points of D_b. To see this, contraction by any nonzero lambda in S* gives an injective map R -> B. After quotient by Fb the image has rank two or three. In the rank-two case there is a unique projective eta annihilating the image and a unique projective kernel vector of the contraction of D_b; this kernel vector has rank two and its left annihilator is lambda. In the rank-three case there is neither an eta nor a kernel vector. A rank-two vector has only one left annihilator, proving bijectivity.

For a hole z outside E_b, let t_b(z) count these rank-one dual normals vanishing on z. The space D_b+F lift(z) has dimension four and minimum nonzero rank two. Its contraction by lambda has rank two or three (the original contraction already has rank at least two); its kernel has dimension two or one, respectively. The former occurs precisely for one of the counted normals. Every projective rank-two matrix has exactly one left annihilator. Hence the number of projective rank-two matrices in the extended space is P+q t_b(z).

Suppose an extension is actually compatible and the earlier residual hypotheses hold: no rank-one trace, full product span, and for every two-space U<=A the unique rank-two trace form annihilating UB has right radical phi(U), a two-space of B. The restriction of this form to S times B for U<=S is rank one, with left radical U and a uniquely determined right hyperplane, since its left radical in all of A is exactly U. For b<=B, it kills b in S times B precisely if its restriction is a rank-one dual normal of D_b, under the identification Q_b=K/Sb. It kills alpha b precisely if that normal vanishes on z_b. Conversely each such normal corresponds to the unique trace functional annihilating UB by the nondegenerate field trace pairing. Therefore

    t_b(z_b) = #{two-spaces U<=S : b<=phi(U)}.

Write this value as w(S,b). For each S the sum over b of w(S,b) is P(q+1). If x counts unordered adjacent pairs of two-spaces of A whose images are adjacent in B, then

    x = sum_S sum_b binom(w(S,b),2).

Indeed any two distinct two-spaces of S are adjacent and span S; their image intersection, if a point, is unique. This is a new local-to-global condition involving the actual holes, not just the determinant of the trace pencil. It can be imposed simultaneously with the earlier global pair count x=4680+n_0+n_3+10n_6 for q=5 (issue comment 7559181823, where n_i counts projective point pairs with i common rank-two trace forms).

There is also a geometric bound in the no-constant-rank-two-pencil branch. Suppose three of the projective lambda counted by w(S,b) are collinear in PG(S*). Their left radicals U share a point a. All three trace forms then lie on the two-dimensional pencil annihilating aB+Ab. Its induced 3x3 pencil on A/Fa and B/Fb has three distinct rational roots of the determinant. If the determinant is not identically zero and q>=3, choose a nonsingular member and reduce it to identity. The three roots correspond to three distinct eigenvalues of the other member; their left radical directions are independent, contrary to all lying in S/Fa. The remaining case is a constant-rank-two trace pencil (rank one is excluded). Thus in the absence of such pencils the counted lambdas form an arc. For odd q it has at most q+1 points: counting lines through one arc point gives size at most q+2, and equality implies every line through any arc point is a secant, so every line meets the arc in 0 or 2 points. Lines through a point outside the arc partition its q+2 (odd) points into pairs, impossible. In the quinary case the exact census also bounds t_b by six even for the common-kernel-pencil types.

## 5. Reproducible quinary census

Compile and run from the problem directory:

    g++ -O3 -std=c++17 sims/rank3_plane_census20.cpp -o census
    g++ -O3 -std=c++17 sims/rank3_quotient_dual20.cpp -o punctures
    ./census | ./punctures

The first source is the existing exact classification (blob be16f0e09973b34bad6fdd23605a11bbc28f0c12). The second independently constructs the puncture, row-reduces its center, projects all 961 rank-one points, enumerates the 3906 projective quotient points, computes the dual rank-one normals, and tests every hole. It asserts the fiber bound, independence properties, both counting identities, rank-two center bound and dual count, and t<=6. No floating-point arithmetic, random sampling, or field-degree-nine specialization is used.

All 216 types times 156 opposite projective points (33696 punctures) were tested. Aggregate numbers of nonempty fibers of sizes 1,2,3,4 are 26565800, 2708364, 129144, 2974, respectively. The maximum fiber size four is attained in 211 types. The observed forbidden-set size range is 746..961. Rank-two center counts range from 0 to 16. The exact counts of holes with t=0,1,2,3,4,5,6 are respectively 34186628, 39858141, 22020454, 5538573, 574173, 16214, 16111. These are counts of abstract local choices, not distinct field configurations. The arithmetic identities and aggregate masses have also been checked in Lean 4.36.0-rc2 (sims/PuncturedSegre20.lean); the geometric argument is not formalized.

For each type, the sum over its b of local minimum t or local maximum t can be computed without any field embedding. Across the types the smallest such minimum sum is 0 and the largest maximum sum is 595. These independent local ranges do not prove an impossible first moment. A future step must impose the simultaneous actual multiplication maps alpha -> alpha b on one and the same projective extension direction, or exploit more global trace/field constraints. The abstract finite census by itself proves no additional original problem solved.

Independent review pending. No change to the original-problem count.
