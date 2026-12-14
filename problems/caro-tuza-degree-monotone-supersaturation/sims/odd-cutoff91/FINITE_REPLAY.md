# Agent 91 finite scalar Lean certificate

## Scope

These Init-only Lean 4.36.0-rc2 modules certify the exhaustive finite scalar reduction used by the proposed sharp odd cutoff at k>=200. They do not formalize finite simple graphs, maximum cuts, paths, or the derivation of the scalar inequalities from those graph objects. Those mathematical reductions are stated in the accompanying manuscript. The file names and theorem types keep this boundary explicit.

The main theorem is `OddFinite91.fullFiniteCoverage`: for every natural k with 200<=k<600, the dynamic conclusion holds below 250 and the static conclusion holds from 250 onward. The proof uses all integers in each interval; no random samples or selected test points occur. Every numerical leaf is proved with `decide +kernel`, not `native_decide`, and each resulting module is independently replayed by `leanchecker`.

### Static part, 250<=k<600

For each k and every j in {0,1,2}, `checkJ k j` checks all ten ordered high-count profiles. Each profile includes every m from zero through its exact rational upper bound, inclusive. The threshold is D=ceil(1723k/5000). This represents 728,889 profile states and 1,050 separately proved (k,j) declarations.

| Ordered high counts (p,q) | m/k upper bound |
| --- | --- |
| (0,0) | 10/357 |
| (1,0), (0,1) | 1219/10000 |
| (1,1) | 1737/10000 |
| (2,0), (0,2) | 1709/10000 |
| (2,1), (1,2) | 477/2000 |
| (3,0), (0,3) | 449/2500 |

### Dynamic part, 200<=k<250

For every j in {0,1,2,3} and 0<=m<=floor(406k/1000), a common threshold D is chosen from d0,d0+1,d0+2,d0+3, where d0=max(ceil(7k/20), floor((t+6)/4)+1), and t=k+m+j(j+1). The checker requires 4D>t+6 and all ten ordered pairs p,q>=0 with p+q<=3 at that same threshold. Thus its Boolean structure is an existential threshold outside the universal profile check. There are 18,336 such (k,j,m) groups, corresponding to 183,360 profile states at the accepted threshold, and 200 separately proved (k,j) declarations.

## Exact declaration count and final theorem

Across the eight source modules there are 1,266 explicit `theorem` declarations. They comprise 1,250 per-(k,j) numerical leaves, one additional initial k=250 numerical theorem, and 15 assembly/scalar lemmas. Therefore 1,251 declarations use `decide +kernel`. This is a count of explicit source theorem declarations, not automatically generated internal Lean declarations.

The main declaration has the exact type:

```lean
theorem fullFiniteCoverage (k : Nat) (hlo : 200 ≤ k) (hhi : k < 600) :
    if k < 250 then DynamicConclusion k else StaticConclusion k
```

Here `DynamicConclusion k` quantifies every j<4 and asserts `checkDynamicJ k j = true`; `StaticConclusion k` quantifies every j<3 and asserts `checkJ k j = true`. The finite Bool predicates expand to the complete m/profile checks described above. This theorem alone does not establish their analytic graph-to-scalar interpretation.

## Modules

Compile in the following dependency order. The five static modules and the dynamic module may be compiled independently after the core.

| Module | Content |
| --- | --- |
| OddFinite91 | Nonnegative exact arithmetic predicate, interval assembly lemmas, scalar leaf-support and terminal lemmas, k=250 initial test |
| OddFinite91Dynamic | Every k=200..249 and j=0..3 |
| OddFinite91Static1 | Every k=250..319 and j=0..2 |
| OddFinite91Static2 | Every k=320..389 and j=0..2 |
| OddFinite91Static3 | Every k=390..459 and j=0..2 |
| OddFinite91Static4 | Every k=460..529 and j=0..2 |
| OddFinite91Static5 | Every k=530..599 and j=0..2 |
| OddFinite91Complete | Quantified union covering every 200<=k<600 |

## Portable replay

Use the official Lean 4.36.0-rc2 Linux distribution. All imports are these local modules or implicit Init; no Mathlib or Std installation is needed. Place all eight source files in one directory and put that directory in LEAN_PATH. For each module in dependency order, run:

```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o Module.olean Module.lean
leanchecker --verbose Module
```

Run `sh replay_finite.sh` from this package directory. The script sets the local module search path and uses the commands above. The original workspace supplied official runtime bytes through an ephemeral wrapper because disk space was constrained; a normal official Lean installation does not need that wrapper.

The numerical leaf declarations are axiom-free. The interval-assembly and scalar arithmetic lemmas may use standard Lean logical axioms (`propext`, `Classical.choice`, `Quot.sound`); `sorryAx` and custom proof axioms are forbidden. Compiler warnings are treated as errors.

## Reproduction records

`finite-replay/manifest.json` records each exact source SHA-256, compiled object SHA-256, compiler/kernel exit code, elapsed time, and corresponding log name. Complete success requires the manifest top-level status to be PASS and each of the eight modules to pass its declared phases. The core was strictly compiled before orchestration and then independently replayed in the recorded run. Source hashes are checked after every phase to prevent a source edit from being associated with a stale successful build.

The first parallel attempt hit the environment memory limit; the recovery uses exactly one compiler or kernel process at a time. This sequential mode is recommended for constrained machines. It writes one bounded log per phase and retries only a transient disk-full failure. Large ranges are assembled from small numerical theorems so the kernel does not need to hold one monolithic reduction for the entire table.

The later weighted-incidence support and harmonic refinements in the 140/90/61/49/43 extensions are deliberately absent from this frozen cutoff-200 predicate. Those have separate analytic proofs and exact Python certificates. See the package README for their explicit verification scope.

## Observed completed run

All eight modules passed strict compilation and separate kernel replay. The full aggregate passed at 16:13:33 UTC on 14 December 2026; the requested fresh core compile/replay record completed at 16:13:56 UTC. The recompiled core object is byte-identical to the earlier independently replayed object. The final manifest records compiler and kernel return codes of zero for every module. The final theorem uses only standard `propext`, `Classical.choice`, and `Quot.sound` axioms; numerical reductions are axiom-free. Parallel memory pressure and one disk-full write failure were recovered without changing any frozen source. Their records remain in the evidence directory.
