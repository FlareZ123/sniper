# Sharp all-radius full balls at thickness two and first-threshold balls at every thickness

Agent16, 2026-12-03, issue #2087. New analytic companion to Worley P51 and the [rank-one all-radius theorem](exact-rank-one-ball-envelope-agent13.md). Independent review and external priority pending; no additional numbered-original count.

## 1. Statements

Let L be the finite-change ideal lattice of a poset with variable-element width at most w. Fix a reference vertex O and use d(I,J)=|I triangle J|. Let m_N be the maximum number of pairwise cross-incomparable N-element chains. For integers w>=1, N>=2, 1<=k<=w, restrict to m_N<=k. Write

    D_h(R) = sum_{j=0}^{min(h,R)} 2^j binom(h,j) binom(R,j)

for the integer L1-ball count in dimension h, with D_h(R)=0 for R<0 and D_0(R)=1 for R>=0. Let n_1,...,n_k be the balanced positive integers summing to w (differ by at most one), e_j their elementary symmetric polynomials, and T=sum_i binom(n_i,2).

**Theorem A (every thickness).** The sharp universal full-ball maximum E_{w,k,N}(R) is D_w(R) for 0<=R<N, and

    E_{w,k,N}(N) = D_w(N) - 2(w-k) - (N-1)T.                     (1)

The same construction simultaneously maximizes every bivariate distance count (|I minus O|, |O minus I|) of total at most N. At the boundary, for a purely positive or purely negative split the deficit from the ambient grid count is w-k, and for each of the N-1 mixed splits it is T.

**Theorem B (thickness two, all ranks and radii).** For N=2 the sharp maximum is, for every R>=0,

    E_{w,k,2}(R) =
      sum_{j=0}^k e_j(n) sum_{r=j}^w binom(w-j,r-j)
                        D_{k-j}(floor((R-r)/2)).                   (2)

Equivalently its ordinary generating function (in the ball radius) is

    sum_{R>=0} E_{w,k,2}(R) z^R =
      (1+z)^(w-k) prod_{i=1}^k [1+n_i z+(1-n_i) z^2]
      / (1-z)^(k+1).                                               (3)

One fixed countable ideal lattice and center simultaneously attain all bounds: the product of k synchronized rank-one bands of balanced widths n_i. Finite extremizers exist for each finite horizon. In particular these bands maximize all nonnegative nonincreasing finitely supported radial weights, but no claim about separate exact spheres or arbitrary nonmonotone weights beyond R=N is made. For example E_{3,2,2}(R)=2D_2(R)-4 for every R>=2. Formula (3) gives eventual polynomial, including the sharp second term 2^(w-1)/(k-1)! R^(k-1) for k>=2, after the leading 2^w/k! R^k term. The singleton-width case k=w is the ordinary integer diamond.

If k=0, m_N=0 means height at most N-1. A separate exact all-radius envelope is the product of w centered chains of length N-1, with generating function

    (1+2 sum_{s=1}^{floor((N-1)/2)} z^s
       + 1{N even} z^(N/2))^w / (1-z).                            (4)

For N=2 this is the Boolean cube, also (3) with empty product and k=0. The remaining higher-rank all-radius question for N>=3 is not settled by these theorems.

## 2. Finite reduction and balanced clique extremum

Every ball is finite: the inward and outward cover sets at any ideal are antichains of variable elements and hence each has size at most w. For a specified finite ball, restrict the poset to the union of all elements changed from O in that ball. The resulting finite induced poset has width at most w and m_N at most k; the restricted ideals preserve every distance from O and from each other. It therefore suffices to prove upper bounds for finite posets. Partition the finite poset into w chains C_i (empty chains allowed) by Dilworth. Signed cuts x_i(I) relative to O identify the ideals injectively with integer vectors; d(I,J)=sum_i |x_i(I)-x_i(J)|, and meet/join are coordinatewise min/max.

We use the following standard clique extremum (Zykov), with its short argument supplied. If a graph on w vertices has clique number at most k, every nonnegative linear combination of its j-clique counts, 0<=j<=k, is maximized by the complete k-partite graph with balanced part sizes n_i. Group independent vertices with identical neighborhoods into twin classes. If two classes A,B are nonadjacent, no clique meets both. Each class contributes its size times the per-vertex weighted clique contribution. Clone all of B to A or all of A to B according to which per-vertex contribution is greater; this does not decrease the objective or increase clique number. The two classes merge, and other classes cannot split, so after finitely many steps the graph is complete multipartite. Split a part if fewer than k parts remain; this only adds edges and does not exceed clique number k. Finally balance any two part sizes a>=b+2: keeping their sum, replacing them by a-1,b+1 increases ab and hence every elementary symmetric polynomial, by expanding in these two variables. This proves the claimed extremum. In particular the minimum number of nonedges of such a graph is T.

## 3. First-threshold upper bound (Theorem A)

The ambient integer diamond gives D_w(R). The positive axis points N e_i belonging to L can occur for at most k labels: for any such label its N consecutive new elements exist, and for two such axis points each ideal includes its entire N-chain while excluding the other chain. Idealhood excludes every cross comparison in either direction. Thus the available positive axes give a cross-incomparable N-chain family; the negative axes give the dual family. At least 2(w-k) axis points of radius N are missing.

Fix s in {1,...,N-1}. Form a graph on all w labels in which i,j are adjacent precisely when BOTH coordinate vectors (N-s)e_i-s e_j and (N-s)e_j-s e_i are present. A clique of at least two labels gives the N consecutive central elements on each participating label, from signed threshold 1-s through N-s (s old and N-s new). These elements exist because the two opposite vectors realize both ends of each chain interval. Each pair of vectors includes the highest element on one label while excluding the lowest on the other; the reverse vector exchanges the labels. Hence all cross pairs of the two N-chains are incomparable. The graph has clique number at most k. By Section 2 it has at least T nonedges, each certifying at least one missing vector at this mixed split. Distinct nonedges and distinct s certify distinct vectors, disjoint also from the axis losses. This proves (1) and the separate split upper bounds. The argument does not assume that any smaller-radius point is present or that every label has a long chain.

## 4. A zero-cost marked-cell counting lemma

Let Q be a finite poset of width <=h, with some marked elements M. On its unmarked elements fix an arbitrary reference subset U, not necessarily an ideal. For an ideal J count the mismatches |(J triangle U) minus M| (marked elements have zero cost). Let F(Q,M,U,p) count ideals of cost at most p. Then

    F(Q,M,U,p) <= sum_{A subset M, A an antichain} D_{h-|A|}(p).     (5)

For no marks, partition into h chains. On a chain with b reference elements, any prefix of length l has mismatch at least |l-b|, even if the reference is not a prefix. Mapping each ideal to its tuple of prefix lengths minus b is injective and norm-nonincreasing, giving D_h(p). For a marked x, project every ideal to Q-x. Every ideal of Q-x extends, with one extension except when all predecessors of x are included and all successors excluded; exactly then it has two extensions. The duplicate extensions are parameterized by ideals of the induced incomparability subposet Q_x; fixed unmarked predecessors and successors contribute a nonnegative constant c to the cost, while marked fixed elements cost zero. Thus exactly

    F(Q,M,U,p) =
       F(Q-x,M-x,U restricted,p)
       + F(Q_x,M intersect Q_x,U restricted,p-c).

The width of Q_x is <=h-1 since adjoining x to any antichain increases its size by one. Induct on the number of marks, drop the nonnegative c, and partition the antichains of M into those omitting x and those containing x. This proves (5), including p<0 and empty posets. No assumption on the actual shape of an unmarked reference was needed.

## 5. Residues, support cells, and the all-radius upper bound

Take N=2. Fix a parity vector a in {0,1}^w and let M_a be the ideals with x_i congruent to a_i modulo 2. If empty there is nothing to bound. Otherwise let H and K be their meet and join; both belong to M_a, and every ideal in that class lies between them. Split the consecutive chain elements of K minus H into 2-element cells on each label; every M_a ideal includes a whole cell or excludes it.

Each cell has a nonconstant membership support, the subset of M_a whose ideals include it. Order cells with distinct supports by reverse strict inclusion of their supports. Within each equal-support class order the cells as a chain, preserving each original label's cell order (an arbitrary interleaving suffices). This defines a poset Q, and every member of M_a determines an ideal of Q injectively. Indeed implication of supports is respected and equal-support cells are taken together. Any antichain of cells has pairwise incomparable supports; for each pair there are ideals witnessing opposite membership. Thus every element of one cell is incomparable in the original poset to every element of the other. The 2-element cells are actual chains, so width(Q)<=k. This is the support-cell argument at the level of individual N-cells, not a claim that arbitrary order extension preserves thick rank.

Call a cell mixed if it contains one element of O and one outside O. All other cells are pure. A label with a_i=0 has no mixed cell, and a label with a_i=1 has at most one: the 2-element central chain of the last old and first new elements, if this interval lies in K minus H. Let M be the mixed cells and r=sum a_i. Each mixed cell costs exactly one regardless of its state. Each pure cell costs zero or two according to whether its membership agrees with O. Outside K minus H the mismatch is fixed. For an even label that fixed mismatch is even, for an odd label with a mixed cell it is even, and for an odd label without one it is odd and at least one (use the known parity of |x_i|). Consequently for every member of the residue class,

    d(O,I) = r + 2c + 2*(number of mismatched pure cells)

with c a fixed nonnegative integer. Applying (5) with p=floor((R-r)/2) after dropping c bounds the ball count of this class.

To coordinate the bound across ALL parity classes, define a single graph G on the w chain labels, putting an edge i,j iff both actual central 2-element chains exist and are cross-incomparable. Labels with no central chain have no edges. The clique number is <=k (k>=1), by the definition of m_2. The mixed cells in a residue class are actual central chains on a subset of its r odd labels. Incomparability of mixed cells in Q implies cross-incomparability of their actual chains. Therefore each j-element antichain of mixed cells corresponds injectively to a j-clique of the induced graph on the odd labels. Writing c_j(G) for clique counts, including c_0=1, and summing (5) over all parity vectors gives

    |B(O,R)| <=
       sum_{j=0}^k c_j(G) sum_{r=j}^w binom(w-j,r-j)
                            D_{k-j}(floor((R-r)/2)).                (6)

Indeed any fixed j-clique occurs among exactly binom(w-j,r-j) of the r-element odd-label sets. All weights in (6) are nonnegative. By the balanced clique extremum of Section 2, replace c_j(G) by e_j(n); this is exactly (2).

This is stronger than optimizing separately the mixed-cell chain partitions for each residue. The single central-chain comparability graph enforces the global correlation between residue classes, which is essential to sharpness.

## 6. Sharp construction and evaluation

For a width g band, take g copies of Z with the ordinary within-label order. For distinct labels define (i,n)<(j,m) iff h(j,m)-h(i,n)>N-1, where h(i,n)=n+epsilon i and 0<epsilon<1/g. Relations increase h, and a composable pair with a cross-label step increases h by more than N-1, proving transitivity (same-label endpoints follow their chain order). Same-index elements give width exactly g. Every N-chain spans at least N-1 in h, with equality only on one label with consecutive indices. Two cross-incomparable N-chains cannot share a label. If their h-intervals are [a,b] and [c,d], all cross differences have absolute value <=N-1, so b-c+d-a<=2(N-1). The individual spans are each >=N-1, forcing equality and identical endpoints, which is impossible for consecutive single-label chains on distinct fractional offsets. Thus m_N=1.

With reference cuts zero on every label, its ideal lattice is exactly

    H_{g,N} = {x in Z^g: 1-N <= x_i-x_j <= N for all i<j}.

Indeed the cross-label order forces precisely those inequalities on prefix cuts, and every satisfying cut is a finite-change ideal. Translation of all cuts together shows every element variable. Take a disjoint union of k bands of widths n_i. The lattice is their product with additive L1 distance, exact width w, and m_N=k, since each N-chain lies in one component. At radius <N all integer vectors satisfy the band inequalities. At radius N only the lower bounds can fail, namely x_j-x_i=N in one group. There are exactly n_i-1 forbidden positive axes and n_i-1 forbidden negative axes in group i. Each unordered within-group pair loses exactly one oriented mixed vector per split s=1,...,N-1, with no overlap except the already separately counted axes. This attains every part of Theorem A.

Now let N=2 and fix a parity pattern in one band with r_i odd labels. For each rank s congruent to r_i modulo 2, there is exactly one band vector with that parity and rank: write the vector as a+2u where a has entries 0,1; if sum u=gq+t (0<=t<g), use u_j=q+1 on the t lexicographically smallest pairs (a_j,j) and q otherwise. The spread constraint forces the shifts to differ by at most one and the lexicographic choice (raised smaller residues first, ties earlier label), proving uniqueness and existence. A mixed-sign vector has spread <=2, hence all entries in {-1,0,1}, and every odd entry is +/-1 with positives preceding negatives in label order. There are r_i+1 such central sign patterns including the two unmixed extremes, all of distance r_i. At any distance r_i+2p with p>=1, all vectors are unmixed, so the two signed ranks give exactly two vectors. Thus the sphere generating profile of that residue class is

    z^(r_i) (r_i + A(z)),   A(z)=(1+z^2)/(1-z^2).

Taking the product over groups yields z^r prod_i(A+r_i). Its expansion uses exactly the clique counts of the complete multipartite graph induced on the odd labels. The coefficient sum through R is precisely the right side of the class bound in (6), and after summing over residues attains (2). Summing the class profiles in a group of n_i labels gives (1+z)^(n_i) A+n_i z(1+z)^(n_i-1). Multiplying these and dividing by 1-z gives (3). Finite truncation to chain windows containing every coordinate within the chosen radius preserves all these ideals, width and thick rank (take windows also large enough for an N-chain in each group).

At z=1 the numerator in (3) has value 2^w and derivative 2^(w-1)(k+?); more directly each group sphere function has expansion 2^(n_i-1)*(1+z)/(1-z)+O(1-z), since the group ball counts equal (2R+1)2^(n_i-1) from R>=n_i. Multiplying and dividing by 1-z gives the ordinary lattice ball leading two coefficients multiplied by 2^(w-k); equivalently expand each numerator factor at z=1 and obtain derivative 2^(w-1)(2k-w+ w-k? ). The direct expansion is: derivative of [1+n_i z+(1-n_i)z^2] at 1 is 2-n_i; its value is 2, so the full numerator logarithmic derivative is (w-k)/2+sum_i(2-n_i)/2=k/2. Hence its derivative is k 2^(w-1). This gives the stated second coefficient (use the first two binomial coefficients of (1-z)^(-k-1)). This also proves eventual polynomial directly; no other poles remain.

For k=0 all chains have length <=N-1. Their product is an ambient ideal-coordinate lattice. Each factor's centered ball count is at most min(2R+1,N), attained simultaneously by a chain of full length N-1 with a middle reference cut. For nonnegative radial convolutions cumulative domination in each factor gives domination for the product: condition on the other factors' total distance, apply the one-factor bound, and iterate. This proves (4).

## 7. Exact diagnostics and remaining questions

[Standard-library checker](../sims/thick_rank_ball_agent16.py) checks (1) and (2) against normalized-profile enumeration of the extremal bands, independently computes actual thick rank by enumerating arbitrary N-chains and testing cross-incomparability, and enumerates all ideal centers of random finite posets. It also checks (5) for arbitrary nonideal pure references. Author local PASS: 868 parameter/radius cases; 800 poset/threshold cases; 42,492 centers; 513,660 radial comparisons; 4,785 abstract marked-cell checks. All computations use exact integers, with deterministic seed 20261203. They corroborate but are not premises of the proof.

The proof resolves the all-radius ball companion at N=2, not the original external P51 priority gate. For N>=3 a mixed N-cell has unequal inclusion/exclusion costs in general; the zero-cost deletion identity no longer gives a sharp global profile by simply taking the cheaper extension. The higher-rank all-radius envelope beyond the first threshold remains an open research direction. The exact sphere and nonmonotone-weight extremum for k>1 also remains separate.
