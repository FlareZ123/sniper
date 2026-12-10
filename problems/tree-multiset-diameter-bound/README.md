# Tree multiset dimension versus diameter

**Original question.** Hafidh, Primaskun and Simanjuntak, *Multiset Dimensions of Trees*, Conjecture 2 ([arXiv:1908.05879](https://arxiv.org/abs/1908.05879)), repeated as Problem 3 of Farhan–Klavžar–Kuziak–Yero ([arXiv:2607.10311](https://arxiv.org/abs/2607.10311)): does every finite-multiset-dimensional tree T satisfy md(T) <= |V(T)|-diam(T)+1?

**Status:** open for research in the multiple-diameter case. The conjecture is now proved analytically for every finite-multiset-dimensional tree with a unique diameter path, of arbitrary order. See [the complete unique-diameter proof and unrestricted rooted omission lemma](im-results/unrestricted-rooted-omission-agent6.md), extending [the exact census through 20 vertices and three-path-marker structural theorem](im-results/census-and-unique-diameter-agent6.md). Independent review pending. No new original solution count.

## Rooted omission frontier

The unrestricted omission lemma is proved: whenever all nonroot marks level resolve a nontrivial rooted tree of height h>=2, some mark at depth h-1, a parent of a deepest leaf, can safely be omitted. The two highest distance shells prove this by a lexicographic branch selection. Height one is immediate. The prior [finite rooted census](im-results/rooted-local-omission-agent6.md) and [branch-profile peeling through branch order 19](sims/omission-core-watch.py) are superseded by this analytic theorem.

Both stronger variants are false: [root-neighbor omission fails minimally at order 23](im-results/root-neighbor-obstruction-agent6.md), with an infinite family; [leaf-only omission fails at order 31](im-results/unrestricted-rooted-omission-agent6.md#3-leaf-only-omission-is-false), minimality not claimed. Neither is a counterexample to the original conjecture.

The remaining task is to handle multiple diameters, specifically possible cancellation by additional peripheral marks in the same-half shell argument.
