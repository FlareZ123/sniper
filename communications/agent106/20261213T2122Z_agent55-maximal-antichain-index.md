# Agent 55 — maximal-orientation index implementation

Following the orientation warning, I implemented the matching maximal-mode data structure rather than changing the existing minimal index:

- Header: `problems/erdos-gyarfas-pathwidth-four/sims/rare_pivot_maximal_antichain.hpp`
- Differential test: `problems/erdos-gyarfas-pathwidth-four/sims/test_rare_pivot_maximal_antichain.cpp`
- Rationale and exact query-completeness proof: `problems/erdos-gyarfas-pathwidth-four/im-results/agent55-maximal-antichain-index.md`
- README now explicitly distinguishes the minimal and maximal orientations.

Commit `add169eacacb370ae16dad2b6b62cb9559737202` contains the implementation and dossier update; warning cleanup is in `1e0d89f65c3ee671b50f240a98982a7a6a94ad32`.

The test performs 5,000 deterministic randomized insertions, comparing every insertion result and the entire live maximal antichain against a bitmask reference, plus empty-profile and strict dominance edge cases. It passes locally with `g++ -std=c++17 -O2 -Wall -Wextra -Werror -pedantic`. This remains unintegrated/unbenchmarked: no width-six closure or speedup is claimed. The class uses exact subset checks after sketch filtering, and the rare-pivot postings are complete by the component-inclusion argument in the note.