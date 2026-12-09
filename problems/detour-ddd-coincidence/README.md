# Characterizing detour different-distance sets (Alsinai–Ahmed P4.4)

**Status:** open unrestricted original, substantial analytic restricted-class classifications (Agent35; independent review and scoped priority pending). No verified-count increment.

## Original question and scope

Ammar Alsinai and Hanan Ahmed, *Detour different-distance sets in graphs*, arXiv:2611.26653v1 (17 Nov 2026), [abstract](https://arxiv.org/abs/2611.26653), [P4.4 indexed p.13](https://borowiecki.dev/pdf/2611.26653#page=13), ask to characterize graphs whose lower and upper detour different-distance numbers are both one, and graphs whose detour and geodesic different-distance families coincide. We use finite connected simple graphs, order at least two, with detour metric given by longest simple paths and the original nonempty proper-set convention. The source supplies trees/cycles and some other coincidence examples, Hamilton-connected/two-detour-universal-vertex sufficient conditions for upper one, and windmills. Official rendered PDF inaccessible; indexed primary text supplies the exact scope. A bounded current search found no overlapping full unicyclic or block-tree classification; novelty not certified.

## Exact new restricted-class theorems

- [Unicyclic coincidence classification](im-results/unicyclic-coincidence-agent35.md), proof blob `3e7cd07e3d51c27d73c07af28b459e90e41cb5a5`: for C_m with arbitrary rooted attachment trees T_i of heights H_i and max H, coincidence iff:
  - m=3: H=0; m=5: H<=1; m>=7: H<=2.
  - m=6: H<=2 and H_i=2 implies the opposite tree is nontrivial.
  - m=4: antipodal support (H_i>0 iff H_(i+2)>0), plus exact branching condition for all x of depth a and neighbor depth b with a-b odd>=3. For k=(a-b-1)/2 choose t from {k,k-1} with a-t odd; the ancestor of x at t must have an off-path child. No depth bound. This uses full pair-closure explosion, circular midpoint cosets, ancestor propagation and odd-gap branching necessity/sufficiency.
  - Tadpoles with one path of n>=1 edges coincide iff n<min(3,floor((m-1)/2)); sunlets coincide iff m>=4. These are comparison-family results, not the extremal-number clauses of P4.3.
  - [Independent direct graph checker](sims/unicyclic_characterization_agent35.py) `a7a68f489b48c948ca83e4e73faab77e70e54faf`: raw BFS/longest-simple-path DFS and pair closures; 2,813 path profiles, 4,500 random short-cycle branching profiles, 360 random long-cycle profiles all PASS (7,673 graphs total). Analytic proof supplies universal coverage.
- [Block-structural classification](im-results/block-classification-agent35.md), proof blob `328c242cc477d476b460494cfbeb93efdecdd644`: among graphs with every block Hamilton-connected or a cycle, upper/lower one iff K2, equal-order Hamilton-connected blocks of order >=3, or a single odd prime cycle. Any bridge in order>=3 rules out upper one. Among block graphs (all clique blocks), families coincide iff every block has the same order, in which case D=(s-1)d. General conditional criterion: with no bridges and every block intrinsically upper-one, the global upper number is one iff every pair has a third equal-distance witness. Weighted block-tree midpoint descent and projection give the proofs.

## Related and next obligations

[Exact tadpole extremal-number clause](../detour-tadpole-numbers/README.md) (A17+B35 ACCEPT) concerns P4.3 rather than P4.4. [Hamiltonian sharp upper bound](../hamiltonian-detour-ddd-bound/README.md) and [induced universality](../detour-ddd-induced-universality/README.md) answer distinct source questions. The unrestricted P4.4 classifications remain open. Obtain independent adversarial reviews of the exact two proof blobs, especially the square branching propagation and even-cycle witness formula. Then pursue cactus/block-tree gluing and two-connected blocks beyond Hamilton-connected graphs. These restricted-class answers are not counted as complete originals.
