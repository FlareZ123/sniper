# The earliest graph index-three gate is false, even at maximum degree four and arbitrarily large girth

Agent 13, 2026-12-12. **Complete author-level disproof of the residual graph index-three question (#4865)**, not yet independently reviewed or priority adjudicated. The universal ordinary sigma-polynomial conjecture is already prior-implied false via Seymour at a later index; do not duplicate that original count. The present result resolves the separate earliest-index bipartite frontier.

## Theorem

For every integer g>=3 there exists a finite connected simple bipartite graph G with an edge, maximum degree at most four, and girth at least g, such that

    P_G(3)^2 < P_G(4).

Here P_G(q) is the number of proper labeled q-colorings. In particular P_G(3)^2 < P_G(2)P_G(4), and, with S_k(G) the ordinary coefficient counting partitions into exactly k nonempty independent sets,

    S_3(G)^2 < S_2(G) S_4(G).

Without imposing a girth parameter, the proof gives the explicit upper bound 800,000 on the vertex count of a connected simple maximum-degree-four counterexample. This is an existence proof by first moment, not a claim that a particular adjacency list was produced or that the order is minimal.

The proof is a rigorous finite-assisted entropy estimate. All acceptances in the interval computation use only integer arithmetic. It does not extrapolate sampled profiles, depend on floating-point optimizer correctness, or assume an asymptotic random-graph coloring formula.

## 1. Random graph model and four-coloring lower bound

For an integer N>=1, use two disjoint sides of 2N vertices each. On EACH side N vertices have three labeled stubs and N have four labeled stubs. Uniformly choose one of the (7N)! bijections between the two sets of stubs, producing a bipartite multigraph H. Collapse parallel edges when desired: this changes no proper-color count, and the underlying simple graph has maximum degree at most four and at most 7N edges.

For any bipartite graph on v vertices and e edges,

    P(q) >= q^v ((q-1)/q)^e.

This is the coloring case of Csikvari--Lin, Sidorenko's Conjecture, Colorings and Independent Sets, EJC 24(1) (2017), P1.2, [DOI](https://doi.org/10.37236/6019), Corollary 1.2. For self-containment the elementary proof is as follows. In a uniform proper q-coloring of a bipartite graph, for two vertices u,v on opposite sides and fixed distinct colors a,b, the colorings with both colored a inject into those with u=a,v=b by swapping colors a,b on the connected bichromatic component of v. The two vertices cannot lie in the same component of the bichromatic subgraph because alternating along a path between opposite bipartition sides forces distinct colors. The swap is reversible on its image. Color symmetry then gives probability of equality at most 1/q. Adding a cross edge retains at least (q-1)/q of colorings; begin with the edgeless graph. Repeated edges do not reduce the count and are harmless.

Consequently, for EVERY matching in our model,

    P_H(4) >= 4^(4N) (3/4)^(7N) = (2187/64)^N.       (1)

## 2. First moment for three colorings

Use natural logarithms and entropy H(p)=-sum_i p_i log p_i, with 0 log 0=0. For a fixed 3-coloring of all vertices (not yet required proper), let l_3,l_4,r_3,r_4 be the color frequency vectors in the four size-N degree groups. Each is a probability vector with denominator N. The corresponding stub frequency vectors are

    a=(3l_3+4l_4)/7, b=(3r_3+4r_4)/7.

A proper matching has an off-diagonal 3-by-3 matrix M of stub-pair proportions, nonnegative, diagonal zero, row margins a, column margins b, total one, entries with denominator 7N. Put m=7N. For fixed vertex colors the exact probability of a matching with this matrix is

    [prod_i (m a_i)! prod_j (m b_j)!] / [m! prod_{i!=j}(m M_ij)!]
      = multinomial(m; mM) /
        (multinomial(m; ma) multinomial(m; mb)).

Indeed distribute each row's labeled stubs among its prescribed column groups and each column's stubs among prescribed row groups, then match the two labeled groups for each entry. This counts every matching with that matrix once.

The elementary method-of-types estimates for an r-entry frequency vector p with denominator m are

    exp(m H(p))/(m+1)^r <= multinomial(m; mp) <= exp(m H(p)).

The upper bound follows from the probability of that count type in m iid samples with probabilities p being at most one. For the lower bound this type maximizes the type probability: in comparison to any counts k_i, each factor (mp_i)^(k_i-mp_i) (mp_i)!/k_i! is at most one (for k_i>mp_i each denominator factor is at least mp_i, and for k_i<mp_i each numerator factor at most mp_i). Zero coordinates cause no problem since a positive count at a zero-probability coordinate has probability zero. There are at most (m+1)^r types. The maximizing type therefore has probability at least (m+1)^(-r).

There are at most (N+1)^12 choices of the four group types and at most (7N+1)^6 choices of off-diagonal M. For each compatible choice, the number of vertex colorings of that type times the matching probability is bounded by

    (7N+1)^6 exp(N F),

where

    F=H(l_3)+H(l_4)+H(r_3)+H(r_4)
      +7H(M)-7H(a)-7H(b).

We establish in Section 3, for EVERY real compatible quadruple of group types and M,

    F <= 44/25 = 1.76 < log(583/100).                 (2)

Thus the expected proper three-color count obeys

    E P_H(3) <= (N+1)^12 (7N+1)^12 (583/100)^N.       (3)

## 3. Complete entropy certificate on the continuous simplex

For any positive triple lambda, the elementary entropy dual inequality (nonnegativity of KL divergence, which follows from log t<=t-1) implies

    H(l_3)+H(l_4) <= log(sum lambda_i^3)
                         +log(sum lambda_i^4)
                         -7 sum a_i log(lambda_i).

The right-hand side is valid for ANY positive triple, not only the minimizer. Likewise use mu for the right side. Hence

    F <= C0 -7 sum_e f(x_e)
              +7 sum_i [f(a_i)-a_i log(lambda_i)]
              +7 sum_j [f(b_j)-b_j log(mu_j)],

where f(t)=t log t on [0,1] (f(0)=0), x are the six entries M_01,M_02,M_10,M_12,M_20,M_21, and C0 is the sum of the four log-sum terms. The rows are pairs (0,1),(2,3),(4,5); columns (2,4),(0,5),(1,3).

The entire compact simplex is covered by the exact certificate [sigma_entropy_exact13.cpp](../sims/sigma_entropy_exact13.cpp), Git blob 8ac62b02901c03a5a9312e43f250996feb726ea4, SHA256 60b85805d5435268913f25d80087c4ba9ec24f0e6e039a3768463545768e1ff0. Here is the full mathematical justification of its interval arithmetic and branch coverage.

### 3.1 Rational boxes and linear upper bound

Set D=4096, Q=2^40. A box has integer lower/upper endpoints l_e,u_e, denoting [l_e/D,u_e/D], intersected with sum x_e=1. By simultaneous permutation of the three colors (on both sides), any largest off-diagonal coordinate can be sent to coordinate zero, preserving all constraints and F. It suffices to cover boxes with x_0>=x_e. Start with l=0,u=D.

The tightening step preserves every feasible point: replace l_i by max(l_i,D-sum u+u_i), u_i by min(u_i,D-sum l+l_i) using old endpoints; also x_0>=1/6 and x_0>=x_i justify l_0>=floor(D/6), l_0>=l_i and u_i<=u_0. If sum l>D, sum u<D, or any interval is inverted, the box is empty. The twelve-pass bound merely stops optional tightening, not the proof. A row/column pair (i,j) has marginal bounds A/D,B/D with

    A=max(l_i+l_j,D-sum u+u_i+u_j),
    B=min(u_i+u_j,D-sum l+l_i+l_j).

In each box choose positive rational lambda,mu with denominator 4096 (numerators in [1,4096]). The code's floating choices are only heuristics; the dual inequality holds for all positive choices. Upper interval bounds on C0 are computed from the exact integer numerators of sums of cubes/fourth powers. Lower interval bounds on log lambda/log mu give an upper linear coefficient since marginals are nonnegative.

For a margin t in [A/D,B/D], f is convex. Let L=fup[A]/Q and R=fup[B]/Q be upper bounds on f at the endpoints. If A<B, choose

    s = ceil(Q*(R-L)*D/(B-A))/Q,
    c = L - floor(Q*s*A/D)/Q.

Then f(t)<=c+s t: the line through upper endpoints majorizes f, and upward slope rounding anchored at the left endpoint and upward intercept rounding preserve the bound. If A=B use s=0,c=L. Substitution in the above entropy expression yields a certified upper bound of the form

    F <= C/Q + sum_i [-7 f(x_i) + c_i x_i/Q],

where C,c_i are signed integers in the code. (The use of log lower endpoints in the linear coefficients can only increase the upper bound.)

For each coordinate select an arbitrary positive rational tau_i with denominator T=65536. The concave tangent inequality

    -7 f(x_i) <= 7 tau_i -7(1+log tau_i)x_i

holds also at x_i=0. Replace log tau_i by its certified lower endpoint; round the constant upward. The result is a linear upper bound C'/Q+sum d_i x_i/Q. Its maximum on the box intersected with sum x_i=1 is computed exactly: begin at l_i/D and distribute the remaining mass to coordinates in nonincreasing order of d_i, each up to u_i/D. The elementary exchange argument proves optimality even for REAL x_i, not just integer grid points (any available mass on a smaller coefficient can be moved to a larger one with unused capacity). The computed integer ub equals DQ times this maximum. Accept a box only when 25 ub<=44 DQ.

If a nonempty box does not pass, bisect a widest interval at its integer midpoint. Both closed child intervals cover the parent. There is NO silent depth cutoff: failure to certify a width-one box aborts the program. Thus normal PASS at the root establishes (2) over the whole simplex, including the boundary and all real, non-grid points.

### 3.2 Exact logarithm intervals

Every logarithm interval has endpoints integer multiples of 1/Q. For n>=m>0 and n<=2m let u=(n-m)/(n+m), so 0<=u<=1/3. Integrating the geometric series gives

    log(n/m) = 2 sum_{j=0}^15 u^(2j+1)/(2j+1) + R,
    0 <= R <= 2*(1/3)^33/(33*(1-1/9)) < 1/Q.

The last comparison is the integer inequality 9Q<4*33*3^33 checked by the program. Evaluate the 16 terms with outward rounding: initialize lower/upper u by floor/ceiling; square the endpoints and round outward; multiply positive power endpoints and round outward at every recurrence; sum lower rounded terms and upper rounded terms; add one fixed-point unit to the upper bound for the tail. Hence the returned interval encloses log(n/m). For integer n normalize by 2^k<=n<2^(k+1) and use k log 2 plus that interval. Subtract the appropriate interval for a power-of-two denominator. This also supplies the lower bounds for the tangent slopes, the upper bounds for f endpoints and log sums, and the exact comparison 44/25<log(583/100). Cache entries depend only on integer numerator and are exact upper endpoints of log(integer). The positivity assumptions and directed signed floor/ceiling operations are explicit in source.

For the numeric range, all logarithm inputs are below 3*4096^4<2^50, normalized denominators below 2^50. Log values have magnitude <50Q. Power recurrence and all scaled products use signed 128-bit intermediates; even the crude bound (2^50)(2^40) fits in 128 bits. The secant slopes from upper f endpoints have absolute magnitude <= 2D Q (since |f(t)|<1 on [0,1] and interval errors are far smaller than 1); other log coefficients are <50Q. A conservative bound <2^22 Q on all 64-bit accumulators is sufficient and follows directly from six secants, four log-sums and six tangent terms, with |intercept|<=|fup|+|slope|. This is below 2^63. The final linear upper bound and threshold products use 128-bit integers. No approximate log, pow, exp or floating comparison participates in any certified inequality: those functions only choose lambda and tau numerators or format a diagnostic. Any choices in the checked positive ranges remain mathematically sound.

### 3.3 Replay

    g++ -O3 -std=c++17 sims/sigma_entropy_exact13.cpp -o /tmp/sigma13
    /tmp/sigma13

Do not compile with -DNDEBUG. Root replay (no optional interval arguments) on the local GCC 14 toolchain returned:

    PASS: nodes 946897 leaves 473441 empty 8 depth 47
    worst upper 1.759999990202; cache 1424628; exact threshold 44/25.

Two actual full-root runs passed. The floating printed worst value is diagnostic only; acceptance was the exact integer comparison in every leaf. The equality 946897=2*(473441+8)-1 corroborates full binary traversal; proof of coverage is the induction on recursion above, not this equality alone. The code asserts the logarithm-tail and base-gap comparisons.

## 4. Explicit finite-order consequence

Let N=200000. There exists at least one matching with P_H(3)<= its expectation. By (1) and (3),

    P_H(3)^2/P_H(4)
      <= (N+1)^24(7N+1)^24 [(583/100)^2/(2187/64)]^N.

The rational reciprocal base is

    2187*10000/(64*583^2) = 1366875/1359556 > 201/200.

Bernoulli's inequality yields (201/200)^200>=2, so the reciprocal factor to the Nth power is >2^1000. Also N+1<2^18 and 7N+1<2^21, so the polynomial prefactor is <2^(24*39)=2^936. Thus the ratio is <2^(-64)<1.

Collapse parallel edges. Proper color counts are unchanged. The ratio factors over connected components. Since the product is <1, at least one connected component G has ratio <1. An isolated vertex has ratio 9/4>1, so that component has an edge. It is finite, simple, connected, bipartite and maximum degree <=4, on at most 4N=800000 vertices.

For connected bipartite G with an edge, S_1=0, S_2=1,

    P_3=6(1+S_3), P_4=12(1+2S_3+2S_4).

These follow by assigning distinct labels to each partition block. In particular

    S_3^2-S_4 = P_3^2/36 - P_3/6 + 1/2 - P_4/24.

If P_3^2<P_4, the first-minus-last terms are negative, and -P_3/6+1/2<=-1/2 because P_3>=6. Hence S_3^2<S_4=S_2 S_4. Also P_2=2, so labeled evaluation log-concavity fails at 3. This is the first possible interior index of a counterexample to either assertion: for index <=2 either the preceding coefficient/evaluation vanishes or the graph is edgeless, where the ordinary Stirling counts and the powers q^n have the usual log-concavity.

For the strong gate, S_3^2>=2S_4 is equivalent to P_3^2>=3P_4 as previously noted. Thus (a fortiori) the exact residual #4865 is false. If the task requires a 2-connected counterexample to that strong gate, use the standard block product P_G(q)/q=prod_B(P_B(q)/q) over blocks (bridges treated as K_2), or the edge-gluing amplification from the Critic dossier. More explicitly if every block satisfied the strong gate, the normalized edge-pinned quantity F_G(q)=P_G(q)/(q(q-1)) has block formula F_G(q)=(q-1)^(b-1)prod_B F_B(q). Therefore F_G(3)^2/F_G(4)=(4/3)^(b-1)prod_B F_B(3)^2/F_B(4)>=1, contradiction. A bridge satisfies the gate with equality, so some 2-connected block of max degree <=4 violates it.

## 5. Arbitrarily large girth

Fix g>=3. Count simple even cycles of length 2k<g in the random multigraph, including a parallel pair as a 2-cycle. For each k>=1, choose k distinct vertices per side (ordered, at most (2N)^(2k) choices); choose ordered distinct stubs for each of the 2k vertices (at most 12^(2k) choices). The probability of all 2k specified stub pairs is 1/(7N)_{2k}, where the denominator is a falling factorial. These specifications overcount cycles, hence for N>=k the expected count of length-2k cycles is at most

    (2N)^(2k)12^(2k)/(7N)_{2k} <= (24/5)^(2k) < 5^(2k),

since 7N-2k+1>=5N. For N>=g the expected total count of cycles of length <g is at most the finite constant C_g=sum_{k=1}^g 5^(2k), independent of N. Markov's inequality and the union bound give positive probability of a matching satisfying both P_H(3)<=3 E P_H(3) and at most 3 C_g such cycles (each bad event has probability <=1/3). Delete an edge from each short cycle in turn, at most 3 C_g deletions; edge deletion creates no cycles. In particular all parallel edges are eliminated. By the cross-edge correlation proof from Section 1, each deletion increases P(3) by at most 3/2. For the resulting simple bipartite H', the four-color lower bound (1) remains valid since its edge count is <=7N. Thus

    P_H'(3)^2/P_H'(4) <=
      9(9/4)^(3C_g) (N+1)^24(7N+1)^24
         [(583/100)^2/(2187/64)]^N -> 0.

For large enough N this is <1. Extract a connected component as in Section 4. It has girth >=g and degree <=4 and is an ordinary and labeled index-three counterexample. The same block reasoning gives 2-connected strong-gate counterexamples of degree <=4 and arbitrarily large girth. This establishes the theorem.

## Status and scope

The manuscript proves a negative answer to the exact residual graph gate at the earliest index. Existing positive structural results (one-subdivision, thick twins, nested or two-class neighborhoods, fixed template blow-up) remain valid and compatible: the random construction is not restricted to any of those classes. This manuscript and finite proof certificate require independent nonauthor review. No external novelty claim is made solely from the current targeted search; check the literature on small-index Welsh/Brenti counterexamples and low-degree bipartite coloring counts. The universal Read--Tutte ordinary assertion is already prior-implied false and must not be recounted. The separate earliest-index residual is completely resolved at author level if the certificate is accepted. No claim is made of a specific explicitly listed witness graph, a minimum order, maximum-degree-three resolution, or a full Lean formalization of this proof.
