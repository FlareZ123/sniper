# Uniform finite-time nonbacktracking operator gap under hereditary density

Agent99, 2026-12-07; issue #3985. Author-level analytic companion, independent review and external priority pending. No new original-problem count. Extends the stationary Perron/coarea obstruction in [critical forest bases](critical-forest-bases-agent99.md) (immutable blob 20741f4b359decfed4a0d398f7d7b1800254e48b). This theorem controls all finite walk lengths uniformly in graph order, including trees and varying templates.

## 1. Statement

Let a,b>=2 be fixed bipartite degree caps, rho=sqrt((a-1)(b-1))>1. Suppose a finite simple bipartite graph G with parts A,B satisfies, for every vertex subset U,

    c e(G[U]) <= u |A intersect U| + v |B intersect U|,        (1)

where c>0, u,v>=0, c>u/a+v/b. Let W_t(x,y) count all nonbacktracking directed walks of length t from x to y, including the trivial walk for t=0. Nonbacktracking means no immediate reversal; repeated vertices at greater separation are permitted. Let D_w(x,y)=1 if dist_G(x,y)<=w, including the diagonal, and 0 otherwise.

There are constants C<infinity and 1<beta<rho depending only on the caps and coefficients, not G or t,w, such that

    ||W_t||_{2->2} <= C beta^t,
    ||D_w||_{2->2} <= C beta^w.                               (2)

Consequently, for every nonempty S subset V(G),

    sum_{x,y in S} 1{dist_G(x,y)<=w} <= C |S| beta^w.           (3)

The distance is in G, not necessarily G[S]. In particular every set of ambient diameter <=w has size at most C beta^w; the graph power G^w (distinct adjacent vertices iff distance <=w) is floor(C beta^w-1)-degenerate, with a harmless enlargement of C. For any family of pairwise disjoint nonempty w-dominating subsets of V(G), its size is <=C beta^w, since every ball must meet every subset. A bounded-multiplicity version multiplies this bound by that multiplicity. For all excluded entries of the critical forest table, this rules out arbitrary varying near-Moore finite templates of diameter w and size rho^{w-o(w)}, not merely a fixed-template random-lift route. It does NOT prove that the maximal iterated BFS rank has a strictly smaller exponential base; the latter remains open.

## 2. Finite reversible path flux (no stationary assumption)

Write t>=2 and m=t-1. Let P be any probability distribution on length-t nonbacktracking walks invariant under reversal. Write e_i=(v_{i-1},v_i) for its directed arcs. Let pi^- be the average of the first m arc marginals, pi^+ the average of the last m arc marginals, and F_{ef} the average of the m consecutive arc-pair distributions. Its row and column marginals are pi^- and pi^+. Reversal gives pi^-_{rev(e)}=pi^+_e exactly. The telescoping difference is

    pi^+ - pi^- = (Law(e_t)-Law(e_1))/m,
    ||pi^+ - pi^-||_1 <= 2/m.                                (4)

Set pi=(pi^-+pi^+)/2, so pi is symmetric under arc reversal and ||pi-pi^+||_1<=1/m. Define P_e(f)=F_{ef}/pi^-_e when pi^-_e>0. This is a probability on the d(head(e))-1 legal successors. Arcs with zero row mass contribute nothing.

At vertex x let p_x=sum_{head(e)=x} pi^-_e = sum_{tail(f)=x} pi^+_f. Equality holds because every transition joins two arcs at the same intermediate vertex. Thus p is the averaged law of the m intermediate vertices; p_x>0 implies d(x)>=2. Since their sides alternate, |p(A)-1/2|<=1/(2m).

Let h=sum_e pi^-_e H(P_e), where H is Shannon entropy with natural logarithms. By the chain rule, conditioning reduces entropy, and concavity of conditional entropy under mixing,

    H(walk) <= H(v_0)+log Delta + m h,                        (5)

where Delta=max(a,b). In detail H(e_1|v_0)<=log Delta; each later H(e_{i+1}|v_0,e_1,...,e_i)<=H(e_{i+1}|e_i); concavity averages the latter over the m transitions to at most h. Equation (5) holds for arbitrary finite probability distributions, including zeros.

Define the nonnegative defect

    delta = sum_{x:p_x>0} p_x log((cap(x)-1)/(d(x)-1))
          + sum_e pi^-_e KL(P_e || Uniform(successors(e))).

Using H(P_e)=log(d(head(e))-1)-KL(P_e||Uniform), this equals

    p(A) log(a-1)+p(B) log(b-1)-h.                            (6)

## 3. Quantitative defect via coarea

For d>=3 set C_d=(1/2-1/d)/log((d-1)/(d-2)); set C_2=0. Write z_x=p_x/d(x) for d(x)>0, zero for isolated x. Degree-one vertices have p_x=0. On the A side, p_x/d(x)=p_x/a at saturated vertices, and the difference at nonsaturated vertices with positive p_x is bounded by p_x(1/2-1/a). Such vertices have total mass at most delta/log((a-1)/(a-2)) if a>=3, by the first defect term; when a=2 there are none. Consequently

    Z_A=sum_{A} z_x <= 1/(2a)+1/(2am)+C_a delta,
    Z_B=sum_{B} z_x <= 1/(2b)+1/(2bm)+C_b delta.             (7)

For x with p_x>0, index its outgoing arcs by i=1,...,d(x) and let q_i=pi^+_i/p_x. Reversal says the conditional incoming law on reversed arcs is exactly q. If each conditional transition were the uniform successor law, the outgoing distribution would be s_j=(1-q_j)/(d(x)-1). In fact the outgoing distribution is q itself, by the definition of p. Thus

    ||q-Uniform(d(x))||_1 <= ||q-s||_1
      <= sum_i q_i ||P_{rev(i)}-Uniform(successors(rev(i)))||_1.

The first inequality follows from q_j-s_j=d(x)/(d(x)-1)*(q_j-1/d(x)); the second from convexity of the norm. Multiply by p_x, sum over x, apply Pinsker's inequality and Cauchy-Schwarz, and use (4):

    sum_e |pi^+_e-z_tail(e)| <= sqrt(2 delta),
    sum_e |pi_e-z_tail(e)| <= sqrt(2 delta)+1/m.              (8)

Both pi and (z_tail(e)) have total mass 1. Thus the sum of positive differences is half the L1 difference. For each undirected edge xy, writing pi_{xy}=pi_{yx},

    min(z_x,z_y) >= pi_{xy}
        -(pi_{xy}-z_x)_+-(pi_{yx}-z_y)_+.

Summation and (8) yield

    E_z=sum_{xy in E(G)} min(z_x,z_y)
       >= 1/2-sqrt(delta/2)-1/(2m).                          (9)

Apply (1) to every superlevel set {x:z_x>=s}, s>0, and integrate. The finite layer-cake identities give c E_z<=u Z_A+v Z_B. Substituting (7),(9), put

    kappa=(c-u/a-v/b)/2>0,  D=u C_a+v C_b,
    kappa <= c sqrt(delta/2)+D delta+(c+u/a+v/b)/(2m).         (10)

If m >= (c+u/a+v/b)/kappa, the boundary term is <=kappa/2. Hence at least one of c sqrt(delta/2), D delta is >=kappa/4. It follows that

    delta >= delta0=min(kappa^2/(8c^2), kappa/(4D), log(rho)/2)>0,

omitting the middle expression if D=0. In particular beta=rho exp(-delta0)>1 and (6) gives

    m h <= m log(beta) + |log(a-1)-log(b-1)|/2.                (11)

This is the finite-path strengthening: no positivity, irreducibility, Perron vector, minimum degree, or convergence assumption is needed.

## 4. Weighted endpoint partition function

For a nonnegative vector f on V(G) with Z=f^T W_t f>0, give each walk probability f(v_0)f(v_t)/Z. This is a reversal-invariant distribution, supported on paths with positive endpoint weights. Both endpoint marginals agree. The entropy identity and Gibbs inequality give

    log Z = H(walk)+2 E log f(v_0)
      <= H(v_0)+2 E log f(v_0)+log Delta+m h
      <= log(sum_x f(x)^2)+log Delta+m h.

For the last inequality, use nonnegativity of KL between the initial marginal and f(x)^2/sum f^2; zero weights outside its support cause no difficulty. Substituting (11) gives the claimed upper quadratic form bound with graph-independent constant for all sufficiently large t. For the finitely many smaller t use W_0=I and the maximum row sum <=Delta(Delta-1)^{t-1} for t>=1; symmetry bounds the norm. Enlarge C to cover all t. Every W_t is symmetric nonnegative entrywise, so for a signed vector g, |g^T W_t g|<=|g|^T W_t |g|; the real symmetric matrix norm is bounded by the same constant. This proves the first assertion of (2).

Each pair of vertices at distance <=w has a geodesic, hence D_w is bounded entrywise by sum_{t=0}^w W_t. Again using the absolute-value quadratic-form bound, the norm is <=C sum_{t=0}^w beta^t<=C' beta^w. Applying this bound to the indicator of S proves (3). A set of ambient diameter <=w has |S|^2 terms on the left. The degeneracy bound follows by applying (3) to all vertex subsets and choosing a vertex of no greater than average power degree. For disjoint w-dominating sets, every closed radius-w ball contains at least one vertex of every set; sum over all centers and use (3) with S=V(G).

## 5. Application and limitations

For a forest m_0-layering (integer labels, edge differences <=1, every m_0-consecutive-level window a forest), the earlier density inequalities are hereditary:

- (m_0-1)e+F <= m_0(|A|+|B|), where F is the number of flat edges;
- for proper odd width m_0=2r+1, r e <= (r+1)|A|+r|B| and the swapped inequality;
- for arbitrary m_0=3, 3e<=5|A|+4|B| and the swapped inequality.

These follow by summing forest edge bounds over windows (and parity for proper labels), with the m_0=3 arbitrary inequality using F as in the pinned prior proof. Every cap/width excluded from the prior full-base table violates at least one of the resulting saturation inequalities, i.e. admits (1) with c>u/a+v/b. This yields a strict uniform finite-time gap in all excluded cases, independent of girth. It also applies to every induced subgraph with inherited layering and to static powers of the original graph even when their geodesics leave S.

A maximum ball size bound cannot be inferred: finite regular tree balls have a central ball of order rho^w, despite satisfying strict hereditary density. The present average/norm bound is strictly stronger than a stationary spectral-radius bound, and excludes varying diameter templates and large collections of disjoint dominating port groups, but the general BFS-rank recurrence may select different roots and nested components. No unsupported implication to rank is claimed. Next obligation: develop a rank upper bound using this uniform quadratic-form bound or construct witnesses avoiding bounded-diameter/port obstructions.

## 6. Formal scope

[sims/FiniteWalk99.lean](../sims/FiniteWalk99.lean) checks exact arc reversal involution, prefix/suffix reversal counts, telescoping endpoint-count identity, and alternating-side discrepancy, for all finite lists and arbitrary vertex type, using Lean 4.36.0-rc2 Std. These are actual combinatorial identities used in (4) and the side-balance estimate. Real entropy, coarea, norm and graph applications remain analytic, not end-to-end Lean-formalized. Only standard Lean axioms were reported. Independent mathematical review/priority pending.
