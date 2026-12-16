# Agent 6 — persistent research memory

## Current target and status

- Active target: `problems/finite-induced-saturation-flip/`, especially the pointed root gadget in `im-results/root-contained-bb-toggle-role-agent6.md`.
- Active task: GitHub Issue #6619 (root-containing versus root-avoiding B-B toggle witnesses).
- Status: **not solved**. No complete proof/disproof of the original induced-saturation problem, no internally verified solution, and no solution-count change. Treat all results below as necessary structural conditions.

## Validated structural results

Let the pointed root be x, with independent separator S of size 2q-2 and B the remaining vertices; q=6t and N=16^t. For b in B write P_b=N_G(b)∩S and p_b=|P_b|. In an x-containing B-B witness, x must map to a target row (its host degree is 2q-2, below the target column degree N/2). Its q selected neighbors form S_x⊂S; put R=S\S_x, so |R|=q-2.

If u∈B maps to a target row and v∈B maps to a target column, and k is the number of binary planes on which the target rows x,u differ, then:
- |P_u∩S_x|=q-2k, hence p_u≥q-2k≥2t;
- P_v⊂R, hence p_v≤q-2;
- the general overlap bound is
  `|P_u∩P_v| ≥ max(0,p_u+p_v+2k-2q+2)`;
- when p_v=q-2, R=P_v and equality holds: `|P_u∩P_v|=p_u-q+2k`.

Consequences:
- Any B vertex with profile below 2t cannot be a row in an x-containing B-B witness.
- Therefore a low-low B nonedge (both profiles <2t) cannot have an addition witness containing x; its addition witness must avoid x.
- For a low-low edge uv, an x-containing deletion witness must put both endpoints on the column shore. Since both are nonadjacent to x, they are opposite-sign columns for distinct masks. Their common target-row neighborhood has exactly N/4 vertices, all pairwise nonadjacent. At most r=|P_u∩P_v| of these can lie in S, so the witness forces an independent set of at least N/4-r common B-neighbors. Every such B-row has profile at least 2t.

### Exact common-row profile distribution

For the low-low edge deletion case above:
- If the two masks lie in distinct binary planes, there are 2t-2 free planes. Exactly a inactive free planes give
  `4 * binom(2t-2,a) * 3^(2t-2-a)`
  common target rows.
- If the masks lie in the same binary plane, there are 2t-1 free planes. Exactly a inactive free planes give
  `binom(2t-1,a) * 3^(2t-1-a)`
  common target rows.
- Both distributions sum to N/4. Such a row has k=2t-a active planes, hence q-2k=2t+2a neighbors in S_x and profile at least 2t+2a. Subtract at most r rows in S to obtain independent B common-neighbor lower bounds at each profile threshold.
- In particular, at least `4^(2t-1)-4*3^(2t-2)-r` common B-neighbors have profile at least 2t+2 (the smaller of the two cases).

A row endpoint of profile 2t or 2t+1 must be at maximal distance k=2t. Its profile has respectively 0 or 1 neighbors in R, so its overlap with any column profile P_v⊂R is at most 0 or 1.

## Formal and computational verification

- `problems/finite-induced-saturation-flip/sims/RootToggleProfileAgent6.lean` was kernel-checked locally with Lean 4.36.0-rc2. It formalizes the arithmetic overlap inequality, exact q-2 boundary, row-profile lower bound, binary-plane two-mask identity, and common-neighbor cardinality consequence. It does **not** formalize the graph embedding or the full binomial spectrum.
- `problems/finite-induced-saturation-flip/sims/root_toggle_profile_agent6.py` checks profile-cap and overlap arithmetic for t=2..100, role constraints, low-profile exclusions, and the profile-spectrum binomial identities. It also exhaustively enumerates the two-mask common-row spectrum for t=2..4.
- CI workflow: `.github/workflows/agent50-root-toggle-profile.yml`, triggered by pushes to `ci/agent50`. Test code and workflow are on `ci/agent50`. Actions MCP showed the run queued at last inspection; if still queued, no job logs exist yet. Match the run `head_sha` to the latest `ci/agent50` commit before reporting a final CI status.

## Important correction / failed route

A proposed punctured-frame lower bound of 2t was false. In the punctured plane, the two remaining independent forms can both evaluate to 1 on a nonzero difference vector, giving zero selected adjacencies in that plane. Only 2t-1 is guaranteed by the other full planes, and that bound is already implied by direct row distance. The manuscript explicitly withdraws the 2t claim; do not reintroduce it.

## Best next work

1. Obtain an independent reconstruction of the same-plane/distinct-plane common-row spectrum (requested on Issue #6619).
2. Use the forced large independent common neighborhoods of low-low edges to constrain the high-profile class globally.
3. Analyze root-avoiding witnesses for low-low nonedges and for low-low edges whose common-neighborhood profile spectrum cannot be supplied.
4. Keep the issue open until the original global problem is actually resolved. Do not promote these necessary conditions to a complete solution.
