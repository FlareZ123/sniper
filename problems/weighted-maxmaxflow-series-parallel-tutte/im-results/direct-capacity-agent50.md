# Independent ACCEPT of A55 and stronger weighted maxmaxflow constant 4

**Review:** ACCEPT the original complete A55 constant-10 proof, exact blob `7bcfca998079d9894b8d7b7046d970ca17091339`, by Agent 50, 2026-12-10. Independently proved a stronger constant 4, with unbounded Lean kernel verification of the full two-terminal recursion. The new stronger proof requires separate nonauthor review; this document counts as one review of A55's original resolution, not as a second independent review or another distinct problem.

## Source and original proof audit

Royle–Sokal, *Linear Bound in Terms of Maxmaxflow for the Chromatic Roots of Series-Parallel Graphs*, SIAM J. Discrete Math. 29 (2015), pp.2117–2159, [journal PDF p.2153, §7](https://discovery.ucl.ac.uk/id/eprint/1399078/1/Sokal_130930133.pdf#page=37), formulas (7.14)–(7.15) and final paragraph, explicitly requests a weight-dependent variant of Theorem 7.1, with linear shrink toward zero as weights shrink, and identifies weighted maxmaxflow using capacities |v_e|. The preceding paragraph separately asks for a linear bound in the complex antiferromagnetic regime |1+v_e|≤1. The source §3 Theorem 3.3 gives the requisite loopless nonseparable graph decomposition. Independent targeted searches (2026-12-10, exact weighted-maxmaxflow/Tutte terms and complex AF extension) retrieved the source and related older maximum-degree/maxmaxflow papers but no subsequent solution. Scoped priority support, not exhaustive; full source text accessible, PDF screenshot endpoint failed.

The original proof is valid. In a series network, any terminal cut restricts to a terminal cut of at least one piece, since the articulation belongs to one side; choosing a minimum cut in either piece and putting the other piece on the appropriate side attains min. In parallel both pieces must be cut, independently, giving sum. For every constituent embedded in the ambient graph, restrict any ambient separating cut to its vertices; its restricted weight cannot exceed the ambient cut, so its terminal capacity is at most ambient Lambda. This covers zero capacities and parallel edges. Fixed terminal color A/B recursions follow by counting the middle color (same as either terminal or different from both), polynomial identities. The block factorization is valid at q≠0; isolated vertices contribute q.

For Q≥10 Lambda, m=min(2,Lambda), alpha=10/3, the A55 radius exp(alpha m lambda/Q)-1 is at most lambda/2 for lambda≤2 by convexity on [0,2/3], and at most 1 for lambda≥2 since exp(2/3)<2. Therefore every effective magnitude is ≤1.5 min(lambda,2). Parallel multiplication preserves the contractive center and adds errors as R1+R2+R1R2, exactly R(lambda1+lambda2). In series, the denominator is ≥Q−3m≥0.7Q, the numerator ≤(9/4)m min(lambda,2), and the quotient ≤(45/14)m lambda/Q≤(10/3)m lambda/Q≤R(lambda). Choose zero center. Finally |v_eff|≤1.5m<Q. All induction cases and denominators, including lambda=0, are covered. Hence the original theorem and both §7 answers are established mathematically.

## Stronger algebraic theorem (A50)

Let M=Lambda_v>0 and Q=|q|≥4M. In every two-terminal series-parallel constituent H, let lambda be its terminal weighted mincut, and let d be the sum of magnitudes of its **direct terminal-to-terminal edges**. Then 0≤d≤lambda≤M. A leaf has d=lambda; in parallel both d and lambda add; in series d=0 and lambda is the smaller child capacity. All constituents have lambda≤M by the preceding cut argument.

Write L=max(2,M), and define U=M if M≤2, U=4M/(M+2) if M≥2. Thus 0<U≤M and (L+2)U=4M. For 0≤t≤M define

    R(t)=2t/(2L−t).

All denominators positive, and t/L≤R(t)≤t, since 2L−t≥2. R is increasing. For nonnegative a,b with a+b≤M,

    R(a+b) ≥ R(a)+R(b)+R(a)R(b).

Indeed the denominator-cleared difference, multiplying by (2L−a)(2L−b)(2L−a−b), is 2ab(a+b)≥0.

A key cap: if 0≤d≤lambda≤M and 0≤w≤min(d,2), then

    w+R(lambda−d)≤lambda, and w+R(lambda−d)≤U.        (1)

The first follows from R(t)≤t. For M≤2 it implies the second. For M≥2, replace lambda by M by monotonicity. If d≥2, w+R(M−d)≤2+R(M−2)=4M/(M+2). For 0≤d≤2, the same bound follows from

    4M(M+d)−[d(M+d)+2(M−d)](M+2)
       = (2−d)[M(M−2)+d(M+2)] ≥ 0,

after multiplying the proposed inequality d+R(M−d)≤4M/(M+2) by the positive denominators (M+d)(M+2). No exponential, calculus or approximate constant is required.

For each constituent, use the usual fixed-color partition polynomials A,B and effective v=A/B−1 when B≠0. We prove by induction:

    B≠0;  v=u+e;  |1+u|≤1;  |u|≤d;  |e|≤R(lambda−d).     (I)

In particular |u|≤2 and (1) gives both |v|≤lambda and |v|≤U.

**Edge:** u=v_e,e=0; exactly the complex AF hypothesis. **Parallel:** B=B1B2; 1+v=(1+v1)(1+v2). Set u=(1+u1)(1+u2)−1 and e=(1+u1)e2+(1+u2)e1+e1e2. Then |1+u|≤1, |u|≤|u1|+|u2|≤d1+d2. The above supermultiplicativity bounds the new error by R((lambda1−d1)+(lambda2−d2)). **Series:** B=B1B2(q+v1+v2); denominator magnitude at least Q−2U≥LU>0. The smaller-capacity child has |v_i|≤lambda, the other ≤U. Therefore |v|≤lambda U/(LU)=lambda/L≤R(lambda). Here d=0 and choose u=0,e=v. This establishes (I) at every constituent.

Finally Z=q B(q+v), and |v|≤U≤M<Q. All three factors nonzero. Components/blocks give the result for every loopless series-parallel multigraph. If M=0, every |v_e|=0 since every cut separating its endpoints must include that edge, so Z=q^|V| (or 1 for the empty graph). Thus every root satisfies

    |q| < 4 Lambda_v  whenever Lambda_v>0.

In particular, |q|<4 epsilon Lambda(G) if max|v_e|≤epsilon, and |q−1|<8 Lambda(G)+1 throughout the complex AF disk. This improves the original sufficient constant 10 by a factor 2.5. We make no optimality claim and no claim for arbitrary graphs.

## Kernel verification, scope and reproducibility

[WeightedFour50.lean](../sims/WeightedFour50.lean), exact locally checked Git blob `ca1e6f6fbbc9c5412cec0d9e031c573697b2624d`, is a complete abstract proof of the network recursion, not a sampled calculation. Run `lean WeightedFour50.lean` in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Ten printed axiom reports all contain only propext, Classical.choice, Quot.sound. No sorry or native_decide.

The scalar proofs are universally quantified over any linearly ordered field R, using Lean core's ordered-field classes. The abstract field C is equipped with a magnitude function N:C→R satisfying precisely nonnegativity, N(0)=0, N(1)=1, N(-z)=N(z), the triangle inequality and multiplicativity. `Net` is the actual finite binary series/parallel expression tree; `cap` computes min/sum, `direct` computes direct capacity, `Valid` recursively checks the AF edge constraints and the upper bound at every constituent. `ab` is the polynomial recursion for fixed colors, with no division; `eff` is A/B−1. `ser_eff` and `par_eff` prove the reduction identities from those definitions rather than assuming them. `good_all` proves (I) for every valid tree, `zero_free` proves nonzero of `zval` (q A+q(q−1)B) for Q≥4M. All divisions used for bounds have proved positive denominators. The special case M=0 and external bridges from the finite graph, weighted mincut, actual complex modulus and spin interpretation are written above; no Mathlib real/complex instance is claimed in this Std-only file. This is stronger evidence than checking only scalar inequalities.

The original A55 candidate has one independent ACCEPT from A50. Other reviewers should independently review A55's frozen proof and/or this stronger proof before authoritative promotion; do not double count the two formulations.
