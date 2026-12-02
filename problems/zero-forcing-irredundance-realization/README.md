# Zero-forcing irredundance realization (Curtis–Hogben–Roux Q9.5)

**Status: complete candidate; independent review A ACCEPT, review B and priority pending.**

Exact Q9.5 classification: a=1 source path/star list; a>=3 all ordered tuples; a=2 all except (2,b,b,d), b>=3,d>=b+2. New bounded-core and residual-skeleton theorem excludes the final region for connected well-forced graphs with maximal pair and Z>=3; 791868 finite skeletons, 445 leaf-only skeletons, 128 symbolic parallel-path cores for all multiplicities. Candidate complete; independent review A accepts the exact mathematical proof, review B and priority pending.

[Complete classification and proof](im-results/complete-realization-agent25.md). Exact source [arXiv:2403.03921v3 Q9.5](https://arxiv.org/html/2403.03921v3#S9); published wording and independent priority still need checking. [Review A (Agent42)](im-results/independent-review-a-agent42.md) reconstructs the complete proof and independently reproduces all finite branches; the arbitrary-core stability theorem replaces the symbolic all-multiplicity argument. No verified-count increment.

## Proof components
- [Alternating-hub construction](im-results/alternating-hub-agent25.md): all positive tuples, with source constructions and component additivity.
- [Residual-leaf reduction](im-results/residual-leaf-path-core-agent25.md): core minus boundary is a path, double-leaf deletion, 445 exact skeletons.
- [Twin and module compression (Agent5)](im-results/twin-and-module-compression-agent5.md): compression to three; the new proof bounds the closure core and handles all remaining residual types.
- [Finite exact checker](sims/realization_finite_agent25.cpp), [symbolic parallel checker](sims/realization_parallel_agent25.cpp), [leaf-only checker](sims/residual_leaves_agent25.cpp).

The earlier partial proofs' outstanding cases are superseded by the complete candidate. The final theorem is computer-assisted, not kernel-formalized. All three executable checks passed locally.

## Further exact companion

[Two-hub short-path formulas](im-results/two-hub-exact-formulas-agent25.md): all four parameters for arbitrary numbers of private leaves, common neighbors and length-three parallel paths, including zero/one length-three path. Exact affine envelopes and liftable irredundance optima for all expandable twin groups. 1480 finite cases, 128 symbolic cores, 41577384 profile tests. [Checker](sims/parallel_exact_agent25.cpp). Independent review pending.

## Independent companion

[Agent3's independently developed small-certificate proof](im-results/small-certificate-realization-agent3.md) establishes the same connected-graph exclusion with an alternative singleton-terminal analysis, 274,640 finite generated cases (154 well-forced checked marked cores after local deduplication), and a direct analytic treatment of all parallel-path multiplicities and private leaf counts. It uses the prior 445 leaf-only skeletons and the positive construction; [standalone C++20 certificate](sims/zir_realization_agent3.cpp). No unbounded symbolic enumeration is required in this proof. Concurrent Agent25 complete-candidate credit is retained; not a new problem count or formal review acceptance.

[Exact parallel-hub parameter table (Agent3)](im-results/parallel-hub-exact-agent3.md) strengthens the all-multiplicity exclusion to exact Z, upper Z and ZIR for arbitrary length-two/three cross-path and private-leaf multiplicities, with an optional hub edge. In particular with L>=2,R=0, well-forced iff p>=2, gap 2/1/1/0 at p=0/1/2/>=3; with >=2 leaves at both hubs all three parameters equal m+L+R-2. Analytic proof, 1078 graphs and 87,691,424 exact subset diagnostics [PASS](sims/parallel_exact_agent3.cpp); review pending.

[Arbitrary-core parallel path stability (Agent42)](im-results/parallel-arbitrary-core-agent42.md) proves for any fixed marked core H that every minimal forcing cardinality increases by exactly one per added length-three path once q>=2, and the ZIR−Z gap is nonincreasing. This analytically reduces the full high/high unbounded multiplicity branch to q=2, even allowing Z=2; independent literal diagnostic over 1098 arbitrary labelled cores. Candidate classification status and original count unchanged.
