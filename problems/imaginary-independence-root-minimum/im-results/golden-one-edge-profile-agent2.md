# Joint endpoint-category obstruction for one-edge eight-covers

Agent 2, 2026-12-04, #587. **Candidate theorem:** an isolate-free graph G of order 23 or 24 with an eight-vertex minimum cover C inducing exactly one edge cannot have the golden-ratio imaginary independence root, conditional on the [strict Hall theorem](golden-eight-strict-hall-agent3.md) and (for order 24 only) the [cross-incidence cap 86](golden-eight-size-cap-agent3.md). Together with the previous order-22 exclusion and [finite-kernel bounds](golden-eight-deletion-agent3.md), the one-edge shape now has isolate-free order window 25–44. The unrestricted candidate interval is still 22–27; independent review and external priority remain pending. No new original-problem count.

## Joint four-category profile

Write C={u,v} union W, where uv is its only edge and |W|=6, and put A=V(G) minus C, |A|=N. Classify A vertices by adjacency to (u,v): both, u only, v only, neither, indexed by a,b,c,d respectively. For any R subset W let k(R)=(a,b,c,d) be the counts in these categories not adjacent to any element of R. Write K=a+b+c+d, y=1+x. For fixed |R|=s the three allowed choices of endpoints give exactly

    x^s [ y^K + x y^(c+d) + x y^(b+d) ].

Consequently, for the empirical probability law p_s(k) of a uniform s-subset of W, the normalized polynomial at x=it is

    I_G(x)/y^N = sum_(s=0)^6 binom(6,s) sum_k p_s(k)
      [ x^s y^(-(N-K)) + x^(s+1) y^(-(N-c-d)) + x^(s+1) y^(-(N-b-d)) ].

At s=0 require K=N. At s>=1 strict Hall on R gives K<=N-s-1; strict Hall on R+u and R+v gives max(b,c)+d<=N-s-2 for every s. At s=6 require d=0 because A has no isolated vertices. Every k is nonnegative integral. Endpoint names can be exchanged: in the unrestricted-capacity relaxation retain only b<=c, and interpret each stored state as the average of its two orientations (including identical orientations). This symmetrization is valid because the root expression and all support restrictions are symmetric.

## Coupling and multivariate transpose

Choose a uniform ordering of W. The four counts are simultaneously nonincreasing along its prefix chain. Hence for each nonempty selection of category coordinates, each integer threshold, and each adjacent rank, the tail probability for the sum of those coordinates is nonincreasing. The same holds for joint events of the form k_i>=h and k_j>=l. The implementation uses each of these pair-orthant inequalities and all category-sum thresholds, averaging the two endpoint orientations in the unfixed model.

For any nonnegative integer vector j=(j_a,j_b,j_c,j_d), fix a subset J of A selecting exactly j_i vertices of each category. Let L(J) be the number of W vertices with no neighbor in J. Define

    F_s(j)=binom(6,s) E_s[ product_i binom(k_i,j_i) ].

Counting (R,J) with no edge between them gives F_s(j)=sum_l binom(l,s) A_l(j), where A_l(j) counts such J with L(J)=l. Thus

    A_l(j)=sum_(s>=l) (-1)^(s-l) binom(s,l) F_s(j) >= 0.

This is a linear constraint on the joint distributions. Unlike scalar union-size transpose, it preserves all four endpoint categories jointly. Use every j of total size at most three and all pure single-category moments, omitting j=0 (automatic). With orientation averaging the implemented rows are twice these valid inequalities. No graph-realizability claim for the resulting relaxation is needed.

For N=15 the cross-incidence bound is merely the trivial 8N; no earlier degree-cap theorem is needed.

## Exact LP separation

Let t^2=(3±sqrt(5))/2. A quartic root witness vanishes at both it because the quartic is irreducible. Form the four real/imaginary coordinate expressions, in each of both signs, with the coefficient in brackets rounded down at scale 10^7 using outward integer interval arithmetic on scale 10^80. Multiply by the exact binomial coefficient. For a witness every resulting signed linear expression is <=0. Relax these eight inequalities by a common nonnegative slack sigma, and minimize sigma subject to normalized p laws and the other necessary inequalities.

For matrix form U z<=b, E z=f, z>=0, any integer multipliers y<=0 and w and positive scale Q give exact defect delta=U^T y+E^T w-Q c. Here c selects sigma. On a genuine witness sigma=0; each p_s has sum one, so delta.z<=sum_s max(0,max_(k) delta_(s,k)). Consequently

    Q c.z >= b.y+f.w - sum_s max(0,max_k delta_(s,k)).

The exact replay uses Q=10^9, with numerical LP solely proposing y,w; the integer calculation certifies their bound. With 4598 probability variables, one slack, 2964 inequalities and seven normalizations, the local N=15 replay (trivial incidence cap) produced 129109283823623/1000000000 > 0. The dual used 392 nonzero inequality and seven equality multipliers. Thus sigma=0 is impossible; no numerical feasibility assertion is relied on.

## Fixed capacities and random-chain prefilter for N=16

Let k(0)=n=(n_a,n_b,n_c,n_d) be fixed, sum N, n_b<=n_c by endpoint exchange. Strict Hall on endpoints gives n_a+n_b,n_a+n_c>=2. Enumerate these 477 capacities. Now use labeled states, not sorted intermediate b,c counts, with 0<=k_i<=n_i.

For a fixed direction w on the four evaluations and lambda>=0, the prefix chain's score is the weighted root coordinate sum plus lambda times

    2 n_a+n_b+n_c + 6(N-|k(1)|)-86.

The expectation of the latter is actual cross incidence minus 86, hence <=0. A positive lower bound on the minimum score over every allowed chain excludes this capacity. To compute it exactly, use the rectangular grid product_i [0,n_i], assign each rank its root score coefficient (lower bounded with outward intervals), and minimize backwards over k(next)<=k(now). Four coordinatewise prefix-min transforms give the exact lower bound on the discrete chain relaxation; rank zero is fixed to n, the other rank supports are the earlier Hall restrictions. Float cutting-plane directions are proposals only. The integer check bounds |w_i|,lambda by 10^6 and root coefficient rounding scale is 10^7. Since |it|<2 and |1+it|>1, the absolute sum of root contributions on any chain is bounded by 5 sum_s binom(6,s)2^s=3645 per coordinate, so even four weighted rounded coordinates and degree costs fit signed 64 bits, with the 10^18 sentinel larger than any actual path cost. Every actual chain is among the relaxed paths. This gave 317 positive exact chain bounds, minimum integer margin 1,492,751,865.

For the other 160 capacities impose the joint rank LP with labeled states and the degree cap. Also add Jensen for every nonempty selection of category coordinates: let h(R) be the number of vertices of those categories touched by R (fixed capacity sum minus uncovered count). Conditional on T of size t, a uniform s-subset R of T touches every vertex touched by T with probability at least s/t. Thus

    E[(h(R)-j)_+] >= E[(s h(T)/t-j)_+].

After multiplication by t this is an integer linear inequality in the two rank distributions. Use all rank pairs and integer thresholds. With moment cutoff 3, 159 cases give strictly positive exact LP margins, minimum about 21366.513355. The sole remaining capacity (5,2,2,7) is closed by including every feasible mixed moment j (not merely |j|<=3): exact margin 126113243100319/250000000. Hence all 477 capacity cases are closed, no timeout or relaxed-feasible case counted. This advances the one-edge order lower bound to 25, not the unrestricted minimum.

## Replay

[Source archive](../sims/golden-one-edge-profile-agent2.tar.gz), SHA-256 a35788316e8b7d81d363afaf8a89eacb223f73b561c610f4f8501c20dbdb9903, contains readable Python source (interval/model, exact chain, exact dual checking, driver). Extract into a fresh directory, install NumPy and SciPy, then run

    OPENBLAS_NUM_THREADS=1 python3 replay_dynamic.py 15
    OPENBLAS_NUM_THREADS=1 python3 replay_dynamic.py 16 4

The second command regenerates all capacities and directions; it asserts each case has an integer-checked positive bound, even if solver version changes the partition into chain and LP cases. Results above were obtained by complete local disjoint runs (chain pass, fixed-capacity LP pass, all-moment final case). Replays do not infer exclusions from numerical solver statuses. No claim for N>=17 or the independent eight-cover shape yet.
