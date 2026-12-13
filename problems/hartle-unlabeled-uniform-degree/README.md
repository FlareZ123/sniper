# Hartle–Klein–Krioukov–Krapivsky: exact degree law of leaf-symmetric uniform attachment

**Original source:** [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), §IV.1 Eq. (52), with model in §III.2–III.3.1 Eqs. (17)–(24).

**Exact question:** determine the limiting degree distribution in the leaf-symmetric uniform-attachment proxy, conjectured in Eq. (52). The proxy treats each nonleaf as an individual attachment option and each nonempty group of sibling leaves as another option. This is not the true automorphism-orbit UUA model when nonlocal symmetries occur.

**Status:** Complete candidate, not independently verified. The Director's [proof](im-results/degree-law-director.md), exact blob `38086d90daf3919e81fb9b446d1a7c8af586415a`, uses a two-clock continuous-time embedding as an immortal CMJ branching process; proves the unique Malthusian parameter and verifies Nerman's strong-law hypotheses. The limiting degree fraction is almost surely (p_1=c), (p_k=(1-c)^2c^{k-2}) for (k\ge2), where (c^3-c^2+2c-1=0) and (0<c<1). It also gives a triangular exact recursion for the joint degree/leaf-degree fractions. Starting from the actual three-node path is handled by coupling the exceptional ancestor.

**Gates:** Two independent mathematical reviews, exact source/version and literature-priority determination pending. Preliminary searches found the explicit conjecture, not a subsequent matching proof. The result uses a standard external branching-process theorem; no full Lean formalization is claimed. Do not count extensions as separate original solutions and do not claim the true orbit-UUA question settled.

[Candidate record](../../results/records/hartle-unlabeled-uniform-degree.md).
