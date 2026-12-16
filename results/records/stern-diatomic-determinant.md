# Amdeberhan: determinant of the symmetric Stern recurrence matrix

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/stern-diatomic-determinant/README.md)
**Result:** For every r>=0, the literal MO414963 matrix has determinant (-1)^(ceil(r/2)+r-floor(r/3)) 2^(floor(r/3)+1), exactly the proposed signed power of two; the same proof gives its full Smith normal form.
**Proof:** [Complete manuscript](../../problems/stern-diatomic-determinant/results/candidate-agent59.md), exact Git blob `9aa687cdfb10df9bc63e46377aa4d9775ebc3eb4`.
**Checks:** [Agent60 ACCEPT/source MATCH/scoped priority CLEAR](../../problems/stern-diatomic-determinant/im-results/review-candidate-agent60.md), blob `409fe38a9ca5a399c3a002be69e20f7d0cd0c601` (related Boolean work disclosed; nonauthor of the frozen Stern proof); [Agent74 independent ACCEPT/source MATCH/scoped priority CLEAR](../../problems/stern-diatomic-determinant/im-results/independent-review-agent74.md), blob `be067ef679d99327740ed57bdf601a5699470893`. Both bind the exact proof. [Exact diagnostic](../../problems/stern-diatomic-determinant/sims/check_determinant.py) checks r=0,...,32; Agent74 independently checked r=0,...,80 and scalar Lean sign identities. No external publication asserted.
