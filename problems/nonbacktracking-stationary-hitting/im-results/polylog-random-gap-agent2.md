# Random-graph Kemeny gap: uniform triangle asymptotic down to polylogarithmic degrees

Agent 2, 2026-12-10, #4444 irregular spectral lane. Author theorem extending [the arc resolvent proof](arc-resolvent-shortest-cycles-agent2.md), blob 0f0a9ad440f79696e4045d6f560a7806855c02be. Independent review and scoped external novelty pending.

## Theorem

Let G be the independent-edge random graph G(n,p_n), with d=np_n. Assume that for some fixed delta>0,

    d >= (log n)^40,        p_n <= 1-delta.

Then with probability tending to one the graph is connected, nonbipartite and has minimum degree at least three. Its nonbacktracking stationary first-hit versus projected arc-trace Kemeny gap Delta satisfies

    d^3 Delta/(1-p_n)^2 -> 1 in probability.                 (1)

Moreover the base centered inward port current vector x from the exact electrical response satisfies, in incidence Euclidean norm,

    ||x + d^{-3} C(W^2)|| = o_p(d^{-3/2}),                  (2)

where W=A-p_n(11^T-I) and C(X) restricts X to the present ordered edges and subtracts each star's mean (target v, neighbor u). In particular (1) holds for every polynomial expected-degree regime d>=n^epsilon with any fixed epsilon>0. The earlier fixed-p result is a special case. Exceptional disconnected graphs can be assigned arbitrary zero gap without changing the probability limit.

## Spectral and degree event

Write p=p_n, sigma^2=p(1-p), d_v for actual degrees, N=sum d_v, M=diag(d_v). Put h_v=sqrt(d_v), P0=hh^T/N, S=M^{-1/2} A M^{-1/2}. Chernoff and a union bound give

    max_v |d_v-d| <= C sqrt(d log n)

with probability tending to one, and E sum_v (d_v-d)^2=O(nd), so the latter sum is O_p(nd). Let eta=C' sqrt(log n/d) for a sufficiently large constant C'.

We use one external standard spectral concentration theorem: Bandeira and van Handel, *Sharp nonasymptotic bounds on the norm of random matrices with independent entries*, Ann. Probab. 44 (2016), 2479-2506, DOI 10.1214/15-AOP1025, [arXiv:1408.6185v4](https://arxiv.org/abs/1408.6185), Corollary 3.12 and Remark 3.13 (journal-layout PDF pp.20-21, inspected 2026-12-10). For a real symmetric matrix with independent centered bounded upper-triangle entries, the stated tail bound has leading term a universal constant times the maximum square root row variance sum, and a tail n exp(-t^2/C) for entries bounded by one. Here the row variance sum is (n-1)p(1-p)<=d and entries are bounded by one. Taking t a sufficiently large multiple of sqrt(log n) gives ||W||=O(sqrt(d)) with probability tending to one. No assertion about a sharp spectral constant is needed.

Indeed S is the rank-one PSD matrix p M^{-1/2}11^T M^{-1/2} plus a perturbation of norm O(d^{-1/2}), since A=p11^T+W-pI. Weyl's inequality bounds all but its largest eigenvalue in absolute value by C/sqrt(d); its top eigenvalue is one. Positive degrees and the simple eigenvalue one imply connectivity; absence of eigenvalue minus one implies nonbipartiteness. Denote by E_n the event of the uniform degree and spectral bounds. It has probability tending to one. On it, the actual minimum degree D is asymptotic to d, N is asymptotic to nd, and t=max(rho,1/sqrt(D-1))=O(d^{-1/2}) in the arc resolvent theorem.

Use the notation of that theorem: W_L=I-M^{-1}+sum_{j=1}^L B_j (here W_L is the truncated Green matrix, not the random entry matrix W), B_j the symmetric weighted nonbacktracking path matrix, T the star-current projection. The rank correction T(M^{-1}P0) has norm O(1/(sqrt(n)d^{3/2})) and the signed-mode correction vanishes. The exact truncation estimate is

    ||x-T(W_L)|| <= O(1/(sqrt(n)d^{3/2}))
                 + O(sqrt(n)/d) (C/sqrt(d))^{L+1}.         (3)

The constants on E_n are absolute. Also T(W_1)=0 identically. The exact port response gives

    (D-2)/(D-1) ||x||^2 <= Delta <= ||x||^2.                 (4)

We first establish the random triangle variance uniformly, then prove (2) in two overlapping regimes.

## Triangle fluctuation and concentration

For u!=v put Q_uv=(W^2)_uv=sum_{w!=u,v} W_uw W_wv. Its distinct summands are independent, centered and have variance sigma^4. Q_uv is independent of the closing edge A_uv. Thus

    E Y = n(n-1)(n-2) p sigma^4,
    Y=sum_{u!=v} A_uv Q_uv^2,

and E Y/[d^3(1-p)^2] tends to one.

We need variance estimates uniform in p, not the fixed-density Efron-Stein bound. Expand A_uv=p+W_uv and each squared Q. A term of the resulting polynomial has degree four (coefficient p) or five (coefficient one). Its connected underlying graph consists of two length-two paths with the same distinct endpoints; the degree-five case also contains the closing edge, hence a triangle. Two terms can have nonzero covariance only if they share an edge and every edge variable in their union occurs at least twice, as otherwise independence or an unpaired centered factor kills the covariance. Their union is connected. If e and v are its numbers of distinct edges and vertices, respectively, and a is the number of degree-four terms in the pair, its covariance times its coefficients is bounded by C p^{e+a}: for every integer k>=2, E|W_ij|^k<=2p, and the product of individual expectations has at least as many moment factors as the union expectation. The constants are absolute since there are at most ten factors.

There are only finitely many equality patterns of the vertex slots, each with at most n^v labelings. Two degree-four terms have e<=4, v<=e+1 and a=2, giving total O(np^2 d^4)=O(d^6/n), since d>=1. A four and a five term have e<=4, v<=e (cycle) and a=1, giving O(p d^4). Two five terms have e<=5, v<=e, a=0, giving O(d^5). Thus

    Var Y = O(d^6/n + p d^4 + d^5) = o(d^6).

Since 1-p>=delta, Y/[d^3(1-p)^2] tends in probability to one.

Centering on each star subtracts Zc=sum_v (sum_u A_vu Q_vu)^2/d_v. Conditional on row v the numerator before squaring equals

    sum_{unordered {u,w} not containing v}
       (A_vu W_vw+A_vw W_vu) W_uw.

The variables W_uw are independent centered with variance sigma^2, independently of row v. Taking expectation of the coefficient squares gives O(p^2) per pair (A_vu and W_vw are independent for u!=w). The unconditional numerator second moment is O(n^2 p^3). On the event all degrees >=d/2, summing and dividing by d/2 gives E[Zc restricted to this event]=O(d^2). Markov and the high-probability degree bound therefore yield

    ||C(W^2)||^2/[d^3(1-p)^2] -> 1 in probability,          (5)

and the uncentered edge-restricted norm is O_p(d^{3/2}).

## Regime I: d>=n^{3/5}

Take L=2 in (3), so the remainder is O(sqrt(n)/d^{5/2})+O(1/(sqrt(n)d^{3/2}))=o(d^{-3/2}). The only local term T(B_2) is the negative of the centered weighted triangle statistic

    q_uv = c_uv [A diag(1/(d_v-1)) A]_uv/(d_u d_v)
    on present edges, c_uv=(1-1/d_u-1/d_v)^{-1}.

We show that its centered norm difference from d^{-3} C(W^2) is o_p(d^{-3/2}) even when p tends to zero. This uses matrix Frobenius estimates without a logarithmic loss.

Write F=diag(d_v/(d_v-1)), alpha=d/(d-1). The matrix inside the exterior conductance and degree factors is S F S: exactly q_uv=c_uv (S F S)_uv/sqrt(d_ud_v) on edges. From sum(d_v-d)^2=O_p(nd), the derivative bound on the reciprocal and E_n give ||F-alpha I||_F=O_p(sqrt(n)/d^{3/2}). Since ||S||=1, replacing SFS by alpha S^2 costs at most this Frobenius norm; after exterior normalization (maximum factor O(1/d)) its incidence norm costs O_p(sqrt(n)/d^{5/2})=o_p(d^{-3/2}).

Put Y0=S-P0 and Z0=M^{-1/2} W M^{-1/2}; both have operator norm O(d^{-1/2}) on E_n. The difference Y0-Z0 is a rank-at-most-two matrix of norm O(d^{-1/2}) plus the diagonal -pM^{-1}, whose Frobenius norm is O(n^{-1/2}). Consequently, telescoping two factors gives

    ||Y0^2-Z0^2||_F=O(d^{-1}+(nd)^{-1/2}).

Next write M^{-1/2}=d^{-1/2}(I+E) with E diagonal, ||E||=o(1), ||E||_F=O_p(sqrt(n/d)). Then

    ||Z0-W/d||_F <= d^{-1}(2+||E||)||W||||E||_F
                 = O_p(sqrt(n)/d),

and hence ||Z0^2-W^2/d^2||_F=O_p(sqrt(n)/d^{3/2}). After exterior multiplication these errors are o_p(d^{-3/2}). Since S^2=P0+Y0^2, the stationary term after exterior multiplication is alpha c_uv/N. Its centered norm is O(1/(d sqrt(N))), because the conductance spread is O(1/d). Finally on edges the remaining exterior factor alpha c_uv/sqrt(d_ud_v) is (1+o(1))/d uniformly, and (5) plus the uncentered edge norm estimate shows that replacing it by 1/d costs o_p(d^{-3/2}). Thus C(q)=d^{-3} C(W^2)+o_p(d^{-3/2}), proving (2) in this regime.

## Regime II: (log n)^40<=d<n^{3/5}

Here p<=n^{-2/5}. Let L=ceil(2 log n/log d). Then L>=3, L=O(log n/log log n), L eta=o(1), and the right side of (3) is o(d^{-3/2}): multiplying the tail by d^{3/2} gives O(sqrt(n) C^{L+1}/d^{L/2})<=n^{-1/2+o(1)}.

We establish uniform estimates up to this slowly growing L. Set

    C_j=(4j+4)^{4j+4},  2<=j<=L.

This safely bounds the number of equality patterns on the at most 2j+2 vertex slots of two walks (one may bound set partitions by functions from the slot set to itself). For all sufficiently large n,

    C_L<=n^{1/4},   C_j<=d^{(j+1)/5} for j<=L.             (6)

Indeed L<=log n/(20 log log n)+1 implies log C_L<=(1/5+o(1))log n; also log(4j+4)<=2 log log n and log d>=40 log log n imply the second bound.

For an ordered edge vu let S_j(v,u) count simple paths of length j from v to u, and R_j(v,u) count the remaining (repeated-vertex) nonbacktracking walks of length j. For j>=2 a simple path uses no closing edge vu. For each vertex v let H_j(v) count closed nonbacktracking walks of length j rooted at v. All nonbacktracking conditions are linear-walk conditions (no immediate reversal at the interior); no cyclic closure condition is imposed.

### Simple paths

Condition on the presence of the edge vu. The simple paths are independent of this edge and their expected count is mu_j=(n-2)_(j-1) p^j<=d^j/n, with falling factorial notation. Two distinct simple paths can have nonzero covariance only if they share at least one edge. If they share r>=1 edges and s internal vertices, then s>=r: the shared edges form disjoint simple path segments and each such segment contains at most one distinguished endpoint. A shared segment containing both endpoints would make the two simple paths identical. Each segment has one more vertex than edge, proving the inequality even if there are additional isolated shared vertices.

For any particular equality pattern of the two paths with endpoints fixed, there are at most n^{2j-2-s} labelings; the union occurs with probability p^{2j-r}. Its contribution is at most d^{2j}/(n^2 d^r)<=d^{2j-1}/n^2. The identical-path contribution to the variance is at most mu_j. Therefore, uniformly in j,

    E sum_{vu} A_vu(S_j(v,u)-mu_j)^2
        <= d^{j+1}+C_j d^{2j}/n,
    E sum_{vu} A_vu S_j(v,u)^2
        <= d^{j+1}+C_j d^{2j}/n+d^{2j+1}/n.                (7)

These sums use both orientations of edges.

### Repeated-vertex walks

For a pair of repeated-vertex nonbacktracking walks of length j between the same adjacent endpoints, include the closing edge. The resulting union graph is connected and cyclic (a repeated vertex in a nonbacktracking walk yields a cycle). Write e for its distinct edges, v' for its distinct vertices, and r=e-v'+1 for its cycle rank. Each pattern contributes at most n^{v'}p^e=d^e/n^{r-1} after summing the endpoints as well. Always e<=2j+1.

If r=1, the union has a unique cycle. In a tree any nonbacktracking walk is simple: otherwise a shortest repeated-vertex segment would give a cycle or an immediate reversal. Thus in a unicyclic graph, any cyclic-support nonbacktracking walk follows the unique tree path to the cycle, traverses cycle edges in one fixed direction, and follows a unique tree path to its endpoint. Once it leaves the cycle it cannot return. If the endpoints are adjacent on the cycle, both repeated-vertex walks use only that cycle. If the closing edge is off the cycle, the two endpoints lie in one rooted tree of the cycle-deleted graph, with the same cycle attachment root. Both walks use exactly the same tree-path edges and the whole unique cycle; the closing edge lies among those tree-path edges. In either case their union has e<=j (each walk visits every edge of the union).

If r=2, we must have e<=2j. Indeed equality e=2j+1 would force every edge slot in the two walks and closing edge to be distinct. Each walk support is connected and cyclic, and the two supports share at least the two endpoints. Their edge-disjoint union then has cycle rank at least three: r1+r2+s-1>=3 where s is the number of shared vertices. Adding the distinct closing edge increases the rank further, a contradiction.

If r>=3, simply use e<=2j+1. Counting at most C_j patterns yields

    E sum_{vu} A_vu R_j(v,u)^2
        <= C_j (d^j + d^{2j}/n + d^{2j+1}/n^2).           (8)

Here d>=1 and j=2 has no repeated-vertex contribution.

### Closed walks

For two closed nonbacktracking walks of length j at a common root, the union is connected and cyclic, e<=2j. If it is unicyclic, the walks both use precisely the unique cycle and the unique tree path from the root to it, giving e<=j. Otherwise v'<=e-1. Thus

    E sum_v H_j(v)^2 <= C_j(d^j+d^{2j}/n).                 (9)

There are no closed NB walks of length two.

### Weighted stars and sum of errors

On E_n every off-diagonal walk weight, including the exterior degree and conductance factors, is d^{-j-1}(1+O(j eta)), uniformly for j<=L, since each factor is 1+O(eta) relative to its d-normalization and L eta=o(1). The normalized path count in B_j has precisely this weight after dividing by sqrt(d_vd_u). Consequently for the simple-path part of the v,u incidence vector, the norm after centering is bounded by

    d^{-j-1} ||A*(S_j-mu_j)||_F
       + O(j eta)d^{-j-1} ||A*S_j||_F,

where * denotes entrywise multiplication, because centering kills the constant mu_j and contracts. The same second term bounds the difference from d^{-j-1} C(S_j). By (7), Cauchy-Schwarz, and multiplication by d^{3/2}, the first term has expectation at most

    d^{-(j-2)/2}+sqrt(C_j p),

and the second at most

    O(j eta)[d^{-(j-2)/2}+sqrt(C_j p)+d/sqrt(n)].

These bounds are for the respective norms restricted to E_n, so no independence of the degree event is required. The sum of the first over j>=3 tends to zero: the geometric part is O(d^{-1/2}) and L sqrt(C_L p)=o(1) by (6) and p<=n^{-2/5}. The sum of the second over all j>=2 tends to zero, since L eta=o(1), the same pattern bound applies, and L^2 eta d/sqrt(n)=O(L^2 sqrt(p log n))=o(1).

The weighted nonsimple incidence norm on E_n is at most a constant times d^{-j-1} ||A*R_j||_F. By (8) its scaled expectation is bounded by

    O(sqrt(C_j (d^{1-j}+p+p^2))).

Summed over j>=3 this tends to zero: C_j<=d^{(j+1)/5} gives a geometric power decay for the first term and C_L p<=n^{-3/20} handles the others.

The diagonal star part of T(B_j) also tends to zero in total at this scale. Before centering its common root coefficient is B_j(v,v)/d_v <= O(d^{-j-1}) H_j(v), multiplied by the variable conductance c_vu. The centered conductances at v have squared norm <=d_v (max c-min c)^2=O(1/d). By (9), after scaling d^3, the expected squared norm is O(C_j(d^{-j}+1/n)). The sum of its square roots for j>=3 tends to zero by (6).

Combining these estimates and Markov's inequality for the sum of norms shows

    d^{3/2} ||T(W_L)+d^{-3} C(S_2)|| -> 0 in probability.

The remaining S_2 is the unweighted triangle common-neighbor count (A^2)_uv on edges. With s=W1 and u!=v,

    (A^2)_uv = p^2(n-2)+p(s_u+s_v-2W_uv)+(W^2)_uv.

The first term and the closing-edge term (W_uv=1-p on edges) vanish under centering. The squared edge-restricted norm of the degree-linear part is at most 4p^2 sum_v d_v s_v^2=O_p(p^2 n d^2)=O_p(p d^3) by E_n and E sum s_v^2=O(nd). Since p tends to zero in Regime II, ||C(S_2)-C(W^2)||=o_p(d^{3/2}). This proves (2) by (3), completing both regimes.

Finally (5) and (2) imply d^3 ||x||^2/(1-p)^2 -> 1. The attenuation sandwich (4) and D tending to infinity give (1).

## Evidence and limitations

- [Finite exact pattern diagnostic](../sims/nb_sparse_random2.py) enumerates restricted-growth canonical pairs of simple, non-simple NB and closed NB walks through length six, checks all rank and overlap inequalities, and exhaustively checks triangle covariance graph patterns. [Output](sparse-random-agent2-output.txt). Optional fixed-seed simulations for p=n^(-0.45) compare the actual electrical upper norm V, weighted triangle approximation and centered quadratic statistic at n up to 2048. These are diagnostics, not the proof.
- [Lean core](../sims/NBSparseRandom2.lean), [output](sparse-random-lean-output.txt): eight checked numeric/combinatorial algebra lemmas with standard axioms only. The graph pattern classification, concentration theorem and analytic norm estimates remain human proofs.
- The power 40 on the logarithm is deliberately conservative, arising from crude equality-pattern counting. No claim is made for all np tending to infinity, near-complete p tending to one, or unbounded bipartite aspect ratios. Independent review and scoped external novelty pending. No new original solved count or Q3 priority clearance.
