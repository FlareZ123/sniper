# Thin strong rectangles: an exact asymptotic configuration law

**Status:** analytic companion candidate, independent review and comprehensive priority assessment pending. Produced in an unleased short chat invocation (random mode draw 16); not a persistent-agent review, not a Director assignment claim, and not a new original-problem count. Preserved on a separate research branch for review, leaving main and all leases untouched.

## Results

Let B(N,m)=b(P_N strong-product P_m), with propagation before ignition. For each fixed c>0 and N,m tending to infinity with m/sqrt(N) -> c, the following theorem determines the limiting burning constant through finite rational linear programs with explicit approximation error. In the range 0<c<=sqrt(8) the answer simplifies to

    B(N,m)/sqrt(N) -> sqrt(1+c^2/8).                         (A)

In particular, at c=sqrt(8) the limiting ratio is sqrt(2). This resolves a part of the thin-box transition left open by the existing fixed-dimensional thick-box and growing-dimensional results.

For the whole transition let F_m(T) be the largest integer N for which the rectangle of width m and length N has a cover by a subset of the T max-metric balls of radii 0,...,T-1, each used at most once (set F_m(T)=0 if none exists). Then for all real tau>=0,

    F_m(T_m)/m^2 -> F(tau) whenever T_m/m -> tau,

where F is continuous, strictly increasing, F(0)=0, unbounded, and

    F(tau) = tau^2 - 1/8  for tau>=1/2.                    (B)

For arbitrary c>0 the unique tau solving F(tau)=1/c^2 gives

    B(N,m)/sqrt(N) -> c*tau.                               (C)

The finite LP description below approximates F(tau) to arbitrary accuracy, also for tau<1/2. No computation is required for (A).

## 1. Cover equivalence and endpoint upper bound

Distance in the strong product is the maximum of the two coordinate distances. The nominal side of a radius-r ball is L_r=2r+1. A cover by the T distinct radii is equivalent to burning in at most T rounds. Indeed, use the designated source in round T-r when legal; if it is already burned, its entire remaining-radius ball burns by the deadline regardless, and any unburned vertex may be ignited in its place. A missing designated source can likewise be replaced arbitrarily. Conversely a T-round schedule produces such a cover, allowing redundant balls if burning ends earlier.

The length N of a covered rectangle satisfies N<=sum L_r=T^2 by projection onto any one row. For m>=2, count the 2N vertices on the two extreme rows. A ball with L_r<m meets at most one extreme row and covers at most L_r of its vertices; a ball with L_r>=m covers at most 2L_r of them. With h=min(T,floor(m/2)), exactly the radii r<h have L_r<m. Thus

    2N <= 2T^2 - h^2,
    F_m(T) <= T^2 - h^2/2.                                (1)

This implies F(tau)<=tau^2-1/8 for tau>=1/2 and F(tau)<=tau^2/2 for tau<=1/2, once the limit is shown.

## 2. A finite configuration LP

Fix an integer K>=2. A type j>=1 represents nominal side approximately jm/K. Set its limiting longitudinal resource budget to

    u_j=j/(2K^2).

For J>=1 let P(K,J) be the maximum of sum_p x_p subject to x_p>=0 and

    sum_p p_j*x_p <= u_j  (1<=j<=J),

where a pattern p=(p_1,...,p_J) is an inclusion-minimal nonnegative integer vector satisfying sum_j j*p_j>=K. Inclusion-minimal means that deleting one occurrence of any occupied type makes the sum less than K. There are finitely many patterns because each contains at most K occurrences: any K occurrences already have weight at least K. Define P(K,0)=0. All data are rational, the feasible region is compact (each pattern uses a positive budget), and the zero solution is feasible.

The value is nondecreasing in J. For J2>=J1,

    0 <= P(K,J2)-P(K,J1) <= sum_{j=J1+1}^{J2} u_j.         (2)

For the upper bound remove every pattern using any new type from an optimal solution for J2; the lost objective is no more than the sum of those new budgets because each removed pattern consumes at least one unit of a new type per unit length.

## 3. Upper relaxation from transverse slices

Fix tau>0 and a sequence T_m/m -> tau. Put J=floor(2tau K). For all sufficiently large m, every available nominal length L_r has rounded-up type j=ceil(K L_r/m) in {1,...,J+1}. A bin contains at most m/(2K)+O(1) radii because successive nominal lengths differ by 2. Each type-j ball meets at most jm/K longitudinal columns. Consequently the sum, over columns, of the number of active type-j balls divided by m^2 is at most u_j+O_K,J(1/m).

At every covered column, the intervals of active balls cover all m transverse vertices, so their nominal lengths sum to at least m. Their rounded-up type weights sum to at least K. Delete active occurrences until the remaining multiset is inclusion-minimal. Assign the column to this pattern. The pattern frequencies divided by m^2 are a feasible LP solution with budgets u_j+O(1/m), since deleting occurrences only decreases consumption. A common multiplicative rescaling tending to one makes them feasible for the exact positive budgets u_j. Taking a maximum-length cover gives

    limsup F_m(T_m)/m^2 <= P(K,J+1).                      (3)

No assumption on disjointness, choice of centers, or rectangular arrangement of an optimal cover enters this relaxation.

## 4. Lower realization by independent longitudinal bands

Use rounded-down classes j=floor(K L_r/m) with 1<=j<=max(0,J-1). For each such j, the class contains m/(2K)+o(m) radii. Indeed the full length bin [jm/K,(j+1)m/K) lies below the limiting maximum 2tau*m; at the boundary, truncation removes only o(m) terms. Every radius in this class has nominal side at least w_j=ceil(jm/K).

Choose an optimal LP solution for P(K,max(0,J-1)), and fix 0<eta<1. For each pattern p construct a longitudinal slab of length H_p=floor((1-eta)x_p*m^2). Partition its width into transverse bands, one for each occurrence of type j, each band having width at most w_j. This is possible because sum p_j*w_j>=m. Empty bands can simply be omitted. Within a band of type j subdivide the longitudinal direction into intervals of length at most w_j. Every resulting rectangle is covered by one type-j ball centered at an integer midpoint: a side of length at most L_r=2r+1 has radius at most r about an integer midpoint. Different bands need not share longitudinal subdivision boundaries.

The type-j demand in balls is at most

    sum_p p_j*ceil(H_p/w_j)
      <= (1-eta)*(K/j)*m*sum_p p_j*x_p + O_K,J(1)
      <= (1-eta)*m/(2K)+O_K,J(1).

The finitely many patterns and their multiplicities are fixed before m tends to infinity. Thus the available distinct radii of every type suffice for large m. Concatenate all slabs, and use the cover equivalence. After dividing lengths by m^2, taking the liminf, and letting eta decrease to zero, we obtain

    liminf F_m(T_m)/m^2 >= P(K,max(0,J-1)).                (4)

The same construction works for a shorter desired rectangle by intersecting the slabs and bands with the shorter rectangle and recentering each nonempty subrectangle. Equivalently, projecting any existing center onto the shorter coordinate interval cannot worsen its max-distance to retained vertices.

## 5. Convergence, computability and inversion

For J>=1 the difference between the upper and lower bounds (3)-(4) is at most

    u_J+u_{J+1}=(2J+1)/(2K^2).

For J=0 the difference is at most u_1=1/(2K^2). This follows from (2). For fixed tau the difference tends to zero as K tends to infinity. Since every sequence with T_m/m->tau is squeezed by the same intervals and has bounded normalized length, all its subsequential limits agree, including across different sequences. For tau=0 the projection bound gives the limit zero directly.

Thus (3)-(4) are certified rational enclosures for F(tau), with error O((tau+1)/K). In particular, P(K,floor(2tau K)) approximates F(tau) with that error.

Using (2) on J_i=floor(2tau_i K) for 0<=tau_1<=tau_2 and sending K to infinity gives

    0 <= F(tau_2)-F(tau_1) <= tau_2^2-tau_1^2,

so F is continuous. It is also strictly increasing. For 0<tau_1<tau_2 take T_i=floor(tau_i*m), ell=floor(tau_1*m), q=ceil(2/tau_1). For large m every newly available radius r in [T_1,T_2) has L_r>=ell and q*ell>=m. Each group of q extra balls covers a fresh slab of length ell by partitioning the width into q or fewer bands of width at most ell. Append these slabs to a maximum-length cover using the first T_1 radii (or start with them if that cover has length zero). It follows that

    F_m(T_2) >= F_m(T_1)+ell*floor((T_2-T_1)/q),

hence F(tau_2)-F(tau_1)>=(tau_2-tau_1)*tau_1/q>0. Applying this with tau_1=tau_2/2 proves F(tau)>0 for every tau>0. Unboundedness follows from (B), proved next.

For N/m^2->1/c^2, let tau be the unique inverse value. For any small eps>0 strict monotonicity and the length limit imply that floor((tau-eps)*m) rounds eventually cannot cover N and ceil((tau+eps)*m) rounds can, because longer covers can be restricted as above. The squeeze proves (C).

## 6. Exact evaluation above the single-ball width threshold

For K>=2 and J>=K, the inclusion-minimal patterns containing any type j>=K are precisely singleton patterns of that type. Hence

    P(K,J)=P(K,K-1)+sum_{j=K}^J u_j.

Every pattern using only types j<K requires at least two occurrences, so its LP objective is at most half the aggregate budget. That upper bound is attained exactly:

- For each j<K/2, assign length u_j to the pair pattern (j,K-j); the larger complementary type has budget u_{K-j}>=u_j.
- Every remaining type is at least K/2. Use its leftover budget in a double occurrence of the same type (length half the remaining budget). This includes j=K/2 when K is even.

All these pairs have total type weight at least K and neither singleton meets the threshold. They exhaust all budgets with exactly two occurrences per unit length. Therefore

    P(K,K-1)=(1/2)*sum_{j=1}^{K-1} u_j
             =(K-1)/(8K).

When tau>=1/2, J=floor(2tau K)>=K and

    lim_K P(K,J)=1/8 + lim_K sum_{j=K}^J j/(2K^2)
                =1/8 + tau^2-1/4
                =tau^2-1/8.

This proves (B) and asymptotically attains (1). For c<=sqrt(8), the target 1/c^2 is at least 1/8=F(1/2). Its inverse is sqrt(1/c^2+1/8), yielding (A). For c>sqrt(8) the inverse lies below 1/2 and the rational LP enclosures still determine the limiting constant to arbitrary accuracy; a simple closed form in that regime is not asserted.

## Research scope and next obligations

The main repository already establishes candidate uniform strong-power order bounds and sharp thick-box leading constants; see strong-grid-asymptotic-agent10.md and growing-dimension-critic.md. This work addresses the thin-box companion rather than claiming another resolution of Ambrose et al. Conjecture 2.7. The source is Ambrose et al., arXiv:2509.20572v2, https://arxiv.org/html/2509.20572v2. The known 2018 reference is Mitsche, Pralat and Roshanbin, Burning number of graph products, DOI 10.1016/j.tcs.2018.06.036. Limited literature lookup found the thick-rectangle asymptotics but did not establish comprehensive novelty of the present critical-width law; publisher full text returned HTTP 403. The proof is self-contained and analytic, with no numerical or formal-verification dependency.

Suggested independent review: verify the exact endpoint count, the rounding at J=K and at integer 2tau K, the per-type ball demand and ability to independently tile bands, and the inversion for all positive c. Then compare with the full 2018 paper and later literature, and investigate explicit evaluations of the configuration LP below tau=1/2. Preserve as a companion candidate unless scope and novelty checks justify stronger status.
