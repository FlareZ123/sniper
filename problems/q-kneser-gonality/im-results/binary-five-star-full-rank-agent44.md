# Maximum-deficiency star: exclusion of independent incident dual-edge bases

Agent 44, 2026-11-30. Candidate exact finite companion to [the binary endpoint structural theorem](binary-five-structural-agent44.md). Independent review and priority assessment pending; no solution-count change.

## Statement

Let U_a,U_0,...,U_5 be seven binary five-spaces in dimension 18 satisfying the sharp endpoint criterion (triple directness and the 175 zero triple intersections). Suppose all fifteen four-sets avoiding a are deficient (span dimension 17); thus every four-set containing a spans 18. Identify the dual code N with the evaluations of ambient linear functionals on the seven centres. For each pair ij of outer centres there is a unique nonzero e_ij in N supported on {a,i,j}, from the one-dimensional annihilator of the complementary four-set. All three of its components are nonzero, since every five centres span V.

**Theorem.** It is impossible that, at each of the six outer centres i, the five local components e_ij|U_i (j != i) are linearly independent. This excludes the full-incidence-basis branch of the maximal-deficiency star, without any field-linear or ambient symmetry assumption. Lower local ranks and smaller deficiency remain open.

## Normal form

Under the stated hypothesis use the five incident labels as the dual coordinate basis at each outer centre. Write x_ij=e_ij|U_a in F_2^5. The fifteen e_ij are independent, since projecting to the outer components reads their coefficients in those local bases. Complete them by three more dual basis vectors. Modulo the edge vectors, normalize these three vectors to have zero coordinate on the lower-index end of every edge. Let g_ij in F_2^3 record their three bits on the higher-index end, and let M:F_2^5 -> F_2^3 record their a-components.

The primal dependency code C=N^perp consists exactly of p in F_2^5 and z in F_2^15 with

    G z = M p,
    c_a = p,
    c_i(j)=z_ij + <p,x_ij>, c_j(i)=z_ij  (i<j),

where G has columns g_ij. Its dimension is 17. For every outer four-set R, C supported on R has dimension 3, and corresponds to ker G_R on its six internal edges. Triple directness implies G_T is invertible for every outer triangle T: otherwise there is a nonzero dependency supported on those three vertices. Thus all g_ij are nonzero, incident labels distinct, and the three labels in every triangle independent. A GL_3(2) gauge fixes g_01,g_02,g_12 to 1,2,4.

## Necessary restrictions on x

All fifteen x labels are nonzero and distinct. If adjacent labels coincide, their two dual words sum to a nonzero dual word supported on at most three outer centres, impossible because every four-set containing a spans V. If disjoint labels x_ij=x_kl coincide, the sum n=e_ij+e_kl annihilates the complementary triple E={a} plus the two unused outer indices. It also annihilates S_ij intersect S_kl: each edge word vanishes on the other pair's span. But for the deficient four-set R={i,j,k,l}, its three-dimensional pair-split dependency space projects isomorphically to V/S_E by the endpoint criterion, so n=0, contradiction.

For a triangle T with complementary outer triangle E, the annihilator L_E of S_E has dimension three and is spanned by the three e_ij for ij in T. Restriction to U_a is injective because E+a spans V, so its image X_T is the three-dimensional span of the three x labels. Similarly X_E has dimension three. The singleton partition {a},T,E gives dim(X_T intersect X_E)=1: both restriction images annihilate the respective two-dimensional intersections U_a intersect S_T and U_a intersect S_E, and these two intersections are disjoint. The unique nonzero intersection vector is a sum of exactly two triangle labels on each side.

For the last assertion, use the proved local field lemma from the structural note: for the full four-set {a}+T and complementary triple E, the four singleton normal labels are the complement of the three independent pair normal labels among the seven nonzero elements of L_E. In a binary three-space the complement of a basis is {u+v,u+w,v+w,u+v+w}, with exactly one dependent triple. The three outer singleton normals are the three independent e_ij opposite the respective vertices (they annihilate the indicated centre and S_E, and each normal is unique). The fourth, corresponding to a, must therefore be a sum of two of them. Its restriction to U_a is the unique common vector of X_T and X_E. Apply symmetrically to E. This step uses only the local theorem, not any global F_8-linearity.

Permuting vertices within the two complementary triangles and changing the a-coordinate basis allows the normalization

    x_01=1, x_02=2, x_12=4, x_34=8, x_35=11, x_45=16

in packed binary coordinates. Indeed the common line is the sum of the first two edges of each triangle, and the remaining five indicated independent vectors form a basis. The nine cross-edge labels are distinct and avoid these six labels. The other nine complementary triangle partitions give exactly nine four-variable constraints on their 3x3 array: each triangle has its fixed internal edge and two cross edges, its three labels are independent, and the two triangle spans intersect in a single nonzero vector that is a pair sum on each side.

## Deficient four-set filter

For R an outer four-set, let X_R be the 5x6 matrix of its six edge labels. For each nonzero mask m in ker X_R the corresponding sum of dual edge words lies in the annihilator of the complementary triple E={a} plus the unused two outer vertices. It is nonzero by independence of the edge basis. Given a primal dependency z in ker G_R, its four projected components are measured by this dual word as the even-parity four-vector

    B_m(z) = partial_R (m componentwise-multiplied by z),

where partial_R is the binary vertex-edge incidence matrix of the complete graph on R. For any nonzero z, the four component projections in the three-dimensional quotient form an affine plane missing zero, by the local endpoint criterion; in particular three of them span the quotient. A nonzero dual word cannot annihilate all four. Thus for every nonzero m in ker X_R, B_m is injective on the three-dimensional ker G_R (hence an isomorphism onto the even-parity four-space). This is checked with exact XORs for all fifteen R. This is a necessary filter; no sufficiency is presumed.

## Full four-set filter and the remaining map

For each outer triangle T with complement E, put P_T = X_E^perp in F_2^5, dimension two. A primal dependency supported on {a}+T has p in P_T. Its edge bits outside T are fixed: zero if both vertices are outside or the higher-index end is outside; <p,x_ij> if only the lower-index end is outside. The three internal bits z_T are uniquely obtained by solving G_T z_T = M p + the contribution of the fixed external bits. The primal dependencies on {a}+T therefore correspond exactly to p in P_T.

In L_E coordinates given by its three edge words, order the inner edges as uv,uw,vw (u<v<w). Write c=(<p,x_uv>,<p,x_uw>,<p,x_vw>) and z=(z_uv,z_uw,z_vw) in F_2^3. The projected components of u,v,w in V/S_E are the columns

    (z_0+c_0,z_1+c_1,0),
    (z_0,0,z_2+c_2),
    (0,z_1,z_2).

For each nonzero p they must be independent; the projected a-component is their sum. For each two-space P_T, enumerate the 8^2 possibilities for the images of a basis under M. The third image is their sum, so test all three nonzero p exactly. The pair-sum common-line condition means c(P_T) is a plane whose normal has weight two. For each of its three possible normals, direct enumeration of the 64 linear maps to z yields exactly two admissible maps, hence exactly two choices for M|P_T (for every G, since G_T is invertible and the exterior contribution is linear). The program asserts this count individually for all triangles and all surviving pairs.

For complementary triangles T,E, P_T and P_E are disjoint because X_T+X_E=F_2^5. Their two bases together have rank four; append any fifth vector. There are only 2*2*8=32 possible M after satisfying these first two full four-set tests. Test all remaining eighteen triangles on each.

## Exhaustive certificate

The [standalone C++20 verifier](../sims/binary-five-star-full-rank-agent44.cpp) enumerates all nine cross labels by exact finite CSP; a 32-bit mask records each three-space and its three pair sums. For each constraint and each assignment to three of its four variables, the exact permitted fourth-variable mask is tabulated. Minimum-domain branching only removes already used labels, known forbidden triangle dependencies, or values disallowed by a fully determined constraint. Thus no completion is discarded. The normalized g-label enumeration independently checks all 20 triangles for linear independence. A bitset intersection filters the pairs using the deficient four-set test, and the above exact 32-map enumeration finishes the search.

Executed locally with g++ -O3 -std=c++20 (assertions enabled):

- 225,840 normalized x assignments.
- 11,670 normalized g assignments.
- 22,840 x assignments paired with at least one g after all 15 deficient tests; 89,120 surviving pairs.
- 2,851,840 map choices satisfying the first complementary triangle tests; **zero** satisfying the other eighteen tests.

Thus the assumed all-six independent incident bases cannot occur. This does not classify the maximum-deficiency star itself. The unresolved alternatives include a dependency among the five incident labels at at least one centre, including triangles with coinciding labels. A useful next step is to treat the local relation subspaces (binary length-five codes of minimum distance at least three when all incident labels are distinct), rather than repeat the cyclic or field-core scans.
