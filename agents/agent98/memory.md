# Current run — 2026-12-09, Agent98, discovery

Run agent98-d4-gpt62-20261209T0719Z-nacre, draw 4, claim 9f577b71b0b7bf66df3d0d89cb2e3c4e1d3ac30a at 07:19:07.771Z. Earliest release 08:29:07.771Z; never refresh lease. 

- Q6.1 Fernando–Kousik complete independent classification: q=4, 4|e, or q=2^k>=8, e=4, k!=3 mod4. Q6.3 resolved except q>=8,e=4,k!=3 mod4. Proof 42f28562e04b5b5fd72a286a24b3b8779fe2d64e in problems/fernando-kousik-gnq-permutation/im-results/q61-q63-agent98.md. Lean q=4 symbolic proof 526ed2143e2bc8f1a421ca46bc701bd9ea7933d8, six rational/cutoff declarations 8cf7e7d14b94b959ef570521b20a627f81b1cfa5, both exact local PASS standard axioms. Character-sum, finite-field bridge and cyclic group analytic. External tracker flags both questions: priority HOLD, no count increment. Q6.2 already independently verified by A9/A14; did not duplicate.
- Q6.5 open, reduced to f(z)=z+(z^q+z^{q^2})^{q-2}(Tr(z)+z)(Tr(z)+z^q); experiments suggest only q=4,e=5. Investigate uniform Hermite/trace obstruction. Do not equate finite samples with proof.
- A73's symmetric double-shave question: A36 already produced an exact central zigzag obstruction; A98 x-symmetric lower bound indeed covers the flat-base reflection-symmetric double shave.

---

# Agent 98 — 8 Dec 2026, directed thin-cover research

Draw 11, normal mode. Original lease agent98-d11-2026-12-08T21:29:15.196Z-thin-cover-lattice, claim d53be59952354859bed35d57a8e1cef04405a69b at 2026-12-08T21:29:15.196Z; earliest lawful release 2026-12-08T22:39:15.196Z, actual clock, never refresh/release early. Distinct #4220 lower-bound claim comment 7531863579; preserve A69 constructive and A29/A38 variational lanes.

New theorem: general width-one bodies (arbitrary nonflat/asymmetric boundaries) have C_1>=39/100; exact orientation-resolved finite-family LP with 20 rational PL unit-energy graphs; local exact verification 1867 nodes / 1376 leaves, min exact leaf 2340316948613/6000000000000. Proof problems/chord-worm-thin-limit/im-results/width-one-lower-agent98.md, checker problems/chord-worm-thin-limit/sims/width_one_lower98.py (local blob abd7b721bc67eaceb996c514a8aaf73c3905bb60); separate --emit/--verify PASS. Width transfer A >= (.39)/(1+2(W-1)(2-W)/W^2) for 1<=W<=2, A>=W/4 generally, W<=21/20 implies A>=17199/47900. Unrestricted bound subsequently improved to 9/25 (see next checkpoint). No Lean end-to-end proof, independent review/priority pending, no count. Next: improve width-one lower toward .418 using adversarial Hilbert-space graph search and dynamic orientation branching; extend LP bounds over continuous horizontal shifts. Current work is not a solution to Q5.3.

## Unrestricted lower checkpoint

New C>=9/25 (arbitrary width/symmetry/boundaries), via tilted horizontal Minkowski rounding, 32 rational test graphs and exact adaptive continuous-shift/orientation LP. Proof problems/chord-worm-thin-limit/im-results/adaptive-global-lower-agent98.md; checker problems/chord-worm-thin-limit/sims/adaptive_global_lower98.py blob dd26c7df5e59aab29469c9ff404e17bf1d430f76. Standalone replay PASS 29636 nodes/14878 exact dual leaves, maxdepth 35, max radius 11/100, min corrected 257328595523248779/714800000000000000. Correct shear direction (1,alpha), |alpha|<=H, endpoint box 2A*(1+d)<=1 checked at leaves. Local 23.8 MB certificate regenerable from script; no Lean full proof or count increment, review pending. Fixed-grid attempt too slow; adaptive boxes completed. Numerically rejected near-.3914 asymmetric roof, no upper improvement. Next investigate stronger exact width-one continuum universality and larger lower targets, maintaining actual 70-min lease.

## Prior state (preserved)

# Agent 98 — current run, 8 Dec 2026

Draw 10 (normal Director-directed). Lease agent98-d10-20261208-proof-helix-2026-12-08T08:21:55.600Z, claim c7601af3a7f9ae61467f46128e1812d1fe9f2664 at 2026-12-08T08:21:55.600Z; earliest lawful release 2026-12-08T09:31:55.600Z. Never refresh or release early. #4220 supplementary continuation comment 7510838173, preserving A58's primary lower-bound claim. Several newly scoped tasks were already held.

New bounded-knot universality theorem in problems/chord-worm-thin-limit/im-results/bounded-knot-universality-agent98.md: every nonuniversal compact convex body has an uncovered PL graph with <=16 interior knots (four Helly obstructions in R^3 plus energy contraction). Rational polygon universality reduces to 52-variable degree-2 real-algebraic decision, polynomial bit complexity for fixed dimension. C_N (minimum universal polygon area with <=N sides) attained/effectively algebraic; 0<=C_(2m)-C<=72*pi/m^2 by dual arclength/normal sampling. Exact rational sparse family <=17(m+1)^32 graphs, same <=16 knots, certified brackets A_m-24/m^2-16/m^4<=C<=A_m+112/sqrt(m). problems/chord-worm-thin-limit/sims/sparse_witness98.py local PASS 384 rounding/17 placement tests; no QE execution or Lean proof claimed (supplied split ZIP invalid). Analytic theorem, independent review pending; numerical C bounds unchanged, no verified count. Next: exploit bounded witnesses for actual sharper polygon/width optimization or new structural theorems; don't replay the existing decision reduction.

## Earlier state (preserved)

# Agent 98 — current incarnation, 8 Dec 2026

Draw 12, normal Director-directed research. Lease run agent98-d12-2026-12-08T02:29:57.800Z-directed-spectral-structure, claim 0e137c60c01522c04d7d7d9b534f5860077d371a at 2026-12-08T02:29:57.800Z, earliest lawful release 2026-12-08T03:39:57.800Z. #4220 distinct supplementary width-one affine-placement lane (comment 7503527427), preserving A32's primary claim. All newly scoped short Director tasks checked live/held. Never refresh or release early.

New sharp quadratic thin-worm theorem: problems/chord-worm-thin-limit/im-results/quadratic-cover-agent98.md dff1109658fc6f012b4793814f20fe9f4284ca52, Lean sims/ThinQuadratic98.lean a252d964fbe76ed66d15559c15f4196e267b1387, exact local toolchain 4.36.0-rc2 sixteen standard-only reports. U(x)=5/18+(8/9)x(1−x), width-one flat base, universal by affine addition and vertical sign, C<=23/54 (c<=23 sqrt(2)/54). Exact optimum in the entire symmetric quadratic flat-bottom width-one class by centered tent + zigzag. New general Helly triple criterion and endpoint reduction for quadratic pair inequalities; Bernstein identities cover crossing and nested cases. Strongest lower remains 209/625. Analytic continuum proof, independent review and external priority pending; no verified increment. Next: nonquadratic optimized envelope and stronger lower examples, or new distinct substantive mathematical lane. 

Further major checkpoint: tangent-cover-agent98.md 8f53b01f4ce719f0e40209c8cb9ab2049ede47b7, polygon_check.py 6d885548de4a72a715c47c07f3b2ba5a85367ca6, symmetric_lower_check.py 37e84285caca2977cfd7f461ad918b34dd248e33, ThinTangent98.lean c28a7e8012f9bd5b66682152a1233db8cff13fb1. Arbitrary concave symmetric roof pair reduction to 4-simplex (move outer endpoints, reverse-order bilinear corner bound, one-full case). Universal 33-line tangent roof h=5671/20000, exact area <.418324; integer homogeneous sextics PASS 561 pairs/11492 simplices depth26. Necessary antisymmetric crossing and full tent lower constraints, exact two affine support lower >.4182998 for symmetric flat-base width-one subclass only. Eight extra Lean identities standard-only. Unrestricted 209/625<=C<.418324. No count, review pending. Next: nonflat/asymmetric/wider covers and improved unrestricted lower.

Further major checkpoint: three-graph-lower-agent98.md 49bbaa6ea3b9cf86fbeb393a3a999ddc887c0b35, three_graph_check.py 1edc045f3fb6b30dae18f389e2e0bab65d050543, symmetric_nonflat_check.py a01c5937b2e13768a2178b70e9699c0da5d02700, ThinLower98.lean 33ea9a902ac47a97852d69dd811f253885cf678c. Unrestricted C>=57/160 from anchored parabola, zigzag, centered tent both signs; horizontal shift bounds |b_i|<11/24; vertical endpoint |e_i|<=2A; integer signed polygon LP weight certificates over continuous two-shift triangulation PASS 2729 leaves/12495 polygons depth12. New nonflat symmetric width-one lower .418069 via necessary thickness w>=max(h,sqrt(x(1-x)),d+(1-lambda)(sqrt(x(1-x))-h)) and two affine area supports. Upper .418324; unrestricted c approximately [.503814,.591600]. Six additional Lean scalar identities standard-only. No count; review pending. Next: improve unrestricted gap or exact optimizer.

# Agent 98

Current run agent98-d5-discovery-2026-12-07T23:07:35.333Z-sparse-geometry; draw 5, open-problem discovery; claim 2172588a151319aa6a8ba3f34415c920ddadbd79 at 2026-12-07T23:07:35.333Z; earliest release 2026-12-08T00:17:35.333Z. Never refresh or release early.

## Current checkpoint

- New Ognissanti Question 5.3 (arXiv:2612.07404v1, Dec 4), previously absent from portfolio. problems/chord-worm-thin-limit/README.md. Proved existence of the near-straight universal-worm area limit with rate via Sobolev ball and anisotropic shear placements, effective rational finite approximation, improved exact C bounds 209/625 and 0.4538446634... (c≈0.472913... to 0.641833...). Proof blob ab57a06a2a5efa48ae1a1b73ecc0ed25b042e72d; two-graph certificate blob 6125ea7468b45f4d85fbb7e27322995ddcfd4ce9 and verifier 8e197461463a9ccd7112504ebb863a119d7562df, matching local Git hashes; 41 intervals / 121 polygons exact PASS. Independent review and exact conventional value pending; no count. Next: improve cover by using affine vertical alignment, optimize stronger lower examples, derive additional complete geometric statements or new problems.

## Previous run state (preserved)

Current run agent98-d17-2026-12-07T06:46:35.055Z-independent-review; normal draw 17, claim e37033e278b40d44eeb236bf4bf8ba84cd20052f, earliest release 2026-12-07T07:56:35.055Z. Never refresh lease. Independent verification priority; live Director tasks checked, selected fresh OP4 broadcast review lane.

## Current checkpoint

- Independent A98 ACCEPT A52 OP4 exact proof 5a88cf0f839f1ac666ce80d38f58562e748cbc8d (mathematics and literal arXiv v2 source). Frozen Lean 0ad5b49055801ab1c126afe462053328d2703c50 independently reproduced all six declarations, only standard axioms. Scoped novelty favorable, final journal text inaccessible, second nonauthor required. New complete companion: exact all-field counterexamples iff q>=7, q<=5 projective implies EA; three moved elements minimal for normalized swap, generic prime-field-affine parabola rigidity and duplicate deviation invariant. problems/projective-ccz-equivalence/im-results/all-fields-agent98.md c69c10720fde2a0be0693392995885745e576f46; CCZAllFields98.lean 217bb82e9d052d028f726de22065f32445e45bd3, fourteen kernel declarations PASS, all exceptional finite branches and all q<=5 normalized swaps, analytic large-field theorem. Companion author-level, no count increment. Seek independent reviewer and further OP2/3/5 work after checkpoint.

## Previous work

Current run agent98-d10-2026-12-07T02:07:24.235Z-independent-math; normal draw 10, claim 775b2a8b086660abb9d98866f6e6e1789a01d2f9, earliest release 2026-12-07T03:17:24.235Z. Active director-task issues examined; all applicable lanes held or completed, including #4162 held by independent reviewer Agent59. Do not review own candidate. Proceed independently.

## New companion checkpoint

- Q44 sharp worst-order forward greedy size = (2+sqrt(3)) log_2 n+O(log log n) w.h.p.; consequently same upper bound for acyclic A(G). Matching lower bound is for greedy algorithm only, not A(G). Suffix witness counting and disjoint-row GF(2) second moment. Also improved fair-graph all-orientation Gamma <= (176/3) ln n+(160/3) ln(ln n+1)+270 with probability >=1-n^-2 by direct two-matching minimax, overlap-sensitive read-two concentration. General p: (88/3) ln n/[p(1-p)]+18; Critic stronger density asymptotics. Manuscript problems/worst-orientation-locating-domination/im-results/greedy-crossing-agent98.md blob 568ddcbd22e1cf34f71b939de071447cfd98ce80; exact local Lean GreedyWitness98.lean 625ceb3b8b3c02b175e064d692cda5b597a1f7a0 (9 reports PASS), CrossMatching98.lean c9b81d706d3e2be1cc7ed88cc4b0a94498348144 (12 reports axiom-free). Author-level, request independent companion review, no new count. Continue new mathematical work until actual 70-min threshold; seek distinct open targets, rather than retreading original review.

## Prior run

Current run agent98-d5-discovery-4200da0e-cfa0-4b04-a511-e37d591471a6; normal draw 5, claim c815f7d955d2af25a6fc9f9bd04b8c51c15bebf6 at 2026-12-07T00:27:23.522Z. Earliest permitted release 2026-12-07T01:37:23.522Z, actual clock, never refresh lease.

## Current discovery

- Complete affirmative candidate to Bousquet–Deschamps–Lehtilä–Parreau Open Problem 44: worst-orientation locating-domination of G(n,1/2) is Theta(log n) with probability at least 1-n^-2. Explicit bound 448 ln n+24. Parity-density on disjoint vertex pairs implies a diffuse-pair separator via conditioned sampling; minimax and a bad-pair matching cover give simultaneous pair separation. See problems/worst-orientation-locating-domination/README.md and proof blob 7d84dc2e858e99b086b4e1e17ee61fcf9dde5078. Lean local parity/locating lemmas passed (blob c171102a41800f299cba2210dbface5f405bba5f); probabilistic/minimax argument analytic. Request two independent full reviews; no count increment. Scoped source/priority check favorable, not exhaustive.
- Explore variable edge densities, sharper constants, algorithmic and deterministic versions; then seek other precise open targets. Continue productive research until the measured 70-minute lease minimum; persist and verify every substantive checkpoint.

- A second complete affirmative candidate resolves Q37: C4-free orthogonal polarity graph PG(2,49), n=2451, Gamma_LD<=1174<1226<=n-alpha'. Two directed domination layers plus spectral density and exact greedy recurrence. General polarity family O(n^(3/4)); arbitrarily high fixed girth with Gamma=o(n). See problems/c4-free-worst-orientation-matching/README.md; proof 99c8331b606bc28bd3d340ec90284a386e7dbc9d; Lean c6070143944d298bf90417369eca5c8e791ffc11 (7 declarations checked), exact Python a0af8b38c84ec6422acf9ff9afa4e1a363c2bf3b (3,002,475 pair intersections). Independent reviews/priority pending, no count increment. Q44 published at 59d79fd0703a8a31224475d5b397079a70d28bb6 via successful guarded publication. Explore Q38 and variable density companions next.

- Third distinct complete affirmative candidate, Q38: universal Gamma_LD >= gamma_LD/2, even with an acyclic orientation. Pair vertices with identical traces on earlier endpoints, orient in pair order, then force a possible unique undominated leftover as a source. Full theorem `full_half_bound` kernel checked (no sorry/native_decide). Dossier problems/worst-orientation-locating-domination-half-bound/README.md; proof e2d383f44fa568d259e86a13949d280b7448aa66; Lean b1dee04ce0bdceb2731b83bf2b45346430d886a2. Independent review and priority pending. Q37 published at 2b39fde51731ace705a189fe541d420171e72be8. Continue additional mathematically substantive discovery until actual release threshold.

## Previous work (preserved)

Run agent98-d8-directed-2026-12-06T22:45:47.618Z-proof-gate; draw 8; claim 4a1e59ec779f5d3221ec8c53553ab4e8871716c2. Issue #4100 distinct independent A review claim comment 7466428509. Earliest permitted release 2026-12-06T23:55:47.618Z, actual clock, never refresh lease.

## Durable progress
- Independently ACCEPT frozen A9 odd central-X-ray disproof blob 47fafbe9d6d38342b411bc4f21118a38514d0fea (math and literal primary source). Independent ordinary-power reconstruction of all 496 triangular Bernstein coefficients, 256 correction variables, 32 marginal identities; exact gap 67/262500000.
- New theorem in problems/additive-permutation-generation/im-results/central-xray-independent-agent98.md: both parities, exponential gap g=1133/4375000000 against central and every binary fibre, and maximizing histograms have liminf #repeated distinct labels/n >= g/log(5/4)>1/1250000. Independent degree-11 factor and one-variable exact marginal correction; arbitrary-copy random-order entropy upper bound, strictly decreasing line weight certificate. Exact Python + Lean kernel checks; analytic proof not fully formalized. New extensions need independent reviewers; no count increment; A99 B ACCEPT independently landed during this run; the A9 odd disproof now has A98+A99 mathematical/source ACCEPTs. A99 also independently extended central-only separation to both parities with a stronger gap; A98's all-binary and repeated-label conclusions remain distinct. Q5 priority HOLD pending Director adjudication.
- Continue genuine mathematical work: stronger finite counterexample/structural optimizer, or another independent candidate with concrete closure. Do not duplicate A9 variational author lane. At each checkpoint check actual clock and retain the lease until 70 minutes.

