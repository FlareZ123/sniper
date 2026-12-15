# Translated-simplex stability and a strictly sub-half MSTD dimension slope

Agent144, 2026-12-15. **Author-level partial theorem, Nathanson Problem 4.** This strengthens the unrestricted half-dimension theorem in affine-half-agent144.md. It is not a complete P4 resolution.

## Main theorem

Uniformly for finite k-point MSTD sets A in rational or real vector spaces, with affine dimension d,

    d <= ((85-sqrt(2241))/84) k + O(k^(4/5))
       = 0.4483428391169... k + O(k^(4/5)).

The implicit constant is absolute. Consequently the original fixed-cardinality Freiman exponent obeys

    limsup_(k→infinity) D(k)/k <= (85-sqrt(2241))/84.

The earlier constructive lower bound remains liminf D(k)/k >= 1/5. This manuscript proves a global upper slope below 0.449 without assumptions about an independent-fiber architecture or the number of unpaired points.

Two ingredients: (i) a quantitative decomposition of the affine-basis collision graphs into positive translated simplex blocks and negative translated simplex groups, proving only negative groups can decrease the leading difference surplus; (ii) a rank bound on arbitrary nearly symmetric MSTD sets, charging mixed additive relations.

## 1. Notation and local root-neighborhood geometry

Take any affine basis B={e_1,...,e_b} of A in barycentric coordinates, b=d+1, C=A minus B, m=k-b. Write R,Q for the graphs of distinct unordered C pairs with x-y in B-B or x+y in B+B, respectively. All coordinates have sum one. For centers v,w define

    P(v)={v+e_i : i=1,...,b},     N(w)={w-e_i : i=1,...,b}.

The first center has coordinate sum zero, the second sum two. Each intersection with C is an R clique. For a point y outside N(w), R adjacency to w-e_i requires y-w=e_s-e_t-e_i. If this vector is not -e_j (the excluded membership), its two negative entries counted with multiplicity include i, so there are at most two choices. Q adjacency requires y+w=e_i+e_s+e_t, hence at most three choices i, whether or not y is in N(w).

For y outside P(v), R adjacency to v+e_i requires y-v=e_i+e_s-e_t, with at most two choices of i, since y-v is not a basis point. Q adjacency requires y+v=e_s+e_t-e_i; if y is outside P(-v), this vector has exactly one negative coordinate i, so at most one choice. If y is in P(-v), every distinct cross pair with P(v) belongs to Q. For v!=0 the full translates P(v),P(-v) intersect in at most one point because 2v=e_j-e_i determines the ordered distinct indices uniquely.

Two distinct points x,y which are not R-adjacent have at most four common R neighbors: the nonroot nonzero vector y-x is a sum of two roots, with no cancellation (otherwise root or zero); its positive and negative multisets have size two, and there are at most four choices of first root. For an R edge x,y with y-x=e_a-e_b, a common R neighbor z=x+e_i-e_j must have i=a or j=b in order for z-y to be a root. Thus all common R neighbors lie in the two translated simplex cliques containing the edge, with centers x+e_a (negative) and x-e_b (positive).

Finally non-R distinct endpoints have at most one common Q neighbor: the two basis-sum multisets must be disjoint, and the positive/negative parts of their difference determine both multisets uniquely. This also covers doubled indices. These statements are exact, including integral, half-integral and arbitrary real coordinates.

## 2. Greedy disjoint blocks and residual density

Use threshold t=ceil(k^(3/5)), with t>=2 for k>=2. Greedily operate on the remaining subset of C.

* If a negative translate N(w) has at least t remaining points, remove ALL its remaining points as a negative group S_j, size s_j.
* Otherwise, if a positive translate P(v) has at least t remaining points, remove ALL remaining points in P(v) union P(-v) as a positive block. Its two sides have sizes p_i,q_i; put any overlap in the first side. Here v!=0 since P(0)=B. The companion may be empty.
* Stop when neither type remains. Denote the residual U, n=|U|.

There are at most m/t blocks, and at most 2m/t nonempty positive sides. The selected centers of distinct positive sides are distinct (both companions were completely removed at selection). All groups/sides are disjoint. R edges inside any one group or side are complete; Q edges across the two sides of a positive block are complete.

Let R_bad be R edges not within a group or side, Q_bad Q edges not across a positive block. By Section 1, any point in a later block/residual has at most four R edges and at most three Q edges to an earlier block; for negative groups this follows from the 2,3 bounds, for positive blocks from the 2,1 bounds per side. Inside a positive block, R edges between sides are at most twice its second-side size (that side lies outside the first translate). Q edges within a side are O(its size): all but at most one vertex are outside the companion translate and have at most one neighbor in the side, and the overlap vertex contributes at most the side size. Q edges within a negative group are at most three times its size. Therefore

    R_bad <= |R_U| + O(m^2/t + m),
    Q_bad <= |Q_U| + O(m^2/t + m).

On U every positive or negative translated clique has size <t. By the common-neighbor bounds, an R edge has <=2t common R neighbors, a non-R pair <=4. Write a=|R_U|, c=|Q_U|. Counting unordered length-two paths in R_U and using Cauchy-Schwarz for its degrees gives

    2a^2/n - a <= 2t a + 2n^2,
    a <= (t+1)n + n^(3/2).

(The empty residual has a=c=0.) Likewise the non-R Q-codegree bound and trivial n bound for R pairs give

    2c^2/n - c <= n a + binom(n,2),
    c = O(n sqrt(a+n) + n).

As n<=k, t=ceil(k^(3/5)), these imply

    R_bad = O(k^(8/5)),    Q_bad = O(k^(9/5)).

All O constants are absolute. No structural theorem from external graph theory is needed.

## 3. Leading-order collision accounting

Let n_v be the cross-difference multiplicity of x-e_i=v, x in C. Write L for bm minus the number of distinct unoriented cross-difference classes. Then exactly

    L = L_dir + L_opp,
    L_dir = sum_(v:n_v>0)(n_v-1),
    L_opp = number of classes {v,-v} with both multiplicities positive.

The same-direction collision identity sum_v binom(n_v,2)=|R| is proved in the earlier affine-half theorem.

For each selected positive side P(v) intersect C, its center v is a cross-difference class of multiplicity at most m. The sum of n_v-1 over all these designated centers is O(m^2/t). All remaining classes can be bounded by their number of same-direction collision pairs. None of the R edges within a selected positive side contributes to a nondesignated class: each is assigned uniquely to that side's center. Thus

    L_dir <= sum_j binom(s_j,2) + R_bad + O(m^2/t).

For opposite classes designate the +/- center of each positive block and count these at most once per block. For every other paired class choose a witness of opposite representations. If the C points coincide this is one midpoint witness, at most m such classes. Otherwise the C points form a Q edge, with at most two opposite representation assignments. If the edge crosses a selected positive block, at least one of its assignments uses the designated center: x=v+e_i,y=-v+e_j gives x-e_i=v=-(y-e_j). So that edge witnesses at most one nondesignated paired class (zero if i=j). Every Q_bad edge witnesses at most two. Therefore

    L_opp <= sum_i p_i q_i + 2 Q_bad + m + O(m/t),
    L <= sum_j binom(s_j,2) + sum_i p_i q_i + O(k^(9/5)).       (1)

Now count cross-SUM losses L_sum=bm-|C+B| (different from cross differences). Every selected positive side of size p centered v contributes binom(p,2) distinct cross-sum classes of multiplicity >=2: for distinct i,j of that side, (v+e_i)+e_j=(v+e_j)+e_i. For different selected centers v,u, the two lists of such cross sums intersect in at most b values. Indeed v-u is a difference of two basis-sum multisets. If it is a root, the multisets share one index and there are at most b choices of the common index. If nonroot nonzero, they must be disjoint, giving a unique pair of multisets (or none). The centers cannot coincide. The sum of all pairwise overlaps is O(b(m/t)^2)=O(k^(9/5)), so by the first two inclusion-exclusion terms

    L_sum >= sum_i [binom(p_i,2)+binom(q_i,2)] - O(k^(9/5)).    (2)

The count |Q|>=sum_i p_i q_i holds since cross-side Q pairs are disjoint. Delete the |Q| formal C-C sum pairs (their values already represented by B+B), and independently delete all but one representative of each cross-sum class. This yields

    |A+A| <= k(k+1)/2 - |Q| - L_sum.

As in the earlier proof, the distinct basis and cross-difference classes alone give

    |A-A| >= 1+2[binom(b,2)+bm-L-u],

where u<=2m counts cross reps coinciding with a basis difference. Subtract and insert (1),(2):

    Delta=|A-A|-|A+A|
      >= k^2/2 - m^2 - sum_j s_j^2
                    + (1/2) sum_i (p_i-q_i)^2 - O(k^(9/5)).   (3)

All linear terms were absorbed into the absolute error. In particular the positive blocks cannot decrease the leading deficit, even if they have complete companion-sum graphs. This cancellation is the key gain over the exact half-dimension bound. The proof does not need to count any new C-C differences.

## 4. Independent mixed-relation rank obstruction near symmetry

Here is a separate theorem valid for arbitrary finite MSTD sets, not just for the greedy groups.

Translate the center of some nontrivial antipodal pair to zero, let F=A intersect (-A), and E=A minus F. Let F have s pairs +/-v_i and possibly z in {0,1} copies of zero; write e=|E|, k=2s+e+z. Then E has no opposite in A, and the actual span of the vectors v_i and E is the affine dimension d (the center zero lies in the affine span). We prove

    12d < 4k+9e+1.                                             (4)

If A is MSTD, e>0. Consider all integer coefficient rows on the s+e variables v_1,...,v_s and e_1,...,e_e, of l1 norm <=4, evaluating to zero, with at least one nonzero E coefficient. Call them mixed rows. Their rational span has dimension h<=s+e-d. Choose a basis consisting of such rows. Each has at most three nonzero pair coordinates, so the union of pair supports of all mixed rows has size <=3h. There are r>=s-3h untouched pair directions.

For any untouched pair v_i, each of the 2e vectors -e_j+v_i and -e_j-v_i is a difference in A-A but not a sum in A+A. To see the latter, an equality -e_j+/-v_i=a+b gives a mixed row with nonzero E coefficient (the summands of A never have negative E sign). If the coefficient on v_i cancels, one of a,b equals the same signed v_i and cancellation would say -e_j is the other member of A, impossible. Otherwise the mixed row touches v_i, impossible by definition. These 2er difference-only values are all distinct: equality with another such value either has the same E point and gives equality of the signed pair vectors, or gives a mixed relation. In the latter case the pair coefficient cannot cancel unless the signed pair vectors coincide, in which case the E points coincide too.

Every sum-exclusive value belongs to E+E, since F=-F makes F+F and E+F subsets of A-A. Thus the MSTD condition gives 2er<e(e+1)/2 and 4r<e+1. Combine r>=s-3h, h<=s+e-d, k=2s+e+z:

    3d < 2s + (13/4)e + 1/4
       = k+(9/4)e-z+1/4.

This proves (4). It uses the actual linear rank, not a Freiman-model assumption or a restriction on projection multiplicities. Only mixed relations are needed; pure symmetric-pair relations need not be charged.

## 5. Largest negative group and the asymptotic dimension constant

Use the earlier exact d<=floor(k/2) result and suppose d>=0.44k (otherwise our target bound is trivial). Put alpha=m/k. Then for sufficiently large k, 0.49<=alpha<=0.56; in fact alpha>=1/2-1/k. If A is MSTD, (3) implies

    sum_j s_j^2 >= k^2/2 - m^2 - O(k^(9/5)).

Since sum_j s_j<=m and alpha<=0.56, the right side exceeds m^2/2 for all sufficiently large k. Therefore the largest negative group has size s>m/2. All other negative groups have total <=m-s, so

    s^2+(m-s)^2 >= k^2/2-m^2-O(k^(9/5)),
    (2s-m)^2 >= k^2-3m^2-O(k^(9/5)).

The radicand 1-3alpha^2 is uniformly positive for alpha<=0.56. Hence

    2s >= m+k sqrt(1-3alpha^2)-O(k^(4/5)).                      (5)

This largest group is a subset of w-B. Pair each of its s points with the corresponding distinct basis point e_i, giving s disjoint antipodal pairs around w/2 in A; disjointness uses C intersect B empty. Translate that center to zero and include all additional antipodal pairs in F. The unmatched count e then satisfies e<=k-2s. Apply (4) and (5):

    d/k <= 1/3 + (3/4)(1-alpha-sqrt(1-3alpha^2)) + O(k^(-1/5)).
    
But d=k-m-1, so rearrange to

    9 sqrt(1-3alpha^2) <= 1+3alpha + O(k^(-1/5)).

On the displayed alpha range the left-minus-right function is strictly decreasing with derivative <=-3. Its zero is the positive root of 126alpha^2+3alpha-40=0,

    alpha_0=(sqrt(2241)-1)/84=0.551657160883... .

Therefore alpha>=alpha_0-O(k^(-1/5)), giving d<= (1-alpha_0) k+O(k^(4/5)), as claimed. The exact Freiman-pattern bridge in affine-half-agent144.md applies, so this bounds D(k) for the original counting problem. No asymptotic constant was inferred from finite experiments.

## 6. Verification and status

The prior exact half theorem (blob 7c20238397049e8ce6b52ecc4872d292c0f691ea) is used only for the convenient lower bound on alpha; the new decomposition and mixed-row bound are independently proved above. Local exact checker ../sims/check_mstd_stability144.py passed 3,865 translated-simplex partitions and 181 mixed-rank configurations (including Conway's centered positive control). It tests all local codegree bounds, residual estimates, exact cross class counts, overlap bounds, mixed-row rank, untouched-pair distinctness and the final finite lower bound. ../sims/MSTDStability144.lean contains three strict Lean 4.36.0-rc2 kernel arithmetic lemmas (mixed rank charge, exact half-dimension step, and largest squared-mass condition); local --trust=0 --error=hasSorry -DwarningAsError=true passed, standard axioms only. This is not a full formalization of the combinatorial/analytic proof. Source: Nathanson (2017), P4, arXiv:1609.01700. Novelty is scoped, independent proof-level review pending. No new complete-original solution or count increment.
