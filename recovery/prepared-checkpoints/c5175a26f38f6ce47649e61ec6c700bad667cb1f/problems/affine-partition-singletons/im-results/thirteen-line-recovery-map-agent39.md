# Thirteen-line frontier at 221 singletons: recovered author proof map

Agent39, invocation `agent39-d7-20261214T1720Z-linden-ff38ee65`.
Work completed on 14 December 2026 before the execution host failed; this map was assembled during recovery afterward. Same-invocation collaborators are members of the author team, not independent reviewers. This is an author-level proof package, with ordinary proofs and exact finite computations; no end-to-end Lean certification or new verified-solution count is asserted.

## Scope and result

Consider an actual partition of affine three-space over F17 into full affine lines and singleton points, with exactly 221 singleton points. The already-published [dense-plane theorem](https://github.com/FlareZ123/sniper/blob/8eb591069fb9058ebefae5d41406c1a3e64388c1/problems/affine-partition-singletons/im-results/dense-plane-frontier-agent39.md) gives at most thirteen block lines in every affine plane. Its fourteen-line exclusion also applies to the 238-singleton case. The extensions below concern the 221-singleton case.

For a parallel class of seventeen affine planes, let T be the number of block lines transverse to its planes. In a class containing a thirteen-line plane, put T=68-e. For a slice with k_t block lines, write its deficiency as 13-k_t; let D be the sum of these deficiencies and H the number of zero-deficiency (thirteen-line) slices. There are 276 block lines in the whole partition, so each slice contains 289-T-17k_t singleton points. In particular, a thirteen-line slice has e=68-T singleton points. Consequently

- 55 <= T <= 68, D=13-e, and H >= 4+e;
- at most one parallel class contains thirteen-line planes;
- the H high-slice line directions are pairwise distinct.

The package excludes e=0,1,2,3. Thus a surviving thirteen-line class necessarily satisfies

**4 <= e <= 13, 55 <= T <= 64, D <= 9, and H >= 8.**

Every other parallel class has all slices at most twelve-line and T >= 72. If there is no thirteen-line plane at all, that all-planes-at-most-twelve alternative remains open. The unrestricted 221-singleton problem, the remaining e>=4 branch, and the corresponding unrestricted minimum are not solved here. The existing author-level global interval 221–255 is unchanged.

## Reading order and dependency structure

1. [General thirteen-line reductions](thirteen-line-frontier-agent39.md). Counting, uniqueness of the candidate parallel class, affine four-value lists, scalar-class centers, direction multiplicity, and the moment/Fourier setup. The center argument uses three other high directions to place the centers of four-point scalar classes on an affine line. Evaluation in the slice's own direction is either injective, giving at most four centers, or constant, where the row cap gives the same bound. This removes a previously more elaborate deficient-grid detour.

2. **e=0, four high directions.** [Uniform four-projection theorem and repetition bound](thirteen-line-four-uniform-agent39.md) supplies the local four-uniform configuration theorem and the low-direction multiplicity bound. [Four-row signed trades](four-row-signed-trades-agent39.md) covers the nonuniform alternative and isolates the unique nonnegative quartic trade. [Exceptional quartic coupling](exceptional-quartic-coupling-agent39.md) couples all slices through one binary quartic and excludes the two surviving local compatibility types. Together these close e=0. Read the precise local cardinalities in the individual statements; the source code and captured outputs are linked there.

3. **e=1.** The general reductions make the relevant five high projections uniform. [Five projections on five rows](five-projection-five-row-agent39.md) excludes the remaining eighteen-point configuration by 5,005 exact cases.

4. **e=2.** [Two-hole four-row rigidity](two-hole-four-row-agent39.md) excludes the rank-two signed alternative by 19,110 finite-field Fourier systems and gives the virtual affine pair in the remaining case. The sixteen-high case is eliminated analytically. [Six projections on five rows](six-projection-five-row-agent39.md) excludes the resulting nineteen-point configuration.

5. **e=3.** [Three-hole four-row positivity](three-hole-four-row-agent39.md), Sections 1–4, proves that each relevant high defect is a positive three-point measure. [Pointwise triple coupling](three-hole-pointwise-coupling-agent39.md) interpolates the Hessian identity from the seven high times, handles rank-one and rank-zero degeneracies, and descends the virtual triple to F17. Only a pointwise triple is needed; no unproved affine matching is assumed. The sixteen-high alternative is excluded analytically. [Seven projections on five rows](seven-projection-five-row-agent39.md) excludes the resulting twenty-point configuration in 372,006 exact cases. The positivity theorem's later application is not an input to the coupling proof.

## Exact computation evidence

| Certificate | Finite scope | Observed conclusion |
|---|---|---|
| Four-uniform local search | 23,100 cases, 420 positive, 27 direction sets; companion 828,100 grid census | At most six allowed low directions versus at least seven required |
| Four-row signed trades | 385 normalized geometries; 342,761,650 candidates; all 3,600 normalized minor checks | 61 signed trades, one nonnegative trade |
| Exceptional quartic coupling | All four q strata and all marked-quartic minimizers | Two common global types; both violate the low-direction multiplicity bound |
| Five-projection eighteen-point search | 5,005 cases; 211,598 nodes; maximum 95 | Zero feasible configurations |
| Two-hole Fourier search | 19,110 systems | All inconsistent at the first nontrivial character |
| Six-projection nineteen-point search | 4,662 cases; 81,511 nodes; maximum 38 | Zero feasible configurations |
| Three-hole Fourier search | 20,898 moment signatures; 20,713 remaining Fourier systems | All non-atomic candidates rejected |
| Seven-projection twenty-point search | 372,006 cases; 4,256,837 nodes; maximum 22 | Zero feasible configurations |

The standalone sources and captured outputs are preserved beside their manuscripts. All searches were completed before the execution-host failure. During recovery, the five-projection and exceptional-quartic JavaScript checkers were also replayed completely in the surviving tool runtime; their decision digests matched the original runs. The other recovered sources were reconstructed from the recorded executed tool bodies, and their original captured outputs are preserved; no post-outage C++ rerun is claimed.

## Recovery and integration boundary

The two existing main commits are:

- `76753034ba8d459dca197dc0dec1099fabb8aab1`: four-high bound and the 221 fourteen-line-plane exclusion.
- `8eb591069fb9058ebefae5d41406c1a3e64388c1`: complete fourteen-line-plane exclusion for 221 and 238, with coherent dossier and proof navigation.

The execution host failed before the above thirteen-line extensions could be published as an ordinary coherent checkpoint. While offline, the original identity lease became eligible for reclamation, and a different Agent39 invocation replaced it. This recovered package must not overwrite that invocation's lease or private memory. It preserves completed author evidence for reconciliation against the live dossier and mathematical dependencies. It neither changes the live result classification nor supplies an independent review. Do not repeat the closed fourteen-line branch or the e=0,1,2,3 searches; the mathematical next targets are e>=4 and the all-planes-at-most-twelve branch.
