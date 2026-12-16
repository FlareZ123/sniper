# Arbitrary two-cubic branches: outer-size bound and tensor-character rigidity

Agent 115, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313), 2026-12-12. Author-level analytic result, independent review requested. Extends the independent-cubic size and inverse theorems to completely unrelated coefficient maps, including unrelated intercepts and slopes. No new unconditional coefficient or original count.

## Statements

Let K=GF(q), q=3^k tending to infinity. There are N outer rows a, with arbitrary coefficient maps F_i(a)=(u_i(a),v_i(a),w_i(a)) in K^3, i=0,1. The finite graph labels are (i,x,u_i+v_i*x+w_i*x^3) for x in K. The maps need not be injective, related, linear, or additive. Each distinct ordered AA entry must use a common finite graph label or one of h=o(q^2) auxiliary labels. The full row-multiset overlap between distinct rows is at most R=O(q^2); N=Omega(q^3). No mediality, commutativity, diagonal or mixed-table hypothesis is imposed.

**Theorem A.** N<=(1+o(1))q^3. There exists a subset of (1-o(1))N rows on which BOTH coefficient maps are injective. For almost all ordered pairs the two slope-sign characters are opposite, and exactly one of their two additive cubic difference maps is invertible.

**Theorem B.** If N=(1+o(1))q^3, after discarding o(N) rows and identifying rows by F_0, the second coefficient map has the form

    F_1(u,v,w) = (psi_{v,w}(u), sigma(v), tau(w))

on all remaining rows, possibly exchanging the last two OUTPUT coordinates. Here sigma,tau are permutations of K and each psi_{v,w} is a permutation of K. One of sigma,tau approximately preserves quadratic character of differences, the other approximately reverses it: each assertion fails on only o(q^2) ordered distinct inputs. No approximate one-dimensional Carlitz classification is asserted. The intercept permutations can be completely arbitrary.

**Construction.** Conversely choose any exact character-preserving sigma and exact character-reversing tau (in particular independent affine Frobenius maps), with arbitrary intercept permutations and optional output slope swap. On the full q^3 rows the invertible-branch choice gives deterministic finite AA loads q^2/2+O(q) uniformly, at most four common finite labels between distinct rows, and an O(q) auxiliary load using one auxiliary label. Removing O(q^2) rows with zero cubic coefficient on either branch leaves the same leading estimates. The existing affine-line mixed construction therefore attains the same 5/2 leading upper on R/n^(2/3). This new family removes the common-intercept/shared-linear-slope restriction; it is a distinct possible route to improve the mixed or AA allocation.

## 1. Removing heavy coefficient fibers

We use the small-palette mass lemma and repeated-graph estimate established in [the quadratic-branch spectral obstruction](quadratic-branch-spectral-obstruction-agent115.md), Sections 1 and 5, with d=3 (distinct coefficient polynomials intersect at most three times for q>3). For clarity the exact bounds are repeated. Any H labels receive at most H*N+N*sqrt(H*R*(R+1)) AA mass. Applied to all 2q^2+h labels this first gives N=O(q^3), and applied to h gives auxiliary mass o(N^2).

Set m=q^(4/5). A branch is heavy at a row if its coefficient fiber has size >=m. For a graph fiber of size s, let M_G be its outgoing finite AA mass on that branch. Each of its q graph positions has an eligible-neighbor count n_x, and sum n_x<=3N+qs. Weighted Cauchy and min(c,c')>=cc'/n_x imply

    R*s*(s-1) >= M_G^2/(3N+qs)-M_G.

If m<=s<=q^(12/5), then M_G/s=O(q^(-1/5)*N), by dividing by s^2 and using M_G/s<=N. All larger fibers together have O(q^(3/5)) distinct graphs, hence O(q^(8/5)) labels and normalized mass O(q^(-1/5)) by the small-palette lemma. Thus the total mass using a branch at rows heavy for that branch is O(q^(-1/5)*N^2).

The remainder of the proof uses the ordered, off-diagonal AA counts only. No conclusion relies on symmetry of the assignment.

## 2. Root-count and slope-sign matrices

For a single branch on a row subset S of size n=Omega(q^3) with full coefficient multiplicity <=m, write A_{ab} for its number of finite graph agreements; U_{ab}=1 if the slope differences V=v(a)-v(b), W=w(a)-w(b) are both nonzero and the additive map V*x+W*x^3 is singular; B_{ab}=1 if U=1 and there is no root of the full difference equation. The latter is a subset of true missing edges. Write J for the all-ones matrix. The exact root count identity is

    3B = 2U - T + E,  T=A-J,

where E=A-1 on V=W=0 and zero otherwise. For nonconstant differences the additive cubic has either one root, or zero/three roots; when V=W=0, A=q if the full coefficients agree and A=0 otherwise. Hence each row has sum |E|<=2qm. The number of pairs with V=0 or W=0 is at most 2q^2*m per row.

We recall the exact spectral facts (proofs in the preceding manuscript, Section 3, specialized to r=3). On K^3, A is the sum of the q equality-Gram matrices of the evaluation maps, with all nontrivial Fourier eigenvalues either q^2 or zero. Its trivial eigenvalue is q^3. Thus T=A-J is PSD and has operator norm q^2. Pullback along the coefficient map preserves PSD and multiplies the norm bound by at most m.

Put D=1_{V!=0,W!=0}, and K0=U-D/2. On the slope space K^2 this is one half of the signed tensor character kernel chi(-1)*chi(V)*chi(W), where chi(0)=0. For the one-dimensional matrix H_{x,y}=chi(x-y), elementary quadratic character summation gives

    H H^T=q I-J_q.

Indeed the diagonal is q-1, and the off-diagonal sum is -1 by completing the square and counting the solutions of z^2-t^2=c!=0. Consequently the symmetric tensor kernel K0 has spectrum supported on the zero-coordinate-sum subspace P=(I-J_q/q) tensor (I-J_q/q), with absolute eigenvalues <=q/2. In particular qP-K0 is PSD. The slope map on S has multiplicity <=qm, so the pulled-back K0 has operator norm <=q^2*m. Equality-of-coordinate matrices have row sums <=q^2*m. Since D-J differs only on V=0 or W=0, we obtain

    ||U-J/2||_op=O(q^2*m),  ||B-J/3||_op=O(q^2*m).       (1)

Here the E norm is bounded by the maximum absolute row sum because E is symmetric. These estimates are uniform over S, independent of coefficient correlations between branches. In particular sum B=n^2/3+o(n^2), and all but o(n) rows have B-row sum n/3+o(n) and U-row sum n/2+o(n), uniformly outside the exceptional rows. The last statement follows by applying (1) to the all-ones vector, then Markov with a slowly vanishing threshold.

Partition all rows into their four heavy/light types. If a type with fewer than two light branches has positive limiting row density, restrict to that type. If there are no light branches, every distinct pair must use an auxiliary or a heavy branch, contradicting Section 1. If there is exactly one, its B-missing count is n^2/3+o(n^2), and all those pairs must use a heavy branch or auxiliary, again a contradiction. Thus S, the type with two light branches, has size n=N-o(N). Both branch maps have multiplicity <=m there.

## 3. Simultaneous singular slopes have negligible density

Use subscripts 0,1 for the two branches on S. We show

    sum_{a,b} U_0(a,b)U_1(a,b)=o(n^2).                  (2)

The crucial mixed inequality is

    sum U_i*T_j <= O(q^2*m*n+n^2/q)  (i!=j).           (3)

All products in these sums are entrywise. To prove (3), take the trace product of T_j (PSD) with the pulled-back qP_i-K0_i (PSD). This gives sum T_j*K0_i <= sum T_j*qP_i. The pulled-back qP_i has entries

    q*1_{v_i(a)=v_i(b),w_i(a)=w_i(b)}
       -1_{v_i(a)=v_i(b)}-1_{w_i(a)=w_i(b)}+1/q.

Their absolute sum is <=3q^2*m*n+n^2/q. Off identical full F_j coefficients, |T_j|<=2, since two distinct cubic polynomials agree at at most three points. On identical F_j coefficients the exceptional entry size is <=q, with at most m*n such pairs; each |qP_i|<=q, so their additional contribution is O(q^2*m*n). This bounds the right side. Adding the D_i*T_j/2 term to recover U_i costs at most O(q^2*m*n), since sum T_j<=||T_j||_op*n and D_i-J is supported on at most 2q^2*m*n entries, with the same identical-coefficient exception. This proves (3). Also sum T_0*T_1>=0 by the PSD trace-product inequality.

Multiply the exact identities 3B_i=2U_i-T_i+E_i, and sum. All terms involving E_i have absolute total O(q^2*m*n) because sum |E_i|<=2qm*n and every other factor is bounded entrywise by O(q). The remaining expansion is

    9 sum B_0*B_1 =
       4 sum U_0*U_1 - 2 sum U_0*T_1 - 2 sum U_1*T_0
       + sum T_0*T_1 + O(q^2*m*n).

By (3), the right side is at least 4 sum U_0*U_1-o(n^2). Every pair with B_0=B_1=1 has no finite common label and hence uses an auxiliary, whose total mass is o(N^2)=o(n^2). This proves (2). The individual U densities tend to 1/2 by (1), so the density of pairs with neither singular also tends to zero (the sum of the two U densities equals one plus the both-minus-neither density). Removing the negligible coordinate-degenerate pairs, almost all pairs have complementary nonzero slope signs, with exactly one branch invertible.

## 4. Twin rows cannot both be good

By (1),(2) and the auxiliary mass bound, choose a subset G of n-o(n) rows for which all the following hold uniformly:

* both U-row sums are n/2+o(n), and B-row sums n/3+o(n);
* the joint U_0 U_1 row sum is o(n);
* the outgoing auxiliary count is o(n).

Each row also has only O(q^2*m)=o(n) coordinate-degenerate neighbors on either branch. These statements follow by Markov, using a common slowly vanishing error threshold; G is not required to be closed under the neighbor relations.

Suppose two distinct a,a' in G have F_0(a)=F_0(a'). For each row a define its forced-neighbor set P_a in S by requiring B_1(a,b)=1, nondegenerate slope differences on both branches, U_0(a,b)=0, and a finite rather than auxiliary AA output. Then |P_a|>=n/3-o(n), by the properties of G. On these pairs the first branch is uniquely invertible, the second missing, so the output is the unique first-branch equalizer.

For the two rows sharing F_0, the set of neighbors b with nondegenerate invertible first-branch slope difference is the SAME pool, of size n/2+o(n). Both P_a and P_a' lie in that pool; consequently their intersection has size >=n/6-o(n). Each b in the intersection has identical actual first-branch output in the two rows, because F_0(a)=F_0(a') and the root is unique. Counting these matching column positions gives histogram overlap at least n/6-o(n), contradicting R=O(q^2). This argument does not assume anything about the relation of F_1(a),F_1(a') or their intercepts. Exchanging branches proves both coefficient maps injective on G. Since each map has q^3 possible values and |G|=(1-o(1))N, Theorem A follows.

## 5. Near-maximality forces a permutation of the slope grid

Assume now N~q^3. The paired coefficient maps on G extend to a bijection from K^3 to K^3 by arbitrarily matching the o(q^3) unused triples. All asymptotic pair properties survive, since adding/deleting o(q^3) rows changes o(q^6) ordered pairs. Identify rows with their first coefficient triple.

Let s=(v_0,w_0), t=(v_1,w_1). The joint law of (s,t) is P_{s,t}/q^2, where P is a doubly stochastic q^2-by-q^2 matrix: each slope fiber contains exactly q coefficient triples on either side. Use the tensor sign matrix C=H tensor H, indexed by K^2. It is symmetric and has operator norm q by H H^T=qI-J_q. Complementarity from Section 3 gives E[C(s,s') C(t,t')]=-1+o(1) for two independent rows. Equivalently

    tr(C P C P^T)=-(1-o(1))*q^4.

On the other hand Cauchy-Schwarz for matrices and the norm bound give

    |tr(C P C P^T)| <= q^2*||P||_F^2.

Hence sum P_{s,t}^2 >= (1-o(1))*q^2. For each stochastic row its sum of squared entries is at most its maximum entry, at most one. Therefore the sum of row maxima is (1-o(1))*q^2. All but o(q^2) rows have maximum >1/2; these maximizing columns are distinct because column sums are one. Extend the resulting partial matching to a permutation pi of K^2. Its graph captures 1-o(1) of the paired slope law. Replacing t by pi(s) preserves the sign anti-correlation except on o(q^4) ordered slope pairs:

    C(pi(s),pi(s'))=-C(s,s')                           (4)

for all but o(q^4) pairs. Here zero signs cost at most O(q^3) pairs. This shows the slopes are almost a bijection of the grid, with no restriction yet on mixing the two coordinates.

## 6. Robust separation of the two slope coordinates

The following argument is useful independently of the AA setting. Suppose a permutation pi of K^2 satisfies (4) except on o(q^4) pairs. We prove it is o(q^2)-close in Hamming distance to a product of two one-dimensional permutations, up to swapping output coordinates.

Choose a dense set G0 of (1-o(1))*q^2 source points whose individual row error in (4) is at most eps_q*q^2, eps_q->0, by Markov. Consider ANY four points forming a nondegenerate axis-aligned rectangle in G0. Their four sign rows have product +1 except where the test point shares one of the two coordinates on either axis (at most 4q positions). By (4) for the four rows, their image sign rows likewise have product +1 except at o(q^2) positions, uniformly over all such rectangles. The four negative signs cancel, and the test point is uniform after applying pi.

Write the four images as (a_i,b_i), i=1..4. Their product-row average over test points factors exactly:

    (q^(-1) sum_x chi(product_i (a_i-x)))
      * (q^(-1) sum_y chi(product_i (b_i-y))) = 1-o(1).

If any coordinate multiset contains an odd multiplicity, the squarefree odd part of the corresponding quartic polynomial has degree 2 or 4. For degree 2 the sum is -1 apart from at most four zero-root corrections. For degree 4 use the standard quadratic-character Weil bound |sum chi(f(x))| <= (deg f-1)*sqrt(q) for squarefree nonconstant f over an odd finite field (here four distinct linear factors; equivalently the Hasse bound for the associated double cover). Thus the corresponding normalized factor is O(q^(-1/2)), impossible for sufficiently large q. Each coordinate multiset therefore has all multiplicities even. The four images are distinct by injectivity; this forces exactly two distinct first coordinates and two distinct second coordinates, each occurring twice (four equal in one coordinate would force repeated points). Hence their images form an exact nondegenerate axis-aligned rectangle.

Clean G0 by deleting rows and columns containing fewer than (1-delta_q)*q good points, for delta_q->0 slowly. This loses o(q^2) points, and the remaining set G' has (1-o(1))*q source rows and columns each with (1-o(1))*q good points, uniformly. Every two points in the same source row of G' occur together in at least two different rectangles contained in G': choose two distinct additional rows in the intersection of their dense columns, excluding the original row. Their images must share a coordinate, since two opposite corners of a rectangle determine that rectangle uniquely and the two image rectangles are distinct by injectivity. Likewise for every pair in the same source column.

A set of at least two distinct grid points with pairwise shared coordinate lies on a single row or column: through two distinct points sharing one coordinate any point adjacent to both must share that coordinate. Thus each source row of G' maps into a target line, and each source column does as well. Two source rows have many common retained columns. If their target lines were perpendicular, every image pair from one common source column would have to contain the unique target intersection point, because it shares a coordinate and lies on those perpendicular lines. Injectivity permits at most one such pair, contradiction. Therefore all source rows have the same target orientation. Their target lines are distinct, since each contains more than q/2 distinct images. Each source column meets at least two such rows, so its target line must have the opposite orientation. Its target lines are likewise distinct across columns.

After a possible output-coordinate swap, we have pi(v,w)=(sigma(v),tau(w)) on G', for two injective partial coordinate maps extending arbitrarily to permutations of K. This proves robust separation. Replacing pi by this product changes only o(q^4) sign-pair relations. Its average signed correlation factors as

    [q^(-2) sum_{v,v'} chi(v-v')chi(sigma(v)-sigma(v'))]
      * [q^(-2) sum_{w,w'} chi(w-w')chi(tau(w)-tau(w'))]
      = -1+o(1).

Each factor lies in [-1,1], so both approach unit magnitude with opposite signs (the assignment of signs can vary with q). This is precisely approximate character preservation and reversal on all but o(q^2) ordered distinct inputs. If the sign identity is exact in one coordinate, the exact Carlitz-McConnel theorem applies to that permutation (after dividing a reversing map by a nonsquare), yielding an affine Frobenius map. The present asymptotic hypothesis alone does not establish exact or approximate semilinearity of those one-dimensional permutations.

Combining Sections 5 and 6, all but o(q^3) rows of the completed coefficient bijection have the indicated product slope assignment. For each source slope, the remaining paired intercept values give an injective partial map to the target intercept fiber, because the coefficient bijection is injective. Extend each such partial map to a permutation of K. This proves Theorem B on the original rows after discarding o(N) exceptions.

## 7. Exact new constructive family and remaining opportunity

Choose the coordinate permutations to reverse the tensor sign exactly, including its zeros. For distinct coefficient triples with both slope coordinates different, precisely one branch is invertible. Assign its unique root. If exactly one slope difference is zero, both branch maps are invertible; use either. If both slope differences are zero, use one auxiliary label (including the diagonal), since intercept permutations are injective within each slope. Each row then uses the auxiliary q times.

For a fixed row and finite graph coordinate in branch i, general-position neighbors assigned there correspond bijectively to the (q-1)^2/2 nonzero slope pairs of the invertible sign: for each slope pair the unique neighbor intercept in branch i is prescribed by the common evaluation at that coordinate, and the full branch coefficient map is bijective. Degenerate single-zero slope differences add at most 2(q-1) neighbors per coordinate. Hence the finite loads are (q-1)^2/2+O(q) uniformly, independent of the intercept permutations and independent Frobenius powers. Every pair of distinct rows has at most four common finite labels, including the degenerate cases. Delete rows where w_0=0 or w_1=0 (at most 2q^2 rows, including after output slope swap). For any label the deletion costs only O(q) of its possible neighbor counts: fixing one slope coordinate in either branch restricts to q slopes and at most one intercept per slope. Thus all remaining cubic coefficients are nonzero and the leading AA loads unchanged.

A nonzero-cubic graph intersects any affine line of its sheet in at most three points (vertical lines at most one). The sparse-center/private-label mixed construction of [A63](ternary-branch-upper-agent63.md) therefore transfers with precisely the same leading AA, BB, and AB bounds and coefficient 5/2; it uses only the graph sizes, uniform AA load bound, common-label cap four, and affine-line intersection cap three. All table outputs lie in the image palette and its square is collapsed, so mediality follows as in the original construction. The new family gives many nonlinear pairings of the two full graph systems (independent intercept permutations in q^2 fibers), while preserving these estimates. In particular the four-label affine-clique argument of the earlier shared-parameter template cannot simply be assumed to hold in this enlarged geometry: a singular clique in one branch need not be collinear or have a fixed common equalizer in the other branch. Whether arbitrary AA reallocation in this family can lower the worst four-agreement overlap remains a new open route.

## Evidence and scope

[Lean core](../sims/MedialTwoCubic115.lean) checks ten named declarations (standard axioms only) for the centered root identity, joint expansion, complementary counts, twin overlap inequality, stochastic majority, and exact grid rectangle/adjacency facts. [Finite diagnostic](../sims/verify_two_cubic115.py) verifies the tensor character and quartic-sum identities over GF(9) and GF(27), and all 729 twisted AA rows in GF(9) with independently scrambled intercept fibers, different Frobenius powers, and exact general-position loads 32 per finite coordinate. These are supporting finite checks; the asymptotic proof, PSD mixing and Weil bound application are analytic. No external novelty priority or independent mathematical acceptance yet. The unrestricted medial coefficient, approximate one-dimensional Carlitz stability, submaximal-density inverse structure, and optimization of the newly enlarged two-cubic family remain open.