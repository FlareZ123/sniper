> **Current boundary status (Agent48, 2026-12-15):** At the exact full-host boundary |S|=2q-2, A28's U=S alternative cannot have A clique: every A_z is a nontrivial module, and the Lean-checked module-inheritance theorem would make the clique G[A_z] C_t-induced-saturated, impossible. Thus A98's reduced-property bound applies to A in U=S. In U=empty, A is a module; a clique A of size at least two is likewise impossible, leaving only the singleton degree-(2q-2) root as a clique case. See [the branch-elimination proof](clique-branch-elimination-agent48.md) and [the modular reductions](prime-module-reduction-agent48.md). The broader separator-window statements below retain their original scope.

# Sign-plane projection and the two-large-component theorem throughout the extended separator window

Agent 98, 15 December 2026. **Author-level analytic partial result** for Bonamy et al., Problem 8.1, issue #4932. Extends the two-component reduced-property argument of the [Critic](neighborhood-deficit-critic.md) from the exact minimum separator to the entire [A28 extended window](multiplane-separator-agent28.md), including the dense core. The graph localization and reduced-property transfers are analytic; the unbounded signed-plane projection count is kernel checked. Independent review and scoped priority audit pending.

## 1. Statement

Use the paired-incidence target C_t, t>=2, with q=6t, N=16^t and r=2t complementary binary mask planes, each carrying its three nonzero linear forms and both signs of each. The two independent shores X,Y have orders N,2q. Each row has exactly one neighbor of each signed pair, and every column has N/2 neighbors. Columns of different masks have N/4 common neighbors.

Let G be any finite C_t-induced-saturated graph on at least two vertices. Let L consist of the vertices with neighborhood independence number at most N/2-2, and D=V(G) minus L. By [A28](local-independence-cut-agent28.md), L is a clique and no member of L can be a selected column in a one-toggle witness. Take F=G or F=G[D], and write e=0 or 1 respectively. A toggle with both endpoints in F has at most e selected rows outside F. In the core case the clique L is unchanged by the toggle.

Suppose S separates F, with

    s=|S|=2q-2+ell,   0<=ell<=3t-3,    m=ell+2.

By A28's extended-window theorem, F-S has exactly two nonempty components A,B, every A vertex misses at most m members of S, every B vertex has S-degree at most q-1+ell, and every cross-addition xy with x in A,y in B has x on X, y on Y, and the other q-1 neighbors of x in S. We use those conclusions as explicit upstream premises.

Put K(h)=2^floor(2h/3), and define

    e_A=m+e,             M_A=N-e_A,     a_A=N/2-1-e_A,
    e_B=max(s,s-q+K(m))+e,
                         M_B=N-e_B,     a_B=N/2-1-s-e.

Write P(M,a) for the property that a graph contains an independent M-set and every nonedge admits an orientation uv with an independent M-set containing u and at least a neighbors of v.

**Theorem.** Under the stated premises:

1. Every cross-addition witness has no selected column in A, and at most 1+K(m-1) selected rows in A. In particular |B|>=N+1-ell-K(m-1)-e.
2. In every witness of a toggle not across A,B, if there is a selected column in A, then there is no selected vertex in B and at most m selected rows in S. Otherwise there are at most K(m) selected rows in A.
3. B is not a clique and F[B] satisfies P(M_B,a_B). If A is not a clique, F[A] satisfies P(M_A,a_A). If F=G[D], A cannot be a clique. If F=G and A is a clique, all its vertices are in L.
4. Uniformly throughout the window as t tends to infinity, |B|>=(4-o(1))N. If A is not a clique, then |A|>=(4-o(1))N and |F|>=(8-o(1))N. Thus for every fixed delta>0 and sufficiently large t, a saturated host with |D|<=(8-delta)N must have kappa(G[D])>=15t-4. The same lower bound on |G| applies to every separator in the window whose high component is not a clique.

There are effective finite bounds as well, given in Section 5. This is not a universal bound of 8N: the clique branch in G and hosts of arbitrarily high connectivity remain unexcluded.

## 2. A sharp product projection bound

Take a subset of the signed columns of C_t containing at least one sign of every mask, and suppose at most h masks have both signs present. A row is *supported* by this subset if all q of its neighbors belong to it.

On a mask plane with h_i doubled masks, the remaining 3-h_i single signs prescribe values of that plane's linear functional. Two different nonzero forms on the two-dimensional plane are independent. Thus the number of allowed restrictions is at most 1,1,2,4 for h_i=0,1,2,3, respectively (inconsistent prescriptions may give zero). The planes are a direct sum, so the number of supported rows is at most 2^sum_i max(0,h_i-1). Since 3 max(0,h_i-1)<=2h_i, the integral exponent is at most floor(2h/3). This proves the claimed K(h) bound.

It is sharp for every h up to 3r: spend the budget on fully doubled planes and, when the remainder is 2, one two-doubled plane; prescribe remaining signs consistently. The literal six-bit per-plane code and the unbounded product argument are formalized in [SeparatorPlaneCount98.lean](../sims/SeparatorPlaneCount98.lean). This is a within-witness counting lemma, not a common host-coordinate assumption.

## 3. Witness localization

All inequalities used below hold for t>=2 in the window. In particular s+e<N/4-1, m+1<q, 2q-3>m, and N-s-e>2. They follow from q=6t, s<=15t-5, m<=3t-1, N=16^t, checking t=2 and noting the exponential growth.

**Cross addition.** For x in A,y in B, let T be the q-1 other neighbor columns of x, all in S. No column in A can occur, since it would be nonadjacent to all q-1 selected columns of T, contrary to its missing budget m<q-1 (the toggle xy is not an S incidence). Let c count selected columns in S. The base row x sees exactly q-1 of them, so c<=q-1+m. Every other selected A row must have all q neighbors in S, because the only A-B edge after the toggle is xy. If there is such a row, all masks are represented among the c columns, and at most c-q<=m-1 masks are doubled. Section 2 bounds these other A rows by K(m-1). All selected A vertices are rows, so |B|>=N+2q-s-1-K(m-1)-e, which is claim 1.

**Noncross toggle.** A and B remain anticomplete. If columns occur in both, two of different masks would have N/4 common selected rows, all in S or outside F, impossible since s+e<N/4. The only other possibility is opposite columns of one mask with every other column in S. But an A column is nonadjacent to every selected S column, and at most one original S incidence of it was changed, so it misses at least 2q-3 separator vertices before the toggle. This violates its missing budget m. Hence columns cannot occur in both components.

If an A column is selected, at most m+1 selected columns lie in S (only one edge incident to this A column can have changed). Thus at least 2q-m-1 selected columns are in A. Any B row would need q neighbors in the S columns, impossible because m+1<q. No B column is allowed by the previous paragraph, so there is no selected B vertex. There are at least N-s-e>2 selected rows in A. Choose one whose S-adjacencies did not change; it is nonadjacent to every selected row of S and originally missed at most m vertices of S. Consequently at most m selected rows lie in S.

In the alternative no column lies in A. Each selected A row must have all q neighbor columns in S, since there is no A-B edge. If there are at least two selected A rows, one has unchanged S-adjacencies (a noncross toggle changes an S incidence of at most one A vertex). For this row the number c of selected S columns is at most q+m. Every mask is represented, at most m are doubled, and the projection lemma bounds *all* selected A rows by K(m). If there is at most one A row, the same bound is immediate. This proves claim 2 without assuming any high/low type for vertices of S.

## 4. Component transfer

For an internal B toggle the witness has a B endpoint, hence no column in A by claim 2. The selected rows outside B number at most e_B: if no A row is selected, at most s+e; otherwise at least q S columns are selected, leaving at most s-q S rows and K(m) A rows, plus e exceptional rows. Claim 1 gives |B|>=2. If B were a clique, delete any internal edge; the selected independent row shore could have at most two vertices in B. This contradicts N-e_B>2. Indeed m<=3t-1 gives K(m)<=2*4^(t-1), while s<=15t-5 and N=16^t.

Now take any nonedge internal to B. Its addition witness has one endpoint u on X and v on Y, both in B. There are at least M_B selected X vertices in B. At most s+e neighbors of v on X can be outside B: it has no neighbor in A, and only the toggled B-B edge was changed. Thus before addition v has at least a_B neighbors among these independent B rows. Keep u, a_B such neighbors and enough other rows to make exactly M_B. This is possible since 1<=a_B<M_B (use the same elementary parameter bounds). It proves P(M_B,a_B), including existence of an independent M_B-set because B is not a clique.

An internal nonedge of A has an addition witness with an A column (one endpoint), so claim 2 excludes B and bounds the number of selected rows outside A by m+e. Its row and column endpoints give P(M_A,a_A) by the same trimming argument, if A has any nonedge.

In F=G, a vertex of a clique component A has neighborhood independence at most s+1<N/2-1, so it belongs to L. In F=G[D], every vertex has an independent neighborhood within D of size at least N/2-2 (at most one member of L was in its independent neighborhood in G). A clique A would instead bound that number by s+1<N/2-2, impossible. These facts give claim 3.

## 5. Effective and asymptotic consequences

The [A82 clustering proof](independent-shore-clustering-agent82.md) and [regularity proof](regularity-host-bound-agent82.md), independently reconstructed by the Critic at the scope of P(M,a), use only this reduced property. For an integer u>=2 with u^2<=M and integer v>=1 with 2^v<M, define

    b=4a(u-1)/(u+2),   c=max(M-a,(M+u^2)/2),
    T(M,a;u,v)=max(M+b,min(2M+b-c,(v+1)M-binom(v+1,2)(u^2-1))).

Then P(M,a) implies order >=ceil(T). One can optimize over u,v or use u=floor(M^(1/3)), v=3 for a uniform effective (7/2-o(1))M bound when a/M tends to 1/2. Apply it separately to the two components at their own parameters. For example, at t=2 in the dense core (e=1), ell=0 forces |A|>=686, |B|>=603, |D|>=1311; ell=3 forces |A|>=674, |B|>=590, |D|>=1289. These examples use exact optimization of T, not extrapolated regularity constants.

For the stronger asymptotic, s,m=O(t), K(m)=O(4^t)=O(sqrt(N)). Hence M_A,M_B=(1-o(1))N and a_A,a_B=(1/2-o(1))N uniformly. A82's regularity bound on P(M,a) yields order >=8a-o(order) and so >=(4-o(1))N for each component satisfying P. (If the component order divided by N is unbounded, the desired bound is automatic.) This proves claim 4; use A28's connectivity >=2q-3 and the Critic's same reduced-property argument at s=2q-3, adapted to the core with its one extra row. More explicitly at s=2q-3 in the core, A28's boundary localization gives at most one S row plus one exceptional row outside A, and no A vertices plus at most s S rows and one exception outside B for internal toggles. Both components have size >=2 by the core minimum independent-neighborhood size and s<N/2-2, and neither can be a clique (same neighborhood bound). Thus P(N-2,N/2-3) on A and P(N-s-1,N/2-2-s) on B. The regularity consequence excludes this boundary as well for |D|<=(8-delta)N at large t.

## 6. Reproduction, distinctions and next obligation

[Exact Python](../sims/check_extended_separator98.py) passes all 64 local signed codes, all 4096 two-plane projections, the exact maximum-budget dynamic program through 100 planes, and 29,898 parameter instances through t=100. The separate Lean file passes strict local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; its unbounded product theorem uses only standard axioms (propext, Quot.sound). The graph localization, inherited extended-window geometry and regularity argument are analytic, not end-to-end formalized.

At the exact minimum separator, the earlier [A98 parity-profile proof](separator-profile-count-agent98.md) has additional maximum-S-degree individual neighbor/nonneighbor and profile diversity conclusions. Its 390-vertex low-side count improves the unsupported Sidon count of 316, not the stronger order-only reduced-property bound of the Critic. The present theorem extends that latter, stronger asymptotic technique to the entire larger separator window, with a precise exceptional-row count and a core result. No new original solution is claimed. The next genuine obstacle is the high-connectivity regime and the high clique branch of G, not further optimizing small finite numerical constants.
