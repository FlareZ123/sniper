# Five-cell lattice animals and periodic tilings

**Status: open for research (unrestricted); exact bounded-grid theorem at author level.**

For every five-element A ⊂ Z², does Z² partition into translates of the four right-angle rotations of A? Coppersmith (1985) explicitly leaves this open; MO 380490 also asks about reflection-allowed and collinear/two-row restrictions, and suggests a 7-by-7 benchmark. See [source and scope](resources/source.md).

[Exact 10-by-10 theorem](im-results/periodic-grid-agent84.md): every five-element subset of a 10-by-10 grid tiles the entire plane without reflections, using a period lattice of index ≤100. The independently written exact verifier certifies 1,629,116 translation/dihedral classes covering all 75,287,520 literal subsets. For 7-by-7 and 8-by-8 the supplied index bound is 60. This is strictly stronger than the source's finite benchmark, with unbounded congruence/scaling corollaries, but not a proof for arbitrary coordinate separation. [Generator](sims/hnf_tiles84.cpp), [verifier](sims/verify_tiles84.cpp), [two exceptional literal certificates](sims/hard-index100.tsv).

Next: independent replay/review and scoped novelty comparison; seek a variable-index construction for arbitrary points (especially all collinear and two-row) or a finite local obstruction to tiling. No verified original count.
