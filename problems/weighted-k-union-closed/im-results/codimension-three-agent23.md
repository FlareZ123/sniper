# Sharp codimension-three threshold for every n >= 22, and a general rank-tail improvement

Agent 23, 2026-12-03. Continuation of the [cylinder bound](cylinder-boundary-agent3.md), [rank-shadow theorem](codimension-two-agent23.md), and [finite codimension-two extension](codimension-two-finite-agent23.md) for Phan [MO 511338](https://mathoverflow.net/questions/511338/frankl-like-conjecture-for-k-union-closed-family-of-sets). This is an author proof and exact finite certificate; independent review and external priority remain pending. The unrestricted original conjecture is not resolved.

**Theorem A (general improvement).** Write d=n-k, X=min x_i, q=1/(1+X). If d>=1, all heterogeneous weights x_i>=X satisfy the requested inequality whenever

    n q <= d+1,             n(1-q)^(n-1) >= 1.                 (A)

More generally, if all sets of ranks 0 through r-1 are present in the complementary family C, where 1<=r<=d, the second condition can be replaced by

    (n-r) Pr(B=r-1) >= Pr(B>=r),   B~Bin(n-1,q).              (B)

For r>d the rank condition n q<=d+1 alone suffices. Here the rank restriction means all sets of sizes below r in C, i.e. all original sets of sizes above n-r.

**Theorem B (sharp codimension three).** For k=n-3 and every n>=22 the exact uniform sufficient threshold for arbitrary heterogeneous positive x_i is

    Xcrit = (n-4)/4.

The layer-deletion family (all original subsets except size k-1) proves necessity at common weights below that value. Orders 5 through 21 are not asserted here. No new verified-original count.

## 1. General rank-tail criterion

Let C be the family of complements of original members, G its missing family, y_i=1/x_i, and

    D_i(C) = sum_{T in C, i in T} prod_{j in T-i} y_j
             - sum_{T in C, i notin T} prod_{j in T} y_j.

The desired conclusion is some D_i(C)<=0, or D_i(G)>=0. Empty belongs to C. For every set T of size <=d, the intersection of its C-supersets belongs to C, by the original exact closure axiom. If a missing T of size <=d has any C-supersets in a fixed active cube, some coordinate outside T in that cube occurs in all of them. Thus the missing sets include the cylinder of supersets of T omitting that coordinate. If no such supersets exist, the entire upward interval is missing.

The polynomial sum_i y_i D_i(G) is multiaffine, so check corners of [0,Y]^n, Y=1/X. If m coordinates are active, divide its value by 1+Y to obtain sum_{T in G_active} Y^|T| (|T|-m q), q=Y/(1+Y). All missing active sets of rank <=d belong to a union H of the above cylinders. Every member of H has at most one upper neighbor outside H; with f_t=|H intersect binom([m],t)|, this yields (t+1)f_(t+1)>=(m-t-1)f_t. Hence f_t/binom(m-1,t) is nondecreasing through rank m-1. If all missing ranks are >=r, the weighted mean rank of H on ranks <=m-1 is at least E[B_m | B_m>=r], B_m~Bin(m-1,q), by covariance of two nondecreasing functions under a binomial law conditioned on the tail. Any rank-m set only increases the mean. All remaining missing sets have rank>=d+1 and contribute nonnegatively under n q<=d+1.

For m>r, the binomial identity

    E[B_m 1_{B_m>=r}] - (m-1)q Pr(B_m>=r)
       = q(m-r) Pr(B_m=r-1)

shows that E[B_m|B_m>=r]>=m q exactly when (m-r)Pr(B_m=r-1)>=Pr(B_m>=r). At a fixed q in (0,1), the latter probability ratio divided by m-r is

    Pr(B_m>=r) / [(m-r)Pr(B_m=r-1)]
      = sum_{j=1}^{m-r} [(m-r-1)_(j-1) / r^(j)] Y^j,

where the numerator is a falling factorial (empty product 1) and the denominator r^(j)=r(r+1)...(r+j-1). Every term and the number of terms are nondecreasing in m, so checking m=n suffices. For m<=r every missing rank already exceeds or equals m q. The r=1 condition simplifies to n(1-q)^(n-1)>=1. This proves Theorem A.

In particular the new general sufficient uniform threshold is

    X >= max(n/(d+1)-1, 1/(n^(1/(n-1))-1))     (d>=1).

For fixed k at the source X=2^(k-1)-1, the first inequality of (A) is automatic (n>=k and 2^(k-1)>=k). The rank-one criterion reaches n=25,65,161,377,862,1934,4277 for k=4,...,10 respectively, compared with 16,43,110,265,619,1417,3191 from the earlier general bound; the earlier special theorems are retained. The bound n(1-q)^(n-1)>=1 is checkable by exact integer powers at these weights. The asymptotic reachable order as X tends to infinity is X(log X+log log X+o(1)).

At fixed codimension, put h=d+1 and X=(n-h)/h, q=h/n. The logarithm of the rank-one condition is F_h(n)=log n+(n-1)log(1-h/n), which is strictly increasing for n>h and h>=2: log(1-t)>=-t-t^2/[2(1-t)] gives F'_h(n)>=1/n+h(h-2)/[2n(n-h)]>0. Thus the exact sharp layer threshold holds whenever this single test passes. In particular n>=ceil(2 exp(h)) suffices, using h^2<=exp(h), n-h>=exp(h), and log(1-h/n)>=-h/n-h^2/[2n(n-h)]. The rank-one onset is (1+o(1))exp(h) as h tends to infinity. This improves the earlier fixed-codimension sufficient range by a factor of order h.

For codimension three take h=4, Y=4/(n-4), q=4/n. The exact integer test (A) holds at n=59 (and fails at 58); monotonicity proves all n>=59. Below we cover 22<=n<=58. In this entire finite range the rank-two condition (B) passes, so all families with every singleton present in C already have a witness.

## 2. Singleton closures and maximum size three

For each coordinate i define K_i as the intersection of its C-supersets. If no C-set contains i, D_i(C)<0 immediately. Otherwise K_i belongs to C by the exact axiom, contains i, and j in K_i implies K_j subset K_i. Every C-set obeys these implications. If |K_i|>=c, then its containing sum in D_i(C) is at most Y^(c-1)(1+Y)^(n-c), while its omitting sum is at least 1 from empty. Exact integer tests show this bound is <=1 for c=4 at n=22,...,31 and c=3 at n=32,...,58.

At each corner of [0,Y]^n let an active coordinate be viable when all of K_i is active. Every surviving C-set uses only viable coordinates; dropped active coordinates contribute nonpositively to any fixed nonnegative directional sum. The viable cube is K-closed. In the case of maximum closure size 3 let J be all coordinates of that size. Equal principal closures form mutually forced groups of size g=1,2,3; any member of a group requires the whole group plus a closed lower set of size 3-g. Lower coordinates (closures of size <=2) form singleton sinks with leaves forcing their sink, and twin pairs whose members force each other. No lower coordinate requires a member of J. These statements follow directly from the inclusion property of the K_i.

Let the viable lower pattern have s sinks, ell leaves, b twins, and the viable maximum groups have counts c1,c2,c3 of sizes 1,2,3, m=c1+2c2+3c3. With rho=m q, consider the fixed direction P_J=sum_{i in J} y_i D_i(C), divided by 1+Y. A surviving C-set has contribution Y^|T| (|T intersect J|-rho). To bound its positive part, define W0,W1,W2 as upper bounds for the weight of all lower allowed subsets, of those containing a specified closed singleton, and of those containing a specified closed pair, respectively.

For s>=1, with y=Y, coefficientwise concentration of leaves gives

    W0 = (1+y)^(s-1) [1+y(1+y)^ell] (1+y^2)^b,
    W1 = y(1+y)^(s+ell-1) (1+y^2)^b.

For s=0, ell=0, W0=(1+y^2)^b and W1=0. Concentration follows from
(1+yu)(1+yuUV)-(1+yuU)(1+yuV)=yu(U-1)(V-1) for U,V powers of 1+yz (nonnegative coefficients). A closed singleton is a sink; after forcing it, dropping all remaining sink/leaf implications gives W1. A closed pair is either a twin pair, two sinks, or a sink with its leaf. For the latter two, drop the remaining sink/leaf implications to get y^2(1+y)^(s+ell-2)(1+y^2)^b when feasible; for a twin pair the bound is W0*y^2/(1+y^2). Let W2 be the maximum of the applicable expressions, or zero when neither is feasible.

Selecting i size-one, j size-two and k size-three groups gives r=i+2j+3k maximum coordinates. Its positive contribution is at most

    binom(c1,i) binom(c2,j) binom(c3,k) y^r (r-rho)_+ W,

where W=W2 if i>0, W1 if i=0,j>0, W0 otherwise. One required lower closure suffices for the bound, regardless of overlaps of requirements. The mandatory empty and lower principal closures contribute -rho[1+s y+(ell+b)y^2]. Each distinct maximum group also requires its principal closure of size three; add its negative contribution -(rho-g)_+ y^3. These bounds cover every reduced corner, even unrealizable profiles. The checker enumerates all six counts with total order <=n, skipping only impossible counts (positive leaf count but no sink, a size-one group but fewer than two lower coordinates, size-two group but no sink).

For n=23,...,31 all resulting bounds are nonpositive. For n=22 only (s,ell,b,c1,c2,c3)=(1,19,0,0,1,0) and (1,20,0,1,0,0) fail the relaxed bound; both necessarily have at least 19 leaves at a single sink in the full pattern. Section 3 gives an independent fixed direction for any family on 22 points having at least 16 leaves with a common principal-closure sink, regardless of outside dependencies. Thus a full pattern admitting any exceptional corner is certified by that leaf direction at *every* corner; every other pattern is certified by P_J at every corner. This is not a corner-dependent choice of direction.

## 3. Large stars: conditional rank shadows

Suppose L is a fixed collection of leaves with K_i={i,j} for every i in L, where K_j={j}. We seek P_L=sum_{i in L} y_i D_i(C)<=0. At a reduced corner with j active and l>0 viable leaves in L, write rho=l q. Sets without j contain no L, and contribute at most -rho times the weight of their mandatory members; at least empty is mandatory. If j is inactive or no leaves survive, P_L is already nonpositive.

For sets containing j, fix their outside pattern U in the viable coordinates outside L union {j}. This gives a family H_U of subsets of the l leaves. Its contribution, after dividing the directional sum by 1+y, is

    y^(|U|+1) A(H_U),   A(H)=sum_{V in H} y^|V| (|V|-rho).

For U empty, H_U contains empty and every singleton leaf by the mandatory principal closures. Every missing nonempty leaf subset V of size <=3 forces a cylinder in this leaf cube: if it has a superset in the fiber, apply the exact closure axiom to V (without j). Its closure includes j because all leaf-containing sets force j, is contained in the fiber superset, and adds a leaf since V is missing. If no superset exists, all upward extensions are missing. Thus the rank-two criterion from Section 1 applies on l active leaves with q fixed, since l q<=4; it gives A(H_empty)<=0.

If r=|U| is 1 or 2, every missing V of rank <=3-r similarly forces a cylinder. For nonempty V apply the closure axiom to U union V (rank<=3), whose closure must include j. For V empty use U union {j} (rank<=3). In each case if a fiber superset exists, the closure is contained in that superset and must add a leaf. The union of these cylinders now can have minimum rank zero. Its normalized rank counts still obey the rank-shadow inequality from Section 1, hence its mean is at least E[Bin(l-1,q)]=(l-1)q; the weighted negative excess of the missing cylinder union is at most q(1+y)^l. All remaining missing sets have rank >=4-r. Since the full leaf cube has zero directional score, we obtain the upper bound

    A(H_U) <= q(1+y)^l + sum_{v=4-r}^l binom(l,v)y^v (rho-v)_+.

For arbitrary r, including r>=3, also A(H_U)<=P_l=sum_{v=0}^l binom(l,v)y^v(v-rho)_+ by dropping negative terms. Let p(l,r) be the smaller of these bounds for r=1,2, and P_l for r>=3. It is nonnegative.

For maximum closure size two, the outside coordinates form independent stars and twins (no outside principal closure contains j or a leaf of L when L is the entire star). Let them have s sinks, ell leaves and b twins, total t=s+ell+2b. Their allowed rank-count polynomial is coefficientwise bounded by concentration:

    A(z) = (1+z)^(s-1) [1+z(1+z)^ell] (1+z^2)^b

for s>=1, and (1+z^2)^b if s=0. Write a_r for its coefficients. Without j the mandatory empty and outside principal closures weigh at least 1+s y+(ell+b)y^2. The total leaf-direction score is therefore nonpositive if

    sum_{r=1}^t a_r y^(r+1) p(l,r)
         <= rho [1+s y+(ell+b)y^2].                        (LS)

For an arbitrary outside dependency pattern, use a_r=binom(t,r) and just rho on the right; these weaker bounds remain valid. If the original star has at least L0 leaves, every reduced corner satisfies t<=n-L0-1 and l+t+1<=n. The checker tests all outside counts and all l=1,...,n-t-1, not only the corner with all original leaves active. It proves (LS) for every n=22,...,35 at L0=6 for n<=29, L0=5 for n=30,...,34, and L0=4 for n=35. The general-outside version passes at n=22,L0=16. These are fixed leaf-direction certificates, even though different corners have different viable counts.

## 4. Small stars: exact rank envelope on the sink cube

The remaining maximum-closure-two patterns have s sinks, ell leaves, b twins at a viable corner, m=ell+2b missing coordinates M; write S for the original singleton sinks, rho=m q, sigma=s q. Use the fixed direction P_M+lambda P_S, lambda>=0, at every corner. If m=0, P_S<=0 by the rank-two criterion in Section 1 on the viable sink cube. Dropped active coordinates only contribute nonpositively.

The allowed count polynomial by sink count i and missing count j is

    prod_{a in star leaf counts} [1+u(1+z)^a] (1+z^2)^b.

Under a maximum star degree cap C0, the polynomial is coefficientwise maximized by packing leaves into stars of size C0, at most one remainder, and isolated sinks. Indeed transfer one leaf from a star of size b0>=1 to one of size a0>=b0 not yet at cap: the difference of the two-factor products equals u z[(1+z)^a0-(1+z)^(b0-1)], coefficientwise nonnegative. Repetition terminates in the packed configuration. Let N_ij be its coefficients. The contribution from sets with j>=1 is at most

    sum_{i>=0,j>=1} N_ij y^(i+j) [j-rho+lambda(i-sigma)]_+
      - ell y^2 [rho-1+lambda(sigma-1)]_+
      - b y^2 [rho-2+lambda sigma]_+.                        (P)

The subtractions are exactly the negative contributions of mandatory leaf-sink and twin principal closures; positive mandatory terms are already in the first sum.

On the j=0 fiber C0 (sink-only), empty and every singleton belong. The missing family G0 obeys the rank-shadow condition for the union H of cylinders based at every missing rank-2 or rank-3 set, and all missing sets outside H have rank>=4. The full sink cube contributes -rho(1+y)^s to this directional score. Removing a set of rank t changes the score by y^t c_t, where c_t=rho+lambda(sigma-t) is nonincreasing. Bound this missing contribution by the following finite rank envelope, stronger than using a single lower bound on the mean.

For ranks t=2,...,s-1 put u_t=f_t/binom(s-1,t), f_t the H rank counts. The rank-shadow inequality gives 0<=u_t<=s/(s-t) and u_t nondecreasing. All rank-2 and rank-3 missing counts are in H. At ranks >=4, if c_t>=0 allow the entire rank to be missing; if c_t<0 count only the obligatory H part. Thus the upper bound on the missing contribution is

    sum_{t=4}^s binom(s,t)y^t(c_t)_+
    + sum_{t=2}^{s-1} B_t u_t,

where B_t=binom(s-1,t)y^t c_t for t<=3 and B_t=binom(s-1,t)y^t min(0,c_t) for t>=4. If 2<=s<=3 also add y^s(c_s)_+, treating the top rank independently (safe relaxation). For s<2 no missing sets are possible. The B_t that are strictly positive form an initial segment (possibly empty). If it is empty, the maximum variable part is zero. Otherwise let t0 be its final rank. Given u=u_t0, the maximal contribution is achieved in the relaxation by u_t=min(u,s/(s-t)) through t0 and u_t=u after t0: the former maximize positive terms, the latter minimize nonpositive terms, and all caps increase with t. Hence the maximum is attained at one of u=0 or u=s/(s-t), 2<=t<=t0, since the objective is piecewise linear between these points. This requires at most two nonzero candidate values. The bound is exact for this rank-count relaxation, not claimed sharp for real families. It uses no numerical optimization.

Adding (P) and the sink envelope yields a universal bound depending only on s,ell,b,n,cap,lambda. The checker enumerates every s+ell+2b<=n with ell<=s*cap and m>0. At n=22,...,35 use the following (cap,lambda) pairs; the omitted higher-degree stars are handled by Section 3:

    n     cap lambda
    22     5  1/2
    23     5  1/4
    24-26  5  1/5
    27-28  5  3/20
    29     5  1/10
    30     4  1/10
    31-32  4  3/40
    33     4  1/20
    34     4  1/25
    35     3  1/25

At n=36,...,46 use cap=n (no restriction), lambda=1/20. At n=47,...,58 use cap=n, lambda=0. Every enumerated directional upper bound is nonpositive. Since each direction is fixed by the original pattern, multiaffinity extends all bounds to every heterogeneous weight vector with y_i in [0,Y]. At strictly positive y_i, a nonzero nonnegative directional certificate forces some D_i(C)<=0. This concludes Theorem B.

## 5. Exact reproducibility and open cases

Run

    python3 problems/weighted-k-union-closed/sims/codimension_three_agent23.py

from the repository root. Standard library only, all comparisons are integers or rational numbers; no floating-point tolerance or solver. The author run passed 1,113,286 maximum-closure profiles, 190,874 structured large-star corner types, 258,533 small-star corner types, plus 111 general-outside checks for n=22. The committed script matches the executed script's Git blob SHA 4170573fae0fb0295a76b838d829f92bb810f033. The rank-tail and direct-witness checks are exact integer powers as well.

The finite counts enumerate necessary relaxed profiles, not individual families. Their completeness follows from viable-corner reduction, closure groups, concentration, and conditional fibers above. The theorem leaves codimension-three orders 5,...,21, larger codimensions below the rank-tail threshold, and the general original conjecture open. Seek independent review of the inequalities and source priority. The rank envelope and conditional fiber method can be generalized to larger d; the companion theorem does not increment the verified-original count.
