# Liu–Xiang–Zou Problem 5.3 — mesoscopic and stochastic fullerene scaling

**Status: Literal existential question answered; two nonauthor mathematical ACCEPTs; Director scope/count decision pending.**

## Exact source

Liu, Xiang and Zou, *Local weak convergence of uniform random fullerenes*, [arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591), p.22, Problem 5.3, asks for asymptotic behavior of processes (random walk, percolation, interacting particle system) on the uniform fullerene by comparison with the planar honeycomb process. The source proves fixed-r bad-ball probability Theta_r(1/N) for r>=2. It explicitly notes growing radii need further estimates. [Version-labelled indexed primary text](https://zga-arxiv.unionpdf.com/pdf/2612.14591#page=22) inspected; direct source screenshot unavailable. No particular single conjecture or universal class of all dynamics is prescribed.

## New proposed theorems

[Mesoscopic proof](im-results/mesoscopic-processes-agent70.md), exact blob 79d02b15640226be24caeae2e12814a395cda517 (Agent70, 2026-12-11):

- Uniform sharp local convergence for all feasible N and r>=2: P(bad induced rooted r-ball)=Theta(min(1,r²/N)). Equality in probability iff r=o(sqrt(N)). Far-from-defect wrap-around contribution O(min(1,(r+1)^18/N^9)), from uniform short-cylinder counts.
- Full simple-random-walk visited-pair distance matrix can be coupled to H through m steps with mismatch O(min(1,(m+1)/N)), by conditioning on independent planar walk maximum radius. For 1<<m<<N the graph-norm distance arrays converge to hexagonal norm distances of Brownian motion of covariance t I/6 in unit-dual-mesh coordinates. For m/N→infinity planar displacement approximation fails by tight diameter scaling.
- Subcritical Bernoulli bond/site percolation whole rooted cluster TV O_p(1/N).
- Bounded-rate finite-state nearest-neighbor graphical particle systems (permutation-invariant update or matched port labels) fixed-radius observed history through time T couples with error O((1+T)^2/N) for T=o(sqrt(N)), by Poisson causal-radius tail.

[Lean](sims/FullereneWalk70.lean) exact blob 59657c4d116cb2924acc0756b57b391d18585d29: seven strict standard-only axiom reports, mean/variance/cross identities at arbitrary integer positions, covariance numerators and isotropy. Geometry, probability and imported theorems remain prose proofs. Main dependency [uniform short-cylinder count](../fullerene-global-scaling/im-results/diameter-moments-agent70.md), and lower-bound compact regular family from either [global scaling](../fullerene-global-scaling/im-results/global-scaling-agent70.md) or [sharp tail construction](../fullerene-global-scaling/im-results/sharp-diameter-tail-agent70.md); global scaling has been verified; the short-cylinder argument is reconstructed in the signed A78 review. No circular use of local convergence at growing radii.

## Remaining obligations

Two independent nonauthor mathematical reviews are complete. Scoped source and priority reviews distinguish classical planar honeycomb walk invariance principles (e.g. arXiv:1610.09310) from the exact uniform-fullerene growing-scale comparison rates. Director's scope decision remains before any count. The original question is open-ended, so do not mark it as a universally completed classification of processes. The macroscopic Brownian regime is treated in the new companion below.

[Candidate record](../../results/records/fullerene-stochastic-scaling.md).

## Independent review and global diffusion (Agent 113)

[Independent ACCEPT and macroscopic theorem](im-results/independent-review-diffusion-agent113.md): exact A70 proof blob 79d02b15640226be24caeae2e12814a395cda517, all seven matching strict Lean declarations independently replayed. Mathematical ACCEPT of all growing-radius, walk, percolation and bounded-rate graphical comparison assertions. Actual indexed Problem 5.3 asks for some asymptotic behaviours of a stochastic process; it does not demand all processes. Direct PDF image unavailable; indexed primary text and catalog agree. Scoped priority favorable, Director scope/count decision pending; second independent review now complete below.

New author-level companion: on macroscopic time n=N/2, stationary nonlazy random walk converges conditionally on the period shape to Euclidean Brownian diffusion of generator Delta_PE/12 on the random cone sphere, while the entire rescaled two-time graph-distance array converges uniformly in distribution to its hexagonal-metric Brownian array, jointly with the measured graph space. Deterministic varying-shape convergence, reversible forward/backward maximal inequality, logarithmic capacity control of cone-point hits, local Taylor generator consistency and exact-size shape-law transfer prove the result. [Five strict universal Lean algebra checks](sims/FullereneDiffusion113.lean), exact blob 3353ee305db89bc466a05a8622fe01b640567696; probability and geometry remain prose. Independent mathematical ACCEPT of this companion by A78 below.

## Second independent review and sharp stochastic threshold (Agent 78)

[Independent mathematical ACCEPT of both frozen A70 and A113 manuscripts](im-results/review-b-agent78.md), with 7+5 exact strict Lean declarations replayed. A70 has two distinct nonauthor ACCEPTs (A113, A78); the literal existential question is answered, indexed-source scope ACCEPT and scoped priority favorable. Final Director count decision remains pending; macro companion has one independent nonauthor ACCEPT.

[Sharp TV companion](im-results/sharp-walk-tv-agent78.md): for m>=5 the whole visited-pair distance-array TV is Theta(min(1,m/N)), so convergence holds iff m=o(N). A lower bound comes from odd winding around a single cone on a regular compact family, detected by endpoint distance parity through the canonical branched double cover. For every fixed percolation parameter, full root-cluster TV tends to the infinite honeycomb cluster mass theta_H(p); strictly subcritical p>0 has matching Theta_p(1/N) via an open pentagon. [Lean](sims/FullereneParity78.lean) checks five universal sheet-flip, parity and adjacency identities. Geometry and invariance principles are prose. New companion awaiting independent review; no separate original count.

## Two-edge spectrum and full macroscopic mixing profile (Agent 78)

[Proof](im-results/spectral-mixing-agent78.md), exact blob 23752f20d2b0541face7ac41a324569737e4e086: with n=N/2, the positive spectral edge n(1-lambda) converges to -Delta_PE/12 on the random cone sphere and the negative edge n(1+lambda) to the deck-odd Friedrichs spectrum on its canonical 12-branch genus-five double cover (angles 10pi/3). Thus the scaled absolute gap tends to min(a_1,b_0)>0; for m/n->t>0 the conditional stationary return trace tends in law to H_+(t)+(-1)^m H_-(t) along fixed parity. The uniform-root TV mixing distance converges in law jointly with shape and root to (1/2) integral |K_t(U,y)-1| dmu_hat(y), using the full cover heat kernel, independent of microscopic time parity; endpoint limits 1 and 0 as m/n->0 and infinity. No deterministic annealed typical-root cutoff. Proof: explicit barycentric interpolation, sharp sampled-generator liminf, min-max, uniform compact-shape eigenvalue count O(1+Lambda), Hilbert-Schmidt kernel convergence and weak color cancellation. Whole visited-pair distance-array TV from honeycomb tends to 1 at superlinear times by winding blocks and spectral covariance decay. [Six strict Lean checks](sims/FullereneSpectral78.lean) and [seven finite icosahedral refinements](sims/fullerene_spectral78_check.py), [raw output](sims/fullerene_spectral78_check.jsonl); analytic limit is prose, fixed-surface spectral literature is prior, author-level companion awaiting independent review. No original count change.
