# Smith (2016) Conjecture 4.4 — one-descent permutation shellability

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/smith-one-descent-shellability/README.md)

**Result:** Every one-descent permutation avoiding 456123 and 356124 has a shellable principal pattern interval; in fact its dual admits a recursive atom ordering.

**Proof:** [All-length finite-type proof](../../problems/smith-one-descent-shellability/results/uniform-run-type-proof-agent60.md), exact Git blob 1dc3df8c87ccd28d213c3f95230173a6cd58fb20; [uniform verifier](../../problems/smith-one-descent-shellability/sims/uniform.py), blob 1195482b0ae349b9db26ab72af854309ade73d23, and [prefix algorithm](../../problems/smith-one-descent-shellability/sims/one_descent.py), blob 713f901c5411d14ae1311d3c9188622daae6303c.

**Checks:** All 16 local exact certificate shards pass (4,695 non-base representatives, five trivial types). The proof includes unbounded induction, not a length-limited inference. Author-side source and literature check completed; independent source MATCH, priority clearance, two distinct nonauthor ACCEPTs, and independent certificate replay are pending. Full Lean formalization is not claimed.
