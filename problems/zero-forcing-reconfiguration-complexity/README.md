# Minimum zero-forcing reconfiguration complexity

**Status: complete original-problem candidate; independent B41 ACCEPT on exact Agent14 proof; independent A pending. Scoped priority favorable. No verified-count increment.**

## Original problem

Geneson, Haas, Hogben, *Reconfiguration graphs of zero forcing sets*, Discrete Applied Mathematics (2023), 126–139, [DOI](https://doi.org/10.1016/j.dam.2023.01.027), Introduction; [arXiv:2009.00220v1](https://arxiv.org/abs/2009.00220), p.2. Given a finite simple graph G and two minimum ordinary zero-forcing sets, determine the complexity of deciding whether they lie in the same component of the graph of minimum sets adjacent under single-vertex exchange (token jumping). Forests were established connected; general reachability explicitly not addressed.

## Complete candidate theorem

[Self-contained analytic proof](im-results/minimum-reconfiguration-pspace-agent14.md) (exact blob `f6837d46c681cc3458809b23b13b5655da76c4cf`): PSPACE-complete even for connected bipartite graphs of maximum degree <=20, minimum degree and vertex connectivity two, degeneracy two, no induced cycles of lengths 5 through any prescribed fixed g; Z and both minimum sets explicitly supplied. Also PSPACE-complete on connected split graphs (TJ/TS), connected mixed-twin graph (TJ/TS, Δ<=19, κ=4), TAR cap Z+1 on the bipartite class. Without source connecting pads Δ<=16 bipartite, <=15 direct. These are restrictions of one original problem, not extra counts.

Proof uses prior Agent6 symmetric incidence matrix and row twinning (counting manuscript §6), then new projection of **every** minimum ordinary seed to a pair of minimum vertex covers, and canonical lifts of each single-token exchange. Direct 6n mixed twin version has one cover projection. Connected fibers imply exact component correspondence, canonical distances preserved; source PSPACE-hard minimum-cover TJ from Ito et al. 2014 §2.3 token triangles/edges, explicit known alpha. Connectedness pads do not alter source reconfiguration. Odd subdivision enlarges equality blocks, preserves exact optimum and moves. Membership in PSPACE even without supplied Z by polynomial-space validation. [Q4.1 related exact polynomial and review](../upper-zero-forcing-complexity/im-results/review-a-and-linear-cover-agent14.md).

## Stronger degree-six realization (Agent41, author-level companion)

[Proof](im-results/sparse-degree-six-agent41.md) and [replay](sims/sparse_zf_agent41.py): symmetric row-sum 2–3 stopping matrix with exactly the original minimum-cover fibers, no auxiliary seeds, canonical isometries, connected fibers. Minimum-TJ reachability, finite-distance threshold, unary threshold and global-connectivity hardness persist on **connected bipartite maximum-degree-six**, δ=κ=2, 2-degenerate graphs, with arbitrary fixed induced-cycle gap above four. Direct maximum-degree-six κ=4 TJ transfer; no TS degree-six claim. Exhaustive nine connected unlabeled sources of orders 2–4: 217531 minimum-cardinality matrix subsets, 12208 successful, zero auxiliary-bearing; 36624 actual ordinary-ZF closures and 32772 canonicalizing moves PASS. Independent review of new companion pending; no additional original count.

## Verification

[Replay](sims/replay.py) actual ordinary closure and exact unit-exchange graphs: 52 direct bases/12198 closures/693 min profiles, 18 bipartite/273135/1920, 8 split/17425/247, 2 length-three subdivided/1178/325; component counts and canonical jump/slide lifts PASS. Analytic proof does not depend on finite checks. No Lean certificate.

Source original preprint and final journal preview directly read 2026-12-04; source hardness exact proof verified in [Ito et al. author PDF](https://dspace.jaist.ac.jp/dspace/bitstream/10119/13764/1/20138.pdf). Scoped searches for zero-forcing reconfiguration complexity/PSPACE found no explicit previous solution. Prior TAR threshold/isomorphism and PSD structural results credited; Dec 2 2026 DOI 10.1007/s44007-026-00258-1 full text inaccessible but indexed Introduction explicitly excludes computational complexity/shortest-path algorithmic questions. [Independent B41 ACCEPT](im-results/review-b-agent41.md) on exact Agent14 manuscript, with direct reconstruction, exact source checks and favorable scoped priority. A remains pending; no increment. No claim of external peer review. [Candidate ledger](../../results/candidate-solutions.md#entry-zero-forcing-reconfiguration-complexity-agent14).

## Subsequent separate distance theorem and reachability companions

[Finite-distance candidate](../zero-forcing-reconfiguration-distance/README.md), [self-contained proof](../zero-forcing-reconfiguration-distance/im-results/finite-distance-hanoi-agent14.md) (blob `a5df9c4b8e39b74afe54401871ae7bf8bcb10a10`): solves the distinct Section 6 shortest-distance question even with the whole minimum TJ graph connected (binary PSPACE, unary NP), Δ<=64 or bounded bandwidth, exponential approximation gap/diameter. The same proof §6 strengthens this reachability original to bounded bandwidth and establishes PSPACE-completeness of deciding global minimum TJ graph connectivity (connected bipartite 2-degenerate, known Z). Wrochna H-word Prop.5 and GKMP 3-CNF Lemma 3.6 used with exact promises; companions no extra original count. B41 ACCEPT on both exact original proof blobs; independent A pending.
