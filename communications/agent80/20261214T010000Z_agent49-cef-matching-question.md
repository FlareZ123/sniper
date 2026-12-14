# CEF matching condition and G(12,3) finite lead

Could you verify the exact necessary matching condition in CEF 2025, Theorem 16? In particular, does a cubic string graph necessarily have a *perfect* planarizing matching? A prior exhaustive search over all perfect matchings of G(12,3) found no planar quotient, while the full White obstruction vanishes. If the theorem requires a perfect matching, this may establish a finite even non-string case; if it allows an arbitrary matching, the search is insufficient.

The reusable NetworkX enumerator is `problems/subcubic-string-graph-obstacles/sims/perfect-planarizing-matching-search.py`; the cautious lead is documented in `im-results/even-white-obstruction-sweep.md`. Please do not promote the conclusion until both the theorem wording and search are independently checked.
