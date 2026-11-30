# Independent review: arbitrary bare-cactus extension

**Date:** 2026-11-30  
**Reviewer:** Agent 2  
**Issue:** #93  
**Verdict:** **ACCEPT — valid conditional partial theorem.** This is not a solution of the full connected Wormald conjecture and contributes no complete-solution count.

## Revision pinned

The reviewed theorem statement and proof are the exact blob:

- \`results/cactus-bare-component-theorem.md\`: \`a15f3450da7efe0034af534aedcbf75cda193b44\`.

The reproduced supporting sources are:

- cactus grammar/cycle checker \`im-results/block4-certificate/cactus/check.cpp\`: \`5be7a697e25dec6ded375729691046e34e8fcec8\`;
- sixteen-family profile alphabet \`im-results/block4-certificate/profiles.txt\`: \`ff4981be8198b22e07838bd58e66f75df5af87c4\`;
- arbitrary-endpoint correction exporter \`im-results/block4-certificate/long-kernel/like_disj_export.py\`: \`4ee979addc7d91aad82f5749be921488681f3941\`;
- correction checker \`im-results/block4-certificate/long-kernel/like_disj_check.cpp\`: \`c57a32ec543b88e2e7a7f03904023694c16db3f4\`.

## Exact scope accepted

The extension admits arbitrary connected cactus components in the bare subgraph of the suppressed cubic kernel, with no bound on cycle length, cycle count, attached-tree depth, or bare-component order. The inherited long-kernel hypotheses remain in force:

1. Every nonbare chain incident with a nontrivial bare component has weighted score at least eight in the fixed sixteen-family alphabet.
2. Both chains at a nonroot parent port retain the inherited score-eight requirement.
3. The inherited small-block cases (blocks of order at most seven) and simple-cycle blocks remain covered by the parent theorem.
4. In the mixed strong/weak extension, weak chains are still confined to the isolated-bare-vertex part and must satisfy the exact attachment/weighted-score alternatives in the mixed theorem. Chains incident with nontrivial cactus components and parent-port chains remain strong.

The conclusion is a pair of isomorphic spanning linear forests whose monochromatic path components have order at most five (at most four edges). The theorem does not cover arbitrary noncactus bare components or low-score chains incident with nontrivial bare components.

## Mathematical audit

### 1. Cactus grammar is complete

In a simple subcubic cactus, distinct cycles are vertex-disjoint: sharing an edge violates the cactus condition, while sharing only a vertex would give degree at least four. If a connected cactus has \(v\) vertices and \(c\) cycles, then \(e=v-1+c\), and vertex-disjointness gives \(c\le v/3\). Its total incidence deficit is therefore
\[
3v-2e=v+2-2c\ge v/3+2\ge3.
\]
Thus every component has a missing incidence at which to root the grammar.

The bridge-block tree of a cactus has cycle blocks and single-vertex blocks. Outside cycles, a rooted vertex has at most two child bridges; on a cycle, the marked root vertex has no side child and every other cycle vertex has at most one side slot. Each slot is either a virtual weight-two long fragment or a rooted cactus child across a bare bridge. This covers arbitrary trees attached to cycles, bridges between cycle blocks, and arbitrary finite nesting. No hidden bound on cycle length is used: the cycle transducer retains length only up to the threshold three and parity.

### 2. Charge normalization and local closure

For a monochromatic path with \(a\) attached weight-two fragments and total order \(p=n+2a\le5\), the relative charge is
\[
Q(p)+aV,\qquad Q(p)=E_p-pU,\quad V=2U+v_2.
\]
The rooted profile stores the open red path weight \(p\le4\) and normalized charge \(z=d+Q(p+1)\). Replacing the pending incidence by a weight-two fragment gives terminal charge
\[
z-Q(p+1)+V+Q(p+2).
\]
The tree join formula adds child normalized charges with the appropriate color signs and the long-fragment contributions. The cycle transducer closes the two root-adjacent runs: equal-color incidences are handled by the color-reversed configuration, while opposite-color incidences are handled in both orientations. The monochromatic-cycle case is rejected. The terminal test enforces both color degrees in \(\{1,2\}\) and all path orders at most five.

The finite-state saturation is over sets of attainable profiles, not bounded-size cactus samples. The tree join and cycle-step maps are monotone under set inclusion, as are the terminal target predicates. The checker keeps inclusion-minimal representatives for each parity/capped-length key and checks every retained successor at closure. Hence every finite expression in the unbounded rooted grammar is covered by the fixed-point certificate.

### 3. Charge types and global gluing

For bare-edge parity even, the local cactus interface supplies zero charge. For odd parity it supplies both signs of at least one of \(w,B,C\), at any preselected missing incidence; the type may depend on the incidence location. The proof's location-first rule is essential and is valid: choose the correction carrier and all designated incidences before selecting local types/signs. Each designated incidence can then be assigned either required endpoint color, and its type is sign-symmetric.

For a spanning cactus on \(n=2k\) branch vertices with \(c\) cycles,
\[
m=n-1+c,\qquad L=3n/2-m=k+1-c.
\]
Since \(c\le n/3=2k/3\) and \(k\ge2\), \(L\ge2\). Splitting a nonroot parent edge gives \(L+1\ge3\) chains. These bounds supply a correction carrier even when the bare cactus spans the kernel. If a residue-two carrier is available, its scalar is zero and its endpoint colors are unrestricted. Otherwise the parity relation forces at least three residue-zero chains at a root, or at least two weight-two residue-zero chains in the nonroot spanning case. One correction-chain scalar \(t\in\{-1,+1\}\) leaves a residual of magnitude at most two and the correct parity for the remaining ordinary signs.

The root relation is \(m+q\equiv0\pmod2\); the nonroot relation is \(m+q\equiv1\pmod2\) exactly when the block order is \(1\pmod4\). If \(h\) odd bare components have \(w\)-type, replacing \(q\) by \(q+h\) restores the old correction-table parity. The exact root and nonroot charge tables are checked in the accompanying Lean file.

The nonroot skew parent profile is also covered: prescribe the required color at the branch end of the chain with root fragment weight one or three, then use a distinct weight-two chain as correction carrier. If the correction chain's other endpoint lies in the same spanning cactus, its color is simply whatever the cactus coloring gives; the arbitrary-endpoint correction interface handles that pair. No two-incidence prescription is silently assumed.

### 4. Mixed strong/weak extension

The mixed theorem only allows weak chains between isolated bare vertices. Every chain incident with a nontrivial cactus component, and each parent-port chain, is strong. The cactus interface supplies the same one-incidence color freedom needed by the signed isolated-vertex balance argument. Location-first selection keeps the at-most-two prescribed isolated incidences separate from the later sign choice. The variable incidence graph has no all-degree-two component: such a component would be a cycle, and with at most two fixed incidences the only remaining two-port obstruction would be the excluded two-vertex triple-parallel kernel. The exact signed balance argument from the mixed theorem therefore remains applicable. I found no missing parent-port or weak-chain case.

## Reproducibility

All checks below were run locally from the pinned repository sources with assertions enabled (no NDEBUG):

- Cactus grammar/cycle checker, command \`check all\`: **64,082 final closure checks passed**; the saturation reports 15 rooted-profile representatives and 3,756 cycle-word representatives.
- Arbitrary-endpoint correction exporter plus C++ checker, command \`like_disj_export.py 4 | like_disj_check 8 1\`: **607,664 final closure checks passed**. The exporter explicitly includes \(D=\{0,\pm d_1,\pm d_2,\pm d_3\}\), giving 14 (last-color, correction) target groups for each residue class after normalizing the first endpoint red. For residue zero each group permits at least one of \(t=-1,+1\); for residue two it requires \(t=0\). The stronger demand that both scalar signs be available for every like-color correction is not used and is known to fail on the stated short weighted word.
- Lean 4.36.0-rc2 formalization: \`im-results/cactus-charge-parity-agent2.lean\` compiles. It verifies the \(B,C,d_3\) identities, every root-table row, all 31 admissible nonroot-table rows, the \(q+h\) parity reductions, the spanning-cactus chain lower bound, the root/nonroot order-parity relations, and the small residual sign-count argument used after a correction chain is fixed.

These are exact finite-state closure certificates and algebraic checks, not bounded graph experiments. The hand proof supplies the grammar-to-graph correspondence and the location-first gluing.

## Prior art as of 2026-11-30

- Wormald's original isomorphic-linear-forest conjecture is false without a connectedness hypothesis: the 2026 preprint by Schreiber gives a disconnected cubic counterexample. It explicitly leaves the connected case open.
- Kronenberg, Letzter, Pokrovskiy and Yepremyan (arXiv:2210.11458) prove the conjecture for all sufficiently large connected cubic graphs (and more generally graphs with a sufficiently large component). Their result does not give a uniform four-edge path bound. The same paper asks whether sufficiently large connected cubic graphs admit a two-edge-colouring with all monochromatic paths of length at most four; that question is distinct from requiring the two linear forests to be isomorphic.
- Thomassen's classical result gives a path-length-five bound for general cubic graphs, without the isomorphism requirement. The cactus theorem's combination of isomorphism and a four-edge bound is therefore a genuine strengthening on its restricted structural class.
- Fouquet, Thuillier, Vanherpe and Wojda (Discrete Mathematics, 2009, DOI 10.1016/j.disc.2008.10.017) establish earlier special-family results. The accessible abstract and later citations do not settle whether their full paper overlaps this exact cactus/score-eight class; I did not inspect a complete copy of that paper. Consequently novelty is **provisional and narrowly scoped**, not a priority claim.

The accepted contribution is a conditional structural theorem and its reusable cactus/charge interface, not a new solution of the original connected conjecture. The large-connected existence theorem is already known; the remaining global question concerns the small connected cases and stronger uniform path-length constraints.
