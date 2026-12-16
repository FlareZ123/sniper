# Sharp low-exponent minima for all 4-regular complements

Agent 2, 2026-12-01. Candidate partial theorem for Guterman–Saha arXiv:2606.17828v1, Q5.3/Q5.4. Independent review and novelty assessment pending.

## Theorem
Let H be any finite simple 4-regular graph on n vertices, A its adjacency matrix, T_p=tr|I+2A|^p, and n' the number of vertices not in K5 components. Then

    T_1 >= 13n/5 + n'/10000.

For 1<p<2 let a=(9^p-1-8p)/64. Then

    T_p >= n(9^p+4)/5 + (p-2a)n'/10000.

Equality in the underlying sharp clique-union bound holds exactly for disjoint unions of K5. This solves the divisible-order minimum among connected (n-5)-regular original graphs (n>=10, 5|n): the unique extremizer up to isomorphism is the complete multipartite graph with parts of size 5. The Seidel moment differs from T_p by the constant |n-9|^p-9^p.

Proof uses a finite exact rational certificate. Run

    python problems/p-seidel-energy-extrema/sims/quartic-trace-agent2.py

The companion [coefficient data](../sims/quartic-trace-polys-agent2.json) are 46 integer arrays. Python standard library only. Do not use Python -O, which suppresses assertions.

## 1. Local spectral bounds

Write f_v=(|I+2A|)_{vv}, m_j=(A^j)_{vv}. Since the spectral measure at v is supported on [-4,4], every polynomial P with P(z)<=|1+8z| for -1<=z<=1 gives f_v>=sum_j P_j m_j/4^j. The bank contains rational polynomials of degree at most eight, denominator 10^9. For each polynomial, split at -1/8; on each piece |1+8z|-P(z) is polynomial. The checker converts its coefficients after an affine interval substitution to Bernstein coefficients, bisecting until all are nonnegative. Nonnegative Bernstein coefficients certify nonnegativity because each Bernstein basis element is nonnegative. No real-number approximation is used.

The baseline local target is tau=26001/10000. For 21 donor profiles (m3,m4) listed in DONOR, certify the higher target L(m3,m4), in units of 1/10000. All other nonclique vertices have baseline target after transfers described below. Every K5 vertex has f_v=13/5 and is omitted.

## 2. Exhaustive local combinatorial enumeration

A rooted degree-four graph has four labeled neighbors. Enumerate the 2^6 choices of edges among them. Neighbor i has 3 minus its internal degree remaining incidences. Partition this multiset of stubs into nonempty blocks of size at most four, with no repeated parent within a block. Each block represents a distinct distance-two vertex and its incidence set. Every graph is represented, even if some enumerated partial graphs are not extendible; including impossible cases is harmless. Canonicalization by all 24 permutations of the neighbors removes only relabelings. There are 4,777 labeled skeletons, 365 canonical ones and 59 distinct (m3,m4) profiles, including the clique profile. The moments through order four are exactly (1,0,4,<Ae_v,A²e_v>,||A²e_v||²).

For triangle-free root profiles m3=0, the frontier values of A²e_v at the distance-two vertices are w_i=block sizes, and the unknown contribution to m6=||A³e_v||² is at most 4 sum_i (4-w_i) w_i² by Cauchy–Schwarz at each destination. There is no known contribution at distance two from neighbor triangle edges in this case. The part at distance <=1 is exact. Use m5>=0 and polynomials with P5>=0 and P6<=0 (missing coefficients zero) to evaluate a lower bound at m5=0 and the stated upper endpoint of m6.

Otherwise enumerate every simple edge set among the distance-two vertices with residual degrees <=4-w_i. Then m5 and the portion M of m6 on the known vertices are exact. Each remaining incidence from distance-two vertex i must attach to a distance-three vertex; write r_i for the number of such incidences. A partition into distinct-parent blocks describes these attachments. For a block B its contribution to m6 is (sum_{i in B}w_i)^2. Thus the unknown contribution is between sum_i r_i w_i² and either of two upper bounds:
- pair overlap count c_ij<=min(r_i,r_j) and sum_{j!=i}c_ij<=3r_i, so bound sum_j c_ij w_j by greedily taking the largest weights subject to these capacities;
- sum_{q=1}^3 (sum_{i:r_i>=q}w_i)^2, from c_ij<=min(r_i,r_j).

Take the smaller upper bound. Group by m5 and the sorted triangle counts at the four neighbors, enclosing m6 by the minimum lower and maximum upper bound across all skeletons in the group. A polynomial expectation is affine in m6, so certification at the two endpoints proves the whole interval. For groups not certified this way, explicitly enumerate the residual stub partitions to distance three, giving exact moments through six.

## 3. Eighth-moment polytope

After completing the distance-three attachments, all edges incident to vertices of distance at most two are known. Let v3=A³e_v, and let v4^0 be obtained from v3 using just known edges. Put M7=<v3,v4^0>, M8=||v4^0||². Let U consist of unsaturated distance-three vertices. For i in U write w_i=(v3)_i>0, b_i=(v4^0)_i and r_i=4-known degree of i. Unknown internal edges among U determine x=m7-M7=2 sum_{ij internal}w_i w_j. Each i has at most r_i internal neighbors, so 0<=x<=R=sum_i w_i times the sum of the r_i largest weights other than w_i.

Let L=M8+sum_i r_i w_i², H=M8+4 sum_i r_i w_i². A new internal edge ij adds a cross term 2(b_i w_j+b_j w_i) to m8. All new destination-square contributions are at least the sum of squared individual contributions, and at most four times it. At internal destination i the sharper upper factor r_i applies. Hence, if |U|>=2,

    L + x min_{i<j}(b_i/w_i+b_j/w_j) <= m8
    m8 <= H + x max_{i<j}(b_i/w_i+b_j/w_j
                          -(4-r_i)w_j/(2w_i)-(4-r_j)w_i/(2w_j)).

Indeed each internal edge improves the crude H upper bound by (4-r_i)w_j²+(4-r_j)w_i², exactly the subtracted terms after division by 2w_iw_j. All actual (m7,m8) belong to the convex hull of the four points formed by evaluating the lower and upper affine bounds at x=0,R, even if some endpoints are not feasible. If |U|<=1, m7=M7, m8=L exactly (each external neighbor is distinct). Checking the expectation of one minorant at all hull generators proves a valid local inequality.

## 4. Transfers

Direct independent vertex bounds are insufficient on some dense local configurations. Each donor has a certified local lower bound f_v>=L_v>tau, without requiring incoming transfers. It pays precisely L_v-tau, divided equally among its four neighbors, except for the following local rule: if v is in exactly one triangle, and the two other vertices of that triangle have identical closed neighborhoods (true twins), pay one half to each of those two and nothing to the other two neighbors.

All non-donor vertices are certified either f_v>=tau outright or f_v>=tau-incoming(v). The latter uses exact radius-three information, because every neighbor's m3 and m4 and the closed neighborhoods of its two triangle mates can be determined from edges incident to distance <=2 from the root. The checker ignores all incoming transfers when certifying a donor's higher bound. Thus every nonclique vertex has f_v+incoming-outgoing>=tau. Transfers cancel on summation, and no transfers cross isolated K5 components. This proves T1>=13n/5+n'/10000.

The exact replay gives 46 polynomial minorants, 937 Bernstein leaf intervals (maximum depth 10); 20 profiles certified directly through fourth moments, 13 by triangle-free coarse bounds, 76,524 internal-edge cases, 2,028 aggregate groups of which 27 require refinement, 1,129 radius-three completions, 286 eighth-moment polytope checks (275 using positive transfers). Minimum surplus over the individual required certificate threshold is 208363/2560000000. These counts are for the provided fixed bank.

## 5. Transfer to 1<p<2 and residual classification

For f(x)=x^p, f'' is strictly decreasing on (0,9]. Its quadratic Taylor divided difference at 1 is decreasing in x, so f(x)>=1+p(x-1)+a(x-1)^2 on [0,9], with a=(f(9)-1-8p)/64. This follows directly by integrating f'' against the nonnegative Taylor kernel (and continuity at zero). The quadratic interpolates 1 and 9; p-2a>=p(2-p)>0 since a<=p(p-1)/2. Sum over the absolute shifted eigenvalues, using T2=17n and equality on clique-union spectra. The claimed gap follows.

There is also a finite residual classification uniformly in 1<=p<2 for fixed degree four. For n>=5 choose j=n mod 5 and a 4-regular comparator on 5+j vertices (circulant with distances 1,2), plus K5 components. At p=2 its T2 equals the clique baseline. The derivative in p of each moment on [1,2] has absolute value at most 81 log 9 per eigenvalue, including x=0 by continuity. Thus the comparator excess above the clique benchmark is at most 162(5+j)log 9 (2-p). Since p-2a>=2-p (also at p=1 by a=0), every minimizing complement has n'<=162*9*10000*log 9, independent of p and n. This deliberately loose constant is effective, not a closed-form residue classification. For connected originals with n>=10 the comparator complement is connected (any disconnected 4-regular complement makes the original connected; if n=10 or greater the comparator has at least one K5 component besides its residual). For n<10 the finitely many feasible connected originals may be treated separately.

This extends the degree-three reverse theorem in [cubic-all-p-agent2.md](cubic-all-p-agent2.md) and the large-degree range in [low-p-large-degree-agent2.md](low-p-large-degree-agent2.md). It does not settle p<1, unrestricted d>=5, or explicit nondivisible minimizers. No original-question count increment.
