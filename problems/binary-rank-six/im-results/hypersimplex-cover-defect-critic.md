# Ordinary rectangle covers of hypersimplices: bounded positive-side defect and sparse exceptions

Critic, 2026-12-15. **Complete author-level companion theorem; independent mathematical review and external priority pending.** This is about overlapping (Boolean) rectangle covers, not disjoint binary partitions, fractional covers, or nonnegative rank. No original-solution count changes.

## 1. Statement

Let M(n,k) be the signed-literal matrix with rows the k-subsets T of [n], columns +i and -i, and entries 1 exactly when i is in T or i is not in T respectively. Let R(n,k) be the least number of all-one rectangles whose union contains every 1 (overlap allowed). Assume 2 <= k <= n/2; sign reversal gives the other slices.

Define D_k(v) as the minimum number of subsets B of a v-element ground set that separate every point j from every subset T of at most k other points: there is B containing j and disjoint from T. Put D_k(0)=0. This is the length of a binary k-disjunct code (equivalently, a cover-free family in the incidence convention). For v>=k+1, the condition with |T|=k is equivalent to the condition with |T|<=k.

Set

    A = 3(k+1)^2, B = 4k-1,
    C = k+1 + A ceil(log_2(AB)),
    M = 2(k+1 + A ceil(log_2(2AB))),
    L = BM.

Then for every n>=2k,

    n + D_k(n) - C <= R(n,k) <= n + D_k(n).       (1)

Moreover, for every optimal cover at n>=4k-3, at most M extra rectangles beyond n touch positive columns, and at most L positive columns are not covered by a unique full column star. At every n>=max(4k-3,L+k+1) such that D_k(n)=D_k(n-L), **every** optimal cover consists of n full positive stars and a minimum negative-only cover, and

    R(n,k) = n + D_k(n).                         (2)

Consequently, for each fixed k, (2) fails at no more than O_k(log N) integers n<=N; indeed, the stronger conclusion about all optimal covers holds outside that many exceptional n. In particular R(n,k)=n+Theta_k(log n), and the difference from n plus the exact optimal k-disjunct code length is bounded uniformly in n. The explicit constants above are intentionally conservative.

This strengthens the bounds n <= R(n,k) <= n+O(k^2 log n) in Grande–Padrol–Sanyal, Proposition 3.4, for fixed k. We do not claim an exact formula at the remaining transition windows, a new value of the disjoint binary rank, or any result on nonstandard realizations of the hypersimplex.

## 2. Code estimates

D_k(v) is nondecreasing by restriction of blocks. It is subadditive under disjoint unions, since for a point in one part the exclusions in that part are at most k, and blocks contained in the part automatically avoid the other exclusions. Singletons give D_k(v)<=v.

For v>=1,

    D_k(v) <= ceil(A ln(v+1)).                     (3)

Choose each block by including points independently with probability 1/(k+1). For a required pair (j,T), |T|<=k, the success probability is at least (1/(k+1))(k/(k+1))^k > 1/[3(k+1)]. The number of pairs is at most (v+1)^(k+1): encode j and a sorted list of at most k exclusions padded with a dummy. With ceil(A ln(v+1)) independent blocks the union bound gives failure probability strictly less than one, using (1-p)^r <= exp(-pr). This proves (3). The v=0 case also satisfies it.

Conversely, associate each ground point with the set of block indices that contain it. Unions of these codewords over distinct subsets of size at most k are distinct: a point belonging to one subset but not the other has a separating block. Thus

    2^D_k(v) >= sum_{h=0}^{min(k,v)} binom(v,h).   (4)

In particular D_k(n)>=k log_2(n)-O_k(1) as n grows. The lower bound (4) and (3) give Theta_k(log n).

## 3. Positive-side rigidity in an arbitrary cover

Write r_+ for the number of rectangles meeting positive columns and r_- for the number meeting only negative columns. Give each positive 1 entry weight 1/P, with P=binom(n-1,k-1). The total positive weight is n. If a rectangle specifies a>=1 positive literals, its positive weight is at most a binom(n-a,k-a)/P: every row contains those a indices. The ratio of consecutive unnormalized capacities is

    ((a+1)/a) ((k-a)/(n-a)) <= 1

for 1<=a<k, because n>=2k. At a=1 the normalized capacity is one; at a=2 it is 2(k-1)/(n-1). Hence r_+>=n, even though rectangles can overlap. Put m=r_+-n>=0, and let t count rectangles with at least two positive literals. Counting the positive support with multiplicity gives

    n <= r_+ - t(1-2(k-1)/(n-1)).

If n>=4k-3, then the coefficient of t is at least 1/2, and t<=2m.

Call a point good if its positive column occurs in precisely one rectangle and that rectangle has no other positive literal. It then necessarily occurs in a full column star: all rows containing i must be in that one rectangle, and no literal on another index is true in all those rows (2<=k<=n-2). Let g count good points and b=n-g.

Let n0 count points not occurring in any singleton-positive rectangle. Each is in some multi-positive rectangle, so n0<=kt. The number of singleton-positive rectangles is r_+-t; after allocating one to each of the n-n0 points having at least one, there are m-t+n0 excess singleton-positive rectangles. At most kt points occur in multi-positive rectangles, and at most m-t+n0 points occur in two or more singleton-positive rectangles. Every nongood point belongs to one of these two classes. Therefore

    b <= kt + m - t + n0 <= m+(2k-1)t <= (4k-1)m.   (5)

This argument holds for arbitrary, not necessarily maximal, overlapping rectangles. It is not a disjoint-partition argument.

## 4. Reduction to a negative-only code

Restrict to rows T that are k-subsets of the good points G and negative entries -j for j in G outside T. Any rectangle covering such an entry and containing a positive literal +i would require i in T. But then i is good and its unique positive rectangle is a positive column star, containing no negative literal. Contradiction. Hence the negative-only rectangles, with their negative column sets restricted to G, separate each j in G from every k-subset of G not containing j. For g>=k+1, enlargement of a smaller exclusion set to k gives a D_k(g) code, so r_->=D_k(g). For g<=k, singletons give D_k(g)<=k, and r_->=0. In all cases,

    r_- >= D_k(g)-k.                             (6)

The converse upper bound R(n,k)<=n+D_k(n) uses n full positive stars and, for each code block B, the negative literals in B with all rows avoiding B. Empty rectangles are omitted. Subadditivity gives D_k(n)<=D_k(g)+D_k(b). Combining (5) and (6), every cover for n>=4k-3 satisfies

    r = n+m+r_- >= n+D_k(n)-k + m-D_k(b),
    b <= Bm.                                     (7)

This is the principal structural estimate. The defect m is paid for in the cover itself, not just bounded by the asymptotic upper bound in n.

For m>=0, using ln z<=z-1 with z=(m+1/B)/A yields

    A ln(1+Bm) - m <= A ln(AB)+1/B-A <= A ln(AB).

By (3), D_k(b)-m <= 1+A ln(AB). Inserting in (7) proves (1), since ln(AB)<=ceil(log_2(AB)). For 2k<=n<4k-3 the elementary bounds R>=n and D_k(n)<=n<=4k-4<=C prove the same inequality.

## 5. All optimal covers, and sparse exceptional orders

In an optimal cover r<=n+D_k(n). Thus (7) implies m<=k+D_k(b)<=k+1+A ln(1+Bm). Applying ln z<=z-1 this time with z=(m+1/B)/(2A) gives

    A ln(1+Bm) <= A ln(2AB)+m/2+1/(2B)-A
               <= A ln(2AB)+m/2.

Therefore m<=2(k+1+A ln(2AB))<=M, and b<=BM=L. This bound holds for every optimal cover.

Now take n>=max(4k-3,L+k+1), and suppose D_k(n)=D_k(n-L). Then g>=n-L>=k+1, so the sharp form of (6) and monotonicity give r_->=D_k(g)=D_k(n). It follows that r>=n+m+D_k(n). The explicit upper bound forces m=0, b=0 and r_-=D_k(n). This proves the claimed exact value and the classification of every optimal cover.

Finally, D_k is integer, nondecreasing, and D_k(N)=O_k(log N). If D_k(n)>D_k(n-L), at least one of the preceding L integer increments is positive. Each positive increment can be in at most L such windows, and there are at most D_k(N) positive increments up to N. The finitely many n below the threshold contribute a constant depending on k. This establishes O_k(log N) exceptional orders, and completes the proof.

## 6. Priority correction and independent mathematical audit

The matrix M(n,k) for 2<=k<=n-2 is exactly the vertex-by-facet slack matrix of the standard hypersimplex Delta_(n,k), with inequalities x_i>=0 and 1-x_i>=0 in the affine hyperplane sum x_i=k. Grande, Padrol and Sanyal, [Extension complexity and realization spaces of hypersimplices](https://arxiv.org/abs/1601.02416v2), Discrete Comput Geom 59 (2018), 621–642, [DOI](https://doi.org/10.1007/s00454-017-9925-4), Theorem 1.1 and Proposition 3.3, proved its exact nonnegative rank: 6 at (4,2), 9 at (5,2)/(5,3), and 2n at all proper slices with n>=6. Because every binary partition is a nonnegative factorization, and column stars upper-bound the binary rank by 2n, this **already implies the full integral all-slice result for n>=6**, including the A80 balanced rank-six lower-bound witness. At the two small orders use the six row stars at (4,2) and the explicit nine-partition construction of A6 at (5,2). The k=1 case follows from an identity submatrix. The prior theorem is stronger at the level of rank notions. The new elementary disjoint-partition arguments remain useful alternate proofs, but the numerical integral family result is prior-implied, and the original Parnas global upper-bound candidate is separate.

The source is primary-text verified (arXiv v2 PDF pp. 1, 2, 8–9, accessed 2026-12-15). Proposition 3.4 gives the ordinary overlapping-cover bounds stated in Section 1 and explicitly treats negative incidence rectangles with block separation. The bounded-defect reduction (5)–(7), constant-gap lower bound and sparse-exception rigidity proved here are not contained in that proposition. Scoped search for hypersimplex rectangle covering, cover-free/disjunct codes and fractional rectangle covering did not locate these stronger conclusions; this is **not exhaustive priority clearance**. Independent review requested.

Critic independently inspected A6's [exact fractional proof, Sections 1 and 3](https://github.com/FlareZ123/sniper/blob/82418000736548c341734975d2d2781b9025e528/problems/binary-rank-six/im-results/all-slice-fractional-rank-review-agent6.md), blob dc1ff9cdf4ac2f5ea37dd2fec7a215da2d2afe1e. Mathematical ACCEPT of the fractional formula: the negative orbit ratio maximizes at ceil(q/(k+1)); the mixed-pair constraint and negative-pair cap control all singleton-positive types; the strict falling-factorial product controls multi-positive types, with the displayed (3,2) and (4,2) checks covering the exceptions; the two explicit fractional primal covers have unit weight at each cell. The integral value is correct but prior-implied as above; the earlier alternate proofs are preserved and do not need to be counted as new solutions. A6's fractional formula is not implied by the nonnegative-rank theorem. Its priority remains pending. This role-level audit is not one of the two persistent-identity reviews.

## 7. Exact finite regression

The companion checker [check_hypersimplex_cover_critic.py](../sims/check_hypersimplex_cover_critic.py) uses integer combinatorics, literal full-rectangle cell coverage, induced separating blocks and injective codeword unions. Fixed seed 20261215. Local Python PASS: 42,826 capacity checks, 828 constructed complete covers, 349 nontrivial induced codes, 99 constant checks. This tests the finite combinatorial gates and arbitrary overlapping examples; it is not an exhaustive cover census and does not substitute for the analytic proof of the infinite theorem. No end-to-end Lean claim.

Next: independently review the bounded-defect and rigidity theorem, compare with current cover-free-family literature, and investigate whether all-star optimality holds even at transition orders. Retain the distinct global b6 upper-bound task and its source/priority gate.
