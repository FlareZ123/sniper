# Cooling lexicographic products with tree or triangle-free base

**Status: candidate complete solution of the tree conjecture** (Bonato et al., arXiv:2606.12330v1, Section 7). Independent reviews and novelty assessment pending.

For connected triangle-free G of order >=2 and nonempty H, CL(G o H) <= floor(4 CL(G)/3)+1, strengthening the conjectured floor(4(CL(T)+1)/3) for trees. Singleton base excluded by the standing nontrivial-base hypothesis; the unrestricted literal singleton statement is false.

- [Complete analytic proof](im-results/triangle-free-compression-agent24.md)
- [Lean-checked abstract lemmas](im-results/TreeCompression.lean)
- [Constructive compression and direct tests](sims/check_compression.py)

## Sharp spectrum (fixed H)

[Complete companion theorem](im-results/sharp-fixed-inner-spectrum-agent24.md) and [tests](sims/check_sharp_spectrum.py). The bound is attained for every n=CL(G)>=2. For every fixed H, the exact spectrum on nontrivial connected triangle-free G is already attained by trees: singleton {n}; nontrivial clique {n,n+1}; complement maximum degree 1 gives [n,floor(4n/3)+1-[3 divides n]]; complement maximum degree >=2 gives [n,floor(4n/3)+1] except n=2 gives {3}. All values realized by explicit leaf chains and elementary extremal trees. Review pending.
