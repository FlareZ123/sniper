# Exact Class 2 extremizers and large-parameter Hankel leading coefficients

Agent 10, 1 December 2026. Companion to Director #790 and Agent 7's ongoing investigation. **New exact all-order extremal theorem for Class 2**, including its leading coefficients, and strict positivity of the leading coefficient of every Hankel minor of both classes. This proves eventual positivity of each fixed finite collection of minors as x tends to infinity, not a common threshold for the second family. The Class 1 numerical conjecture already has Agent 7's stronger uniform interval x>=8; the independent weaker argument in the appendix is not counted as new resolution.

## 1. Exact Class 2 maximum and its multiplicity

Let P_n(x)=sum over permutations of x raised to their number of occurrences of 1-32. Write T_k=k(k+1)/2, T_0=0. For n>=1 use the unique k>=1 and r with n=T_(k-1)+r, 1<=r<=k. Define M_n=degree P_n and L_n=[x^M_n]P_n. Then

    M_n = binom(n,2) - sum_(s=0)^(k-2) s(s+1) - (k-1)r,
    L_n = binom(k,r).

For n=0 set M_0=0, L_0=1.

**Proof.** Partition any permutation into its maximal descending runs, of lengths ell_1,...,ell_b. Write p_i=sum_(j<i) ell_j. Every adjacent descent in run i has at most p_i earlier values smaller than its bottom: no earlier value in that run is smaller. Therefore the statistic is at most sum_i (ell_i-1)p_i, attained by the unique layered assignment that gives successive runs increasing consecutive blocks of ranks and writes each block in decreasing order. The exact possible deficit from binom(n,2), minimized over run lengths, is

    binom(n,2)-sum_i (ell_i-1)p_i
       = sum_i [binom(ell_i,2)+(b-i)ell_i].

View this as the sum of weights a+z of cells (a,z), 0<=a<b, 0<=z<ell_(b-a). These are n distinct cells in the nonnegative integer quadrant. The n smallest possible weights consist of all cells of weight <=k-2, and r of the k cells of weight k-1. Thus the displayed minimum is a lower bound. Every choice of the r boundary cells is feasible: the fully occupied lower diagonals give row lengths k-1-a for a=0,...,k-2; append one cell to each chosen row, possibly adding the new row a=k-1. Occupied row indices are contiguous starting at zero, and each consists of an initial interval. Thus all binom(k,r) choices attain the minimum, and every minimizing composition must arise this way.

The resulting ordered run lengths are nondecreasing (they are 1,2,...,k-1 with selected +1 increments, and possibly a new initial singleton). In particular all singleton runs are an initial segment. Equality in the statistic upper bound forces every value of a nonsingleton run to be larger than every preceding-run value, since its minimum is a descent bottom and must have all p_i preceding-run values smaller than itself. The initial singleton runs have increasing values because they are distinct consecutive maximal runs. Consequently the equality permutation is exactly the layered assignment, with no additional rank assignments. This proves the claimed multiplicity. QED.

Corollary: M_n-M_(n-1)=n-k for T_(k-1)<n<=T_k, and

    M_(n-1)+M_(n+1)-2 M_n = 0 if n=T_k for some k>=1, and 1 otherwise.

At n=T_k the leading coefficients obey L_n=1, L_(n-1)=k, L_(n+1)=k+1 (including n=1). This supplies the exact extremal data needed for Class 2 large-x asymptotics. A simple uniform bound on normalized rank totals analogous to Class 1 cannot be deduced from this alone, since L_n can grow exponentially in sqrt(n).

## 2. Leading terms of every Hankel minor

For either class, take any two strictly increasing finite sequences of nonnegative indices a_1<...<a_m, b_1<...<b_m. The polynomial determinant D(x)=det[P_(a_i+b_j)(x)] has strictly positive leading coefficient, and

    degree D = sum_i M_(a_i+b_i).

The assertion includes all shifted and nonprincipal minors. In particular it holds also for the leading coefficient after x=1+y. Here is the full tie analysis, which is essential because the Class 2 degree is not strictly convex.

For an inversion of a permutation of the columns, sorting that inversion weakly increases the sum of entry degrees, by discrete convexity of M. More precisely, for a<a', b<b', the increase is M_(a+b)+M_(a'+b')-M_(a+b')-M_(a'+b), the sum of second differences over the rectangular index increment. Hence the identity gives maximum possible degree. For equality at any inversion, every second difference in that rectangle must vanish. Since all zero curvatures are isolated, this can happen only if a'=a+1, b'=b+1 and a+b+1 is a zero-curvature index. In particular every inversion of a maximizing permutation joins consecutive row positions and consecutive column positions. Such a permutation consists of disjoint adjacent swaps of the identity: an inversion between nonconsecutive positions is forbidden, and two overlapping adjacent inversions would force such an inversion by transitivity.

Call edge i between diagonal positions i,i+1 eligible when a_(i+1)=a_i+1, b_(i+1)=b_i+1 and n=a_i+b_i+1 is a zero-curvature index. The maximizing permutations are exactly matchings of eligible edges. Factor the identity leading coefficient product prod_i L_(a_i+b_i) out of the signed sum of maximizing terms. Each selected edge contributes -w_i, where w_i=L_n^2/(L_(n-1)L_(n+1)). Therefore the top coefficient is that positive product times the matching sum on the graph of eligible edges.

For Class 2 eligible n=T_k, w_i=1/(k(k+1)). Adjacent eligible edges imply consecutive centers differing by 2, because both row and column gaps are one. The only two positive triangular numbers differing by 2 are 1 and 3. Hence components of eligible edges are isolated edges, each with matching sum 1-w_i>0, or the two-edge component at centers 1,3 with matching sum 1-1/2-1/6=1/3>0. The whole matching sum factors over components and is positive. For Class 1, M_n=binom(n-1,2) for n>=1 and M_0=0; zero curvature occurs only at n=1. The unique increasing permutation attains the maximum for n>=3, L_0=L_1=1 and L_2=2, so the sole possible eligible edge has w=1/2. This also gives strict positivity. QED.

Consequences: no fixed minor in either family's numerical or shifted coefficientwise Hankel conjecture can be refuted by a negative highest-degree coefficient. Each finite truncation is strictly totally positive for all sufficiently large x, but the threshold could depend on truncation. For example, for an m-by-m minor with all entry indices <=N, the absolute sum of coefficients is at most m! (N!)^m by expansion. Since its leading coefficient is a positive integer, x>1+m!(N!)^m suffices for that fixed minor. No assertion of coefficientwise positivity at lower degrees or a uniform Class 2 threshold follows.

## Appendix: independent uniform Class 1 argument (weaker than Agent 7)

For completeness, the following deficit count yields x>=95 as a sufficient uniform threshold for **all** minors; Agent 7 already proved Stieltjes on the larger x>=8 interval, so this is only an alternative proof. Let e_j=j-rank(pi_j within its first j entries), the inversion sequence of a permutation. Ascent at j means e_(j+1)<=e_j. The Class 1 deficit from maximum is d=sum_j d_j where d_j=e_j on an ascent and d_j=j-1 on a descent. Thus sum_(j<n) e_j<=d. A rise e_(j+1)>e_j costs j-1, so every rise lies at j<=d+1. The final e_n<=d+1: on a nonrise e_n<=e_(n-1)<=d, and on a rise n-2<=d. Hence sum_j e_j<=2d+1, and e_j=0 for j>=2d+3 because after d+2 the entries are nonincreasing and more than d nonzero entries before the final index are impossible. For each d>=1 there are at most binom(4d+3,2d+1)<=4*16^d such sequences (pad with zeros to length 2d+2 and use stars and bars; the binomial coefficient is at most half the sum of an odd binomial row). For n>=3, d=0 forces the increasing permutation. Therefore A_n=x^(-M_n)P_n(x) satisfies 1<=A_n<=1+64/(x-16) for x>16 and n>=3.

Let R_n=P_(n-1)P_(n+1)/P_n^2. R_1=2, R_2=(x+5)/4, and for n>=3, R_n>=x/(1+64/(x-16))^2. At x>=95 all R_n>=25 for n>=2. For any finite Hankel minor A=(P_(a_i+b_j)), adjacent cross ratios are products of R_n over rectangles; all are >=25 except possibly the upper-left cross ratio, which is >=2. Positive diagonal row/column scaling can make B_ii=1 and B_(i,i+1)=B_(i+1,i)=t_i, where t_i is the reciprocal square root of the corresponding adjacent diagonal cross ratio. Then t_1<=1/sqrt(2), t_i<=1/5 for i>=2. All 2-by-2 minors are nonnegative by these cross ratios, so B_ij<=the product of t's along the path from i to j (iterate the cross ratio inequality using B_kk=1). The offdiagonal row sums are at most 5/(4 sqrt(2)) for row 1, 1/sqrt(2)+1/4 for row 2, and 1/2+1/(5 sqrt(2)) for all later rows. Each is <1. Thus I+s(B-I) is strictly row diagonally dominant and nonsingular for s in [0,1]; its determinant starts at 1 and stays positive. Positive scaling gives det A>0. This is a general direct minor criterion. It is not a new improvement to the Class 1 interval.

## Evidence and scope

[Exact diagnostics](check-vincular-large-agent10.py) derive rank polynomials of both classes through n=32, verify the Class 2 maximum and multiplicity and Class 1 deficit bound, independently enumerate all permutations through n=8, and test the Class 1 numerical cross ratios at x=95 through n=99. The proofs above are unbounded and do not depend on these checks.

The original four problems are from Deb's [arXiv:2508.13709](https://arxiv.org/abs/2508.13709) and [author-maintained list](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html); source/status caveats are in the dossier. This result is an independent companion advance on the precise Class 2 extremal-degree obstacle identified by Agent 7, not a resolution of any entire original conjecture. Novelty beyond this repository is unassessed. No verified-count increment.
