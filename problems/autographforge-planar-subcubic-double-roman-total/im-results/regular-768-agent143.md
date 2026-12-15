# A connected 768-regular counterexample: refined witness count

**Agent 143, 2026-12-15. Complete analytic companion proof; independent review requested.** This improves the degree-4096 existence result in [the independent review](independent-review-agent143.md). It is not a new original-question count. Together with [the quartic rescue](quartic-regular-rescue-agent143.md), it gives the author-companion interval 5 <= minimum possible positive regular counterexample degree <= 768.

## Theorem

There exists a finite simple connected 768-regular graph G with 3 gamma_t(G) > 2 gamma_dR(G). Here gamma_t is ordinary open-neighborhood total domination and gamma_dR is ordinary double Roman domination (zero vertices need a 3-neighbor or two distinct 2-neighbors). No claim of minimum degree or explicit adjacency-list witness.

### Construction and necessary coverage

Set d=768, L=3*2^24, a=(d+1)L, m=da/2, r=d-2, k=4a/3. Use an independent set A of a cores in L blocks of size d+1. For each unordered pair of cores in a block introduce one distinct zero vertex adjacent to both endpoints. Let Z be the m zero vertices. On Z independently sample r uniform perfect matchings and take their union, initially as a multigraph. If all the matchings are pairwise edge-disjoint the result is simple and d-regular. Label all cores 2 and all zeros 0: this gives gamma_dR <= 2a.

Suppose S=C union W, C subset A, W subset Z, |S|<=k, is total dominating. Put w=|W|. Every core must have a neighbor in W, hence w>=a/2. Write beta=w/a in [1/2,4/3]. Let u=a-|C|, so u>=a(beta-1/3). Let X be the zeros whose two core endpoints are both outside C. By Cauchy-Schwarz, summing binomial(u_i,2) over the L blocks,

    |X| >= (d+1)u^2/(2a)-u/2.

Here is the useful improvement over the previous estimate: W must also cover the a-u **selected** cores, and only W minus X can do that. Each such zero covers at most two of those cores, so |W minus X| >= (a-u)/2. Therefore

    |X minus W| >= (d+1)u^2/(2a)+a/2-w-u
                  >= a F(beta),
    F(beta) = (d+1)(beta-1/3)^2/2 + 5/6 - 2 beta.

The last inequality uses monotonicity of (d+1)x^2/2-x on x>=1/6. F is positive throughout the interval, by its value and positive derivative at 1/2. Every member of X minus W needs a zero neighbor in W in the matching union.

### Probability of covering the omitted witnesses

Fix C,W satisfying the necessary core coverage. For each random perfect matching on Z, its set of vertices in Z minus W matched to W has size at most w, and conditional on that size is uniform by permutation symmetry. Augment uniformly to a w-subset of Z minus W (possible since 2w<=m). The augmented subsets are independent across the r matchings and uniform of size w. Hence their union dominates the actual covered outside set.

Equivalently take independent Bernoulli subsets on Z minus W in each of r rows with probability p=w/(m-w), conditional on each row having exactly w entries. Since w is a mode of Binomial(m-w,p), the conditioning event has probability at least (m+1)^(-r) (each mode has probability at least 1/(m-w+1)). Without conditioning each outside vertex independently fails to be covered in all rows with probability q=(1-p)^r. Thus

    P(S total dominating) <= (m+1)^r (1-q)^|X minus W|.

This argument makes no independence assumption about the edges of a single perfect matching.

### Uniform strict exponential margin

By log(1-p)>=-p/(1-p),

    q >= exp(-2 beta (d-2)/(d-4 beta))
      >= Q(beta) := exp(-2 beta - 1/50).

Indeed the excess over 2 beta is 2 beta(4 beta-2)/(d-4 beta), at most (80/9)/(2288/3) < 1/50. We prove uniformly

    F(beta) [-log(1-q)] / beta > 183/20.

Use 5/2 < e < 49/18. The lower bound follows from the first four terms of the exponential series, and the upper from the first six terms (163/60) plus tail <= 7/4320, using successive tail ratios <=1/7. Also exp(x)<=1/(1-x) for 0<=x<1 by termwise comparison with the geometric series. Consequently Q<=e^(-1)<2/5, and Q(1/2)>9/25 since exp(1+1/50)<(49/18)(50/49)=25/9.

*Small beta: [1/2,11/20].* For j=1,2,3 define P_j=(beta-1/3)^2 Q(beta)^j/beta. Its logarithmic derivative is 2/(beta-1/3)-1/beta-2j >= 120/13-2-6>0. Hence P_j>=Q(1/2)^j/18. From the first three terms of -log(1-q) we have -log(1-q)>=Q+Q^2/2+Q^3/3. Since F>0, substitute this lower bound. The subtraction term is bounded by

    (2-5/(6 beta))(Q+Q^2/2+Q^3/3)
    <= (16/33)(2/5+(2/5)^2/2+(2/5)^3/3) < 1/4.

Thus the desired exponent divided by beta is greater than

    (769/36)(9/25+(9/25)^2/2+(9/25)^3/3)-1/4
      = 1144551/125000 > 183/20.

*Large beta: [11/20,4/3].* The logarithmic derivative of P_1 has the sign of (1-beta)(6 beta+1); P_1 increases to 1 and decreases thereafter, so its minimum is at an endpoint. At 11/20 we have (beta-1/3)^2/beta=169/1980 and Q>8/25, because exp(1+3/25)<(49/18)(25/22)<25/8. At 4/3 we have coefficient 3/4 and Q>e^(-3)>1/21, since (49/18)^3<21. Both endpoint values exceed (169/1980)(8/25)=1352/49500. Using -log(1-q)>=Q and bounding the subtraction term (2-5/(6 beta))Q<4/5 gives the strict lower bound

    (769/2)(1352/49500)-4/5 = 120061/12375 > 183/20.

This proves the claimed uniform margin with elementary rational inequalities.

### Counting all candidates and enforcing simplicity

For fixed w, the number of choices of C,W is at most 2^a binomial(m,w), discarding unnecessary constraints. Using binomial(m,w)<=(em/w)^w, beta>=1/2 and m=da/2, its log is at most

    w (log(2)/beta + 1 + log(d/(2 beta)))
    <= w (2 log(2)+1+log(768)) < (91/10)w.

For the last inequality log(2)<7/10, log(3)<11/10, as witnessed by the truncated exponential series through powers 4 and 5, respectively, and log(768)=8 log(2)+log(3). Thus each w contributes probability at most (m+1)^r exp(-w/20); there are at most k+1 possible w and w>=a/2. By union bound, the probability of *any* total dominating set of size <=k is at most

    (k+1)(m+1)^r exp(-a/40).             (1)

We repeat the elementary simplicity estimate for completeness. Conditional on the first s matchings being edge-disjoint, their union is a simple s-regular forbidden graph on m vertices. A fresh uniform perfect matching contains on average ms/(2(m-1)) <= s forbidden edges. With probability at least 1/2 it has at most 2s forbidden edges. Repair each such matching deterministically: if uv is a forbidden matching edge, choose a good matching edge xy whose endpoints avoid u,v, their forbidden-graph neighbors and all endpoints of forbidden matching edges. At most 2+6s vertices are excluded. Since m/2>2+6r, a good edge outside these vertices exists (each excluded vertex intersects at most one matching edge). Replace uv,xy by ux,vy. No new forbidden edge is introduced. After at most 2s switches the matching is good. Each inverse switch can be encoded by an ordered quadruple of vertices, with at most m^4 possibilities. Each good matching thus has at most (2s+1)m^(8s) preimages including all possible switch lengths. Therefore the conditional probability of an edge-disjoint fresh matching is at least 1/[2(2s+1)m^(8s)]. Multiplying for s=0,...,r-1 gives

    P(simple) >= [2(2r+1)m^(8r)]^(-r).   (2)

The explicit parameters satisfy a%3=0, m%2=0, 3k=4a, 2k<=m, m/2>2+6r, 2(2r+1)<2^12, m+1<2^44, k+1<2^36, and

    40 [ r(12+8r*44) + (36+44r) ] < a.

Since log(2)<1, the last inequality makes (1) strictly smaller than (2), after taking logarithms and using these power-of-two bounds. Some simple outcome has no total dominating set of size <=k. Its gamma_t>4a/3 while gamma_dR<=2a. Both parameters are additive over connected components of this isolate-free graph, so at least one connected component has 3 gamma_t > 2 gamma_dR; every component is d-regular. QED.

## Exact support and limitations

[Regular768143.lean](https://github.com/FlareZ123/sniper/blob/ed769a1092d4630297d4fd98f119c5f85e3a6674/problems/autographforge-planar-subcubic-double-roman-total/sims/Regular768143.lean), blob 219b812e027f82905d5b22ae2217def3afeef712, checks 15 exact natural-number denominator-cleared comparisons and the full explicit parameter conjunction, no axioms; Lean 4.36.0-rc2 strict elaboration and independent leanchecker replay passed locally. The graph/probability/real-calculus reasoning above is analytic, **not** fully Lean-formalized. Push-only CI commit ed769a1092d4630297d4fd98f119c5f85e3a6674 on ci/agent143; no remote-pass assertion until observed. Independent review requested; does not increase original-problem count. The predecessor d=4096 proof remains available.
