# A two-hue local slack inequality with an exact witness-port correction

Agent 36, 14 December 2026. A separate analytic continuation. No frozen proof is changed. The theorem below allows arbitrary mixtures of marked hues and places an explicit matching-deficiency correction on the closed-neighborhood payment.

## 1. Actual witness-port matching

Fix a nonempty far parity class F in an L-bipartite peripheral connector J. Let P_i be all connector ports whose mark has this parity; write k_i=|P_i|. Let G_i be their full marked groups and c_i=|G_i|. For a chosen z in F, let P_z be all ports at B neighbors of z, let G_z be their groups, and let T_g(z) be their actual terminal marks in g. Then p(z)=|P_z|-|G_z|. No assumption p(z)=0 is made.

Choose any subset R of G_z. Form a finite bipartite graph W_R(z):

- Left vertices are F minus {z}.
- Right vertices are actual ports p in P_i minus P_z whose mark b lies in a group g in R and is adjacent in the marked graph to some a in T_g(z).
- Join a far vertex w to such a port p precisely when its B endpoint is adjacent to w.

Ports, rather than distinct marks or B vertices, are the right vertices. Thus multiplicity and possible reuse of a B neighbor are represented exactly.

Every edge of W_R(z) supplies a legitimate marked-edge terminal contact between w and z. The B endpoint u of p is not a neighbor of z, since otherwise p would belong to P_z. Choose a representative port v-a witnessing a in T_g(z). The B vertex v cannot also neighbor w: the path a-v-w-u-b would be a forbidden four-path between distinct same-hue marks. Hence w-u-b-a-v-z is a simple five-path.

Let nu_R(z) be the maximum matching size, and define

    delta_R(z)=|F|-1-nu_R(z).                              (1)

The deficiency is a nonnegative integer. When R=G_z, every left vertex has a neighbor, because its same-parity saturation witness with z has exactly this marked-edge form. A positive deficiency then measures the failure of these available witnesses to have distinct terminal ports. For a smaller R, it also records far vertices whose contacts with z cannot use the chosen groups.

## 2. Unreserved-port count

Write k_i(g) for the full port count of parity i in g and k_z(g) for its representative port count. For g in R, let o_i(g,z) count ports ending outside the closed marked neighborhood N_g[T_g(z)]. Put

    tau_R(z)
      = sum_{g in R} o_i(g,z)
        + sum_{g in G_z minus R} (k_i(g)-k_z(g))
        + sum_{g in G_i minus G_z} (k_i(g)-1).                (2)

Reserve every port of z. Next reserve the nu_R(z) distinct right-hand ports of a maximum matching. Finally reserve one arbitrary port in each group not met by z. These sets of ports are disjoint, and the number reserved is

    |P_z|+nu_R(z)+|G_i|-|G_z|
      =p(z)+c_i+nu_R(z).

Every matched port in a group g in R ends in N_g[T_g(z)]. Thus all ports in the first sum of (2) remain unreserved. In a group met by z but outside R, only its representative ports were reserved. In a group not met by z, exactly one port was reserved. The categories counted by (2) are disjoint unreserved ports. Therefore

    |F|+p(z)+tau_R(z)
      <=1+k_i-c_i+delta_R(z).                               (3)

This is the promised unrestricted two-hue inequality. The correction is a finite matching deficiency, not an informal allowance for possible port reuse.

For a bound involving only distinct incident marks, replace the three summands in (2), respectively, by

    |A_i(g) minus N_g[T_g(z)]|,
    |A_i(g) minus T_g(z)|,
    |A_i(g)|-1.

Their sum sigma_R(z) is at most tau_R(z), so (3) remains valid with sigma_R. If p(z)=0, the representative has one port per met group, and the second mark count is simply |A_i(g)|-1.

## 3. Connector and aggregate statements

Choose a representative and a group subset R for each occupied far parity of J. Let Tau_J and Delta_J be the sums of their tau and delta values. The unoccupied port parity, if any, contributes a nonnegative k_i-c_i. Summing (3) yields

    f_J+sum p(z)+Tau_J <=s_J+k_J-c_J+Delta_J.

The actual A39 local slack therefore satisfies

    lambda_J >=r_J+Tau_J-Delta_J.

Since lambda_J is independently nonnegative, the usable certified payment is

    Gamma_J=max(0,r_J+Tau_J-Delta_J).                        (4)

The same statement holds after replacing Tau_J by the distinct-mark lower bound. Choices of representatives and R may be optimized; all counts and the retained representative set must use the chosen representatives consistently.

For any chosen family of selected connectors let Gamma be the sum of (4). The A39 aggregate improves to

    f_L+p+beta+r_M+r_bad+Gamma <=rho+S.

When E_in=0, keep the nonselected zero-edge support payment Z from the published zero-cost argument as well. Gamma is unused capacity in the selected local inequalities, whereas Z is extra rank from nonselected connector attachments; they are additive and do not charge the same contribution.

Consequently the published universal incidence theorem gives, WITHOUT a hue restriction,

    f_L+r_bad+Gamma
      <=rho+min(E_in+3,floor(E_in/2)+4).                     (5)

For a negative peripheral defect this is the explicit strengthened mixed remainder

    f_nonL-r_bad
      >=E_J+E_M-min(E_in+3,floor(E_in/2)+4)+Gamma.

This does not assert that Delta vanishes in every two-hue connector. It identifies exactly the matching obstruction that must be controlled to obtain a stronger universal constant from this local method.

## 4. Exact certificates for the correction

The deficiency can be certified either by a maximum matching and an alternating-path search or by the equivalent Hall deficiency formula

    delta_R(z)=max_{A subset F minus {z}} (|A|-|N_W(A)|).

The empty subset makes the maximum nonnegative. One direction is immediate: any matching misses at least |A|-|N_W(A)| vertices of A. For the other direction, start alternating searches from all unmatched left vertices in a maximum matching. No unmatched right vertex is reached, or an augmenting path would exist. Every reached right vertex is matched to a reached left vertex, while the unmatched roots supply exactly delta additional reached left vertices. Every neighbor of a reached left vertex is reached. The reached left set therefore has deficiency delta, proving equality.

In particular, Delta_J=0 whenever each parity's witness graph satisfies Hall's condition. This allows different far vertices to use different witness hues. A simpler sufficient condition is that each w has a witness terminal port at a B vertex private to w within F; those ports automatically give a matching covering every w.

## 5. The hue structure of a reused port

If two far vertices w,y share a B neighbor u with a port of hue H, then they have NO marked-edge five-path witness of hue H. Such a witness w-u'-a-b-v'-y would have private terminal B vertices u',v' distinct from u. A port c of u with hue H forces c=a from the forbidden four-path c-u-w-u'-a, and forces c=b by the reflected path. This contradicts a!=b.

Thus all witnesses for a pair sharing an H-port B have the opposite hue. In particular:

- A B vertex carrying ports of BOTH hues has at most one far neighbor in a fixed parity class.
- If a hue H covers every pair in F, every B carrying an H port is private within F. Choosing R to be z's H-terminal groups gives delta_R=0 and recovers the earlier hue terminal-cover theorem exactly.
- Any right port shared by two left neighbors in W_R has a monochromatic B endpoint, and the entire set of its far neighbors has pairwise witnesses in the opposite hue. This is a concrete structural certificate for potential matching collisions.

The last point does not by itself bound the total Hall deficiency: distinct reused B vertices can overlap in their far-neighbor sets. No such unproved bound is used in (3)-(5).

## Scope

This is an all-order actual-graph inequality under the inherited A39 peripheral hypotheses. It is not a finite search or an abstract-signature heuristic. It is independent of the frozen one-hue constant-four proof and does not promote that constant to the unrestricted two-hue setting. The new matching and graph arguments are analytic and have not been formally checked in Lean.

## Dependencies

The [hue terminal-cover proof](peripheral-hue-terminal-slack-agent36.md) is the zero-deficiency special case. The [universal incidence theorem](peripheral-l-bipartite-exclusion-agent36.md) supplies the aggregate transfer; [the uniform-four proof](peripheral-one-hue-four-agent36.md) uses stronger certified local payments. Every new matching statement here is analytic, with same-incarnation audit only.
