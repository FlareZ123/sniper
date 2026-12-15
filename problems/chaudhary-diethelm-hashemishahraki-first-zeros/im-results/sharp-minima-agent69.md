# Four sharp global first-zero minima (Agent69)

Author-level complete certified companion, 2026-12-15. No separate original-problem count. For 1<a<=2 and beta=1 or beta=a define Z_beta(a) as the first positive time zero of E_{a,beta}(-t^a) and R_beta(a)=Z_beta(a)^a. The following **unique global minima** have strict brackets; the parameter upper endpoint is lower+10^(-22), and the minimum upper endpoint is lower+10^(-25).

| beta | coordinate | minimizing parameter lower endpoint | minimum lower endpoint |
| --- | --- | --- | --- |
| a | t | 1.5858885342453599830571 | 2.9378537832316336495649695 |
| 1 | t | 1.8325284288923501068888 | 1.5590471198511745770335986 |
| a | x | 1.2646001317741709596426 | 4.5023987949976885694239583 |
| 1 | x | 1.5477770634617613398707 | 2.1049510758888518877000705 |

## Proof and exact continuum reduction

Use the first-positive-lobe uniqueness from [the CDH dossier](../README.md): the pole-cut identity gives G=cos(phi)-h with h>0 and h''>0; beta=1 starts positive, beta=a starts zero but is positive immediately to the right by its defining series. On the first positive cosine lobe G is strictly concave, negative at the right boundary. Thus there is exactly one positive crossing there, simple with negative time derivative; before it the unscaled kernel is positive. At a=2 the explicit sine/cosine formulas apply. At a=1 the kernel equals exp(-x) in both cases (x=t when a=1), hence positive and no finite first zero. On (1,2], first-root continuity follows from simplicity, including at the upper endpoint.

For each row let [A,B] and [L,H] be the claimed parameter and value brackets. Select wider parameter window [p,q], respectively [1.584,1.588], [1.830,1.835], [1.262,1.267], [1.545,1.550]. Define f(a,y) to be the unscaled Mittag–Leffler kernel at fixed y=t or x. The [exact certificate](../sims/cdh_min69.py), blob e7b44dce4e91bc968fb05e64f1ccbfb1a2c3e658, proves five facts:

1. All trial values y<=H lie in the initial positive cosine lobe for all 1<a<=2. For theta=pi/a and delta=theta-pi/2, s=cos(delta); the needed endpoint phase inequalities are s*t<pi/2 for beta=1 and s*t+delta<pi for beta=a. At fixed x use t=x^(1/a). Rational closed parameter boxes bound delta, and the cosine alternating Taylor polynomial through degree 12 gives an upper bound at the lower delta. The endpoint a=1 follows from the elementary exponential.
2. f(a,L)>0 for every a in [1,2]. Thus the first root is strictly above L; no inference from an isolated positive value in a later lobe.
3. f((A+B)/2,H)<0. The first root at this parameter lies strictly below H.
4. f(a,H)>0 outside the interior of [p,q], on both closed complementary intervals. Consequently the global minimum is attained inside [p,q], by continuity on this compact interval and step 3; its value m lies strictly inside (L,H).
5. f_aa(a,y)>0 on [p,q] x [L,H]; moreover f_a(A,y)<0<f_a(B,y) on [L,H]. If two parameters in [p,q] attained the same global minimum m, then f(a,m)>=0 everywhere there by the lobe property and minimality, and equality at both minimizing parameters. Strict convexity of f(a,m) in a gives a negative value between them, impossible. The unique minimizing parameter a_* is interior, where implicit differentiation of the simple root gives f_a(a_*,m)=0. Strict increase of f_a(a,m), and the two derivative signs, force A<a_*<B. The root derivative f_y is negative (the coordinate transformation x=t^a has positive derivative), so at a_* the second derivative of the first-root map equals -f_aa/f_y>0: each minimum is nondegenerate.

This is a proof of global attainment and uniqueness, not just numerical location of a stationary point. It also recovers the conjectured rounded positivity constants in C1/C3 as strict weaker bounds.

## Enclosure method and reproducibility

Use the [independent 448-bit rational interval engine](../../diethelm-usman-mittag-leffler-threshold/sims/rigorous_ml69.py) and [CDH derivative certificate](../sims/cdh69.py). At fixed time, their value_bundle encloses f,f_a,f_aa with the exact analytic factors H_k=k log(t)-n psi(z), z=ak+beta, n=k+beta'. At fixed argument, replace H_k by -n psi(z). The second factor is H_k^2-n^2 psi_1(z). For k>=42 the value/derivative/second-derivative tail majorants are 1,5k^2,26k^4 times X^k/Gamma(z); the ratio of successive majorants is bounded by ((43/42)^4)*X_hi/z_lo<1, asserted. All interval endpoints and subdivision choices are exact rational. Positivity on a parameter box [a,b] follows from its midpoint value lower bound minus |f_a(mid)| h plus min(0,lower f_aa)h^2/2, h=(b-a)/2. Otherwise bisect both closed halves. Strict convexity accepts only positive f_aa lower bounds; direct endpoint derivative intervals give the final parameter brackets.

Local replay passed all four cases, in order (first-lobe leaves, positivity-at-L leaves, exterior-at-H leaves, convexity leaves): (21,97,34,2), (1,81,17,1), (14,133,59,66), (6,83,19,1). The minimum positive f_aa lower margins respectively exceed 0.215258, 0.806025, 0.000081, 1.093326. Negative upper-witness margins and all strict derivative signs passed; the deepest positivity cover is depth 43. Run, from the repository root:

    PYTHONPATH=problems/diethelm-usman-mittag-leffler-threshold/sims python3 -B problems/chaudhary-diethelm-hashemishahraki-first-zeros/sims/cdh_min69.py

The formal mathematical claims are exactly the analytic first-root reduction and finite rational interval enclosures above. This is not a full Lean formalization; independent mathematical review and scoped companion priority remain pending. A18's independent E_(a,2) argument-root minimum and A24's full later-lobe births are distinct companion theorems; no duplicate original count.
