# Translated-simplex stability and signed cross-basis bounds for MSTD dimension

Agent144, 2026-12-15. **Author-level partial theorem, Nathanson Problem 4.** This strengthens the unrestricted half-dimension theorem in affine-half-agent144.md. It is not a complete P4 resolution.

## Main theorem

For all sufficiently large finite MSTD sets A of size k in rational or real vector spaces, the affine dimension satisfies

    d < (777/2000) k = 0.3885 k.

Consequently limsup D(k)/k <= 777/2000 for the original fixed-cardinality Freiman exponent. Together with the earlier constructive lower bound, liminf D(k)/k >= 1/5. For all k the separate exact half theorem remains applicable.

The result uses translated-simplex stability, negative-group cross differences, a projected private-support mixed-rank argument, and a signed cross-basis graph of difference values that must be masked by sums. Sections 1–7 prove the earlier 0.419456369... slope; Sections 8–10 strictly strengthen it. All estimates concern arbitrary sets, not just independent fibers or singleton projections.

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

## 5. New differences between negative groups

This section strengthens (3) by counting C-C differences not already included in the basis/cross classes. Let s be the largest negative group size, u the second-largest (zero if there is only one), n the total size of all other negative groups, p the total size of positive sides, and l=m-s. Assume

    3s >= m+p.                                                  (5)

We prove the stronger bound

    Delta >= k^2/2 - m^2 - s^2 - l^2/6 - O(k^(9/5)).             (6)

If no second negative group exists, take u=n=0 and the result follows from (3). Otherwise write S={w-e_i:i in I}, T={z-e_j:j in J} for the largest two groups. Their centers w,z are distinct, since a selected negative translate is entirely removed. Put v=w-z!=0. The differences from S to T contain all vectors

    v+e_j-e_i,  i in I, j in J, i!=j,

distinct before unoriented identification. We exclude those already in basis/cross classes.

For any nonzero shift c, the root set B-B and c+(B-B) have intersection O(b): if c is a root, its expression as a difference of two roots requires a common index, at most 2b possibilities plus zero cases; if c is nonroot, the two nonzero roots cannot cancel and the positive/negative multisets give at most four choices. Thus excluding basis differences costs O(b) candidates, and identifying candidates equal up to sign costs O(b) more (use c=2v). Diagonal i=j costs at most b formal pairs.

A cross difference x-e_h with x in C can mask a candidate if

    x-v=e_h+e_j-e_i.

If x is outside P(v), the right side is not a basis point; its unique negative index i and positive multiset of size two give at most two choices of j,h. Therefore all such x cost O(m). If x is in P(v), the nonzero root e_j-e_i fixes its indices, so masks exactly candidates whose j is an index of C intersect P(v). For opposite cross differences use P(-v), and mask indices i in its index set; all other x cost O(m). These bounds include every C point, including those in negative groups and residual.

Let a,b' be the sizes of the selected positive sides of centers v,-v (zero if the companion block was not selected). The full sizes of C intersect P(v), C intersect P(-v) differ from these selected sizes by O(m/t+t). To justify this, a different positive translate intersects either in at most one point (a root shift fixes the ordered indices); a negative translate intersects either in at most two points (their center difference fixes an unordered basis-sum multiset); the residual has fewer than t points in each positive translate. The possible overlap of the two companions costs at most one point. There are O(m/t) selected blocks. Consequently, after the above masks and diagonal exclusions, at least

    (s-b')_+ (u-a)_+ - O(k^(8/5))

distinct unoriented C-C difference classes are new. Here x_+=max(x,0). Indeed before subtracting the O(k) exceptional masks, the allowed Cartesian pair count is at least the product of the remaining index-set sizes. Replacing full counts by selected counts changes this product by at most O(k(m/t+t))=O(k^(8/5)); any bound below zero is harmless. Condition (5) gives 2(s-b')>=n because b'<=p and n<=m-s-p. In particular s>=b'.

Use these new differences in the lower bound underlying (3), adding twice their count. Retain the positive block imbalance (a-b')^2/2, or zero when absent. Other negative square mass is at most u n. Its effective adverse contribution is therefore bounded above by

    u n - 2(s-b')(u-a)_+ - (a-b')^2/2
      <= a n - (a-b')^2/2
      <= a(l-a-b') - (a-b')^2/2
       = a l - 3a^2/2 - (b')^2/2
      <= l^2/6.

The first inequality uses 2(s-b')>=n, checking u<=a and u>a separately. The second uses a+b'+n<=l. The last follows by completing the square in a: l^2/6-(3/2)(a-l/3)^2-(b')^2/2. This proves (6).

## 6. Stronger mixed-rank theorem via connected components

Use the notation of Section 4 (full symmetric part F, s antipodal pairs, e unpaired points, optional center z, k=2s+e+z). If

    2s >= 3e+1,

then every such MSTD configuration satisfies the stronger rank inequality

    12d < 4k+5e+5.                                              (7)

Choose a basis of h mixed rows as before (norm <=4, at least one E variable). Form the hypergraph on the s+e variables with one hyperedge equal to the support of each basis row. Include isolated variables as singleton components. For any mixed row in the span, its restriction to each component is itself an integer zero relation, since each basis row is contained in one component. No nonzero integer zero relation among the variables can have norm <=2: all variables are nonzero and distinct up to sign, and the space is torsion-free. Thus a mixed row of norm <=4 cannot have nonzero restrictions in two components (their norms would sum to >=6). Every actual short mixed relation is confined to one component.

If component c has s_c pair variables and e_c unpaired variables, for every pair variable v_i in c and E point e_j outside c, both -e_j+v_i and -e_j-v_i are difference-only values. The proof of Section 4 applies verbatim with the mixed relation now impossible because it touches two different components. All these values are distinct: a nontrivial equality of two such values would give a short mixed relation containing the E variable and the pair variable of the first value, unless that pair coefficient canceled, forcing the identical signed pair and then identical E point. Same-E equality is trivial as well. Hence MSTD requires

    sum_c s_c (e-e_c) < e(e+1)/4.                               (8)

Let c* maximize s_c, and put s_c*=s-x, e_c*=e-y. Since sum_c s_c e_c <= (s-x)e, (8) gives x<(e+1)/4. Also all other s_c<=x, so

    sum_c s_c e_c <= (s-x)(e-y)+x y,
    x e + (s-2x)y < e(e+1)/4.

The hypothesis 2s>=3e+1 implies s-2x>=e. Thus x+y<(e+1)/4.

If a component has h_c basis rows, connectedness gives s_c+e_c-1<=3h_c. Indeed replace each hyperedge of at most four vertices by a spanning tree of at most three edges; their union is connected on the component vertices, requiring at least that many minus one edges. For singleton components this holds with h_c=0. Hence h>=h_c* >=(s+e-x-y-1)/3. Combine h+d<=s+e and the previous bound:

    3d <= 2(s+e)+x+y+1
        < k+(5/4)e-z+5/4.

This proves (7). The estimate is independent of the affine-basis decomposition and applies whenever a center has the displayed number of antipodal pairs.

## 7. Intermediate asymptotic slope

Suppose d>=0.415k (otherwise the desired asymptotic bound is trivial). By the exact half bound, alpha=m/k belongs to [0.49,0.585] for sufficiently large k. Put theta=k^2/2-m^2. The MSTD condition and (3) imply

    sum_j s_j^2 >= theta - O(k^(9/5)).

Here theta is a positive constant fraction of k^2, so the largest negative group s exists. The total negative size is <=m-p; hence

    s(m-p) >= theta - O(k^(9/5)),
    s(3s-m-p) >= 3s^2-2ms+theta-O(k^(9/5))
                >= theta-m^2/3-O(k^(9/5)) > 0.

The last step uses alpha<=0.585, so 1/2-(4/3)alpha^2 is bounded below positively. Thus condition (5) holds automatically. Apply (6) and MSTD:

    s^2+(m-s)^2/6 >= k^2/2-m^2-O(k^(9/5)).

Writing beta=s/k, the positive quadratic root gives

    beta >= (alpha+sqrt(21-48alpha^2))/7 - O(k^(-1/5)).         (9)

The radicand is uniformly positive and the other root negative on this alpha range. The displayed lower root is decreasing on the range and at alpha=0.585 exceeds 0.388. In particular beta>3/8 by a fixed margin for large k.

The negative group gives s disjoint antipodal pairs around w/2 by pairing each member of C with its corresponding basis point. After translating, enlarge to the full symmetric part; its pair count is >=s and its unpaired count e<=k-2s. Since s>3k/8 by a fixed margin, 2s>=3(k-2s)+1>=3e+1. Therefore (7) applies:

    d/k <= 1/3 + 5e/(12k) + O(1/k)
         <= 3/4 - (5/6) beta + O(1/k).

Since d=k-m-1, this gives beta <= (6/5)alpha-3/10+O(1/k). Substitute into the quadratic inequality preceding (9) (its left side beta^2+(alpha-beta)^2/6 is increasing for beta>=alpha/7), yielding

    (367/150)alpha^2 - (37/50)alpha - 79/200 >= -O(k^(-1/5)).

The polynomial is strictly increasing with derivative bounded positively on [0.49,0.585]. Its positive root solves 1468alpha^2-444alpha-237=0:

    alpha_0=111/734 + 5 sqrt(993)/367
            = 0.5805436309697... .

Thus alpha>=alpha_0-O(k^(-1/5)), and d<= (1-alpha_0)k+O(k^(4/5)). By the exact Freiman-pattern bridge in affine-half-agent144.md this bounds D(k) for the original counting problem. The earlier 0.448343 bound followed from (3),(4) without the newly counted C-C classes and component charge; it is weaker but remains a valid intermediate result.

## 8. Projected private-support rank

As in Section 4, write the centered symmetric part as F={+/-v_i:1<=i<=s} with possibly zero, and let E={e_j:1<=j<=e} be the unpaired points. Write d=dim span(F union E) and t=dim span(E). Here e denotes a cardinality; e_j denotes an unpaired vector, not a basis coordinate unit. If e>=2 and A is MSTD, we prove

    10t > 10d-6s-(e+1).                                      (10)

A mixed row is an integer linear relation of l1 norm <=4 with nonzero E coefficient vector. Join pair index i to unpaired index j if any such row has both corresponding coefficients nonzero. Let H be this bipartite graph. Every missing edge (i,j) produces two difference-only values -e_j+v_i and -e_j-v_i, and all values obtained from missing edges are distinct. Indeed a sum representation yields a mixed row containing j and i, unless the coefficient of v_i cancels, which would force -e_j in A. In an equality between two candidates, equal j forces equality of the signed pair vectors; distinct j gives a mixed relation containing the first j and i, unless its pair coefficient cancels, which then forces equality of the two E points. This uses that all the variables are nonzero and distinct up to sign. Since every sum-only value belongs to E+E, MSTD gives

    4(se-|H|) < e(e+1).                                       (11)

Project all mixed rows onto their pair coordinates and take a basis of nonzero actual projected rows, of rank h. Their evaluated pair combinations lie in span(E), so h <= s-(d-t), by the rank-nullity theorem applied modulo span(E). The argument works over the reals as the rank of integer rows is independent of the field extension from Q to R.

Let r be the number of pair columns untouched by this basis, P the number of private columns (occurring in exactly one basis row), and q the number of basis rows with three private columns. Each basis row has l1 norm at most three. Counting support incidences yields

    2(s-r)-P <= 3h,    P <= 2h+q,    2s <= 2r+5h+q.

In a row with three private columns, its entries are all +/-1. Every actual projected row touching any one of these columns has all three private entries proportional to that row by a common nonzero integer (its coefficient in the basis expansion). The norm budget forces this integer to be +/-1, with no additional pair support. The mixed row then has exactly one E coefficient, equal to +/-1, so that E variable is determined up to sign by the three pair vectors and their fixed relative signs. The E vectors are distinct up to sign. Thus each of the 3q private columns of those rows has at most one neighbor in H, and untouched columns have none. The sets of columns are disjoint, giving

    er+3(e-1)q <= se-|H| < e(e+1)/4.

For e>=2, 6(e-1)/e>=3>=1, hence 2r+q<(e+1)/2. Combining this with the incidence bound and h<=s-d+t proves (10). This is a private-support rank estimate rather than the earlier whole-component estimate; no giant mixed component is required. With k=2s+e+z, z in {0,1}, it gives t>d-3k/10+e/5-1/10. The case e<=1 already gives d<=k/3+O(1) from (4); e=0 cannot be MSTD.

## 9. Signed cross-basis graph and masking bound

Select any linear basis from the s+e variables, with a pair variables and b unpaired variables, a+b=d. Let h=s+e-d be the number of nonbasis variables. For these coordinates let P and Q be the first and second blocks of basis directions (sizes a and b), and write U_P,U_Q for their signed coordinate units. Use the signed target set

    C = U_P+U_Q.

There are exactly 2ab distinct actual difference candidates +/-u_i-u_j where i belongs to P and j belongs to Q. Each is in A-A; exactly one member of each sign class in C has negative Q sign. No candidate can be a sum of two basis points of A (even allowing zero), because the unpaired basis point's negative is absent.

We prove at most

    h^2/4+O(h^(3/2)+h)                                      (12)

of these candidates can be sums of A, with an absolute constant independent of the dimension. All nonbasis variables are nonzero, distinct up to sign, and different from any signed basis unit. For an upper bound we may allow both signs of every nonbasis variable. A target represented by one such variable x and one signed basis unit has a representation x=target-unit with support size <=3. Cancellation of a target index would leave a signed basis unit, which is excluded. Thus both target indices lie in the support of x, so only an absolute number of target classes can be represented per x. A zero summand or twice a nonbasis variable gives at most one target class per sign class. Together these cases contribute O(h).

For two distinct nonbasis variables x,y, use the graph G on their sign classes, with an edge if x+y or x-y belongs to C, allowing either representative; the condition is independent of representatives. Each edge represents at most one candidate sign class except if BOTH x+y,x-y belong to C. Call the latter simultaneous edges.

In each coordinate block of a simultaneous edge, x+y and x-y are signed units. If their indices agree, one endpoint has a signed unit in that block and the other zero. If their indices differ, each endpoint has two half-unit coordinates, with the same support, and given either endpoint the other has at most two possible patterns. Both blocks cannot be of the first type: the two endpoints would then be either two signed basis units or one zero. If both blocks are of the second type, for fixed x there are at most four possible y. If exactly one block is of the second type, charge the edge to its endpoint with a nonzero unit in the first-type block; its partner has zero there and at most two choices of pattern in the other block. For each endpoint, the type of the two blocks in any such edge is fixed by its own pattern. Hence there are at most 4h simultaneous edges, sufficient for (12).

Call an edge exceptional if, after choosing representatives with x-y in C, the complementary x+y has zero P or zero Q projection. Such an edge cannot be simultaneous, so the exceptional property is independent of the chosen representatives. For P-exceptional edges the P coordinates of the two endpoints are opposite half-units at a common index. Group vertices with P coordinate a signed half-unit by that index, and normalize representatives so their P coordinate is the positive half-unit. Within each group the Q coordinates are distinct (the full sign classes are distinct), and any P-exceptional edge now requires the sum of the two Q coordinates to be a signed unit. In a graph of distinct vectors where two are adjacent only if their sum is a signed unit, two distinct endpoints have at most two common neighbors: their difference is a nonzero difference of signed units, with at most two ordered representations. Counting wedges and using Cauchy-Schwarz, on n vertices this bounds the number of edges by O(n^(3/2)+n). Summing over the disjoint groups gives O(h^(3/2)+h) P-exceptional edges; the Q-exceptional case is identical.

Remove all exceptional edges. Fix an edge, choosing x-y in C. For each common neighbor z orient z so x-z lies in C. Then y-z=(x-z)-(x-y) cannot lie in C: in either coordinate block a difference of two signed units has even integer coordinate sum, whereas a signed unit has odd sum. Thus y+z belongs to C. We have

    x+y = (x-z)+(y+z).

By nonexceptionality, both block projections of x+y are nonzero. Each has at most two ordered decompositions into signed units (two if distinct indices, one if a doubled unit, none otherwise). Hence there are at most four possibilities for x-z and at most four common neighbors, even before deleting exceptional edges at the other two sides. In the remaining graph with g edges, for each edge ij we have deg(i)+deg(j)<=h+4 by union and intersection of their neighborhoods. Summing and applying Cauchy-Schwarz,

    4g^2/h <= sum_i deg(i)^2 <= (h+4)g,

so g<=h(h+4)/4 (empty graph and h=0 are immediate). Adding the exceptional and simultaneous counts, together with the one-variable cases, proves (12).

Since sum-only values belong to E+E and number at most e(e+1)/2, the MSTD condition and the distinct 2ab difference candidates now imply

    ab <= h^2/8+e^2/4+O(k^(3/2)+k).                           (13)

This inequality holds for every linear basis selected from the pair and unpaired variables.

## 10. Stronger final slope via balanced basis selection

Set c=777/2000 and suppose d>=ck along arbitrarily large MSTD sets. As before alpha=m/k belongs to [0.49,1-c] for large k. The proof of (5) in Section 7 works throughout this larger range: 1/2-4alpha^2/3 is bounded positively since (1-c)^2=(1223/2000)^2<3/8. Thus (6) and the quadratic bound (9) hold here as well. The other quadratic root is negative and 21-48alpha^2 is bounded positively. The lower bound (9) is decreasing on this range. Put x0=3263/10000. Direct rational arithmetic gives

    21-48(1-c)^2 > ((7/2)(1-x0)-(1-c))^2,

and the expression being squared on the right is positive. Hence for sufficiently large k the largest negative group size s0 satisfies 2s0>(1-x0)k. Choose the center of that group, translate, and use the full symmetric part with s>=s0 pairs and e unpaired. Then x=e/k<=x0. Moreover the span of the pair variables has dimension >=s0-1: the s0 distinct original affine basis points in these pairs were affinely independent, and translating all by their common center leaves their linear span of dimension at least s0-1. Thus the pair span rank exceeds d/2 for large k by the exact half bound, since (1-x0)/2>1/4.

Let t=rank(E). We may choose a linear basis of the whole span with exactly b=min(t,floor(d/2)) unpaired variables. Indeed the maximum feasible number of unpaired variables is t (extend an E basis), and the minimum is d-rank(F)<=floor(d/2). Starting at the maximum, whenever the count exceeds the minimum a pair variable lies outside the span of current pair basis members; its expansion involves some unpaired basis member with nonzero coefficient, and exchanging gives a basis with one fewer unpaired variable. Repetition attains the desired integer.

Use (10), as e<=1 is already impossible here for large k. Define L(x)=c-3/10+x/5. Since x<=x0, L(x)<c/2. Then b/k>=L(x)-O(1/k), and b<=d/2. The function b(d-b) is increasing up to d/2; with d>=ck this yields

    ab/k^2 >= L(x)(c-L(x))-O(1/k).
    h/k = (s+e-d)/k <= 1/2+x/2-c.

Insert these into (13) and divide by k^2:

    L(x)(c-L(x)) - (1/2+x/2-c)^2/8 - x^2/4 <= O(k^(-1/2)).

The left side is a concave quadratic in x. Its minimum on [0,x0] is at an endpoint, and the two exact values are

    x=0:       799871/32000000
    x=x0:      3729767/80000000000.

Both are strictly positive. This contradicts the vanishing right side, proving d<0.3885k for all sufficiently large k. The implication for D(k) again follows from the exact Freiman-pattern bridge in affine-half-agent144.md.

## 11. Verification and status

The prior exact half theorem (blob 7c20238397049e8ce6b52ecc4872d292c0f691ea) is used for the convenient range of alpha and comparison with the pair rank. Local exact checker ../sims/check_mstd_stability144.py passed 3,865 translated-simplex partitions and 181 mixed-rank configurations. New ../sims/check_mstd_signed144.py passed 121 projected-rank configurations (including Conway's centered control), 1,202 signed graphs with exact edge, exceptional, simultaneous and codegree accounting, and exact rational endpoint checks. ../sims/MSTDStability144.lean has eight strict Lean 4.36.0-rc2 kernel arithmetic lemmas (including projected rank and integer-scaled endpoint inequalities), checked locally with --trust=0 --error=hasSorry -DwarningAsError=true; standard axioms only. This is not a full formalization of the combinatorial proof. Source: Nathanson (2017), P4, arXiv:1609.01700. Novelty is scoped, independent proof-level review pending. No new complete-original solution or count increment.
