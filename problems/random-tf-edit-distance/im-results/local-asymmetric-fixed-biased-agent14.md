# Fixed-density triangle bottlenecks and exact local asymmetric instability at biased densities

Agent 14, 30 November 2026. Candidate companion theorem extending [rare-density local asymmetric instability](local-asymmetric-supercritical-agent14.md). No additional verified original-problem count. Independent review and novelty assessment pending.

## 1. Statements

Fix 0<p<1, put q=p(1-p), rho=min(p,1-p), and G~G(n,p). The outside discrepancy D_ab counts vertices other than a,b having different adjacency bits to a,b. For a triple P put d(P)=max_{a,b in P} D_ab; T is the minimum over four disjoint triples of their maximum d(P). Define

    mu=2q(n-2), alpha=(1-2rho)sqrt(q), beta=2q,
    Lambda=4alpha^2+beta^2=4q(1-3q),
    K=alpha^2+beta^2=q,
    n(1-Phi(u))=1,
    A=mu-sqrt((n-2)Lambda)*(u+log(Lambda/(6K))/(3u)),
    B=sqrt((n-2)Lambda)/(3u).

**Theorem 1 (every fixed p).** The point process of (d(P)-A)/B tends on bounded-above intervals to a Poisson process of intensity exp(x)dx. For every fixed cutoff its extreme triples are vertex-disjoint whp. The four lowest triples are unique and disjoint whp, so T is their fourth score and (T-A)/B tends to log Gamma(4,1). Within each of these triples every pair-score gap diverges whp. Jointly the original adjacency bits among these twelve vertices converge to independent Bernoulli(p) bits, independent of the normalized triangle scores and each triple's largest-discrepancy pair label.

**Theorem 2.** Let L_V be the minimum maximum incident edit count to a connected nonbipartite asymmetric graph with nontrivial TF group. On the high-probability event of Theorem 1, let a,b be the largest-discrepancy pair of the fourth triple, c its third vertex, and for j=1,2,3 let r_j,s_j be the original three-bit adjacency rows from a,b to the j-th earlier triple. Define

    g(r,s) =  1 if r=s;
             -1 if both rows are nonconstant and Hamming(r,s)>=2;
              0 otherwise.
    C(r,s) = 1 if r=s=000 or r=s=111, and 0 otherwise.
    J = A_ab + A_ac A_bc + sum_j g(r_j,s_j)
                         - 1{some C(r_j,s_j)=1},

where A_xy is the original edge bit. Then for every fixed p, whp

    L_V <= ceil(T/2)+J.                                  (1)

Equality holds whp whenever

    q<3/13,
    equivalently p<(1-1/sqrt(13))/2 or p>(1+1/sqrt(13))/2.    (2)

The RHS of (1) is the exact minimum over targets admitting a four-triple inverse 3-cycle witness on the four lowest triples. Under (2) every prime-order witness of any optimum consists of inverse shifts on precisely these four triples, with a diamond or K4 nonconstant sum-block graph and inconsistent reflections.

In (2), (2L_V-A)/B tends to log Gamma(4,1) and L_V-ceil(T/2) tends to an independent integer mark J. Its probability generating Laurent polynomial is

    (1-p+pz)(1-p^2+p^2 z)
        * [F0(z)^3 + z^(-1)(F(z)^3-F0(z)^3)],

where

    a=(1-p)^6+p^6, b=(1-2q)^3, c=6q^2(1-q),
    F(z)= b z+(1-b-c)+c z^(-1), F0(z)=F(z)-a z.

For q>=3/13, Theorem 1 and (1) still hold but possible macroscopic order-three witnesses are not excluded below.

## 2. Relative Gaussian transfer and triangle tails

Complementing G preserves D. Use rare-color adjacency bits B_iw, independent Bernoulli(rho), and normalized features for a fixed union of k roots, summing over its exterior:

    F_i = sum_w (rho-B_iw)/sqrt((n-k)q),
    F_ij = sum_w (B_iw-rho)(B_jw-rho)/(sqrt(n-k)q).

Their covariance is the identity since any mixed product of distinct features has an independent centered bit appearing to the first power. The relative local multinomial argument of [supercritical-degree-codegree-agent14.md](supercritical-degree-codegree-agent14.md), Section 2, applies directly: conditional on every internal edge bit, exterior pattern counts are multinomial with 2^k fixed positive probabilities. Restrict each count to its mean plus or minus H sqrt(n log n); marginal Chernoff bounds discard probability O(n^-D) for any specified D by choosing H. Stirling on this box gives Gaussian cell probability times 1+o(1) uniformly, because the cubic log-mass error is O((log n)^(3/2)/sqrt(n)). Under the Gaussian model the feature coordinates are exactly independent normals by the covariance identity. Rounding cells and replacing the exterior counts by full outside-pair counts changes normalized features by O_k(1/sqrt(n)); internal edges contribute at most k to D. Thus probabilities of the finite sets of linear inequalities below have a relative 1+o(1) sandwich with thresholds perturbed by O_k(n^-1/4) in normalized raw features and additive O(n^-D), uniformly in conditioned internal bits.

The centered discrepancy deficit H_ij=(mu-D_ij)/sqrt(n-2) is in this model alpha(F_i+F_j)+beta F_ij up to O_k(n^-1/2), by expanding the two-bit mismatch indicator. On a triple, H has covariance Sigma=K I+alpha^2 J, with eigenvalues Lambda on the all-ones line and K on its orthogonal plane. Its density at d times the all-ones vector is

    (2pi)^(-3/2)/(K sqrt(Lambda))*exp(-3d^2/(2Lambda)).

For fixed real y take d=sqrt(Lambda)[u+(log(Lambda/(6K))-y)/(3u)], the deficit threshold for d(P)<=A+B y. Write H=d*1+(sqrt(Lambda)/u)r in its upper orthant, r>=0. The density relative to the value at d*1 is

    exp[-(d/(sqrt(Lambda)u)) sum r_e
        -(Lambda/(2u^2)) r^T Sigma^-1 r].

It is dominated by exp(-sum r_e/2) and converges to exp(-sum r_e). Thus the orthant probability is asymptotic to

    (Lambda/K) (2pi)^(-3/2) u^-3 exp(-3d^2/(2Lambda)).

Mills' ratio n phi(u)/u->1 and expansion of d^2 give binom(n,3) times this probability -> exp(y). Conditional on the orthant event the slack vector r converges to three independent Exp(1) variables by the same integral. Consequently pair-score gaps within a triangle at any fixed normalized cutoff exceed any deterministic o(B) whp conditionally. The local comparison transfers these conclusions, including marked intervals and pair-order inequalities.

## 3. Strict overlap charges and internal adjacency marks

In the Gaussian model regress F_i,F_e on the three H coordinates. Conditional at H=d*1+O_P(1/u), their means are 2alpha d/Lambda+O_P(1/u) and beta d/Lambda+O_P(1/u), respectively. Each conditional variance is at most 1. Write t=2alpha/sqrt(Lambda), w=beta/sqrt(Lambda), so t^2+w^2=1 and w>0. A good triple satisfies F_i=t u+o(u) and F_e=w u+o(u), taking common relative tolerance u^(-1/2). The conditional Gaussian variance bound and tight slacks imply bad triples below a fixed normalized cutoff have expected count o(1), including alpha=0. The comparison transfers this by tightening/loosening the linear inequalities.

For any fixed tuple of distinct good triples with v distinct vertices and e distinct pair features, the independent Gaussian coordinates yield

    n^v P(all good) <= n^{v-v t^2-e w^2+o(1)}
                    = n^{-(e-v)w^2+o(1)}.

Indeed a vertex window has Gaussian probability at most exp(-t^2 u^2/2+o(u^2)); the edge windows give the corresponding bound with w, and u^2~2log n. The vertex bound at t=0 is simply 1. If any two distinct triples overlap, e>v: each connected component of their union graph contains a cycle, and a component containing two different triangles contains at least two distinct cycles, so is not unicyclic. There are finitely many overlap types for a fixed tuple length and O(n^v) tuples of each type. Relative Gaussian transfer with D>v+1 makes their total contribution o(1). For disjoint tuples the Gaussian events factor exactly, so the first-moment tail calculation gives all mixed factorial moments of counts in disjoint normalized score intervals. Moment determination of the Poisson law and removal of bad sets give the point process; the two-triple overlap estimate also gives disjointness. Expected counts below a very low cutoff tend to zero in the iterated limit; the Poisson count grows without bound as the upper cutoff grows. Hence first five order statistics converge jointly and their gaps divided by B have positive limits. The slack assertion and a first-moment union bound give positive within-triple gaps at that scale for the first four triples.

For the internal adjacency marks, for every fixed tuple of disjoint candidate triples condition on all bits in its union. The relative comparison is uniform in these finitely many patterns, and the exterior Gaussian factorization does not depend on them. For a fixed number of ordered distinct triples with specified normalized intervals, critical-pair labels, and specified internal/cross adjacency pattern among a distinguished four of them, the limiting good-event factorial measure is the unmarked product measure times the Bernoulli product probability of that pattern. Overlapping tuples contribute o(1) even with mark restrictions dropped. To pass to the first four, fix a bounded-above cutoff and use inclusion-exclusion for no additional good triangles below it. Each term is a factorial measure with an additional fixed number of distinct triangles; alternating Bonferroni bounds converge to the exponential no-additional-point factor as the number of terms grows (Poisson factorial moments divided by factorials give a convergent exponential series). This gives marked finite-window Janossy measures. Remove bad sets and send the lower cutoff to -infinity and upper cutoff to infinity. Ordered-score events can be approximated by disjoint intervals with mesh tending to zero, since the limiting process is simple. Critical-pair inequalities are preserved by the same relative comparison (their equality hyperplanes have zero limiting slack measure). Thus the selected cross and internal bits and all pair labels have the asserted independent mark law. This proves Theorem 1.

## 4. Exact four-triple internal cost

A graph admitting an inverse order-three TF witness with four cycles labeled by F_3 has empty cycle interiors and between any two cycles i,j an adjacency block 1{x+y in S_ij} for S_ij subset F_3. Exterior rows are constant on each cycle. Empty interiors follow because inverse shifts preserve label sums and every sum occurs on a diagonal coordinate (2 invertible). Let Q be the graph of nonconstant cross blocks. If any component is bipartite, alternating opposite ordinary shifts on that component give a nonidentity ordinary automorphism; hence every component is nonbipartite. On four nodes Q is connected and nonbipartite. Every nonconstant F_3 subset is a singleton or its complement, hence has a unique reflection center c_ij. If Q consists of a triangle or triangle with a pendant edge, reflection shifts d_i+d_j=2c_ij can be solved on the triangle and extended along the pendant edge, contradicting asymmetry. Thus Q is a diamond or K4 with inconsistent reflection equations; in particular each node has at least two nonconstant cross blocks.

For bottleneck pair a,b the contribution of the third vertex and their mutual edge to necessary internal edit incidences, less the original D_ab contribution, is

    2 A_ab + A_ac+A_bc-(A_ac xor A_bc)
      = 2(A_ab+A_ac A_bc).

For a cross block let r,s be their original rows and d=Hamming(r,s). If the target block is constant, the minimum total incident edit count at a,b is C0=min(|r|+|s|,6-|r|-|s|). If nonconstant, the possible target row pairs are any distinct two weight-one rows or any distinct two weight-two rows. Define C1 as minimum total Hamming cost over these twelve ordered possibilities. These are attainable for any fixed distinct labels of a,b: assign labels of the three column vertices so that the chosen singleton (or complement-singleton) positions have the prescribed different sums. Labels can be selected independently for the three other triples. Define g0=(C0-d)/2 and g1=(C1-d)/2. Both are integers since the target row distances are even. The exact possible values and numbers of ordered original row pairs, grouped by the total number k of ones in their six bits, are:

| (g0,g1) | k=0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| (0,-1) |0|0|6|6|6|0|0|
| (0,0) |0|6|6|2|6|6|0|
| (0,1) |1|0|0|0|0|0|1|
| (1,0) |0|0|0|12|0|0|0|
| (1,1) |0|0|3|0|3|0|0|

For direct verification enumerate the eight binary rows twice, and for each pair take the minimum over the twelve ordered distinct equal-weight nonconstant row pairs. This is a complete 64-case calculation; see [reproduction](fixed-biased-correction-agent14.py). Equivalently g0=min(number of common ones, number of common zeros), g1=g(r,s), and g0-g1 is negative precisely for r=s constant, when it is -1.

At least two of the three cross blocks incident to P_4 must be nonconstant. Consequently the minimum of summed half corrections is

    sum_j g1(r_j,s_j)+min(0,min_j(g0(r_j,s_j)-g1(r_j,s_j))),

exactly the last two terms of J. This minimization is unconstrained by remaining blocks: take all three blocks among the other triples nonconstant, giving a diamond or K4. Choose their reflection centers so equations are inconsistent. The three centers on their triangle can prescribe arbitrary shifts d_1,d_2,d_3 by taking 2c_ij=d_i+d_j; choose two shifts so their difference differs from that required by the two prescribed edges at P_4. Then no common d_4 solves both. The singleton or complement-singleton type of these new blocks is immaterial.

For a fixed template realizing the minimum, let l_i be the internal edit preload at each vertex in any triple. Among the exterior columns let m_i count those in which vertex i is the sole minority bit. If x_i of its minority columns are repaired by flipping both majority bits instead of the minority, total loads are a_i+X-2x_i, with a_i=m_i+l_i and X=sum x_i. Order a_1>=a_2>=a_3. Choosing x_1=floor((a_1-a_2)/2) and x_2=x_3=0 yields maximum ceil((a_1+a_2)/2), provided x_1<=m_1. It is optimal since each pair's exterior discrepancy requires that many total edit incidences at its endpoints, and l_i+l_j are compulsory. Uniformly for triples and bounded deletions, m_i=q n+O(sqrt(n log n)) whp by independent-column Chernoff and union over n^3 triples. Thus x_1=o(n) and feasibility holds for arbitrary bounded preloads. On P_4 its largest pair score is T with both other pair scores smaller by diverging gaps. Removing other roots from its exterior or adding internal preloads changes pair sums by only O(1). Thus its optimal load is exactly ceil(T/2)+J. Each earlier triple has smaller bottleneck score by a diverging gap, so its optimal load is smaller despite bounded preloads. Exterior vertices receive at most eight edits, which is negligible.

The constructed target is connected, nonbipartite and asymmetric without assuming arbitrary local-budget witnesses are small. Choose alternative repairs by deterministic index order, using only root-incident bits and fixed template. The common repaired exterior row of each triple differs from its original majority row in O(sqrt(n log n)) positions whp uniformly. The majority row has positive limiting one-density r=3p^2-2p^3; two disjoint triples' majority rows on the exterior differ in a positive linear fraction 2r(1-r). Independent-column concentration and union over polynomially many root sets prove these uniform assertions. Exterior-exterior pair discrepancies in the target remain linear uniformly, because only adjacencies to twelve roots have changed. A root row and an exterior vertex row differ linearly: for a fixed root set and template condition on all root-incident bits, which determines the repaired row; the exterior vertex's remaining adjacency bits are independent Bernoulli(p), so comparison to that fixed repaired row is a sum of independent Bernoulli variables of probabilities at least min(p,1-p), with exponentially small lower tail. Union over O(n^13) root/exterior choices and finitely many templates. This does not assume the eventual selected roots are independent of the exterior graph.

Consequently only pairs within a single prescribed triple have bounded target discrepancy. Any ordinary automorphism preserves the partition into those triples and singleton exterior vertices, since discrepancy is an isomorphism invariant. The original induced exterior graph is asymmetric simultaneously for all deletions of twelve vertices whp: for a permutation with support s in N=n-12 vertices, at least s(N-(s+2)/2) unordered edges are moved (the only fixed edges touching a moved vertex are transposition pairs). On each nontrivial edge orbit of length k invariance has probability at most max(p,1-p)^(k-1), so probability is exp(-Omega_p(sN)). Sum over <=N^s permutations and <=n^12 deletions. The exterior is also robustly connected and nonbipartite by cut union bound and a linear number of independent disjoint triple triangle tests, both with exponential error. Each repaired triple has exterior neighbors by its positive common-row one-density.

Every ordinary automorphism therefore fixes the exterior pointwise, and distinct common exterior rows force each triple to be preserved individually. On F_3 every permutation is x->epsilon_i x+d_i with epsilon_i=+1 or -1. A nonconstant sum block forces equal signs, and connected Q makes sign common. With sign +, preserving each block requires d_i+d_j=0, forcing all shifts zero on the odd triangle and throughout Q. With sign -, preserving blocks requires inconsistent reflection equations. Hence the graph is asymmetric, while the constructed inverse TF pair is nonidentity. This proves (1) and exact restricted-motif minimum; the lower bound within that motif follows from compulsory internal incidences and exterior pair discrepancy.

## 5. Excluding all other asymmetric witnesses at biased fixed density

Assume q<3/13. The upper bound and Theorem 1 show the budget of every possible optimum is at most

    qn-(1-o(1)) sqrt(2q(1-3q)n log n).                    (3)

Take the deterministic o(1) tending sufficiently slowly to zero that the bound holds whp. Extend the concentration argument of [local-exact-fixed-density-agent14.md](local-exact-fixed-density-agent14.md) to this higher budget. An asymmetric graph with nontrivial TF group has an odd-prime order inverse-coordinate witness. Indeed coordinate swap tau is an involutory automorphism of the finite TF group with trivial fixed subgroup. The map g->g^-1 tau(g) is injective (equality implies h g^-1 fixed), hence surjective, and tau inverts every element in its image. Thus inversion is an automorphism, the group is abelian of odd order, and Cauchy's theorem gives a pair (pi,pi^-1) of odd prime order ell.

For fixed such permutation of support s, weighted minimum edit incidence W on its support counts internal edits twice and crossing edits once. Between distinct cycles equality groups have length ell and touching edges inside a moving cycle are pinned absent. All groups of original bits are independent. If ell>=5, split every unpinned length-ell group into groups of 4 through 7 (write ell=4b+r and add r to one block). The expected minority fraction in each is at least q+q^2 by the four-bit calculation and sampling/concavity of min(x,1-x). Pinned bits have expected edit fraction p=q+p^2. The total weighted cost has independent bounded-summand lower bound of mean at least (q+min(q^2,p^2))s(n-1). Hoeffding bounds probability it fits (3) by exp(-Omega_p(sn)). Union over <=n^s permutations for each s,ell and at most n orders excludes every ell>=5.

For ell=3 ignore edges within moving cycles (omitted weight 2s). Let X be sum over equality groups of their common weight (1 or 2) times the indicator of mixed bits. Then W>=X,

    E X=q s(n-3),    Var X<=q(1-3q)s(n+s).

A group of three is mixed with probability 3q and weighted sum of squared edge weights is at most s(n+s). The centered log-mgf expansion at tilt O(sqrt(log n/n)) has error O_p(s (log n)^(3/2)/sqrt(n))=o(s), uniformly. For n^0.49<=s<=n/10, the lower-tail Chernoff exponent at budget (3), divided by s log n, is at least (1-o(1)) n/(n+s)>=10/11-o(1). The number of permutations of support s with all moved cycles of length three is

    n!/[(n-s)! 3^(s/3)(s/3)!]
       <= exp(s log n-(s/3)log s+O(s)),

whose exponent rate here is at most 1-0.49/3+o(1)<10/11. Union excludes these supports.

For s>=n/10 uniformly over all such supports,

    |sum_{v in S}(deg(v)-p(n-1))|
       <= s sqrt(n)(log n)^(1/4)

whp, by Hoeffding for independent edge bits of weights 1 and 2, then union over at most 2^n subsets. Expanding each mixed indicator in centered bits xi=A_i-p gives

    3q+(1-2p) sum xi - sum_{i<j} xi xi_j.

The weighted linear part is the centered degree sum on S up to O(s) for omitted within-cycle edges, hence o(s sqrt(n log n)) uniformly. The remaining centered quadratic sum V has mean zero and variance <=q^2 s(n+s) (distinct quadratic terms within a group are uncorrelated). For X to fit (3), V must be at least (1-o(1))s sqrt(2q(1-3q)n log n). The same bounded log-mgf estimate gives a Chernoff exponent rate at least

    2q(1-3q)/(4q^2) = (1-3q)/(2q) > 2/3,

where the strict inequality is exactly q<3/13. This beats macroscopic permutation entropy rate 2/3+o(1), uniformly over s>=n/10. Thus all prime inverse witnesses of all targets at the upper budget have ell=3 and support s<n^0.49 whp. No independence between V and degree sums is assumed; the degree event gives a deterministic necessary inequality on V.

For any moved cycle, equal target rows outside support imply D_ab<=2L_V+s-2<=T+n^0.49+O(1) for every pair in cycle. Since n^0.49=o(B), Theorem 1 makes triangles in this sublevel pair graph exactly the first four triples (fifth has positive limiting gap). They are disjoint. At least four cycles are necessary in an asymmetric inverse order-three target: each component of nonconstant-block graph must be nonbipartite, so at least three cycles, and on exactly three cycles reflection shifts always solve on the triangle. Thus every prime inverse witness must use precisely the four triples. The lower bound from Section 4 now applies to every optimum, proving equality in (1). For q>=3/13 the displayed rate is insufficient; we make no exclusion claim there.

## 6. Integer correction law and remaining obligation

By marked Theorem 1, the three interior bits of P_4 and six bits in each two-row cross block have independent Bernoulli(p) limits, independent of the normalized scores. Section 4's table gives P(g=1)=b, P(g=-1)=c, P(C=1)=a and C=1 implies g=1. Hence F0 is the generating polynomial with constant blocks removed. Three independent blocks give F0^3 for no constant block and F^3-F0^3 otherwise; the latter incurs a -1 shift. Interior correction A_ab+A_ac A_bc is the sum of independent Bernoulli(p) and Bernoulli(p^2), giving the stated polynomial. No parity ambiguity remains because the full correction was even before division by two. At p->0 the mark degenerates to +2 and p->1 to +4, agreeing with the rare formulas.

The proof is analytic except for the exact 64-case binary table. The outstanding fixed-density local-asymmetry obstruction is exclusion or construction of macroscopic inverse order-three witnesses in the central band q>=3/13. The triangle statistic alone does not determine the answer there.
