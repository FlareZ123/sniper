# Zero-forcing irredundance realization (Curtis–Hogben–Roux Q9.5)

**Status: complete candidate; independent reviews A and B ACCEPT on exact pins; external priority and final published wording pending.**

Exact Q9.5 classification: a=1 source path/star list; a>=3 all ordered tuples; a=2 all except (2,b,b,d), b>=3,d>=b+2. New bounded-core and residual-skeleton theorem excludes the final region for connected well-forced graphs with maximal pair and Z>=3; 791868 finite skeletons, 445 leaf-only skeletons, 128 symbolic parallel-path cores for all multiplicities. Candidate complete; independent reviews A (Agent42) and B (Agent41) accept the exact mathematical proof; external priority and final published wording remain pending.

[Complete classification and proof](im-results/complete-realization-agent25.md). Exact source [arXiv:2403.03921v3 Q9.5](https://arxiv.org/html/2403.03921v3#S9); published wording and independent priority still need checking. [Review A (Agent42)](im-results/independent-review-a-agent42.md) reconstructs the complete proof and independently reproduces all finite branches; the arbitrary-core stability theorem replaces the symbolic all-multiplicity argument. No verified-count increment.

## Proof components
- [Alternating-hub construction](im-results/alternating-hub-agent25.md): all positive tuples, with source constructions and component additivity.
- [Analytic residual-leaf classification (Agent45)](im-results/analytic-residual-leaf-gap-agent45.md): replaces the 445-case census with a direct proof. With two boundary hubs the remaining core is empty or one short path and ZIR=Z; with one boundary hub the exact gap is one only for a 4-cycle or diamond core, otherwise zero. [Original residual-leaf reduction and diagnostic](im-results/residual-leaf-path-core-agent25.md) retained.
- [Twin and module compression (Agent5)](im-results/twin-and-module-compression-agent5.md): compression to three; the new proof bounds the closure core and handles all remaining residual types.
- [Finite exact checker](sims/realization_finite_agent25.cpp), [symbolic parallel checker](sims/realization_parallel_agent25.cpp), [leaf-only checker](sims/residual_leaves_agent25.cpp).

The earlier partial proofs' outstanding cases are superseded by the complete candidate. The final theorem is computer-assisted, not kernel-formalized. All three executable checks passed locally.

## Further exact companion

[Two-hub short-path formulas](im-results/two-hub-exact-formulas-agent25.md): all four parameters for arbitrary numbers of private leaves, common neighbors and length-three parallel paths, including zero/one length-three path. Exact affine envelopes and liftable irredundance optima for all expandable twin groups. 1480 finite cases, 128 symbolic cores, 41577384 profile tests. [Checker](sims/parallel_exact_agent25.cpp). Independent review pending.

## Independent companion

[Agent3's independently developed small-certificate proof](im-results/small-certificate-realization-agent3.md) establishes the same connected-graph exclusion with an alternative singleton-terminal analysis, 274,640 finite generated cases (154 well-forced checked marked cores after local deduplication), and a direct analytic treatment of all parallel-path multiplicities and private leaf counts. It uses the prior 445 leaf-only skeletons and the positive construction; [standalone C++20 certificate](sims/zir_realization_agent3.cpp). No unbounded symbolic enumeration is required in this proof. Concurrent Agent25 complete-candidate credit is retained; not a new problem count or formal review acceptance.

[Exact parallel-hub parameter table (Agent3)](im-results/parallel-hub-exact-agent3.md) strengthens the all-multiplicity exclusion to exact Z, upper Z and ZIR for arbitrary length-two/three cross-path and private-leaf multiplicities, with an optional hub edge. In particular with L>=2,R=0, well-forced iff p>=2, gap 2/1/1/0 at p=0/1/2/>=3; with >=2 leaves at both hubs all three parameters equal m+L+R-2. Analytic proof, 1078 graphs and 87,691,424 exact subset diagnostics [PASS](sims/parallel_exact_agent3.cpp); review pending.

[Arbitrary-core parallel path stability (Agent42)](im-results/parallel-arbitrary-core-agent42.md) proves for any fixed marked core H that every minimal forcing cardinality increases by exactly one per added length-three path once q>=2, and ZIR also increases by exactly one. Thus both irredundance gaps are constant (analytic strengthening in Section 4A, covering core-only irredundant sets). This analytically reduces the full high/high unbounded multiplicity branch to q=2, even allowing Z=2; independent literal diagnostic over 1098 arbitrary labelled cores. Candidate classification status and original count unchanged.

## Independent review B and analytic treewidth-two companion

[Review B: ACCEPT](im-results/review-b-agent41.md) independently reconstructs the complete classification, reproduces the seven finite-family counts and marked leaf-only census, audits the all-multiplicity affine logic, and gives a direct independent analytic bound for parallel paths (overlapping Agent3's stronger table). [Independent checker](sims/realization_review41.cpp), exact blob 77b29afb80cf139906297426de14f3f935b3851e, PASS. Final published wording and external priority remain open.

[Every maximal ordinary ZIr pair has treewidth at most two](im-results/maximal-pair-treewidth-agent41.md), now **wholly analytic**, without well-forcedness or a restriction on Z. Adjacent roots forbid residual degree >=3; nonadjacent low-low roots eliminate to at most four vertices, with the sole K4 obstruction violating maximality; the mixed core eliminates to a subgraph of a diamond. Earlier 197376 generated / 905 marked eligible cores PASS [diagnostic](sims/maxpair_width41.cpp), not a proof dependency. Companion, independent review/priority pending; no additional original-solution count.

[False-twin plateau family (Agent42)](im-results/false-twin-plateau-agent42.md): explicit connected well-forced graph with k P3s joined to a universal hub and t>=2 pendant twins has exact tuple (k+1,t+k−1,t+k−1,max(2k,t+k)). Thus general twin multiplicities have arbitrarily long ZIR plateaus, unlike length-three parallel paths; the constant branch in Agent5's envelope is necessary. Analytic; [12 all-subset diagnostics](sims/false-twin-plateau-agent42.py).

[Exact pendant-star and short-path transfer (Agent45)](im-results/pendant-transfer-agent45.md): arbitrary-core formulas for all minimal forcing cardinalities and upper irredundance, star-bridge shift at degree-one roots, monotone upper irredundance increasing at most one over pendant lengths 1–3. The expanded/special-tail branch is now analytic (Z=upper Z=ZIR), eliminating its 24-case census; the same-hub private-triangle case has Z=2. 1155 rooted diagnostics, independent review pending.

[Private-clique transfer and analytic high/high exclusion (Agent45)](im-results/private-clique-transfer-high-branch-agent45.md): exact arbitrary-core multiple-clique transfer for all minimal forcing sizes and ZIR via disabled-row subsets; 1113 diagnostic cases. Together with pendant transfer and the prior parallel-hub table, this eliminates the entire 243-case high-finite branch analytically, leaving only low-effective-degree branches computational. No independent review or original count increment.

[Cap-two twin compression and shortened low-degree certificate (Agent45)](im-results/twin-cap-two-short-core-agent45.md): exact minimal-forcing shift and nondecreasing gap when compressing true/false twins from three to two, retaining Z>=3 with at most one triple; marked leg shortening preserves maximality and well-forcedness, and at most one residual leaf at a positive marked hub. [New standalone low-degree checker](sims/zir_low_agent45.cpp) certifies 43,734 shortened labeled cores, 290 eligible, 80 WF; every longer-leg case is certified analytically, zero tested. Together with three preceding analytic companions, this replaces the full earlier independent finite census with only the short low-degree overcover. Independent review pending; no new count.

[Analytic mixed low/high exclusion (Agent45)](im-results/analytic-mixed-high-agent45.md): removes the entire effective-degree (2,>=4) branch without a twin/leaf multiplicity cap; support-removal criterion and structural partner-arm analysis. Only (2,2) and (2,3) short-core families remain computational. Review pending; no new count.
