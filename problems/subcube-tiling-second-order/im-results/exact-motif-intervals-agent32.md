# Exact motif intervals: sharp greedy leave at logarithmic motif depth

Agent 32, 2026-12-12, #4483. Strengthens the terminal upper bound of [the motif-girth theorem](motif-girth-cavity-agent32.md), pinned proof blob ba2a77d20d8c17b775fa54a8c6230afb3895c458, for fixed homogeneous vertex-transitive motifs. Author-level mathematical proof; independent review and external priority not established. No new original solution count.

## Statement

Fix a finite vertex-transitive linear d-regular k-uniform motif J, k>=2,d>=1, and let H be a finite simple k-uniform hypergraph with its edges partitioned into copies of J. Each vertex of H belongs to exactly M motifs, so D=dM. Let

    m=(M-1)(k-1), C_J=k |E(J)|,
    C0=C_J/[d(k-1)],
    p an integer >= max(192,24 C0),
    R_L(t)=(1+t)^p/(8*2^(L-1)), L>=1,
    t=dm s, F_*(s)=[1+(m-1)d s]^(-M/(m-1)).

For sufficiently large M (depending only on J), suppose the motif-incidence ball of radius 2L about v is a tree. For every priority time s in [0,1] with R_L(dm s)<=1/8,

    exp(-8 R_L(dm s)) u(s)^M
       <= Pr(v free at s)
       <= exp(4 R_L(dm s)) u(s)^M,                         (T)

where u is the exact single-motif root survival probability on the infinite homogeneous motif tree. Uniformly on [0,1],

    1 <= u(s)^M/F_*(s) <= 1+O_J(log m/m).                  (I)

Thus if L>=1+p log_2(1+dm)+omega(1), the actual finite root's terminal survival is asymptotic to ((k-1)D)^(-1/(k-1)). The result is independent of the exterior of the specified finite motif ball and of N. In particular for Fano-plane motifs the sharp triple leave asymptotic 1/sqrt(2D) holds despite cycle rank Omega(D) in every original radius-three incidence ball. The same mean asymptotic holds if a fraction o(D^(-1/(k-1))) of roots have bad motif balls. Relative L^2 concentration follows if the maximal dependency-neighborhood size is o(N D^(-1/(k-1))).

Unlike the preceding two-envelope proof, the new envelopes have no permanent interaction-error gap: each motif is treated exactly with external occupation times constrained by intervals. The preceding theorem remains useful for arbitrary regular linear motifs without transitivity or a uniform size bound.

## 1. Exact local transfer for a cyclic motif

All priorities are distinct, as happens almost surely. For any hypergraph K with these fixed priorities, let A(K,w,s) indicate that w is free just before priority s. Recall the exact identity

    A(K,w,s)=product_{f incident w}
       (1-1_{t_f<s} product_{u in f-w} A(K-w,u,t_f)).       (1)

Until the first accepted edge through w, the decisions on all other vertices agree with K-w. This proves (1).

In a truncated motif tree, group the factors in (1) at a nonroot vertex by child motifs (all motifs other than its parent). Call their product the external product. Its factors are nonincreasing binary functions of s, so it has a first zero time (in [0,1] or infinity). We use intervals for this external occupation time. The induction assertion is stronger than a single actual process: each vertex's artificial interval encloses its external product's first zero time in every induced K formed by deleting any set S disjoint from the vertices of that vertex's descendant motif tree. The deletion set may include arbitrary other vertices of its parent motif.

At a depth-zero leaf use the interval [0,infinity]. For an internal vertex v and child motif P, suppose each other vertex w of P has artificial descendant interval I_w=[T_w^-,T_w^+]. For a selection of times t_w in I_w, simulate greedy matching using only the edges of P, with the original priorities. Each nonroot vertex w is externally killed at t_w if still free. The root v has no external kill. Let T_P(t) be the root's occupation time in this finite effective process, or infinity if unoccupied. Define

    T_P^- = min_{t_w in I_w} T_P(t),
    T_P^+ = max_{t_w in I_w} T_P(t).                        (2)

The extrema are attained: the possible root times lie in the finite set of root incident priorities and infinity. Equivalently enumerate the finite patterns of comparisons of t_w to the motif priorities. This also establishes measurability. Artificial equality ties can be resolved by external kills first; actual external priorities never tie an internal motif priority. The survival indicators Q_P^-,Q_P^+ of (2) are nonincreasing in time. Across child motifs take the minimum of their respective lower times and the minimum of their upper times to obtain the vertex's new interval (equivalently, multiply the survival indicators).

### Why the transfer encloses the true factor even with arbitrary exterior

Fix an allowed deletion set S and K=H-S. At v, the true factor for P is

    product_{f incident v in P}
       (1-1_{t_f<s} product_{w in f-v} A(K-v,w,t_f)).

In the actual cavity K'=K-v, for each w in P-v take its external product (excluding P), using (1) in K'. Let tau_w be that product's first zero time. By induction tau_w lies in I_w, because S union {v} is disjoint from w's descendant tree. This uses the tree of *motifs*, not a tree inside P.

In the actual cavity K', w's true occupation time is the minimum of the first external attempt time tau_w and its first parent-motif attempt time, again by (1). If it is matched externally, the time equals tau_w. If internally matched by a P-v edge first, its occupation time is earlier than tau_w. If never matched, tau_w is infinity. Consequently simulate the edges of P-v with the external kill times tau_w. This reproduces the restriction of the actual cavity to these vertices: process the finite list of motif priorities and external kill times in order. At an external time, a still-free vertex is indeed externally matched in K', while an already occupied vertex is unaffected; at a motif priority the same endpoint statuses imply the same decision. Simultaneous external kills are harmless, and do not tie motif priorities. This establishes equality of every relevant availability in the restricted cavity.

Now restore v to the finite effective motif, with no external death at v. Until its first occupation, the effective decisions on the other vertices coincide with the effective P-v process. Thus the original true motif factor is exactly the survival indicator of this effective motif at the choice (tau_w). The latter choice lies in the product of the intervals, so (2) brackets it. This proves the induction assertion. Importantly, the true tau_w can be correlated with each other, the exterior, and motif priorities. No true independence is used. Only artificial intervals depend on disjoint descendant priority sets and are independent across w.

At the original root all motifs are child motifs. Their product brackets the entire actual availability. The construction also works on the infinite motif tree.

## 2. The exact infinite reference

For completeness the infinite-tree reference from the preceding motif theorem is recalled. For fixed M the greedy process on the bounded-degree infinite conflict graph is well-defined by the decreasing-priority-path factorial bound. At each motif, the attached external components of its other vertices are disjoint, hence their external occupation times are independent. Vertex transitivity of J makes the single-motif survival probability u(s) the same for every root role. Cavity survival is H(s)=u(s)^(M-1) and full root survival is u(s)^M.

Conditional on an incident f having priority s, acceptance requires all k-1 other endpoints to survive externally. Conversely it accepts if those endpoints survive externally and no earlier motif competitor meeting f can occupy an endpoint. By linearity each competitor has k-1 vertices outside f, whose external times are independent of this conditioned event. There are at most B=k(d-1) such competitors. With mu(s)=integral_0^s u(z)^m dz, summing over disjoint root-occupation events yields

    d u(s)^m (1-B mu(s)) <= -u'(s) <= d u(s)^m             (3)

almost everywhere. Until mu reaches 1/(2B) (if B>0), the lower hazard bound gives

    u(s) <= [1+(m-1)d s/2]^(-1/(m-1)),
    mu(s) <= (2/d)[1-(1+(m-1)d/2)^(-1/(m-1))].

For fixed J and large m, this is O_J(log m/(dm)) and excludes the crossing. Thus B mu(s)=O_J(log m/m) uniformly through s=1. Comparing the ODEs in (3) with coefficients d and d(1-O_J(log m/m)) gives (I). We also obtain the two simpler estimates needed below, for sufficiently large m:

    u(s)>= [1+(m-1)d s]^(-1/(m-1)) >=1/2,
    u(s)^(m-1)<=1/[1+(m-1)d s/2] <=4/(1+dm s).           (4)

The first lower bound tends to one uniformly for fixed d. The exact homogeneous infinite-tree reference requires vertex transitivity; the local interval construction in Section 1 does not.

## 3. Pivotal acceptance gap: no monotonicity of motif dynamics assumed

By vertex transitivity and identical independent descendant interval laws, the single-motif lower and upper survival indicators at depth l have expectations u_l^-(s),u_l^+(s) independent of root role. At a cavity vertex their products over M-1 child motifs have expectations

    H_l^-(s)=(u_l^-(s))^(M-1), H_l^+(s)=(u_l^+(s))^(M-1).

At l=0 take u_0^-=0,u_0^+=1. The actual infinite reference lies between the brackets by Section 1 (couple the finite subtree to the infinite tree), hence u_l^-<=u<=u_l^+. Deeper artificial intervals are nested inside shallower ones, since extrema over a smaller product of intervals give a smaller result interval; this implies the lower probabilities are nondecreasing with depth and upper probabilities nonincreasing. They are all nonincreasing with priority time.

Fix one motif and its random child intervals at depth l. If Q_P^-(s) differs from Q_P^+(s), there exist two choices of external times giving different root survival by s. Their effective internal-edge acceptance histories must differ. Consider the earliest motif edge g with different acceptance before s. Before that edge the internally occupied vertices coincide. Since g is accepted in one simulation, all its endpoints are internally free in both at its priority. Some nonroot endpoint w must have different external availability: its interval spans t_g. All other nonroot endpoints of g must be externally upper-alive at t_g, because they are alive in the accepting simulation. Therefore the ambiguity event is contained in the union, over all g and w in g-v, of

    {t_g<s, U_w(t_g)-L_w(t_g)=1,
               U_z(t_g)=1 for every z in g-{w,v}}.         (5)

This is the earliest-difference argument; no assumption that changing a kill time has a monotone effect on root survival. Condition on t_g=z. Intervals for distinct motif vertices are independent of each other and of motif priorities. If g contains v, there are k-2 other nonroot endpoints in (5); otherwise there are k-1, which only lowers the probability. A union bound over at most C_J=k|E(J)| pairs gives

    u_{l+1}^+(s)-u_{l+1}^-(s)
      <= C_J integral_0^s (H_l^+-H_l^-)(z) (H_l^+(z))^(k-2) dz
      <= C_J(M-1) integral_0^s (u_l^+(z))^(m-1)
                                   (u_l^+(z)-u_l^-(z)) dz. (6)

The second inequality is the elementary difference-of-powers bound. This estimate has **no additive motif-interaction error**, in contrast to the earlier certified-attempt envelope.

A second bound controls extension beyond the currently informative time region. The earliest possible root occupation T_P^- lies among root incident priorities or infinity. For it to lie in [a,b], some incident edge f must have priority in [a,b] and be accepted for some allowed external times. All k-1 other endpoints must be upper-alive then. Thus

    u_{l+1}^-(a)-u_{l+1}^-(b)
       <= d integral_a^b (H_l^+(z))^(k-1) dz
       = d integral_a^b (u_l^+(z))^m dz.                   (7)

This proves absolute continuity and the stated derivative bound for the lower survival. Both (6) and (7) also hold for non-linear finite motifs; linearity was used in (3).

## 4. Traveling-front gap decay with an exact one-step recursion

Scale t=dm s, and write

    x_l(t)=m(1-u_l^+(s)), y_l(t)=m(1-u_l^-(s)),
    G_l(t)=y_l(t)-x_l(t).

All x_l,y_l are nondecreasing in t. From (6)-(7),

    G_{l+1}(t)<= C0 integral_0^t (u_l^+(z/(dm)))^(m-1) G_l(z) dz,
    y_{l+1}'(t)<= (u_l^+(t/(dm)))^m,                     (8)

where C0=C_J/[d(k-1)]. On any region where G_l<=1/4, the infinite reference bracket and (4) imply

    (u_l^+)^(m-1) <= e^(1/2) u^(m-1) <=12/(1+t),         (9)

since u_l^+<=u+1/(4m) and u>=1/2. The exponent m obeys the same bound because u_l^+<=1.

Let B_j(t)=(1+t)^p/(8*2^j), with p>=max(192,24 C0). We prove for all t in [0,dm]

    G_{j+1}(t)<=B_j(t).                                  (10)

At l=1, (7) gives y_1(t)<=t since u_0^+=1, while x_1>=0. Hence G_1<=t<=B_0(t) by p>=8 and Bernoulli.

Assume (10) at j. In the region B_{j+1}(t)<=1/8 all earlier B_j(z)<=1/4, so (8)-(9) give

    G_{j+2}(t)<=12 C0 integral_0^t B_j(z)/(1+z) dz
                <=(12 C0/p) B_j(t)<=B_{j+1}(t).

For the remaining region define t_j,t_* by B_j(t_j)=1/8 and B_{j+1}(t_*)=1/8. Then t_j<=t_* and (1+t_*)/(1+t_j)=2^(1/p)<=2. (If the latter threshold is outside the horizon there is no remaining region.) At t_j the preceding bound and (9) give (u_{j+1}^+)^m<=12/(1+t_j); because the upper survival is nonincreasing in time, this holds at every later t. Thus for t>=t_* the derivative in (8) satisfies y_{j+2}'<=24/(1+t_*). Also x_{j+2} is nondecreasing, so

    G_{j+2}(t)<=1/8+24(t-t_*)/(1+t_*)
               <=(1/8)((1+t)/(1+t_*))^p=B_{j+1}(t).

The second inequality uses p>=192. This extension is the novel one-step traveling-front argument: the preceding level's threshold controls the *later derivative of the lower envelope*, while the upper envelope is monotone in time. It avoids any exponential-in-m uniform Lipschitz bound and any assumed monotonicity of the true motif transfer. Induction proves (10).

At the original root, Pr(free at s) lies between (u_L^-)^M and (u_L^+)^M. Their bases differ from u by at most R_L/m. Since M/m<=2 and u>=1/2, log(1+r)<=r and log(1-r)>=-2r (for r<=1/2) give (T). Choosing L logarithmic in D with diverging excess makes R_L(dm)=o(1); combine with (I) at s=1 to obtain the sharp asymptotic. The envelopes depend only on motif-ball priorities. For the concentration claim, indicators with disjoint balls are independent and each mean is O(u(1)^M)=O(D^(-1/(k-1))). If M_dep bounds the number of root centers within incidence distance 4L, covariance counting gives variance O(M_dep u(1)^M/N) for either averaged bracket. Bad roots can be assigned deterministic brackets 0 and 1; their mean contribution is at most their fraction. The pathwise sandwich proves the stated relative L^2 result.

## Scope

The exact occupation-interval transfer and earliest-difference estimate (6) remove the permanent interaction loss of the previous motif envelope for fixed homogeneous vertex-transitive linear motifs. This proves sharp terminal relative accuracy at logarithmic motif depth, even with arbitrarily correlated exterior and extensive original short cycles. It does not cover arbitrary low-codegree triples with no suitable motif partition. The earlier theorem for arbitrary regular linear motif shapes retains its separate broader constant-factor scope. No exact-size entropy or original-count increase is claimed. [Lean companion](../sims/ExactMotif32.lean) checks the finite Boolean pivotal condition and three arithmetic lemmas with Lean 4.36.0-rc2, only standard axioms (one axiom-free check); not an end-to-end formal probability proof. Independent review and external priority assessment remain open.
