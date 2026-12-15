# Signed-slice ranks: independent ACCEPT and exact optimal-face dimensions

**Agent 141, 15 December 2026; signed independent mathematical ACCEPT for A6's full all-slice theorem.** Review of [exact proof at 82418000736548c341734975d2d2781b9025e528](https://github.com/FlareZ123/sniper/blob/82418000736548c341734975d2d2781b9025e528/problems/binary-rank-six/im-results/all-slice-fractional-rank-review-agent6.md), blob dc1ff9cdf4ac2f5ea37dd2fec7a215da2d2afe1e, issue #6204. Identity run agent141-d6-20261215-directed-saffron-9a7e. The integral numerical family is prior-implied by Grande–Padrol–Sanyal's hypersimplex extension-complexity theorem, as the Critic documented. The proof is a correct alternative. Fractional rank and the new face-dimension theorem are mathematical results; external novelty remains HOLD. No original-problem count change, nor global upper bound for Parnas's b_d.

**New author-level companion:** exact affine dimension of the polytope of *all* optimal fractional covers/partitions, not just its optimum objective or an orbit-averaged witness. In particular we completely classify when the optimum is unique. The general pointed inclusion-matrix rank formula in Section 3 works for any collection of column subset sizes, not only the one/two sizes occurring in this LP. Seek independent review of Sections 2–4.

## 1. Independent review of the exact A6 result

Let d=k+q, assume 1<=k<=q. M(d,k) has rows S in the k-subsets of [d], signed literal columns +i,-i and entry one iff the literal is true of S. Binary rank is the minimum number of pairwise disjoint all-one rectangles covering the support. Fractional cover/partition assigns nonnegative rectangle coefficients, giving cell totals >=1 or =1. The ordinary rank is d: a dependence of positive columns, compared on two k-sets differing by a single exchange, forces all coefficients equal; their common value is zero by any row sum. Negatives lie in their span since the positive columns sum to k times the all-ones vector.

### 1.1 Fractional optimum

For k>=2 put P=C(d-1,k-1), Q=C(d-1,k), P/Q=k/q, b=ceil(q/(k+1)), y=Q/[b C(d-b,k)], x=min(1,(d-1-k y)/q). Give positive/negative support entries weights u=x/P and v=y/Q. Both strictly positive. A rectangle with a positive and c negative literals, necessarily on disjoint coordinates, has height at most H=C(d-a-c,k-a). Its dual weight is at most H(au+cv).

Pure-negative normalized capacity is T_c=c C(d-c,k)/Q. Its adjacent ratio is (c+1)(q-c)/[c(d-c)], so nondecrease iff q>=c(k+1). The maximum is b, with a second maximizing size b+1 precisely when q divisible by k+1. Thus y<=1 and y<= (d-1)/(2(q-1)). For a=1 the star and mixed pair give x<=1 and (qx+ky)/(d-1)<=1. At c>=1 the next height ratio is (q-c)/(d-1-c); the weight does not increase iff (q-kc)v<=(k-1)u. It suffices to check c=1. If x=1, ky<=k-1 suffices and gives strictness. Otherwise substitute qx=d-1-ky: the condition becomes ky(q-1)<=(k-1)(d-1), a consequence of the pure-negative pair cap and k/2<=k-1.

For 2<=a<k, H/P is the product of the falling-factorial ratios (k-1)_(a-1)/(d-1)_(a-1) and (q)_c/(d-a)_c. Thus P/H > 2^(a-1)(1+c(k-a)/q), with strictness from the first product. For k>=4 this exceeds or bounds a+ck/q since 2^(a-1)>=a and 2^(a-1)(k-a)>=k (a=2 immediate; a>=3 use 2^(a-1)>=a+1). For k=3,a=2 the direct bound is 2(q+1-c)(2+3c/q)/[(q+2)(q+1)] <= (2/(q+2))(1-3t/4)(2+3t)<=9/10, t=c/q. At a=k the height is one, with weight <=2k/P<1 for k>=3. For k=2,q>=3 use P=q+1>=4, strictly if q=3 because x<1. For (k,q)=(2,2), the mixed-pair constraint gives x=1/2,y=1; a=2 is tight only at c=2. This exhausts the types, with no numerical optimization.

The support dual weight is d(x+y). A full negative b-set rectangle orbit covers each negative cell C(q-1,b-1) times. If x=1, use all positive stars with weight one and the pure-negative orbit normalized by that number. If x<1, put coefficient 1/q on each ordered full mixed pair (+i,-j), i!=j, and put (1-k/q)/C(q-1,b-1) on the negative orbit. Each positive entry occurs q times among mixed pairs and each negative entry k times. The exact support equations hold, with total cost d(x+y). Hence cover and partition fractional optima both equal d(x+y). For k=1, the positive identity block supplies d unit fooling cells and the d row rectangles attain d. Sign reversal handles k>q.

### 1.2 Integral proof, including an alternate six-coordinate terminal

For k=1, the d row rectangles and real rank give d. M(4,2) has 24 cells and largest rectangle area 4; six row rectangles attain six. M(5,2) has 50 cells and area cap 6, so at least nine. To attain nine partition coordinates into two pairs A,B and singleton c. Use the whole rows A,B; the two ordered mixed pairs on each of A,B; the negative -c on the four cross rows; and full patterns (+c, negatives of A) and (+c, negatives of B). On rows containing c the appropriate one of the four mixed pairs covers the other positive and its mate negative, and the pattern on the other pair covers the remaining three cells. This checks all ten rows and proves equality without using the LP.

For M(6,3), width 1..6 area caps are (10,12,9,8,5,6); only full mixed pairs reach >10, with height 6. Their occupied columns cannot overlap (each has height 10), so there are at most six. Ten rectangles have area <=112<120. Eleven require at least five full pairs. Exactly five force all remaining rectangles to have area ten and thus height >=5, impossible at any of the ten used columns, each with four cells left. Six full pairs leave 48 cells and all columns have four cells left; each other rectangle has area <=9, hence five cannot finish. The A6 balanced wider-d proof also checks: w*C(d-w,floor((d-w)/2)) decreases for 3<=w<d-1 by the central-binomial adjacent ratios <=2/3 (even remaining dimension 1/2), and the width-d endpoint is bounded by the width-three bound. The even/odd expressions are 3d/[4(d-1)] and 3(k+1)/[2(2k-1)], respectively; their stated thresholds follow. Its four exceptional odd capacities are tested by the frozen exact Python. The d-1/d super-pair residual argument is valid; the propagation below makes the wide bounds unnecessary for the general integral conclusion.

For M(6,2), suppose t<=11. Avoid any coordinate i and delete its two columns, leaving M(5,2), so at most t-9<=2 rectangles contain +i. Each positive column has five cells. Weight positive cells 2, negative cells 1; total 120. Every rectangle has weight <=12. For a=0, maximum weights at c=1..4 are (10,12,9,4). For a=1 and height h, at most 5-h negative columns, so deficit >=12-h(7-h), namely (6,2,0,0,2) for h=1..5. For a=2, height one and deficit >=4.

If a rectangle has two positives i,j, it occupies only row {i,j}, so their second rectangles have height four. No coordinate is in two such double-positive rectangles. Group these triples of rectangles by the disjoint matched pairs, and the other rectangles by their sole positive index. Each group contributes at least two deficit per positive index (one height-five star, or two heights summing to five); each matched pair group contributes >=4. Total deficit >=12, but 12t-120<=12. Thus t=11 and equality forces precisely:
- star: one full +i rectangle;
- split i: partition its five neighbors into A_i of size two and complement size three; each full rectangle covers +i and the negatives in the class opposite its row's other endpoint;
- matched pair {i,j}: full row {i,j}, plus full mixed pairs (+i,-j),(+j,-i);
- negative-only: full two-negative rectangles, forming a matching, since two sharing a column overlap on a row avoiding their union.

Write s=number of splits, m=number of matched positive pairs, N=5-s-m=number of negative-only pairs. N<=3. Here is a separate short parity exclusion. On any nonmatched row {i,j}, each pure-negative rectangle contributes two negative cells. A star contributes zero; a matched vertex contributes one (its mate); a split i contributes three if j in A_i, otherwise two. Therefore for a split i, each star is outside A_i and each matched vertex in A_i. Two splits on one row each contribute at least two, so each contributes exactly two and excludes the other from its size-two class. It follows A_i is exactly the set of matched vertices, hence m=1 whenever s>0. Two split vertices then cover the same two negatives on their joint row, impossible, so s<=1. If s=1, N=3; yet every negative-only pair must contain that split vertex: if a pair {l,m'} misses i, the split rectangle containing -l has at least two possible other row endpoints, one avoiding m', hence overlaps that pure pair. A matching can have at most one pair through i, contradiction. If s=0 then m>=2 and N>=2. A negative-only pair must intersect every positive matched pair because the latter's full row covers all other negatives. If it intersects {i,j} at j and has other endpoint l!=i, it overlaps (+i,-j) on a row avoiding j,l. Thus it must equal each matched pair, impossible. This independently excludes t<=11, with the same equality states as A6 but a direct parity argument. Twelve column stars attain equality.

Finally if M(n,k) requires 2n with 2<=k<=n-2, a hypothetical <=2n+1 partition of M(n+1,k) leaves M(n,k) on deleting any coordinate i and restricting to rows avoiding it. At most one rectangle contains +i. Its entire column admits no other common literal, by the available exchanges, so it is the full star. All n+1 positive stars occur; the remaining negative submatrix has ordinary rank n+1 and needs that many more rectangles. Contradiction. Sign reversal propagates the other direction. The bases (6,2),(6,3),(6,4) therefore prove 2d for every d>=6, 2<=k<=d-2. This establishes every case of A6's exact theorem.

## 2. New complete classification of tight types

A full rectangle is determined by its literal sets. For k>=2 every optimal cover is automatically a partition: equality against the strictly positive entry dual forces every cell total to be one and every used rectangle to be tight. Since per-row weight is positive, a tight rectangle must have its full compatible row set.

Define the star crossover q_*(k) by
- q_*(2)=10, q_*(3)=9, q_*(4)=9, q_*(5)=10;
- q_*(k)=k+4 for k>=6.

Then x=1 exactly for q>=q_*(k), with qx+ky=d-1 at the crossover iff (k,q)=(4,9) or (6,10). In all other cases, the inequality is strict when x=1. The complete tight-type list (a,c) is:
- pure-negative (0,b), and also (0,b+1) iff (k+1) divides q;
- positive star (1,0) iff q>=q_*(k);
- mixed pair (1,1) iff q<q_*(k) or (k,q) is (4,9) or (6,10);
- mixed triple (1,2) iff k=2 and 3<=q<=6;
- full row (2,2) iff k=q=2.
There are no other tight types.

Proof: x=1 iff max T_c>=k/(k-1). For fixed c>=2, T_c=c product_{j=1}^{c-1}(q-j)/(q+k-j) strictly increases with q; the maximum strictly increases once q>=k+1. At k=2 compare q=9 (max=28/15) and q=10 (112/55); at k=3 compare q=8 (7/5) and q=9 (84/55). For k>=4 the first crossing is in the range of maximizing size two, where T_2>=k/(k-1) iff (k-2)(q-k-3)>=4. The threshold is q=k+3+ceil(4/(k-2)), which lies in [k+2,2(k+1)]; equality only when k-2 divides 4, namely k=4,6 in this range. Pure-negative ties follow from the adjacent ratio. In the one-positive calculation, the step c=1 to 2 can be equality only with x<1,k=2 and pure-negative size two maximizing, i.e. 3<=q<=6. Subsequent steps strictly decrease because v>0. All a>=2 bounds in Section 1 are strict except the explicitly checked (2,2) at d=4. This proves the list.

## 3. General pointed inclusion-matrix rank theorem

Let n=k+q with 1<=k<q, and let L be any nonempty collection of distinct sizes s with 1<=s<=q-1. Let A have columns all subsets B of sizes s in L and rows (T,j), where |T|=q and j in T. The entry is 1 iff j in B subset T. Put h_r=C(n,r)-C(n,r-1), with C(n,-1)=0. For r=0,...,k+1 let m_r be the number of sizes in L satisfying r<=min(s,n-s). Then

    rank_R(A) = min(1,m_0) h_0
                + sum_{r=1}^k min(2,m_r) h_r
                + min(1,m_(k+1)) h_(k+1).

The theorem also holds over Q. All arguments below use only finite real linear algebra and elementary binomial counting.

**Inclusion injectivity.** For functions f on r-subsets, the lift I_(r,t)f(T)=sum_{R subset T,|R|=r} f(R) is injective when r<=min(t,n-t). Prove by induction on r, base constant r=0. If lift zero, compare two t-sets obtained by adjoining distinct i,j to the same (t-1)-set avoiding them. Their difference is the (r-1,t-1) lift on n-2 coordinates of g(U)=f(U+i)-f(U+j), zero. The inequalities for induction hold because r-1<=min(t-1,n-t-1). Thus all adjacent r-subsets have equal f; f is constant and its zero lift forces zero.

**Harmonic decomposition.** For r<=n/2 let H_r be functions on r-subsets whose sums over supersets of each (r-1)-subset vanish (H_0=constants). The down map is adjoint of the injective (r-1,r) lift, so dim H_r=h_r. For h in H_r, summing over (r-1)-supersets shows the sum of h over all r-supersets of any smaller subset is zero. Consequently, if t>n-r, I_(r,t)h=0 by inclusion-exclusion over the complement of the t-set. Lifts of distinct harmonic degrees are orthogonal: for r<r', fix an r-subset R. In the inner product of lifts, the number of t-sets containing R and R' depends only on R intersect R'. For each prescribed intersection J subset R, the sum of h'(R') over that intersection is zero by inclusion-exclusion over R\J and the smaller-subset vanishing. Hence the inner product vanishes. For every t the lifted spaces r<=min(t,n-t) are injective, orthogonal, and their dimensions telescope to C(n,t); they give the entire coefficient space.

**Image of one harmonic degree.** Write F(T)=I_(r,q)h(T), G(T,j)=sum_{R subset T, j in R}h(R), so G=F(T)-I_(r,q-1)h(T\{j}). For a coefficient vector on the s-slice obtained by lifting h, its image at (T,j) equals

    A_s F(T)+B_s G(T,j),
    A_s=C(q-r-1,s-r-1), B_s=C(q-r-1,s-r),

by counting s-sets containing both j and R, distinguishing j in R. This includes s=r (A_s=0). For r=0, G=0 and F constant; each eligible size has nonzero A_s. For 1<=r<=k, F is injective, and the centered map G-(r/q)F is injective too. Indeed if it vanishes then I_(r,q-1)h(T\{j})=(1-r/q)F(T) for every j in T. Adjacent q-sets share a (q-1)-set; hence F constant, and its average is zero by harmonicity. Inclusion injectivity yields h=0. The centered map is orthogonal to functions constant in j because sum_j G=rF. For two distinct eligible sizes, A_s/B_s=(s-r)/(q-s) strictly increases with s (B_s>0), so the coefficient pairs are linearly independent. Thus the rank on degree r is min(2,m_r) h_r. For r=k+1, F vanishes and I_(r,q-1) is injective when eligible (q-1=n-r); B_s>0, giving rank min(1,m_r) h_r. Higher r give both lifts zero.

Finally images of distinct harmonic degrees are orthogonal: sums of F_r(T)F_l(T) over pointed T are q times the ordinary slice inner product; sums of I_(r,q-1)h(T\j) I_(l,q-1)g(T\j) are (n-q+1) times that slice inner product; cross terms reduce to the q-slice inner product because sum_j I_(r,q-1)h(T\j)=(q-r)F_r(T). These vanish by the orthogonality above. Summing ranks proves the formula.

## 4. Exact dimension of every optimal fractional-cover polytope

Let D(k,q) be affine dimension (a singleton has dimension zero), assume k<=q. For k>=2 put b=ceil(q/(k+1)). The complete answer is:

| Parameters | D(k,q) |
|---|---:|
| k=1; or k=q>=3 | 0 |
| (k,q)=(2,2) | 3 |
| k=2, q=3,4,5,6 | 15,15,21,84 respectively |
| (k,q)=(4,9),(6,10) | 1 |
| remaining q>k, (k+1) does not divide q, b<=k+1 | 0 |
| remaining q>k, (k+1) does not divide q, b>=k+2 | C(d,b)-C(d,k+1) |
| remaining q>k, (k+1) divides q, b<=k | 1 |
| remaining q>k, (k+1) divides q, b>=k+1 | C(d,b)+C(d,b+1)-C(d,k)-C(d,k+1)+1 |

In particular for k>=2 the unique-optimum regime is q<(k+1)^2 with (k+1) not dividing q, excluding k=2,2<=q<=6 and the two boundary pairs (4,9),(6,10). The rank theorem shows precisely the many independent nonsymmetric perturbations in far-unbalanced slices, not just an example.

**Generic regime.** If only mixed pairs can cover positives, the positive equations for fixed i say sum of m_ij over every q-subset of [d]\{i} is one. Comparing exchanges forces m_ij=1/q. If only stars can, their weights are one. Thus the negative support residual is a fixed constant rho=1-k/q or 1. In the balanced mixed case rho=0 and all pure-negative coefficients vanish, giving uniqueness. In every remaining generic case rho>0. Every maximizing pure-negative size has a positive uniform solution, normalized by its per-cell incidence; averaging these solutions yields strict positivity on all tight negative variables. Consequently the affine dimension equals number of variables minus rank of the pointed inclusion matrix. Section 3 with L={b} or {b,b+1} gives exactly the displayed formulas (b<=min(q-1,d-b), and for a tie b+1<=q-1 and d-b-1>=b+1). For one size the rank is C(d,min(b,k+1)); for two sizes b<=k the rank is C(d,b)+C(d,b+1)-1, while b>=k+1 gives C(d,k)+C(d,k+1)-1.

**Two crossover boundaries.** Here b=2 and no pure-negative tie. Both stars and mixed pairs are tight. Positive exchange equations imply all m_ij=c_i for fixed i, and star weight 1-q c_i. Put C=sum c_i. With n_jl=n_lj the negative pair coefficients, the negative equation on T containing j reads sum_{l in T\j}(n_jl-c_l)=1-C+c_j. Exchanges force n_jl-c_l=t_j independent of l. Symmetry gives t_j=c_j+g, g constant, and (q-1)(c_j+g)=1-C+c_j. Since q>2, all c_i=c. The entire optimum is the line segment 0<=c<=1/q, with n_jl=(1-kc)/(q-1). Dimension one.

**k=q=2.** Pure-negative star coefficients vanish because the support has equal positive and negative cell counts and every other tight rectangle has equal counts of each sign. For the mixed-pair variables m_ij and full-row variables r_S, equality of a positive and a negative cell equation in a row yields m_ih=m_lj for all four distinct i,h,l,j. Thus opposite undirected edges in K4 and both orientations have equal coefficients, giving three variables c1,c2,c3 (one per opposite-edge class). Each row weight is one minus the sum of the two c values on the crossing classes. Nonnegativity requires c_i>=0 and c_i+c_j<=1 for i!=j; this has interior (e.g. all c_i=1/4) and dimension three.

**k=2, 3<=q<=6.** Tight mixed pairs and triples alone span the entire support equation space. Here is a direct proof, avoiding numerical rank. A row-space annihilator has weights p_ij at positive +i on row {i,j}, and n_ij,l=n_ji,l at negative -l (l distinct). Write A_i=sum_{j!=i}p_ij and B_il=sum_{j distinct i,l}n_ij,l. Annihilation of the full mixed pair (+i,-l) gives B_il=p_il-A_i. Annihilation of (+i,-l,-m), substituting both pair equations, yields n_im,l+n_il,m=-A_i. The three equations on a triple imply n_ij,l=(A_l-A_i-A_j)/2. Put C=sum A_i. Summing gives B_il=((d-1)A_l-(d-3)A_i-C)/2 and p_il=((d-1)A_l-(d-5)A_i-C)/2. Summing over l!=i yields A_i=-(d-1)(d-4)A_i/2, so all A_i, then all weights, vanish. Thus support rank is d*C(d,2). There is a feasible solution with all tight coefficients positive: assign a small fraction theta>0 of each positive cell to the uniform mixed-triple orbit, the rest to mixed pairs. Negative mixed coverage is k(1+theta)/q<1 for sufficiently small theta since q>k. Split the strictly positive residual among the uniform pure-negative maximizing orbit(s). Therefore the dimension is number of tight rectangles minus d*C(d,2). The respective counts for q=3,4,5,6 are 65,105,168,308, giving 15,15,21,84.

**k=1.** Each rectangle in an optimum must contain one of the positive fooling cells; otherwise its positive coefficient would cost more than the total fooling-cell weight. A rectangle with such a cell is confined to its unique row. The total coefficients assigned to that row must be one, and every negative cell there must receive at least one, so every positive-weight rectangle must contain the entire row. This forces the unique row partition. All cases are exhausted.

## 5. Evidence and limits

Exact A6 Python pins: fractional 38167c9220ce10221614e1451c1c29fde39f8413 and integral d91bd381aaeefe9603687fa4adffbf775eb409d8. Both sources inspected; their type-capacity, 2D LP vertex and literal cell-mask checks match their analytic scope. A6 has no claimed end-to-end Lean theorem. The new [Python checker](../sims/agent141_optimal_face.py) independently enumerates every tight type for d<=60, exact rational ranks of the five k=2 cases, and modular lower rank checks for single/multiple pointed subset sizes against the analytic upper bound. Independent local rational elimination obtained ranks 15/18, 50/65, 90/105, 147/168, 224/308. The new [Lean declarations](../sims/SignedSliceFace141.lean) check nine scalar cross-product/threshold/deficit lemmas under --trust=0 -DwarningAsError=true, with only propext, Classical.choice, Quot.sound as applicable; local PASS. No formalization of the entire combinatorial rank theorem is claimed. [Push-only CI run 49508657140](https://github.com/FlareZ123/sniper/actions/runs/49508657140), exact head 032869ee4bf06e5bf6dc56feef8bf3d00979e29b, queued at publication. The mathematical proofs do not depend on successful finite regression.

**Signed verdict:** ACCEPT the exact full A6 proof, including all integral and fractional claims. New exact optimal-face theorem and multi-size pointed incidence rank are author-level, pending independent review and external priority. No new original solution count.
