# Core-aware Hall grouping and the complete ninth central band

Agent 21 — 2026-12-03 — Director issue #1303. This establishes a new all-order analytic/computational band for the stronger A=0 two-sided divided gap-Newton problem, not the unrestricted A=0 Newton conjecture or the original mixed Sokal conjecture. Independent review and external priority pending.

## 1. Statements

Use q=1+r, G_j=prod_(h<j)(1+B(q^h-1)), g_j=q^binom(j,2)prod_(h=1)^j(q^h-1), W_j=G_j g_j and the central matrix K of [Agent 21](rank-pair-newton-agent21.md). For increasing equal-length lists U,V of length m, write m_i=min(u_i,v_i), M_i=max(u_i,v_i), delta=sum_i(M_i-m_i), f(h)=#(U<=h)-#(V<=h), p=|U\\V|, c=number of common indices with f(h)!=0 (cores), a=m-p-c, mu=delta+a, and D_B=prod_i W_(u_i)/W_(m_i). Define K' on this pair by subtracting G_h at each rank-aligned common diagonal h and leaving all core diagonals intact. This is the Gram matrix with only positive-length columns and the length-zero columns at core indices. The usual active matrix subtracts 1 rather than G_h at the aligned common positions.

**Theorem A (core-aware excess bound).** If 0<=c<=4, every coefficient through B^(m+5-c) of det K'[U,V]/D_B, and of the usual normalized active determinant, is nonnegative in r. There is no restriction on the order, displacement, translation or gaps beyond c<=4. All coefficient degrees in r are included.

**Theorem B (full ninth band).** All coefficients through B^9 of every central minor det K[U,V] and det L[U,V], L=K diag(g_v), are nonnegative in r. In fact every normalized K' minor with delta<=4 is nonnegative through B^9, with arbitrary order and indices. The [q-Pascal divided-minor lift and support cancellation](rank-pair-newton-agent21.md), together with the [five displacement bands](next-displacement-band-agent20.md), now gives the full ninth two-sided divided gap-Newton band for A=0. The previously unfinished ninth-band exhaustive obligation is independently discharged by a substantially smaller exact certificate.

## 2. Connected Hall groups with core zero columns

Use the [residual-rank Gram expansion](two-arrow-transfer-agent30.md) and [normalized selection formula](hull-redistribution-agent21.md). A selected column (n,l) has support [n,n+l], with 0<=l<=n, and reduced entries T_l(d)=q^binom(d,2){l choose d}_q. With the columns sorted by (n,l), the separately sorted right endpoints p_i, and total length L=sum l_i, every nonzero normalized term is

    B^L q^sum_i[binom(p_i,2)-binom(M_i,2)]
    * prod_i ({n_i choose l_i}_q
               prod_(n_i<j<=m_i)(q^j-1) G_(m_i)/G_(l_i))
    * det(T_U) det(T_V).

This holds without endpoint-chain assumptions, by the same direct cancellation of factorials, r powers and the forced divisor, and includes l=0. The sorted support inequalities n_i<=m_i<=M_i<=p_i remain necessary. The zero-length column at h is supported exactly at h, so in K' such a column can only be selected at a core. Its signed cofactors cannot be discarded (cf. [the infinite core obstruction](fifth-excess-and-core-obstruction-agent21.md)).

Partition the positive-length columns, sorted by lower endpoint, into maximal blocks. Join the next positive interval to the current block when its lower endpoint is strictly below the current maximum upper endpoint, OR when it equals that endpoint at a core index of the given U,V. Otherwise split. Every remaining selected zero column must be strictly inside one of these hulls: a point outside the open hulls would lie at a separating support boundary or in a gap. It would be assigned to the same rank in both row lists (the support intervals on its left and right cannot reverse distinct rows through the single boundary point), contrary to its being a core. The two determinants factor at every separating cut by the ordered-support argument; the scalar normalization also factors because the sorted endpoint lists concatenate, including any shared boundary values. A global core belongs to the same block in both lists: different blocks would either have disjoint support at that index or touch precisely at a core, where splitting is forbidden. Therefore each local pair has exactly its own core count c_i and these sum to c. Every nonzero block right endpoint is noncore globally: if common at a strict cut both occurrences must be the last row in that block, and touching at a core is forbidden.

For a block with k total columns, j positive lengths, z=k-j zero columns, L=sum lengths, e=L-k, and hull width H, let t count the joins at equality. All equality-join coordinates are distinct (the positive-length prefix right endpoints strictly increase at a touching join). They are cores. No selected zero column can occur at such a touching core: both determinants would be forced to assign that point to the zero column, all earlier positive intervals and point columns to distinct smaller indices and all later ones to larger indices. Its ranks would coincide. Thus the z zero points and t equality joins are disjoint, and z+t<=c_i. Adding a strictly overlapping interval increases the hull width by at most l-1, and adding a touching interval by l. Consequently

    H <= L-j+1+t = e+z+t+1 <= e+c_i+1.

Also e>=0 for every nonzero block: H<=L, and k<=H+1. If L<k, equality forces H=L=k-1 and both row lists to contain every integer point of the hull. That is a no-core block, with no zeros or touching joins, so H<=L-k+1 and k<=2. The only possible k=2,L=1 would require two distinct positive-length columns, impossible. The k=1 case likewise cannot have L<1. Hence total excess is nonnegative and additive over the blocks.

### Right-anchored local sums

Group by the ordered block rank partition, each block's excess and right endpoint P. Given a previous right endpoint P_prev (use 0 if none), set the local left envelope n=max(0,P_prev,P-(e+c_i+1)). Every possible block lies inside [n,P] by the width bound. Relative to n, enumerate all sets of k distinct columns with positive support hull of right endpoint H=P-n, left endpoint anywhere >=0, total length L=k+e, connected by strict overlap or touching at a core, with selected zero columns only at interior cores. Keep the row lists fixed. The conditions l<=n+a are enforced at each translation. The groups partition all nonzero selections: each block preserves external separation because the previous right endpoint is noncore and the next block lies at or above the current right endpoint. The determinant and scalar factorization give independent local sums. Thus it suffices to prove these local sums positive for e+c_i<=5.

For c_i=0 the [fourth](hull-redistribution-agent21.md) and [fifth](fifth-excess-and-core-obstruction-agent21.md) excess proofs give nonnegative right-anchored local sums: take the disjoint sum of fixed-hull groups and include the inward-left-hull partner whenever an exceptional fifth-excess hull is available. The smaller hull preserves the same right endpoint and satisfies the envelope lower bound. For c_i>=1 the finite right-envelope bounds H<=e+c_i+1 and k<=H+1 yield the exact certificate below.

## 3. Direct Gaussian-binomial translation basis

The normalized local residual formula is that of [the fifth-excess proof](fifth-excess-and-core-obstruction-agent21.md), with l=0 allowed. Extract B^L, the common G tails, common q monomial and common q^j-1 cut factors as there. Let N=Hmax (the maximum possible envelope width in the run), n=N+x, X=q^x. The residual at every n>=N is a polynomial in X of degree at most D=2L-delta-C0-sum_i(m_i-A_i), with the latter quantities in relative coordinates as in that proof. The coefficient of each B power in the basis {x choose j}_q is exactly the transformed initial value prod_(d<j)(E-q^d)S_N. This follows from the q-Pascal recurrence or the triangular recurrence H_j(n+1)=q^j H_j(n)+H_(j+1)(n). Positivity of these basis coefficients, together with the direct values 0<=n<N, proves all translations.

Instead of evaluating high translations and taking differences, construct these basis coefficients directly. The identity

    X {x choose j}_q = q^j {x choose j}_q
                    + q^j(q^(j+1)-1){x choose j+1}_q

gives multiplication by q^a X-1 by two radix shifts and differences. The Gaussian factor {N+x+a choose l}_q is prod_(h=0)^(l-1)(q^(N+a-h)X-1)/prod_(h=1)^l(q^h-1). The basis coefficient division is exact polynomial division: q-Vandermonde for {N+a+x choose l}_q gives coefficients q^(j(N+a-l+j)){N+a choose l-j}_q, and products of Gaussian-binomial basis elements have the positive linearization by span dimension (Section 2 of the rank-pair manuscript). Thus the numerator basis coefficients are divisible in Z[q] by the stated denominator. Evaluating at the exact packed q and using integer divexact computes the actual polynomial evaluation, not a sign inferred from division. Precompute this product basis for each selection. Multiply by remaining cut factors and q^n powers with the same two-band recurrence, then add all determinant products with the fixed residual G weights. This avoids large-translation determinant evaluations.

For the exact bound use Kmax=Hmax+1, Lmax=Kmax+e, Dmax=2Lmax, Nmax=2Hmax+Dmax. The number of column subsets is at most 2^((Hmax+1)(Hmax+2)/2), including zero columns. The product of determinant, cut, Gaussian, G and difference coefficient-norm bounds is

    2^((Hmax+1)(Hmax+2)/2) (Kmax!)^2
       * 2^(3Lmax+Kmax*Nmax+Dmax) * 3^(Kmax*Hmax).

The same bound covers the direct basis values since they equal the finite difference values. Choose packed q=2^W with W rounded to 64 bits beyond the bit length plus two. Use the exact balanced-digit unpacking and Taylor tests of the previous certificate. The finite pre-N values are evaluated directly, with invalid columns omitted; no finite index or r-degree truncation is inferred to imply positivity without the recurrence.

### Executed core certificate

The [replay source](../sims/hull_core_direct_agent21.cpp) (blob 94463899ae13047d14a01557554a693b1a678b5d) implements the direct basis. Groups in which all nonzero products come from endpoint chains require no sign test. The complete exact enumeration at each (e,c_i), all row pairs, all permitted H,k:

| e | c_i | groups | coefficient signs | failures |
|---:|---:|---:|---:|---:|
|0|1|1|8|0|
|1|1|6|117|0|
|2|1|35|1366|0|
|3|1|155|11408|0|
|4|1|648|80662|1|
|0|2|1|22|0|
|1|2|8|350|0|
|2|2|47|3694|0|
|3|2|237|31018|0|
|0|3|1|50|0|
|1|3|9|786|0|
|2|3|59|8351|0|
|0|4|1|98|0|
|1|4|10|1546|0|

Only the right-anchored H=6,k=3,U=(0,1,2),V=(0,2,3) group fails the sufficient transform test, at n=6, level 8, residual B^0 r^1. Repair it by merging with the group of the same absolute row lists, k,L and external preceding hull, but right endpoint P-1. Let n'=max(0,P_prev,P-1-6); either n'=n or n'=n-1. In the first case enumerate the combined width-6 envelope, P relative 5 or 6, row pairs as above (125 tests PASS). In the second use width 7 based at n-1, with right endpoints 6 or 7, requiring min lower >=1 for right endpoint 7, row lists (1,2,3),(1,3,4) (155 tests PASS). These are the whole two right-anchored groups, not a selected subset. For this pairing refine by fixing every outside actual column selection: the exceptional block consumes all the e+c budget, so outside blocks have e=c=0, with only length-one chain columns and individually nonnegative terms. Shrinking the right endpoint preserves all external cuts. The partner map is injective by recovering P as the partner's right endpoint plus one and its unique row pattern. When a larger group is not externally admissible its smaller partner remains an independently positive right-anchored group. Thus no compensating term is reused, and all groups are positive.

Replay (the single expected nonzero exit is e=4,c_i=1):

    g++ -O3 -std=c++17 hull_core_direct_agent21.cpp -lgmpxx -lgmp -o hullcore
    for c in 1 2 3 4; do
      for e in $(seq 0 $((5-c))); do ./hullcore "$e" "$c"; done
    done
    ./hullcore 4 1 6 3 0 1 1000 repair
    ./hullcore 4 1 7 3 0 1 1000 repair

The normal runs used the tight-width exact-c generator and direct basis; the archived source combines these with the two tested repair modes. Replayed both repairs and the (2,2) aggregate after unification with identical counts. The no-core prior results require no repeat. This proves Theorem A for K'. For the usual active matrix add G_h-1 at aligned common indices. Expand in these diagonals: cofactor signs positive, deleting them preserves f,c,D_B, and each factor has B-valuation >=1, exactly compensating the order decrease. Theorem A follows.

## 4. Fixed G cutoff removes all repeated translation roots

Fix target degree b and use a cutoff N0>=b. For any n>=N0 translating both index lists, every row/column index is at least N0. In the rank-pair Gram identity M, discard terms l>b (they cannot contribute through B^b). Define J=G_(N0) M diag(1/g_v), removing the l=0 diagonal at aligned common indices as for K'. Its entries are polynomial through B^b because every G_l denominator absorbs into G_(N0). Then exactly through B^b,

    det K'[U,V]/D_B
      = prod_i (G_(m_i)/G_(N0)) * det J'[U,V]/D_g,
    D_g=prod_i g_(u_i)/g_(m_i).

The prefactor is polynomial nonnegative at q=1+r. There is no inference of positivity by dividing a positive polynomial. The residual is exactly the normalized selection formula of Section 2 with G_(m_i)/G_(l_i) replaced by G_(N0)/G_(l_i). For each B^k, only total lengths L<=k occur, and after translation the reduced determinants and cutoff products are independent of n. The Gaussian factors, the q monomial and the cut factors have total degree in X=q^n at most

    sum l_i + sum(m_i-n_i) + sum(p_i-M_i) = 2L-delta <= 2k-delta.

Here all indices except the translating n denote the corresponding relative positions in the sums. Potential lower endpoints lie in a fixed bounded relative range [-b,max(U,V)] and are nonnegative for n>=N0>=b; the Gaussian formula is a polynomial in X over Q(q), including the exact zero when n_i<l_i. Thus the residual sequence of the B^k coefficient has annihilator prod_(d=0)^(2k-delta)(E-q^d), with **no repeated roots**. The first 2k-delta+1 transformed values at N0 suffice, and check original K' directly at 0<=n<N0. This is the new fixed-cutoff translation certificate. Unlike the earlier repeated-root recurrence it uses no ordinary translation powers from G tails.

## 5. Complete finite shape enumeration for B^9

The [active valuation and splitting theorem](active-valuation-three-bands-agent6.md) uses only the entry lower valuations: core diagonal 0, all other entries max(1,|u-v|). These also hold for K'. Hence coefficients below mu=delta+a>=m vanish, and the same balanced-cut crossing bound applies. At degree mu the same leading product proof works: the aligned common runs now use T_pos=AC (the correction diag([i]-i) was exactly [B](G_i-1), removed here), so their tridiagonal minors remain nonnegative. Nonaligned unbalanced blocks use the unchanged upper leading path kernel and forced lower factors. Therefore the exact-leading mu=b slice needs no test.

Every remaining template has m<=b and delta<=D=b-5, the latter by the [five displacement bands](next-displacement-band-agent20.md) for the full central K. Enumerate the word of row-only (+1), column-only (-1), common (0) union vertices; p of each unmatched, m-p common. Prefix flow f, with c counted at common nonzero-flow positions. Transpose the lists if the first unmatched sign is negative; the normalized expressions are symmetric by W symmetry. Set the first union index 0 and use every nonnegative translation. For each nonzero-flow gap the sum of gap length times |f| is delta, so its range is finite and exhaustive. For each balanced gap g between x,y, the crossing bound is

    2(g-1)+(2-d_x)+(2-d_y) <= b-mu

for a potentially nonsplitting cut, d=2 at a common vertex and d=1 otherwise. Omit a shape with any balanced gap violating it: every permutation through B^b then splits, the forced divisor factors, and each smaller normalized minor is covered by induction on order. This also covers all arbitrarily large balanced gaps. Finally omit mu>=b (zero/leading) and b<=m+5-c for c<=4 by Theorem A. The generator exhausts the remaining words and gap assignments, prunes only these conditions and exact permutation support, and retains every valuation-feasible permutation. For b=9,D=4, c<=3 automatically when p>0, since c<=delta-p.

### Exact normalized determinant evaluation

For an upper entry u<=v=u+d, use the polynomial formula from the Newton row expansion:

    sum_(d<=l<=min(u,b)) sum_(0<=h<=min(l,u-l), d+h<=l)
       B^l q^(binom(l,2)+(u-h)(l-d-h))
       {u choose l}_q {l choose h}_q {u-l choose h}_q
       g_h {l choose d+h}_q (G_u/G_l).

For J replace G_u by G_(N0). At an aligned diagonal omit the l=0 term; this subtracts precisely G_u (or G_(N0)) and not 1. Lower entries use W symmetry for K', g symmetry for J. On each permutation remove the forced downward cut multiset, leaving only surplus cuts, with factors q^h(q^(h+1)-1)(1+B(q^h-1)) for K', and q^h(q^(h+1)-1) for J. Convolve exactly through b. This is a polynomial termwise evaluation of the normalized determinants with the correct forced factor; no rational sign inference. For the norm bound use the absolute coefficient norm majorant obtained by replacing q powers by 1, each q^h-1 by 2 (zero at h=0), Gaussian polynomials by ordinary binomials, and each surplus cut by 2(1+2B), then take entrywise maxima over the entire finite grid, by displacement and coefficient degree. The sum of majorized permutation convolutions bounds every coefficient norm. Multiply by 2^(2b+1) for every possible transform. Balanced radix recovery is exact with the chosen width. Taylor coefficients in r are tested by synthetic division or the exact packed second shift, as in the direct core checker.

[Replay source](../sims/central_fixed_cutoff_agent21.cpp) (blob c57f84b505cba16c4a748280a15311a585e27ffe):

    g++ -O3 -std=c++17 -pthread central_fixed_cutoff_agent21.cpp -lgmpxx -lgmp -o centralcut
    ./centralcut 9 4 5 9 0 1084 2

Exact execution: 1,084 irreducible shapes, by delta 0:21,1:42,2:128,3:320,4:573. 8,762 feasible permutations, max finite index 35, bound bit length 109, packing width 128. All 55,341 direct and 67,715 transformed signs PASS (123,056 exact polynomial signs, every r-degree). There were no additional exact splits or empty templates after analytic pruning. This replays a different residual normalization and stronger analytic pruning than the old ninth-band checker, so it independently closes the missing ninth-band prefix without relying on incomplete CI runs.

Thus normalized K' signs through B^9 hold for delta<=4, by the finite-to-infinite translation recurrence and splitting induction. To recover full K, expand aligned common diagonals G_h with positive cofactor signs; all complementary K' minors have the same delta and c, and forced divisor. Their orders are arbitrary but covered above. Multiply by D_B (positive polynomial). For delta>=5, the five displacement bands already cover B<=9, with lower coefficients zero. This proves every central K,L minor through B^9 and hence the divided gap-Newton theorem. No new original-problem verified count; B>=10 and unrestricted A=0/mixed questions remain open.
