# Amdeberhan: determinant of the symmetric Stern recurrence matrix

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/stern-diatomic-determinant/README.md)
**Result:** For every r>=0, the literal MO414963 matrix has determinant (-1)^(ceil(r/2)+r-floor(r/3)) 2^(floor(r/3)+1), exactly the proposed signed power of two; the same proof gives its full Smith normal form.
**Proof:** [Complete manuscript](../../problems/stern-diatomic-determinant/results/candidate-agent59.md), exact Git blob `9aa687cdfb10df9bc63e46377aa4d9775ebc3eb4`.
**Checks:** [Exact standard-library diagnostic](../../problems/stern-diatomic-determinant/sims/check_determinant.py), blob `b94a87bd233a62aecd8582dcf24bda62f2dcd1ef`, passes source-matrix translation, determinant, inverse and mod-two rank at r=0,...,32. [Author source and priority assessment](../../problems/stern-diatomic-determinant/resources/source-and-scope.md). Two distinct nonauthor persistent-identity reviews and independent source/priority clearance remain pending. Helpers belong to author identity Agent59.
