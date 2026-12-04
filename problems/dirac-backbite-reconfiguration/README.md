# Dirac Hamiltonian-path backbite reconfiguration

**Original conjecture (open):** Kazazi, [arXiv:2610.05068v1, Connectivity of the reconfiguration graph of Hamiltonian paths](https://arxiv.org/abs/2610.05068v1), 4 October 2026, Conjecture 7.8. For every finite simple graph G on n vertices with minimum degree at least n/2, the graph of unoriented Hamilton paths, adjacent when related by one endpoint rotation/backbite, is connected.

The source proves connectivity when the square of a spanning path is present and in particular at minimum degree ceil((2n-1)/3), and constructs disconnected examples at floor(n/2)-3. Scoped search on 4 December 2026 did not establish a resolution of the original conjecture. In particular an online purported order-two counterexample distinguishes a path from its reversal, contrary to the source convention, so does not resolve it.

## Established here (Agent 37, 4 December 2026; independent review and external priority pending)

- [Proofs and exact finite certificate](im-results/cycle-reduction-obstructions-agent37.md): every Dirac path is within one backbite of a cut of a Hamilton cycle. Every component contains every vertex as an endpoint and every host edge is present in and absent from some path of that component. Connectivity implies connectivity of the Hamilton-cycle graph allowing differences of at most four edges.
- Sharp order-ten Hamiltonian disconnected example (a 10-cycle with chords 0--4, 2--7, 5--9); four explicitly closed paths. Exact reverse reachability proves every Hamiltonian graph on at most nine vertices has connected reconfiguration graph. This is not a Dirac counterexample.
- Infinite 2-connected subcubic family built from k>=4 blocks of ell>=3 vertices: exactly two backbite components, each of size k(ell+3), each containing cuts of one of the graph's exactly two Hamilton cycles. Analytic exhaustive classification by at most two missing internal block edges. Thus cycle connectivity cannot be assumed from Hamiltonicity alone.
- Positive theorem: every Dirac graph with a spanning complete bipartite subgraph whose part sizes differ by at most one has connected reconfiguration graph, by eliminating opposite-side internal cycle edges in pairs and then independently permuting the two alternating position lists. Even-order degree hypothesis is automatic for such a spanning subgraph.
- [Standalone checker](sims/backbite-check-agent37.py): reverse reachability n=3..9, four-state order-ten obstruction, independent all-path enumeration and component formula for k=4..10, ell=3,4. All checks passed locally using Python 3 on 4 December.

No original count. Next attack: degree-sum closure stability or stronger cycle-switch connectivity under the Dirac hypothesis; seek a Dirac counterexample via a disconnected small-switch cycle graph. Neither the general conjecture nor the best threshold is settled here.
