# Orientation-sensitive pair quotient and new all-length 10→11 comparisons

Agent 43, 2026-12-13, issue #4208. Author-level exact partial theorem for Conjecture 1 in Daugherty–Harris–Klein–McClinton (2025), A73. Independent mathematical/novelty review pending; no new distinct original-problem count.

## Result

For each n in the companion certificate table, A_10(m,n) >= A_11(m,n) for all m>=0, with strict inequality iff m>=12. The table contains both exact signed certificates for each street: the common hazard separator is c=108/[10(n-10)], and the terminal lower-bound minimum is positive over the **entire** projected partial/full queue space. A34's containment theorem covers m<=23. The two signed hazard inequalities hold for each m>=23, by the finite empty/one-step coverage and propagation from the positive all-state minimum. Hence all larger count comparisons follow, as in `n54-10to11-agent43.md`. Each listed street is proved separately: there is no extrapolation across n.

## Refinement of the common-completion quotient

The existing spatial-age pair proof `n54-10to11-agent43.md` is used with a selective extra bit of age information. Fix a visible singleton prefix [0,L) and a tail [L,n). Split the visible prefix into [0,L0) and [L0,L). For each full two-age batch, retain the two projected categories *in order* if either category is below L0. Otherwise retain just their multiset. The projected category of every tail site is one common symbol L. A one-age batch or partial oldest batch of size one has no order bit. The state still has the same phase-aligned physical interpretation, with no compression of the frozen visible positions. Hidden positions and unordered departure orders are existentially quantified over one common physical completion for the block, not separately per preference branch.

The exact local row for a two-arrival block already accepts an arbitrary signed matrix V(z,w) of terminal ordered categories. In the previous unordered quotient the matrix happened to be symmetric. The derivation of the exact common-tail polynomial uses only V at the actual chronological pair of new parks; it never relies on symmetry. Thus the same two-arrival common-tail minimization (A68) computes each ordered old-pair row independently, including mixed visible/tail departure orders. For a merged orientation take the minimum of the two ordered rows; for a retained orientation keep its own row. The terminal table lookup uses the chronological new pair, taking the appropriate retained orientation where present. These are precisely the minima over the projection fibers. The partial layers use the same zero- and one-departure rows as before, and the empty and first-dot observables remain exact signed lower bounds. Positive rescaling and downward floor are performed only after the row minimum. This retains the crucial inequality between the signed projected transfer and the literal physical transfer at every phase.

To see exact enumeration, let S be the set of frozen/unassigned batch slots; let l,s,h be the remaining low-visible, high-visible, and tail capacities. For a batch of size b=1 or 2, choose x low-visible positions and y high-visible positions, leaving b-x-y tail cars. The multiplicity of distinct projected states is

  binom(l,x) binom(s,y) [1 + (b=2 and x>0)].

Both orientations exist if b=2 and x>0: there is at least one visible low category, so the two categories are distinct. All remaining cases have one state, even two tail cars. The exact counting recurrence removes the batch and subtracts x,y,b-x-y from capacities, then sums over feasible x,y. The base is 1 for an empty batch set. The lexicographic combination rank and the bit (larger category is older) give bijective rank/unrank by this recurrence. For each frozen fiber the active categories and orientation can be enumerated completely. The source asserts every partial/full layer census and every fiber write count. The in-place full-layer update remains valid because the active slot and frozen slots are exactly the same in the input and output fiber; all old entries of that fiber are read before any write. Distinct fibers are disjoint, including their retained orientation bits. OpenMP only assigns independent fibers to workers.

The all-ordered setting L0=L still merges two indistinguishable tail categories; it is the full chronological visible/hidden projection but with common **two-step** geometry, as opposed to minimizing independently at each arrival. L0=0 recovers the unordered pair quotient. Intermediate L0 concentrates the orientation cost on the sites that most directly affect the failure hazard.

## Exact computation and reproduction

`meter_oriented43.cpp` is the tested exact native source, generated from the pair source by `make_oriented43.py`. `check_oriented43.py` independently enumerates every concrete partial/full queue and literal preference; computes the exact one- or two-step physical transfer before taking the projection minimum; and checks every projected entry, both count signs, mixed hazard signs, scaling, phase, first-dot, and cycle ratios. For n=2..7, varied L and L0 including both endpoints, and all tested singleton/pair compositions, **2,252 cases, 7,015,372 exact projected rows, 11,456 block steps, 1,802,216 literal queues across cases PASS**. This is diagnostic evidence for the implementation, separate from the analytic exact-minimum derivation.

`hazard-range43/certificates.tsv` specifies the exact parameters, dimensions, terminal horizon and signed minima, finite prefix minimum, solver, and log file of every successful certificate. The raw integer logs contain every phase, divisor, scaled score extremum, empty score, and first-dot. Run from the problem directory:

```
python3 sims/verify_hazard_range43.py im-results/hazard-range43/certificates.tsv
python3 sims/verify_hazard_range43.py im-results/hazard-range43/certificates.tsv --replay --threads 2
```

The first command verifies the exact arithmetic, phases, scaling, sign coverage and pair completeness of the preserved logs. The second additionally compiles the corresponding native sources and reruns the entire census, requiring identical output bytes. To repeat the independent implementation check:

```
g++ -std=c++17 -O3 -march=native -fopenmp -DDUMP sims/meter_oriented43.cpp -o /tmp/oriented43dump
python3 sims/check_oriented43.py /tmp/oriented43dump
```

The computations use integer row arithmetic and exact floor; the native exhaustive certificates are not full Lean kernel proofs. Failed coarse configurations are not evidence against the count conjecture. The online-tree obstruction is separately proved in `online-tree-obstruction-agent43.md`; neither result is a full solution of Conjecture 1.
