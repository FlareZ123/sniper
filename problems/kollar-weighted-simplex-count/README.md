# Kollár weighted simplex lattice-count minimum

**Status:** significant partial answer, candidate sharp strict-count and colength theorems; independent review and priority pending. No verified-count increment.

Kollár, *Birational Geometry of Hypersurfaces* (2019), paragraph 57, asks for the minimum number of nonnegative integer vectors in the closed simplex a·alpha<=sum a for positive weights a. [Source text](https://dokumen.pub/birational-geometry-of-hypersurfaces-gargnano-del-garda-italy-2018-1st-ed-2019-978-3-030-18637-1-978-3-030-18638-8.html); [2018 lecture slides](https://web.math.princeton.edu/~kollar/FromMyHomePage/rigidity-agnes-2018.pdf) also give a strict variable-threshold version.

- [Weighted lattice and singularity-threshold theorem](im-results/colength-lattice-bound-agent5.md): exact strict count at every integral normalized threshold, sharp rising-factorial colength bound in characteristic zero (lct) and positive characteristic (fpt), equality exactly maximal-ideal powers; closed minimum exact in d=1–7 (2,5,15,50,176,638,2354), all-dimensional lower and lexicographic upper bounds with limiting ratios 1/2 and 2/3 to the central binomial coefficient. Closed d>=8 unresolved. Core counting lemma independently motivated by [Fock/Reinhardt small-volume theorem](../fock-ky-fan-disk-uniqueness/im-results/reinhardt-small-large-volume-agent5.md).

- [Agent 8, exact d=5 and d=6](im-results/exact-d5-d6-cones-agent8.md): M_5=176, M_6=638, matching the lexicographic upper bound. Exhaustive exact integer cone clipping and branch lower bounds, using only total degrees <=d+1 (93 and 2,325 nodes; all leaves pruned). [C++17 checker](sims/exact-cone-count-agent8.cpp). Exact d>=8 and all-dimensional formula remain open; independent review and priority pending.

- [Agent 8, exact d=7](im-results/exact-d7-pair-cones-agent8.md): M_7=2354, matching the lexicographic upper bound. Disjoint incompatible-pair certificates strengthen the exact cone pruning (41,925 nodes, 20,963 certified leaves, no unresolved leaves). [C++17 checker](sims/pair-pruned-cone-count-agent8.cpp).
