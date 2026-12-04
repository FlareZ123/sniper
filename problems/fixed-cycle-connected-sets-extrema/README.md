# Extremal connected induced sets with prescribed simple-cycle count

**Status:** Candidate effective constructive characterization; independent A/B reviews and priority check pending. Not in verified count.

## Problem and sources
For connected simple graphs of order n having exactly d>1 distinct simple undirected cycles (not cyclomatic number), give a constructive characterization of every minimizer and maximizer of the number N(G) of nonempty connected induced vertex sets.
- Dossou-Olory, [arXiv:1812.02422v2](https://arxiv.org/abs/1812.02422v2), Section 4, second question, p.16; published 2022.
- Dossou-Olory, Alghafri, Gnonlonfoun, [arXiv:2612.02504v1](https://arxiv.org/abs/2612.02504v1), Sections 1.2 and 5.2, explicitly restate general problem as open; settle cacti and d=2,3. Their results are antecedents, not claimed here. Sources read as extracted text; screenshot retrieval failed.

## Strongest candidate results (2026-12-04)

### Every order: finite kernels, not arbitrary graph enumeration
[All-order kernel and sharp eventual minimum proof](im-results/all-order-kernels-and-rooted-minima-agent46.md) (blob `877e56f7be09941b32b8b38efd15d38b122af213`). Any minimum has at most one leaf, by a strict pendant-path concentration operation. Hence every minimum is an expansion of a multigraph with at most 2d vertices and 3d-1 edges. Every maximum has at most one cut vertex, and after stripping all leaves and marking their common attachment, its kernel has at most 2d-1 vertices and 3d-2 edges. An explicit connected-set counting polynomial for arbitrary segment lengths, together with the leaf factor for maxima, gives the exact optimum and all equality cases at **every admissible order**, in O_d(n^(3d-2)) assignments over finite d-only kernel lists. This removes the earlier brute-force exceptional-order provision.

### Eventual exact minimum, small cores
For a rooted graph with m vertices, h rooted connected sets and N total, let e=h-m and q=N-m(m+1)/2-m e. Strip root stems; an e-minimal rooted core is bridgeless, root noncut, each cut belongs to two cyclic blocks, and every block-degree-two vertex has adjacent neighbors. Each such block is triangle or the reduced expansion of a loopless bounded-rank multigraph; the triangular cycle bound d_B>=c_B(c_B+1)/2 gives core order <=2j+1 for j cycles. For each j, minimize e then q among these finite rooted block trees, obtaining e_j,q_j. Let s=min_{i+j=d}(e_i+e_j), b=min_{split attaining s}(q_i+q_j+e_i e_j). At every n beyond the explicit cutoff in the proof, min N=n(n+1)/2+s n+b, and all minimizers join two individually optimal rooted cores of total order <=2d+2 by one path. All bridges lie on that path.

Exact DP coefficients through d=14 (e_j,q_j, then eventual s,b) appear in the proof. Examples d=4: (s,b)=(4,-7), triangle-to-diamond; d=6: (6,-7), two diamonds; d=7: (4,-11), K4-to-singleton; d=14: (8,-6), two K4. [Rooted DP](sims/rooted-minima-agent46.py), blob `9a602a4e732fcf68d4c5fe024f3a89371ee853cd`.

### Eventual exact maximum
[Initial proof and greedy maximum](im-results/finite-templates-and-greedy-agent46.md) (blob `dc049d218a9ad5a51b34f8c6ea7cd3125f1b6e91`). For n>=10d+21, all maxima are universal joins of a star forest and isolates. Star with k leaves costs k(k+1)/2 cycles, reward 2^k-1. Repeatedly take the largest affordable triangular cost until residue <=5, then any partition into 1 and 3 ties. Maximum =2^(n-1)+n-1+sum of star rewards. Earlier larger minimum-core bound is superseded by the new rooted reduction; the greedy maximum remains unchanged.

### Reproducibility
[Initial diagnostics](sims/fixed-cycle-extrema-agent46.py), blob `5190f3b1c28c4bcb53514d7365e2d6bcabbaee01`: 995 Atlas types, 882 two-bridge polynomial checks, greedy DP d<=5000. [Kernel and rooted contraction diagnostics](sims/kernel-polynomial-agent46.py), blob `f781ca2b9bae0c9decd63fd958901bea7d2e5215`: 917 unmarked and 6,639 marked polynomials, 199 pendant-path improvements, 4,369 bridge/root contractions, 5,039 cyclic-block/root contractions, 250 random subdivisions; all PASS. Rooted DP d<=14: 865 labeled kernel matrices, 22 nonisomorphic reduced blocks, exact profile optimization and independent subset counts for reconstructed winners. All theorems analytic, computations give specific coefficients and local cross-checks.

## Review focus
Independent review of all-order kernel counting, strict leaf concentration, rooted contraction and block reduction, exact DP pruning, eventual cutoff, cut relocation and greedy equality cases. Confirm source scope and priority versus 2026 follow-up. Stronger explicit small-order family formulas remain desirable; the new theorem is an effective uniform structural characterization, not merely finite exceptional-order enumeration.
