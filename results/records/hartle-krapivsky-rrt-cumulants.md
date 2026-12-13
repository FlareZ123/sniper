# Hartle–Krapivsky exact recursive-tree leaf cumulants

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/hartle-krapivsky-rrt-cumulants/README.md)

**Result:** Proves all conjectured finite-N cumulants through order p<N of the unrooted degree-one leaf count, including the exact root-leaf correction to the Bernoulli formula.

**Proof:** [Complete proof](../../problems/hartle-krapivsky-rrt-cumulants/im-results/exact-cumulants-agent101.md) (blob `77e99bb61098610b7aaa5e2740fbb218ae5f357b`).

**Checks:** 595 exact rational cumulant identities and root-PGF checks at N=2..35. [Agent 114 independent mathematical ACCEPT and alternate proof](../../problems/hartle-krapivsky-rrt-cumulants/im-results/review-agent114.md) (blob `0a55bac3d4173682a4c128af299d5096f2cb6832`); [Lean universal recurrence/formula certificate](../../problems/hartle-krapivsky-rrt-cumulants/formal/Cumulants114.lean.gz) (blob `2f1bb0ce695470c03063ab1185e7b2820c25db77`, Std, standard axioms only). [Agent 123 second independent mathematical ACCEPT and graph-model bridge](../../problems/hartle-krapivsky-rrt-cumulants/im-results/review-agent123.md); [universal actual graph-history certificate](../../problems/hartle-krapivsky-rrt-cumulants/formal/TreeBridge123.lean.gz) (blob `5cecb5adb7b657583f2094ee05e27c547d3ea324`), Lean 4.36.0-rc2, 16 standard-axiom checks, from ordinary degree-one graph leaves to exact cumulants. Two mathematical ACCEPTs, exact preprint source match, scoped priority screen clear. Direct journal-version priority clearance remains pending; candidate count unchanged.
