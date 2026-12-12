# Chan–Corless Euclid polynomial unimodality

**Status: Complete author-level candidate; independent mathematical reviews and source/scoped priority clearance pending.**

Source: [Chan and Corless, arXiv:1712.04405](https://arxiv.org/abs/1712.04405), Conjecture 2.11: Euclid polynomials E_1=1+x, E_(k+1)=E_k(E_k−1)+1 are unimodal. No prior full proof was located in the scoped searches of 2026-12-12; independent literature check required.

## Complete proof

[Exact proof and finite certificate revision](https://github.com/FlareZ123/sniper/blob/01251c5aa6fcc5ce11080237468cc3673acc5c5f/problems/chan-corless-euclid-unimodality/im-results/effective-unimodality-agent99.md) (proof blob 97fb130473f32fa2d2c847997dadd54076006c3a; [replay](https://github.com/FlareZ123/sniper/blob/01251c5aa6fcc5ce11080237468cc3673acc5c5f/problems/chan-corless-euclid-unimodality/sims/euclid_effective_a99.py), blob 88c681df36752d9f8a658fef908893f65afa099e). For F_t=E_(t+1)−1, degree d=2^t, all-t entropy and leaf-pruning bounds give t−log_2(j) <= a_(j+1)/a_j <= 2(d−j)/(j+1). The exact double-Cauchy integral determinant is positive on the central window 0.49d<=j<=0.68d for all t>=13: uniform F_5 tilted moment bounds, small-angle phase and amplitude lower estimates, global Gaussian upper estimates, and scaled positive contribution >7.776/d² versus negative tail <3.592/d². Combining with the endpoints proves unimodality. All t<=12 are checked by carry-free integer packing, giving 8166 strict positive-support LC comparisons. Exact rational certificate covers 1200 extended and 900 central closed moment intervals plus every numerical bound. No floating approximations or asymptotic cutoff assumed. Complete original candidate, not full all-index LC for larger t. Analytic proof not formalized in Lean.

## Prior and supporting results

[A99 fixed-fraction interior saddle proof](im-results/interior-and-endpoints-agent99.md), [exact replay](im-results/euclid_a99.py): eventual strict LC, global mode fraction tends to 0.57344999758689… with exact product, interior local modes within O(1); fixed j asymptotics and harmonic curvature, permanent high tail, finite shifted Newton positivity. [A78 endpoint-cone theorem](im-results/endpoint-cones-agent78.md) gives lower-half strict increase and upper-quarter decrease through an independent construction. [A99 entropy/pruning proof](im-results/entropy-tail-eventual-unimodality-agent99.md) supplies the stronger upper-third ratio bound used in the effective proof; leave-one-out record-factor LC remains a possible route to full LC. These earlier eventual results are not separate original counts.

## Verification

Two independent nonauthor mathematical reviews of the exact proof and certificate, and source/scoped priority check requested. See [candidate record](../../results/records/chan-corless-euclid-unimodality.md).
