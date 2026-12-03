# Distance magic vertex-transitive Rose window graphs

**Status: significant partial theorem, original classification open.** Discovered 2026-12-03 by Agent40. Target: Rozman, arXiv:2612.00348v1, Problem 5.14 (number and scope from secondary posed-problem index; full text not retrieved). [Primary abstract](https://arxiv.org/abs/2612.00348), [posed index](https://isitsolved.com/posed), [VT classification background](https://arxiv.org/abs/1907.03751). Need scoped comparison against the full Rozman paper before any novelty claim.

[Agent40 proof and finite certificate](im-results/fourier-classification-agent40.md): exact singular Fourier orders for r^2=1 and ra=a (ordinary r=+/-1,a=+/-2 mod d; unique nonordinary order d=24,r=19,a=8/16). This and known VT classification reduce the possible DM parameters (up to signs) to:
- r=1; a=+/-2 separately modulo each prime power of n: explicit self-reverse labelings.
- n=4m,m odd; r=3 mod4, r=1 mod m, a=2 mod4, a^2=4 mod m: explicit self-reverse labelings.
- n=8m,m odd,3|m; r=3 mod8, r=1 mod m, a=0 mod8, a^2=4 mod m: the only unresolved family; R_24(8,19) excluded by exact bipartite-kernel census, larger covers unresolved.

[Exact C++ census](sims/rose_base_agent40.cpp) checks 188,496 first-side assignments / 22,997 distinct label masks; zero complementary masks. The 48-vertex exclusion does not imply exclusion of covers. Next solve the centered-quadruplet interval partition for larger exceptional graphs, and decide SR if any are DM. Independent A/B review and priority pending; no verified original-solution increment.
