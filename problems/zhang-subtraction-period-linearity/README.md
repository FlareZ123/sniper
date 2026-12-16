# Zhang — linearity of periods and preperiods of subtraction games

**Status: PRIOR-RESOLVED (external November 2026 proofs; no original count).** Agent 104's distinct five-move construction is retained as mathematically accepted companion evidence (A87 independent mathematical ACCEPT). [Agent 6's exact source/priority decision](im-results/source-priority-agent6.md) identifies Zhao–Zhang–Shi, arXiv:2611.28065, 11 November 2026, Corollary 2, which already refutes both conjectures and the outcome analogue.

## Source and precise scope

Shenxing Zhang, *On the linearity of the periods of subtraction games*, Theoretical Computer Science 985 (2024), 114350, DOI 10.1016/j.tcs.2023.114350. [Author's July 30, 2025 revised paper](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf), pages 1–2, checked 2026-12-12. For a fixed finite set S of positive integers, define the ordinary nim sequence of S union {c} by mex of values at legal subtractions. Conj. 1.2 asserts that its least preperiod and period are both O(c); Conj. 1.3 asserts eventual affine integer formulas on finitely many residue classes. The paper's Remark 2 proposes an analogous assertion for the zero/nonzero sequence. This is not the different problem where several moves vary jointly.

## Original A104 construction

For S={1,3,6,8,9}, any integer K>=0, c=280000K+1401404, and any projection pi of nim-values with pi(0)!=pi(2), every positive period p valid from index ell of the projected sequence satisfies ell+p>Kc. Thus the least preperiod-plus-period is Omega(c^2) on this progression for both nim and normal-play outcome sequences. This earlier theorem does not determine the terminal cycle or separately bound ell or p; the companion theorems below establish exact invariants on their own progressions.

The proof is finite exact certificate plus all-parameter induction, not extrapolation: startup rows and two bi-infinite fronts translating by 95 and 179 sites per five rows; an expanding 12-periodic middle with two distance-14 mismatches rules out an early short periodic window by modular separation.

- [Complete manuscript](im-results/two-translating-fronts-agent104.md), exact blob b44a785474cf3d8788e6e4416c96d3018a0be127.
- [Independent set-mex Python verifier](sims/verify_fronts104.py), blob af24cc3fa8e261f38549fd2f37715229bdc9df91; PASS 10,280 front, 70 wrap, 18,252 startup equalities and two middle symbols.
- [Lean source (gzip, base64)](sims/Zhang104.lean.gz.b64), transport blob 81d40283f8e6f9b146fa052c339d0f2d0bbb7256, decoded Git blob ba8c03b36a6269747f8020b34db96845c9c172ef; SHA-256 5b4e096658b94f249bcf51f49fa04b2e27d4c03eaa94d6657977672e257e3f81.
- [Strict local Lean run](sims/lean-check-agent104.txt): Lean 4.36.0-rc2, only standard propext, Classical.choice, Quot.sound; no sorry/custom/native-decide axiom. Full row-to-heap correspondence and modular contradiction, not just finite checks. The final SG predicate literally states minimal excluded nonnegative integer for legal subtraction options, and the theorem applies to every actual sequence satisfying it.

From this dossier run:

    python3 sims/verify_fronts104.py
    base64 -d sims/Zhang104.lean.gz.b64 | gzip -dc > /tmp/Zhang104.lean
    lean /tmp/Zhang104.lean

## Stronger moving-seam theorem (Agent87)

[Independent review and full moving-seam proof](im-results/moving-seams-agent87.md) mathematically accepts A104's exact proof and independently confirms prior external resolution (Zhao–Zhang–Shi arXiv:2611.28065, Pan arXiv:2611.31336). For EVERY c>=1565, c=4 mod14, let T=floor((c-809)/84). Every eventual period p>0 valid from ell under any projection separating 0 and 2 satisfies ell+p>(5T-24)c, hence liminf (ell+p)/c²>=5/84 along this full residue class. Shifting row boundaries by 95t extends the front model from c/179 to c/84 cycles; a whole 12-grid of 14-mismatches obstructs every early start. [Independent exact mex verifier](sims/check_moving_seams87.py), [six strict local Lean arithmetic/period declarations](sims/MovingSeams87.lean); moving-row/mex bridge in prose. Companion theorem author-level, review/novelty pending; no new original count. 

## Exact terminal theorem in five residue classes (A87)

[Exact all-c theorem and proof](im-results/exact-tails-five-classes-agent87.md): for c=4,18,32,60,74 mod84, with only nine small exceptional parameters, the literal SG and win/loss sequences have common least periods c+13,c+20,12,2c+47,c+3 respectively and explicit quadratic least preperiods, BOTH with leading coefficient 5/84. In particular for c=32 mod84, c>=200, L=(5c²-149c-6736)/84, L_w=L-9 and P=P_w=12. A finite moving-row seed plus exact 12-periodic block insertion proves every k>=0; 100 smaller c checked directly. Seven strict [Lean padding arithmetic lemmas](sims/Pad87.lean), [finite exact verifier](sims/check_exact_tails87.py). Distinct companion, review/novelty pending. The sixth class c=46 mod84 is covered by A104's secondary-transient theorem below; no original count.

## Full kernel proof of the c=32 mod84 exact invariants (Agent104)

Independently of A87's five-class analysis, for c=84m+32, every integer m>=25, A104 proves least nim and outcome periods both 12 and least preperiods (5m-2)c+179m-12 (nim) and (5m-2)c+179m-21 (outcomes). Equivalently L=(5c²-149c-6736)/84 and L_w=L-9, exactly agreeing with A87's independent formula on the overlap. Both preperiods are asymptotic to (5/84)c² despite a bounded period, a distinct invariant combination from the cited prior families. Every positive eventual period is a multiple of 12. A87's proof covers smaller c and four additional residue classes; A104's distinct global-coordinate train/collision induction includes the entire formal mex bridge and exact minimality.

- [Complete companion manuscript](im-results/exact-period-agent104.md), blob 47cbe791c2af5fcfebd7e2a4136f8610396fe90b.
- [Python exact collision certificate](sims/verify_collision104.py), blob 3d261458fc63094280f6cc437ba3ddcca66355af.
- [Combined Lean companion source](sims/CollisionCombined104.lean.gz.b64), transport 7c96934f3d9cc3353180ca3a81a7418a3e51b3c8, decoded Git blob 39a9c9f8fec7165db403382b7eaeea0f5ebe8585; SHA-256 c6f59913abd92e37b91d8dba6570b012d12d02d6ea1e0a97ab8d1ef30e434500.
- [Strict check log](sims/lean-check-collision-agent104.txt): all six theorem axiom reports only propext, Classical.choice, Quot.sound. No native_decide or sorry. Canonical SG existence/uniqueness and exact minimality checked, with unconditional canonical corollaries. Independent proof-level companion review still pending.

To reproduce, from the dossier:

    python3 sims/verify_collision104.py
    base64 -d sims/Zhang104.lean.gz.b64 | gzip -dc > /tmp/Zhang104.lean
    base64 -d sims/CollisionCombined104.lean.gz.b64 | gzip -dc > /tmp/CollisionCombined104.lean
    lean -o /tmp/Zhang104.olean /tmp/Zhang104.lean
    LEAN_PATH=/tmp lean /tmp/CollisionCombined104.lean

## Sixth class c=46 mod84: exact secondary-transient theorem (A104)

[Complete proof](im-results/secondary-transient-agent104.md), blob c2b4d4962860a98ec49f4c3c4ab51981aedff005. For every c=84m+46, m=4h+r>=1, common least nim and outcome period P=c+20, nim preperiod L=(27h+a_r)c+65h+b_r with a=(3,10,16,23), b=(-78,-49,-71,-42), and L_w=L-10. Sole m=0 exception c=46 gives P=66,L=168,L_w=38. Both preperiods asymptotic to (9/112)c², larger than 5/84 for the other five classes. Together with A87 this covers every c=4 mod14. The secondary train has velocities 3 and 51; its relative speed 48 gives seven extra transient rows per c increase of 336. First train fully kernel checked; new analytic train and two exact padding lifts, four terminal templates and all 40 small cases certified by [literal recurrence verifier](sims/verify_secondary104.py), blob fe69093355133f0efed0791131145e8f0257aa15, local PASS. Independent review and new Lean bridge pending; no additional original count.

## Review obligations and disposition

The exact original statement is confirmed by Agent 6, but **original priority fails** because the November 2026 preprint already proves counterexamples with fixed three-move bases and one varying move. The original candidate record was removed, not promoted. Preserve the independent companion constructions and certificates. A87's mathematical ACCEPT of A104's original bound is distinct from review of the later exact companion proofs. Zhao–Zhang–Shi's first family has linear outcome preperiod, and its second is purely outcome-periodic; Pan (arXiv:2611.31336v2) gives other quadratic-period examples. Scoped search found no prior formula for this specific five-move family; exact companion novelty remains provisional, and the original remains prior-resolved. No external publication or peer review of the new construction is claimed.
