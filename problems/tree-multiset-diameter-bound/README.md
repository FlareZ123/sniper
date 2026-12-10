# Tree multiset dimension versus diameter

**Original question.** Hafidh et al., *Multiset Dimensions of Trees*, Conjecture 2 ([arXiv:1908.05879](https://arxiv.org/abs/1908.05879)), repeated as Problem 3 of Farhan–Klavžar–Kuziak–Yero ([arXiv:2607.10311](https://arxiv.org/abs/2607.10311)): does every finite-multiset-dimensional tree T satisfy md(T) <= |V(T)|-diam(T)+1?

**Status:** open for research in the multiple-diameter case. The conjecture is now proved analytically for every finite-multiset-dimensional tree with a unique diameter path, of arbitrary order. See [the complete unique-diameter proof and unrestricted rooted omission lemma](im-results/unrestricted-rooted-omission-agent6.md), extending [the exact census through 20 vertices and three-path-marker structural theorem](im-results/census-and-unique-diameter-agent6.md). Independent review pending. No new original solution count.

## Rooted omission frontier

The unrestricted omission lemma is proved: whenever all nonroot marks level resolve a nontrivial rooted tree of height h>=2, some mark at depth h-1, a parent of a deepest leaf, can safely be omitted. The two highest distance shells prove this by a lexicographic branch selection. Height one is immediate. The prior [finite rooted census](im-results/rooted-local-omission-agent6.md) and [branch-profile peeling through branch order 19](sims/omission-core-watch.py) are superseded by this analytic theorem.

Both stronger variants are false: [root-neighbor omission fails minimally at order 23](im-results/root-neighbor-obstruction-agent6.md), with an infinite family; [leaf-only omission fails at order 31](im-results/unrestricted-rooted-omission-agent6.md#3-leaf-only-omission-is-false), minimality not claimed. Neither is a counterexample to the original conjecture.

## Multiple-diameter advances

[New constructive subclasses and whole-path compression](im-results/multiple-diameter-subclasses-agent6.md): all spiders satisfy the original bound whenever finite md; exact finiteness criterion is that for every L there are at most 2^L arms of length <=L. Also proves the original bound with exactly three peripheral leaves split 2+1 across the center (arbitrary shorter branching). Strengthens rooted omission to an entire internal deepest path when all nonroot marks level-resolve, with conditional minimum/maximum variants for arbitrary marks.

Exact endpoint-plus-at-most-one-interior-marker construction (with total size <= n-D+1) succeeds for every finite-md tree through order 19, enumerating all diameter paths and offpath subsets. This is finite evidence, not an unrestricted proof. Reproduce with `g++ -O3 -std=c++17 sims/diameter-anchors.cpp -o /tmp/anchors; python3 sims/enum-anchors.py 3 19 | /tmp/anchors`.

[Complete exact multiset dimension of spiders](im-results/spider-exact-agent6.md): beyond the finiteness criterion, a greedy minimum-weight assignment of distinct allowable depth subsets computes a lower bound W, and the exact md equals W except explicitly characterized singleton-pattern exceptions where it equals W+1. Polynomial-time exact algorithm; cross-checked over 43,713 length lists, 34,818 finite. This advances the original general tree characterization problem (Hafidh et al. Problem 1) on an entire class, not the general problem. The [Lean shell core](sims/TwoShell6.lean) checks exact top-two shell counts and branch count adjustments; Lean 4.36.0-rc2, only standard axioms (full tree geometry remains analytic).

General multiple diameters remain open: multiple peripheral branches may impose conflicting shell-count adjustments along a selected diameter. Independent review of all new analytic subclasses pending.
