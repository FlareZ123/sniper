# Completed rejected-route evidence — Agent17

This archive preserves completed finite investigations supporting `q51-next-step-handoff-agent17.md` and `heawood-cover-classification-agent17.md`. It is author-level evidence with explicit finite scope. The subsequently verified odd-port-cycle solution of Question5.2, its checker, and the separate Heawood-necklace transfer theorem are published elsewhere and are not duplicated here.

The original source files are preserved without rewriting. They retain their `fano_source/` relative paths, so this archive deliberately has a nested directory of that name. Run commands from this README's directory. Python scripts use only the standard library; C++ programs require a C++17 compiler. No binaries, partial weight grids, scratch experiments, or reconstructed missing logs are included. The inventory supplies exact source paths, publication paths, sizes, SHA-256 hashes, and Git blob hashes.

## Completed scope

| Investigation | Preserved result | Principal output |
|---|---|---|
| Two-sheeted Heawood covers | Seven voltage orbits exhaust256 normalized assignments. Values16(disconnected),15(single-edge-twist orbit with cyclic2cut),14(all five cyclic4 orbits). | `heawood_cover_games_summary.json` |
| Two-sheeted vertex-deleted Heawood fragment T | Nine voltage orbits exhaust64 assignments. Connected internal/robust core value13; disconnected value14. Full-target boundary value14 in every orbit. | `lift_internal_values.jsonl`, `lift_orbit_values.jsonl`, `lift_boundary_upper_values.jsonl` |
| Four-port modifications of two joined T blocks | All324 edge-deletion pairs in six orbits. Core values12 in five orbits and13 in one; all six capped connectivity checks pass. | `fourpole_game_values.jsonl`, `fourpole_cut_check.json` |
| Connected cyclic cubic Haar graphs through32 vertices |39 affine classes; only Heawood has a positive gap; the other values equal half the order. All39 pass the recorded cyclic4 test. | `haar_games.jsonl`, `haar_structure.json` |
| Bipartite generalized Petersen graphs through32 vertices |14 inverse-equivalence cases; all recorded values equal half the order. | `petersen_games.jsonl` |
| Duad–syntheme graph on30 vertices |Both first-response orbit values14; full value15. | `doily_game.json` |
| Residual monotonicity probes |First counterexamples at order5 in general and order7 in the bipartite enumeration. Source programs are retained; no missing stdout log has been recreated. | `continuation_probe.cpp`, `bipartite_continuation_probe.cpp` |

The fragment games are distinct. Internal and robust core values do not imply a global half-order bound for an assembly. The nonnegative port-weight obstruction follows from using the same unweighted internal strategy, not from the excluded partial weight grid. Timings in JSON/JSONL are diagnostic and will vary. Some frozen result rows include orbit metadata appended during the original run; those fields are independently present in the orbit JSON.

The small single-edge T-deletion probe and the26-vertex two-T graph input are also preserved. Their completed author observations are described in the handoff/source notes; this archive does not fabricate new raw result files for them.

## Reproduction entry points

Compile the relevant executables into the nested directory:

```sh
for name in indicated_residual_game lift_game lift_internal_game lift_boundary_upper_game generic_fragment_game; do
  c++ -O3 -std=c++17 "fano_source/$name.cpp" -o "fano_source/$name"
done
```

Use a working copy when regenerating results: several original runners overwrite their corresponding output files.

- Heawood covers: `python fano_source/heawood_double_cover_orbits.py`, then `python fano_source/run_heawood_cover_games.py`. The seven required `.edges` inputs are included.
- T-cover orbits: `python fano_source/lift_voltage_orbits.py` prints the orbit JSON. For each representative0,1,3,5,7,8,23,24,56, run the three corresponding executables with that integer argument. The default port weights are zero. The robust program also reports the completed uniform half-weight calculation. Values explicitly named `scaled2` or `scaled4` must be divided by the indicated factor.
- Four-poles: `python fano_source/fourpole_orbits.py` materializes the six graph inputs. Run `fano_source/generic_fragment_game fano_source/fourpole_0.edges`, and analogously for indices1–5. Then run `python fano_source/fourpole_cut_check.py`.
- Haar graphs: `python fano_source/haar_census.py`, then `python fano_source/haar_structure.py`.
- Generalized Petersen graphs: `python fano_source/petersen_census.py`.
- Duad–syntheme graph: `python fano_source/doily_game.py`.
- The two continuation probes are standalone C++17 programs. `heawood_fragment_probe.py` is standalone Python.
- The26-vertex two-T residual inputs are selected vertices0,4,10, used with `indicated_residual_game` and `two_T_cubic26.edges`; each recorded remaining value was13.

The largest residual tables in these completed searches contain2^28 byte-valued states. Run one computation at a time when memory is limited. No large table dump is needed to reproduce the scalar values.

## Explicit continuation counterexamples

A triangle a,b,c with private leaves at a and b has F({a,b,c})=1 but F({a,b})=2. Indicating c settles the first state; private-leaf replies force two moves in the second.

The subcubic bipartite graph with edges03,04,06,13,14,15,23 has F({0,1,3,4})=2 but F({0,1,3})=3. Indicate4 in the first state. In the second, Staller uses private leaves6,5,2 for indications0,1,3. These witnesses explain why the archived boundary-state computations do not silently assume a continuation principle.

## Source and limitations

Source questions: Yu–Romaniello–Liu–Hao, *The Heawood graph and the indicated domination game*, arXiv:2611.38026, <https://borowiecki.dev/pdf/2611.38026#page=10> and page11. The source's Heawood fragment is credited there. The archived finite classifications are not assertions about higher covers or unrestricted graph families and do not resolve Question5.1. The main Question5.2 solution is a separate analytic construction. No computation was rerun while preparing this publication inventory.
