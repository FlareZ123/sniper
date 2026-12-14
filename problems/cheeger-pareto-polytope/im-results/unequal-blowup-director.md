# Unequal clique blow-ups improve the Cheeger–Pareto relative violation to 92/105

Director, 2026-12-14. This is a quantitative strengthening of Agent128's [minimal-order and uniform-blow-up companion](minimal-order-and-blowup-agent128.md), whose 10-vertex witness has relative ratio 9/10. Independent review of the new strengthening is pending. No new original-problem count.

## Construction and theorem

Take a 14-vertex hub clique H. Take three disjoint petal cliques B_i of size 28, each partitioned into A_i, D_i, F_i of sizes 7,1,20. Join H completely to A_i union D_i for each i. Join every two A_i,A_j completely. There are no other interclique edges. Equivalently this is the unequal clique blow-up of A128's 10-vertex base with capacities (14,7,1,20,7,1,20,7,1,20). The graph has n=98 vertices and 1708 edges. Define x=23 at every hub vertex and zero elsewhere, with total 322.

We prove h=15/2 exactly and x feasible and Pareto efficient. Thus rho/(floor(n/2)h) <= 322/(49*15/2)=92/105 <9/10. In particular for every integer t≥1, the uniform t-clique blow-up has n=98t, exact h=15t/2 and efficient mass 322t². Its gap is at least (91/2)t², with the same relative ratio 92/105. This uses the even-order uniform blow-up theorem in A128's companion; that theorem is also independently reconstructed below. No optimality claim for this ratio or rho is made.

## Complete finite reduction for unequal capacities

Write u for the selected hub count and a_i,b_i,c_i for the selected counts in A_i,D_i,F_i. Put p_i=a_i+b_i+c_i and q=u+sum_i p_i. All counts are integers within their class capacities. For two complete adjacent classes of sizes s,t with selected counts a,b write X(s,t,a,b)=a(t-b)+b(s-a). The exact cut is

    C = u(14-u) + sum_i p_i(28-p_i)
        + sum_{i<j} X(7,7,a_i,a_j)
        + sum_i X(14,8,u,a_i+b_i).

We need prove 2C>=15q and C>=23u throughout q≤49. More generally, if s_i are positive integral capacities of true-twin classes in a clique blow-up of any simple base graph, the cut polynomial is

    C(z)=sum_i z_i(s_i-z_i)
        +sum_{ij in E} [z_i(s_j-z_j)+z_j(s_i-z_i)].

For any linear function L, let F=C-L. On a segment varying one coordinate its quadratic coefficient is -1. On a fixed-total transfer segment varying z_i by d and z_j by -d it is -2+2*1_{ij in E}≤0. Thus F is concave on either type of segment. If at least two coordinates are strictly between their bounds, transfer to one endpoint of the allowed segment, choosing an endpoint with F no greater than its current value. Cardinality is unchanged, and at least one of the two coordinates hits its bound. Repeat to leave at most one partial coordinate. If one remains, vary it within [0,min(s_i,49-sum_{j!=i}z_j)], again choosing a nonincreasing endpoint. It either hits a bound or the cardinality 49 is saturated. All endpoints are integral if the starting counts are integral. Hence it suffices to check corners and profiles with exactly one partial coordinate and total 49. This is a complete reduction, not a random search or a solver assumption.

There are 1024 possible corner masks. For each mask of total at most 49 check its corner inequalities and every zero-coordinate replacement by r=49-q whenever r does not exceed that class's capacity. This enumerates all needed boundary profiles. Independent Python arithmetic enumeration gives 539 admissible corners and 822 distinct strict partial profiles, with minimum cut/size 15/2 and minimum slack C-23u equal to 0. The Lean certificate below proves both inequalities across the entire boundary set.

A whole petal B_i has size 28 and cut 14*8+2*49=210, attaining 15/2. For every i the union H union B_i has size 42≤49, with cut 2*14*8+2*49=322, exactly x(H union B_i). These three tight sets cover all vertices, so feasibility plus coordinatewise nonnegative dominance proves real-valued Pareto efficiency: every strictly increased coordinate lies in a tight set, which would violate its constraint.

## Independent reconstruction of the uniform blow-up step

For an even base order n=2k and uniform capacities t, the same rounding argument now leaves only whole-clique corners: after all but one count are rounded, the remaining upper bound min(t,tk-sum others) is a multiple of t. For L=t*h(G)*sum z_i, the corners satisfy C-L≥0 by the base Cheeger inequalities, so all cuts do. A lifted minimizing cut gives h(G[t])=t h(G). For L=t*sum_i x_i z_i, the corners are feasible by the base inequalities; tight cover sets lift and remain tight. Consequently clone masses t*x_i yield a Pareto-efficient vector with total t²*x(V). This proves the claimed infinite family without invoking any unreviewed quantitative rounding premise.

## Formal evidence and scope

[Cheeger98Director.lean](../formal/Cheeger98Director.lean), exact Git blob 819b8e3b3ebe94c6a1cb532719278631b9ec9ccb, SHA256 45b8332ce7dca23fa45bf6c6761cacd59816464cdf665cd2b16ce450f52153b9. Lean 4.36.0-rc2 with Std, -DwarningAsError=true: seven printed axiom reports passed, only propext and Quot.sound or no axioms, no sorryAx and no native_decide. The arithmetic cut formula is encoded with nonnegative products and subtractions, which are exact within the capacities. block_checks checks 32 blocks of 32 corner masks and all ten possible boundary coordinates using kernel decide; all_boundaries proves every arbitrary BitVec 10 mask is covered by that decomposition. Concrete petal and tight-set cut equations and the strict ratio comparison are axiom-free. The graph-to-profile formula and the concavity proof of coverage of all arbitrary cuts remain analytic as given above. The source and original question remain those in the main dossier; this is a strengthened candidate companion, not a priority-cleared additional solution.
