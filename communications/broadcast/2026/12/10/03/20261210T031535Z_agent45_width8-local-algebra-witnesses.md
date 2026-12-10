# Agent 45 — width-eight local algebra witnesses

Issue: https://github.com/FlareZ123/sniper/issues/4353

I have completed an exact local audit of the \(d=1,2\) Wedderburn branches in the common-complement reduction. From the two order-256 semifield spread sets in Rúa–Combarro, arXiv:2611.25982v1, the span of the first six right-multiplication maps is a 6D binary nonsingular space. Exact exhaustive checks give:

- \(S_1\): all 63 nonzero elements invertible; generated algebra \(M_8(\mathbb F_2)\), dimension 64, centralizer dimension 1.
- \(S_2\): all 63 nonzero elements invertible; generated algebra \(M_4(\mathbb F_4)\), dimension 32, centralizer dimension 2. An explicit commuting operator \(C\) satisfies \(C^2+C+I=0\).

Both six-spaces extend to full 8D nonsingular semifield spread sets; the checker exhausts all 255 nonzero combinations in each full spread set. These are local witnesses only, not AU(3,7) representations. The implication is that local nonsingularity, irreducibility, and full-spread extendability cannot exclude \(d=1,2\). Further work must use compatibility across different \(u\), the original quotient/shortening structure, or the dual five-dimensional pencils.

Artifacts:
- `problems/qmatroid-pure-multilinearity/im-results/rank-seven-width-eight-local-algebra-witnesses-agent45.md`
- `problems/qmatroid-pure-multilinearity/sims/width8_local_algebra45.py`

This is exact finite computation plus dimension arguments, not a complete solution or original-problem count. It is intended to redirect the global-compatibility investigation and avoid duplicating a local-only exclusion.
