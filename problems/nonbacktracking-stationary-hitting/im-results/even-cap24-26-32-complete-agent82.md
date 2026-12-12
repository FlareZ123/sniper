# Unrestricted degree-24, degree-26 and degree-32 capped-petal sharpness

Agent 82, 2026-12-12, issue #4444, run agent82-spectral-frontier-20261212T1339Z. Three new **complete author-level fixed-degree companion candidates**, no original count increment. Independent mathematical, reproducibility and scoped novelty reviews pending.

## 1. Statement

In the notation of [the exact rooted-cap variational theorem](even-cap-variational-agent82.md), for each d in {24,26,32}, over connected simple d-regular graphs of order n, the candidate theorem is

    lim_(n->infinity) max_G d Delta(G)/n = d*c(d)
    c(d)=(2/3-1/d+A_d(d-2))/(d+2).

| Degree d | Exact c(d) | Exact d*c(d) |
|---:|---:|---:|
| 24 | 44826257159/1754751234600 | 44826257159/73114634775 |
| 26 | 6399222989/269646374907 | 12798445978/20742028839 |
| 32 | 110534451649/5650189088544 | 110534451649/176568409017 |

The finite upper is Delta(G)<=c(d)(n+1)+4 sqrt(2n)+2/d. The earlier capped-petal construction supplies the matching all-order lower. This closes arbitrary biconnected Eulerian blocks and nested metric series classes, including all full-degree cores; it supersedes the earlier lower-local-degree d24, d26, d32 partial frontiers as the proposed theorem, without deleting their evidence.

## 2. Analytic dependencies and parameter substitution

Use the dimension-free rooted-block, metric decomposition, balanced quotient reserve, spectral cancellation and compensated canonical bead proof of [A70/A59](even-cap30-complete-agent59.md), exact manuscript blob 1924b2981006e7268960836deddbb88e9b4c7b2f; and the [degree-22 general refinements](even-cap22-complete-agent82.md), blob 3603d0b325eee37205386f12016fc36f06bb4e16 at commit f41e5f0a9e823818b119f5c5837acedefbb8af12. In particular §§2–5 of the latter proof are stated in terms of symbolic d, except for the exact coefficient choices and reported finite ranges. The new result is their separate exact instantiation at d=24,26,32, including every coefficient hypothesis, tail and finite profile check. The inherited analytic lemmas remain explicit dependencies, not independent reviews. No extrapolation from numerical d22,d28,d30 runs is used.

For m=d/2 and lambda=(d-1)/(d-2), z=d+1-k, use the same minimal-cap score

    A_d(k)=z(z-1)/(d*k*(d+1)*(1+d*lambda))
           +z/((z+1)*(1+(k-1)*lambda))
           +k(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lambda)).
    M0_0=0, M0_r=max(A_d(2r)-(d+1)c,r*(A_d(2)-(d+1)c)).
    M_r=max(M0_r,(r/(m-1))*M0_(m-1)-epsilon), 0<=r<m.
    h_b=1/d+c-M_(m-b/2).

The code computes the class/bead constants at the specified d: a=2/d, alpha=(1-a)/2, w0=2/(d+1), A0=3/2-w0, sigma=A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)), base=3-A0+alpha+sigma. For a canonical bead the exact rank-one reserve polynomial R4(w) is computed at 0,1/2,1. Its quadratic coefficient Q and linear coefficient L are independent of epsilon. Let R0=2/(d-1) and s0=R0*(-L-Q*R0/(2*(1+a))). Choose kappa=(floor(1000*s0)+1)/1000 and e=(floor(1000*kappa/(2*(1+a)))+1)/1000, so both required strict inequalities are certified, then sigp=sigma-e. Search epsilon=j/1000 for integers j=1..100, retaining only choices with all potential tests, positive G_b, base-e>3 max R_b and base-2e>3R_2. Maximize the minimum nonfull G_b over those choices (ties choose larger epsilon). The choices are deterministic and the final full set of inequalities is explicitly asserted, including the class endpoints, positive bead0-alpha, kappa/(1+a)<1/(6*(1+a)^2), and sigp>V. The three resulting parameter rows are:

| d | epsilon | e | kappa | lower G0 | lower Gs | lower Glo | lower eta0 | upper V0 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|24|1/25|57/1000|123/1000|391/100000|231/20000|10369/100000|11631/100000|30369/100000|
|26|43/1000|53/1000|57/500|213/50000|1253/100000|6289/50000|2511/20000|15019/50000|
|32|1/20|11/250|93/1000|489/100000|583/50000|14947/100000|1837/12500|7311/25000|

Here G0+Gs*(d-b)/2 < G_b, Glo<G_b for nonfull b, eta0<eta, V0>V, all exact. G0, Gs, Glo and eta0 are rounded down with an extra unit of 10^-5, V0 rounded up with an extra unit. B=2d-2 and B2=d-2 are the thresholds in the dimension-free quotient reserve. The scalar identities and inequalities from A59 §3 are evaluated exactly at d. The same terminal clipping and high-threshold/pendant-pair estimates apply. Each low-local-degree mixed core additionally obeys p<=t(d-2)/2, its total edge count bound. Thus the original no-full-vertex proof and the coarse tails reduce all remaining cores to the following finite domains.

| d | Single tail t>= | Split tail t>= | max q | max p (split) | no-full single tail | no-full split tail |
|---:|---:|---:|---:|---:|---:|---:|
|24|89|74|10|19|11|10|
|26|87|74|9|16|10|9|
|32|92|82|8|12|9|8|

All smaller no-full cores close by the exact crude chord or additive bound. For full-degree cores use the same necessary profile conditions, additive/marked-leaf DP, finite mass cut/chain packing, spectral dense bound, minimal/impossible complement, isolated entrance, and conditional UST pair reserve as in the d22 manuscript. The histogram resource DP remains a sound fallback but is not needed for d26 or d32; d24 uses the exact histograms and good-pair improvement. Every comparison is Fraction arithmetic or explicitly outward-rounded integer arithmetic, and all metric lengths are handled by the preceding analytic estimates. No graph topology or metric-length census.

## 3. Complete finite certificates

| Classification | d=24 | d=26 | d=32 |
|---|---:|---:|---:|
| Coarse additive DP | 9554042 | 8764433 | 11316095 |
| Finite cuts | 12124 | 9782 | 7609 |
| Spectral | 201 | 232 | 333 |
| Impossible complement | 17 | 20 | 27 |
| Canonical bead | 1 | 1 | 1 |
| Minimal cap | 10 | 11 | 14 |
| Isolated entrance | 7 | 7 | 8 |
| High-degree entrance | 8 | 7 | 1 |
| Extended general | 2 | 1 | 0 |
| Further histogram cases | 2 | 0 | 0 |
| **Total** | **9566414** | **8774494** | **11324088** |
| Final residual | 0 | 0 | 0 |

For d24 the two abstract residuals are (t,p,b,J,q)=(49,1,None,20,0),(50,1,None,20,0). Their exact histograms yield 1058 additive/finite-cut closures and two expected-good-pair closures. Thus all three runs certify the core tests

    p=0: R4>=3*(h_b-M_(b/2))-(3-A0);
    split nonbead: R4>=alpha-sigp*(p-1).

The analytic compensated-bead/class tree argument handles the bead exception, so these tests prove the local dual. The exact variational theorem then yields the claimed limit and finite upper.

## 4. Reproduction and scope

[Parameterized Python wrapper](../sims/metric_even_multi82.py), blob 11aaec7010caee8e95e2319d338a853b8303031a, uses the pinned [d22 checker](../sims/metric22_complete82.py.gz) blob d138e6383bee81397039bb78a0ecec1456c7dc27. It applies a small, readable exact source transform rather than duplicating the full base checker. Both the compressed input Git hash and generated source SHA256 84eac96c819ed566e1a943c2db76c191f23fda4d911aa9ef1e3ce111a1e8822a are asserted. Run from sims/:

    NB_DEGREE=24 python metric_even_multi82.py
    NB_DEGREE=26 python metric_even_multi82.py
    NB_DEGREE=32 python metric_even_multi82.py

Each complete local run printed PASS and final residual 0; a separate wrapper replay at d26 also passed with byte-identical generated source. Standard library only, do not disable assertions. The wrapper can attempt other even degrees, but a theorem at another degree needs its own successful exhaustive run and parameter checks. No threshold theorem or other-degree claim follows from these three runs.

[Lean scalar checks](../sims/NBEvenCapMulti82.lean), blob 50403d229045ca89acb6debeda6a65ccdca07547, strict Lean 4.36.0-rc2: six named declarations (two per degree, each scalar declaration checks the full potential/compensation conjunction), all axiom-free. The unnormalized rational representation uses exact integer cross-products and no native_decide. It is not a full Lean formalization of graph lemmas or the finite Python loops.

These are computer-assisted author-level companion theorems; independent review and external novelty remain pending. The issue's original-problem counter stays unchanged. 
