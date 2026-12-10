# Two-sheeted clique covers: all-order sparse-sign theorem and exact small-order census (Agent 79)

2026-12-10; research on Borbényi–Csikvári, arXiv:2006.16815v1 / DOI 10.22108/toc.2020.123763.1742, Conjecture 1.1(a). This is an author-level partial theorem, not an internally verified complete original resolution. Independent review and scoped novelty remain pending. The source's pressure inequality for even d is implied by coefficientwise comparison with a clique union; the latter is stronger.

Write q_n(z)=Z_{K_n}(z)=sum_k m_k(K_n) z^k, and let G_s be the two-sheeted lift of K_n with one sign s_ij in {+1,-1} per base edge. The vertices are (i,e), e in {0,1}; between distinct fibers i,j, use the two parallel edges for +1 and two crossed edges for -1. Relabeling sheets at a vertex (gauge switching) changes all its incident signs and preserves the lifted graph.

**Theorem.** For every n>=3, if the negative edges can be made into a matching or a star by gauge switching, then every coefficient of Z_{G_s}-q_n^2 strictly below degree n is nonnegative. For odd n the entire polynomial is coefficientwise nonnegative (the degree-n baseline coefficient is zero). Moreover, for n=3,5,7,9 the entire polynomial is coefficientwise nonnegative for EVERY signing, with equality only for the balanced signing (gauge-equivalent to all positive). For every n>=5 and arbitrary signing, the coefficients through degree five of the difference are nonnegative. In particular these results prove the all-activity even-degree pressure comparison for the stated classes of two-sheeted covers, without any restriction on activity.

## 1. A weighted matching-count lemma for near-cliques

Let F be any simple graph on t vertices obtained from K_t by deleting c<=t/2 edges (not required disjoint), with matching counts A_i and polynomial A. Put b_i=(t-2i)! A_i for 0<=i<=floor(t/2); extend by zero outside this interval. If t>=3, all these b_i are positive: for a uniformly random i-matching of K_t the probability of containing a given missing edge is i/M, M=binom(t,2), so the probability p_i of avoiding all missing edges is at least 1-ci/M>0. Cases t=0,1,2 are immediate (including the possibly zero final coefficient for an edgeless two-vertex graph).

For i<floor(t/2), choose a uniform i-matching of F, and let d_i be the expected fraction of missing edges among pairs of its t-2i unmatched vertices. Counting extensions to (i+1)-matchings gives exactly

    b_(i+1)/b_i = (1-d_i)/(2(i+1)).

For each missing edge uv, the number of i-matchings leaving u,v free is at most the number in K_(t-2). Relative to K_t the latter ratio is binom(t-2i,2)/M, by the uniformity of the unmatched vertex set. Dividing by p_i and summing over the missing edges yields

    0 <= d_i <= c/(M p_i) <= c/(M-ci) <= 1/(t-1-i).

For i<=floor(t/2)-2, the last expression is <=1/(i+2). Therefore

    1/(2(i+2)) <= b_(i+1)/b_i <= 1/(2(i+1)).

Together with the upper bound at i+1, this proves b_i is log-concave with interval support. More generally, if b^(1), b^(2) arise from TWO possibly different such graphs of equal order t, then b^(1)_i b^(2)_j increases when i<j-1 are replaced by i+1,j-1: the lower bound for the first ratio is 1/(2(i+2)), and the upper bound for b^(2)_j/b^(2)_(j-1) is 1/(2j). This mixed form is useful below. The same monotonicity holds for the symmetrized product, including zero weights outside the support.

## 2. A signed correlation lemma with only one possible negative coefficient

Add one universal vertex to F to obtain polynomial B, or two universal-to-F vertices not adjacent to each other to obtain polynomial C. Let D=t-2z(d/dz), so

    B=A+z D A,
    C=A+2z D A+z^2 D(D-1) A.

These identities follow by marking one unmatched vertex, or an ordered pair of distinct unmatched vertices, in the original matching of F. Consequently

    T=B^2-CA=z^2[(DA)^2-A D(D-1)A].

For k>=0 and r=t-k, symmetrizing i,j in the coefficient of degree k+2 gives

    [z^(k+2)] T = sum_(i+j=k) A_i A_j [r - 2(i-j)^2].

Indeed, putting p=t-2i and q=t-2j, the symmetrized bracket is pq-(p(p-1)+q(q-1))/2=(p+q)/2-(p-q)^2/2=r-2(i-j)^2.

For r>=2, the weights in this sum are proportional to

    binom(2r,p) b_i b_j,
    p+q=2r, p == t (mod 2), i=(t-p)/2, j=(t-q)/2.

Extend the b weights by zero when indices are invalid. The symmetric product b_i b_j is nonincreasing with |p-r| by Section 1. The parity-conditioned binomial weights binom(2r,p) have expectation of (p-r)^2 exactly r/2: the ordinary binomial mean/variance are r and r/2, and the alternating sums of 1,p,p(p-1) vanish, since (1+x)^(2r) and its first two derivatives vanish at x=-1. Thus each parity has exactly half of each of these first three moment sums. Reweighting by a nonnegative function decreasing with |p-r| cannot increase the squared deviation. Explicitly, the covariance of increasing f and decreasing g is (1/2) E[(f(X)-f(Y))(g(X)-g(Y))]<=0 for independent X,Y under the parity-conditioned distribution. If the total reweighting is zero, the target coefficient is zero. This proves nonnegativity for r>=2.

For r=1, if t is odd then only p=q=1 is possible and the bracket equals 1. If t is even then p,q are 0,2 in either order and the bracket is -1. For r=0 the only possible p=q=0 gives zero. If r<0 no terms occur. Hence **T has nonnegative coefficients except possibly degree t+1 when t is even**. The mixed version for two such F_1,F_2 holds with T=B_1 B_2-(C_1 A_2+A_1 C_2)/2: the same coefficient identity uses A^(1)_i A^(2)_j, and the squared deviation permits replacing weights by their symmetrized product, monotone by the mixed ratio bounds above. This proof includes t=0,1,2 directly from the polynomial identity.

## 3. Application: all-order matching signings

Suppose r pairwise vertex-disjoint edges are crossed. Let Z_r be their lift partition function. For an increment from r-1 to r, condition on the chosen crossed edges from the previous r-1 pairs. In a group with two possible cross edges, exactly one, both, or neither may be used. Let a,b,c count these three types, respectively; a+b+c=r-1. There are multinomial(r-1;a,b,c)*2^a choices. Each leaves N=n-a-2b vertices in each sheet; the untouched c groups leave c missing disjoint internal edges per sheet. All surviving vertices from a partially consumed pair are ordinary (their missing-edge partner has been removed from that sheet). The new pair's endpoints are unaffected.

Let Q_(N,c) be the matching polynomial of K_N minus c disjoint edges. For the new pair, before switching the two sheets contribute Q_(N,c)^2. After switching, the four possibilities for chosen new cross edges contribute

    Q_(N,c+1)^2 + 2z Q_(N-1,c)^2 + z^2 Q_(N-2,c)^2.

Since Q_(N,c)=Q_(N,c+1)+zQ_(N-2,c) by deletion of the new pair's original internal edge, the difference equals 2z T with

    A=Q_(N-2,c), B=Q_(N-1,c), C=Q_(N,c+1).

Here F=K_(N-2) minus c disjoint edges has c<=(N-2)/2; its two added vertices are precisely the new pair. Including the conditioned choices,

    Z_r-Z_(r-1) =
      2z sum_(a+b+c=r-1) multinomial(r-1;a,b,c) 2^a z^(a+2b) T.

By Section 2 all possible negative coefficients occur only at total degree (a+2b)+1+(N-1)=n. Summing increments therefore proves [z^k]Z_r >= [z^k]q_n^2 for k<n. For odd n the baseline degree n is zero and Z_r is nonnegative there as well. This is a genuine all-order proof, not an extrapolation from finite computations.

For n>=3 and nonempty matching signing on odd n the pressure inequality is strict at z>0: the first increment already has positive degree-three coefficient n-2 times 2, by the triangle calculation below, and subsequent increments cannot reduce it when 3<n. The n=3 case has positive degree-three coefficient directly.

## 4. Application: all-order star signings

Suppose all negative edges meet a single vertex u. The remaining m=n-1 base vertices form two unmodified K_m sheets. Partition the neighbors of u into a crossed and b parallel neighbors, a+b=m. Count matchings by whether neither, one, or both clones of u are matched. The first two cases have identical polynomials for every a. In the last case, the two chosen neighbors lie in opposite sheets in a^2+b^2 ways and in the same sheet in 2ab ways. Thus exactly

    Z_s-q_n^2 = 2ab z^2 (q_m q_(m-2)-q_(m-1)^2).

The a=1,b=m-1 case is already covered by Section 3 (one crossed edge). Every nontrivial star difference is a positive scalar multiple of that case. The claimed coefficientwise comparison follows for all odd n, and below degree n for even n. If a=0 or b=0 the signing is balanced.

## 5. All signings: exact cycle-collection formula and initial coefficients

A matching of G_s projects onto a degree-at-most-two multigraph on the base, with components isolated vertices, nonempty simple paths, doubled edges, and simple cycles of length >=3. A path has two lifts (choose the sheet at its first endpoint, then successive edges must use opposite sheets at an internal vertex). A doubled edge has one lift. A simple cycle of length l has two lifts if product s_e over its edges equals (-1)^l, otherwise zero. Equivalently its weight is 1+(-1)^l s(C). The signs of paths do not affect their counts.

Let B_j be the neutral polynomial on j labeled base vertices, where paths/doubled edges have the preceding weights and every simple cycle has weight one. Its exact recursion, selecting the component of the least label, is

    B_0=1,
    B_j=sum_(h=1)^j binom(j-1,h-1) b_h B_(j-h),
    b_1=1; b_2=2z+z^2;
    b_h=h! z^(h-1)+(h-1)! z^h/2 (h>=3).

(The b_h here are component polynomials, unrelated to the factorial-weighted coefficients of Section 1.) Expanding each cycle weight and subtracting the all-positive signing, the only surviving terms choose a collection of vertex-disjoint simple unoriented cycles whose total sign is negative. Write N_l for the number of such collections covering l vertices. The exact difference is

    Z_{G_s}-q_n^2 = 2 sum_(l=3)^n (-1)^(l+1) N_l z^l B_(n-l).

This follows term by term: unselected components carry neutral weights; selected cycles contribute product of signs times (-1)^l, which differs from all-positive by -2 precisely for negative total sign.

For l=3, N_3=T_3 is the negative-triangle count. A signing is balanced iff T_3=0: switch all signs from base 0 to positive and then each remaining sign equals its triangle sign with 0. If unbalanced, choose a negative triangle abc. For each other vertex w the product of the four triangle signs on abcw is positive, so among the other three there is at least one negative triangle. These are distinct for distinct w. Hence T_3>=n-2, attained for one crossed edge.

For each 4-set there are 0,2,4 negative triangles. A 4-cycle sign is the product of two triangles sharing its diagonal, so exactly two of the three 4-cycles are negative when there are two negative triangles, and none when all four or none are negative. If a_4 denotes the number of 4-sets with all four triangles negative, summing triangle incidences gives N_4=(n-3)T_3-4a_4. Thus the coefficient of degree four in HALF the difference is

    (n-3)(n-5) T_3+4a_4,

nonnegative for n>=5 and sharp for one crossed edge. Degrees zero through two cancel identically. For degree five use

    [z] B_j=j(j-1),
    [z^2] B_j=binom(j,2)+6binom(j,3)+12binom(j,4).

The last counts one doubled edge, a length-two path, or two disjoint length-one paths. Therefore

    [z^5](Z_{G_s}-q_n^2)/2
    = T_3 [z^2]B_(n-3) - N_4 (n-4)(n-5) + N_5
    >= ((n-4)(n-3)(n^2-11n+31)/2) T_3 + N_5 >=0.

The quadratic has discriminant -3, and the factors are nonnegative for n>=5. In particular every nonbalanced odd clique lift has strict positive degree-three excess, regardless of its signing.

## 6. Exhaustive exact census, n=3,5,7,9

The accompanying self-contained C++17 program [LiftCensus79.cpp](../sims/LiftCensus79.cpp) implements the preceding formula with integers. Gauge all signs from base 0 positive, so the remaining sign pattern is an ordinary simple graph on n-1 labels (negative edges). Enumerate these graphs up to relabeling by starting with the empty graph and adding one vertex joined to each possible subset of existing vertices; canonicalization orders vertices by degree, then tests all permutations within equal-degree blocks, taking the least edge bitmask. Every graph is reached because deleting its last vertex yields a smaller graph, and equal canonical forms occur iff isomorphic. No external graph catalog or heuristic sampling is used. Gauge representatives may still be isomorphic by switching the distinguished base vertex; overcounting cannot omit any lift.

For each vertex subset of size>=3 generate all cycles by fixing the least vertex first and testing permutations of the others with first<last (one orientation per cycle). The recursion over least remaining vertex either excludes it or selects its unique cycle from a subset containing it; hence every collection of pairwise vertex-disjoint cycles is counted exactly once. Its sign is parity of the intersection of its edge bitmask with the negative-edge mask. The neutral B recursion and exact difference then give all coefficients.

n | gauge classes | negative coefficient cases | minimum half-difference coefficients among nonbalanced gauges (degrees 0 through n)
--|--:|--:|--
3 | 2 | 0 | 0,0,0,1
5 | 11 | 0 | 0,0,0,3,0,9
7 | 156 | 0 | 0,0,0,5,40,150,0,225
9 | 12346 | 0 | 0,0,0,7,168,1575,5880,11025,0,11025

All-signing minima are identically zero at each order (all-positive gauge). The sole identically zero difference is the all-positive gauge. These nonbalanced minima are attained by the single-negative-edge case. The n=9 collection counts for degrees 0..9 are 1,0,0,84,378,1512,5880,16740,31563,30016. The exact run took under two seconds locally. Reproduce: g++ -std=c++17 -O3 LiftCensus79.cpp -o lift79; for n in 3 5 7 9; do ./lift79 "$n"; done. All integer counts fit signed 64 bits: the used neutral polys have order<=6 and are bounded by the matching count in K12, and at most 30016 selected collections contribute for any l. Even-order runs n=4,6,8 have negative top coefficients, as expected (not a counterexample to even-degree clause (a)).

## 7. Lean evidence and limits

[EvenCliqueLift79.lean](../sims/EvenCliqueLift79.lean) independently checks the literal 10-vertex K5 lift adjacency, all 64 gauge-fixed sign patterns, all six matching coefficients, simplicity and degree four. Its coefficient evaluator uses the exact vertex-deletion recurrence: either the first vertex is unmatched or choose its matched neighbor and recurse deleting both. Fuel 10 suffices for a list of ten distinct labels; the correctness follows by the matching partition and induction on list length. It also checks the cross-multiplied arithmetic in the ratio bound of Section 1. Lean 4.36.0-rc2, --error=hasSorry, all five named declarations pass using only propext and (for arithmetic) Quot.sound. No native_decide or custom axioms. The general ratio/log-concavity argument and cycle projection/census completeness are conventional proofs here, not claimed fully formalized.

## Remaining questions

The original even-degree statement ranges over ALL finite simple even-regular graphs, and is not solved by these families. Even among two-sheeted covers, all n>=11 arbitrary signings and the coefficientwise one-negative-edge minimum are not established (except for the proven subclasses and initial coefficients). The mixed correlation lemma suggests studying increments on more general sparse sign graphs, but overlap of crossed edges breaks the simple identical-sheet conditioning. The next valuable step is either a global proof for arbitrary signs or a new full original solution, not repeating finite checks already completed.
