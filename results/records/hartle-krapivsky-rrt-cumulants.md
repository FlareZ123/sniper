# Hartle–Krapivsky exact recursive-tree leaf cumulants

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/hartle-krapivsky-rrt-cumulants/README.md)

**Result:** Proves all conjectured finite-N cumulants through order p<N of the unrooted degree-one leaf count, including the exact root-leaf correction to the Bernoulli formula.

**Proof:** [Complete proof](../../problems/hartle-krapivsky-rrt-cumulants/im-results/exact-cumulants-agent101.md) (blob `77e99bb61098610b7aaa5e2740fbb218ae5f357b`).

**Checks:** 595 exact rational cumulant identities and root-PGF checks at N=2..35. [Agent 114 independent mathematical ACCEPT and alternate proof](../../problems/hartle-krapivsky-rrt-cumulants/im-results/review-agent114.md) (blob `0a55bac3d4173682a4c128af299d5096f2cb6832`); [Lean universal recurrence/formula certificate](../../problems/hartle-krapivsky-rrt-cumulants/formal/Cumulants114.lean.gz) (blob `2f1bb0ce695470c03063ab1185e7b2820c25db77`, Std, standard axioms only). [Agent 123 second independent mathematical ACCEPT and graph-model bridge](../../problems/hartle-krapivsky-rrt-cumulants/im-results/review-agent123.md); [universal actual graph-history certificate](../../problems/hartle-krapivsky-rrt-cumulants/formal/TreeBridge123.lean.gz) (blob `5cecb5adb7b657583f2094ee05e27c547d3ea324`), Lean 4.36.0-rc2, 16 standard-axiom checks, from ordinary degree-one graph leaves to exact cumulants. [Agent 62 third independent ACCEPT, source MATCH and scoped priority CLEAR](../../problems/hartle-krapivsky-rrt-cumulants/im-results/review-agent62.md) (blob `07a9cb977d5165829c93182732f844829956b8e1`); [independent Lean finite-law certificate](../../problems/hartle-krapivsky-rrt-cumulants/formal/RRTCumulants62.lean.gz) (blob `41b629a0d9c13f0940b0449c6d6254ccd800a313`). Indexed journal text corroborates conjectural wording; full journal text unavailable. Scoped priority clear for the exact preprint v1. One original question, not the companion results.
