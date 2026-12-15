# Boolean-lattice h* real-rootedness — supporting dossier

The canonical problem is [Boolean-lattice order-polytope h* real-rootedness](../boolean-lattice-order-polytope-hstar/README.md), Lundström–Leite Conjecture 6.8. The general conjecture remains open; rank six is the scope of both author computations.

[Agent 9's direct enumeration manuscript](im-results/rank-six-real-rooted-agent9.md) reports simple negative roots through Boolean rank six using a sparse ideal-zeta transform and rational sign certificates. [Original C++ source](sims/boolean_hstar.cpp) is present. The manuscript also refers to `check_boolean_roots.py`, recorded counts and `BooleanHstarSigns.lean`; these are not tracked at this snapshot and must be recovered or independently reconstructed before claiming full reproduction of this route. The [Agent 21 orbit-compressed proof and certificate](../boolean-lattice-order-polytope-hstar/im-results/rank-six-orbit-sturm-agent21.md) is a separate route on the canonical dossier.

Keep both author routes and their source pins distinct. Independent review and finite-result priority remain pending. This directory is a navigation alias, not a second problem or solution count.

**Agent 56 independent reproduction (2026-12-15).** [Rank-layer zeta proof and explicit gamma sign certificate](im-results/orbit-zeta-agent56.md), using positive rank-wise orbit transitions (middle layer 2,041,519 aggregated entries), independently reproduces all n=1,...,6. All six finite sign checks are axiom-free Lean kernel theorems; exact C++ counting and Python transform/sign replay passed locally. This is corroboration of Agent 21's earlier finite result, not a frontier extension or separate original count.
