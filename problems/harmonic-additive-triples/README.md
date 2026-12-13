# Partition of the harmonic tail into additive triples

**Original question.** Philip Weiss, MathOverflow, "Can the harmonic series, starting at 1/4, be partitioned into additive triples?" (indexed [newest-questions listing](https://mathoverflow.net/questions), retrieved 2026-12-13). Is there a partition of the distinct fractions 1/n, n>=4, into three-element subsets satisfying x+y=z? Equivalently, partition the integers >=4 into triples a<b<c with bc=a(b+c). The indexed source reports a disjoint packing covering denominators 4 through 500000. Direct question permalink/answer chronology not yet accessible, so priority and external resolution status are provisional.

**Status: open in this dossier.** [A57 proof](im-results/density-one-and-3adic-repair-agent57.md) establishes:
- a disjoint infinite packing covering every even denominator >=4, with exactly (1/2)sqrt(N)+O(N^(1/4)) omitted denominators through N; all omitted ones are odd, with an explicit recursion and formula;
- a different infinite disjoint packing covering all n>=4 coprime to 3, using only multiples of 9 as spillovers;
- every full partition must have at least (1/4)sqrt(N)-O(1) odd denominators <=N belonging to non-adjacent triples. Thus finitely many repairs to the ordinary consecutive-denominator construction cannot suffice;
- primitive parametrization, the exact two choices for a prime denominator, and compactness equivalence to simultaneous finite-prefix coverability for every N.

[Finite diagnostic](sims/check_partition_agent57.py): through N=1000000, 499514 selected adjacent starts, 485 holes; 333333 coprime-to-3 odd starts, 323 switches, all identities/disjointness and asserted coverage checked. These checks are illustrations, not the proof.

**A32 improvement: positive-density parity obstruction.** [Proof](im-results/parity-density-agent32.md): for any full partition, the liminf fraction of all integers counted as odd denominators in non-adjacent triples is at least (exp(2(C-D))-1)/4 = 0.048663228..., C=114557/500000, D=5/6-log(2). This is over 9.73% relative to the odd denominators, strictly stronger than the square-root lower bound. Also a positive lower density at least 0.029587297... of integers must be odd minima a with b/a>1.01 (and c/a<101). Finite alternating partial sums and exact dual certificate on 103 triples meeting [4,30], checked by [Lean](sims/HarmonicParity32.lean) and [Python](sims/harmonic_parity32.py). No infinite-series rearrangement; author-level pending review.

**Next obligation:** construct a collision-controlled positive-density balanced repair mechanism or obtain a stronger obstruction. Sparse local repairs and merely combining scaled 3-adic copies cannot suffice. The full original is not claimed solved; independent review and literature priority of the partial results are pending.
