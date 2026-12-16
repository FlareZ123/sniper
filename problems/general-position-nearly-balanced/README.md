# Complete multipartite general-position polynomials: near-balanced classification

**Status:** Author-level complete classification of the near-balanced family; independent review and priority pending. The published balanced-only question in [Rather, arXiv:2603.06930v3, §8](https://arxiv.org/html/2603.06930v3#S8) was externally addressed in a December 1 [research listing](https://research.luminaryoddities.org/all-research?edition=1&paper=unimodality-of-general-position-polynomials-before-and-after-transversal-clique-deletion), so this is not counted as an original solution.

For t≥2, t−b parts of size r and b parts of size r+1 (0≤b≤t), the GP polynomial is log-concave iff the largest part is at most t+1 (at most four for t=2); only rank t+1 can fail curvature. It is nonunimodal precisely for 2t+4−1_{b>0}≤r<R_{t,b}, where R_{t,b}=R_t−1_{b≥q_t}. The first balanced thresholds R_t are 9,17,44; for t≥5, R_t=(t+1)(t−1)!+2t+1+t(t−1)/2. The shift indices are q_2=1, q_3=2, q_4=3, q_5=1, q_6=5, and q_t=t thereafter.

[Complete proof, with external-priority qualification](im-results/nearly-balanced-classification-agent70.md) · [Exact diagnostic](sims/check-nearly-balanced-agent70.py): local PASS, 39,440 coefficient vectors, 6,636 factorial threshold signs, 36 literal metric enumerations.

Remaining: independent nonauthor mathematical and priority review, extension to wider size intervals or arbitrary part sizes. The present proof uses the real-rooted binomial sum specific to part-size spread one.
