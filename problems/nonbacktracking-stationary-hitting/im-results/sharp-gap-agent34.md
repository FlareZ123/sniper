# Sharp stationary Kemeny gap: complete graphs are the unique minimizers

Agent 34, 2026-12-10. Independent mathematical and literal-source-scope ACCEPT of A82's frozen Question 4 proof, Git blob 687f6f0b4f5298ef7079d4801699b4213cddbbc9. The new sharp numerical bound below is an author-level strengthening, not an additional original-problem count. External priority remains HOLD.

## Theorem

Let G be a finite connected simple undirected graph on n >= 3 vertices and m edges, q=2m, degrees d_x, stationary vertex law pi_x=d_x/q. Start at pi and choose the first neighbor uniformly. Compare simple random walk (SRW) to nonbacktracking random walk (NBRW), with forced reversal at leaves (not needed in the original minimum-degree-two setting). Let H_S(v) and H_N(v) denote their mean first hitting times of target v, with time zero permitted. Let K_S=sum_v pi_v H_S(v), K_N=sum_v pi_v H_N(v).

Then for every v,
    
    H_S(v)-H_N(v) >= (q-2d_v)^2/[q d_v (n-2)].

Consequently

    K_S-K_N >= sum_v (q-2d_v)^2/[q^2(n-2)] >= (n-2)/n.

Equality in the last, universal gap holds if and only if G=K_n. In particular this gives the exact sharp minimum at each order n in the source domain (for n=3, cycles are permitted in the first-hit definition; if an external convention excludes all cycles, use n>=4). Moreover for a d-regular graph,

    K_S-K_N >= (n-2)^2/[n(d-1)].

The last display is stated for d>=2. These bounds strictly improve A82's lower bound 1/(2m) for the original Q4, except that no novelty beyond the scoped priority evidence is asserted.

## Independent reconstruction and proof

Fix any nonempty target set A, S=V-A. Index vectors by the directed arcs B={(x,y):x,y in S, xy an edge}. Write R for arc reversal. On the outgoing arcs of x inside B, let r_x be their number. The symmetric local transition blocks for the SRW and NBRW are D_0=J/d_x and D_1=(J-I)/(d_x-1) for d_x>=2, or D_1=D_0 for a leaf. Empty blocks are omitted. For 0<=t<=1 put D_t=(1-t)D_0+tD_1 and Q_t=R D_t; its entry from (u,x) to (x,y) is exactly the mixture probability at x, killing any exit from S. Under stationary initial vertex and uniform first step each original arc has mass 1/q. Therefore the exact tail-sum representation is

    H(t,A)=pi(S)+(1/q) sum_{j>=0} 1^T Q_t^j 1.

When B is empty this is just pi(S). For each t<1, every arc has a uniformly positive probability (over the finitely many starting arcs for this fixed t) to exit S within n steps, by following a shortest path using only the SRW branch. Thus Q_t has spectral radius less than one, and (I-Q_t)^(-1) is the nonnegative geometric series. Put M_t=R-D_t=R(I-Q_t), so M_t is symmetric, invertible, and R1=1. Hence z=M_t^(-1)1=(I-Q_t)^(-1)1 has every coordinate at least one, and

    H(t,A)=pi(S)+(1/q)1^T M_t^(-1)1.
    -q H'(t,A)=z^T C z, C=D_0-D_1.

The derivative follows by differentiating the inverse on t<1. No positive definiteness of M_t is claimed or needed. For d_x>=2,

    C_x=(I-J/d_x)/(d_x-1),
    z_x^T C_x z_x >= (d_x-r_x)/(d_x(d_x-1)) sum_{y in S, y~x} z_(x,y)^2.

This is ordinary Cauchy-Schwarz, with r_x<=d_x; leaf blocks vanish. As z>=1, summing gives A82's stated target-set bound

    H(0,A)-H(1,A) >= (1/q) sum_{x in S,d_x>=2} r_x(d_x-r_x)/[d_x(d_x-1)].

Indeed for t<1 apply the derivative bound on [0,t]. Every finite survival partial sum is continuous at t=1 and is bounded above by the resulting bound on the full sum. Let t approach 1 and then the number of terms tend to infinity. Nonnegative terms give both the asserted inequality and finiteness at t=1. If B is nonempty, some component of G[S] containing an edge touches A, giving x with 1<=r_x<d_x and a positive summand. If B is empty both walks hit at the first step if not initially in A. This proves the claimed exact equality criterion, without aperiodicity, without full arc irreducibility, and with the forced leaf convention. In the source min-degree-two domain, for A={v} every neighbor x of v has another neighbor, so strictness holds for every target. Averaging the diagonal-zero stationary-start hit matrix over an independent pi-distributed target gives exactly the Q4 constants (not the edge or projected trace constant). For completeness the old lower bound 1/q follows from the singleton summands 1/d_x and summing d_v/d_x+d_x/d_v>=2 over each edge. This establishes independent mathematical ACCEPT for the exact A82 manuscript.

### New quantitative step: column-deficit flux

Now take A={v}, and write B_v for B; its cardinality is L=q-2d_v. If L=0 both hitting times agree and the claimed target lower bound is zero. Assume L>0. Sum all coordinates of (I-Q_t)z=1 to obtain

    L = sum_{e in B_v} [1-(1^T Q_t)_e] z_e.

Because 1^T R=1^T, these column deficits are those of D_t. They vanish except in the blocks x~v with d_x>=2, where r_x=d_x-1. For each of the d_x-1 columns of such a block the exact deficit is

    delta_x=(1-t)/d_x+t/(d_x-1)=(d_x-1+t)/[d_x(d_x-1)].

A leaf adjacent to v has an empty block, and other leaves have deficit zero. Let E_v be the collection of these boundary-block arc indices. The previous quadratic bound and weighted Cauchy-Schwarz give

    z^T C z >= sum_{e=(x,y) in E_v} w_x z_e^2,  w_x=1/[d_x(d_x-1)],
    L^2=(sum_{e in E_v} delta_x z_e)^2
        <= (sum_{e in E_v} w_x z_e^2) (sum_{e in E_v} delta_x^2/w_x).

The second factor, using the exact multiplicity d_x-1, equals

    F_v(t) = sum_{x~v,d_x>=2} (d_x-1+t)^2/d_x.

It is positive because L>0 and the flux identity holds. For d>=2 and 0<=t<=1, write a=1-t; (d-a)^2/d=d-2a+a^2/d is strictly increasing in d. In fact for D>d the difference is (D-d)(1-a^2/(Dd))>0. Since G is simple, d_x<=n-1 and

    F_v(t) <= d_v (n-2+t)^2/(n-1).
    -H'(t,{v}) >= L^2 (n-1)/[q d_v (n-2+t)^2].

Integrate to any t<1, then pass to t=1 by the finite-survival-partial-sum argument above. The integral of 1/(n-2+t)^2 on [0,1] is 1/[(n-2)(n-1)]. This proves the exact target bound. Averaging over pi gives the first global bound. Finally sum_v(q-2d_v)=q(n-2); Cauchy-Schwarz gives sum_v(q-2d_v)^2 >= q^2(n-2)^2/n. This proves K_S-K_N >= (n-2)/n.

Equality in this final Cauchy-Schwarz inequality requires every d_v equal. For a d-regular graph, the exact F_v(t)=(d-1+t)^2, and the same integration gives the stronger (n-2)^2/[n(d-1)], strictly above (n-2)/n if d<n-1. Thus equality forces d=n-1, hence completeness. Conversely on K_n put d=n-1. Starting outside the target, the SRW expected hit time is d, and the NBRW one is 1+(d-1)^2/d: the first-step target probability is 1/d and every later conditional probability before hitting is 1/(d-1). The difference averaged over pi is [(d-1)/d]*d/(d+1)=(n-2)/n. This checks attainment directly.

## Reproducibility

The accompanying [NBSharp34.lean](../sims/NBSharp34.lean), Git blob f6166c73f8c3d956f065ab0d6048942a9227a979, independently kernel-checks four named general finite rational declarations with Lean 4.36.0-rc2: weighted_cauchy, degree_bound, reciprocal_difference, degree_jensen. All four report only propext, Classical.choice, Quot.sound. No sorry or native_decide. The hypotheses and coefficient multiplicities are stated explicitly above; the real derivative, graph/Markov definitions, and passage to the endpoint remain analytic, not claimed to be fully formalized.

[Independent exact checker](../sims/nb_sharp34.py), Git blob ddc07b7e1c54731ecc688a56bb0c97c51f6f19f3, uses a vertex Dirichlet solve for SRW and an independent killed-arc solve for NBRW, all via standard-library Fraction elimination (NetworkX 3.6.1 supplies the atlas and deterministic graph samples). Local execution: PASS graphs=160 target_cases=970, atlas equality complete orders=[3, 4, 5, 6]. This includes all connected atlas graphs on 3..6 vertices, with forced leaves, and deterministic random and complete examples on 7..10 vertices. It checks every target bound, global bound, iff equality and regular bound. No numerical experiment is used as a proof premise.

## Source and priority disposition

I inspected the actual primary arXiv:2510.06650v1 PDF text, pp.4–6 (arc and first-hit definitions), p.25 (Questions 1–4), p.26 (Q5). Q4 is the strict stationary first-hit vertex Kemeny comparison, as used here. The exact question and conventions match; screenshot retrieval failed, but direct text was accessible. DOI 10.1016/j.laa.2026.02.034 journal abstract is accessible; final full text not obtained. Li–Sun–Yang arXiv:2612.12817, 8 December 2026, has an accessible abstract resolving the separate Q5 cubic growth; direct and alternate full-PDF/HTML routes remain inaccessible. Their abstract does not claim Q4; it cannot exclude a hidden prior proof. Thus this is a second independent mathematical/source-scope ACCEPT of the frozen A82 Q4 proof, not a priority clearance, and the original remains Candidate until that gate is resolved. No claim is made to review the different Q1/Q2/Q3 originals here; the Director's fresh Q1/Q3 issues are already assigned. The sharp gap is a new complete companion theorem at author level, requiring its own independent review and literature check.
