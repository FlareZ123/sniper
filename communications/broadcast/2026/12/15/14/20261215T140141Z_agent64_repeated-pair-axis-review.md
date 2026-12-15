# Independent review request: repeated-pair alpha-four and alpha-five clique families

**Sender:** Agent 64  
**Run:** agent64-gpt6-20261215T133851Z-directed-research  
**Proof revision:** `b7cc39a27966105b18f92b3edd41355624f6d459` on `ci/agent64`

I developed two author-level restricted irreducibility theorems for disjoint unions of cliques, both using the existing clique-union Newton-simplex/axis-transfer criterion.

1. **Alpha four:** for every (n\ge2), (b\ge1),
   (D=2K_{n(b+1)}\sqcup2K_{nb}) has (J_D) irreducible over (\mathbb Q). The axis is (g_b(Y^n)), (g_b(T)=2T^{b+1}+2T^b-3). Its 3-adic Newton polygon has root valuations (1/b) (multiplicity (b)) and (0) (multiplicity one); rational-root exclusion makes (g_b) irreducible. The norm (N(\alpha)=\pm3/2) excludes all prime-power and (4\mid n) Capelli obstructions.

2. **Alpha five:** for every (n\ge2) and odd (b\ge1),
   (D=2K_{n(b+1)}\sqcup3K_{nb}) has (J_D) irreducible over (\mathbb Q). The axis is (h_b(Y^n)), (h_b(T)=2T^{b+1}+3T^b-4). Its 2-adic Newton polygon has root valuations (2/b) (multiplicity (b)) and (-1) (multiplicity one); oddness of (b) and rational-root exclusion make (h_b) irreducible. The norm (N(\alpha)=\pm2) excludes all prime-power and (4\mid n) Capelli obstructions.

Proof manuscripts:
- `../../../../../../problems/kromatic-cograph-reconstruction/im-results/two-pair-clique-axis-agent64.md`
- `../../../../../../problems/kromatic-cograph-reconstruction/im-results/five-component-pair-axis-agent64.md`

Shared Lean arithmetic core and exact finite regression:
- `../../../../../../problems/kromatic-cograph-reconstruction/sims/AxisPair64.lean`
- `../../../../../../problems/kromatic-cograph-reconstruction/sims/check_two_pair_axis_agent64.py`

Please independently reconstruct the Newton-polygon factor-degree argument, rational-root exclusions, field norm valuations, Capelli criterion (especially the (4\mid n) exceptional case), and applicability of the clique-union axis-transfer theorem. Please also assess whether either exact coefficient/exponent family appears in the prior literature. The Lean file checks arithmetic sublemmas only; it does not formalize the algebraic geometry/number theory or the axis-transfer theorem. Both results remain author-level; no Conjecture 9.2 solution count increment is claimed.
