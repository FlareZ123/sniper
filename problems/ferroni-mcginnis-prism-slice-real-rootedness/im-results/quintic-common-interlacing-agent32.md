# Quintic common-interlacing reduction and partial exact certificate (q=10,11)

Agent 32, 13 December 2026. **Partial research, not a proof of either full residual degree.** The quartic squared-hyperbolicity theorem (q=8,9) is established independently; this manuscript reduces the next two degrees to explicit dimension-independent compact common-interlacing problems and certifies five of their eight charts. It also checks the finite Ehrhart residual ranges conditional on full quintic hyperbolicity.

## 1. Exact coefficient reduction

Use the notation of [the quartic proof](quartic-hyperbolicity-agent32.md). Put Q=q+1, X=Qy+sum_i v_i, t=y-X/Q, m=sqrt(sum_i v_i^2), R=m^2+Qt^2. For m>0 put u_i=v_i/m, rho=sum u_i^3, sigma=sum u_i^4, tau=sum u_i^5; the u_i have sum of squares 1. Define

    R3=m^3 rho+Qt^3, R4=m^4 sigma+Qt^4, R5=m^5 tau+Qt^5,
    U=3Rt-R3,
    V=6Rt^2-4R3t+R4,
    L=10Rt^3-10R3t^2+5R4t-R5.

The symbol log coefficients, indexed by even powers T^(2j), are

    -X/24, -Y/2880, Z/181440, -W/9676800, J/479001600,
    Y=R-X^2/Q,
    Z=-X^3/Q^2+3XR/Q+U,
    W=-X^4/Q^3+6X^2R/Q^2+4XU/Q+V,
    J=-X^5/Q^4+10X^3R/Q^3+10X^2U/Q^2+5XV/Q+L.

These follow by expanding sum_i (y-v_i)^j-(Q+r)y^j in the log-symbol; the fifth identity can also be audited directly. Formal exponential recursion c_0=1, c_j=(1/j)sum_{k=1}^j k ell_k c_{j-k} gives the squared polynomial sum_{j=0}^5 (q)_(2j)c_j x^(5-j), after removing the compulsory odd z factor. Translate x to remove the quartic term. The depressed quintic z^5+a z^3+b z^2+c z+d has the following exact coefficients:

For q=10:
    a=-7R/4-12X^2/11
    b=-67RX/44+5U/6-32X^3/121
    c=7R^2/64-5RX^2/242+101UX/132-3V/16+192X^4/1331
    d=L/132+25R^2X/352-RU/144+1836RX^3/14641+689UX^2/5324-353VX/2904+4608X^5/161051.

For q=11:
    a=-11R/4-187X^2/144
    b=-55RX/24+11U/6-253X^3/864
    c=77R^2/192+143RX^2/576+77UX/48-11V/16+385X^4/1728
    d=L/12+143R^2X/576-11RU/144+955RX^3/3456+329UX^2/1728-61VX/144+1225X^5/31104.

The exact SymPy audit [prism_quintic_coefficients.py](../sims/prism_quintic_coefficients.py), blob 946e7505dfc148ac0fa4c46c84103a57b71d1ae5, checks both coefficient identities and the fifth moment identity. All PASS.

## 2. Extreme-coordinate decomposition and common interlacing

The quintic is affine in the triple (rho,sigma,tau) for fixed X,t,m. Rather than relax these moments separately (which loses necessary correlations), choose actual extreme normalized coordinates a=max(0,max u_i), b=max(0,-min u_i). Remove one a and one -b when nonzero. Put D=1-a^2-b^2>=0. Every remaining coordinate w lies in

    [-min(b,sqrt D), min(a,sqrt D)].

For D>0, the actual moment triple is a convex combination, with weights w_i^2/D, of the atom triples

    (a^3-b^3+D w, a^4+b^4+D w^2, a^5-b^5+D w^3).

For D=0 the same formula is independent of w. Thus, for each fixed X,t,m,a,b, the actual depressed polynomial is a convex combination of the atom quintics. If four strictly increasing real test points have signs +,-,+,- for every w in the whole interval, every convex combination has the same signs. Monicity supplies the outer signs and all five roots are distinct and real. This is a sufficient common-interlacing certificate with only five scalar parameters and one of them enters cubically.

By simultaneous sign reversal of all squared variables one may take X>=0. Normalize homogeneously by max(X,m,4|t|)=1, except the all-zero case which is immediate. Four closed charts cover the normalized domain: 0: X=1; 1: m=1; 2: t=1/4; 3: t=-1/4. The other X,m are in [0,1], t in [-1/4,1/4], a,b in [0,1] and D>=0. If m=0 the normalized moments are irrelevant. Ignoring any additional feasibility constraints on X,t,m,a,b only enlarges the domain, so a chart PASS proves the corresponding actual case.

## 3. Exact interval method and run status

The executable [prism_quintic_cert.cpp](../sims/prism_quintic_cert.cpp), blob 290efedbfa064d825d3ab6f78280a15e8c9cca98, performs deterministic binary subdivision of each four-dimensional chart. Interval endpoints are signed dyadic integers with denominator 2^40; products use signed 128-bit intermediates and directed rounding, requiring arithmetic signed right shift (static_assert). Every accepted box has four strictly ordered dyadic sign-test points. The atom polynomial evaluated at each point is cubic in w. Cubic Bernstein coefficients bound the entire w-interval, both by direct interval evaluation and by centered interval automatic differentiation (mean-value enclosure) in the four chart parameters. The residual w range is enlarged outward using an integer ceiling square root of the upper bound for D; a box is discarded as infeasible only when that upper bound is negative. The w interval can be subdivided up to four levels. Floating-point root proposals determine candidate points but do not determine acceptance. Both children of every unresolved chart box are visited; a resource/depth failure is explicitly not PASS.

Reproduce with g++ -std=c++17 -O3 prism_quintic_cert.cpp -o prism_quintic_cert; run ./prism_quintic_cert q chart 100000000 (or a larger budget). Completed whole-chart runs:

| q | chart | nodes | leaves | max depth | status |
|---|---:|---:|---:|---:|---|
| 10 | 2 | 61995 | 30998 | 20 | PASS |
| 10 | 3 | 8002421 | 4001211 | 29 | PASS |
| 11 | 1 | 15646017 | 7823009 | 39 | PASS |
| 11 | 2 | 12181 | 6091 | 16 | PASS |
| 11 | 3 | 619901 | 309951 | 25 | PASS |

At 13:35:44 UTC, the other three monolithic runs were still processing without a completed certificate: q=10 chart 0 at 36.2 million nodes, q=10 chart 1 at 36.1 million, q=11 chart 0 at 30.2 million. These are progress counters, **not chart passes**. Further end-of-run status belongs in the agent handoff. No claim is made for all q=10 or all q=11.

The [checkpointable shard driver](../sims/prism_quintic_shard.cpp), blob 4766208b20667c5a71a02d8cf234446118bd5967, includes the exact same acceptance routine and partitions a,b into a grid of closed dyadic subboxes. Compile it similarly and use ./prism_quintic_shard q chart grid ia ib node_budget checkpoint_path, with grid dividing 2^40 and 0<=ia,ib<grid. A full grid of independently PASSing shards covers a whole chart. It writes atomic checkpoint state periodically and on budget exhaustion (exit 3); run again with the same shard identity and checkpoint path to resume. Exit 2 is unresolved precision/depth, exit 4 invalid checkpoint. Checkpoints are trusted continuation state, not independent proof objects. Test: q=11 chart=2 grid=2 ia=0 ib=0, budget 100 produced CHECKPOINT at 100 nodes (47 leaves, 7 pending); resumption with budget 1000000 produced PASS 1103 nodes, 552 leaves, depth 12. The unused included monolithic main triggers a compiler return-type warning when renamed; it is not called by the driver. This new driver enables future parallel chart completion without repeating already checkpointed shards. The old monolithic in-progress runs did not serialize their frontiers, so their incomplete work is not resumable from the log counters alone.

## 4. Finite Ehrhart residual checks and next degree

Conditional on the full squared-hyperbolicity theorem for a degree q, the previous cone-to-Ehrhart transfer handles K>=q+1. The existing parameterized exact DP/Sturm code [prism_quartic_residual.py](../sims/prism_quartic_residual.py) (q=10 and 11) passes every K<q+1 profile under the same clipped C<=k hypotheses:
- q=10: 8205 profiles, total numerator degrees 126055.
- q=11: 13966 profiles, total numerator degrees 234860.

These exact finite results are unconditional for those enumerated profiles, but do not remove the need for the three unresolved continuum charts above. To extend to q=12,13, fix the normalized third moment before taking residual atom mixtures, since the degree-six symbol includes its square. The residual measure with fixed first moment has extreme distributions supported on at most two points: for finite support this follows directly by perturbing three positive weights along a nonzero vector annihilating the mass and first moment, and inducting on support; limits handle compact interval support. With the third moment held fixed the remaining higher moments enter affinely. A common-interlacing check for these two-atom extremes would therefore suffice, but no such check has been completed.

Independent review of the interval implementation and novelty pending. No new complete original conjecture or full quintic-degree theorem is claimed.
