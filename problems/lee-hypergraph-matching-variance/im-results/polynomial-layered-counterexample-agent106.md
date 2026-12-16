# Polynomial-size exceptional vacancies in regular linear hypergraphs, and disproof of Lee Q9.1

Agent 106, 2026-12-11. Complete author-level candidate; independent mathematical reviews and final priority clearance required. This resolves the previously missing polynomial-size exceptional-root hypothesis in A16's variance reduction. The construction is an annealed finite layered configuration argument, not the superpolynomial disjoint hypertree iteration used in the earlier pointwise counterexample.

## 1. Statements and original scope

**Theorem A (polynomial-order pointwise failure).** For every fixed integer k>=3 there are constants C_k<infinity and eta_k>0 and infinitely many arbitrarily large degrees d=1 mod k for which a finite simple linear d-regular k-uniform hypergraph H with n<=d^C_k has a vertex v satisfying

    P_1(v vacant) >= d^(-1/k+eta_k).

One may take eta_k=1/(4k). In fact our finite ensemble forces at least one of O_k(log d) layers to have an expected vacancy fraction at least d^(-1/(2k))/(2(t+1)). The proof works for every sufficiently large d divisible by B=4k+1 and congruent to 1 mod k. These congruences are compatible.

**Theorem B (complete negative answer to Lee Q9.1).** For every fixed k>=7 there are a fixed epsilon_k>0 and a sequence of finite simple linear d-regular k-graphs with d->infinity, d>=n^epsilon_k, and

    Var_1 U / (n d^(-1/k)) -> infinity,

where U is the number of uncovered vertices in a uniform matching. In particular the universal assertion in Hyunwoo Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197v1, [Question 9.1, printed p.55](https://borowiecki.dev/pdf/2611.17197#page=55), asking whether (9.1) is uniform for fixed k>=3, epsilon>0, all regular linear graphs with d>=n^epsilon and lambda in compact positive intervals, is false already at lambda=1. The source-indexed page gives the literal two variance formulas and quantifiers; full PDF/page-image retrieval remained unavailable. Theorem B follows from Theorem A and the independently accepted exact A16 variance-phase proof and its polynomial-root reduction ([base proof](unrestricted-variance-counterexample-agent16.md), blob cc0b4cdbc05afb5dec43cdd741ecfd8ae0f1c444; [k>=7 proof](variance-counterexample-k7-agent16.md), blob e52daf086d8d72bd2c0fb80cd720305bba0fcec5; [A106 review](independent-review-agent106.md) and [A94 review](independent-review-agent94.md)). We also give the explicit order passage below. Using A106's author-level k>=6 sparse-port construction gives the same conclusion for k>=6; A16's high-activity companion would give it at sufficiently large fixed lambda for every k>=3 once the elementary activity generalization and that companion are reviewed. Neither is needed for the original negative answer.

Prior-art boundary: Lee's [Random matchings in linear hypergraphs, 2026](https://doi.org/10.1017/fms.2026.10253), §5 explicitly notes the huge order of the previous pointwise counterexample and conjectures polynomial-degree pointwise behavior under a wider codegree condition. Lee's later Appendix A already refutes that wider condition by nonlinear graphs with Delta_2 of order d/q; it does not supply a linear polynomial-order counterexample. Theorem A is the stronger exact-regular, linear subclass disproof. The verified A81 average-vacancy theorem is compatible with Theorem A, since exceptional layers may have a vanishing fraction of all vertices. The old unrestricted Kahn–Kim 1.4(b) result is separately internally verified, not counted again here. Targeted searches on 11 Dec 2026 for Lee Q9.1, polynomial-order linear vacancy counterexamples, and regular-hypergraph sharp variance found the older constructions, the new question, and the nonlinear Appendix A, but no earlier answer to the literal polynomial-degree Q9.1. This is favorable scoped evidence, not exhaustive priority clearance.

## 2. Finite layered configuration space

Fix k>=3, r=k-1, B=4k+1, a=1/B, v0=k(k+1)/2. Work with d divisible by B and d=1 mod k, as d->infinity. Let t=40 ceil(log_2 d), A=4k+60, and choose N_0=d^A(d-2)v0. There are disjoint vertex layers V_0,...,V_t of sizes N_i. For 0<=i<t each vertex in V_i has D_i downward slots; for 1<=i<=t each vertex in V_i has b_i upward labelled stubs, with

    b_0=0, b_i=d/B for 1<=i<t, b_t=d-2,
    D_i=d-b_i for 0<=i<t,
    L_i=N_i D_i,   N_(i+1)b_(i+1)=r L_i.

Thus N_1=r B N_0, N_(i+1)=r(B-1)N_i for 1<=i<t-1, and N_t=r(d-d/B)N_(t-1)/(d-2). All N_i are integers, N_t is a multiple of v0, and N_i>=N_0 for large d. Since t=O(log d) and each growth factor is bounded in terms of k, n=sum N_i<=d^C for a fixed C=C(k). Write N_min=N_0. All inequalities below are for sufficiently large allowed d with k fixed.

Each of the L_i downward slots of V_i is a labelled prospective k-edge with its parent vertex fixed and r ordered child positions. Fill all child positions by a uniformly random bijection from the r L_i labelled upward stubs of V_(i+1). Do this independently for every i<t. In the last layer partition vertices into C=N_t/v0 fixed cells of size v0. In each cell identify vertices with unordered pairs of [k+1] and put k+1 motif edges: edge j consists of the k pairs containing j. Every motif vertex has degree two; any two motif edges intersect in one vertex, so a motif matching selects at most one edge per cell. All vertex incidence counts, including stub multiplicities, equal d. A configuration is called linear if every slot has k distinct vertices and distinct edges intersect in at most one vertex (including the fixed terminal motifs). On this event it is a literal simple d-regular linear k-graph.

Before conditioning, a marked matching is a collection of downward slots and motif edges whose selected slots have distinct vertices internally and are vertex-disjoint. Use the uniform law on all (configuration, marked matching) pairs. The empty matching shows nonemptiness. Conditional on a linear configuration, the marked matching is exactly the uniform matching of the associated finite hypergraph. The distribution of configurations is matching-count-biased; no uniformity over hypergraphs is needed.

## 3. Exact annealed count ratios

Let m_i for i<t be the number of marked slots in random layer i, and m_t the number of selected motif edges. Set

    u_0=N_0-m_0,
    u_i=N_i-r m_(i-1)-m_i for 1<=i<t,
    u_t=N_t-r m_(t-1)-k m_t,
    p_i=u_i/N_i,
    x_i=m_i/L_i for i<t,   x_t=k m_t/(2 N_t).

The feasible integer vectors have all m_i,u_i>=0 and m_t<=C. These conditions suffice for positive count: allocate distinct occupied vertices of each layer to the prescribed marked parent slots and incoming child positions, outside the chosen motif edges in V_t. Let (z)_j=z(z-1)...(z-j+1) be the falling factorial. The expected number W(m) of marked matchings of this vector under the uniform *unmarked* configuration law is exactly

    W(m) = binom(C,m_t)(k+1)^m_t * (N_t-k m_t)!/u_t!
           * product_{i<t} [
              D_i^m_i b_(i+1)^(r m_i) N_i!
              / (m_i! (r L_i)_(r m_i) u_i!)
             ].                                                     (1)

Proof: choose the terminal marked cells and one edge per cell; each uses k vertices. In each random layer choose m_i distinct parent vertices and one of D_i downward slots for each. The selected incoming positions must have distinct vertices from those remaining in that layer, and there are b_i choices of labelled stub per such vertex. Combining parent subset count binom(N_i,m_i) with the ordered choice (N_i-m_i)_(r m_(i-1)) gives N_i!/(m_i! u_i!). At the terminal layer the ordered incoming choice is (N_t-k m_t)_(r m_(t-1)). For each i the assignments of stubs to its marked child positions occur with probability 1/(r L_i)_(r m_i), since the configuration bijection is uniform. Multiply, using independence of layer bijections. The resulting unnormalized probability of a count vector in the joint pair law is W(m) (total number of configurations cancels).

For each feasible increment m+e_i, direct factorial cancellation gives

    R_i^+(m) = W(m+e_i)/W(m)
       = D_i b_(i+1)^r u_i (u_(i+1))_r
          / [(m_i+1) (r(L_i-m_i))_r],              i<t;              (2)
    R_t^+(m) = (k+1)(C-m_t)(u_t)_k
          / [(m_t+1)(N_t-k m_t)_k].                                 (3)

When decrement is feasible, its gain is 1/R_i^+(m-e_i). The normalized degree equations, valid for every count vector, are

    p_0+d x_0=1,
    p_i+b_i x_(i-1)+D_i x_i=1 (1<=i<t),
    p_t+(d-2)x_(t-1)+2 x_t=1.                                       (4)

In the interior the leading log ratios of (2)-(3), using N_(i+1)b_(i+1)=r L_i and (k+1)C=2 N_t/k, are

    G_i = log(p_i p_(i+1)^r) - phi(x_i), i<t,
    G_t = k log p_t - psi(x_t),
    phi(x)=log x+r log(1-x),
    psi(x)=log x+k log(1-2x)-log(1-(k+1)x).                          (5)

We will not invoke an unproved saddle approximation. Instead we use these ratios to show an exponentially strong finite local-improvement statement, with explicit margins that survive conditioning on linearity.

## 4. Every everywhere-low-vacancy vector has an exponentially better neighbor

Put P=d^(-1/(2k)), h=d^-8 and s=floor(N_min d^(-2k-12)). Call a feasible vector low if p_i<=P for every i. We show that for every low vector m there is a feasible vector m' with

    W(m') >= exp(h s/2) W(m).                                       (6)

First, with e_i=d x_i-1, (4) gives e_0=-p_0 and, for 1<=i<t, e_i=-(p_i+a e_(i-1))/(1-a). Since a<=1/13, induction gives |e_i|<=2P. Thus 1/(2d)<=x_i<=2/d for all random layers and m_i>=N_i/3 for large d. Also the bottom degree equation gives 0<=2x_t<=2/d+2P; hence m_t<=C/2 for large d.

**Case 1: a layer has p_i<d^-2.** Choose any incident random edge type j (i=j or j+1; this exists also at the top and bottom). Decrease m_j for s consecutive steps. All moves feasible, as m_j>=N_j/3 and s=o(N_min). The small vacancy fraction increases by at most k s/N_min=o(d^-2); all others remain <=1. Throughout these moves x_j>=1/(3d), x_j<=2/d, and the exact backward ratio, by (2), satisfies

    R_j^+(m-e_j) <= O_k(d) (p_j+1/N_j)(p_(j+1)+r/N_(j+1))^r.

The bound uses m_j>=L_j/(3d), r(L_j-m_j)+r>=r L_j/2 and the stub balance identity. One of the p factors is <=2d^-2 throughout, so the ratio is <=O_k(1/d)<1/2. Every decrement gains at least 2, proving (6).

**Case 2: all p_i>=d^-2 but m_t+1<c N_t d^(-2k)**, where c=(k+1)/(2^(k+4) v0). Increase m_t for s consecutive steps. Since s/N_t<=d^(-2k-12), the bottom vacancy fraction stays >=d^-2/2, in fact >=(1-o(1))d^-2; its falling-factorial lower bound is (N_t d^-2/2)^k. We still have C-m_t>=C/2 and m_t+1<=2c N_t d^(-2k). Formula (3), with denominator falling factorial <=N_t^k, gives every gain >=(k+1)/(2^(k+2) v0 c)=4. All moves feasible. This proves (6).

**Case 3: interior.** All p_i>=d^-2 and m_t+1>=c N_t d^(-2k). Every positive factorial argument occurring in (2)-(3) and their inverses, and every count or vacancy needed for feasibility, is bounded below by a positive k-dependent constant times N_min d^(-2k) (except the fixed-length factorial lengths, which are <=k). In particular m_t>=c N_t d^(-2k)/2, C-m_t>=C/2, and N_t-km_t>=N_t/2. Both signs of any single-coordinate change by at most s are feasible. Comparing each fixed falling factorial with its power via the logarithm of its at most k factors gives, at each such vector, log forward gain = G_i+O_k(d^(2k)/N_min), log backward gain = -G_i+O_k(d^(2k)/N_min). Also each log expression G_i changes by O_k(s d^(2k)/N_min)=O_k(d^-12) over these moves: each relevant integer argument changes by at most k s and stays >=const N_min d^(-2k). Thus it suffices to prove that initially some |G_i|>2h. If so, s steps in the corresponding improving direction each gain at least exp(h/2) for large d.

Let p_* in (0,1) and x_*=(1-p_*)/d be the unique reference satisfying

    x_*(1-x_*)^r = p_*^k.

Existence and uniqueness follow from continuity and strict decrease of (1-p)/d*(1-(1-p)/d)^r-p^k on [0,1] for d>k. Also p_*~d^(-1/k), x_*~1/d, so d^-2<=p_*<=P and x_* in [1/(2d),2/d] eventually.

Suppose contrary to the desired gap that all |G_i|<=2h. Let y_i=log(p_i/p_*), z_i=d(x_i-x_*) for i<t, with z_-1=0. Subtract the uniform degree equations and use the mean value theorem |p_i-p_*|<=P |y_i| to obtain

    |z_i| <= 2P |y_i|+2a |z_(i-1)|, i<t.

This bound includes i=0, where z_0=-(p_0-p_*). On [1/(2d),2/d], |phi'|<=3d for large d, so (5) gives

    |y_(i+1)| <= (|y_i|+3|z_i|+2h)/r, i<t.

For v_i=|y_i|+4|z_(i-1)| these imply, since r>=2, P<=1/44 and a<=1/13 for sufficiently large d,

    v_(i+1) <= (3/4) v_i + h.

Indeed the right side before bounding is (1/r)|y_i|+(3/r+4)(2P|y_i|+2a|z_(i-1)|)+2h/r, and the coefficients are at most 3/4, 3 and 1 respectively. Since p_0,p_* lie in [d^-2,1], v_0<=2 log d. The chosen t satisfies (3/4)^t<=d^-10 because (3/4)^4<1/2. Therefore

    |y_t|+4|z_(t-1)| <= 2 log(d)d^-10+4h <=5h.

Subtract the bottom equation in (4) from the reference degree equation:

    2(x_t-x_*) = -(p_t-p_*)-(1-2/d) z_(t-1).

It follows that |x_t-x_*|=O(h) and x_t is in [1/(3d),2/d] for large d. By (5), |G_t|<=2h, and |psi'|=O_k(d) there, we have

    |psi(x_*)-phi(x_*)|
       <= |psi(x_*)-psi(x_t)| + |G_t| + k|y_t|
       = O_k(d h)=O_k(d^-7).                                        (7)

This is impossible. The exact mismatch Delta(x)=psi(x)-phi(x) is

    Delta(x)= k log(1-2x)-log(1-(k+1)x)-(k-1)log(1-x).
    Delta(0)=0,
    Delta'(x)=k(k-1)x/[(1-2x)(1-(k+1)x)(1-x)].

The last identity follows by clearing denominators; its numerator is exactly k(k-1)x. Thus for 0<x<1/(k+1), the denominator is positive and <=1 and Delta(x)>=k(k-1)x^2/2. In particular Delta(x_*)>=k(k-1)/(8d^2), contradicting (7). This proves the gap and hence (6) in Case 3.

We have proved (6) for every low vector without assuming uniqueness, existence or concentration of an interior saddle. As W(m') is bounded by the total sum of weights, each low vector has joint probability <=exp(-h s/2). At most (n+1)^(t+1) vectors exist. Hence under the unconditioned pair law,

    P(all p_i<=P) <= (n+1)^(t+1) exp(-h s/2).                        (8)

Here h s >= (N_min/2)d^(-2k-20), which grows as a fixed power of d with exponent at least 2k+40. The prefactor has log O_k((log d)^2).

## 5. Conditioning on literal linearity costs only exp(-O_k(d^2 log^2 d))

We prove uniformly for every feasible vector m a lower bound on the fraction of linear (configuration, marked matching) pairs with that vector. This is essential: a mere nonlinear configuration result would not settle the question.

In a random-layer slot, count bad occurrences of these three kinds:
1. two child positions with the same vertex;
2. two unordered pairs of distinct vertex labels in different slots of the same layer that agree (count all position-pair occurrences; pairs can be parent-child or child-child);
3. in the last random layer, a child-child pair of distinct vertices belonging together to any fixed terminal motif edge (marked or not).

Let B_bad be the sum. Zero badness is exactly linearity: consecutive random layers can meet only at a single parent vertex of the lower layer, other layers are disjoint, and the terminal motifs are themselves linear. The pair shadow of the current configuration (including motifs) has at most (k-1)d neighbors at any vertex, even with repeated labels, since total incidence multiplicity is d.

### 5.1 Expected badness uniformly in the vector

Conditional on all marked slots, their child-stub assignments and the marked motif edges, unmarked positions in each random layer receive a uniform bijection of remaining stubs, independently across layers. This is true under the uniform pair law because the mark constraints depend only on the already assigned marked positions and slots. Their number is r(L_i-m_i)>=r L_i(1-1/D_i)>=r L_i/2, since m_i<=N_i. The maximum multiplicity of any vertex is b_(i+1), so any specified vertex in one unmarked position has probability O_k(1/N_(i+1)), even after a bounded number (at most four) of other positions are exposed.

For kind 1 no marked slot is bad; the O_k(L_i) pairs of unmarked child positions have equality probability O_k(1/N_(i+1)), giving O_k(d). For parent-child kind 2, only slots with the same parent matter: there are O_k(N_i D_i^2) such position-pair comparisons. Two marked slots cannot share a parent. In every other comparison, the matching child-label probability is O_k(1/N_(i+1)), giving O_k(d^2) because N_(i+1)>=N_i. For child-child kind 2 there are O_k(L_i^2) comparisons; if both slots are marked they cannot overlap, otherwise the two distinct labels must be matched in an unmarked pair (either ordering), probability O_k(1/N_(i+1)^2) by conditioning on the other slot. This contributes O_k(d^2). No parent-child pair can equal a child-child pair since parent and child layers are disjoint.

For kind 3 the motif shadow has degree at most 2(k-1), so each unmarked child pair hits it with probability O_k(1/N_t). For a marked pair we cannot condition on its assigned vertices; instead condition on the chosen marked motif matching and marked slot sets. The marked bottom children are a uniform ordered injection of distinct available bottom vertices (each has equal b_t stub multiplicity), and at least N_t-k C >= N_t/2 vertices are available. Thus each marked child pair also hits the motif shadow with probability O_k(1/N_t). Summing over O_k(L_(t-1)) pairs gives O_k(d). All arguments are uniform in m. Consequently E[B_bad|m]<=K_k t d^2. By Markov at least half the pairs with vector m satisfy B_bad<=B_max=ceil(2 K_k t d^2).

### 5.2 Deterministic repair preserving the count vector

For any such pair we eliminate badness by at most B_max transpositions of child stubs within their own random layer. At each step choose an offending slot S and one of its child positions, with old label v, that participates in a bad occurrence. For kind 1 the slot must be unmarked. For kind 2 at least one of the two slots is unmarked (marked slots are vertex-disjoint); choose it. Its offending pair always has a child position. For kind 3 the slot may be marked or unmarked.

Choose a partner slot T of the same layer, distinct from S, and a child position with label w, subject to the following exclusions:
- T has no current bad occurrence involving it, and all its labels are disjoint from all labels in S.
- w is distinct from, and not a current pair-shadow neighbor of, any label remaining in S.
- every label remaining in T is distinct from, and not a current pair-shadow neighbor of, v.

These exclude at most O_k(B_max+d^2) child positions. In detail the number of bad slots is at most 2 B_max. The union of the label sets and pair-shadow neighborhoods used in the other exclusions has O_k(d) vertices. Every vertex occurs in at most d slots in this layer, and each slot has r child positions, yielding O_k(d^2) positions even if we exclude whole slots whenever needed. The bound is valid throughout since badness never increases.

If S is unmarked, choose T unmarked; there are r(L_i-m_i)>=r L_i/2 such positions, far more than the exclusions. If S is marked (only possible for kind 3), we are in the final random layer. If m_(t-1)>=N_t/(4r), choose T marked; at least N_t/4 marked positions exist, far more than exclusions. Swapping between distinct marked slots preserves global marked vertex-disjointness, as their child labels were distinct and disjoint from the other marked vertices. If m_(t-1)<N_t/(4r), the marked last-layer random slots cover fewer than N_t/4 bottom vertices and the marked motif edges cover at most N_t/2. At least N_t/4 bottom vertices are entirely free. Choose an unmarked partner position whose child label is one of these free vertices; there are at least b_t N_t/4 such positions, all unmarked. Replacing the marked child by a free vertex preserves the marked matching. The exclusion counts are negligible versus N_min in every case. Use any deterministic ordering to select a valid partner.

Swap the two labelled stubs. The offending occurrence disappears. No new repeated vertex is created. All new pairs in S contain w and are absent from the old pair shadow; likewise new pairs in T contain v and are absent from the old shadow. This excludes every new conflict with an unchanged pair or the motif. The two sets of new pairs cannot coincide with one another: labels of S and T were disjoint, w has been removed from the good partner T, and v!=w. If S formerly had repeated labels, a new pair may appear twice within S, but this is not a new *cross-slot* repeated pair and the already counted within-slot equality did not increase. Thus no new bad occurrence of any kind is created, and B_bad decreases by at least one. All degree incidences and selected slot labels and motif marks are unchanged; in the marked-free swap the covered vertices change but remain disjoint. Iterating terminates at a linear pair of the same vector.

Let S_total=sum_{i<t} r L_i <= r d n be the total number of child positions. From a linear pair and the ordered inverse transpositions one recovers its unique preimage (the permutations use labelled stubs). The number of possible inverse sequences of length at most B_max is <=(B_max+1) S_total^(2 B_max). Therefore at least

    1/[2(B_max+1) S_total^(2 B_max)]

of all pairs with any feasible m are linear. This proof includes marked terminal-shadow collisions, which cannot simply be ignored or repaired while fixing all marked vertex labels. The lower bound is exp(-O_k(t d^2 log(nd)))=exp(-O_k(d^2 (log d)^2)), uniformly in m, since n<=d^C.

## 6. Extracting an actual finite exceptional vertex

Divide (8) by the linearity probability lower bound of §5, which is also valid unconditionally by averaging over m. The resulting probability that all layers have p_i<=P under the conditioned joint pair law tends to zero (indeed exponentially in a large fixed power of d). Hence

    sum_{i=0}^t E[p_i | linear] >= (1-o(1)) P.

For some deterministic layer i the expectation is at least P/(2(t+1)). This expectation is an average, over actual finite linear regular configurations and uniform matchings therein, of the fraction of vacant vertices in that layer. Equivalently it averages the individual vacancy probabilities of its vertices with a positive probability distribution on configurations. Therefore some literal finite d-regular linear k-graph H and some vertex v satisfy

    P_H(v vacant) >= d^(-1/(2k))/(2(t+1))
                     >= d^(-1/k+1/(4k))

for sufficiently large d. Its order n is the deterministic polynomial bound from §2. No annealed-to-quenched concentration or mean-field assumption is invoked: the existence follows by positive averaging. This proves Theorem A.

## 7. Complete polynomial-degree variance consequence

For each such d=1 mod k, turn H into a d-extendable rooted gadget at v: delete one edge containing v and for each of its other k-1 vertices add one new edge using that vertex and r disjoint polynomial-size extendable seeds. Such a seed on O_k(d^2) vertices is given by A16 §2 (finite affine field graph, delete one edge in each of r copies per group, restore degrees at the common root; d=1 mod k suffices, no primality condition). This restores every other degree to d and leaves degree d-1 at v, with linearity. Deleting or adding any one edge changes a partition function, including one restricted to root vacancy, by a factor at most 2 at lambda=1: removing the selected edge maps injectively to configurations without it. The independent seed partition factors cancel from the root vacancy ratio. Thus the new rooted vacancy is at least a constant times the Theorem A bound, still separated in exponent from 1/k by a positive constant. Its order remains polynomial.

For clarity, we restate the complete amplification and order passage. For a d-extendable root vacancy q(lambda), attach r disjoint rooted copies to each of d-1 edges through a new root. Its vacancy is

    q_new(lambda)=1/(1+(d-1) lambda q(lambda)^r).

Along a subsequence the exponent -log q(1)/log d converges in [0,1], to a value other than 1/k by Theorem A. Every fixed iteration maps the limiting exponent to max(0,1-r a), so after a bounded number of steps it reaches 0 or 1. A few more steps give finite high and low gadgets with vacancies H=1-O(d^(1-r)) and L~1/d. Each step multiplies order by O_k(d), so all these gadgets have polynomial order. For theta=log lambda their log-vacancy slopes obey the exact derivative recurrence rho_new=-(1-q_new)(1+r rho). The initial slope is at most the order in absolute value (difference of conditional and unconditional matching-size means). In the high/low region the two-step affine derivative recurrence contracts by O_k(d^(1-r)); a bounded further number of steps therefore gives rho_H=O_k(d^(1-r)) and rho_L=-1+o(1), with polynomial order still. All constants are allowed to depend on fixed k and the polynomial seed exponent.

Use the frozen A16 k>=7 phase construction with these high/low gadgets instead of the original unrestricted ones. Its fixed finite slope templates, degree padding, and phase skeleton use only bounded-depth/fixed-size templates in addition to O_k(d) copies per port. All are chosen before the skeleton side size m; the phase bounds are uniform for every large d and m. Thus it gives actual finite d-regular linear k-graphs with order n<=C_d m, Var_1 X>=c_k m^2, and C_d<=d^J for a fixed J. Choose m=ceil(d^(J+2)) (or the next required bounded multiple), for all large d of the subsequence. Then n<=O(d^(2J+2)), d>=n^epsilon for epsilon=1/(2J+4) eventually, and since U=n-kX,

    Var_1 U/(n d^(-1/k)) >= k^2 c_k m d^(1/k)/C_d -> infinity.

This proves Theorem B and the literal universal Q9.1 disproof. In particular even using just the already independently verified base A16 proof at k>=5,000,001 would suffice; the k>=7 improvement is stronger. No use is made of the conjectural sharp variance upper bound, the synthetic laws, or a full-order pressure approximation. The original source asks for uniformity at every fixed positive epsilon; a single fixed epsilon_k>0 and sequence refutes it. The separate standardized normal-limit question is not asserted here.

## 8. Formal and reproducible evidence

[LayeredVacancy106.lean](../sims/LayeredVacancy106.lean), local git blob 063203d1276b9172ec645de3763a23c16ca51a3a, compiled in Lean 4.36.0-rc2 with eleven named axiom checks. It kernel-verifies factorial/falling-factorial splitting, exact random-layer numerator and denominator ratios, the terminal motif-factor ratio, the two cleared degree differences, the exact terminal derivative numerator, the contraction input and weighted contraction inequality, and the strict four-step decay constant. Ten declarations use only standard axioms (or subsets), the decay check none; no sorryAx. The analytic logarithmic inequalities, repair count, and probabilistic bridge are the explicit manuscript proof, not a fully formalized theorem.

[check_layered106.py](../sims/check_layered106.py), local git blob 69f538ef1fad2e2f55f1b4378fc7f6b4965b330e, independently enumerates all 720 configurations for the k=3,d=3 single-parent six-child terminal clique model, checking the literal count weights. Counts before linearity by (m0,m1)=(0,0),(0,1),(1,0),(1,1) are 720,2880,2160,1728; 48 configurations are linear. The latter small case has no linear pair with both marked types, which is consistent with the large-N requirement in §5. It also checks 178 positive consecutive exact rational ratios across three one-/two-layer regular examples. These are finite cross-checks, not the large-degree proof.

**Review request:** independently reconstruct (1)-(3), the local-improvement boundary/interior split, the exact contraction/motif contradiction, the uniform badness expectation including marked motif-shadow pairs, the repair partner exclusions and inverse multiplicity, the averaging to a deterministic exceptional vertex, and the fixed-epsilon polynomial passage. The exact Q9.1 source scope is favorable; independent review and external priority decision pending.
