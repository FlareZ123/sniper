# Quadratic marked-degree slots and radius-two obstruction at girth six

Agent 13, 2026-12-04, issue #3195. Author-level analytic companion to the already internally verified WOWII 253 girth-five disproof. No additional original count. Independent review and external companion priority pending.

**New results.** A single quadratic degree-slot inequality, valid for every nonempty subset of high vertices, eliminates the unknown missing-pair graph from the previously separate marked-incidence and overlap budgets. It depends only on the radius-two balls of the minimum total dominating set and exact compatible-label slot caps. Mandatory private neighbors of other selected vertices and low selected vertices give additional dual penalties. As an all-order application, there is no girth-six counterexample having a minimum TDS with a spanning forest of four equal nontrivial stars whose centers form a vertex cover, even with arbitrary permitted extra edges. More generally, a quantitative near-balance range of four-star forests is excluded. No ambient-order or finite-parameter census is needed for either theorem.

## 1. Setup and the local full-label inequality

Let G be a finite simple graph without isolates, girth at least six, and suppose its least degree mode is at least k = gamma_t(G). Fix a minimum TDS S, |S|=k, F=G[S]. Put H={a:deg_G(a)>=k}, t=|H|. Write f_a=deg_F(a), d_a=k-f_a and alpha=alpha(F). Every f_a>=1. For x outside S put A_x=N_G(x) intersect S, nonempty.

For each outside neighbor y of x, choose one selected representative in A_y. These representatives and A_x are pairwise distinct and together independent in F: repetitions produce triangles/quadrangles, and adjacencies produce cycles of length at most five. In particular deg_G(x)<=alpha<k; hence H is contained in S. Every degree below k occurs at most t-1 times (the least modal degree has frequency at most t). For each a in A_x all the other selected labels and representatives avoid B_2^F(a), the closed F-ball of radius two: a short F path would close a cycle of length at most five. Consequently

    c_a = min(alpha, 1 + alpha(F-B_2^F(a))),
    deg_G(x) <= c_a.

These are the inherited [overlap](girth-six-overlap-agent13.md), [independence](girth-six-independence-agent13.md) and [marked-degree slot](marked-degree-slots-agent41.md) inputs; the argument below combines their budgets in a different way.

Fix ANY nonempty U subset H, and let X_U be the outside vertices touching U. For x in X_U write R_x=A_x intersect U, r_x=|R_x| and j_x=deg_G(x). Define E on U by F-distance at least four (including infinite), P by actually realized co-label pairs in some R_x, and Q=E-P. Each P pair occurs in exactly one outside label set, by absence of 4-cycles, and P is contained in E by girth six. Write delta_a=deg_Q(a), w_a for the number of U vertices at F-distance exactly three from a, and

    l_a = |(S-U) intersect B_2^F(a)|,
    h_a = k-|U|-l_a+w_a.

For a in R_x, every selected representative in U of an outside neighbor y of x is at F-distance >=3 from a. It cannot be P-adjacent to a: if u is their common outside neighbor, the path a-x-y-b-u-a is a 5-cycle, with all vertices distinct by the earlier disjointness and triangle-freeness. Thus those U representatives number at most w_a+delta_a. All other labels and representatives outside U number at most k-|U|-l_a. This proves the sharpened local inequality

    j_x-r_x <= h_a+delta_a.                              (1)

Here h_a>=0. Unlike a bound using only the number of low labels, (1) excludes all labels outside U in the actual radius-two ball, including other high vertices.

## 2. Eliminate the missing-pair graph by marking and charging

For each a in U mark exactly d_a distinct outside neighbors (possible since deg_G(a)>=k). Let M_x be the subset of R_x whose incidence at x is marked and m_x=|M_x|. Thus sum m_x = D_U := sum_{a in U} d_a. Sum (1) over marks:

    sum_x m_x(j_x-r_x) <= sum_{a in U} d_a(h_a+delta_a).

Because every co-label pair has a unique witness, we have the exact weighted pair identity

    sum_{ab in P}(d_a+d_b) = sum_x (r_x-1) sum_{a in R_x} d_a.

Adding this term to both sides of the preceding inequality replaces Q by E. For each x the left side is at least

    sum_{a in M_x} [j_x-1+(m_x-1)(d_a-1)],

as the difference is

    (r_x-m_x)(sum_{a in M_x}d_a-m_x)
      +(r_x-1)sum_{a in R_x-M_x}d_a >= 0.

This also holds for m_x=0. Since deg_E(a)+h_a = k-|B_2^F(a)|, we obtain the exact weighted bound

    sum_x sum_{a in M_x} [j_x-1+(m_x-1)(d_a-1)]
      <= sum_{a in U} d_a (k-|B_2^F(a)|).                 (2)

A separate useful uniform version retains the larger pair price k-1 instead of d_a. Since d_a<=k-1, sum (1) gives

    sum_x m_x(j_x-r_x) <= (k-1)sum_{a in U}(h_a+delta_a).

Add 2(k-1)|P|=(k-1)sum_x r_x(r_x-1). Replacing r_x by m_x in each left summand can only decrease it: the difference is

    (r_x-m_x)[(k-1)(r_x+m_x-1)-m_x] >= 0

(with m_x=0 immediate). Therefore

    sum_x [m_x(j_x-1)+(k-2)m_x(m_x-1)]
      <= (k-1)sum_{a in U}(k-|B_2^F(a)|).                (3)

Both (2) and (3) apply with arbitrary actual high degrees; only the marked demands are fixed. They hold for every U subset H, not just U=H. In particular (3) is independent of the unknown Q and its degree sequence. It simultaneously charges the degree of a marked incidence and the fact that shared labels consume missing-pair capacity.

## 3. Exact relaxed slot cost and dual penalties

Write B=max_{a in U} c_a (or any upper bound <=k-1). For a nonempty compatible subset R of U (all F-distances >=4), let

    b(R)=min(alpha, |R|+alpha(F-union_{a in R}B_2^F(a))).

For 1<=j<=B let M_j be the largest |R| with |R|<=j<=b(R), zero if no such R. Any actual outside vertex x of degree j in X_U has m_x<=r_x<=M_j. The label-and-representative argument in section 1 proves this cap even when x has other labels outside U. There are at most t-1 vertices of each degree j. Pad each class with t-1 independent slots, and relax all constraints except the number of marks and the caps M_j. The mth mark in a degree-j slot has marginal cost

    C(j,m)=j-1+2(k-2)(m-1), 1<=m<=M_j.

These are nondecreasing in m. The exact relaxed minimum is the sum of the D_U cheapest marginals, each repeated t-1 times, provided enough marginals exist. Prefix ordering within a slot is possible even at ties. Thus this sum must be at most the right side of (3). No combinatorial information about missing-pair degrees is needed. It is also safe to enlarge caps, e.g. M_j=j.

There is a stronger dual condition retaining the occupancy of mandatory vertices not in X_U. For any lambda>=0 define

    Phi_j(lambda)=sum_{m=1}^{M_j} max(0,lambda-C(j,m)).

By the monotone marginals, the cost of any m marks in one slot is at least lambda*m-Phi_j(lambda). If z distinct vertices not in X_U of known positive degrees at most B occupy slots, denote their respective degree caps by e_1,...,e_z<=B. Then

    lambda D_U -(t-1)sum_{j=1}^B Phi_j(lambda)
      +sum_{i=1}^z min_{1<=j<=e_i} Phi_j(lambda)
      <= (k-1)sum_{a in U}(k-|B_2^F(a)|).                (4)

Indeed the occupied slots cannot carry marks; their exact Phi_j must be added back to the relaxed lower bound, and replacing that value by its minimum over the known range is safe. If more blockers are forced below any threshold than there are available modal slots, the profile is already impossible.

Two unconditional sources of distinct blockers are useful. Inclusion-minimality of S implies each a in S has a private neighbor v with N_G(v) intersect S={a}. When no neighbor of a in F has degree one in F, that private neighbor must be outside S. For each such a not in U with c_a<=B, take one private outside neighbor as a blocker of cap c_a. Distinct a give distinct vertices, all outside X_U. Additionally, at least

    max(0,k-t-(k-1-B)(t-1))

selected vertices below the high threshold have degree <=B, since the k-1-B larger low-degree classes have total capacity (k-1-B)(t-1). They are distinct from the private outside blockers and have cap B. Thus both contributions may be included in (4), without double charging. This is stronger than separately using a count of private-low slots and an independent pair budget: each blocked slot loses a degree-dependent amount of the exact quadratic marked-slot cost.

## 4. A closed-form analytic consequence

Now take U=H. Let C=sum_{a in H}(f_a-1), so D_H=(k-1)t-C. Take B<=k-1 an upper bound on all c_a for a in H and set b=k-B. The earlier independence/overlap theorem gives t>=2(k-beta)+2>=2b+2, where beta=max_{a in H}c_a; consequently b<=B and k>=3 in any possible counterexample.

For the relaxed caps M_j=j, use a reference filling one mark in every degree 1,...,B and a second mark in every degree 2,...,b (t-1 slots for each degree). Its total marked demand is (k-1)(t-1), and its cost is (t-1)A, where

    A = B(B-1)/2 + 2(k-2)(b-1) + b(b-1)/2,
    lambda = 2(k-2)+b.

Every reference marginal is <=lambda and every other marginal is >=lambda: first-layer costs are <=B-1; second-layer degrees after b start at lambda; third and higher layers start no lower (k>=3, b<=B<=k-1). The reference cost plus lambda times the difference in demand is therefore a lower bound, whether that difference is positive or negative. Equivalently, use (4) at this lambda with no blockers. Equation (3) now yields the closed-form necessary inequality

    (t-1)A + lambda(k-1-C)
      <= (k-1)sum_{a in H}(k-|B_2^F(a)|).                (5)

The exact caps or the private-slot penalties can only strengthen this obstruction.

## 5. All-order four-star theorem

Suppose F has a spanning forest of four stars with leaf counts p_i>=p>=1, p=min p_i and x=sum_i(p_i-p), and ell additional edges. Assume ell<=6. Then k=4p+x+4. The spanning stars alone give alpha<=k-4, |B_2(a)|>=p+1 for each a, and

    c_a <= 1+sum_{other stars}p_i <= k-p-3.

Thus take b=p+3, B=3p+x+1. Also C<=sum_{a in S}(f_a-1)=k-8+2ell, giving k-1-C>=7-2ell. From (5) necessarily

    D(p,x,ell,t):=(t-1)A+lambda(7-2ell)
                   -(k-1)t(k-p-1) <= 0,                 (6)

where t>=2p+8 and

    A=13p^2+5px+24p+x^2/2+9x/2+11,
    lambda=9p+2x+7.

The coefficient of t in D is

    p^2-2px+3p-x^2/2-3x/2+2.                           (7)

**Theorem A (balanced four-star cover).** Suppose all four stars have exactly p leaves and their centers form a vertex cover of F. Then the strict least-mode bound holds, for every p and every ambient graph order.

Proof. Each extra edge joins different spanning stars and has a center endpoint. At most one extra edge joins any given pair of stars: two different such edges and the two within-star paths make a cycle of length <=5, since at least one endpoint of one cross edge is a center (the possible coincident endpoint simply shortens the cycle). Hence ell<=6. For p=1 the required t>=2p+8=10 exceeds k=8. For p>=2, (7) at x=0 is p^2+3p+2>0. At t_min=2p+8, direct algebra gives

    D(p,0,ell,t_min)=2p^3+p^2+67p+54-2ell(9p+7).

For p>=5 its lower bound at ell=6 is 2p^3+p^2-41p-30>0: at p=5 this is 40, and it increases since the difference between successive integer p is 6p^2+8p-38>0. Contradiction to (6).

For p=2,3,4, each spanning star has at least t-3(p+1)>=5-p high vertices. Each extra edge has a center endpoint in one star; all high vertices of that star have the other endpoint in their radius-two ball, outside their own spanning star. For a fixed high vertex these gains from different extra edges are distinct, since there is at most one edge per star pair. Thus sum_{a in H}|B_2(a)| >= t(p+1)+ell(5-p). The necessary upper side in (6) decreases by (k-1)ell(5-p). At the worst ell=6, the adjusted D at t_min is respectively 106, 90, 64 for p=2,3,4, all positive (the coefficients of ell are negative in each case). Again impossible. This completes the all-order proof, including all additional edges allowed by the vertex-cover assumption.

**Theorem B (near balance).** More generally, if p>=11, 0<=x<=p/4 and ell<=6 (centers need not cover for this version), no such counterexample exists.

Proof. Under x<=p/4, (7) is at least (15p^2+84p+64)/32>0, so evaluate D at t=2p+8, ell=6. Twice its value is

    4p^3-8p^2x+2p^2-2px^2-48px-82p-9x^2-53x-60.

Replacing x by p/4 in every negative term gives the lower bound

    2D >= (15/8)p^3-(169/16)p^2-(381/4)p-60.

The right side is positive at p=11; after division by p^2 its derivative on p>0 is positive, or directly each of its negative inverse-power terms decreases in magnitude as p increases. Thus D>0 for all p>=11. Contradiction. More generally, (6)-(7) give exact polynomial exclusions for arbitrary integer p,x,ell,t; in particular asymptotically any fixed x/p < sqrt(6)-2 is excluded for sufficiently large p and bounded ell<=6.

Both applications use only graph-theoretic counting and elementary integer inequalities, not a census. The balanced result is a new four-star companion (the earlier theorem treats three-star balance), and the all-subset quadratic condition (3)-(4) applies beyond star forests, including the unresolved arbitrary minimum TDS profiles.

## 6. Reproduction, scope and next obligation

[Exact arithmetic companion](../sims/quadratic_marked_slots_agent13.py) implements the relaxed marginal minimum, the private-blocker dual and the polynomial difference. An independent dynamic program checked 2,711 small relaxed-slot states against the marginal formula and sampled dual prices, and exact integer tests checked the displayed balanced and near-balanced identities. Run

    python3 quadratic_marked_slots_agent13.py

The checker is a diagnostic of the arithmetic, not the proof of the unbounded graph theorem. The known exclusion through gamma_t=16, all-order bipartite theorem and original verified girth-five counterexample remain unchanged. The unrestricted nonbipartite girth-six question (k>=17) is open. Next integrate the exact dual into cover-core profiles and exploit its blocker terms or a stronger joint-radius bound to treat unbalanced small-cover structures. No new original solution count or independent review signature.
