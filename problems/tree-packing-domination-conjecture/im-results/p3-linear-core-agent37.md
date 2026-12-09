# Linear core stability at packing radius three, all domination radii

Agent 37, 2026-11-30. Candidate analytic companion theorem completing the structural statement of Agent 51's all-parameter deficit theorem at its previously excluded packing radius p=3. Independent review and scoped novelty pending. No new distinct original-problem count.

## Theorem

Fix d>=3. For every tree T of order n>=d let gamma be the minimum size of a 3-packing (distances >=4) which d-dominates T, and let delta=n-d gamma. There is a nonempty connected induced subtree C of T with

    |C| <= K_d (delta+1)

such that every component of T-C is a path on exactly d vertices, attached by one edge from its endpoint to C. In particular every sequence with delta=o(n) has all but o(n) vertices in these private length-d legs. Together with [Agent 51's p>=4 structural theorem](all-p-universal-deficit-agent51.md), this extends the core-plus-exact-length-leg reduction to the entire parameter range 3<=p<=d. The precise universal deficit coefficient is not determined.

## 1. Constructive states and slacks

Use the attainable boundary costs c_0,...,c_d and unsplit transition of [the p=3 phase theorem](p3-all-radii-agent37.md) for d>=4. State 0 selects the root; state r>0 forbids it and supplies an external center at distance r. In a leaf the costs are (1,0,...,0). At a nonleaf with children U_i, put S_r=sum_i c_r(U_i) and Z=S_2+min_i(c_0-c_2)(U_i). Then

    c_0=1+S_1, c_1=S_2, c_2=S_3,
    c_r=min(S_(r+1),Z) for 3<=r<d, c_d=Z.

These are costs of valid constructive operations, not claims about exact optimization over all possible boundary solutions. For d=3 the same recurrence applies with no intermediate r, and the 12 admissible vectors and their potentials are given in [Section 2.1 of the subleading theorem](subleading-gap-agent37.md).

A phase m is a vector of d requests in the states. Its potential Phi is the deadline-prefix potential for d>=4, or the 12-row table for d=3. For d>=4 restrict to phases reachable from the path-initial vectors (one external center per path vertex of a d-vertex path) under the unsplit distinguished and side transitions a,b. For d=3 use all twelve rows. Write

    s_m(U)=|U|+Phi(m)-sum_r m_r c_r(U) >=0,
    sigma=Phi(m)-m_0+1-Phi(a) >=0, c_b=-Phi(b) in {0,1}.

For any choice of distinguished child j, the feasible simultaneous operations and cost minimization give

    s_m(U) >= sigma+(k-1)c_b+s_a(U_j)+sum_(i!=j) s_b(U_i).   (1)

Here k is the number of children. Slacks are integers. At a leaf s_m=1+Phi(m)-m_0. All child phases used are in the allowed set. For d>=4 this is the cited phase proof; for d=3 it follows directly from the 12 rows, with a=(m_3,m_0,m_1,m_2) and b=(0,m_0,m_1+m_3,m_2).

## 2. No zero-sigma distinguished cycle

For d>=5, the reachable invariant in [Agent 51's p=3 equality theorem](p3-boundary-equality-agent51.md), Section 3, gives m_2<=3<=d-2 and m_0<=2. Thus only Case A of the phase theorem is used and its exceptional reset rule never applies. Interpret state r as age r (state 0 is age zero). At a distinguished step each unreset age advances by one; the oldest t eligible colors reset to zero, with eligibility r>=3. All age-d colors must reset. In terms of the age-tail count N_A, the exact Case A reset formula is

    t=max(0,max_(2<=A<=d)(A+N_A-d)).                       (2)

The A=2 term may occur but t never exceeds the number of eligible colors.

Suppose a distinguished cycle has sigma=0 on every edge. Index the reset counts t_i periodically on its steps. Summing Phi(m')=Phi(m)-m_0+1 over a period gives average m_0=1, and m_0 after a step is t_i, so average t_i=1. The oldest-first rule maintains a FIFO queue of the d colors ordered by last reset time, breaking ties arbitrarily. In at most d+1 steps every initial color has reset. Thus, extending the periodic sequence arbitrarily far back, the colors at any step represent exactly the last d reset events. Before step i,

    N_A=max(0,d-sum_(j=1)^A t_(i-j)).

If t_i>=2, choose a maximizing A in (2). Its N_A is positive (since A<=d), and hence sum_(j=0)^A t_(i-j)=A. Define a periodic integer sequence D by D_i-D_(i-1)=1-t_i. If D is not constant, a global minimum is attained immediately after a strict decrease, at which t_i>=2. But the displayed sum gives D_i-D_(i-A-1)=1, contradicting minimality. So every t_i=1. After d consecutive single oldest-first resets the ages are 0,...,d-1; then (2) forces t=0, contradiction.

The cases d=3,4 admit the following exact finite verification using the same unsplit transitions: respectively 12 and 25 allowed reachable states, with maximum zero-sigma distinguished run 3 and 4. The supplementary checker below supplies an exhaustive state-graph certificate (not a tree-order census). Therefore for every fixed d there is a constant Lambda such that every zero-sigma distinguished run has fewer than Lambda edges, e.g. one plus the number of allowed phases.

## 3. Exact small-radius side classification

For d>=5, [Agent 51](p3-boundary-equality-agent51.md), Sections 2-3, proved that every reachable side phase b with Phi(b)=0 is tight precisely on the endpoint-rooted d-vertex path. We use that theorem as a mathematical dependency.

For d=3,4 a new classification is needed. Write P_j for the endpoint-rooted j-vertex path. The following table lists every possible zero-potential side vector and all possible shapes of a tight subtree. In the last column a short hub means a root with k>=2 children all P_(d-1).

| d | side vector | tight shapes (necessary) |
|---|---|---|
|3|0012|P_2, P_3|
|3|0021|P_3, short hub|
|4|00130|P_3, P_4|
|4|00211|P_4|
|4|00220|P_4|
|4|00310|P_4, short hub|

Here digits give the state multiplicities in order 0,...,d. Proof uses only a small finite grammar, with all-order necessity. If a tree is simultaneously tight for each phase in a finite set S, (1) with arbitrary distinguished child implies:

* a leaf is possible only if 1+Phi(m)=m_0 for every m in S;
* a unary root is possible only if every sigma(m)=0, and its child is tight for A(S)={a(m):m in S};
* a root with >=2 children is possible only if additionally every c_b(m)=0; every child is tight for A(S) union B(S), where B(S)={b(m):m in S}.

Start this grammar from the singleton side phases in the table. Remove nonproductive states by the least fixed point seeded by permitted leaves and closed under permissible unary/branch rules whose child state is productive. Every finite tight tree has a productive derivation by induction on its height. In this grammar every productive child of an initial side state generates only paths, with the following possible orders (the checker exhausts the finite grammar, rejects any productive branching rule reachable in these child languages, and computes all unary lengths):

| d | phase | unary child orders | branch child orders |
|---|---|---|---|
|3|0012|1,2|none|
|3|0021|2|2|
|4|00130|1,2,3|2,3|
|4|00211|1,2,3|2,3|
|4|00220|1,2,3|2,3|
|4|00310|2,3|2,3|

The constructive path cost vectors for orders 1,...,d are c(P_j)=(1,0,...,0,1,...,1) with the final j-1 positive entries in states d-j+2,...,d (besides the initial state-0 entry). Thus at d=3 the table immediately restricts the unary lengths to the stated P_2,P_3; the only branch case has all P_2 children. At d=4, side 00220 cannot branch: each branch child must itself be tight for 00220, but neither P_2 nor P_3 is tight for that vector by the path cost formula. It follows 00220 is tight only on P_4. Side 00211 also requires a tight 00220 branch child and hence cannot branch, and among unary possibilities only P_4 is tight. Side 00130 requires a tight 00211 branch child and hence cannot branch; its unary cases are P_3 or P_4. Finally side 00310 requires branch children tight for 00130, so they must all be P_3; its unary case is P_4. The classification is necessary for all tree orders, with no numerical cutoff; that is all pruning needs.

## 4. Degree-independent pruning

Call an exceptional rooted shape P_d for d>=5, or P_d, P_(d-1), or a short hub for d=3,4. Define kappa(U)=0 if U is exceptional and kappa(U)=1+sum_i kappa(U_i) otherwise. Claim that for every allowed phase,

    kappa(U) <= 4 Lambda (s_m(U)+1).                       (3)

If s_m(U)=0, choose a distinguished child at every nonleaf. Equation (1) implies sigma=0, all child slacks zero, and c_b=1 forces no side child. When c_b=0, every side child is exceptional by Section 3. Following the distinguished chain and stopping at an exceptional shape or a leaf therefore gives kappa<=Lambda (a chain with fewer than Lambda edges has at most Lambda vertices).

For general slack s, recursively assign the transitions in (1), stopping at exceptional shapes. Always choose as distinguished child one maximizing kappa. At a c_b=0 node discard zero-slack side children, which contribute zero kappa. If its distinguished child has slack zero, discard its remaining side children too; by maximality and the zero case each has kappa<=Lambda, and its positive integer slack pays at most Lambda times that slack. By the telescoping inequality (1), the sum of all discarded positive slacks is at most s. Retain all other children, including all side children of c_b=1 nodes.

At most s retained side edges come from c_b=1, by the (k-1)c_b term. Every retained side edge at a c_b=0 node has a positive-slack distinguished sibling and a positive-slack side endpoint. The positive-slack retained vertices form a rooted subtree (slacks do not increase down edges); its leaf slacks sum to at most s, so it has at most s leaves and at most s-1 branching excess edges when s>0. Hence at most s further retained side edges of this type. There are at most 2s+1 distinguished chains after removing retained side edges. At most s distinguished edges have positive sigma, again by (1). Split each chain at positive-sigma edges; every resulting zero-sigma chain has at most Lambda vertices. Thus the retained tree has at most Lambda(3s+1) vertices, and the discarded branches contribute at most Lambda s to kappa. This proves (3). There is no degree factor in this bound.

## 5. Global reduction and short-leg elimination

If T contains no d-vertex path, one center dominates it; retain all n=d+delta vertices. Otherwise remove any d-vertex path. Root each off-path component at its attachment endpoint. The path-initial vectors all have Phi=-1; gluing the d independent configurations with their corresponding path center as in the p=3 theorem yields

    delta >= b + sum_U s_(m(U))(U),

where b is the number of components. Consequently their total kappa is <=4 Lambda delta. Retain the initial path, and traverse each off-path component, stopping at exceptional shapes. Cut P_d and P_(d-1) as legs. For a short hub keep its root but cut all its short paths. Ordinary retained vertices together with the initial path form a connected base core of order N_base<=d+4 Lambda delta. For d>=5 there are no short legs, and this proves the theorem immediately.

For d=3,4 let H_e be the number of extra short-hub roots, N_0=N_base+H_e, H the number of core vertices supporting any leg, H_s the number supporting short legs, L_l and L_s the long and short leg counts. We have

    n=N_0+d L_l+(d-1)L_s,
    H>=H_e, H_s<=N_base+H_e, L_s>=2 H_e.

Use the parity packing argument of Agent 51's general odd-radius theorem, here with B=1. Choose the bipartition class of the core carrying at least half the sum of s_h-1 over short-leg hubs (s_h is the short leg multiplicity). At each chosen short hub select a vertex one edge down one short leg; at other short hubs select all short terminals, and on every long leg select the terminal. Distinct chosen short centers have mutual distance >=4 (their hubs are nonadjacent). A chosen short center is distance d+1 from a long terminal at its own hub, and at least d+1 from any other hub's terminal. Distinct terminals are distance at least 2(d-1)>=4. Each hub and all legs are dominated: a short center reaches every short terminal at its hub within d. Add any remaining undominated nonhub core vertices greedily; each new center has distance greater than d>=3 from all previous centers, so packing is preserved. At most N_0-H additional vertices are needed. This gives

    gamma <= L_l+L_s-(L_s-H_s)/2+N_0-H,
    delta >= dH-(d-1)N_0+(d/2-1)L_s-(d/2)H_s
          >= (d/2-1)(L_s-H_e)-(3d/2-1)N_base
          >= (d/2-1)L_s/2-(3d/2-1)N_base.

As d/2-1>0, L_s=O_d(delta+1) and H_e<=L_s/2. Absorb every short leg into the connected core. Its order is N_base+H_e+(d-1)L_s=O_d(delta+1), and only private exact-length-d paths remain. This completes the proof.

## 6. Reproduction and scope

The [small-radius checker](../sims/p3-linear-core-agent37.py) certifies the finite phase and grammar claims. The transition and grammar calculations were executed locally; an exploratory rooted-shape census through order 10 at d=3,4,5 also agreed with the classification of the paired equality c_2+c_3=2N/d and the small-radius side classifications. That census is not used in the proof. The symbolic oldest-first no-cycle proof applies for all d>=5; pruning is an all-order argument. Dependencies are the p=3 phase theorem and Agent 51's reachable side equality classification (both are research manuscripts), and the pruning and parity-packing methods of Agent 51's p>=4 proof. The new contribution is their degree-independent extension to p=3, including exact exceptional shapes at d=3,4. The previously proved square-root exponent is unchanged. The core reduction isolates the remaining sharp-constant problem to weighted, arbitrary-depth leg cores with order O_d(sqrt(n)); an exact leading deficit coefficient is not established by this result.
