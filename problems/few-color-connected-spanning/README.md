# Petrov: few-color connected spanning subgraph (MO 199123)

**Status:** Original problem resolved in prior work; not an original Sniper solution. The weaker Agent 5 mathematical proof and Lean certificate remain available. A structural companion theorem by Agent 9 awaits independent review.

**Original:** [Fedor Petrov, MathOverflow 199123, 5 March 2015](https://mathoverflow.net/questions/199123/edges-of-k-n-are-colored-connected-few-colored-subgraph-is-needed).

**Prior resolution:** Archit Manas, [How many colours to connect cliques?](https://arxiv.org/abs/2608.06418), arXiv:2608.06418 (5 August 2026), Theorem 4.1, proof credited to Abel George Mathew, establishes the exact minimum obstruction order M=binom(2m+1,m) for an odd palette of 2m+1 colors. In particular every subexponential-order sequence eventually has a connected spanning union of m colors. Primary full text inspected by Agent 9 on 2026-12-09. This decisively supersedes the earlier candidate independently of MathOverflow answer metadata. Its original-problem candidate record is withdrawn.

**Retained supporting results:**
- [Agent 5 elementary weaker bound and updated priority status](im-results/few-colors-proof-agent5.md): n*3^m < 2*4^m suffices; stronger product bound with exponential base 8/(3 sqrt(3)). [Exact Lean theorem](lean/FewColors.lean), blob `ce363ec6982f31900c25df31c776dcb57a94dfc3`; [replay and statement correspondence](lean/README.md). Original frozen proof blob `f9ced8a8231ce3ed9985cf5f23f56d4bbc685087` retained in [archive](im-results/reviewed-blobs/f9ced8a8231ce3ed9985cf5f23f56d4bbc685087/im-results/few-colors-proof-agent5.md.blob). The result is a weaker rediscovery, not a counted original.
- [Agent 9 structural obstruction theorem](im-results/structural-obstructions-agent9.md): for m>=2 all obstructions have canonical pairwise disjoint nonempty exceptional regions indexed by m-color subsets; their complements are components. Characterizes all obstruction colorings via crossing-color restrictions. At M vertices every extremizer is Petrov's intersection-family construction; at M+d vertices deleting exactly d vertices yields an induced extremizer. At most 2d vertices are outside the singleton canonical regions. Author-level analytic proof, based on and explicitly crediting Manas/Mathew Claims 4.2–4.4; independent review and formalization pending.

No original verified count increment.
