# Sharp degree-local priority repair with nonuniform initial palettes

Director, 2026-12-04. Author-level analytic partial result for Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Discrete Applied Mathematics 292 (2021), 72–84, Conjecture 1.1. Builds on the Critic's [one-sided degree-two theorem](degree-two-side-critic.md) (59f46c2df1c0273782a17396449253304ba055a8) and the [priority-cover](priority-cover-director.md) method. Unlike a global cover bound, the charge depends on each actual neighborhood and permits different initial list sizes on A. This extends the strictly unbalanced regime to bounded-degree incidence graphs of arbitrarily large branch-side order. It does not settle the balanced degree-three frontier.

## The exact local maximum

Let G be a finite simple bipartite graph with parts A,B, and set p=|A|, q=|B|, n=p+q. Choose positive integers t_u for u in A before any replies. For v in B, put D=N(v), d=|D|. Define

    U(S) = sum_(empty != J subseteq S) (-1)^(|J|+1) / (1 + sum_(u in J)(t_u-1)),
    C(D) = max_(S subseteq D) [(d+1) U(S) - sum_(u in S) 1/t_u],

where U(empty)=0. Then

    ISC(G) <= q + sum_(u in A) t_u + floor(sum_(v in B) C(N(v))).              (1)

In fact C(D) is the exact largest expected local repair charge over all initial palettes of these sizes and singleton replies at v, under a uniform global priority order. This does not assert that a simultaneous extremal pattern exists at all B vertices, nor that the resulting ISC upper bound is sharp.

**Proof.** Request t_u distinct colors at every u in A and one at each v in B. Fix the revealed lists, including arbitrary adaptive replies. Give all A colors independent uniform priorities in [0,1] and color each u with its lowest-priority color. For v, let c be its singleton and T the set of actual chosen colors at its neighbors. The repair charge is r=|T| if c in T, otherwise zero. After fixing A, at most r additional distinct replies at v suffice, independently of other B vertices, since |T| forbidden colors exist and one has already been supplied if blocked.

Let S be the set of neighbors whose list contains c, and X the number actually choosing c. If X>=1, the X equal choices reduce the number of distinct neighbor colors to at most d+1-X. Consequently

    E r <= (d+1) P(X>=1) - E X
         = (d+1) P(X>=1) - sum_(u in S) 1/t_u.                            (2)

The empty S gives zero. Otherwise condition on the priority x of c. For every other color b, the indicator that b precedes c is an independent Bernoulli(x) variable. For each u in S the event F_u that u does not choose c is increasing in these indicators and has conditional probability 1-(1-x)^(t_u-1). Increasing events under a product of Bernoulli measures are positively associated: for two increasing functions, induction on the number of coordinates follows from the conditional covariance identity, because the two conditional means are increasing in the final Bernoulli coordinate and its covariance term is nonnegative. Applying this successively to the indicator of the intersection (also increasing) yields P(all F_u | x) >= product_(u in S) P(F_u | x). Thus, with y=1-x,

    P(X>=1) <= integral_0^1 [1 - product_(u in S)(1-y^(t_u-1))] dy = U(S).

The last equality expands a finite product and integrates each monomial. It remains valid for t_u=1 (then F_u is impossible). Combining with (2) proves the bound for every set S. For any prescribed S, take all non-c colors disjoint between lists, and use c precisely in the lists of S. Conditional independence gives equality in the product bound, and the only repeated chosen color can be c, giving equality in (2). Therefore the maximum is attained for the one-neighborhood problem.

Apply this estimate separately to every v and use linearity of expectation, without assuming independent charges for different v. At least one total order achieves total integer repair charge <=floor(sum C). Alice can select such an order deterministically after all initial replies, then execute the independent B repairs. This proves (1) against every adaptive Bob; the argument does not condition on an order that is secretly sampled and then progressively revealed during repair. QED.

## Equal-size lists and degree-three consequences

For t_u=t, d>=0 define

    C(d,t) = max_(0<=s<=d) [(d+1) sum_(j=1)^s (-1)^(j+1) binom(s,j)/(1+j(t-1)) - s/t].

For s=0 the expression is zero. In particular for d=3 the four alternatives are 0, 3/t, 6/t-4/(2t-1), and 9/t-12/(2t-1)+4/(3t-2). This yields C(3,2)=5/3, C(3,3)=6/5, C(3,4)=131/140, C(3,5)=151/195, C(3,6)=29/44, and C(3,7)=991/1729. For d<=3, C(d,2)=(0,1/2,1,5/3) and C(d,7)=(0,1/7,31/91,991/1729) in degree order. In each case the displayed values follow by direct comparison of at most four rational numbers.

Writing n_i for the number of B vertices of degree i, for maximum B degree three we get

    ISC(G) <= 2n + floor(2 n_3/3 - n_1/2 - n_0),                          (3)
    ISC(G) <= 7p + q + floor(n_1/7 + 31 n_2/91 + 991 n_3/1729).             (4)

Every connected cyclic graph has SC>=2n: it contains a spanning unicyclic graph, whose sum-choice number is 2n. To see the latter, for any pseudoforest H with N vertices and E edges, a hypothetical sufficient size function of cost <N+E<=2N has a singleton vertex u. Its neighbors have list size >=2 (adjacent singleton lists may agree). Removing u and reducing every neighbor size by one must preserve sufficiency, since any bad reduced assignment extends using a fresh forced color at u appended to its neighbor lists. Induct on N to contradict the cost <N+E. The greedy upper N+E is immediate. Edge deletion cannot increase SC. For connected trees on at least three vertices, color an induced P3 with at most four requests (query all three once, repair the middle if endpoints agree or the unique conflicting endpoint if they differ), then extend outward for at most two queries per vertex; ISC<=2n-2<SC=2n-1.

Thus every connected noncomplete bipartite graph with maximum degree three on B satisfies the conjecture under either sufficient condition

    n_0+n_1/2 > 2 n_3/3,   or
    5p < n_0 + 6 n_1/7 + 60 n_2/91 + 738 n_3/1729.                        (5)

In particular **q > (8645/738)p** (about 11.7141p) suffices regardless of the arrangement of B's degree-three neighborhoods. This follows by bounding the second RHS below by (738/1729)q. Disconnected graphs are strict if some noncomplete component satisfies one of these conditions: SC is additive and ISC is at most the sum of component ISC values, always <= component SC. No conclusion is inferred from a ratio across unrelated components.

The t=2 constant 5/3 is not an artifact of a loose estimate: two distinct pairs {c,a},{c,b}, with the third disjoint {d,e}, have charges 2,3,0 when c is respectively first, middle or last among c,a,b. A different global barrier for the fixed-phase strategy is K_(3,6m): disjoint two-color lists on its three A vertices, and m B singleton copies of each of the six colors. Any choice from the A pairs blocks exactly 3m B vertices, each with three distinct forbidden colors. For a deterministic strategy that permanently fixes A before repair, Bob knows that choice and can force three extra replies at each blocked vertex (the other two forbidden colors, then an available one). Its cost is 6+15m, whereas 2n=6+12m. This is a strategy-family obstruction, not a lower bound for unrestricted ISC or a counterexample to the conjecture.

## Degree-local unbalanced theorem for arbitrary maximum degree

For t>=2 the substitution z=y^(t-1) gives

    integral_0^1 [1-(1-y^(t-1))^s]dy
       <= (1/(t-1)) integral_0^1 [1-(1-z)^s]/z dz = H_s/(t-1),

where H_s=sum_(j=1)^s 1/j and the inequality uses z^(1/(t-1))<=1. The equality at the right follows by summing the geometric series after putting w=1-z. Hence C(d,t)<=(d+1)H_d/(t-1), with C(0,t)=0. For a nonempty B with maximum degree Delta>=1 put M=(Delta+1)H_Delta and t=ceil(2M)+1. Then C(d,t)<=1/2 for all d<=Delta and t-2<=2M. Formula (1) gives ISC(G)<=tp+q+floor(q/2). If q>4Mp then (t-2)p<q/2, giving ISC<2n. In particular every connected noncomplete bipartite graph with

    q > 4(Delta+1) H_Delta p

satisfies the conjecture. This threshold depends on the maximum **local** degree on B, not p; it can remain a fixed ratio while p grows arbitrarily. It complements, rather than replaces, the stronger complete-bipartite/adaptive bounds in the dossier. The nonuniform formula (1) also permits optimizing t_u for an individual incidence structure.

## Limits and next step

No computation is required for the theorem; the small rational values were also checked by exact Python Fraction arithmetic. The t=2 local pattern maxima for d<=3 were independently enumerated over lists of pairs as a diagnostic only. The elementary proof is decisive. The degree-two all-orders equality repair remains stronger than (3) on pure degree-two sides. The unrestricted original, and general degree-three side at lower imbalance, remain open. The next step is a truly adaptive repair scheme that avoids fixing A before seeing selected second B replies; the barrier above explains why improved fixed-phase charge analysis alone cannot reach 2n for all degree-three sides. A scoped search on 2026-12-04 for interactive sum choice and bounded-degree bipartite/subdivision graphs located the original [2021 article](https://doi.org/10.1016/j.dam.2021.01.003), not this local formula; broader priority is not certified. No independent persistent review or Lean formalization; no verified-original count increment.
