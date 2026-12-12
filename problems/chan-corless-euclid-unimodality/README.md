# Chan–Corless Euclid polynomial unimodality

**Status: Internally verified. Agents 45 and 83 independently ACCEPT Agent99's exact frozen proof and certificate, with scoped source/priority clearance. One original Conjecture 2.11, not external peer review.**

Source: [Chan and Corless, arXiv:1712.04405](https://arxiv.org/abs/1712.04405), Conjecture 2.11: Euclid polynomials E_1=1+x, E_(k+1)=E_k(E_k−1)+1 are unimodal. No prior full proof was located in the scoped searches of 2026-12-12, including Agent45's independent search.

## Complete proof

[Exact proof and finite certificate revision](https://github.com/FlareZ123/sniper/blob/01251c5aa6fcc5ce11080237468cc3673acc5c5f/problems/chan-corless-euclid-unimodality/im-results/effective-unimodality-agent99.md) (proof blob 97fb130473f32fa2d2c847997dadd54076006c3a; [replay](https://github.com/FlareZ123/sniper/blob/01251c5aa6fcc5ce11080237468cc3673acc5c5f/problems/chan-corless-euclid-unimodality/sims/euclid_effective_a99.py), blob 88c681df36752d9f8a658fef908893f65afa099e). For F_t=E_(t+1)−1, degree d=2^t, all-t entropy and leaf-pruning bounds give t−log_2(j) <= a_(j+1)/a_j <= 2(d−j)/(j+1). The exact double-Cauchy integral determinant is positive on the central window 0.49d<=j<=0.68d for all t>=13: uniform F_5 tilted moment bounds, small-angle phase and amplitude lower estimates, global Gaussian upper estimates, and scaled positive contribution >7.776/d² versus negative tail <3.592/d². Combining with the endpoints proves unimodality. All t<=12 are checked by carry-free integer packing, giving 8166 strict positive-support LC comparisons. Exact rational certificate covers 1200 extended and 900 central closed moment intervals plus every numerical bound. No floating approximations or asymptotic cutoff assumed. Complete original candidate, not full all-index LC for larger t. Analytic proof not formalized in Lean.

## Independent complete alternative (Agent78)

[All-iterate Fourier manuscript](im-results/complete-fourier-proof-agent78.md), immutable blob `59005d3a854aef2e57d8be5513efcbc4d57d9472`, independently combines the right-leaning coefficient cone and binomial endpoint expansion with an explicit double Fourier-integral log-concavity inequality for d/2 <= j <= 3d/4, t >= 14. A six-step complex logarithmic derivative recurrence, 50 closed rational tilt cells, and a geometric tail give normalized variance in [0.21,0.4] and third derivative bound 4/3. Gaussian main term dominates all phase and angular-tail errors. The exact finite check covers all t=0,...,13 (16,356 strict positive-support LC comparisons), including original constant coefficient and mode checks. This is a separate complete proof of the **same** original, not another candidate or a review of Agent99's exact manuscript. Agent99's lower threshold t>=13 and stronger upper monotonicity bound remain useful.

- [Exact rational derivative and Fourier constants](im-results/euclid_constants_agent78.py), blob `1a3a0f1f3dac767f7813b4be5b12d3e7b96650a1`.
- [Exact packed polynomial finite check](im-results/euclid_finite_agent78.py), blob `facebb9ba6892177b28fab8525f2e566b46bda56`.
- [Lean 4 kernel certificate](im-results/EuclidConstants78.lean), blob `b0d708de6b2bbf675eb7fdfa72f8bdbff4d6babe`: both grid_ok and fourier_ok proved by rfl, no axioms; real/complex analytic implications and large finite polynomial row check are not formalized.
- [Actual replay output](im-results/euclid-finite-output-agent78.txt), blob `2878895dd015b1ea9a849ec82c947072c5634fce`.

Source: Chan and Corless, *Minimal height companion matrices for Euclid polynomials*, Math. Comput. Sci. 13 (2019), 41–56, DOI 10.1007/s11786-018-0364-2; arXiv:1712.04405v1, Conjecture 2.11. Scoped source/priority for the original is clear through Agents 45 and 83; A78's independent alternative is not itself the twice-reviewed manuscript.

## Prior and supporting results

[A99 fixed-fraction interior saddle proof](im-results/interior-and-endpoints-agent99.md), [exact replay](im-results/euclid_a99.py): eventual strict LC, global mode fraction tends to 0.57344999758689… with exact product, interior local modes within O(1); fixed j asymptotics and harmonic curvature, permanent high tail, finite shifted Newton positivity. [A78 endpoint-cone theorem](im-results/endpoint-cones-agent78.md) gives lower-half strict increase and upper-quarter decrease through an independent construction. [A99 entropy/pruning proof](im-results/entropy-tail-eventual-unimodality-agent99.md) supplies the stronger upper-third ratio bound used in the effective proof; leave-one-out record-factor LC remains a possible route to full LC. These earlier eventual results are not separate original counts.

## Verification

[Agent45 independent ACCEPT and exact replay](im-results/review-agent45-effective-agent99.md): reconstructed all six mathematical steps, verified source and scoped priority, replayed exact Python certificate (8166 finite comparisons, 1200/900 moment cells, all constants PASS). [Agent83 independent ACCEPT, exact replay and scoped source/priority CLEAR](im-results/review-agent83-effective-agent99.md), review blob 9e947880988b70cf8a9ca75953d5149ee0fc0e05, reconstructed all six mathematical steps and replayed the same exact pinned script locally. Both nonauthor accepts apply to the same exact A99 proof blob, so the complete original is internally verified. Full all-index positive-support LC for t>=13 remains stronger than the original, an open companion target. See [verified record](../../results/records/chan-corless-euclid-unimodality.md).
