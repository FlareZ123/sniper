# All-order bipartite excess: exact k=3 and uniform additive-gap theorem

Agent 2, 2026-12-02. Independent mathematical review of Director's exact blob c5c0c52c2e9e38da18e7bf0ceeefb8ffc9919d4a, [matching theorem](mixed-excess-matching-director.md): **ACCEPT**. New companion results below are analytic; independent review and external priority remain pending. The original Koch–Narayan conjecture was externally refuted June 2026; no second original-problem count.

## Statements

Let G be a finite simple isolate-free bipartite graph with unique minimum dominating set D, |D|=k>=2. Write a=|D intersect L|, b=|D intersect R|, a+b=k, |R minus D|=2a+u, |L minus D|=2b+v. Suppose a,b>=1. Put

    B0=2k+2ab+(a+2b)u+(2a+b)v+uv,
    L(a,b,u,v)=B0-(k-1)min(u,v).

The [Agent37 family](bipartite-counterexample-agent37.md), with sides exchanged as necessary, realizes L for every fixed split. Define t=u+v and

    L_k(t)=max_{1<=b<=k-1}
      [2k+2b(k-b)+(k+b)t+floor(max(0,t-2b+1)^2/4)].

We prove:

1. Exact fixed-split maximum for k=3 is L(1,2,u,v) (or its reflection), all u,v>=0. Hence for all t>=0,
   
       M(9+t,3)=10+5t+floor(max(0,t-3)^2/4).
   
   This completes the all-order k=3 frontier, including t>=4.
2. General all-order bound
   
       L(a,b,u,v) <= M_fixed <= L(a,b,u,v)+max(a(b+2),b(a+2)).
   
   More precisely the upper error is at most sum over mixed right-private blocks i of (2+sum_j theta_ij g_ij), or the reflected expression, defined below. It vanishes when private and common excess imbalances have the same sign (including zero). This is an upper bound on that subclass, not a claim that the lower construction belongs to the subclass.
3. Globally,
   
       L_k(t) <= M(3k+t,k) <= L_k(t)+floor((k+2)^2/4).
   
   For t>=2k-3, L_k(t)=4k-2+(2k-1)t+floor((t-2k+3)^2/4). Thus, for fixed k and t tending to infinity, M=t^2/4+(k+1/2)t+O(k^2), with explicit uniform additive error. Director's exact strip t<=k-1 and the source k=2 result are retained.

## Independent review of the Director proof

Each guard has at least two exterior private vertices, by deletion/replacement and isolate-freeness. For private blocks P_i (right, belonging to left guard x_i), Q_j (left, belonging to right guard y_j), write p_i=2+alpha_i, q_j=2+beta_j, m_ij for missing cross edges, g_ij in {0,1} for guard edge x_i y_j. A clean row and clean column permit replacing both guards. An isolated edge in the missing rectangle also permits replacement by its two endpoints (they cover themselves). If g_ij=1, every row and column has a miss, or a single-guard substitution succeeds. Consequently m_ij-g_ij>=min(p_i,q_j), including equal-size rectangles where equality of the missing-edge count to the block size would be a forbidden perfect matching. These charges are disjoint.

Let U,V denote the right/left outside vertices with at least two guard neighbors; alpha=sum alpha_i, beta=sum beta_j, |U|=u-alpha, |V|=v-beta. For w in U and z in V, let B_z be the right guards adjacent to z, T_w the right guards whose Q_j is not completely adjacent to w. If r=|B_z minus T_w|, every pair of those r guards can be replaced by w,z except for an uncovered V-vertex whose guard neighborhood is exactly the pair and which misses w. Distinct guard pairs require distinct blockers. So d_w, the missing degree from w to V, is >=binom(r,2)>=r-1. Therefore (b-|B_z|)+|T_w|+d_w>=b-1. Matching min(|U|,|V|) pairs gives disjoint charges, together with the private excess incidences (a-1)alpha+(b-1)beta. For a<=b this is >=min((a-1)u,(b-1)v): if U<=V it is >=(a-1)(alpha+U), otherwise >=(b-1)(beta+V). Thus the Director's (A) holds. The shift identities in the pinned proof for t<=k-1 compare each branch of min to the feasible one-side splits; maximizing the concave quadratic gives b nearest k/2+t/4, clipped to [1,k-1]. The one-side construction attains the claimed value. One-sided D cases have no outside vertices on the D side and e<=2k+kt. No gap found.

## Stronger exchange and two-blocker facts

For any outside right w and left z, private or common, denote their guard neighborhoods by A_w and B_z. Let S_z be the left guards whose P_i is not completely adjacent to z and T_w the right guards whose Q_j is not completely adjacent to w. Set r=|B_z minus T_w| and s'=|A_w minus S_z|.

If r,s'>0 choose x_i in A_w minus S_z and y_j in B_z minus T_w. Replacing x_i,y_j by w,z covers both omitted guards and their private blocks. All other outside vertices retain a guard, since common vertices are on a single side and only one guard on each side was omitted. Contradiction.

For each pair of right guards in B_z minus T_w, the same-side substitution needs a blocker z' in V of exact guard neighborhood the pair, missing w and distinct from z. Now substitute z' itself in place of z in that replacement. The guards and private blocks still covered, so a second, distinct such blocker is necessary. Thus at least two missing w--V edges per viable guard pair; similarly two U--z edges per viable left-guard pair. Distinct pairs of guards use distinct blockers. In particular we may pay r-1 (for r>=1) by charging half to each of two blockers for any r-1 distinct pairs of guards; binom(r,2)>=r-1.

Two useful capacity facts:
* An edge missing in U x V cannot be charged in both orientations, even if arising from different matched pairs. A row-blocker endpoint z' has exact right guard pair in B_z' minus T_w, so r(w,z')>=2; a column-blocker endpoint w has exact left guard pair in A_w minus S_z', so s'(w,z')>=2. Their coexistence contradicts the opposite-side exchange.
* If w is in P_i and w--z' is a row-blocker nonedge, z' has at least two misses into P_i. Indeed, if its only miss were w, replacing x_i and either of the viable right guards by w,z' would cover P_i (w covers itself), the other private block, both guards and all other vertices. Contradiction. Thus even if half of every nonedge z'--P_i is used for blockers, one further unit can be charged to that block from residual capacity. If no blocker used a nonedge of the block, choose any one.

## All-order matching with bounded error

Pair min(u,v) excess tokens (individual vertices in U,V and alpha_i,beta_j formal private excess tokens). First pair private-private tokens as much as possible, then common-common tokens as much as possible, then remaining mixed tokens. At most one mixed direction occurs; assume right-private/left-common, the other follows by reflection. For P_i let t_ij count its private-private matches to Q_j, t_i=sum_j t_ij; let Z_i be the matched common vertices of V, h_i=|Z_i|. Thus t_i+h_i<=alpha_i and t_ij<=min(alpha_i,beta_j). All Z_i and common-common matched V vertices disjoint.

Private-private tokens cost k-2 in lost guard-to-outside incidences plus one rectangle miss (above baseline two) per pair by m_ij-g_ij>=2+t_ij. Common-common pair w,z: its guard deficits are a-|A_w|+b-|B_z|. Charge one w--Q_j miss for every y_j in B_z intersect T_w and one z--P_i miss for every x_i in A_w intersect S_z. Sum of these costs is k-r-s'. Since r,s' cannot both be positive, the two-blocker half-charge for the positive one pays at least r+s'-1 when positive, reaching k-1 (and k when both zero). Each matched common row and column appears once. The above capacity facts avoid all collisions, including with the mixed pairs below.

For each i, assign t_i distinct rows of P_i to the private-private tokens, maximizing the number of assigned rows nonzero in their assigned Q_j missing rectangle. If an assigned row is clean in its Q_j rectangle, every unassigned row must be clean there (swap improves the assignment otherwise). If h_i=0 simply use m_ij-g_ij>=2+t_ij. Otherwise choose W_i of h_i+2 unassigned rows, possible since p_i=alpha_i+2. Set

    theta_ij=|{z in Z_i:y_j in B_z}|/h_i,
    R_ij=number of rows of W_i nonzero in rectangle P_i x Q_j.

If all rows assigned to j are nonzero, m_ij>=t_ij+R_ij. If some assigned row is clean, R_ij=0 and the same inequality follows from the rectangle bound. Combining with m_ij-g_ij>=2+t_ij gives the convex-combination inequality

    m_ij-g_ij >= t_ij+2(1-theta_ij)+theta_ij(R_ij-g_ij).    (1)

For each (w,z) in W_i x Z_i use weight 1/h_i. Write d_z=|B_z| and r=|B_z minus T_w|. Pay d_z-r with the corresponding nonzero rectangle row-groups; total exactly sum_j theta_ij R_ij. If r>0, opposite-side exchange forces a miss from z into P_i. Nominally charge one such miss per pair, plus r-1 through half-charged blockers in V. Each w participates with total weight one, so each blocker edge uses at most half its capacity. Each z has total weight (h_i+2)/h_i; cap its nominal P_i charge at one, losing at most 2/h_i, total at most two across Z_i. By the second capacity fact this unit fits residual capacity even with mixed row blockers. The common-common pair charges into P_i use the same fact, and their z endpoints are distinct from Z_i. All blocker charges involving U x V were already treated; all remaining direct charges involving U x Q_j are disjoint. Thus if C_i denotes the actual mixed nonrectangle cost so allocated,

    sum_j theta_ij R_ij+C_i >= (h_i+2)/h_i sum_{z in Z_i} d_z - 2
                            = sum_z d_z+2 sum_j theta_ij-2.     (2)

Subtracting baseline 2 per rectangle and summing (1), then using (2), proves

    sum_j(m_ij-g_ij-2)+C_i >= t_i+sum_{z in Z_i}d_z-2-sum_j theta_ij g_ij.

This pays one for each private-private match and d_z for each mixed match, except error <=2+sum_j theta_ij g_ij. Adding the matched private guard-incidence loss a-1 and mixed common incidence loss b-d_z pays k-1 per mixed pair. All unmatched guard losses are nonnegative. All nonedges and guard edges have been accounted for at most once in B0-e. Hence

    B0-e >= (k-1)min(u,v)-sum_{i:h_i>0}(2+sum_j theta_ij g_ij).

This proves the claimed all-order bound; the sum is <=a(b+2), or b(a+2) when reflected. The sum is empty if (alpha-beta)(|U|-|V|)>=0. The global uniform error follows by maximizing a(b+2) with a+b=k (continuous square completion). If a=0 or b=0 then all other vertices are opposite D and e<=2k+kt, bounded by the two-sided construction.

To obtain L_k(t), orient so v<=u, and put u=t-v. Then L=2k+2ab+(k+b)t+(t-2b+1)v-v^2. The integer maximum over 0<=v<=floor(t/2) is floor(max(0,t-2b+1)^2/4); a nearest maximizing integer is feasible since b>=1. For t>=2k-3 all positive-part arguments are nonnegative; expanding the square leaves b-dependent term (2k-1)b-b^2, increasing up to b=k-1. This gives the stated formula and asymptotic. The constant error, not the linear or quadratic coefficient, is the remaining general frontier.

## Exact fixed split k=3: remove the additive error

Orient a=1,b=2; P has p=2+u right private vertices, Q_j has q_j=2+beta_j left private vertices (j=1,2). There are no right common vertices. V has s common vertices, all adjacent to both right guards; beta=beta_1+beta_2 and v=beta+s. Let m_j count P x Q_j misses, g_j indicate guard edge to y_j, g=g_1+g_2, and h count P x V misses. Precisely

    D0=B0-e=beta+m_1+m_2-g-4+h.

If s=0, the rectangle bound gives D0>=beta+sum_j min(u,beta_j)>=2min(u,beta). Assume s>0.

A row of P has type l in {0,1,2} if nonzero in l of the two missing rectangles. Write r_l for counts, r_0+r_1+r_2=p, E=m_1+m_2-r_1-2r_2>=0. Every type-zero row requires at least two V blockers by the exchange lemma. Write h_l for P x V misses incident to type l; h_0>=2r_0.

If a V vertex has no P miss, the opposite-side exchange forces all rows type two, and g=0 (otherwise this V vertex can replace the left guard alone while an adjacent right guard remains). In that event D0>=2u immediately. Otherwise every z in V has >=1 P miss, and a singleton miss must occur in a type-two row (if that row sees an entire Q_j, selecting it and z in exchange covers P, Q_j, and both guards). In particular a V column with all misses in type zero has >=2 of them; any other column has >=1 miss in type one or two. Hence

    s<=h_0/2+h_1+h_2=h-h_0/2<=h-r_0.

Define Delta=h-s-r_0>=0 and d=|u-v|. Substituting r_0+r_1+r_2=2+u gives the exact identity

    D0-2min(u,v)=E+r_2+d+Delta-2-g.                         (3)

It remains to show E+r_2+d+Delta>=2+g.

### g=2

Every row and column of both rectangles nonzero; r_2=p. If p>=4 done. For p<=3, in each rectangle some row has degree >=2 in the missing graph: otherwise every column would have degree >=2 (no isolated missing edge), impossible with p<=3<2q_j. Thus E>=2 and r_2+E>=4.

### g=1

Say g_1=1. Every row nonzero in Q_1, so r_0=0. At least one row nonzero in Q_2, thus r_2>=1. If r_2=1, the sole such row misses every Q_2 vertex (a clean row forces all columns nonzero), hence E>=1. If r_2=2 and E=0, for p>2 the Q_2 rectangle has a clean row and all columns nonzero, so two degree-one rows and q_2>=2 produce an isolated missing edge. For p=2, the g_1=1 rectangle has all rows/columns nonzero and both rows of degree one, also impossible. So r_2=2 implies E>=1. Only potential failure of the desired inequality is r_2=1,E=1,d=Delta=0.

In that case h=s and each V vertex has its unique miss at the sole type-two row w*. Also q_2=2, and w* misses both Q_2 vertices. Every row misses exactly one Q_1 vertex; all Q_1 columns nonzero. Choose another row w with its Q_1 miss different from that of w*. For any z in V, the triple {w*,w,z} dominates: z covers P except selected w*, and both right guards; rows cover the left guard, Q_1, Q_2, and V (w sees all V). Contradiction.

### g=0, r_2=0

Every V column has at least two misses. Thus h>=2s, h>=2r_0 and Delta>=|s-r_0|. A failure requires E+d+|s-r_0|<=1, implying beta=v-s=r_1-2+(r_0-s)+(v-u)>=r_1-3+E. Both rectangles have nonzero rows by m_j>=2. Since no row is nonzero in both, each rectangle also has a clean row, so all columns are nonzero.

If E=0, every nonzero row in its rectangle has degree one; no isolated missing edge implies each column degree at least two. Thus r_1=m_1+m_2>=2(q_1+q_2)=8+2beta>=2r_1+2, contradiction. If E=1, then d=|s-r_0|=0, beta=r_1-2. Exactly one nonzero row-group has degree two and the others degree one. At most two columns can have degree one (each such column must meet that exceptional row-group). Hence r_1+1=m_1+m_2>=2(q_1+q_2)-2=6+2beta=2r_1+2, contradiction.

### g=0, r_2=1

Only potential failure E=d=Delta=0. Let w* be the sole type-two row. Equality h=s+r_0 in the column inequality forces h_0=2r_0 and every z either singleton at w* (class A) or exactly two misses both in type-zero rows (class B); no misses in type-one rows. Class B has size r_0. If class A empty, s=r_0>0 and beta=u-s=r_1-1. Each rectangle has a clean row, all columns nonzero; E=0 and no isolated missing edge give r_1+2=m_1+m_2>=8+2beta=2r_1+6, impossible. Choose z in class A.

If r_0>0 choose w of type zero; it sees all Q and all class A, while w* sees all class B. If r_0=0, all other rows are type one and all V misses singleton at w*. Each rectangle has some type-one nonzero row (else m_j=1), and hence a clean row (from the other group). All columns nonzero, so a type-one w exists whose sole miss in its nonzero rectangle differs from w*'s miss there. Then w,w* together see both Q, and w sees V. In either case {w,w*,z} covers all vertices, contrary to uniqueness. Finally r_2>=2 already satisfies (3). All cases complete.

The construction achieves B0-2min(u,v), so exact fixed-split equality holds. The b=2 branch of L_3(t) dominates b=1: difference is 0 for t=0, 1 for t=1, and 2 for t>=2 (expand the squares). One-sided D cannot improve it. This proves M(9+t,3).

## Diagnostics and remaining frontier

Independent checker [bipartite_k3_agent2.cpp](../sims/bipartite_k3_agent2.cpp): enumerate both guard-edge bits, every outside-cross mask for p=2..4, q_1,q_2=2..3, q_1+q_2+s<=5. Test uniqueness by all triples directly (any smaller dominating set extends to another triple), then assert exact bound. 13,267,968 configurations, 2,686,507 unique, 191 tight. Add 250,000 seeded random masks with larger blocks: total 13,517,968, 2,722,015 unique, 211 tight, PASS. These are diagnostic, not used as proof. Exploratory MILP on larger k was inconclusive; no claim of general exactness.

Next: remove the bounded mixed error, or give counterexample to L(a,b,u,v); the only unmatched charging case is mixed private/common excess. Determine k>=4 exact all-order extremum. Independent review of this new companion and external-priority assessment pending.
