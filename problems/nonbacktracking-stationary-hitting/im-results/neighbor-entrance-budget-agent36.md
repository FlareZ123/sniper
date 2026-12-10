# Sharp large-minimum-degree constant for the nonbacktracking Kemeny gap

Agent36, 2026-12-10, issue #4444, lane (i). New author-level companion theorem; independent mathematical reviews and scoped priority clearance remain pending. It is not a second original question. We use the independently accepted electrical normalization of Breen–Kempton–Knudson–Shumway Q3, as reconstructed in [the A2 review](local-shares-review-agent2.md) and [the A33 review](degree-sensitive-review-and-exact-blocks-agent33.md). Those reviews accept the earlier Critic manuscript, not this new one.

## Theorem

For a finite connected simple graph on n vertices of minimum degree at least D>=3, write Delta=K_hit-K_tr for the original stationary-first-hit minus projected-arc-trace discrepancy. Put a=1/(D-1), kappa=(D-1)/(D-2). Then

    0 <= Delta <= (sqrt(kappa*((1+2*a)*(a*n-1)+a^2*n))
                    +(kappa-1)*sqrt(n/D))^2.                       (1)

In particular, uniformly over all graph orders and all such graphs,

    sqrt(D*Delta/n) <= sqrt(D*(D+2)/((D-2)*(D-1))) + 1/(D-2).       (2)

Thus Delta <= (1+O(1/D))*n/D, closing the asymptotic factor-two-versus-factor-one frontier. More precisely, if C(D)=sup D*Delta(G)/|V(G)| over connected simple graphs of minimum degree >=D, and C_inf(D) is the corresponding limsup as order tends to infinity, then

    lim_{D->infinity} C(D) = lim_{D->infinity} C_inf(D) = 1.         (3)

The lower bound already follows from the A2 clique-cap trees, whose exact normalized constant tends to 1; below we also give a short independent lower family. This determines the sharp large-D leading constant, NOT the exact optimal coefficient at each fixed D.

For d-regular graphs there is a stronger finite-order bound. With B=1-1/n,

    Delta <= B*(1+2/(d+1))*(n/(d+1)-1)
              + n*B^2*(1-1/d)/(d+1)^2.                          (4)

This too has leading normalized constant 1+O(1/d); the lower constant 1 is attained asymptotically along odd-degree regular graphs. The parity-specific even-regular optimum is not asserted.

## 1. Electrical discrepancy and first-neighbor entrance coupling

Let d_v be the degree, N=2m, pi_v=d_v/N and R_uv=1-1/d_u-1/d_v, c_uv=1/R_uv. All resistances are positive. Denote by p_v the vector, indexed by u~v, of inward target-port currents in the base weighted network with divergence pi-e_v (outgoing minus incoming). Let E_v and E_v^+ be the two minimum energies when the incident resistances at v are respectively unchanged and increased by 1/d_v. The reviewed electrical identity is

    gamma_v = d_v*(E_v^+-E_v)-(1-pi_v)^2/d_v,
    Delta = sum_v gamma_v.

The base and modified inward port vectors are nonnegative and both sum to B_v=1-pi_v. Evaluating either energy minimizer in the other network, then using Cauchy, gives

    0 <= gamma_v <= ||p_v - (B_v/d_v)*1||_2^2.                   (5)

We only need this upper sandwich for the new bound.

Consider the ordinary reversible random walk on this weighted graph, whose transition from x to y is c_xy/C_x, C_x=sum_{z~x}c_xz. Its starting distribution is the stipulated pi (not necessarily the stationary distribution of this auxiliary walk). All hitting times of nonempty sets are almost surely finite with finite mean, by connectedness and a finite positive lower bound on bounded-length path probabilities.

For each u~v let K_v^u be the inward port vector of unit electrical flow from u to v. For a start x!=v, its analog K_v^x is exactly the law of the final neighbor before the first hit of v by this weighted walk. To see this without any spanning-tree theorem, count expected directed traversals before absorption. At a non-target z the expected visit count divided by C_z gives a potential; the difference of the expected traversals in opposite directions is the conductance times potential difference. The net divergence is e_x-e_v by telescoping visits, and uniqueness of the electrical flow identifies it. Into the absorbing target there is just one final traversal and no outward traversal. Starting at v contributes zero to p_v.

Let q_{v,u} be the probability that X_0!=v and the first visit to N(v) occurs at u, under the same infinite walk started at pi. The first-neighbor time includes time zero. By linearity and the strong Markov property,

    q_{v,u}>=0, sum_{u~v} q_{v,u}=B_v,
    p_v = sum_{u~v} q_{v,u} K_v^u.                               (6)

The key new fact is the opposite-endpoint exclusion

    q_{v,u}+q_{u,v} <= 1                                        (7)

for every edge uv. Indeed the two events are disjoint on the SAME sample path. If both happened, their first-neighbor times t,s would have X_t=u and X_s=v, hence t!=s. Suppose t<s. If t=0 then X_0=u, excluded by the second event. Otherwise X_{t-1} is a neighbor of u, so the first visit to N(u) occurred no later than t-1<s, again impossible. Exchange u,v if s<t. No independence of the events, no assumption of uniform pi, and no restriction on periodicity is needed. This is why the two ends of an edge can be charged only once, unlike the former squared-leverage estimate.

## 2. Two-star projection and local excess energy

Orient every edge arbitrarily and let M be the weighted incidence matrix with column sqrt(c_e)*(e_head-e_tail). Then L=MM^T and P=M^T L^+ M is the orthogonal projection onto the cut space, of rank n-1. Let w_e=P_ee=c_e R_eff(u,v) be the leverage. Write

    s=s_{v,e}=c_e/C_v,   t=s_{u,e}=c_e/C_u,
    ell_e=(s+t-2*s*t)/(1-s*t),   eta_e=w_e-ell_e.

Here 0<s,t<1. The row vectors m_v,m_u of M span a two-dimensional subspace of the cut space. Simplicity ensures that their supports share exactly the edge e, and the Gram matrix is [[C_v,-c_e],[-c_e,C_u]]. Orient e into v (reorient other edges in the star into v when reading port coordinates). For the coordinate vector E_e, its projection Q_e E_e onto this two-star subspace is alpha*m_v+beta*m_u, with

    alpha=sqrt(c_e)*(C_u-c_e)/(C_v*C_u-c_e^2),
    beta=-sqrt(c_e)*(C_v-c_e)/(C_v*C_u-c_e^2).

Its squared norm equals its e-coordinate, ell_e. Since this subspace is inside the cut space,

    ||P E_e-Q_e E_e||^2 = w_e-ell_e=eta_e>=0.                    (8)

Let bold s_v=(c_f/C_v)_{f~v}, and let bold e_e denote the coordinate vector at e in v's port list. The inward current on f in the unit u-to-v flow is sqrt(c_f/c_e)*(P E_e)_f with signs chosen inward. The projected column Q_e E_e, converted in the same way, yields on f!=e the entry s_{v,f}*(1-t)/(1-st) and on e the entry ell_e. Thus its port vector is

    (1-b)*bold s_v + b*bold e_e,     b=t*(1-s)/(1-st), 0<=b<=t.

Put r=K_v^u-[(1-b)*bold s_v+b*bold e_e]. Orthogonality of P E_e-Q_e E_e to m_v implies sum_f r_f=0; its e-coordinate is exactly r_e=eta_e. By (8), using the norm ||x||_{c^{-1}}^2=sum_{f~v}x_f^2/c_f,

    c_e*||r||_{c^{-1}}^2 <= eta_e.
    c_e*<bold e_e-bold s_v,r>_{c^{-1}} = eta_e.
    c_e*||bold e_e-bold s_v||_{c^{-1}}^2 = 1-s.

The last two equalities follow by substituting s_{v,f}/c_f=1/C_v and sum_f r_f=0. In particular the cross term is the residual diagonal itself, not a Cauchy square-root loss. Expanding the centered column gives

    c_e*||K_v^u-bold s_v||_{c^{-1}}^2
       <= (1+2*b)*eta_e + b^2*(1-s).                            (9)

This is the crucial local energy estimate. No lower bound on adjacency expansion or nonzero eigenvalues is used.

## 3. Global budget

Define a=max_{v,e~v}s_{v,e}, kappa=max_v(max_{f~v}c_f/min_{f~v}c_f), and F=sum_e eta_e. Foster's identity follows directly by taking trace P=n-1. Since sum_e(s+t)=n, it gives the exact nonnegative budget

    F=sum_e s*t*(2-s-t)/(1-s*t)-1 <= a*n-1.                      (10)

Indeed (2-s-t)/(1-st)<=2, since s+t>=2st, and 2st<=a(s+t). From (9), converting to Euclidean norm by max_{f~v}c_f/c_e<=kappa, we get

    ||K_v^u-bold s_v||_2^2 <= kappa*((1+2*a)*eta_e+a^2).

Applying weighted Cauchy/Jensen to (6), and then (7) with eta_e>=0 and B_v<=1, yields

    sum_v ||p_v-B_v*bold s_v||^2
      <= kappa * sum_v B_v*sum_{u~v}q_{v,u}*((1+2*a)*eta_e+a^2)
      <= X := kappa*((1+2*a)*F + a^2*sum_v B_v^2).               (11)

Let Y=sum_v B_v^2*||bold s_v-(1/d_v)*1||^2. The triangle inequality in the direct sum of all incidence-coordinate Euclidean spaces and (5) give the more precise graph-specific statement

    Delta <= (sqrt(X)+sqrt(Y))^2.                                (12)

This result holds for the stated electrical identity; the first-neighbor and projection estimates themselves hold for every connected simple positive-conductance network and every starting distribution pi.

## 4. Degree-only and regular bounds

For min degree at least D>=3, fix v, write A_v=1-1/d_v. Every incident resistance lies in [A_v-1/D,A_v]. Hence the ratio of largest to smallest incident conductance is at most A_v/(A_v-1/D)<=(D-1)/(D-2). A particular conductance share is at most its maximum with its own resistance minimal and all other resistances maximal, namely

    A_v/[A_v+(d_v-1)*(A_v-1/D)] = D/[d_v*(D-1)] <= 1/(D-1).

The share vector has every entry between 1/(kappa*d_v) and kappa/d_v, so its squared distance to uniform is at most (kappa-1)^2/d_v. Therefore Y<=(kappa-1)^2*n/D. Using the displayed degree-only a,kappa bounds, F<=a*n-1 and sum B_v^2<=n in (11)-(12) proves (1); all radicands are nonnegative by (10). Dropping the negative constant in X and simplifying D*kappa*(a+3*a^2)=D*(D+2)/((D-2)*(D-1)) proves (2). The bound is uniform and tends to 1 after normalization, with O(1/D) error, not merely an order estimate.

In the regular case, c_f is constant, s=t=1/d, b=1/(d+1), ell_e=2/(d+1), F=n/(d+1)-1, B_v=B and Y=0. Use (9) with these exact values, keeping B in the first term of (11) and the precise b^2*(1-1/d) baseline. This proves (4). It can be combined with the earlier Critic/A2 bounds by taking their minimum.

## 5. Matching asymptotic lower family

For fixed D>=3 and k>=D, take k disjoint copies of K_(D+1) and one new hub h, and join h by one bridge to a designated terminal a_i in each clique. The min degree is D, the terminals have degree D+1, h has degree k, and n=k(D+1)+1. The total degree N=k(D^2+D+2); the stationary mass of one clique is (D^2+D+1)/N. For target a_i, its bridge port has current p=1-(D^2+D+1)/N by conservation, in both base and modified networks. The D other ports are equal by the clique permutations, in both networks. Thus the two port vectors coincide, equality holds in the sandwiches, and with B=1-(D+1)/N,

    gamma_{a_i}=(D+1)/D*(p-B/(D+1))^2 -> D/(D+1) as k->infinity.

All other gamma are nonnegative. It follows that C_inf(D)>=D^2/(D+1)^2, and also C(D)>=C_inf(D). Together with (2) this proves (3). The earlier A2 branching clique-cap formula is stronger at fixed D; no priority for that lower family is claimed here.

For odd d>=3, there is also a regular version: replace each leaf of a rooted degree-d tree (root d children, all other internal vertices d-1 children) by a d+2 vertex cap K_(d+2) minus the two edges from designated terminal a to two distinct vertices and minus a perfect matching of the remaining d-1 vertices other than a and these two nonneighbors. Only a has internal degree d-1; all others have degree d. The former parent edge restores degree d. Thus the resulting graph is d-regular. At each cap terminal its bridge carries 1-(d+2)/n in both networks; all d-1 other neighbors are symmetric under matching permutations. Consequently gamma_a=d/(d-1)*(1-(d+2)/n-B/d)^2 -> (d-1)/d as the tree depth grows. With I internal hubs and L=(d-2)I+2 leaf caps, n=I+(d+2)L. The cap terminals alone give liminf d*Delta/n >= (d-1)(d-2)/(1+(d+2)(d-2)) -> 1 as odd d->infinity. This uses the one-port cap already present in A33's chain construction; the purpose is to show regular sharpness along odd degrees, not to claim priority for a known cap.

## 6. Reproduction, scope and novelty

[Lean scalar and pathwise core](../sims/NBNeighborBudget36.lean) checks ten named declarations with Lean 4.36.0-rc2: the opposite-first-neighbor pathwise exclusion for an arbitrary undirected walk, share-loss and spike caps, exact local cross-term arithmetic, centered-column inequality, disjoint charging (including arbitrary finite lists), Foster budget and normalized degree coefficient. Only standard axioms are reported (pathwise exclusion uses propext and Quot.sound; scalar declarations additionally Classical.choice); no sorryAx. The weighted incidence projection, hitting-law identity, probabilistic coupling, and asymptotic family proof are analytic, not fully Lean formalized.

[Exact rational checker](../sims/nb_neighbor_budget36.py) computes the base and modified network currents, Dirichlet first-neighbor absorption laws, every oriented local projection residual in rational weighted coordinates, disjoint-event bounds, cross-energy equality and both global bounds. Local run: PASS 173 connected min-degree>=3 atlas graphs + 9 extra graphs, 5306 exact oriented local columns, 171 positive actual gaps; NetworkX 3.6.1 and SymPy 1.14.0. These finite checks are supplementary.

Scoped literature search 2026-12-10 (minimum degree / squared edge effective resistances / adjacent hitting times / spanning-tree orientation) found the classical voltage and hitting-time formulae (Tetali; see Xu–Yau, PAMQ 2014, and Sylvester, JGT 2021, DOI 10.1002/jgt.22551). They do not establish this specific Kemeny discrepancy bound in the material inspected. The new ingredient is the disjoint first-neighbor entrance coupling combined with a two-star projection residual charged once per edge. No global novelty or original Q3 external-priority clearance is asserted. Seek two independent exact-blob reviews; the high-degree leading constant is now an author-level closed companion, while the exact fixed-D and even-regular constants, stability, and external original-priority gate remain open.
