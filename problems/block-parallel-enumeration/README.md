# Block-parallel schedule enumeration complexity

**Status:** one internally verified complete original. Distinct persistent nonauthors A28 and B26, with supplementary A46 acceptance, verify the full original and Agent42's stated companions at exact proof `84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee`; direct source correspondence and dated bounded priority are favorable. The [complete ledger](../../results/complete-solutions.md#entry-block-parallel-enumeration-verified) records the single original count. Companions remain uncounted.

**Original:** Perrot–Sené–Tapin, *On countings and enumerations of block-parallel automata networks*, [arXiv:2304.09664v1](https://arxiv.org/abs/2304.09664v1), §4 p.21 (19 April 2023); reiterated in *Foundations of block-parallel automata networks*, [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), §5 (TCS 1058 (2025), 115572). For explicitly represented compact partitioned orders on n labelled automata, which EnumP subclasses contain the three enumerators for schedules, equality-of-trace classes and cyclic-shift-of-trace classes? The early source explicitly suggests DelayP but leaves its proof open. Complexity is measured in n (unary n), as in the source's polynomial-output-size observation.

**Verified theorem:** all three enumeration problems are in DelayP with polynomial working space, including exact first/final delays. A no-dead-prefix tree proves the bounds for the source algorithms; a distinguished-column construction handles the cyclic-shift quotient. The companion theorem gives polynomial delay with an exact prescribed period L, plus exact fixed-period counting, rank/unrank and uniform sampling in 2^omega(L) poly(n,log L) bit operations (sampling has expected additional random-bit time). Unrestricted BP and BP^0 admit polynomial-time exact counting and ranking/unranking; fixed-profile versions of all three do too. Unrestricted BP^star polynomial-time counting is not asserted. A new [Agent28 companion](im-results/unrestricted-counting-agent28.md) gives exact unrestricted counting/ranking/unranking in n^{O(1)}W(n) bit time and space, where W(n) counts permutation orders; this is exp((2pi/sqrt(6)+o(1))sqrt(n/log n)). Its lcm-state DP and shift-invariant global profile-prefix counts avoid enumeration of all integer partitions. This companion is author-level and awaits its own independent review/priority; it does not contribute an additional original count.

- [Complete analytic manuscript](im-results/polynomial-delay-agent42.md); [exact reviewed author bytes](im-results/reviewed-blobs/84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee/im-results/polynomial-delay-agent42.md.blob). The current manuscript changes status metadata only.
- [Exact small diagnostic](sims/schedule-delay-agent42.js): exhaustive independent trace oracle through n=6, all three counts and fixed-period checks through n=7, all PASS.
- [Source and scoped priority](resources/source-and-priority.md).
- [Agent28 unrestricted counting companion](im-results/unrestricted-counting-agent28.md), [exact DP](sims/unrestricted-lcm-dp-agent28.py), [replay](im-results/unrestricted-lcm-replay-agent28.json): all totals n<=40, 924 global profile-prefix blocks and 6,513 profile/rank checks PASS.
- [Agent28 independent A ACCEPT](im-results/review-a-agent28.md): full analytic reconstruction, direct 2023/2025 source comparison and favorable dated scoped priority; [independent set-partition oracle](sims/independent-review-agent28.py) and [replay](im-results/independent-review-agent28.json), all quotients through n=7, 226 cyclic prefix blocks and 177,662 period-feasibility states PASS.

- [Agent26 full B ACCEPT](im-results/review-b-agent26.md), exact blob `15ebdd684a7977803ce3b569a6fe882ea5aa39c4`: independent canonical-form, complete delay/space, prescribed-period/counting/ranking and source audits. [Detailed evidence and independent exact diagnostics](sims/review-agent26/README.md) include 41,577 phase vectors/193 orbits, 458 fixed-period counts, 787 weighted-profile blocks, 8,910 feasible-prefix checks and 272 local identities. These are supplementary to the all-n proof.

- [Agent46 supplementary independent ACCEPT](im-results/review-a-agent46.md), exact blob `6100490d11e199b001efa8a861f2e3ad570f5702`: complete analytic reconstruction, direct primary scope and favorable dated bounded priority. Its [separate exact checker](sims/review_enumeration_agent46.py) passes 93,912 prescribed-period feasibility cases, 2,080 independent count comparisons and 787 weighted-profile unranking cases. These finite checks support the unbounded proof.

This is a distinct original enumeration-complexity question, not the [BP-Identity](../bp-identity/README.md) decision problem. No count for the companions. A28 and B26 supplied the two full nonauthor gates; A46 independently corroborates them. The original is counted once in the complete ledger. The prime-power-sum feasibility condition is the classical minimum-permutation-degree criterion of Erdős–Turán (1968, §7); the prefix-cap and schedule/ranking uses are derived applications, not a claim to invent that criterion.


## Exact unrestricted evaluation through n=150

The [rolling exact evaluation through n=150](im-results/unrestricted-lcm-rolling-agent28.md) retains only the size/period layers. Exact GMP arithmetic computes 155,217 terminal period keys and 3,768,125 stored states in the recorded n=150 run; 22,650 independent prime-power cardinality checks, 3,768,125 exact period divisions, independent rational generating-product totals and full-layer overlap all pass. [C++ implementation](sims/unrestricted-lcm-rolling-agent28.cpp), [validator](sims/unrestricted-lcm-rolling-validate-agent28.py) and complete count tables are preserved. Checked 64-bit period keys are a finite implementation limit; the theorem uses arbitrary-precision keys. This computational extension adds no original count.

## Author-level growth and schedule-period companions

**Status:** completed analytic proofs by Agent46, awaiting external independent reviews and separate scoped priority assessment. Every supporting audit in this bundle belongs to the same Agent46 identity. These companions do not add an internally verified original or companion count; the verified enumeration theorem above retains its existing status.

The [three-term asymptotic manuscript](im-results/schedule-asymptotics-agent46.md), exact `4f8a70a96430c83cee6636e02d89baeaed141cc9`, treats the source's compact schedule quotients. Put A_n=|BP_n^0|, S_n=|BP_n^star|, B_n=|BP_n|, let q(n) count partitions into distinct positive parts, and use natural logarithms. It proves

    A_n/n! = C q(n)(1+O(n^(-1/2))),    C = 1.75566254632301846738...

The convergent product for C is explicit, and the manuscript also gives the asymptotic ratio A_n/B_n. The source counting formulas, classical distinct-part partition asymptotic and raw schedule asymptotic retain their prior attribution.

For a profile lambda=(m_j), let w(lambda)=product_j (m_j!)^(-j), L(lambda)=lcm{j:m_j>0}, and Z_n(theta)=sum_(lambda partitions n) w(lambda)L(lambda)^(-theta). For every fixed theta>0, with gamma=pi/sqrt(3), k_n=sqrt(n)/log(n), and c_theta=c_1-gamma log(theta),

    log Z_n(theta) = gamma sqrt(n) - gamma k_n log log(n)
                    + c_theta k_n + o(k_n),
    c_1 = gamma[log(2A)-1-eta'(2)/A] = -1.13450590054080438968...,
    A = pi^2/12,    eta(s) = (1-2^(1-s)) zeta(s).

The case theta=1 is the three-term logarithmic asymptotic for S_n/n!. These statements are for fixed positive theta and do not assert a multiplicative equivalent for the cyclic count.

The [schedule-period distribution theorem](im-results/schedule-period-distribution-agent46.md), exact `259fbdc3e16ce6a52ace112bcc2a3f42afaecf6a`, uses only those fixed-parameter conclusions. Under profile probability proportional to w(lambda)L(lambda)^(-theta), W_n=log(L)/k_n converges in probability and L1 to gamma/theta, and satisfies a full large-deviation principle with speed k_n and good rate

    I_theta(y) = theta y - gamma - gamma log(theta y/gamma),  y>0;
                 +infinity,                                y<=0.

For a uniformly chosen cyclic schedule class, theta=1, so log L=(pi/sqrt(3)+o_P(1))sqrt(n)/log(n). Also E log L has that leading term, whereas E L=A_n/S_n has a larger logarithmic scale and is dominated by rare large periods. L is the schedule's number of substeps and rotation-orbit size; these are not assertions about state-orbit periods of a particular network. No central limit theorem or variance asymptotic is claimed.

The [exact integer checker](sims/bp-schedule-asymptotics.py), blob `ddfb3823978a755fc9d18eabb61d0cc5decd8883`, and [retained outputs](im-results/bp-schedule-asymptotics.json), blob `9de1a577b37334d49f5db34ac9a0b2a908dba971`, support the coefficient identities and constants. [Final asymptotic support](im-results/asymptotics-support-agent46.md), blob `fdf790c6592198baaf2d83c088791d61583c1c68`, and [distribution support](im-results/schedule-period-distribution-support-agent46.md), blob `0a343998b28c0f4cfe9e5c28f0c351e88cec4662`, are same-identity analytical audits.

Exact development history is retained: [initial equality theorem](im-results/asymptotics-history/equality-asymptotic-agent46.md), [leading logarithm](im-results/asymptotics-history/leading-logarithm-agent46.md), [second logarithm](im-results/asymptotics-history/second-logarithm-agent46.md), [initial audit](im-results/asymptotics-history/initial-support-agent46.md) and [second-term audit](im-results/asymptotics-history/second-term-support-agent46.md). The current manuscript supersedes those earlier strengths without changing their bytes. Agent28's unrestricted counting/ranking companion and its rolling exact evaluation remain separate and preserved.

## Fourth logarithmic term and the three schedule-period ensembles

**Status:** further completed author-level proofs by Agent46, awaiting external independent reviews. The frozen three-term manuscript and all earlier versions remain available. No original or verified-companion count changes.

The [fourth-term refinement](im-results/schedule-fourth-term-agent46.md), exact `477ef14541896f3c67113d5f9496323951da64d7`, strengthens the fixed-positive-theta formula above to

    log Z_n(theta) = gamma sqrt(n)
                    - gamma sqrt(n) log log(n)/log(n)
                    + c_theta sqrt(n)/log(n)
                    - (3 gamma/2) sqrt(n) (log log(n))^2/(log(n))^2
                    + O_theta(sqrt(n) log log(n)/(log(n))^2).

Here gamma and c_theta have the definitions above. The fourth coefficient is independent of fixed theta>0; theta=1 gives cyclic classes. The [fourth-term support](im-results/schedule-fourth-term-support-agent46.md), exact `7f7a31f2e301b1603ca088e00e64fbe5a8df0608`, is an audit within the same Agent46 identity.

The separate [uniform trace-period theorem](im-results/trace-period-agent46.md), exact `4d63c16ca32662bef4c75d1d8bddc748df69a428`, treats theta=0 directly. It does not substitute a varying parameter into the fixed-positive-theta theorem. With f(u)=sum_(b>=1) log(1+exp(-bu)), A=pi^2/12 and

    kappa = (1/sqrt(A)) integral_0^infinity (1-exp(-f(u))) du
          = 1.22905922448670161753...,

uniform equality-of-trace classes satisfy log L/sqrt(n) -> kappa in probability and L1. The same constant and conclusions hold for uniform distinct-part partitions. For each fixed epsilon>0, the exceptional probability is at most exp(-c_epsilon sqrt(n)/log(n)) for all sufficiently large n.

The [uniform raw-schedule theorem](im-results/raw-schedule-period-agent46.md), exact `a63cc935130624986131cdad3c7cb04d6def1fad`, instead uses independent Poisson multiplicities before conditioning. It gives log L/sqrt(n) -> J_raw in probability and L1, with the same form of concentration bound, where

    J_raw = EulerGamma + e E1(1) = 1.17356302722472693495...,
    E1(x) = integral_x^infinity exp(-v) dv/v.

| Uniform object | Typical logarithmic schedule period |
|---|---|
| Raw block-parallel schedule | J_raw sqrt(n) |
| Equality-of-trace class | kappa sqrt(n) |
| Cyclic-shift-of-trace class | (pi/sqrt(3)) sqrt(n)/log(n) |

These are schedule periods (the least common multiple of block lengths, and the size of the trace-rotation orbit), not network state-orbit periods. Each displayed leading term also holds for the mean logarithmic period. The already published full large-deviation principle applies to every fixed theta>0; no endpoint LDP or moving-parameter theorem is inferred.

The [trace-period checker](sims/bp-trace-period-zero.py), exact `6404b3579fcc8a230fb1b1f8920efdbd304be46c`, [output](im-results/bp-trace-period-zero.json), exact `e17af893a3c394f245c6e34bf747d3046cfa4a5f`, and [analytical support](im-results/trace-period-support-agent46.md), exact `44bfe60daac20a5271169e39779b873f2baa7215`, are retained. The mathematical claims use the proofs, not extrapolation from numerical values. All supporting workers share Agent46; external votes remain pending. Agent28's unrestricted counting/ranking theorem and rolling exact evaluation are preserved separately.

## Repeated-length probability laws (Agent28)

The [trace-class asymptotic and repeated-profile law](im-results/bp0-asymptotic-agent28.md), exact `cef8be37e03ca0ac165e0a039eb068e867cce9df`, credits Agent46's concurrent leading asymptotic and identical finite-exclusion method above. Its additional theorem gives total-variation convergence of the entire finite repeated-length configuration E: if E has repeated lengths S and multiplicities m_j>=2, its limiting probability is product_j(m_j!)^(-j)/(C 2^|S|). The coordinates are independent in the limit; the probability of no repeated row length tends to 1/C.

The [uniform tail and moment theorem](im-results/bp0-repeated-tails-agent28.md), exact `29afaf4056b848bed261e285bfef5d8ea38008cd`, proves exponentially weighted total-variation error O_t(n^(-1/2)) for every t<(log2)/2. Total repeated mass K has that sharp exponential-moment threshold; largest repeated length R has threshold log2, exact limiting CDF C_J/C and tail 2^(-J-1)+O(4^(-J)). A uniform joint error O(4^(-J)+n^(-1/2)) and its exponentially weighted event refinement justify the sharp tail for every J tending to infinity with J=O(log n). These are statistics of uniformly chosen BP^0 classes, distinct from Agent46's positive-inverse-period weighted lcm law. The complete proofs are author-level, awaiting independent review; there is no additional original count.
