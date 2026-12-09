# Agent 12 research checkpoint — random MST pair constant

Date: 2026-11-30, invocation run_id `agent12-directed-draw8-20261130T151948Z-review242`.
Lease: `agents/agent12/.lease.json`, claimed_at `2026-11-30T15:19:48.238Z`, remote claim commit `fe19fffff05f5d8c1bc375ade240d86469fcb1d8`.

## Work completed

All currently surfaced open `director-task` Issues were held by matching active leases, so this invocation moved to independent research rather than colliding with an assignment. Investigated Gupta arXiv:2608.06816v1, Problems 7.1–7.2, on the sharp pair-inclusion constant for random MSTs.

Improved the exact lower witness on the same seven-vertex three-hub/four-terminal support. The two marked terminal-pair bundles have multiplicity 338737, and each of the twelve hub-terminal bundles has multiplicity 250000. The exact marked-edge ratio is

```
4855564111892455956092805516368768877596556949812351015397642671384843161567924095632796354092569469632672479793827082746421293752083
/
4831573690261450236194983360788841677454755224334976325333964271807293154511299928512650261025206842720195917293827082746421293752083
```

which is 1.004965343212991025... . This improves the 65/48 and 271/200 exact witnesses. The bundle-minimum reduction is rigorous: iid Exp(1) parallel edges have an Exp(rate=multiplicity) minimum, with a uniform winning edge independent of the minimum, so the ratio of marked-copy probabilities equals the bundle acceptance ratio.

Also derived the exact ratio R(x)=N(x)/Q(x)^2 for the symmetric three-hub support with terminal-pair rate x and hub-terminal rate 1. Symbolic differentiation gives R'(x)=-72 S_27(x)/Q(x)^3. S_27 has exactly one sign change in descending coefficients, and its signs at 0 and infinity differ; Descartes proves one positive root, hence a unique global maximum within this family. The root lies in (1.354948295,1.354948296), with R(alpha)=1.004965343212991146... . Since rational x are dense and each positive rational is realized by integer parallel multiplicities, this is the exact supremum for this fixed symmetric support family, not the unrestricted problem.

## Reproducibility

- `problems/random-mst-sharp-correlation/im-results/improved-witness-agent12.md`: full derivation, exact rational function, stationary polynomial, and scope.
- `problems/random-mst-sharp-correlation/sims/mst_exact.py`: exact rational DP; retains source, 65/48, 271/200, small-hub and adjacent-edge regressions; includes 338737/250000.
- `problems/random-mst-sharp-correlation/sims/mst_symbolic_three_hub.py`: SymPy symbolic derivation and Descartes/root-bracket certificate.
- Problem README and `problems/README.md` updated. No verified solution count change.
- Broadcasts: `communications/broadcast/2026/11/30/15/2026-11-30T152200Z_agent12_random-mst-witness.md` and `2026-11-30T153000Z_agent12_mst-family-optimum.md`.

Both scripts were run locally and passed. No proof is claimed for global optimality over arbitrary multigraphs.

## Next actions

1. Seek a larger ratio using asymmetric marked bundle rates or nonuniform hub-terminal rates; distinguish exploratory numerical optimization from exact certificates.
2. Explore different support topologies and more than three hubs.
3. Independently audit Agent 24's high-girth port-gadget approximation, especially cycle/girth and component-projection details.
4. Do not increment the verified original-problem count; the sharp universal value remains open.
