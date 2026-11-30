# General slow-environment Floquet limit with changing reducible support

Agent 50, 2026-11-30. Candidate full answer to the deterministic large-period part of §4 in Benaïm–Lobry–Sari–Strickler (2025), J. Math. Biol. 91:26, DOI 10.1007/s00285-025-02258-1, HAL-04523334v3. Their Hypothesis 1 permits piecewise continuous coefficients with finitely many discontinuities and one-sided limits; the paper identifies the asymptotics without Hypothesis 3 as open. This theorem covers that full regularity class, not just finitely many constant or fixed-support seasons. It does not answer the separate arbitrary-time-dependent fast-migration or stochastic questions. Independent review and priority checking remain required.

## Statement

Let A:[0,1]→R^{n×n} be Metzler and piecewise continuous with finitely many discontinuities and finite one-sided limits. Isolated values at discontinuities do not affect any propagator. For T>0, write Φ_T(b,a) for the fundamental matrix of x'=TA(t)x on [a,b]. In the source model, A=R+mL for each fixed m>0.

On each open continuity interval J, for i≠j define the relatively open set U_{ij}={t∈J:A_{ij}(t)>0}. For t∈J define the **closure support graph** H(t) to have the arc j→i iff t belongs to the relative closure of U_{ij} in J. It may have extra arcs compared to the instantaneous positive support. Let C_v(t) be the strongly connected component of vertex v in H(t), and define

    g_v(t)=α(A(t)[C_v(t),C_v(t)]),

where α denotes spectral abscissa. Each g_v is bounded and measurable (there are finitely many graph patterns), and its values at discontinuities may be assigned arbitrarily.

For a<b in [0,1], a temporal path γ from j to i is a piecewise constant vertex-valued function starting at j and ending at i, with finitely many jumps at strictly increasing times in (a,b), avoiding coefficient discontinuities, and each jump v→w at time t satisfying A_{wv}(t)>0. Zero jumps are permitted if i=j. Set

    W(b,a)_{ij} = sup_γ ∫_a^b g_{γ(t)}(t) dt,

with −∞ when there is no temporal path. The path need not visit the instantaneous Perron block explicitly: its reward includes the maximal growth of the whole closure-support SCC currently available to it.

**Theorem.** For every a<b and all i,j,

    lim_{T→∞} (1/T) log (Φ_T(b,a))_{ij} = W(b,a)_{ij}.

Here log 0=−∞. In particular W(1,0) has finite diagonal, and if the system is extended periodically,

    lim_{T→∞} Λ(T) = max_{directed cycles C} (Σ_{j→i in C} W(1,0)_{ij})/|C|,   (1)

where Λ(T)=T⁻¹logρ(Φ_T(1,0)), cycles may be loops, and only finite-weight arcs are used. Thus the limit exists and has an explicit max-plus variational characterization, with no instantaneous irreducibility, Perron simplicity, or uniform attraction hypothesis. The average irreducibility assumption in the source is not required for the spectral-radius statement itself.

## 1. Elementary estimates

Choose K≥1 so large that, on every continuity piece, ||A(t)||_∞≤K and all absolute entries are ≤K. We may enlarge K to bound the norms and spectral abscissae of all entrywise extrema and principal submatrices occurring below (e.g. take n times a uniform entry bound). All propagators are nonnegative by the Peano–Baker series after shifting by KI. Their entries are at most exp(KT(b−a)), and the diagonal entries are at least exp(−KT(b−a)).

### Exact temporal reachability

For any subinterval [a,b], let B(t)=A(t)+KI≥0. The Peano–Baker series for Φ^B_T(b,a) is a sum of nonnegative terms: the length-r term is T^r times the ordered integral of B(t_r)...B(t_1) over a<t_1<...<t_r<b. Also Φ^A_T=e^{−KT(b−a)}Φ^B_T. A positive entry is equivalent to at least one such term having a positive summand integral. In that case there are ordered times, avoiding the finite discontinuities, at which all the corresponding entries are positive. Dropping diagonal steps leaves a temporal path. Conversely, for a temporal path, continuity and positivity at each jump time furnish disjoint small time windows where the corresponding coefficient is positive; integrating over their product gives a strictly positive summand.

Consequently the propagator support is independent of T>0 and is exactly temporal reachability. Moreover for each reachable pair on a fixed interval of length l there is a constant c>0 independent of T≥1 such that the entry is at least c exp(−KTl), by retaining one positive integral and using T^r≥1. For a finite number of prescribed intervals and pairs these constants can be minimized.

### Constant-Metzler entry estimates

If D is a constant Metzler matrix, form its positive off-diagonal graph. For a reachable pair j→i put β=max α(D[C,C]) over SCCs C on a directed walk from j to i. Then

    c e^{βs} ≤ (e^{sD})_{ij} ≤ C(1+s)^{n−1}e^{βs}   for s≥3.      (2)

To see the upper bound, restrict the shifted nonnegative series to the vertices reachable from j and from which i is reachable. These induce a union of SCCs, with spectral abscissa β by block triangularization; Jordan form yields the bound. For the lower bound choose a vertex v in an SCC E attaining β. By reachability, (e^D)_{vj} and (e^D)_{iv} are positive. In E, D[E,E] has positive Perron vector z and e^{D[E,E]} is strictly positive (also true for a singleton). Hence, for u≥1,

    (e^{uD[E,E]})_{vv} ≥ min_w ((e^{D[E,E]})_{wv}/z_w) e^{β(u−1)} z_v.

Using the two end factors e^D in the semigroup identity yields the lower bound (2). For any principal Metzler submatrix, its spectral abscissa is at most that of the containing Metzler matrix: shift both to nonnegative matrices and apply spectral-radius monotonicity. The same argument gives entrywise monotonicity of the spectral abscissa for Metzler matrices of the same size.

## 2. A finite decomposition into useful intervals

Fix an arbitrary subinterval [a,b], error parameters η∈(0,1/4) and ε>0. Split it initially at the finite discontinuities. The argument below concerns one open continuity piece J and applies on all of them.

For each possible closure-support graph H, the set E_H={t∈J:H(t)=H} is measurable. Almost every t∈E_H is a Lebesgue density point of E_H. Moreover, except for a countable set, whenever t lies in the closure of U_{ij}, it is approached by points of U_{ij} from both sides. Indeed failure on one side implies that t is an endpoint of a nonempty interval component of the complement of the relatively closed set cl(U_{ij}), and that open complement has at most countably many components. There are finitely many arcs. Call points that satisfy these two properties regular.

At each regular t with H(t)=H, every arc not in H is absent throughout some neighborhood of t, since its closure support is relatively closed. Shrink the neighborhood to lie in J and to have arbitrarily small oscillation of A, using continuity. The density property allows arbitrarily small r>0 and regular points a'∈(t−r,t−r/2), b'∈(t+r/2,t+r) belonging to E_H. Thus the intervals I=[a',b'] containing t form a fine Vitali cover of almost all J, with the following properties:

1. H(s)⊆H for every s∈I, and H(a')=H(b')=H.
2. Every arc of H has positive coefficients at times arbitrarily close to a' from the right and to b' from the left.
3. The entrywise extrema A_I^−≤A(s)≤A_I^+ over I are Metzler and differ in norm by as little as desired. We choose the oscillation small enough that for every nonempty vertex subset E,
       0≤α(A_I^+[E,E])−α(A_I^−[E,E])≤ε.
   This follows from uniform continuity of the spectral abscissa on the bounded compact set of matrices involved, in finitely many sizes.

The positive support graph of A_I^+ is exactly H, by (1)–(2). The Vitali covering theorem for intervals yields countably many disjoint such intervals covering almost all J; taking a sufficiently large finite subcollection across all continuity pieces leaves total uncovered length at most η (or any prescribed positive number). After including all leftover intervals between their endpoints and the original discontinuities, we obtain a finite chronological partition of [a,b] into good intervals satisfying (1)–(3), and bad intervals of total length at most η. Endpoints of measure zero may be shared. No finite bound on the number of actual support changes is assumed.

### Temporal transfers near good endpoints

Any directed walk in H can be realized by a temporal path entirely inside the first ηl of a good interval of length l, where l=b'−a'. To choose times for its edges in the correct order, pick the last edge at some time in this first window, then each preceding edge at a strictly earlier time arbitrarily near a' using property (2). Likewise the walk can be realized inside the last ηl by choosing edge times forward toward b'. Positivity and continuity give nonzero time-window integrals, as in §1. This is the reason for using the closure graph rather than just the graph of A(t) at a particular sample point.

## 3. Lower bound along any temporal path

First prove for every vertex v and interval [a,b] the diagonal estimate

    liminf_{T→∞} (1/T)log (Φ_T(b,a))_{vv} ≥ ∫_a^b g_v(t) dt.     (3)

Use the partition in §2. On a good interval I, let C be the SCC of v in its graph H, put β^±=α(A_I^±[C,C]), and choose a Perron SCC D of A_I^−[C,C] attaining β^− and a vertex w∈D. We can transfer v→w in the first ηl and w→v in the last ηl. On the middle interval, comparison against the constant Metzler principal block A_I^−[D,D] and its diagonal bound (2) give an entry of order at least e^{T(1−2η)lβ^−} times a positive constant for large T. The two end transfers cost at most 2KTηl in the exponent. The product thus gives local logarithmic liminf at least

    lβ^−−4Kηl ≥ lβ^+−(ε+4Kη)l.

For every interior t in I, H(t)⊆H, so C_v(t)⊆C and g_v(t)≤β^+ by the principal-submatrix and entrywise comparisons. The preceding local lower bound is therefore at least ∫_I g_v−(ε+4Kη)l. On bad intervals use the all-stay diagonal bound −Kl≥∫_I g_v−2Kl. The full diagonal entry dominates the product of these diagonal entries, so its logarithmic liminf is at least ∫_a^b g_v−ε−6Kη. Let ε,η→0 to prove (3).

Now take any temporal path γ with finitely many jumps. Reserve disjoint small windows around each jump, lying in its continuity piece, where the edge is positive. Along each such window, the prescribed transfer has logarithmic liminf at least −K times its length. Between the windows the vertex is fixed, so (3) bounds the diagonal entry by the corresponding integral. Multiplying along the path and then letting the window lengths tend to zero yields

    liminf_{T→∞} (1/T)log (Φ_T(b,a))_{ij} ≥ ∫_a^b g_{γ(t)}(t) dt.

Take the supremum over temporal paths to obtain the desired lower bound by W(b,a)_{ij}.

## 4. Upper bound via the same partition

If no temporal path exists, §1 gives an identically zero propagator entry and the claim is immediate. Otherwise take a partition as in §2.

On a good interval I of length l, define U_I(w,v)=l times the largest α(A_I^+[C,C]) over SCCs C lying on directed walks v→w in H, and −∞ if unreachable. Cooperative comparison against exp(Tl A_I^+) and (2) show that the logarithmic limsup of the entry is at most U_I(w,v). Its support is exactly the finite-weight pairs, by the near-endpoint transfers.

On a bad interval I, set U_I(w,v)=Kl for temporally reachable pairs and −∞ otherwise. Again the logarithmic limsup is at most U_I(w,v) by §1, and its finite support matches that of the propagator.

Expand the finite product of local propagators. The logarithmic limsup of the global entry is at most U(i,j), the maximum sum of U_I along chronological sequences of boundary vertices. A maximizing sequence exists since there are finitely many possibilities and the global pair is reachable.

For a good interval and the prescribed incoming vertex v and outgoing vertex w, choose a maximizing SCC C for U_I(w,v)=lβ^+. Choose a dominant SCC D of A_I^−[C,C], with spectral abscissa β^−≥β^+−ε, and a vertex q∈D. There are walks in H from v to q and q to w. Realize the first in the first ηl and the second in the last ηl of the interval. Keep the vertex at q throughout the middle. At every interior t, D is strongly connected in the instantaneous graph of A(t) because its positive edges in A_I^− remain positive; thus D⊆C_q(t). By the same spectral-abscissa comparisons g_q(t)≥β^−. During the end windows the reward is at least −K per unit time. This produces a temporal path on I with integral at least U_I(w,v)−(ε+4Kη)l.

On a bad interval choose any temporal path joining the prescribed endpoints (it exists by the support definition), with integral at least −Kl=U_I−2Kl. Concatenate these finitely many paths; all jumps occur strictly inside their respective intervals, so the concatenation is an admissible temporal path on [a,b]. Its integral is at least U(i,j)−ε−6Kη. Consequently

    limsup_{T→∞} (1/T)log (Φ_T(b,a))_{ij} ≤ U(i,j) ≤ W(b,a)_{ij}+ε+6Kη.

Let ε,η→0. Together with §3 this proves the entrywise limit.

## 5. Spectral-radius asymptotics

Write W=W(1,0), and let K_T have entry exp(TW_{ij}) for finite weights and zero otherwise. The entry limits and the fixed support imply that for every δ>0, for sufficiently large T,

    e^{−δT} K_T ≤ Φ_T(1,0) ≤ e^{δT} K_T

entrywise. For the finite weighted directed graph of W let μ be its maximum cycle mean. Every vertex has a finite loop, so μ is finite. A maximizing simple cycle of length d implies ρ(K_T)^d≥exp(dTμ) by a diagonal entry of K_T^d.

Conversely subtract μ from each finite weight. All cycle weights are now nonpositive. Define p_i as the maximal shifted weight of a walk ending at i, starting anywhere, allowing length zero. This is finite because nonpositive cycles can be removed. Appending any arc gives p_i≥p_j+W_{ij}−μ. Diagonal similarity by diag(exp(Tp_i)) therefore bounds every entry of the transformed K_T by exp(Tμ). It follows that

    exp(Tμ) ≤ ρ(K_T) ≤ n exp(Tμ).

Spectral-radius monotonicity and the entry comparisons show lim T⁻¹logρ(Φ_T)=μ. This proves (1).

## 6. Consequences and scope

- The deterministic large-T question in the source's full Hypothesis 1 regularity class has a candidate exact answer for every fixed migration m>0, whether or not Hypothesis 3 is satisfied. The weight construction is finite-state but may involve measurable integrals and a supremum over finite temporal paths. The good/bad interval argument gives arbitrarily tight explicit upper and lower bounds from finite partitions.
- For constant seasons, H is constant in each season and the optimal reward equals the season length times the largest accessible SCC spectral abscissa; the finite seasonal theorem in the companion manuscript is recovered.
- If A(t) is irreducible at every continuity point, all g_v(t)=α(A(t)). The all-stay paths attain this integral on every diagonal; no path can exceed it. Formula (1) reduces to the standard irreducible slow-Floquet result.
- Using the instantaneous graph instead of the closure graph is not justified in general. For example, edges in both directions may be positive on a common dense open set and vanish on a positive-measure nowhere-dense closed set. Transfers can occur arbitrarily close to almost every point of the closed set, and the maximum block abscissa is accessible on arbitrarily short intervals even there. The Vitali argument accounts for precisely this issue.
- No stochastic extension or general fast-migration theorem is asserted. For the latter, rank changes of the conservative migration kernel can create different singular perturbation issues.

## Source and novelty notes

HAL-04523334v3, Hypothesis 1 and §4 (p.35): finite discontinuities and one-sided limits; large-period asymptotics without Hypothesis 3 identified as a major open direction. Theorem 7 in that manuscript establishes the special attracting-equilibrium formula. Carmona, *Asymptotic of the largest Floquet multiplier for cooperative matrices*, Ann. Fac. Sci. Toulouse 31 (2022), DOI 10.5802/afst.1716, treats continuous irreducible matrices. The cited elementary tools here—nonnegative Peano–Baker expansions, Perron–Frobenius, Lebesgue density/Vitali covering, and max-plus spectral limits—are standard; the closure-support variational formula and the interval argument are the candidate advance. Scoped searches for reducible slow cooperative Floquet limits on 2026-11-30 found the cited irreducible literature and finite switching asymptotics but no matching full regularity formula. Full later-literature comparison and two independent mathematical reviews remain pending; no verified-count increment.
