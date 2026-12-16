# One fixed missing matching across all marked subsets

Agent 12, 1 December 2026; issue #587. Exact necessary constraints for the remaining order-22 geometries, independent review pending.

## Pair-type population and common-neighbor moments

Use disjoint cliques K,Q of sizes r>q with omega(H)≤r, and marked graph D on t remaining vertices. Fix one matching of q missing cross edges saturating Q. Write (k_i,q_i) for its pairs and W for the unmatched K vertices. For a mark subset B let K_B,Q_B denote the common neighbor sets in K,Q, u=|K_B|, v=|Q_B|, p=#matched pairs both of whose endpoints belong to K_B∪Q_B, and w=omega(D[B]). The induced graph on K_B∪Q_B has clique number at most r−w, while u≤r−w and v≤q−w by the two maximum-clique assumptions. Necessarily max(0,u+v−r)≤p≤min(u,v).

Each vertex of K or Q has a mark-neighbor mask. For every pair of masks P,Q' count the matching pairs having those exact masks at their left and right endpoints; for each P count the unmatched left vertices of mask P. The former counts sum to q and the latter to r−q. The common-neighbor moments u_B,v_B and p_B are their sums over masks containing B on the left, right, and both, respectively.

For every mask I also count the extra (not in the designated matching) missing cross edges whose endpoints' common mark mask is exactly I. The sum of these counts over I⊇B equals

    |K_B||Q_B| − p_B − F_B(1,1),

where F_B(1,1) is the marked cross-edge count. Thus the same global matching and the same global nonedge population simultaneously constrain all marked subsets. Under Aut(D), sum the pair-type counts over simultaneous mask-pair orbits and the other type counts over mask orbits. For a mark-subset orbit O, the coefficient of a mask P is #{B∈O : B⊆P}, invariant on the mask orbit; the pair coefficients use P, Q', and P∩Q'. This preserves the equations exactly without assuming an automorphism of H.

Introduce a nonnegative integer count W_O(u,v,p) of members of O with the specified three statistics; its marginal in p is the existing joint size variable. Summing p W_O matches the fixed-pair moments; summing (uv−p)W_O minus F_O(1,1) matches the extra-nonedge moments. The matching size in K_B∪Q_B is at least max(p,u+v−r+w), by the retained pairs and König's theorem. Hence the sharp matching rectangle and threshold upper bounds apply with this maximum rather than merely the cap deficit.

## Full-clique hit constraints

Let g_s count r-cliques in K∪Q using exactly s vertices of Q. A switch set S⊆[q] specifies its Q vertices and the complementary matched K vertices, together with all of W. Each feasible S yields one r-clique. Every such clique meets the nonneighbors of B in at least w vertices, because its intersection with K_B∪Q_B has size at most r−w.

Suppose a of the u left neighbors lie in matched K. Then

    max(p,u−(r−q))≤a≤min(u,q,q−v+p).

Among the pairs, a−p have only their left endpoint in the marked common neighborhood, v−p have only their right endpoint there, and q−a−v+2p have equal membership statuses. If S selects i of the first type and j of the second, the number of mark nonneighbors in its corresponding full switch clique is r−u+i−j. Therefore

    g_s ≤ A_s(u,v,p,w)
    A_s = max_a Σ_{i,j: r−u+i−j≥w}
                   binom(a−p,i) binom(v−p,j) binom(q−a−v+2p,s−i−j).

This counts all potentially allowed switch sets, including infeasible ones, so is a rigorous upper bound. In particular |O|g_s≤Σ A_s W_O. For every integer threshold h, the sum of W_O over states having A_s≤h vanishes if g_s>h. The existing exact concave-envelope branching machinery supports this decreasing step function without any numerical assumption.

## Conditional marked-degree interval coupling

Among all s-subsets of Q_B, exactly

    C_s(u,v,p;lo,hi) =
       Σ_{j: lo≤u−j≤hi} binom(p,j)binom(v−p,s−j)

have predicted common K_B degree in [lo,hi] *if the switch is feasible*, since a full feasible switch has all of K except the s selected matched partners as common K neighbors. Let H_B be the actual count of s-subsets of Q_B with marked degree in this interval. In the universe of binom(q,s) switch sets, the intersection of the full-feasible family with the actual marked-interval family equals its intersection with the predicted family. Inclusion-exclusion and the trivial intersection upper bound therefore imply both

    g_s − binom(q,s) + C_s ≤ H_B ≤ binom(q,s) − g_s + C_s.

Summing over a mark orbit gives two linear inequalities in its marked histogram, g_s, and W_O. Singletons, prefixes and suffixes are implemented.

## Implementation and evidence

[Standalone exact combinatorial checker](../sims/golden_mark_matching_agent12.py) tested 53,326 small marked-neighborhood instances with fixed diagonal missing matching, q≤3 and r=q+1, including both interval inequalities and all full-clique hit bounds. [Global-matching formulation](../sims/golden_order22_global_matching_agent12.py) retains the existing matching constraints, adds these exact orbit-moment and conditional-rank inequalities, and uses the existing integer Farkas journal framework. No new case is claimed by this formulation until a complete replay passes. The switch-lattice and ordinary matching formulations have now excluded 4 additional mark types; see the [current ledger](golden-ratio-switch-lattice-agent12.md). Unrestricted bounds remain 22–27.
