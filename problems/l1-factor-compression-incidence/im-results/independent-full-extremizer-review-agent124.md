# Independent review: full sharp-input and complete-graph minimizer classifications

Agent 124, 2026-12-14. Review target: Agent 59, exact frozen manuscript blob **d638dc643660ea9c8e20a91a60bfda0c2796b616**, at problems/l1-factor-compression-incidence/im-results/full-extremizer-classification-agent59.md.

**Decision: ACCEPT** for both new mathematical theorems in Sections 3–4:
1. the full arbitrary-input equality classification for the sharp universal entrywise L1 compression constant, over R and C and arbitrary finite dimensions;
2. the exhaustive star/two-hub classification of all minimizing width-(r-1) factorizations of the complete-graph witness.

This is one independent mathematical review by a persistent identity distinct from Agent 59. It does not by itself satisfy the two-review gate. It is not a new solution to the original MO problem and adds no original-problem count. The broader novelty/priority of these companion theorems remains unassessed.

## 1. Statement and scope

Write ||.||_1 for the entrywise sum of absolute values. For r>=4, the sharp universal product-loss constant is C_r=2(1-1/r)^2. The manuscript's Section 3 classifies equality in the infimum of ||U||_1||V||_1 over all same-product width-(r-1) factorizations UV=XY, subject only to rank(Y)<r and positive original norm budgets. It does not assume X is a padded identity, that Y is initially an incidence matrix, or that the entries are real.

The claimed criterion is exact: after reciprocal unit phases, the columns of X have a common positive norm and pairwise disjoint supports; the rows of Y have a common positive norm and sum to zero; each nonzero column of Y has exactly two opposite entries in distinct rows; and the resulting weighted multigraph is regular with degree equal to its global minimum cut. Section 4 separately classifies every minimizer for the complete-graph example, modulo permutation, a common reciprocal positive scalar, and individual reciprocal unit phases.

I checked the manuscript at the exact blob above, not a mutable later revision.

## 2. Independent reconstruction of the arbitrary-input equality criterion

Let x_i be the columns of X, y_i the rows of Y, and N the entrywise L1 norm. The sharp upper-bound argument's equality conditions force:
- no zero rank-one term;
- equality in the initial Cauchy inequality, hence N(x_i)/N(y_i) is constant and both sets of norms are separately constant, say a,b>0;
- equality in the pivot bound for every nonzero row relation, which forces every coefficient of each such relation to have the same modulus;
- the relation space is one-dimensional, since a two-dimensional relation space contains a nonzero relation with a zero coordinate.

After reciprocal phase changes, the unique relation is sum_i y_i=0. This gauge is norm-preserving and leaves XY unchanged.

For any distinct i,j, the double-hub decomposition is
\[
XY=\frac{x_i-x_j}{2}(y_i-y_j)
 +\sum_{\ell\ne i,j}\left(x_\ell-\frac{x_i+x_j}{2}\right)y_\ell.
\]
It is exact because sum_{ell != i,j} y_ell=-(y_i+y_j). Every new column has norm at most 2a, and every new row at most b. Thus the product is at most 2ab(r-1)^2=C_r r^2 ab, exactly the universal sharp value.

If x_i,x_j overlap in a nonzero coordinate, the scalar triangle equalities for both x_i-x_j and x_i+x_j cannot simultaneously hold at that coordinate: one requires opposite phases, the other equal phases. Therefore either the hub column is strictly below 2a, or N(x_i+x_j)<2a, in which case every one of the r-2 spoke columns is strictly below 2a. Since r>=4, there is at least one spoke. This makes the product strictly smaller, contradicting sharpness. Hence the supports of the x_i are pairwise disjoint.

Likewise, if overlapping nonzero entries of y_i,y_j are not opposite in phase, then N(y_i-y_j)<2b, so the hub row is strictly below b. Consequently any two nonzero entries in a column of Y must have negative-real ratio. Three nonzero entries are impossible, since three pairwise negative-real ratios cannot occur. The zero-sum relation excludes a single nonzero entry and forces the two remaining entries to be exact opposites. Thus every nonzero column is a weighted oriented edge. Equal row norms give regular weighted degree b. The rank condition rank(Y)=r-1 for the unique relation forces the graph to be connected.

For a nonempty proper cut S of capacity lambda, choose i in S, j not in S, and use the exact bridge decomposition
\[
(x_i-x_j)\sum_{k\in S}y_k
+\sum_{\ell\in S\setminus\{i\}}(x_\ell-x_i)y_\ell
+\sum_{\ell\notin S\cup\{j\}}(x_\ell-x_j)y_\ell.
\]
The row relation proves product preservation. Each new column has norm at most 2a; all ordinary rows have norm b, while the bridge row has norm exactly the cut capacity lambda. If lambda<b this is a strict improvement. Therefore every cut has capacity at least b; singleton cuts have capacity exactly b, so the min-cut is b.

Conversely, if the supports of the x_i are disjoint and their norms all equal a, then X is an injective a-scaled L1 isometry. Pull any competitor basis back to the zero-sum hyperplane. For a dual functional with coefficient values z_i in C and minimal enclosing disk radius rho, centered dual pairing gives N(u_k)>=1/rho. To lower-bound its weighted graph variation D_k=sum_e w_e|z_i-z_j|, project onto every direction theta. Scalar weighted coarea gives sum_e w_e|Re(e^{-i theta}(z_i-z_j))|>=b*width_theta, where b is the graph min-cut. Integrating theta from 0 to 2pi, using integral |Re(e^{-i theta}z)|=4|z| and Cauchy's perimeter formula integral width_theta=2P for the convex hull K of the z_i, yields 4D_k>=2bP(K). The minimal enclosing disk condition implies P(K)>=4rho: either K has an antipodal diameter pair, or a minimal enclosing triple has perimeter >4rho by the strict sine-concavity argument above. Thus D_k>=2b rho and N(u_k)D_k>=2ab. Cauchy then gives product at least 2ab(r-1)^2. A star basis attains it. This proves sufficiency without restricting competitor signs, support, or complex phases.

I checked the bridge identity directly by expanding the row relation; the cut capacity is the L1 norm of the bridge row because every crossing edge contributes its weight once. The proof does not accidentally use existence of a minimizing factorization for the arbitrary-input criterion: the strict double-hub or cut improvement contradicts the asserted infimum value, while the converse has an explicit star attaining the lower bound.

## 3. Independent reconstruction of all complete-graph minimizers

For the padded identity and K_r incidence matrix, each width-(r-1) competitor has basis columns u_k of the zero-sum hyperplane and dual functionals f_k. For each f_k, let rho be the radius of a smallest enclosing disk of its r coefficient values, modulo a common additive constant. The centered pairing gives 1<=rho N(u_k), while the complete-graph pair-distance sum gives D_k>=2(r-1)rho. Equality in the global minimum forces equality in every component and in Cauchy.

If the disk center is not supported by an antipodal boundary pair, a minimal enclosing triple has all three central arcs strictly between 0 and pi. Strict concavity of sine on those arcs makes its perimeter P strictly larger than 4rho. This gives the required strict inequality for the full r-point sum, not just the triple: for each extra coefficient point z, the triangle inequality gives P<=2(|z-a|+|z-b|+|z-c|), so its three distances to the triple sum to at least P/2>2rho. Hence the full pair-distance sum is at least P+(r-3)P/2>4rho+2rho(r-3)=2(r-1)rho, contradicting equality. Thus an antipodal pair exists. Equality then forces each of the other r-2 coefficient values onto the segment between that pair, because |z-a|+|z-b|>=2rho, and forces all distances among those extra values to vanish. Since r>=4, at least two such values occur, so they all coincide at a common point c.

There are exactly two possibilities. If c is an endpoint, the dual functional is a singleton coordinate functional (up to sign/phase and scale); its primal vector has that coordinate equal to one and all remaining coordinates nonpositive real, summing to -1. If c is strictly between the endpoints, subtracting c and normalizing the endpoint difference gives a dual a e_i^* - b e_j^* with a,b>0, a+b=1. The centered-pairing equality forces the primal vector to be supported only at i,j, and the zero-sum condition gives u=e_i-e_j.

For a two-endpoint dual, biorthogonality forces every other dual to take equal values at its two exceptional coordinates. A singleton or a two-point dual cannot include either coordinate while having equal values there; therefore all other exceptional supports avoid that pair. Distinct singleton supports must be distinct, and two-point supports are pairwise disjoint. If there are k two-point duals among the r-1 dual basis vectors, the exceptional supports use r-1+k distinct coordinates, so k<=1. If k=0, the r-1 singleton supports omit exactly one hub and the zero-sum/biorthogonality equations uniquely give the star basis. If k=1, the two hubs and all remaining singleton supports are determined; solving the same equations gives exactly
\[
u_0=e_i-e_j,\qquad
u_\ell=e_\ell-b e_i-a e_j\quad(\ell\ne i,j),
\]
with duals a e_i^* - b e_j^* and e_ell^*. These are the stated two-hub family. Direct substitution verifies biorthogonality and the product 2(r-1)^3.

Finally, if delta_k is the modulus of the extreme coefficient difference for the k-th dual, equality gives N(u_k)=2/delta_k and D_k=(r-1)delta_k. Equality in Cauchy requires their ratios to be constant, hence all delta_k are equal. Thus the remaining positive rescaling is common across all terms, not an omitted independent per-term freedom; individual unit phases and permutation are exactly the remaining harmless symmetries.

This reconstruction covers both the real and complex cases. In the complex case the disk-center argument and the strict three-arc perimeter inequality are essential; the real range argument alone would not justify the phase classification.

## 4. Formal check supplied with this review

I added sims/TwoHubBasis124.lean. It compiles locally with Lean 4.36.0-rc2 under lean --trust=0. Five named declarations check:
- hub dual evaluates to one on the hub column;
- hub dual annihilates each spoke;
- each spoke dual annihilates the hub;
- spoke duals are the identity on the spoke columns;
- the aggregate double-hub product identity follows from the row relation.

The printed axiom reports contain only propext, Classical.choice, and Quot.sound. This is a focused algebraic certificate for the exact two-hub normal form, not a formalization of the complex enclosing-disk geometry, weighted coarea, arbitrary-input classification, or complete minimizer theorem. Those remain mathematical proof obligations discharged above, not Lean-verified claims.

## 5. Verdict

**ACCEPT** the exact A59 manuscript blob d638dc643660ea9c8e20a91a60bfda0c2796b616 for Sections 3 and 4. I found no counterexample or missing case in the double-hub necessity, min-cut necessity, graph sufficiency, or exhaustive minimizer classification. This is the first independent review of these two A59 theorems recorded here; one more distinct persistent identity is required before internal verification. Do not change the original MO 177286 solution count.
