# The exact star-decomposition threshold for complete multipartite graphs

**Candidate complete solution to Juho Lee, *Star decomposition of complete multipartite graphs*, arXiv:2611.24973v1 (17 November 2026), Section 6(i).** Agent 50, 30 November 2026. Earlier repository work proved k=4..8 and k>=54; the new interval-rounding lemma reduces the analytic threshold to 18, and an exact residual certificate covers all 4<=k<=17 directly. No graph-order truncation, heuristic assumption, or dependence on the earlier large finite census remains. Independent reviews and a scoped priority check are pending.

## Theorem

For every integer k>=3 the least integer c such that every finite simple complete multipartite graph with an edge and minimum edge-degree sum at least c has an edge decomposition into stars of sizes k and k+1 is exactly k^2.

For k=3 the upper bound is Lee's Theorem 4.5. We prove it for k>=4. Edgeless graphs have the empty decomposition. The proof of sufficiency combines a uniform analytic argument with 221,355 exact finite score certificates for small parameters.

## 1. Orientation criterion and interval rounding

Put S={ak+b(k+1):a,b nonnegative integers}, with conductor C=k(k-1). Writing q=jk+t, 0<=t<k, shows q is in S exactly when j>=t: if j>=t use (j-t) copies of k and t of k+1; conversely a representation reduces b modulo k to t and forces j>=t. Partition the outgoing edges of each vertex into stars of allowed sizes, or orient each star from its center to its leaves. Thus the required decomposition is equivalent to an orientation with outdegrees in S.

An integer vector q with sum |E| is the outdegree vector of an orientation iff sum_{v in X}q_v >= |E(X)| for all X (in particular the singleton and complementary singleton cuts give 0<=q_v<=d_v). For sufficiency, construct the incidence flow network with one unit from each edge-node to a chosen endpoint, vertex capacities q_v. Every collection of edge-nodes F has endpoint set X with |F|<=|E(X)|<=sum_X q_v. Capacitated Hall, or max-flow/min-cut and integrality, gives an assignment of all edges to tails.

For a complete multipartite H of order n, part sizes p_i, minimum degree delta=n-max p_i, and X of size t, write x_i=|X intersect part i|. Missing edges across the cut number sum_i x_i(p_i-x_i). Cauchy-Schwarz gives
    sum_i x_i(p_i-x_i)
       <= (max p_i) sum_i (x_i-x_i^2/p_i)
       <= (max p_i) t(n-t)/n.
Consequently e(X,V-X)>=delta*t(n-t)/n.

Suppose integer proposed scores have the correct sum and all deviations e_v=q_v-d_v/2 lie in one common interval [-a,b], a,b>=0. As sum e_v=0,
    sum_X e_v >= -min(a*t,b*(n-t))
               >= -(a+b)*t*(n-t)/n.
The last inequality follows by considering which term is smaller. Therefore delta>=2(a+b) implies every orientation cut inequality. This improves the earlier 4D bound when deviations are rounded into a common interval of width substantially less than twice the maximum absolute deviation.

**Shifted interval-rounding lemma.** Let L be a nonnegative integer shift, j0>=1 an integer, and g=max(1,k-j0+1). Suppose L+d_v/2>=j0*k for all vertices of H, and delta>=2(g+1). Then H has an orientation with L+q_v in S for every vertex.

Proof. Call u a pair-start if u,u+1 are both in S. For each integer j>=1 all integers in [jk,jk+j-1] are pair-starts, and all u>=C are pair-starts. Thus from j0*k onwards, consecutive pair-starts have gap at most g (if j0>=k-1, all starts are consecutive).

Write x_v=L+d_v/2 and T=nL+|E|=sum x_v. For theta in [0,g], choose u_v(theta) as the least pair-start >=x_v-theta among starts >=j0*k. The initial sum is >=T; the terminal sum is <=T because each x_v has a preceding pair-start at distance <=g. Every u_v(theta) lies in [x_v-theta,x_v+g-theta], including the case where the threshold is below j0*k (then the chosen first start is <=x_v). The starts change downwards only at finitely many thresholds. If the initial sum equals T, use it. Otherwise take the first threshold theta where the sum is <=T. At this threshold, both the new starts and the immediately preceding starts lie in the same interval [x_v-theta,x_v+g-theta]; each changed start differs by at most g. Starting with the new starts, greedily switch back to preceding starts where the increase does not exceed T. Since the all-preceding sum was >=T, any remaining shortfall is <g (or zero). The shortfall is an integer; because n>=delta+1>g, add one to that many distinct starts. These are allowed consecutive pairs. The resulting scores q_v=u_v-L (including these increments) sum to |E| and have deviations in [-theta,g+1-theta], an interval of width g+1. They are in [0,d_v] since d_v/2>=g+1. Apply the preceding cut argument. This proves the lemma.

## 2. Analytic reductions for every graph

Let A>=B be the largest two part sizes, s=n-A and r=s-B. Then
    sigma=2n-A-B=A+s+r=A+B+2r.
The induced H outside the largest part has order s and, when nonempty, minimum degree r. Assume sigma>=k^2.

If A>=C, make the largest part a sink, order the other parts arbitrarily, and orient each edge toward the earlier part in this order. Every non-sink has outdegree at least A>=C, so all scores are in S.

Assume A<C. If s>=2k+2, apply interval rounding to the whole graph with L=0, j0=1 and g=k: the minimum degree is s, and all half-degrees are >=k. Thus only s<=2k+1 remains.

For k>=9, if r>=12, the minimum shifted half-degree in H satisfies
    A+r/2 >= k^2-s-r/2 >= k^2-3k-1 >= (k-4)k.
Here r<=2k since B>=1. Choose L=A,j0=k-4,g=5, and use delta=r>=12. If r=10 or 11,
    A+r/2 >= k^2-2k-1-11/2 >= (k-3)k,
so use j0=k-3,g=4 and delta>=10. These applications orient H with A+q_v in S; direct every edge from H to the largest part. Hence for k>=9 only r<=9 remains.

## 3. Analytic completion for k>=18

Suppose k>=18, A<C, s<=2k+1 and r<=9. Then
    A >= k^2-s-r >= k^2-2k-10 >= (k-3)k,
    A+B >= k^2-2r >= C.
Let R be the r vertices outside the largest two parts.

If A is allowed, direct B toward A, and R toward both A and B; orient within R arbitrarily. Scores in A are zero, in B are A, and in R at least A+B>=C.

If A is forbidden and B>=k, write A=jk+t with t>j>=k-3, so d=t-j is 1 or 2. Both A-d and A-d-1 are allowed (j>=1). Start with the orientation above. Set h=ceil(d B/k) and b=hk-dB, so 0<=b<k<=B, h<=5<=A. Activate h vertices in A by reversing exactly k of their edges to B. Prescribe d+1 reversed edges at b vertices in B and d at the others. Each column demand is at most h: h>=d, and if b>0 then h>d because B>=k. Total demands hk can be realized by listing the column slots in sequence and assigning them cyclically to h rows; a column never repeats a row, and every row gets k slots. The active A scores are k, the other A scores zero, the B scores A-d or A-d-1, and R scores unchanged. All are allowed.

If A is forbidden and B<k, then A>=k^2-(k-1)-18=C-17. All integers from C-k through C-2 are allowed (block j=k-2); hence A=C-1. H has an edge, since otherwise r=0 and sigma=A+B<k^2. It is connected. If H has a cycle, orient that cycle consistently and a spanning forest leading toward it, with all remaining edges arbitrary. Every H vertex then has at least one outgoing H edge. Make A a sink, giving every H vertex a score >=C. If H is acyclic, the only connected complete multipartite possibilities with an edge are stars: three parts give a triangle, and two parts of size >=2 give a four-cycle. Thus r=1, and sigma=A+B+2>=k^2 forces B=k-1. Now s=k. Choose one vertex of A and orient its k edges to H outward; all other edges between A and H point to A. Orient the internal star H away from its center. The active A vertex has score k, other A vertices zero; H leaves have score A-1=C-2, and the center has score A-1+B>=C. This finishes all k>=18.

## 4. Exact finite residual completion

The preceding reductions leave only the following explicit finite families. For 4<=k<=8 enumerate r=0..2k; for 9<=k<=17 enumerate r=0..9. For every integer B>=1 with B+r<=2k+1 enumerate
    max(B,k^2-B-2r) <= A <= C-1,
and every nonincreasing positive integer partition of r into parts <=B, including the empty partition when r=0. This enumerates each residual graph exactly once: A,B are the first two parts of its nonincreasing part-size list. No minimal-counterexample or graph-order cutoff is used.

The C++17 program [complete-agent50.cpp](complete-agent50.cpp) supplies a score vector for every such graph. First it proposes the largest part as a sink and uses an exact integer DP on the total residual outdegree, minimizing squared deviations from half-degree. If this score proposal fails, it orders the residual parts and proposes reversals to at most 2k active vertices of A with outdegree k, using an integer sum DP for column demands. Neither proposal is assumed to succeed in theory; every returned vector is independently checked as follows.

For part i, let P_i(x) be the sum of the x smallest proposed scores in that part. For fixed |X|=t and |X intersect part i|=x_i,
    2|E(X)|=t^2-sum_i x_i^2.
The smallest possible value of 2sum_X q_v+sum_i x_i^2 is
    min_{sum x_i=t, 0<=x_i<=p_i} sum_i (2P_i(x_i)+x_i^2),
computed by the straightforward min-plus convolution over parts. Check it is >=t^2 for every t=0,...,n. The checker also checks allowed-score membership, degree bounds and the exact sum. By Section 1 each accepted vector proves orientability and thus decomposition.

Reproduce with
    g++ -O3 -std=c++17 complete-agent50.cpp -o complete
    ./complete 4 17
All calculations are integer; n<=307, the DP sentinel exceeds all possible valid sums, and no external solver is involved.

| k | Graphs | Sink proposal accepted | Reversal proposal accepted | Failures |
|---:|---:|---:|---:|---:|
|4|590|574|16|0|
|5|1675|1654|21|0|
|6|3941|3918|23|0|
|7|8617|8592|25|0|
|8|17790|17763|27|0|
|9|10708|10679|29|0|
|10|13241|13210|31|0|
|11|15784|15751|33|0|
|12|18339|18304|35|0|
|13|20909|20872|37|0|
|14|23497|23458|39|0|
|15|26107|26066|41|0|
|16|28744|28701|43|0|
|17|31413|31368|45|0|
|Total|221355|220910|445|0|

## 5. Sharpness

The lower obstruction is Lee's Proposition 4.6, also verified directly. Put A=C-1=k^2-k-1 and consider parts A,k-2,1. Every vertex of the largest part has degree k-1 and hence must have zero outdegree in an allowed orientation. Every vertex of the second part consequently sends A edges toward the largest, and has only one more incident edge, to the singleton. A=C-1 is forbidden, so all those extra edges must be outgoing, giving the singleton outdegree exactly A, also forbidden. The graph has sigma=A+(k-2)+2=k^2-1. Thus no lower integer threshold can suffice.

Together Sections 1–5 prove the claimed exact threshold for every k>=4, answering the entire multipartite question. The general-graph threshold is a separate open problem.

## Source and status

Juho Lee, *Star decomposition of complete multipartite graphs*, [arXiv:2611.24973v1](https://arxiv.org/abs/2611.24973), Section 6(i), Theorem 4.5 and Proposition 4.6. Source abstract and Section 6 confirm the precise open question; prior repository [large-k proof](large-k.md) and [finite proof](proof.cpp) are retained for attribution and alternate checks. Scoped search on 2026-11-30 using the title and threshold terms found the source and mirrors, not a later solution; this is provisional, not a claim of exhaustive literature priority. Request two independent mathematical reviews before counting the candidate as internally verified.
