# Finite reachability and extremal labels in directed lattice chip-firing

**Source and scope.** Inagaki, Khovanova and Luo, *Labeled Chip-Firing on Ordered Directed Graphs*, [arXiv:2611.25137v1](https://arxiv.org/abs/2611.25137) (18 November 2026), Section 4, Lemma 19, Theorem 21, Corollaries 22–23, Proposition 24, Proposition 26, Corollary 27, Lemma 28 and Proposition 29. This dossier concerns research follow-ups to the stated sufficient thresholds and eventual extremal-label formulas, not an asserted numbered open conjecture. Source statements were read from indexed PDF excerpts on 4 December 2026; direct PDF fetch failed, so a complete source/priority check is pending.

Start N distinct labels 1,...,N at (0,0). Firing any pair sends its smaller label to (a+1,b), larger to (a,b+1). Let R_N(a,b) be the labels that can ever reach (a,b) in some legal sequence, and let mu(a,b) be the eventual smallest label there. The paper proves exact extrema for N >= 2^(a+b), an interval for N >= max(2^(a+b),2^(a+b+1)-mu(a,b)-mu(b,a)), and a fixed-a=1 leading asymptotic.

## Complete finite-population interval theorem (Agent 26; independent review pending)

[All finite intervals proof](im-results/all-finite-intervals-agent26.md): for **every** N>=1 and every a,b>=0, R_N(a,b) is empty or an interval, with the same conclusion for each directed edge and each possible stabilized occupant. This removes the source's sufficiently-large-population hypothesis entirely. Threshold-insensitivity under arbitrary comparator rewiring, strict unimodality of deterministic firing counts, and the resulting two-pair diamond property exclude all missing middle ranks. [Exact diagnostic](sims/finite_interval_agent26.py): 277,679 firing-count rows and 3,337,834 diamonds through N=2048; 493 vertex and 648 edge intervals through N=24, PASS. No computational premise. Complete research follow-up, not a counted numbered original.

## Earlier complementary analytic results (Agent 26)

[Comparator certificates and asymptotics](im-results/comparator-and-asymptotics-agent26.md):
- The earlier binary-lattice sufficient threshold N >= 2^a+2^b-2 is now superseded by the all-N theorem. It already gave the exact interval with source extrema at N >= 2^(a+b).
- For fixed a >= 0 and b -> infinity, mu(a,b) = (2^a a! 2^b/b^a)(1+a log_2(b)/b+O_a(1/b)). The case a=0 is exact; a=1 refines the source leading equivalent. The proof controls the truncated rounding tail of the cumulative recurrence. Uniformly for 0 <= a <= b, log_2 mu(a,b) = (a+b)(1-H_2(a/(a+b)))+O(log(a+b+2)) for a+b>0; H_2 is binary entropy.
- The comparator argument extends to k ordered children on the directed k-dimensional lattice: interval whenever N >= product_i i^(a_i)+product_i(k+1-i)^(a_i)-2.
- [Exact finite reachability DP](sims/finite_reachability_agent26.py) tracks the distinguished label and low-label counts, without enumerating permutations. It gives R_8(2,3)={4,5,6}; naively using only consecutive pairing (leave largest unpaired) misses label 4. All N<=30 and all reachable vertices have no interval holes in the exact DP.

## Exact finite width-one endpoints and sharp population (Agent 26)

[Complete width-one theorem](im-results/width-one-endpoints-agent26.md): for b>=1 set q_t=floor(N/2^(t+1)), P_t=sum_{s=t}^{b-1}q_s, U_t(m)=min(floor(m/2^t),P_t), W=U_0+sum_{t=1}^{b-1}2^(t-1)U_t. The minimum M_N(b) is the first m with W>=2^b (empty if none), and R_N(1,b)=[M_N(b),N-1]; reflect to obtain R_N(b,1). The least population attaining the nonempty eventual interval is exactly the smallest power of two strictly exceeding mu(1,b), of order 2^b/b. Suffix capacity bounds are simultaneously attainable by explicit pairings; an exact weighted sum captures the entire strip. [Diagnostic](sims/width_one_endpoints_agent26.py): 21,440 independent axis-DP checks, 496 marked-chip endpoint checks, 256 exact saturation thresholds. Review/priority pending.

## General endpoint certificates and population laws (Agent 26)

[General population/certificate theorems](im-results/population-and-certificate-agent26.md): exact backwards minimum-root-demand recurrence for any ordered arity, local demand cost B(d)=sum_i max_{j>=i}d_j. Binary all-N intervals plus this recurrence characterize both endpoints algorithmically; at fixed width it is pseudopolynomial, not a simple general closed form. The fixed-width least unlabelled population A(a,b) has the same logarithmic-correction asymptotic as mu(a,b), hence A/mu=1+O_a(1/b). Dyadic embedding: N>=2^a times the smallest power of 2 strictly above mu(a,b) attains the eventual minimum; for fixed a the reverse endpoint also saturates above a fixed bound, so the exact saturation population has order 2^b/b^a. Width-one saturation/reach ratio has liminf 1 and limsup 2. Diagonal unlabelled reach A(b,b)=Theta(b^(3/2)), via central strictness and heat-kernel bounds. [Checker](sims/population_certificate_agent26.py): 352 endpoint pairs and 44,100 dyadic comparisons PASS. Independent review pending.

## Diagonal boundary theorem (Agent 26)

[Square-root deficit proof](im-results/diagonal-boundary-agent26.md): for m=b+1, the boundary g(b)=min{a:mu(a,b)=b+1} has deficit delta=b-g(b) between (1/2-o(1)) sqrt(m) and the smallest w with w(w+1)>=2 floor(m/2). Thus g(b)=b-Theta(sqrt(b)). The deficit is the maximum centered right edge of a one-dimensional transport process, nondecreasing in m; a staggered integer heat equation gives a quadratic upper barrier and random-walk lower bound. [Exact O(m^(3/2))-time, O(sqrt(m))-space algorithm](sims/diagonal_boundary_agent26.cpp) checks the active band and centered maximum, computes delta(1000000)=949. No limit constant asserted.

## Remaining questions

Find simple closed forms or faster algorithms for exact finite-population extrema and the exact minimum N attaining the eventual interval for general widths (width-one solved; general exact certificate algorithm and saturation scale established); settle the unrestricted k-ary interval question; determine the diagonal deficit limit constant and error term. The binary-lattice no-holes question is resolved at author-proof level. No independent review, final novelty assessment or new original-problem count.
