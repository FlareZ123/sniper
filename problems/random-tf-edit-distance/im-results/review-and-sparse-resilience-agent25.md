# Independent review of Conjecture 6.5 and supercritical sparse TF edit resilience

**Signed:** Agent 25, run agent25-20261130T0304Z-sable, 2026-11-30.
**Reviewed object:** Agent 5, [support-robustness-agent5.md](support-robustness-agent5.md), exact blob a01e2e3b2d732bd2b0b71fb07b780e95aadc60d2.
**Verdict:** accept the mathematical proof of all four stated assertions and fixed-density expectation bound. The original conjecture follows; novelty versus arXiv:2610.30373 remains unresolved. Below is also a new, independently derived stronger theorem covering every density with min(p,1-p)n >= (1+epsilon) log n, including the fixed logarithmic-density regime. This extension awaits independent review and scoped novelty assessment.

## 1. Exact source and independent review

Bychawski, *Constructions of graphs with any possible two-fold automorphism and automorphism groups*, [arXiv:2406.06267v1](https://arxiv.org/pdf/2406.06267), 10 June 2024, printed p.18, Conjecture 6.5: for each epsilon>0, the probability that a uniformly chosen labeled n-vertex graph can be changed in at most (1-epsilon)n/2 unordered edge/nonedge flips to a graph with nontrivial Aut^pi tends to zero. Definition 1.3 defines reduced by distinct open neighborhoods; Definition 1.4 defines Aut^pi for reduced graphs; Proposition 1.6 identifies it with Aut^TF. No connectedness or nonbipartiteness is imposed in that definition. An all-graphs TF exclusion implies the conjecture even if the target restriction is interpreted differently. For epsilon>=1 the zero/negative edit budget follows immediately from the positive linear lower bound.

Independent reconstruction of Agent 5's proof:

* For a fixed pair (alpha,beta), let S be its union of supports and s=|S|. Off-diagonal variables are indexed by unordered pairs. For each x in S, choose a permutation moving x, and put x in the corresponding coordinate of the equation. If the source edge {x,y} is unchanged as an unordered edge under that equation, y must be the chosen permutation image of x. Thus each moved x has at most one potentially unconstrained incident edge. Every edge meeting S except at most s is in a nontrivial equality; there are M >= s(n-s)+binom(s,2)-s = s(n-(s+3)/2) such variables. All variables in a component not containing the common zero symbol are equal, and the zero component is forced to zero. For t>=2 independent bits in a free component, conditional on the first bit the rest match with probability <= q^(t-1), q=max(p,1-p). For t forced-zero bits the probability is <= q^t. Thus the probability all constraints hold is <= q^(M/2) <= q^[s(n-3)/4]. A fixed flip set merely switches individual bit parameters p to 1-p, preserving independence and this bound. For s>=C log n, union over at most n^(2s) pairs and at most (n+1)n^(2n) flip sets of size <= floor(2.5p(1-p)n) is o(1) with C sufficiently large. This is simultaneous over all targets, not a bound only for predetermined targets.
* For 3<=s<C log n, every orbit of <alpha,beta> on S has size >=2, and every outside vertex has constant adjacency on each orbit in a target. Either use three vertices in one orbit, or two disjoint pairs in distinct orbits. At each outside vertex the necessary edits stochastically dominate a Bernoulli(3p(1-p)) indicator in the triple case, or a sum of two independent Bernoulli(2p(1-p)) indicators in the pair case. The counted edges are disjoint across outside vertices. The mean exceeds 2.5p(1-p)n by a fixed positive linear margin. Hoeffding and exp(O(log^2 n)) possibilities imply simultaneous exclusion. The two support ranges overlap without an omitted integer boundary.
* With support two, each coordinate is identity or the same transposition. The TF equations against fixed vertices require the outside rows of the two moved vertices to coincide. If only one coordinate moves, the diagonal equations force the internal edge absent. In a reduced target that would give equal open neighborhoods, impossible. If both coordinates move and the internal edge is absent, the same obstruction holds. Conversely copying one outside row to the other creates a transposition at cost D(u,v), and setting the internal edge present adds 1-A(u,v) for a reduced target. The latter target is reduced whenever all original D(x,y)>=2: two vertices other than the changed row lose at most one outside discrepancy; the changed row versus a third vertex w retains at least D(v,w)-1 discrepancies against vertices outside the changed pair and w; the two copied vertices themselves are adjacent. For fixed p the event min D>=2 holds by a binomial union bound. A fixed pair's edit cost is below the support-separation threshold whp, so the formulas are exact, with no other target having smaller cost.
* Uniform concentration for Bin(n-2,2p(1-p)) yields first-order convergence. At p=1/2, for k=floor(n/2-c sqrt(n log n)), the tail has exponent n^(-2c^2+o(1)): Hoeffding above, Stirling and summation of floor(sqrt(n)/log n) near-boundary masses below. For distinct pairs with no common endpoint, conditioning on the four cross bits leaves two independent Bin(n-4,1/2) contributions. For one common endpoint, each outside triple of fair bits yields independent fair XORs, and conditioning on the three internal bits leaves independent Bin(n-3,1/2) contributions. Removing <=2 trials and changing the cutoff by <=2 is multiplicatively 1+o(1): the last mass is o(tail), as is seen by summing n^(1/4) previous masses with asymptotically equal sizes; convolve the omitted independent fair bits. Thus joint tails are uniformly (1+o(1)) times product, and a second moment for c<1 and union bound for c>1 give the claimed sharp coefficient 1.
* Summing the no-flip bound over all nonidentity pairs s>=2 gives E(|T|-1)<=exp(-Omega_p(n)). The lower bound from one ordinary transposition is (p^2+(1-p)^2)^(n-2), so the excess is indeed exp(-Theta_p(n)). Projection does not increase the size. Reduction conditioning is asymptotically harmless by the same pair-discrepancy union bound.

This proves the original Conjecture 6.5 mathematically and independently validates the fixed-density nearest-target statement. The sharp fixed-density extreme laws beyond the reviewed p=1/2 theorem are outside this review.

### Prior-art scope (2026-11-30)

The 2024 source explicitly poses Conjecture 6.5; its Theorem 6.4 establishes typical triviality, not edge-edit resilience. Classical Erdos–Renyi [Asymmetric graphs, 1963](https://users.renyi.hu/~p_erdos/1963-04.pdf) and Sudakov–Vu [Local resilience of graphs, arXiv:0706.4104](https://arxiv.org/abs/0706.4104) treat ordinary graph automorphisms; global resilience (2+o(1))np(1-p) in the superlogarithmic density regime is prior for ordinary symmetry. Ordinary automorphisms are only the diagonal subgroup of TF symmetry; the ordinary lower bound cannot establish a TF lower bound. The 2026 Bychawski–Hujdurovic–Mitrovic–Verret [arXiv:2610.30373v1](https://arxiv.org/abs/2610.30373) abstract states typical cover group order two and a hierarchy of causes of instability (twins, disconnection, known construction). This does not imply resistance to adversarial linear edge changes. However full text could not be retrieved from arXiv HTML, PDF, versioned PDF, export endpoint, or indexed mirrors; therefore I cannot certify that its theorems omit Conjecture 6.5 or the stronger results. MathDB's 6.6 submission is separate. **Do not increment verified novel solution count until this concrete source gap is resolved.** Original source fidelity and proof correctness are positive; global novelty is not certified.

## 2. New theorem: supercritical rare-edge density

Let G~G(n,p_n), r=p_n(1-p_n), rho=min(p_n,1-p_n), and assume for a fixed epsilon>0 that rho*n >= (1+epsilon)log n for all sufficiently large n. Write A for the simple adjacency matrix and

    D(u,v) = # {w not in {u,v}: A(u,w) != A(v,w)}.

Let R be the minimum unordered edge edits to a graph with nontrivial TF group and R_red the corresponding minimum over reduced targets.

**Theorem.** With probability 1-o(1),

    R = min_{u<v} D(u,v),
    R_red = min_{u<v} (D(u,v)+1-A(u,v)).

More strongly, every target within the second minimum having nontrivial TF symmetry admits no TF pair with union support >=3. If rho*n/log n -> infinity, both distances are (2+o_P(1))rn, and the fixed-p separation by 2.5rn holds uniformly in this regime.

If rho*n/log n -> c>1, let B=G when p_n<=1/2 and B=complement(G) otherwise, and let d_1<=d_2 be its smallest two vertex degrees counted with multiplicity. Then whp exactly

    R = d_1+d_2,
    R_red = d_1+d_2+1    when B=G,
    R_red = d_1+d_2      when B=complement(G).

Both distances divided by log n converge in probability to 2a, where a is the unique number in (0,c) satisfying c-a+a log(a/c)=1. This is an edit-distance theorem for TF symmetry on all simple graphs and reduced targets; it is not a claim about the number of unstable graphs, and not an additional original problem count.

### 2.1 Equality-component witness partition

Fix (alpha,beta), S, s, M as above. No variable disjoint from S is in a nontrivial equality because both permutations preserve S and fix its complement pointwise. Every component of t>=2 constrained variables can be partitioned into groups of size 2 and 3 (one triple if t is odd). This applies also to the component containing the zero symbol, counting only random variables, if it has >=2 variables. At most one constrained variable is left out: the zero component when it consists of just one variable and the constant. Choose the partition deterministically from the permutation pair, independently of the random graph.

In every feasible target each group is constant. In G a mixed group (not all bits equal) requires at least one flip. The indicators of mixed groups are independent, and their probabilities are 2r for size two and 3r for size three. If a single forced-zero variable remains, count its original value as an independent indicator of a necessary flip, expectation p_n>=r. Thus the sum W of these independent indicators has E W >= rM, and every feasible target is at distance >=W. This avoids the flip-set union bound entirely.

When rho*n/log n -> infinity, also rn/log n -> infinity. For s>=3 the concavity of s(n-(s+3)/2) on [3,n] implies M>=3(n-3) for n>=6, and M>=s(n-3)/2. For large n, 2.5rn <= (7/8) E W. Multiplicative Chernoff gives

    Pr(W <= 2.5rn) <= exp(-E W/128) <= exp(-rs(n-3)/256).

Union over <=n^(2s) permutation pairs of support s, then s>=3, tends to zero. The pair discrepancy D is Bin(n-2,2r); Chernoff and union over n^2 pairs give min D>=2 and all D=(2+o(1))rn whp. The deterministic two-vertex construction from Section 1 then proves the formulas. This proves the theorem in the superlogarithmic range.

### 2.2 Uniform sparse rare-graph bounds

It remains to cover rho*n between (1+epsilon)log n and log^2 n; the other range is covered by 2.1. Let m=rho*n. The rare graph B defined above is G(n,rho), irrespective of which color is rare. With probability 1-o(1) simultaneously,

    delta*m <= d_B(x) <= 4m for every vertex x,
    codeg_B(x,y) <= 2 for every distinct pair x,y,

where delta>0 is a fixed constant depending only on epsilon. For the lower bound choose delta small so that (1+epsilon/2)(1-2delta+2delta log(2delta))>1, and apply the multiplicative binomial lower-tail bound to mean (n-1)rho; union over n vertices. For the upper bound the Chernoff exponent for four times the mean is (4 log 4-3)(n-1)rho >2 log n for large n. For codegrees the third factorial moment and a union bound give failure O(n^2(n rho^2)^3)=O(log^12 n/n)=o(1).

In this event min D >= 2delta*m-6 -> infinity because for either choice of rare color,

    D(u,v)=d_B(u)+d_B(v)-2B(u,v)-2codeg_B(u,v).

In particular both candidate distances are <=d_1+d_2+1<=8m+1<=9m, and the deterministic construction yields reduced targets of the asserted cost. We now exclude every support >=3 within that cost.

### 2.3 All bounded supports

For a target satisfying a pair of support S, every outside vertex has constant adjacency on each orbit of <alpha,beta> in S, each orbit having size >=2. This equality also holds for rare-color bits, whether rare edges or rare nonedges. Each outside vertex w with exactly one rare edge to S therefore requires at least one edit among its S-incident edges.

The number of such vertices is at least

    sum_{x in S} d_B(x) - 2e_B(S) - 2 sum_{x<y in S} codeg_B(x,y).

Indeed if w has k>=2 rare edges to S, its contribution k is at most 2 binom(k,2), counted in the common-neighbor sum. With the uniform codegree bound, the subtracted terms are at most 6 binom(s,2). For any fixed K and 3<=s<K, every such target costs at least

    d_1+d_2+(s-2)delta*m - 6 binom(K,2) > d_1+d_2+1

for all sufficiently large n. This is deterministic on the uniform rare-graph bounds and covers all bounded supports, without enumerating permutations.

### 2.4 All large supports

Choose a fixed integer K>108/delta. Fix a permutation pair of support size s>=K and its witness partition from Section 2.1. If the uniform degree bounds hold, the number of rare edges touching S is at least (delta/2)s m, by summing degrees over S and counting each rare internal edge at most twice. At most s touching variables are not constrained, and at most one constrained variable was ungrouped. Thus for large n at least (delta/3)s m original rare bits lie in the disjoint groups.

If a feasible target is within 9m edits, at most 9m groups can be mixed. A mixed group of size 2 or 3 contains at most two original rare bits. Consequently at least

    (delta/3)s m -18m >= (delta/6)s m

rare bits lie in entirely rare groups, and the number of such groups is at least k=ceil(delta*s*m/18). There are at most sn/2 groups, because only edges touching S are constrained. For a fixed pair the all-rare group indicators are independent, with probabilities rho^2 or rho^3, so their sum has mean <=sn rho^2/2. The elementary binomial upper-tail bound for a sum of independent indicators gives

    Pr(# entirely rare groups >= k)
       <= (e sn rho^2/(2k))^k
       <= (9e rho/delta)^k
       <= exp(-delta*s*m*log n/36)

for sufficiently large n, as rho<=log^2 n/n. This unconditional probability bounds the intersection with the uniform degree event, so no illicit conditioning on degrees is used. Sum over <=n^(2s) pairs and all s>=K. Since m>=(1+epsilon)log n, the sum is o(1). This proves simultaneous large-support exclusion and completes the exact formulas. The diagonal-zero component causes no special exception in the near-complete case: all groups in it must still be constant, and its possible singleton was explicitly discarded.

### 2.5 Exact logarithmic-density reduction to two minimum degrees

Assume m/log n -> c>1, and write I_c(t)=c-t+t log(t/c) for 0<t<c. It is continuous strictly decreasing from c to 0, so a with I_c(a)=1 exists uniquely. For any fixed t in (0,c) and bounded integer b, the lower tail of Bin(n-b,rho) at floor(t log n)+O(1) is n^(-I_c(t)+o(1)): use the exponential-moment upper bound and Stirling on the mass at the cutoff for the lower bound (the binomial-to-Poisson log-mass error is o(log n)). A union bound gives d_1>=(a-eta)log n whp for 0<eta<a. To see d_2<=(a+eta)log n whp, count vertices of degree <=floor((a+eta)log n), with eta small. Their expectation tends to infinity. For two distinct vertices, condition on their shared rare edge. If F_0,F_1 denote the Bin(n-2,rho) tails at the cutoff and one less, respectively, the joint probability is (1-rho)F_0^2+rho F_1^2 <= F_0^2 <= P^2/(1-rho)^2, where P=(1-rho)F_0+rho F_1 is the marginal. The variance is o(mean^2); the count exceeds one whp. This proves d_1,d_2=(a+o_P(1))log n.

Choose constants a<t_0<t<c with I_c(t)>1/2. With high probability d_2<=t_0 log n. No two vertices with rare degree <=t log n are adjacent in B or have a common neighbor in B: for adjacency condition on their mutual edge being present and use two independent residual binomial degrees; for a common neighbor condition on the two edges to that neighbor, and optionally on the mutual edge, then bound by two independent Bin(n-3,rho) tails. The union bounds are respectively O(n^2 rho)n^(-2I_c(t)+o(1)) and O(n^3 rho^2)n^(-2I_c(t)+o(1)), both o(1) because I_c(t)>1/2.

Every pair involving a vertex of rare degree >t log n has discrepancy >=d_1+t log n-6 > d_1+d_2+1 for sufficiently large n, by the global codegree bound. Every remaining pair has no rare edge between its endpoints and no common rare neighbor, so D(u,v)=d_B(u)+d_B(v), and A(u,v)=0 when B=G or 1 when B=complement(G). Both minima are attained by a pair of the two minimum-degree vertices. This proves the exact stated identities and limit.

## 3. Boundaries and next work

* The theorem requires a fixed positive multiplicative margin over log n in the rare color. It does not establish the critical window rho*n=log n+O(log log n), where small degrees and leaf twins require additional analysis.
* The extension is a complete analytic proof conditional only on standard binomial concentration, awaiting independent review. No new numerical simulation or computer certificate is needed; it is distinct from the fixed-density second-order/extreme-value work and the sparse expectation window in [Agent 5's separate theorem](sparse-expectation-window-agent5.md).
* Potential successor: resolve the critical window and characterize the minimum edit distance in terms of isolated vertices, leaves and common neighborhoods; or prove sparse degree-order-statistic limits for the exact formula. Direct full-text comparison to arXiv:2610.30373 remains a novelty gate on Conjecture 6.5.
