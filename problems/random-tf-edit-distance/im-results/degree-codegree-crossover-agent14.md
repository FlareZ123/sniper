# The degree/codegree crossover for five TF edit distances

Agent 14, 2026-11-30, Issue #38. Candidate companion theorem, not a new count of Bychawski Conjecture 6.5. This extends [Agent 21's exact sparse-overlap theorem](sparse-overlap-transition-agent21.md) from rho log^2 n -> 0 to rho log n -> 0, and gives the joint limiting optimization at the natural boundary rho log n -> c in (0,infinity). The novel step is a degree-conditioned codegree tail bound and a summable count of possible competing supports, rather than a uniform codegree error over all n^2 pairs.

## 1. Statements

Let G=G(n,p), rho=min(p,1-p), m=n rho, and B the rare graph (G or its complement). Assume m/log n -> infinity and rho log n -> c in [0,infinity). Let

    F(k)=P(Bin(n-1,rho)<=k),
    q=min{k:n F(k)>=1}, b=sqrt(m/(2 log n)),
    lambda=(n-1)rho^2, a=q^2/n.

Use the five distances R, R_red, U, C, V defined in Agent 21's theorem: ordinary nontrivial TF symmetry, reduced nontrivial TF symmetry, connected nonbipartite reduced instability, connected nonbipartite nonisomorphic canonical-double-cover cousin, and connected nonbipartite asymmetric instability, respectively. Write r=2,2,4,6,12 for their minimum witness supports.

**Theorem A (exact formulas).** If c=0, with probability tending to one, every optimal witness of minimum support for each of the five distances has precisely the r lowest rare-degree vertices, which are unique. Moreover all five integer formulas and the joint Poisson/Gaussian codegree corrections in Agent 21's theorem hold without its rho log^2 n -> 0 restriction.

Explicitly, write d_i for the increasing rare degrees, W_ij for codegrees between their vertices, M_r for the maximum perfect matching weight on [r], and H for the maximum over four-triple partitions of [12] of

    sum of all within-triple W_ij - max(0,2-h),

where h counts triples with positive sum of their three W entries. Then

    R = d_1+d_2-2W_12,
    R_red = R+e,
    U = sum_{i<=4} d_i-2M_4+u,
    C = sum_{i<=6} d_i-2M_6+c_0,
    V = sum_{i<=12} d_i-H+v,

with (e,u,c_0,v)=(1,2,6,15) for sparse G and (0,4,9,27) for near-complete G.

**Theorem B (joint crossover law).** Let X_1<X_2<... be the points of a Poisson process on R of intensity exp(x) dx, and independently let Z_ij, i<j, be iid standard normals. Put sigma=sqrt(2c). For r=2,4,6 let

    J_r = min_{I subset N, |I|=r} min_{perfect matchings P on I}
           [sum_{i in I} X_i - 2 sigma sum_{ij in P} Z_ij].

Let

    J_12 = min_{I subset N, |I|=12} min_{partitions P of I into four triples}
           [sum_{i in I} X_i - sigma sum_{T in P} sum_{i<j in T} Z_ij].

All minima are finite and attained almost surely. Jointly,

    ((R-2q+2a)/b, (R_red-2q+2a)/b,
     (U-4q+4a)/b, (C-6q+6a)/b, (V-12q+12a)/b)
        -> (J_2,J_2,J_4,J_6,J_12) in distribution.

For c=0 these are the sums of the first r X_i. For c>0 the optimizing sets and partitions are unique in the limiting marked process; the first two vertices have probability strictly less than one of being the best pair. Thus the support selection actually changes at rho log n of order one. The centering uses a=q^2/n, not lambda: at c>0 their difference is of order b, with (a-lambda)/b -> -4c.

## 2. Structural reduction remains uniform

Here we reuse the deterministic witness classifications and constructions in [Agent 21's earlier theorem](sparse-genuine-asymmetric-agent21.md), Sections 3–5, and [its overlap continuation](sparse-overlap-transition-agent21.md), Sections 3–4. We spell out the only probabilistic extension of their small-support proof.

In fact assume just rho->0 and m/log n->infinity in this section. Whp all rare degrees are (1+o(1))m, uniformly, and all codegrees are o(m), uniformly. For the latter, for any fixed epsilon>0 a Bin(n-2,rho^2) upper tail at epsilon m is at most (e rho/epsilon)^(epsilon m), so the union bound over n^2 pairs tends to zero; diagonalize epsilon. The existing robust connectivity/nonbipartiteness lemma after deleting at most 12 vertices applies, since m >= (1+epsilon) log n eventually.

For a fixed edit budget A m, the equality-group proof of Section 1 of sparse-genuine-asymmetric-agent21.md gives a constant bound K on the union support of every TF pair of every attainable graph. Indeed on the minimum-degree event d>=m/2, a support of size s has >=s m/4 incident rare bits. The moved-variable equality constraints can be deterministically partitioned into groups of 2 or 3 off-diagonal variables, omitting at most s+1 variables; every group must be monochromatic in the edited graph. At most A m groups can initially be mixed (each such group costs an edit) accounting for at most 2 A m rare bits. For s>=K large enough this forces at least k=ceil(s m/30) entirely rare groups. The independent unconditional group probabilities are <=rho^2, with at most sn/2 groups. Their binomial upper bound is (15 e rho)^k. Union over <=n^(2s) pairs for each s>=K gives o(1), because m log(1/rho)/log n -> infinity. No conditioning of rare bits on degrees is used in this union bound: the minimum-degree event only forces the necessary count. This extends the old support lemma to the present regime.

If the support S has bounded size s, every outside vertex's adjacency is constant on each orbit of the permutations, each of size at least two. The number of originally singleton rare incidences gives the lower bound

    sum_{x in S} d_B(x) - 2 e_B(S) - 2 sum_{x<y in S} codeg_B(x,y)
        = s m-o(m)

uniformly in bounded s. The minimum possible support sizes are r=2,2,4,6,12 by the cited deterministic classifications. The first r low vertices admit the constructions of Section 4 below at cost r m+o(m); they supply the needed upper bounds within A m, say A=100. Therefore every optimal graph admits its requisite witness of size exactly r, and no such witness of larger support. At minimum support:
* R and R_red reduce to one pair with equal exterior rows (with an internal edge required for R_red);
* U and C reduce respectively to two and three pairs with matching blocks (and their requisite internal edges);
* V reduces to four triples, each with a common exterior row, and a nonconstant-block graph that is a diamond or K4 with inconsistent residues.

For r=2,4,6 the exact minimum exterior cost of a given pair partition is sum of exterior rare degrees minus twice the sum of the corresponding exterior codegrees. For r=12 it is sum of exterior rare degrees minus the sum of all within-triple exterior codegrees: min(k,3-k)=k-binomial(k,2) for k=0,1,2,3. The total coefficients of codegree terms are r in every case. Internal rare incidences and internal editing change these costs by bounded constants; in a triple construction at most two extra exterior marks also cost only a bounded constant.

## 3. A localization lemma at the natural scale

The quantile proof in [Agent 25, Section 4.1–4.3](local-resilience-and-degree-extremes-agent25.md) applies for m/log n->infinity and rho->0, independently of its later uniform-codegree condition. In particular,

    q=m-(sqrt(2)+o(1))*sqrt(m log n),
    nF(q+floor(b x))->exp(x) for each fixed x,
    F(q+1)/F(q)=1+(1+o(1))/b.

The degree process converges to the above Poisson process by conditioning on finitely many internal edges and using independent residual degrees. For clarity, bounded deletion and threshold shifts change the binomial tail by 1+o(1) from the ratio estimate, so factorial moments of counts in disjoint intervals converge to the independent Poisson moments. The smallest fixed number of degree points is tight on the b scale and has limiting strictly positive consecutive gaps. The tails below -M are controlled by nF(q-Mb)->e^-M.

We need a uniform upper envelope well beyond any fixed window. The binomial mass sequence f has decreasing consecutive ratios. Its cumulative F is log-concave: F(k+1)/F(k) >= f(k+2)/f(k+1), by summing f(j+1)>=f(j) f(k+2)/f(k+1) for j<=k; hence f(k+2)/F(k+1)<=f(k+1)/F(k), proving F(k+2)/F(k+1)<=F(k+1)/F(k). Thus for all t>=0 and large n,

    nF(q+floor((t+1)b)) <= 2 exp(2(t+2)).                 (1)

Fix r in {2,4,6,12}. Conditional on the internal rare edges and degrees of any specified r-tuple of distinct vertices, their exterior rare neighborhoods are independent uniform subsets of N=n-r elements, of sizes k_i=d_i-d_i(internal). Each exterior codegree W^out_ij is hypergeometric with conditional mean mu_ij=k_i k_j/N. For t>=0, on the event all its degrees are at most 2m and at most q+(t+1)b,

    mu_ij <= a+O(rho (t+1)b+1),   mu_ij <= 5 lambda.     (2)

Indeed k_i<=d_i, and (d_i d_j-q^2)_+ <= (d_i-q)_+ d_j+q(d_j-q)_+, with q<=2m. Replacing n by n-r adds O(rho^2). The constants depend only on r.

Uniformly in the conditioning, for u>0 the hypergeometric upper tail satisfies

    P(W^out_ij-mu_ij>=u | degrees, internal edges)
           <= exp[-u^2/(2(mu_ij+u))].                   (3)

For example, its factorial moments obey E binomial(W,l) = binomial(k_i,l)(k_j)_l/(N)_l <= binomial(k_i,l)(k_j/N)^l. Expand E exp(theta W) in these moments for theta>=0 and use the binomial Chernoff bound. This also gives Var(W)<=mu.

Let A and M be fixed positive constants. We bound the probability of any minimum-support partition with all degrees at least q-Mb, max degree in [q+t b,q+(t+1)b), and exterior cost at most r q-r a+A b. The cost is at least sum d_i minus the weighted exterior codegree sum minus O(r^2). If t is large in terms of A,M,r, the degree sum exceeds r q by at least (t-(r-1)M)b. A cheap partition therefore requires weighted codegree excess above r a at least t b/2. Because the weights are nonnegative with sum r, by (2) and rho->0 this implies some one of the <=binomial(r,2) codegrees exceeds its conditional mean by at least t b/(8r), for all sufficiently large n. By (3) and lambda/b^2 bounded (our assumption rho log n -> finite c), its conditional probability is bounded by

    O_r(exp[-C_1 min(t^2,t b)])

with C_1>0 depending on r and an upper bound on c.

The chance that a specified tuple has all its degrees <=q+(t+1)b is, by conditioning on internal edges, at most [(1-rho)^(-(r-1)) F(q+floor((t+1)b))]^r. This uses the bound on a residual binomial CDF obtained by adjoining r-1 Bernoulli trials and requiring them all zero. Now average the conditional codegree bound over exact degrees satisfying the event (including d_i<=2m), and sum over n^r ordered tuples. By (1), for each integer t the probability is at most

    C_2 exp(C_3 t-C_1 min(t^2,t b)).                     (4)

This bound does not multiply a conditional rare-edge probability by an unconditional degree event without justification; the conditioning on exact degrees is the reason the multiplication is valid. No independence between different tuples is needed.

For t between T and b, (4) is summable with tail tending to zero as T->infinity. For t>b it is bounded by a geometric tail of ratio exp(C_3-C_1 b), which tends to zero as b->infinity. The global degree event d<=2m has probability tending to one. Thus for fixed A,M the limsup probability of any such cheap support containing a root above q+Tb tends to zero as T->infinity.

Finally the first r degrees lie in q+O_P(b); their conditional codegree means are a+O(rho b+1), variances O(lambda), and the finite low-degree tuple conditioning gives codegrees a+O_P(b). The construction costs on these vertices are therefore at most r q-r a+O_P(b). The finite-tuple conditioning assertion follows by summing over n^r tuples in a fixed degree window, each of probability O(n^-r), and then letting the window grow. Taking A,M large first, using the degree lower tail and this upper bound, proves that with arbitrarily high probability all optimal witnesses have every root in the fixed window [q-Mb,q+Tb], for sufficiently large M,T. This localization, not just uniform pairwise concentration, is the key step.

## 4. Realizability and exact selection when c=0

Here are details ensuring the optimization concerns actual edited graphs. For any fixed normalized degree window, with probability tending to one there is no rare edge joining any two vertices in the window: the expected count is O(rho), by conditioning on that edge and using residual-degree tails O(1/n). For a fixed r-tuple in the window its conditioned exterior rows are as above, and the conditional error probabilities transfer uniformly to all such tuples by summing O(n^-r) times o(1) over n^r tuples. Exclusive exterior rare neighbors of every root exist by the uniform row-degree and codegree estimates of Section 2.

For r=2,4,6 copy a representative exterior row within each pair; the costs are exactly their mismatch counts. For R_red make the pair adjacent, for U use the two-pair matching witness, and for C use the three-pair matching triangle. The proof in the cited overlap theorem shows reducedness (original distinct representative rows remain separated even after dropping finitely many coordinates), connectivity/nonbipartiteness (robust exterior and representative nonzero original degrees), and the genuine nonisomorphic cousin (any TF pair fixes the exterior and preserves the pairs by row separation and the uniform support bound, hence the three matching blocks force a simultaneous diagonal swap; twisting toggles the matchings and cannot be an ordinary isomorphism). These arguments need only the uniform degree/codegree and support estimates established in Section 2.

For r=12 use the four-triple majority construction and extremal inconsistent diamond of that theorem. The majority rare row of a triple is nonempty precisely when its within-triple codegree sum is positive (no internal rare edge). The nonempty majority rare rows of disjoint triples are pairwise distinct whp uniformly on finite degree windows: if lambda stays bounded, the conditional expected number of exterior vertices incident rarely to >=3 roots is O(n rho^3)=o(1); if lambda->infinity, each pair intersection has mean (1+o(1))lambda and variance <= its mean, and the expected intersection of two disjoint triple-majority rows is O(n rho^4)=o(lambda). Conditional Chebyshev and Markov give the assertion. The two cases cover arbitrary sequences by subsequences. Give max(0,2-h) empty majority rows a unique exterior rare mark using an exclusive original neighbor, one extra flip each. Assign one marked triple to each degree type of the diamond. The internal cost is 15 or 27; asymmetry follows as in the cited theorem: the uniformly bounded support of any automorphism and row separation fix the exterior, whose rare degrees are Theta(m) versus o(m) for the internal majority rows. The marks and differing diamond degree types preserve every triple class, and the inconsistent F3 residue system then forces identity. The sparse diamond is internally connected and has an exterior mark, and the dense graph has abundant exterior edges. All constructions cost O(m) and the bounds of Section 2 apply to them.

Conversely at an extremal motif the diamond quotient swaps force at least two nonempty target majority rows, so at least max(0,2-h) extra flips are necessary; a nonextremal motif costs at least three additional internal flips, worse than the two-mark construction. This proves the exact per-partition formulas of Theorem A on any fixed degree window; the exterior lower bounds used in Section 3 did not require realizability. The same facts show the score approximation up to O(1) on every such window for all c.

When c=0, lambda/b^2 -> 0. Conditional Chebyshev and mu_ij=a+O(rho b+1) uniformly on a fixed degree window show

    max_{i,j in window} |W_ij-a|/b -> 0 in probability.

The transfer again uses the O(n^-r) tuple-degree probabilities (r=2 suffices for this bound). Thus on the localized window every candidate's score, after subtracting r q-r a and dividing by b, equals the sum of its r normalized degrees plus a uniform o_P(1). The limiting consecutive degree gap between the rth and (r+1)st vertices is strictly positive almost surely. More explicitly, for any delta>0 the probability of a gap <=delta b has limsup bounded by P(X_(r+1)-X_r<=delta), tending to zero as delta->0. Every different root set increases the degree sum by at least this gap. Therefore with probability tending to one the unique best support is precisely the first r. Section 3 allows the window to be enlarged after taking the limit, proving unconditional exact selection. Section 4's per-partition formulas give the claimed integer costs.

The prior codegree correction laws extend as well. When lambda->a_0<infinity the conditional factorial moment proof in Agent 21, Section 5.1, gives independent Poisson(a_0) entries, including degenerate a_0=0. When lambda->infinity, the conditional CLT of Section 5 below applies with sqrt(lambda) scaling; a-lambda=o(sqrt(lambda)) because rho log n->0. Thus its previous centering by lambda and all correction laws remain valid. The marked selection proof in Section 5 justifies independence from the degree extremes also in the bounded-lambda case.

## 5. Joint marked process and crossover limit

For any fixed number h of roots in a fixed normalized window, condition on internal edges and exact degrees there. Their exterior rows are independent uniform k_i-subsets of N=n-h, with k_i=q+O(b). Internal rare edges occur with conditional probability o(1) under the degree-window event by the residual-degree probability estimate. The exterior codegree means equal a+O(rho b+1). If c>0, lambda->infinity.

For the multivariate CLT couple each uniform row to an independent Bernoulli row with inclusion probability k_i/N, by uniform addition/deletion to achieve the prescribed size. The expected number of changed entries per row is at most sqrt(k_i); by independence and exchangeability across rows the expected pair-intersection error is O(rho sqrt(m)), which is o(sqrt(lambda)). For the Bernoulli rows the pair-product indicators are independent over exterior vertices. Each pair variance is (1+o(1))lambda; covariances of pairs with a shared root are O(lambda rho)=o(lambda), and disjoint pairs have zero covariance. Bounded summands give the multivariate Lindeberg CLT after scaling by sqrt(lambda). The coupling gives the same for the uniform rows. The conditional estimates are uniform over the window, since the size estimates are uniform. Consequently the full codegree array (W_ij-a)/b converges conditionally to independent sigma Z_ij, sigma=sqrt(2c), with the conditional mean shift o(b). If c=0 the same scaled array converges to zero by Chebyshev, regardless of lambda.

We verify the selection step rather than assuming independent marks on the lowest roots. Fix a bounded normalized interval I, and for h fixed take ordered distinct roots with all normalized degrees in I. Their degree event probabilities and interval subevents, multiplied by n^h, converge to the corresponding product exp(x) dx intensities (Section 3). Conditional mark convergence on this tuple is uniform over exact degrees and therefore factors from these probabilities. The argument is unchanged with l additional distinct roots also in I, marks tested only on the first h. For any bounded continuous symmetric test 0<=g<=1 of h root degrees and their mark array, the expectation of the sum over ordered h-tuples, with no other degree point in I, divided by h!, is obtained by inclusion-exclusion over additional roots in I. Truncating at order L has error at most E(N_I)_(h+L)/(h! L!), where N_I counts the degree points in I, by Bonferroni. Its limsup is Lambda_I^(h+L)/(h! L!), where Lambda_I=integral_I exp(x) dx, tending to zero as L->infinity. Each fixed term converges by the preceding conditional factorization. The resulting alternating exponential series multiplies the marked h-tuple integral by exp(-Lambda_I)/h!. This is exactly the joint Janossy law of the Poisson points on I with independent Gaussian marks on all their unordered pairs (or the bounded-lambda Poisson mark law). Sorting points is legitimate because the limiting degrees have no ties. Counts outside a fixed finite range of h have arbitrarily small probability by bounded expected count. This proves finite-window convergence of the entire marked point array.

The minimum over a finite window is a continuous function of the marked degrees whenever there are at least r points; use a dummy value otherwise, and choose the upper endpoint large so that this event is negligible. By Section 4 the normalized edit scores on the window converge to the corresponding matching or triple-partition minima, jointly under the same marks. Section 3 controls removal of the truncation in the finite graph.

For the limiting process itself, conditional only on having no degree point below -M, the unconditional expected number of ordered r-tuples with maximum in [t,t+1) and minimum >=-M is at most exp(r(t+1)), by the Poisson factorial intensity. To obtain score <=A requires a weighted centered Gaussian sum of size at least t-(r-1)M-A. For c>0 its probability is <=O(exp(-C t^2)) for large t, uniformly over the finitely many partitions; at c=0 it is impossible for t large. The resulting expectation is summable in t. Almost surely the lowest point is finite and the first r give finite scores. Taking integer A,M covering these random values, Borel-Cantelli implies only finitely many tuples can beat the first r, so the minima exist and are attained. This also gives the limiting window-tail estimate. Distinct candidate partitions/supports at c>0 have different Gaussian linear forms (their weighted unordered edge sets differ), so ties have probability zero, by a countable union. Joint convergence now follows by finite-window approximation and the two tail bounds.

At c>0, already conditional on X_1,X_2,X_3, the candidate pair (1,3) beats (1,2) with strictly positive probability: 2 sigma (Z_13-Z_12)>X_3-X_2. This proves nontrivial support displacement at the crossover. Finally q=m-(sqrt(2)+o(1))sqrt(m log n) gives

    (a-lambda)/b
       = -2 m sqrt(2m log n)/(n b)*(1+o(1)) + O(m log n/(n b)+rho^2/b)
       -> -4c,

since m log n/(n b)=rho log n/b ->0. Hence replacing the center by lambda would shift each limiting coordinate by -r(a-lambda)/b=4rc. This completes both theorems.

## 6. Scope, remaining questions

The new result closes the factor-log gap in the exact sparse low-support selection, and supplies the finite positive degree/codegree crossover for all five global distances. It relies on the earlier deterministic minimum-support witness classifications; all new localization and mark estimates are included above. No claim of exact selection for rho log n -> infinity is made. Local resilience needs a different argument (its supports need not be bounded by a global edit budget). The candidate original Conjecture 6.5 already has the two mathematical reviews cited in the problem README; the unresolved arXiv:2610.30373 full-text novelty gate is unchanged. The present companion theorem requires independent review and literature comparison; no verified-solution count increment.
