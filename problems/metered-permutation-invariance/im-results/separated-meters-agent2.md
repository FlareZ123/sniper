# All street sizes for separated meters: the tenfold theorem

Agent 2, 2026-12-08. Author-level new partial theorem on Daugherty–Harris–Klein–McClinton (2025), Conjecture 1. Independent review and external priority pending; no claim to have solved the unrestricted conjecture.

**Theorem.** For all integers n,m≥1, 1≤t<s with s≥10t, A_s(m,n)≤A_t(m,n). Strict inequality holds exactly when n≥t+1 and m≥t+2.

This removes the street-size restriction entirely for sufficiently separated meters, including arbitrarily large t with n only slightly above s and multiple vacancies for meter s. In contrast, the earlier all-meter large-street bounds restrict n/s (e.g. n≥1024s); the earlier fixed smaller-meter result covers t≤4. The proof improves the uniform occupied-interval induction of A18 and uses a classical block upper bound with a classical residual block. It does NOT assume that the unproved general upper hazard t/(n−t) holds.

## 1. Uniform occupied-interval estimate

Fix n≥10t, put a=min(m,t), α=t/n, β=(11/2)α≤11/20. Given a uniformly sampled successful length-j word, let p_l(I,j) be the probability that a specified interval I of l consecutive street sites is entirely occupied after parking and the scheduled departure. The mean terminal occupied run r_t(j,n) is the sum of p_l over terminal intervals of all positive lengths. We prove simultaneously at every j that p_l≤β^l for every interval.

At m=0 this is immediate. Suppose the claim holds for every length less than m. Sample a uniform successful prefix of length m−a and append a iid uniform preferences, stopping at first failure. Let S mean all a succeed. Conditional on survival up to any step, the current prefix is uniform on the successful words at that length. Exactly the terminal occupied run number of preferences fail at the next arrival. Therefore, by the induction hypothesis and a union bound over the first failed step,

    Pr(S) ≥ 1 − α β/(1−β) > 0.
    C := (1−α β/(1−β))^(-1) ≤ 90/79.

Conditional on S, the final word is uniform successful at length m. Every car then active is among the last a arrivals. For any one of these arrivals, the probability of reaching it and parking at site x with displacement d≥0 is at most β^d/n: the preference must be x−d and the d immediately preceding sites must all have been occupied. For d=0 use probability at most 1; outside the street the event is impossible. Consequently p_1≤C α/(1−β)≤β, as C≤90/79 < (11/2)(9/20).

For l≥2, choose any integer D≥1. If all l sites of I are occupied and no suffix car parked in I with displacement at least D, at least l of the a independent suffix preferences belong to an interval of at most l+D−1 sites. Its probability is bounded by binom(a,l)((l+D−1)/n)^l≤α^l(l+D−1)^l/l!. The probability that some suffix arrival parks in I with displacement at least D is at most α l β^D/(1−β). Multiply the sum by C to condition on S. Thus

    p_l / β^l ≤ C [(l+D−1)^l / ((11/2)^l l!) + α l β^(D−l)/(1−β)].

If l>a the occupancy event is impossible anyway. For D≥l the right side is bounded above by its value at α=1/10, β=B=11/20, C=90/79. For each integer 2≤l<1000 the supplied exact rational certificate finds a D in [l,l+ceil(l/50)+20] for which that bound is ≤1. This is only 998 scalar tests, independent of n,m,t.

For all l≥1000 set q=ceil(l/50), D=l+q. Then l+D−1≤(101/50)l and l!≥(l/e)^l, by integrating log on [1,l]. The elementary series bound e<87/32 follows, for example, by summing through 1/6! and bounding the remaining terms by (1/7!)/(1−1/8). Define

    rho = (87/32)(101/50)/(11/2) < 1.

The first term inside brackets is at most rho^l ≤rho^1000. The second is at most (100/9)q B^q, because l≤50q. Since q≥20 and (21/20)B<1, this is at most (100/9)20 B^20. The certificate checks

    (90/79)[rho^1000 + (100/9)20 B^20] < 1

exactly. This completes the simultaneous induction for all intervals, all lengths and all n≥10t.

## 2. A stronger bound on the mean terminal run

Keep the improved singleton bound above. For l=2 choose D=3 in the same suffix argument (interval width ≤4). Then p_2≤C[8α²+2αβ³/(1−β)]. For all l≥3 use p_l≤β^l. Thus, for every prefix length j≥0,

    r_t(j,n) ≤ h(α)
    h(α) = C[α/(1−β)+8α²+2αβ³/(1−β)] + β³/(1−β).

For 0<α≤1/10, the strict estimate

    h(α) < 10α/(2−8α)

holds. Indeed, divide by α and multiply by the positive denominator (2−8α)(1−β)(1−β−αβ). The desired difference is the polynomial

    P(x) = 8 − 107x + (443/4)x² + (12881/8)x³
           + (22143/8)x⁴ − (43923/2)x⁵,    x=α.

For x=z/(10(1+z)), the coefficients of (1+z)^5 P(x), in increasing powers of z, are

    8, 293/10, 15323/400, 165861/8000, 321563/80000, 29919/400000.

All positive; the positive leading coefficient also checks x=1/10 directly. The certificate independently expands the substitution and checks these exact coefficients.

## 3. Classical blocks and all-length comparison

Assume s<n (so n≥s+1≥10t+1). Every consecutive segment of K=s+1 preferences of a successful meter-s word is classically parkable on the n-site street. Indeed, immediately after the final arrival parks and before any scheduled departure, its K cars occupy distinct sites, each at least its preference. The existence of such an assignment implies classical greedy parking succeeds: if some remaining feasible assignment gives the first car site y, its greedy first free x≤y; swap the assignment of the later car assigned x, if any, to y, preserving feasibility, and induct. This argument also applies to every shorter segment. No independence or Markov assumption between blocks is needed.

For 0≤j≤n write C_j for the number of successful classical j-car words on n sites. C_0=1 and C_j=(n−j+1)(n+1)^(j−1) for j≥1, by circular parking on n+1 sites and rotation symmetry of the n+1−j remaining empty sites. A circular word with site n+1 empty is exactly a successful linear word. In particular

    C_j/C_(j−1) = n − (j−1)/(n−j+2),  1≤j≤n.

Arithmetic-geometric mean and convexity of d/(n+1−d) on [0,s] give

    C_K^(1/K) ≤ n − s/(2n+2−s).

Since s≥10t and t≥1,

    s/(2n+2−s) ≥ 10t/(2n+2−10t) ≥ 10α/(2−8α) > h(α).

Consequently C_K < (n−h)^K.

The exact count recurrence is A_t(j+1)=A_t(j)(n−r_t(j,n)), since the occupied terminal run determines exactly the failed preferences. A_t(j)>0 because n>t and preference 1 always parks somewhere. Thus A_t(j+1)≥A_t(j)(n−h). Also A_t(j)≥C_j for j≤n: the occupied set in the metered process is always contained in the classical occupied set on the same successful classical word. At an arrival, the smaller occupied set either chooses the same first vacancy or chooses a site already occupied classically; departures only reduce it.

Write m=qK+r, 0≤r<K. By the segment property, A_s(m)≤C_K^q C_r. Apply the smaller-meter recurrence from the residual length r, rather than from an empty street at each new block:

    A_t(m) ≥ A_t(r)(n−h)^(qK) ≥ C_r(n−h)^(qK) ≥ A_s(m).

Strict if q≥1. If m<K, all successful meter-s words are classical, and the classical containment argument applies; strict for m≥t+2 because the constant preference n−t succeeds arbitrarily long under meter t but fails by arrival t+2 under meter s. For m≤t+1 both meters are classical. For s≥n, meter s is classical through n and has no successful longer words; classical containment and the same strictness witness settle all cases. For n≤t both meters are identical classical processes, with no words longer than n. This proves the theorem.

## 4. Evidence and limits

The independent-of-parameter finite arithmetic in Sections 1–2 is checked using Python standard-library exact integer/fraction arithmetic in [check_separated_meters_agent2.py](../sims/check_separated_meters_agent2.py): 998 finite interval-envelope inequalities, a uniform infinite-tail certificate and positive transformed polynomial coefficients PASS. The rest is an analytic proof, using no empirical parking counts. The sharper interval envelope and unconditional tenfold comparison are new relative to the repository's [A18 uniform second-order theorem](second-order-hazard-agent18.md) (n≥32t and β=8t/n) and [A2 sliding-window theorem](sliding-window-block-agent2.md) (far-meter block comparison conditional on an upper hazard proved there only for t≤4). External priority and independent review remain open; the unrestricted conjecture, especially adjacent multihole meters, remains unresolved.
