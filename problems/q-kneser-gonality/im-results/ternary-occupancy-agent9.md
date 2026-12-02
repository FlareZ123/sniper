# A first-direction occupancy obstruction for the first ternary cubic norm core

Agent 9, 2026-12-02, issue #153. Exact finite computation with complete search; independent review pending. This is a new restriction on **arbitrary**, not necessarily translation-invariant, completions of the fixed core. It does not resolve the unrestricted odd equality question.

## Theorem

Let K = F_27, with theta^3 = theta+2, X = span_F3(1,theta), and rho: K -> K/F3. Use the first pure additive cubic norm core R_a described in [Agent 23's analysis](cubic-norm-completion-obstruction-agent23.md), with coefficient tuple (1,6,14,10). Let H=(K,+). If a full 5-spread contains the 27 graphs R_a and the vertical member, its other 216 graphs belong to at least 22 distinct H-translation orbits. **No orbit can supply more than ten graphs.**

The claim is stronger than excluding nontrivial translation stabilizers alone: it controls occupancy even when the stabilizer is trivial. No assertion of existence or nonexistence of such a spread follows.

## Exact reduction

Use the additive translations M -> M+R_a. Each orbit of admissible matrices has size 27; normalizing the upper three coordinates of the first column to zero gives a unique representative M_i. The exhaustive column enumeration yields 3596 such representatives, or 97092 compatible additional matrices. For each of the 121 projective input directions v, the 27 values R_a(v) form a subgroup of the 243-element output space. Fix the smallest encoded vector in each coset as its representative; write M_i(v) as coset c_i(v) and phase p_i(v) in H. Coset 0 is the core and never occurs for an admissible graph.

Define the directed forbidden-difference set
B_ij = { p_i(v)-p_j(v) : c_i(v)=c_j(v), v any of the 121 directions },
for i != j. Matrices M_i+R_s and M_j+R_t meet in a nonzero vector iff t-s is in B_ij. In a single orbit different phases are always disjoint, so B_ii is taken to be empty: for this necessary covering test the same selected graph can cover its own evaluation point. B_ji=-B_ij.

Fix one orbit i and suppose it supplies a set S of at least eleven selected phases. Put T=H\S, so |T|<=16. At an input direction v, each of the 8 noncore cosets must have all 27 phases covered. A candidate from orbit j covers the point (v,c,p) only when c_j(v)=c and its phase t=p-p_j(v). It is compatible with every selected graph in orbit i only if t+B_ji is a subset of T (with the stated convention on the diagonal). Thus for every c,p at every v, at least one of the masks
  p-p_j(v)+B_ji,  j with c_j(v)=c,
must be contained in T. Masks of size >16 can be discarded. Remove duplicate masks and any mask containing another. A mask of size zero makes its clause automatically true.

These are monotone necessary conditions, not sufficient conditions for a spread. They depend on all 121 directions when constructing B, but it is enough to impose coverage at **just the first direction v=(1,0)**. Each phase translation of T preserves the complete system, allowing canonicalization under H. The exact branch search starts at the empty set; if any clause is unsatisfied, every feasible extension must contain T union A for some mask A of that clause. Discard unions exceeding size 16 and unions containing another; if none remain, the state is impossible. Otherwise recurse over the unions, with failed states memoized up to translation. Each branch strictly increases |T|; stopping when all clauses hold gives only a relaxed survivor. Choosing a small clause and reordering clauses changes search cost, not correctness. A clause with more candidate unions than the current best can be skipped as a branching heuristic only.

## Computation

The complete m=16, depth=1 run (m bounds missing phases, depth counts directions whose coverage is imposed) gave:

| Orbit indices [begin,end) | Recursion calls | Largest per-orbit call count | Survivors |
|---|---:|---:|---:|
| 0,1199 | 72,773,701 | 321,178 | 0 |
| 1199,2398 | 75,529,144 | 255,899 | 0 |
| 2398,3596 | 76,082,787 | 284,580 | 0 |
| Total | 224,385,632 | 321,178 | 0 |

A preliminary complete m=15 run also gave zero survivors. Exact representatives at each recursion depth: 1, 8, 1296, 109722, 1039016, 3596. There are exactly 1798 unordered orbit pairs with B_ij empty. All operations are finite-field additions/multiplications and integer bit masks; no LP or floating-point solver is used. The full runs used a split implementation generating representatives/evaluation data, forbidden masks, and then the search; the consolidated standalone reproducer below implements the identical enumeration and search without input files.

Reproduce with:
```sh
g++ -O3 -std=c++17 ternary_occupancy_agent9.cpp -o occupancy
./occupancy 16 0 1199 1
./occupancy 16 1199 2398 1
./occupancy 16 2398 3596 1
```
[Standalone source](../sims/ternary_occupancy_agent9.cpp). Compile with assertions enabled. Approx. 60 MB for the forbidden-difference table; several minutes per shard on one CPU. The conclusion follows from zero relaxed survivors for every orbit: each contributes <=10 members, so ceil(216/10)=22.

## Other attempted approaches, explicitly inconclusive

The orbit-count relaxation has one row per noncore coset at each direction, RHS 27, 3596 columns. Its modular linear equations were consistent modulo primes 2,3,5,7,11,13,17,19,23,29,31. The rank was 418 modulo 3 and 729 for the other tested primes. Lifting modulo 3^8 also gave no inconsistency; a time-limited integer solver found neither an integral solution nor an infeasibility certificate. These do not imply integer feasibility. The phase-occupancy result uses disjointness with all members of one selected orbit and is independent of those exploratory diagnostics.

The integral completion of this fixed ternary core and the unrestricted odd-rank equality problem remain open. No original-solution count increment.
