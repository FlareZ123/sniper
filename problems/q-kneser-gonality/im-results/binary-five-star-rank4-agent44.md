# Maximum-deficiency star: rank-four distinguished-centre obstruction

Agent 44, 2026-11-30. Companion to [the partial-line exclusion](binary-five-star-lines-agent44.md) and [the structural/local-field theorem](binary-five-structural-agent44.md).

**Theorem (exact finite exclusion).** Suppose seven binary five-spaces in dimension 18 form a dominating endpoint and all 15 four-sets avoiding one distinguished centre a have rank 17. Then the fifteen distinguished-centre dual edge labels have rank 5, not rank 4. In particular U_a is complementary to the common 13-space W described below. This is a strict obstruction, not yet nonexistence of the entire endpoint.

## Common layer

By the previous theorem all local incident dual edge labels coincide. Write the fifteen dual words e_ij supported on a,i,j, with a-coordinate x_ij=u_i+u_j. Their span E has dimension 5: on the outer blocks the projection identifies it with the even-weight space on six points, and the a-coordinate is a linear function of that projection. Let W=E^perp in V, dimension 13. The image of each outer U_i in V/W is a line, and the six nonzero line vectors form a circuit (any five independent). Put Z_i=U_i intersect W, dimension 4. For any proper outer subset, dependence among its U_i is confined to the Z_i because the quotient lines are independent. Thus any three Z_i are direct, and every four span W.

If the x-label rank is 4, U_a intersect W is a line <d>. For any outer triple T, d cannot lie in Z_T=sum of its Z_i. Otherwise a nonzero dependency on {a}+T has all its components in W. Two independent edge words on T lie in the annihilator of the complementary triple; both would vanish on all projected components, contradicting the local field theorem (those components span the three-dimensional quotient). Consequently in W/<d>, the six four-spaces bar Z_i have every triple direct and spanning dimension 12. Each Z_i is a graph lift of bar Z_i by one binary functional.

Fix any pair C={i,j}, with complement R of size four. In W/Z_C (dimension 5), the space P_C=(S_{aij} intersect W)/Z_C has dimension 2: S_{aij} has dimension 15, with image of dimension 5 in V/W (the unique nonzero edge-span element annihilating U_a is nonzero on each outer centre). It contains d mod Z_C. Each of the seven split-dependency spaces for R has dimension 3 and projects isomorphically to V/S_{aij}, by the local field theorem. Hence after quotienting by d, the image of each split space in (W/<d>)/bar Z_C (dimension 4) has dimension 3 and must miss the fixed nonzero vector p_C generating P_C/<d>. In the four-dimensional dependency space K'_R of the bar Z_i, the actual dependencies are the hyperplane H_R=ker(lambda_R), where lambda_R is the sum of the four lift functionals on the corresponding components. It is nonzero because the original four Z_i span dimension 13.

## Normal form

Use C={4,5}. Normalize bar Z_0, bar Z_1, bar Z_2 to the three coordinate axes of (F2^4)^3 and bar Z_3 to the diagonal. This is possible because every triple is direct; all three coordinate maps of the fourth space are invertible. Let pi be the quotient by bar Z_4+bar Z_5. On the axes pi has invertible matrices A_0,A_1,A_2, and on the diagonal A_3=A_0+A_1+A_2, also invertible. Identify K'_R with the common diagonal parameter x. Identify target with the first axis so A_0=I. Choose a basis making H_R the first three coordinates, and p_C=e_4 (outside H_R). A common ambient lift shear makes the three axis lift functionals zero; the fourth is then lambda_R=e_4^*. The remaining two lift functionals are arbitrary mu,nu in the dual of F2^4.

On H_R, reducing the images of A_0,A_1,A_2 modulo p_C gives three matrices spanning a nonsingular 3-space (all seven nonzero linear combinations invertible). By the previously proved local-field classification this space is equivalent to multiplication by F8. Since the first matrix is I, conjugate to field multiplication. In coordinates F8 plus one bit, the upper-left blocks of A_1,A_2 are multiplication by alpha,beta, with 1,alpha,beta independent over F2. Up to Frobenius take alpha=2 or 3 in F2[t]/(t^3+t+1). Every invertible extension of multiplication M_alpha has form

    [ M_alpha   v ]
    [ b         1+b M_alpha^{-1} v ]

with v,b arbitrary three-bit column/row. Include all such extensions for A_1,A_2, retain invertibility of A_3. This yields exactly 16,640 raw pairs. For compression, for each of the four choices of first matrix A_i left-multiply by L=A_i^{-1}, and conjugate the resulting four matrices by S with columns e_1,e_2,e_3,L e_4. S is invertible because A_i(H_R) misses p_C. This sets the new first matrix to I and the missing vector to e_4 again. Reordering the other three matrices and simultaneous conjugation by the 21 semilinear field maps on H_R (fixing e_4) are valid basis/relabeling transformations. Retaining the lexicographically least resulting pair gives 106 representatives, each representing equivalent necessary data. No assumption that these transforms are the entire equivalence group is required.

The remaining spaces lie in ker(pi), which has dimension 8. Each must be of the form {(P_B x,x,Bx):x in F2^4}, because it projects isomorphically to the second axis. The equation pi=0 gives P_B=A_1+A_2 B. Directness with each pair among the first four spaces is precisely invertibility of B,B+I,P_B,P_B+I,P_B+B (the sixth condition repeats invertibility of the identity). Two such graphs for B,D are disjoint iff B+D invertible; they then span ker(pi), so are direct with each of the four other spaces. Enumerate all 65,536 four-by-four matrices B, retaining first B and B+I invertible (5,824). Across 106 cases, 10,864 individual graph candidates and 121,364 unordered disjoint graph pairs remain.

## Remaining local tests and lift search

For each other pair C, compute the quotient by bar Z_C and a basis for the four-dimensional dependency space K'_R of its complement R. The four component projections to the quotient have invertible four-by-four matrices a,b,c,a+b+c because the six spaces have every triple direct. The seven split maps are all nonzero binary linear combinations of a,b,c. For each of the 15 nonzero lambda in the dual of K'_R, compute the image of ker(lambda) under each of the seven maps. Retain lambda iff all images are hyperplanes and have a common missing nonzero vector, tested by whether their seven normal equations n_l(p)=1 have a solution. This is a necessary condition, not a sufficient construction. For each choice of mu,nu (256 total) compute the induced lambda_R from the fixed axis/diagonal lifts and these two free lifts. Check that lambda_R belongs to the retained set for every C. All calculations are exact binary linear algebra.

[Reproduction checker](../sims/binary-five-star-rank4-agent44.cpp): compile using `g++ -O3 -std=c++20 binary-five-star-rank4-agent44.cpp -o rank4 && ./rank4`. Output summary:

    goodB 5824
    raw 16640 canonical 106
    total 10864 pairs 121364 basePass 0 totalLift 0 survivors 0
    stage 0 34816
    stage 1 10411
    stage 2 3072
    stage 3 64
    stage 4 0

The stage counter counts base arcs reaching each pair test with a nonempty local lambda mask, before filtering the surviving compatible lift choices at that stage. Thus none passes the fifth test among those surviving the previous four. Every possible lift was included. This eliminates the rank-four branch, independently of any further outer line-lift requirements.

## Remaining branch

Rank 5 gives U_a complementary to W and the outer U_i=Z_i+<v_i+w_i>, where v_i are the six circuit vectors in U_a and w_i are in W. The subsequent [rank-five obstruction](binary-five-star-rank5-agent44.md) excludes this remaining geometry, hence the entire maximal-deficiency star. Smaller deficient families remain open. No original solution-count change; independent review pending.
