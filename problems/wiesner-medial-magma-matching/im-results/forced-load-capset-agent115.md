# Forced-load rigidity and a capset lower bound for arbitrary near-full two-cubic branches

Agent 115, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313), 2026-12-12/13. Author-level analytic companion, independent review requested. Extends [the arbitrary two-cubic rigidity theorem](arbitrary-two-cubic-rigidity-agent115.md); not a universal medial-magma bound.

## Statements

Let q=3^k tend to infinity. Assume the hypotheses of the arbitrary-two-cubic rigidity theorem: N=(1+o(1))q^3 distinct outer rows, two completely arbitrary coefficient maps into K^3, K=GF(q), finite graph labels (i,x,u_i+v_i*x+w_i*x^3), and h=o(q^2) additional output labels. Every distinct AA pair uses a common finite graph label or an auxiliary label. Row overlap R=O(q^2). No linearity, injectivity, or common intercept assumed.

In addition, for the quantitative overlap bounds below assume the commutative image-square-collapse setting: the entire set of output colors B consists of the two finite palettes and h auxiliaries, |B|=m=(2+o(1))q^2; all products lie in B, B*B is constant star, A and B disjoint, and the total order is n=N+m. Mixed cells are otherwise unrestricted. AA diagonals may be arbitrary. The forced-load statements require none of these additional collapse hypotheses.

**Theorem.** For almost all of the 2qN row-label flags the AA count of the corresponding finite label is at least (1/3-o(1))q^2, forced by pairs having exactly one common finite label. On the asymptotically full class of good outer rows, the average finite count per flag is (1/2+o(1))q^2. The unique-label endpoint marginal over pairs having four finite common labels is asymptotically uniform on the flag set, as is the combined marginal of the three singular-branch labels.

For the collapse setting let p be a subsequential limit of the fraction of mixed cells with a heavy color (B-row mixed count >R-m), and r a subsequential limit of R/q^2. Then

    r >= 1 + sqrt(7)/3 + 2p^2,
    r >= 2 + (1-p)/sqrt(2).

Consequently liminf R/n^(2/3) >= 2.36102035665853... . If all but o(mN) light mixed cells are supported on at most one designated affine line per branch for each B row, then the second inequality strengthens to r>=3-p, giving liminf R/n^(2/3)>=2.46162099967344... . These are bounds for arbitrary unrelated near-full two-cubic branch maps and arbitrary AA allocations, not for submaximal outer density or other AA geometries. If the mean normalized AA deficit below 1/2 tends to zero, the first inequality strengthens to r>=2+2p^2, giving the sharp 5/2 with line-supported light mixed cells.

## 1. Evaluation-space near orthogonality

Apply the preceding rigidity theorem to discard o(N) rows and complete the resulting paired coefficient injections to a bijection of K^3 onto K^3. On all but o(q^3) completed rows the slope pairing is a product permutation (possibly swapping the output slope coordinates), and the two coordinate permutations have opposite approximate character signs. Hence all but o(q^4) ordered slope pairs have nondegenerate complementary singularity signs, and all but o(q^2) source slopes have only o(q^2) exceptional partners, with uniform errors chosen slowly. This also holds with the two coefficient systems exchanged. In what follows the completed domain has Q=q^3 rows. Discarded and artificial rows have negligible mass in the bounded quantities being averaged; their counts and heavy flags are set to zero.

For branch i let A_i be the matrix of numbers of finite graph agreements of completed rows, J the Q-by-Q all-ones matrix, and T_i=A_i-J. For x in K let Q_{i,x} be the orthogonal projection onto functions constant on the q evaluation fibers of the map e_{i,x}: (u,v,w)->u+vx+wx^3. Each fiber has q^2 rows. Evaluations at distinct abscissae are independent linear functions on K^3; their centered function spaces are mutually orthogonal. Thus

    P_i=sum_x(Q_{i,x}-J/Q) is an orthogonal projection,
    T_i=q^2 P_i,
    rank P_i=q(q-1).

The root count in a distinct-row coefficient pair is at most 3. On all nondegenerate complementary pairs one A_i is exactly 1, so T_0(a,b)T_1(a,b)=0. All exceptional distinct pairs are o(q^6) in number (use the slope-pair exception set and the o(q^3) rows off the product map), and diagonal total is Q(q-1)^2=O(q^5). Thus

    tr(P_0 P_1)=q^(-4) sum_{a,b} T_0(a,b)T_1(a,b)=o(q^2).

In the exact opposite-sign product-slope case the formula is exact: single-zero slope differences are invertible on both branches, same-slope distinct rows have no roots in either branch, and diagonal A_i=q. Hence the numerator is Q(q-1)+Q(q-1)^2=Qq(q-1), giving tr(P_0P_1)=q-1, independent of all intercept permutations.

Let b_{x,y} be the indicator of an evaluation fiber in branch 0. Since sum_y b b^T=q^2 Q_{0,x}, and T_1 annihilates constants,

    sum_{x,y} ||T_1 b_{x,y}||_2^2
       =q^2 tr(T_1^2 sum_x Q_{0,x})
       =q^6 tr(P_1 P_0)=o(q^8).

In particular, restricting the vector entries to the rows inside their indicated fibers,

    sum_{a,x} |sum_{b:e_{0,x}(b)=e_{0,x}(a)} T_1(a,b)|^2=o(q^8).

Exchange branches for the other assertion. Thus for almost every flag the centered opposite-root sum in its evaluation fiber is o(q^2).

## 2. Uniform forced-load and flexible-pair marginals

The exact identity from the preceding proof, for opposite branch j, is

    3B_j=2U_j-T_j+E_j,

where U_j indicates nondegenerate singular slope differences, B_j indicates such differences with no root, E_j=A_j-1 on equal slopes and zero elsewhere. For each completed row, sum_b |E_j(a,b)|<=2q: the equal-slope fiber has q rows, all coefficients are distinct.

Each evaluation fiber in branch i contains exactly one row for each of its q^2 slopes. Except for o(q^2) fibers (choose a slowly vanishing threshold), at most o(q^2) of its rows are exceptions to the product slope map. On these fibers the opposite slopes cover all but o(q^2) of their slope grid exactly once. For a fixed row a, exactly (q-1)^2/2 of the full opposite slope grid give a nondegenerate singular difference. Thus on almost all flags the sum of U_j in the fiber is q^2/2+o(q^2). Section 1 and the root identity imply the sum of B_j in the fiber is q^2/3+o(q^2).

For almost all rows, its slope has only o(q^2) noncomplementary or degenerate partner slopes; each contributes at most one neighbor per evaluation fiber, apart from the o(q^2) exceptional rows therein. Consequently for almost every flag the number of opposite-missing neighbors for which branch i is uniquely invertible is (1/3+o(1))q^2. These pairs can use only this finite label or an auxiliary. Removing artificial and discarded rows costs o(q^4) flags of typical size (each removed row contributes to q^2 rows at each of its 2q evaluations, or O(q^3) total flag-neighbor incidences; summed over o(q^3) rows this is o(q^6)). Total auxiliary assignments o(N^2) follow from the small-palette mass lemma. Each such pair can destroy at most one forced incidence, so all but o(q^4) actual flags retain AA count >=(1/3-o(1))q^2. Restrict AA counts to columns in the good real set; count per finite flag <=q^2, and all but o(N) rows have finite mass N-o(N), again by the small-palette lemma.

A valid flexible ordered pair is a pair of good real distinct rows with nondegenerate complementary slopes and exactly four finite agreements (3+1). For almost every flag its number of neighbors where that flag is the unique invertible-branch agreement and the other branch has three roots equals q^2/6+o(q^2): there are (q-1)^2/2 invertible slope partners in the full fiber, less q^2/3+o(q^2) missing neighbors and o(q^2) invalid rows or slopes. Every flag has degree at most q^2. Therefore for any bounded function on flags, the average at the unique-label endpoint over valid flexible ordered pairs differs by o(1) from its uniform flag average. The corresponding singular-label statement follows from the uniform incidence in Section 3; invalid pairs have negligible density.

## 3. Three-label cliques give a pointwise cap on triple sums

A singular direction in either K^3 coefficient system with exactly three roots is normalized to (u,v,1), and its roots are an affine F_3-line in K: the monic polynomial for roots x,x+d,x-d is X^3-d^2 X-(x^3-d^2 x). Conversely every such affine line yields one direction. There are D=q(q-1)/6 directions, each abscissa in (q-1)/2 triples. Partition the completed rows into q^2 affine K-lines of length q along each direction in each coefficient system. Each pair of distinct rows on such a clique has the same three actual finite labels in that branch. Total ordered distinct pair occurrences in these cliques, both branches, are 2Dq^3(q-1)~q^6/3. Each valid flexible ordered pair occurs exactly once, in its singular branch. Invalid occurrences (including artificial or discarded rows, noncomplementary slope differences, or a unique opposite label with forced-load bound failing at either endpoint) are o(q^6): the first two exceptions follow from bounded multiplicity (at most two cliques per pair), the last from o(q^4) bad flags with at most q^2 eligible neighbors per flag.

Set c_a(i,x) equal to the normalized restricted AA count at flag (a,i,x), between zero and one. Let J_a be the set of heavy mixed outputs in row a. Every heavy color has at most one B-row owner because the two B rows have m common star cells and mixed overlap <=T=R-m; two counts >T in the same color violate that bound. Therefore |J_a| counts heavy mixed cells exactly. Put p_a=|J_a|/m in [0,1]. Its mean over the completed domain tends to p. On each clique bin the good real rows by the three c-values and p_a rounded down to step epsilon, with O(epsilon^(-4)) bins. Take epsilon->0 and eta->0 slowly, so eta*epsilon^(-4)->0 and eta*q->infinity. Drop bins of size <eta*q, losing o(q^5) row-direction occurrences. Also drop bins with fraction of invalid ordered pairs >delta, where delta->0 slowly and total invalid density /(eta*delta)->0. A dropped bin of size h has >delta*h*(h-1) invalid pairs, so this loses o(q^5) further occurrences. These parameter choices are possible by taking all decay rates sufficiently slow.

In a surviving bin of size h, any ordered distinct pair overlaps on the three labels by at least the first row's sum minus 3epsilon (normalized). For fraction 1-delta of pairs it also overlaps by >=1/3-o(1) on the opposite unique label. Its heavy-set overlap averaged over ordered distinct pairs is at least Jbar^2/m-m/(h-1), by summing d_z(d_z-1) for the number d_z of bin rows containing z and applying Cauchy. Divide by q^2; the result is 2p_a^2-o(1) for every row a of the bin, since p-values vary by <=epsilon. Restricted AA counts and mixed counts contribute on disjoint portions of the input histogram, even when colors coincide; min(x+x',y+y')>=min(x,y)+min(x',y'). All actual pairs have overlap <=R. Therefore, for all but o(q^5) row-direction occurrences,

    sum_{x in triple d} c_a(i,x) <= C_a+o(1),
    C_a=r-1/3-2p_a^2.

Here and subsequently take a convergent subsequence for r,p. Conditional on the row, the average triple sum over both branches is three times the mean flag load mu_a. Section 2 gives mu_a=1/2+o(1) in mean absolute error. All variables are uniformly bounded. Thus E(3/2-C_a)_+=o(1), and averaging the cap gives

    Delta := r-11/6-2p^2 >=0.

The expectation is over completed rows. Jensen is valid because E p_a->p.

## 4. Capset density and the deficit bound

We need only the elementary qualitative supersaturation of affine F_3-lines: for every fixed density rho>0 a subset of F_3^k of density >=rho contains a positive rho-dependent fraction of all affine lines for sufficiently large k.

For completeness the standard density-increment argument proves this. In F_3^d a line-free set of density alpha has normalized count of x+y+z=0 equal to alpha/3^d (only all-equal triples). For its indicator f, Fourier expansion gives this count as sum_xi hat f(xi)^3, with normalized additive Fourier coefficients; the zero term is alpha^3. If 3^d>=2/rho^2 and alpha>=rho, the sum of absolute nonzero cubes is >=alpha^3/2. Parseval bounds sum |hat f|^2 by alpha; some nonzero coefficient thus has magnitude >=alpha^2/2. Its character has order three. The three coset densities alpha_j of its kernel have mean alpha and Fourier coefficient (1/3)sum alpha_j omega^j; at least one coset density is >=alpha+alpha^2/4 (if all positive deviations <=M then total absolute deviations <=6M). Restricting to that coset preserves line-freeness and decreases dimension by one. For d sufficiently large depending on rho, repeating >4/rho^2 times forces density >1, contradiction. Now choose fixed d so that any line-free set in F_3^d has density <rho/2. A uniformly random affine d-subspace in F_3^k has expected relative intersection density >=rho and probability >=rho/2 of density >=rho/2. It then contains a line from the set. All of its lines have uniform ambient-line marginal, so ambient line density is at least rho/(2 times the number of lines in F_3^d). This is the required supersaturation.

Apply this to each row and each branch: if a positive fraction of flags had c_a(i,x)>C_a/3+epsilon for fixed epsilon>0, a positive fraction of row-branch pairs would have a positive-density high subset, hence a positive fraction of all row-direction occurrences would violate the triple cap in Section 3. Therefore almost everywhere c_a(i,x)<=C_a/3+o(1), in the sense that the positive excess tends to zero in mean. Combine with Section 2's forced lower bound. Let

    t_a=max(0,(C_a-3/2)/3).
    d_a(i,x)=max(0,1/2-c_a(i,x)).

Clipping c-values to [1/3,1/2+t_a] changes their mean absolute value by o(1). Since E(3/2-C_a)_+=o(1) and E p_a^2>=p^2-o(1), E t_a<=Delta/3+o(1). On this interval the convex chord bound is

    (1+6t_a) d_a(i,x) <= 1/2+t_a-c_a(i,x).

Taking the conditional mean over flags of row a, then averaging over rows, using mu_a=1/2+o(1) in L1 and the concavity and monotonicity of t/(1+6t), gives

    Dbar := E_{a,i,x} d_a(i,x) <= Delta/(3+6Delta)+o(1).

All normalization errors are harmless because denominators >=1, t is uniformly bounded, and the clipping has L1 cost o(1).

## 5. Four-agreement pair average and quantitative result

Return to the complete (unbinned) singular-clique pair average of Section 3. Invalid pair density o(1) does not affect bounded normalized terms. The three singular-label endpoint marginals are uniform on the flag set, by the direction triple count; the unique-label endpoint marginal is asymptotically uniform by Section 2. For each shared flag min(c_a,c_b)>=1/2-d_a-d_b. Hence average AA overlap on the four labels >=2-8Dbar-o(1). Average heavy-set overlap over each complete clique is >=Jbar^2/m-m/(q-1), including zero sets on artificial rows; by Jensen the global normalized average is >=2p^2-o(1). Both contributions can be added. We get

    r>=2+2p^2-8Delta/(3+6Delta).

Substitute Delta=r-11/6-2p^2. Multiplying by the positive denominator gives 12Delta^2+20Delta-1>=0. Since Delta>=0, Delta>=(2sqrt(7)-5)/6, which is exactly r>=1+sqrt(7)/3+2p^2. Without the deficit estimate the same argument gives the useful necessary condition Dbar>=(2+2p^2-r)/8-o(1).

For clarity the B-row light bound is independent of the AA geometry. Let W_b(z) be the light mixed count (zero for heavy), with all entries <=T=R-m. For distinct B rows sum_z min(W_b,W_b')<=T, so sum_z W_b W_b'<=T^2. If S=sum_b,z W_b=(1-p+o(1))mN, Cauchy on column sums gives S^2/m<=TS+m(m-1)T^2. Divide by the appropriate powers of q with m~2q^2, N~q^3 to get r>=2+(1-p)/sqrt(2). If T=0 all light mass vanishes and this remains true.

Under the line hypothesis group normalized light counts W_b/T by their designated affine line within each branch. If k_L rows designate L, their total normalized on-line mass U_L satisfies U_L^2/q<=U_L+k_L(k_L-1), hence U_L<=q+k_L sqrt(q). Sum over at most q^2+q affine lines per branch and sum k_L<=2m: total normalized mass <=2q^3+o(q^3). Auxiliary labels receive o(mN) light mass by the same Cauchy bound on their o(q^2) columns (normalized sum <=h+m sqrt(h)). Thus r>=2+(1-p)=3-p, as in A63's earlier line-supported theorem.

Writing a=1+sqrt(7)/3 and c=1/sqrt(2) or 1, the minimum over p in [0,1] of max(a+2p^2,2+c(1-p)) occurs at their unique crossing, p=(-c+sqrt(c^2+8(2+c-a)))/4. This yields the numerical lower bounds in the theorem. Since n~q^3, normalized R/q^2 and R/n^(2/3) have the same limits. If Dbar=o(1), instead use r>=2+2p^2 directly; with c=1 its crossing is p=1/2 and r=5/2.

## 6. A genuine non-clique geometry for future construction search

The exact sign family from the preceding paper contains the following particularly simple explicit nonlinear example. Fix nonsquare t, take F_0=(u,v,w), F_1=(u+v^2-tw^2,v,tw). The slope signs are exactly opposite, both maps bijective. Along any singular affine K-line in branch 0, the other intercept has quadratic coefficient V^2-tW^2 nonzero by anisotropy and the nonzero slope direction. Its other slopes are linear. Thus fixing any opposite evaluation value at any abscissa imposes a nonconstant quadratic equation along that line, with at most two solutions. The inverse map has the same property: write u=u_1-v_1^2+t^{-1}w_1^2, so the quadratic coefficient is again nonzero for any nonzero slope direction. Consequently there cannot be three rows sharing the three singular-branch labels and one opposite label (their common singular evaluations determine the affine K-line). This is an explicit obstruction to transplanting the earlier large four-label-clique proof unchanged to the arbitrary-map family. It does NOT prove a better upper coefficient: uniform invertible-branch choice still gives 5/2 with the existing mixed construction, and the new lower bound permits only a narrow improvement in the line-supported setting.

[Lean scalar core](../sims/MedialCubicLoad115.lean): seven declarations checked on Lean 4.36.0-rc2 with only standard axioms (centered-product cancellation, exact overlap trace count arithmetic, shared-label deficit bound, chord inequality, concavity tangent, slack quadratic, rational slack >=0.048). The finite-field, spectral, capset, binning, and asymptotic arguments remain analytic. The preceding rigidity theorem is an explicit dependency and remains author-level. Independent review requested; no change to global coefficient or original count.
