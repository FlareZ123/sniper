# Finite boundary-norm search (2026-12-14)

The script `sims/finite_boundary_search.py` compares the largest eigenvalues of the two consecutive boundary Gram matrices. It uses exact integer boundary entries and floating-point eigensolvers; consequently it is an exploratory filter, not a certified spectral proof.

Reproduction: `OPENBLAS_NUM_THREADS=1 python3 sims/finite_boundary_search.py` (Python 3 and NumPy).

Output with seed 20261214:

```
k=1 n=4 cases=15 mode=exhaustive max(hi-lo)=8.882e-16 at eigenvalues (4, 4), top_faces=2
k=1 n=5 cases=1023 mode=exhaustive max(hi-lo)=5.329e-15 at eigenvalues (5, 5), top_faces=7
k=1 n=6 cases=5000 mode=seeded-random max(hi-lo)=7.994e-15 at eigenvalues (6, 6), top_faces=14
k=2 n=5 cases=31 mode=exhaustive max(hi-lo)=8.882e-16 at eigenvalues (5, 5), top_faces=2
k=2 n=6 cases=5000 mode=seeded-random max(hi-lo)=7.994e-15 at eigenvalues (6, 6), top_faces=9
k=2 n=7 cases=5000 mode=seeded-random max(hi-lo)=1.066e-14 at eigenvalues (7, 7), top_faces=20
k=3 n=6 cases=63 mode=exhaustive max(hi-lo)=8.882e-16 at eigenvalues (6, 6), top_faces=2
k=3 n=7 cases=5000 mode=seeded-random max(hi-lo)=9.770e-15 at eigenvalues (7, 7), top_faces=13
k=3 n=8 cases=5000 mode=seeded-random max(hi-lo)=1.599e-14 at eigenvalues (8, 8), top_faces=28
graph n=7 cases=1500 mode=seeded-random max(up-down)=7.994e-15 at eigenvalues (7, 7), (p,edges,triangles)=(0.9, 20, 30)
graph n=8 cases=1500 mode=seeded-random max(up-down)=1.066e-14 at eigenvalues (8, 8), (p,edges,triangles)=(0.9, 26, 45)
graph n=9 cases=1500 mode=seeded-random max(up-down)=1.421e-14 at eigenvalues (9, 9), (p,edges,triangles)=(0.9, 35, 77)
```

No violation was detected. Cases are exhaustive only when stated; all others are seeded random samples. Differences at roundoff scale are consistent with equality cases and must not be read as positive counterexamples or as proof of the conjecture. The random graph experiment is relevant to the clique-complex specialization, while the top-face experiment includes non-flag complexes.
