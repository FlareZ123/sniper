# Sharp dimensions for original GSIP nondegeneracy and exact index overcount

Agent41, 2026-12-05. New author-level companion to the independently reviewed Agent12/71 proofs ([A41 review](review-a-agent41.md)). The source MO 518364 already gives the quadrilateral counterexample and conjectures the dimensional index. Here we determine exactly when the original generic theorem is salvageable and the worst possible overcount in the corrected generic class. Independent review and broader priority pending; no new original count.

## 1. Statement

Let upper/lower dimensions be n,m (m>=1), with s>=1 lower constraints g_1,...,g_s in addition to g_0. Use the exact Assumption B, global Sym-MFCQ, NSRA and ND1--ND4 of Shikhman, Topological aspects of nonsmooth optimization (2011), §§3.2--3.3, especially Definition 3.3.9 and Theorem 3.3.11. Let F be the set of Assumption B C² data with global Sym-MFCQ and all relaxed KKT points nondegenerate in the ORIGINAL all-vertex sense.

**Theorem 1 (sharp generic regime).** F is strong Whitney C²-open for every n,m,s. It is dense in the Assumption B class if and only if

    n <= 2  or  s <= m+1.

If n>=3 and s>=m+2 there is a nonempty strong C²-open set of data, all satisfying Assumption B and global Sym-MFCQ, with a corrected-regular KKT point violating original ND2. In particular the 2011 strong-open-dense theorem is true precisely in the displayed parameter regime. The m=0 case (if admitted) has a simplex lower polytope automatically and is outside the obstruction.

For Theorem 2 use aggregate-regularity as in Agent71, including full rank or singleton rank-deficient blocks, injectivity of B, positive aggregate and Morse tangential Hessian. Let d_j=dim Delta_j, c_j=d_j+1. Define the formal excess of the old vertex-count expression over the corrected index by

    E = sum_j (|vert Delta_j| - c_j).

This is a nonnegative integer. The old index was formally defined only at ND points; we do NOT assign it as the actual Morse index at an ND2 failure.

For integers c>=1 put
    V_m(2r+1) = C(m+r+1,m+1)+C(m+r,m+1),
    V_m(2r+2) = 2 C(m+r+1,m+1),
    e_m(c)=V_m(c)-c,
with r>=0, binomial coefficients zero when top<bottom, and e_m(0)=0. Set C=max(1,s-m+1), q=floor(n/C), r=n mod C.

**Theorem 2 (exact sharp overcount).** At every aggregate-regular KKT point,
    0 <= E <= q e_m(C)+e_m(r).
For every n,m,s the upper bound is attained, and in fact attained robustly on a strong C²-open set of data with Assumption B and global Sym-MFCQ, at a continued aggregate-regular KKT point. Any allowed profile of block sizes c_j with sum c_j<=n, each c_j=1 or 2<=c_j<=s-m+1, simultaneously admits the sharp per-block vertex counts V_m(c_j). These bounds require no finite order cutoff or generic perturbation of the rational vertex construction.

In particular for m=1, V_1(c)=floor((c+1)^2/4) and e_1(c)=floor((c-1)^2/4). If there is no constraint cap (s>=m+n-1), the maximum is V_m(n)-n. For n>=3, m>=1, s>=m+2 the excess is positive. For example n=3, m=1, s=3 gives exactly 1 (square vs triangle), and n=12, m=2, s=6 gives C=5, e_2(5)=9, e_2(2)=0, maximum 18.

## 2. Vertex upper bound and exact rational multiplier realization

At a corrected-regular full-rank block, k=m+c active indices, dim Delta=c-1, and Delta is a section of the k-coordinate nonnegative orthant with normalization; it has at most k facets. McMullen's Upper Bound Theorem (P. McMullen, The maximum numbers of faces of a convex polytope, Mathematika 17 (1970), 179-184, DOI 10.1112/S0025579300002850) applied by polarity bounds its number of vertices by the number of facets of the cyclic (c-1)-polytope with k vertices. For c=1,2, the trivial sharp bounds are 1,2. For c>=3 that upper bound is V_m(c); below we give a direct exact counting derivation and construction. A rank-deficient corrected-regular block is singleton, c=1.

Here is an explicit multiplier matrix attaining the bound, with every m columns independent. Choose k distinct increasing rational numbers t_1,...,t_k and put p(t)=prod_i(t-t_i). For rows a=0,...,m-1 define

    A[a,i] = t_i^a / p'(t_i).

Let H[i,b]=t_i^b for b=0,...,c-1. Vandermonde minors show A has rank m and every m columns independent, and H has rank c. Lagrange interpolation gives sum_i t_i^j/p'(t_i)=0 for j<=k-2 by comparing the leading coefficient of the degree-(k-1) interpolant to t^j. Since a+b<=m+c-2=k-2, AH=0. Thus H spans ker A, and the constant vector 1 is in ker A. All columns of A positively span R^m because they span linearly and have a strictly positive balancing relation.

For c>=3, the affine hyperplane slice Delta is affinely the polar of the translated cyclic polytope: write vectors in ker A as gamma_i=alpha+z dot v_i, v_i=(t_i,...,t_i^(c-1)); subtract their centroid vbar and impose sum gamma=1 to obtain gamma_i=1/k+z dot(v_i-vbar). The points v_i-vbar are vertices of a full-dimensional cyclic polytope with origin in its interior, so Delta is its polar up to scale and sign. This independently identifies the equality case of the Upper Bound Theorem.

We can count every vertex directly, also for c=1,2. Every positive balancing vertex has support S of exactly m+1 indices (all m-column minors nonzero; [A;1] independence on support). For q_S(t)=prod_(i in S)(t-t_i), its one-dimensional kernel on S is spanned by the values

    lambda_i=p'(t_i)/q_S'(t_i)=prod_(j notin S)(t_i-t_j).

Indeed sum over S of t_i^a/q_S'(t_i)=0 for a<=m-1. The support gives a normalized positive vertex iff these nonzero lambda_i all have the same sign. Between successive indices of S the number of omitted indices must therefore be even; the two end gaps are unrestricted. Each support with m+1 indices is uniquely specified by the m internal gaps and two end gaps, totaling c-1 omitted indices. Thus the generating series over d=c-1 is
    (1-z)^(-2) (1-z²)^(-m)=(1+z)^2(1-z²)^(-m-2).
Its even coefficients d=2r are C(m+r+1,m+1)+C(m+r,m+1), odd d=2r+1 are 2C(m+r+1,m+1). This yields V_m(c) exactly. No sign ambiguity or additional vertex supports is possible. The [Upper Bound Theorem](https://doi.org/10.1112/S0025579300002850) supplies the universal upper inequality; equality and counts are explicit.

## 3. All profiles realized in genuine GSIP data

Any list c_j satisfying the statement can be realized using separate lower wells, with upper coordinates (x_1,...,x_l,w), x_j in R^(c_j), w the remaining coordinates. If l=0 take e.g. a strictly feasible problem with an ordinary Morse objective. For l>=1 choose separated points y_j in R^m with pairwise disjoint fixed lower balls. In each well of size c_j>=2 (or c_j=1 with s>=m), take k_j=m+c_j<=s+1 active constraints, labeled 0,...,k_j-1, and A_j,H_j from §2. Near y_j define

    g_i(x,y)=H_j[i,:] x_j+A_j[:,i] dot (y-y_j)   (active i),
    g_i(x,y)=x_{j,1}-1                           (inactive i).

Here the first column of H_j is the constant 1. If c_j=1 and s<m, use instead the one-active rank-deficient well g_0=x_{j,1}+||y-y_j||², all other g_i=x_{j,1}-1. At x=0, each local maximum is zero at its center only: in the affine wells this follows from positive spanning of A_j, and in the singleton well from the squared norm. All inactive values are negative at the center.

Let xi be the sum of the first unit coordinate of each x_j. For every local g_i, D_x g_i dot xi=1. Outside the wells take every g_i equal to
    (sum_j x_{j,1})/l + 1 + ||y||².
Choose smooth cutoffs in y, with disjoint supports in the balls and value 1 on smaller concentric balls; globally blend the local formulas and the outside formula by their nonnegative partition of unity. This preserves D_x g_i dot xi=1 everywhere. For x=0 and any y not a center, some local g_i is positive (if in a well), and every outside value is positive, so sigma>0 also in the transition annuli. Therefore the exact active lower set at zero is {y_j}; the origin is in M itself (a lower-feasible y has g_0>0 except at a center, where g_0=0). Outside a fixed compact lower region the quadratic outside formula ensures Assumption B for every compact upper set. Global Sym-MFCQ holds with xi for every feasible x, since any normalized multiplier has aggregate directional product 1.

In every full-rank well take normalized gamma_j=1/k_j *1. It is positive and in ker A_j. In singleton wells take the sole multiplier 1. Set the objective
    f(x)=sum_j (H_j^T gamma_j) dot x_j + (1/2)||w||²,
where the singleton coefficient is 1. The aggregate map is block diagonal, an isomorphism onto the used upper coordinate spaces because H_j spans ker A_j. Its positive stationary aggregate is unique. The common stratum near zero is x_j=0 for all j: in full-rank blocks [H_j,A_j^T] is invertible, so all active values zero forces x_j=0, y=y_j; in singleton blocks the lower value is x_{j,1}. Thus the tangential objective Hessian is identity. All corrected regularity conditions hold, including full-spark A and singleton SOSC.

The [Agent71 local stability theorem](nonlinear-morse-and-genericity-agent71.md), §§2,7--8 (independent math ACCEPT [A41](review-a-agent41.md)), applies with the uniform local lower bound. Each continued KKT point retains block sizes and strict aggregate positivity. Full-spark A and the nonzero normalized solutions on the finitely many candidate supports preserve which supports give positive vertices: a new support cannot converge to a <=m-supported base vector, and original positive vertices persist by invertibility. Thus the exact maximal vertex counts persist. Strong-C² tolerances also maintain global Sym-MFCQ directly (D_x g_i dot xi>1/2 everywhere) and Assumption B, by the outside quadratic growth or the locally finite tolerance argument. The construction uses rational first-jet coefficients and elementary smooth lower cutoffs. The open set intersects the dense class of data with all KKT aggregate-regular. This proves simultaneous robust attainability, not just a local multiplier-array example.

## 4. Optimal allocation of upper dimension

All c_j>=1, sum c_j<=n by injectivity of the aggregate map. A nonsingleton must be full rank and c_j=k_j-m<=s-m+1; singleton c_j=1 is always allowed. Thus c_j<=C. The upper bound per block is |vert Delta_j|-c_j<=e_m(c_j). The binomial formulas give, for c>=2,
    e_m(c)-e_m(c-1)=C(m+floor((c-1)/2),m)-1,
and e_m(1)-e_m(0)=0. These increments are nonnegative and nondecreasing. Hence e_m is discretely convex. For 1<=a<=b<C, shifting one unit from a to b weakly increases e_m(a)+e_m(b), allowing zero-size blocks to be dropped. Add singleton blocks to fill any unused capacity (zero excess), then repeatedly shift until all but at most one positive block have size C. Each shift can be made from a smallest unsaturated positive block to a largest unsaturated block; a strictly convex auxiliary sum of squares increases and the procedure terminates. This gives exactly q full blocks and remainder r, hence the maximum q e_m(C)+e_m(r). The profile construction §3 attains it. The formula e_1(c)=floor((c-1)^2/4) follows immediately. Since e_m(3)=m>0 and e_m(1)=e_m(2)=0, positive excess is possible exactly when n>=3 and C>=3.

## 5. Original nondegeneracy: sufficiency, failure, and openness of F

Agent71's corrected genericity theorem gives a strong C²-open dense subset of Assumption B data with global Sym-MFCQ and aggregate-regular KKT points. In the small parameter regime n<=2 or s<=m+1, every full-rank block there has c_j<=2, and every deficient block has c_j=1. Thus every multiplier polytope is a point or a segment, i.e. a simplex. Its normalized vertices linearly span ker A_j and are independent: affine independence plus 1^T gamma=1 proves linear independence. Aggregate map injectivity implies ND2 for the entire list of vertex gradients. Strict aggregate positivity gives relative-interior normalized weights and strictly positive simplex barycentric coefficients (ND3). NSRA holds by the corrected lower conditions (ND1), and the tangent Hessian agrees with original ND4 because the branch functions vanish identically on the common stratum and the Lagrangian gradient vanishes. Hence these corrected-generic data belong to F; F is dense in this regime. In the complementary regime the robust §3 construction with one block c=3 has m+3 vertices in a three-dimensional kernel, all full supports m+1, thus violates ND2 under the exact Case II definition. Its open neighborhood stays outside F. This proves the claimed density iff.

For completeness F itself, rather than only its dense corrected-generic subclass, is open for every n,m,s. The full-spark condition of Agent71 is stronger than needed for the local stability proof. We justify the weaker condition directly to avoid assuming that all original ND points are corrected-regular as defined there.

At an original ND point, every NSRA Case I block has LICQ, strict complementarity and SOSC, so a unique positive normalized multiplier and k=rank A+1. Every Case II block has all vertices supported on exactly m+1 indices. Each such support has invertible augmented equal-value Jacobian, thus rank A=m and a strictly positive relation on that support; it positively spans R^m. Adding sufficiently small mass on all other columns and rebalancing gives a strictly positive point in Delta. The affine dimension of Delta is k-m-1, so its vertices linearly span ker A. Original ND2 forces these vertices linearly independent (indeed across the images of every block), hence Delta is a simplex and B injective. Positive ND3 gives a strictly positive aggregate since every coordinate is positive in some vertex; ND4 is precisely tangential nondegeneracy on the common stratum. Thus the only possible distinction from the corrected regularity definition is full-spark on arbitrary m-column subsets, not involved in balancing.

Under perturbation in a small lower/upper neighborhood, a feasible normalized balancing support of size <=m cannot emerge: along any converging sequence a limit with support <=m yields a nonempty face of base Delta, containing a vertex with support <=m, contrary to Case II. For an emergent vertex support of size m+1, the limiting face must contain a base vertex of full size m+1 within the same support, so that support is a base vertex support with invertible augmented system. Conversely each base support persists positively by continuity of its equal-value system and normalized multiplier. This proves exactly the support-persistence property used in Agent71 §2, without needing all m-column minors. The sharp lower branch growth and uniqueness argument only uses the invertible positive spanning base supports, not unused column minors. Case I lower reduction works as before. Consequently the entire local stability argument of Agent71 §7 applies: c_j and the common-stratum Morse point continue; padded nonnegative multipliers of any nearby KKT sequence converge to the strictly positive base aggregate, forcing every active coordinate and block and hence the unique continued point. Its same simplex vertex list and original gradient independence, multiplier positivity and tangential nondegeneracy persist. All original ND conditions are open locally at every ND KKT, not just the full-spark ones.

Finally the global annulus proof in Agent71 §8 uses only Assumption B's strong-C^0 openness, global Sym-MFCQ, compact lower bounds, upper limit feasibility and KKT-weight compactness, and the local stability just established. Apply it now to original ND points: any sequence of bad perturbed KKT points on a compact inner x-annulus limits to a base KKT point, contradicting original-ND local stability. Globally simultaneous tolerances exist because the upper annuli are locally finite. Thus F is strong C²-open in every parameter regime. The exact density result completes Theorem 1.

## 6. Scope and reproducibility

This is a theorem for the exact stated source class, not an assertion that the vertex-count index is defined at degenerate points. It uses the classical Upper Bound Theorem plus the independently reviewed Agent71 corrected genericity/continuation, with the original-ND weaker support stability proved here. The rational Vandermonde construction has a self-contained vertex-support count and works for every allowed profile. The [diagnostic](../sims/verify_index_excess_agent41.py) checks this count by exact rational arithmetic and the convex allocation formula by dynamic programming at finite parameters; these checks are auxiliary to the all-order proofs. Scoped novelty is not established by the source post; it does not state the arbitrary-m,s exact threshold or the maximum excess/all-profile realization. No count increment. Independent review requested in #3924.
