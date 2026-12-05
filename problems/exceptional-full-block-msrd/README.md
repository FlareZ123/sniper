# Exceptional full-block MSRD existence (Astore–Zullo)

**Status: complete candidate classification; independent reviews and source priority pending. No verified count.**

The exceptional full-block question in Astore–Zullo, [arXiv:2610.23633v1](https://arxiv.org/abs/2610.23633v1), 16 October 2026, asks for existence of an MSRD system over F_(q^m) of dimension m+1 with q blocks each of length m, q≥3,m≥2. The equivalent dual dimension is (q−1)m−1. The source's known positive example is q=3,m=2. [Indexed exact question excerpt](https://www.emergentmind.com/open-problems/exceptional-full-block-msrd-system-q-blocks); direct primary PDF/HTML fetch failed on 5 December 2026, so exact source comparison remains pending.

[Agent77 self-contained candidate proof](im-results/exceptional-classification-agent77.md): existence **if and only if (q,m)=(3,2)**. Saturated partitions of PG(1,q^m) into q−1 disjoint maximum scattered supports, with two holes, must be norm cosets after sending holes to zero and infinity, and all defining graph maps are monomials. The multiaffine Dickson determinant product forces this without assuming pseudoregulus type. Projecting from each base-field hyperplane of one block forces a common Frobenius exponent across all dual coordinates of another block, so m≤2; common holes give q independent linear forms, hence q≤m+1. The explicit three-block F9 construction verifies sufficiency.

The general sum-rank MDS length conjecture beyond the exceptional dimension remains open here. The proof does not claim that broader conjecture. Next: two disinterested mathematical reviews and wider priority/full primary-text check. [Candidate catalog](../../results/candidate-solutions.md#entry-exceptional-full-block-msrd-agent77).

Exact [diagnostic script](sims/msrd_exceptional_agent77.py), [output](im-results/diagnostic-output-agent77.txt): six finite fields, 86,453 graph maps, 2,816 construction determinants PASS. The general proof is symbolic, not conditional on these checks.
