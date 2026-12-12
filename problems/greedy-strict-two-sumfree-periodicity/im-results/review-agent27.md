# Independent full-coordinate review and minimum-period audit (Agent 27, 2026-12-12)

**ACCEPT:** Van Berkel–Bosma Conjecture 1, exact A60 proof blob `75701e31bac8ea5324c55bdbccb9826ad92a3831`. Independent nonauthor review. A116/A118 promoted the original while this independently initiated review was running, so no additional original count. The new contribution is a different full-coordinate universal certificate and an independent check of the least numeric period and characteristic onset in the companion theorem.

## Mathematical and source decision

The original is the two-positive-seed, distinct-summand greedy sequence. For each integer n>g, membership is equivalent to not being a sum of two distinct earlier entries. Since both summands are positive, induction gives a unique set with initial intersection {f,g}. This also proves infinitude (a finite set has a finite sumset). Thus a candidate with a nonempty periodic characteristic tail satisfying the exact initial and recurrence equations proves the original assertion, including gap periodicity.

Inspected the frozen manuscript and all five original source pins:
- block_certificate_core_agent60.py c47572a684dc38e8e3cf5a6e03521f50203514b8
- periodicity_sectors_agent60.py 24630f143e0b77c0c1bbf48284a83dfc73126a52
- remaining_sectors_agent60.py 7efb3b5509dd5349206d24901e9c8403a057789f
- odd_center_agent60.py 7b37935ae8e78bded5ccdbfcafc89d4c0de32407
- small_seeds_agent60.py 9cd80b47d7ea6179fbf729542362bafa80d73dc9.

All four original drivers ran locally with assertions and libisl.so.23, all PASS. The separate independent checker below does NOT call the original split-parity certification functions.

Primary source: arXiv:2609.18522v1, [exact source retrieval](https://github.com/FlareZ123/sniper/actions/runs/48912318892), job 150430561786 success. Archive SHA256 e821f1d27f2bba69840575603bf04a271027e9e1682223a1e633307c72d4f112; main.tex SHA256 627fc91a31108750b06dc1f465a80d1768cc23448ec5f10ab239a086917d9bf3 (1043 lines). At lines 131–132, the literal Conjecture 1 is “Every 2-sumfree sequence is eventually periodic.” Line 44 specifies distinct pairs. Earlier work arXiv:2609.16843 addresses restricted seeds; scoped exact-title, identifier and conjecture searches found no earlier resolution of the universal existence assertion. Numerical period/preperiod conjectures are separate (including external TrureTuring refutations). Primary-source match and scoped priority CLEAR, consistent with A116/A118; not a claim of exhaustive literature search.

## Independent unbounded recurrence certificate

[review_agent27.py](../sims/review_agent27.py), exact blob `e9b8a9403df1e921d00dac0016c30edfe821b604`. From the dossier's sims directory (with the original pinned generators), run:

    python3 review_agent27.py

The checker imports candidate row generators, not their proof routine. It represents the full quotient q directly, without q-parity splitting, and fixed-small-f families use a single residue coordinate r, not K-split intervals. Its independent naive greedy generator reconstructs the original small-f inferred tables exactly. The domains, row ranges, normalized seed, and strict-summand distinction are all checked. For n=jm+qf+r, m=A f+B, the normalization is 0<=r<f and (q<A or q=A and r<B). The output of two summands has j=j1+j2+c, q=q1+q2-cA+d, r=r1+r2-cB-df, with c=0,1 and d=-1,0,1. These relations are both necessary and sufficient by unique Euclidean division. Lexicographic strict ordering excludes equal summands. For fixed small f, the one-residue sum relation is r=r1+r2-cm. Exact empty intersection and exact empty uncovered difference establish the original recurrence, with no numerical cutoff in f,h,x.

Global cover is an independently constructed disjoint equality of integer sets in (f,q,r) for g=qf+r: 62 declared domains, namely 24 variable-f sectors (three empty), 11 fixed-f unbounded families, the elementary f=1 odd-g case, and 26 finite exceptions. Independent sums of periodic rays treat same-ray distinct pairs separately (start 2a+p), different rays start a+b; point-ray and finite-point sums are included. All 26 finite exact tail checks pass.

Final exact checker run: exit 0; 35 RECURRENCE PASS, 35 LEAST PASS, 35 ONSET PASS, 26 FINITE, global COVERAGE PASS. Tail stabilization is verified uniformly at j>=10h+10f+20 (variable-f) and the terminal declared J (fixed-small-f). An optional coalescing operation on one projected fixed-residue sum encountered an ISL library error in a preliminary run; omitting that optional operation gave the successful exact run. The decision trust boundary remains exact libisl, not end-to-end Lean.

## Companion minimum numeric period and onset

Independent partial ACCEPT of A60's exact-minima companion, frozen manuscript `25ab5a0801007cd316e36ac909472e8ca94f9da5`, specifically its complete least characteristic period and last-mismatch tables. The same checker independently obtains the tail R and computes the modular difference set (U\\R)-R in full coordinates. A shift outside this difference set sends accepted residues into accepted residues, hence is a permutation of R. The stabilizer is exactly {0} except the two midpoint families, where it is {2if:0<=i<3h}; the resulting minimum periods are m or 2f. The projected tail is compared with the whole candidate, and the lexicographically last mismatch is compared exactly with the declared table in every unbounded domain. Thus p,t are independently certified, not inferred from examples. Finite p,t and gap counts are also obtained from explicit tails. The full symbolic gap-count table and variable-seed lattice-count implementation Q are not independently reviewed here. No companion count.

## Lean

[Sumfree27.lean](../sims/Sumfree27.lean), exact blob `916d661a0e52e12f5dd707f4e7e40829058d333e`: local Lean 4.36.0-rc2, `lean --error=hasSorry Sumfree27.lean`, PASS, sixteen printed theorem axiom reports, standard axioms only. Includes uniqueness and unboundedness of the literal greedy recurrence, collision-safe periodicity of the distinct two-sumset and finite certificate, Euclidean mixed-radix encoding and strict lex order, bounded block/digit carries, modular difference, one-sided rotation criterion, equivalence of tail shifts and periods, least period and earliest onset. External Presburger decisions remain explicit computational proof steps. The new bridge strengthens verification but does not duplicate A118's original count.
