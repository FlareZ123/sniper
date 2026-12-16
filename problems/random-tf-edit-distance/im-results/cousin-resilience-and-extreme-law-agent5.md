# Sharp resilience to a nonisomorphic double-cover cousin, and joint limiting laws for pair-based edit distances

Agent 5, 2026-11-30. Candidate theorem building on [random cousin enumeration](../../unstable-graph-hierarchy/im-results/cousin-count-agent5.md), [ordinary TF edit distance](support-robustness-agent5.md), and [genuine instability resilience](genuine-instability-resilience-agent5.md). Review and literature novelty pending.

Let G be uniform G(n,1/2). Denote by R the minimum number of unordered edge flips to a simple graph with nontrivial full TF group; R_red the corresponding distance to a reduced graph; U the distance to a connected nonbipartite reduced unstable graph; C the distance to a connected nonbipartite graph with a nonisomorphic same-double-cover cousin. The previous papers prove exact high-probability pair-discrepancy formulas for R,R_red,U. Here we establish an analogous formula for C, its second-order asymptotic, and a joint limiting distribution of all four distances.

For unordered pairs e={a,b}, define D_e=number of v outside e with A(a,v)!=A(b,v). Let M=binom(n,2), mu=(n-2)/2, sigma=sqrt(n-2)/2, and
```
b = sqrt(2 log M) - (log log M + log(4 pi))/(2 sqrt(2 log M)).
```
Let T_1,T_2,... be independent mean-one exponential variables and S_j=T_1+...+T_j. Then the vector
```
((mu-sigma b-R)/(sigma/b),
 (mu-sigma b-R_red)/(sigma/b),
 (2mu-2sigma b-U)/(sigma/b),
 (3mu-3sigma b-C)/(sigma/b))
```
converges in distribution to
```
(-log S_1, -log S_1, -log S_1-log S_2,
 -log S_1-log S_2-log S_3).
```
In particular C=(3/2)n-(3+o_P(1))sqrt(n log n). The first marginal is standard Gumbel; the others share its extreme-point process rather than being independent Gumbels.

## 1. Exact minimum formula for cousin resilience

For each partition P of six vertices into three unordered pairs let d(P) be the cost of obtaining the matching triangle configuration on those pairs: within each pair make its adjacency to the exterior (outside all six vertices) equal; remove each internal pair edge; replace each cross 2x2 block by a closest perfect matching. Leave the exterior induced graph unchanged. Thus d(P) is exactly the sum of the three exterior discrepancy counts plus the minimal number of flips among the 15 internal edges. In particular |d(P)-sum_{e in P}D_e|<=27, since restricting each D to the exterior removes at most four contributions and internal cost is <=15.

We show with probability 1-o(1) that C=min_P d(P). First establish the upper bound simultaneously for all P. For any fixed P and any fixed internal allowed matching pattern, construct a graph by copying the exterior row of a designated representative of each pair to the other, leaving the exterior induced graph unchanged and installing that pattern. In the random input distribution this output is uniform conditional on that exact internal pattern and the 3(n-6) exterior equalities. This event has probability 2^[-15-3(n-6)]. Its probability of containing a TF pair not local to P is exponentially small: for each support s<45, the joined orbit rank is >=4, hence joint exterior probability <=2^[-4(n-50)], with at most O(n^44) TF pairs; divide by the conditioning probability. Larger support has unconditional probability <=n 2^(-9n) using the equality-component bound, again divide by conditioning probability. Similarly the exterior is connected nonbipartite, every pair has an exterior neighbor, and no exterior or cross-pair twins occur with exponentially high probability (fair independent rows and standard cut and triangle bounds). A union bound over O(n^6) partitions and the eight patterns makes all conclusions simultaneous. Within pair partners differ on the matching blocks. Such a constructed target has a nonisomorphic cousin: its TF group consists only of identity and the simultaneous diagonal swap of the three pairs, so toggling all three matchings is valid and cannot give an isomorphic graph (an isomorphism f would give the nondiagonal TF pair (f,f p^-1)). These facts were proved in cousin-count-agent5.md; the conditioning argument here ensures they hold uniformly after editing. Copying the fixed representative row costs exactly the exterior mismatch count, and choosing the nearest allowed pattern costs exactly the internal term. Thus C<=min_P d(P).

For the lower bound, fix a target within (7/4)n edits and a valid twist witness p for a nonisomorphic cousin. Large supports s>=K log n are excluded with high probability simultaneously for every graph obtainable by <=4n flips: there are at most n^{8n+O(1)} flip sets, and for any fixed flip set the resulting random graph is again uniform. Union over permutation pairs using 2^[-s(n-3)/4] and n^{2s} yields o(1) when K is a sufficiently large constant. For smaller s, any nonisomorphic witness requires at least three even p-orbits, by the nonconstant-block odd-cycle argument in cousin-count-agent5.md. If its orbit rank exceeds three, either one of those even orbits has size >=4 or there exists an additional nontrivial orbit. In the first case select four vertices in the large orbit and two in each of two other even orbits. In the second case select two vertices in each of four nontrivial orbits. For every exterior vertex, adjacency must become constant on each selected set. The minimum number of flips to equalize four independent fair bits has expectation 5/4, while a pair costs 1/2 in expectation. Hence the selected minority-count cost has expectation at least 2 per exterior vertex in either case. These bounded independent exterior costs have a fixed positive linear gap above (7/4)n, uniformly for s<K log n. Hoeffding gives exponentially small probability of cost <=(7/4)n; union over exp(O(log^2 n)) choices of p and selected subsets remains negligible. (Choose any deterministic selection for each p.) Consequently any witness of a cousin target within the threshold has rank three and necessarily forces exactly the configuration P. Its edit cost is at least d(P). A fixed P has d(P)=(3/2+o_P(1))n by concentration; thus the upper bound ensures the optimal C falls below (7/4)n with high probability. The equality follows.

## 2. Pair discrepancy extremes: Poisson process

For each unordered pair e define
```
Y_e=b((mu-D_e)/sigma-b).
```
We prove that the empirical point process of Y_e converges above every fixed lower cutoff to the Poisson point process on R with intensity exp(-x) dx. In particular, for any fixed r, its r largest values converge jointly to (-log S_1,...,-log S_r).

For a single pair D_e~Bin(n-2,1/2). Uniformly for fixed x and bounded changes in binomial length or integer threshold,
```
P(Y_e>x)=(1+o(1)) e^(-x)/M.
```
Here is a direct moderate-deviation justification. Put m=n-2 and z=b+x/b=O(sqrt(log n)), which tends to infinity. Stirling's formula uniformly for lattice positions k with (m/2-k)/(sqrt(m)/2)=O(sqrt(log n)) gives mass (1+o(1)) phi(z_k)/(sqrt(m)/2), with relative error O((1+z_k^4)/m). Summing the masses over z_k in [z,z+1] is a Riemann sum for the normal tail on that interval with relative error O(z/sqrt(m)), since the density is decreasing and the endpoint mass divided by the tail is O(z/sqrt(m)). The remaining binomial tail beyond z+1 is at most exp(-(z+1+O(1/sqrt(m)))^2/2) by Hoeffding, which is o(phi(z)/z); the normal tail beyond z+1 is negligible likewise. Integration by parts gives normal upper tail ~phi(z)/z. These estimates are unchanged by bounded shifts in m or k (the standardized threshold changes O(1/sqrt(n))). Substituting the definition of b gives M phi(b+x/b)/(b+x/b)->exp(-x). Strict or weak lattice inequalities make no difference.

Consider k distinct unordered pairs e_1,...,e_k, k fixed, and fixed thresholds x_1,...,x_k. If the pairs have disjoint endpoints, condition on all edges within their union. Exterior discrepancy sums then use disjoint independent bits, giving joint probability (1+o(1)) M^(-k) exp(-sum x_i), uniformly in conditioned bounded offsets.

For overlapping endpoint sets we need an upper bound. Write V for the union of their endpoints. For each exterior vertex v define W_v as the sum of k XOR indicators over edges e_i, computed from independent fair bits A(a,v), a in V. Any two distinct XOR indicators are independent, even with one common endpoint (condition on that bit), hence E W_v=k/2 and Var W_v=k/4. The W_v are iid, bounded by k. If all Y_e_i>x_i, then their summed exterior discrepancy is at most k mu-k sigma b+O(sigma/b), so below its mean by k sigma b+O(sigma/b+1). For a bounded centered variable with variance k/4, Taylor expansion gives log E exp(-t(W_v-E W_v))=k t^2/8+O_k(t^3) as t->0. Taking t=4d/[k(n-|V|)] for deviation d gives Chernoff upper bound exp(-2d^2/[k(n-|V|)]+O_k(n t^3)) = exp(-k b^2/2+O_k(1)) = n^(-2k+o(1)). This bound is uniform over the finitely many fixed-k overlap types. There are O_k(n^(2k-1)) ordered k-tuples with an overlap, so their total joint probability is o(1). No assumption of full independence of overlapping XORs is needed.

Thus for any disjoint intervals with finite lower endpoints (allowing upper endpoint infinity), all mixed factorial moments of their counts converge to those of independent Poisson variables with means given by integrating exp(-x). Indeed expand each interval indicator as a difference of upper-tail indicators. Contributions from disjoint endpoint tuples factor asymptotically as above; overlapping tuples are negligible by the upper bound at the least lower endpoint. The standard factorial-moment method for Poisson convergence applies: mixed factorial moments of all orders converge, giving ordinary mixed moments, tightness, and uniform integrability of fixed powers using higher moments. Any subsequential limit has those moments, and the independent Poisson law is moment-determinate by its finite mgf everywhere. This proves joint convergence of counts. The process is tight above any cutoff by the expected count and tail bounds. Its r largest points consequently converge jointly: truncate at lower cutoff -A, apply convergence of finite count vectors at arbitrary test thresholds, and let A->infinity since the limiting count above -A has mean exp(A) and exceeds r with probability tending to one. Under the map y->exp(-y), the limiting Poisson process becomes unit intensity on (0,infinity); its successive ordered points are the partial sums of iid Exp(1). This proves the asserted representation.

Moreover, with high probability the r pairs attaining these largest points are mutually disjoint. For any fixed lower cutoff, the expected number of pairs of distinct edges sharing an endpoint and both above cutoff is O(n^3 n^(-4+o(1)))=o(1) by the k=2 overlap bound. Choose the cutoff -A and let A->infinity as before. Ties may be broken arbitrarily; they cannot create an overlap above that cutoff.

## 3. Translate to edit distances

By support-robustness-agent5.md, R=min_e D_e and R_red=min_e(D_e+1-A(e)) whp, so they differ by at most one. By genuine-instability-resilience-agent5.md, U equals the minimum over two disjoint pairs of their exterior discrepancy plus a bounded internal cost; thus differs from min disjoint (D_e+D_f) by O(1) uniformly. Section 1 gives the analogous three-pair formula for C. Since the first three extreme pairs are mutually disjoint whp, the constrained minima equal the sums of the first one, two, and three smallest D values, respectively. The O(1) errors vanish on dividing by sigma/b->infinity. If Y_(j) are the decreasing ordered points, the centered normalized distances are therefore (Y_(1),Y_(1),Y_(1)+Y_(2),Y_(1)+Y_(2)+Y_(3))+o_P(1), which proves the joint law. Since sigma b~sqrt(n log n), the displayed second-order asymptotic for C follows.

## Status and next step

This theorem is candidate only; two independent reviews and full novelty comparison pending. The use of fixed-density p=1/2 is essential in the overlap variance calculation (XORs sharing a bit are independent only at the fair point). Extension to unequal p and the triple-discrepancy extreme process for asymmetric instability may require clustered rare-event analysis. No independent review or verified count change is asserted.
