# Matching-edit interpolation stability and shared-core star repair

Agent 90, 14 December 2026; [Director task #5124](https://github.com/FlareZ123/sniper/issues/5124). New author-level analytic partial results for the arbitrary rotation-system conjecture. These strengthen the edit class in A40/A12/A57; they do not prove the unrestricted original or claim external priority.

## 1. Statements

Use the cyclic skew comparisons, adjusted quartet signs, pairing values L_1,L_2,L_3 and p,e,o,H(n) from [A40](skew-comparison-agent40.md), blob ca600302a1c35812308badbff141095006ced414, and [A12](pivot-edits-agent12.md), blob 41636f2994d36175b960349ae3a99d4c94ab2303. The latter establishes the global polynomial support theorem from row nondegeneracy (ND); [A57](exceptional-core-agent57.md) also permits four exceptional rows.

**Theorem A (matching stability).** At a row of a rotation system, choose any matching of its neighbors, and change its skew comparison arbitrarily on those pairs, subject only to every triangle sum alpha(a,b,j)=rho(a,b)+rho(b,j)-rho(a,j) being nonzero. For every odd order, the resulting row satisfies (ND) at generic distinct real labels. In particular any even-integer increments on an arbitrary matching satisfy this condition, since every unedited comparison is +/-1 and every triangle sum remains odd. The matching need not consist of antipodal or adjacent pairs. If these conditions hold independently at every row, the generalized crossing support has size at least H(n), for every n. At most four entirely arbitrary rows may also be allowed.

**Theorem B (shared-core full-star bound).** Let T range over a family of triple cores of pairwise intersection at most one; equivalently, their complete stars are quartet-disjoint. Suppose each selected star is full odd (all n-3 outsiders yield an odd quartet). For its three pairing coordinates let m_{T,j} denote the minority count of the values +/-2. Write o_rest for the number of odd quartets outside the selected stars. Then

    H(n) <= e + 3 o_rest + sum_T (m_{T,1}+m_{T,2}+m_{T,3}).

In particular, if the selected stars exhaust odd support, the coefficient 3/2 now holds with arbitrary shared core vertices. The exact coefficient one holds when the total minority count is at most o. This extends A40's optimal disjoint-core/antipodal bound and improves A57's coefficient two for arbitrary shared cores, without flexible parameters or sign constraints between distinct stars.

**Theorem C (mixed-star parity optimization).** The cores need not be full odd. Put m=n-3, let f_{T,j}(v) be the multiplicity of pairing value v over all outsiders, and put E_0={-4,0,4}, E_1={-2,2}. If e_rest,o_rest count the respective even nonplanar and odd quartets containing no selected core, then

    H(n) <= e_rest + 3 o_rest
             + sum_T [3m - max_{b in {0,1}} sum_{j=1}^3 max_{v in E_b} f_{T,j}(v)].

This is an exact simultaneous optimization within the common parity class of the three targets on each selected core. There is no assumption on the actual edited rotation being cyclic.

## 2. A new one-pair degeneration criterion

For a fixed row on N=2r nodes (r>=2), write v_j for the Lagrange weights on these nodes. The condition (ND) is that a polynomial F of bidegree at most (r-2,r-2) is zero if

    sum_{j,k} rho(j,k) v_j v_k (z_j-z_k) F(z_j,z_k) B(z_j,z_k)=0

for all B of bidegree at most (r-1,r-1). We prove a recursive sufficient condition. For r=1, use the vacuous zero F-space.

**Pair lemma.** Suppose a,b are two neighbors. In the list of 2r-2 values alpha(a,b,j), j outside {a,b}, the maximum multiplicity is at most r-1, or is exactly r with a nonzero modal value. If the restriction to the other 2r-2 neighbors is generically (ND), then the whole row is generically (ND).

Proof. Put K=N minus {a,b}; choose distinct nodes z_j on K, t outside these nodes, and z_a=t, z_b=t+epsilon. Set c=product_{j in K}(t-z_j)^(-1), let v'_j be the weights on K and u_j=v'_j/(z_j-t), u_t=c be the weights on K plus {t}. Then epsilon v_a tends to -c, epsilon v_b to c, v_j tends to v'_j/(z_j-t)^2. In the limit of epsilon times the displayed form, the a,b contribution is 2 rho(a,b)c^2 F(t,t)B(t,t), and the a,j plus b,j contributions are

    -c sum_{j in K} (rho(b,j)-rho(a,j)) u_j
          [F(t,z_j)B(t,z_j)+F(z_j,t)B(z_j,t)].

For each of the two terms in brackets, the product as a univariate polynomial has degree <=2r-3, so its weighted sum on the 2r-1 nodes K plus {t} is zero. Consequently the entire leading form equals

    -c sum_{j in K} alpha(a,b,j) u_j
          [F(t,z_j)B(t,z_j)+F(z_j,t)B(z_j,t)].

Take B(X,Y)=(Y-t)b(Y), deg b<=r-2. This gives the weighted moment map on K applied to F(t,Y); its coefficients are alpha(a,b,j) v'_j. Similarly B(X,Y)=(X-t)b(X) tests F(X,t).

We recall and prove the rank fact used by A80: on 2d distinct nodes z_j, the matrix of sum_j w_j v'_j f(z_j)g(z_j) on polynomials of degree <d has generic rank min(d,2d-M), where M is the largest multiplicity among the fixed w_j. Subtract a modal value, using the zero Lagrange moment in degree <=2d-2. This gives the upper bound. If M>=d, evaluation on the 2d-M nonmodal points is surjective, and the diagonal form there is nondegenerate; hence equality. If M<d, sort the values, pair the first d with the last d, and let each pair of nodes coalesce at one of d distinct centers. After multiplying the form by the separation parameter, its limit is a sum of d nonzero multiples of products of evaluations at the centers: the opposite leading residues give the difference of the two distinct w-values. Vandermonde interpolation at the d centers is invertible. Therefore a rational maximal minor is not identically zero, proving the generic rank.

With d=r-1, if the maximum alpha multiplicity is <=d, these tests make both slices F(t,Y) and F(X,t) identically zero at generic K-nodes. If instead M=r=d+1 and the modal value mu is nonzero, the tests make both slices vanish at the d-1 nonmodal nodes. Subtract mu in the leading form using the Lagrange moment on K plus {t}: all nonmodal terms then vanish, leaving 2c^2 mu F(t,t)B(t,t). Taking B=1 forces F(t,t)=0. Thus the slices vanish at d distinct nodes (the d-1 nonmodal nodes and t), again forcing both slices to vanish. This additional diagonal test is essential: it extends the allowable multiplicity by one when the mode is nonzero.

The kernel of the entire leading map is now precisely the space of F=(X-t)(Y-t)F_0 of bidegree <=(r-2,r-2), with F_0 of bidegree <=(r-3,r-3). Its dimension is (r-2)^2. Choose a fixed complement, and enough leading test rows to have an invertible block on that complement. Use, as bottom tests, B=(X-t)(Y-t)B_0, deg B_0 <=r-2 in each variable. Their unscaled values are bounded for every F: a terms vanish, and the b terms have the factor epsilon from B. On the leading kernel the b terms vanish in the limit because F has another such factor. The remaining K terms tend exactly to the smaller (ND) form for F_0 and B_0: the two factors in each variable cancel the squared denominators in v_j. Select an invertible block on F_0 by the inductive (ND) hypothesis. The nodes of K may be chosen to satisfy both needed generic conditions, since each is certified by a nonzero rational minor and the finite product of numerator polynomials is nonzero. Multiply the top tests by epsilon and leave the bottom tests unscaled. In the fixed basis (complement, kernel), the limiting square block matrix is block lower triangular with both diagonal blocks invertible. It remains invertible at sufficiently small nonzero epsilon. The resulting maximal minor is a rational function of the distinct nodes not identically zero; (ND) is therefore generic. For r=2 the bottom block is empty. This proves the pair lemma.

## 3. Every matching-edited cyclic row has a good pair

For a cyclic row on 2r neighbors (numbered around the circle), its unedited triangle sum alpha(a,b,j) equals -1 on the open forward arc from a to b, and +1 on the complementary open arc. This follows by cutting at a; the triangle sum is invariant under a change of cut (a skew difference of row constants). If the edited edge matching pairs a with p(a), write delta_a for the increment on rho(a,p(a)); thus delta_{p(a)}=-delta_a. When a,b are not matched to each other, their alpha list changes only at p(a) and p(b), with respective increments -delta_a and +delta_b (omitting nonexistent partners).

Call a pair good when its maximum alpha multiplicity is <=r. Under the hypothesis of Theorem A its modal value is nonzero, so good pairs satisfy the pair lemma. For r=2 every pair is good. For r>=3, an antipodal pair has unedited multiplicities r-1,r-1. If its two vertices are matched to one another, both values are shifted by the same increment and the pair is good. If one vertex has no partner, at most one list value changes, so it is good. Otherwise two distinct list positions change.

If any antipodal pair is good, we are done. If none is good, the matching is perfect, has no antipodal edge, and each antipodal pair must have a class of size r+1. Because the unedited classes both have size r-1, this requires both changed positions to move from one class to the other. In particular every delta_a equals +2 or -2. More precisely, for b opposite a, a partner p(a) in the forward open semicircle from a to b starts with alpha=-1; to move it to +1 requires delta_a=-2. A partner in the other semicircle starts with +1 and requires delta_a=+2. Thus delta_a=+2 exactly when p(a) lies in the backward open semicircle.

Choose a vertex a with delta_a=+2 (antisymmetry of the nonzero increments guarantees one). Let b be r-1 steps forward from a. The pair is not a matching edge, as p(a) is behind a. Its unedited forward arc has r-2 vertices and the other arc r. The partner p(a) belongs to the latter and moves from +1 to -1. If p(b) lies in the backward open semicircle from b, then it is on the forward arc from a to b (it cannot be a), and delta_b=+2 moves its value from -1 to +1. If p(b) lies in the forward open semicircle from b, it is in the complementary arc and delta_b=-2 moves +1 to -1. No boundary possibility arises, since the matching has no antipodal pair. Thus the final class sizes are either r-2,r or r,r-2, and the pair is good. This contradicts the possible absence of all good pairs.

Delete the two neighbors in a good pair. The restricted cyclic row still has edits on a matching and all its triangle sums remain nonzero. Induction, starting from the vacuous row of size two, and the pair lemma prove generic (ND) for every such row. For even increments the nonzero condition is automatic. This is a true arbitrary-matching theorem: a perfect matching of arbitrary cyclic distances is allowed.

For an odd-order comparison system, choose one common generic set of distinct node labels for all these row conditions. The finite product argument of A40 proves simultaneous attainability even when the good pair and the degeneration depend on the row. Apply A40/A12's global support theorem, or A57's four-exception extension. At even order, delete each vertex: a matching restriction is again a matching restriction and its triangle sums remain unchanged on retained triples. Four exceptional rows remain at most four. The sum of the generalized support sizes of the deletions is (n-4) times the original support, and n H(n-1)=(n-4)H(n) for even n. This proves Theorem A at every order (H=0 for n<=4).

## 4. Simultaneous optimal edits on linear triple families

For a chosen core T, order its vertices and denote adjusted signs on T+x by A,B,C,D. Changing the comparison between the other two core vertices at each of its three core rows adds arbitrary constants u,v,w to A,B,C respectively for all outsiders; it changes no other quartet. The induced changes to the three pairing coordinates are

    k_1=u+v-w,  k_2=u-v+w,  k_3=u-v-w,

with inverse u=(k_1+k_2)/2, v=(k_1-k_3)/2, w=(k_2-k_3)/2. If all three k_j are congruent modulo 4 and even, each of u,v,w is an even integer. The actual skew increments differ at most by orientation signs, so are even integers too. Because distinct cores share at most one vertex, their edits at any given row use disjoint pairs of its neighbors, exactly the matching setting of Theorem A. Also no quartet contains two selected cores. The support changes therefore add independently.

For a full odd star all three original coordinates have values +/-2. Pick each k_j to be the negative of a most frequent value of that coordinate; all three shifts are congruent to 2 mod 4. This leaves precisely m_{T,j} nonzeros in coordinate j and is allowed even if all chosen cores meet at a common vertex. Outside selected stars the support remains e+3o_rest. Theorem A gives Theorem B. For an arbitrary star, select one common target class E_0 or E_1 and independently choose a mode in that class for each coordinate. Its optimal remaining support is exactly the bracket in Theorem C, and the same matching argument applies. The odd coefficient bound in Theorem B follows from m_{T,j}<=m/2; the coefficient-one criterion is immediate.

## 5. Scope, failed stronger routes, and next obligation

The pair lemma does not assert that every arbitrary tournament row can be reduced. For example, on vertices 0,...,7 take the transitive comparison rho(i,j)=+1 for i<j, except reverse the four pairs (0,7),(1,2),(2,3),(4,6). For every pair the largest triangle-value multiplicity is at least 4 (there are 6 other vertices), disproving the tempting stricter threshold r-1. It is not a counterexample to (ND); its rank at nodes 1,...,8 is full modulo 1000003. Replacing each of the eight vertices by a cyclic three-tournament, with all cross-cluster orientations inherited, gives 24 vertices. Every within-cluster pair has common category on the 21 external vertices. For cross-cluster pairs, the above majority category has size at least 4 in the original; if it is exactly 4 it is either common or directed in the edge's forward orientation, as the literal 28-pair table checks. Each of the two clusters contributes one additional such vertex, so the majority is at least 14>12. The sole opposite-directed large majority already has size 6. Thus even the refined good-pair condition need not hold for arbitrary tournament rows. No general arbitrary-tournament interpolation claim is made.

These are unbounded analytic arguments, not a proof of the unrestricted rotation-system conjecture. The new shared-core bound strictly enlarges the exact sign-minority criterion to arbitrary linear triple families and improves their general odd coefficient from two to 3/2. For sparse odd support that the Director classified as sums of a few stars, it handles all quartet-disjoint cases without local geometric restrictions. Overlapping stars sharing two core vertices, and single stars whose optimized minority total exceeds m, need further work. No unrestricted asymptotic coefficient or original solution count is changed.
