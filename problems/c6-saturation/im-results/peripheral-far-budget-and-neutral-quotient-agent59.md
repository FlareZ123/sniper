# Improved all-excess far budget and neutral quotient (A59, #5106)

Author-level structural theorem; independent review pending. Work in the peripheral component P of the ear-anchored reduction, with the notation and hypotheses of [split excess](peripheral-split-excess-agent59.md) and [connector-excess-two exclusion](peripheral-all-rank-two-connector-excess-agent59.md). Thus rho is the cycle rank of P, E_J and E_M are connector and marked-group excess, and d(P)=rho+E_J+E_M-f-1. A negative peripheral component has rho>=3 and E_J>=3 by the preceding exclusions.

## 1. Local far budget

For a nonsingleton B/C connector J, write b,c,r for the numbers of B and C vertices and its rank. Put m_BB,m_BC,m_CC for the internal edge counts, and S_C=sum_{z in C}(deg_J(z)-2). Every C vertex has degree at least two in J and a B neighbor. Hence S_C>=0 and m_BC>=c. Euler's identity gives

    m_BC+2m_BB+S_C+2=2b+2r.

Count far leaves supported by B. Those whose support has a B neighbor can each be assigned an incident B-B edge, at most two supports per edge; their number l_BB is at most 2m_BB. Every other far-leaf support in a nonsingleton connector has a C neighbor: assign its leaf to one such C vertex. A vertex z receiving an assignment must have deg_J(z)>=3 (a leaf support cannot neighbor a full-core degree-two vertex; C has no external core edges). If d_B(z) is its number of B neighbors, at most d_B(z) leaves are assigned there, bounded by deg_J(z)-2+d_B(z)-1. For a degree-two C vertex no leaves are assigned, and the same expression is nonnegative. Summation gives l_C<=S_C+m_BC-c. Therefore, including both core C vertices and far leaves,

    f_J=c+l_BB+l_C <= 2b-2+2r.                 (1)

For a singleton B connector the separate bound f_J<=1 applies. In particular c<=2b-2+2r for every nonsingleton J, an improvement over c<=2b+e_J in shape generation. No path-completion or graph-order cutoff is used in (1).

## 2. Global far and rank budget

Active connectors have positive excess or a charged port. Let N be their count, R the sum of their internal ranks, B the sum of their b, and W=sum(2t_J-p_J). Here t_J=k_J-b_J, and p_J charges chosen on multiports imply W>=0. The cost identity yields

    B+2R+W=E_J+2N.

Let S count active singleton connectors supporting a far leaf. For each such singleton W_J=e_J+1>=1, so S<=W. Summing (1), with the singleton exception, gives

    f_act+2N<=2B+2R+S,
    f_act+2R+W<=2E_J+2N.

As proved in the split-excess manuscript, each charged zero connector needs at least two distinct nonbare charges, each having an extra high uncharged port. If h counts high uncharged ports, h<=E_J, and N<=E_J+floor(h/2). Inactive far-only links have f0<=5, with all remaining inactive connectors carrying no far vertex. Thus

    f+2R+W<=4E_J+h+5,   f<=5E_J+5.

Negative defect entails f>=rho+E_J+E_M, hence

    rho+E_M+2R+W <= 3E_J+h+5 <=4E_J+5,
    E_M<=4E_J+2 (rho>=3).

These inequalities retain the internal-rank and multiport-slack penalties, useful for exact enumeration.

## 3. Simultaneous suppression of all neutral connectors

Every mark lies in an active connector or a nontrivial marked group: the ear-midpoint condition forces a marked neighbor or a multiport B. A zero connector with no charges cannot have a multiport B (by its classification). Include in a base subgraph H all active connectors and their marked endpoints, all nontrivial marked groups, all attached leaves accounted for by these pieces, and all far-only inactive links (their endpoints already belong to active connectors or marked groups).

From the exact identity above and N<=3E_J/2, B<=4E_J. The active port count K satisfies 2K<=E_J+B+p+2N where p is the total connector charge; p<=E_J+3 by A15 and E_J>=3, giving K<=5E_J. The active far count is at most 5E_J. Counting shared marks repeatedly only overestimates order, so active pieces with endpoints and charged leaves contain at most 15E_J+3 vertices.

A positive marked group of cost q has at most q+2<=3q marks (2m-p>=m-1>=v-2), hence at most 6q vertices including charged leaves. A zero group is one edge with both endpoints leafed and requires two extra high uncharged ports by the earlier argument. Thus marked groups contain at most 6E_M+2h<=6E_M+2E_J vertices and number at most E_M+h/2. For m four-links and l five-links the newly included internal vertices number 3m+4l<=3f0<=15. Consequently

    |H|<=17E_J+6E_M+18,
    s:=number of connected components of H <= N+(number of marked groups)
      <= 2E_J+E_M.

Far-only links cannot increase s since their endpoints are already in the base. The base is nonempty for negative P. All omitted vertices are exactly the two B interiors of either a distinct-end neutral three-link or a repeated-end triangle. Contract each component of H to a vertex and suppress the two interiors of each omitted connector, preserving a loop in the repeated-end case. The result is a connected multigraph on s vertices with L edges. Its rank L-s+1 is at most rho (contraction of a connected subgraph removes its internal cycle rank; suppression preserves rank). Therefore

    |P|=|H|+2L <=21E_J+8E_M+16+2rho
                  <=29E_J+6E_M+26 <=29(E_J+E_M)+26.

The new far, rank and order caps replace the earlier 11E_J+6, 10E_J-E_M+6 and 80+97E_J+E_M respectively. All are uniform in order and marked excess. They do not bound E_J itself; full C6-saturation and the eventual offsets remain open.

## Verification

[PeripheralFar59.lean](../sims/PeripheralFar59.lean) contains nine strict arithmetic lemmas corresponding to the local far assignment, active sum, global rank, active order and quotient. Lean 4.36.0-rc2 with warningAsError=true, all accepted, only standard propext/Classical.choice/Quot.sound dependencies; graph-theoretic steps are analytic. No original-problem verified count change.
