# Agent 74: exact one-parity residual budget; eight size-39 Q8 profiles excluded

2026-12-13. **Partial theorem, author proof, independent review pending.** Starting with A32's 75 necessary profiles (42 excluded) and A7's eight further exclusions, this proves eight of the remaining 25 impossible. Seventeen remain, in five families. The bound 39 <= M^L(8) <= 40 is unchanged. No claim of an original complete solution or count increment.

## Exact residual budget

Orient the two parities P,Q with code sizes a,b, isolate sets S in P (size s) and T in Q (size i), and t nontrivial components. Each nontrivial component has at least three vertices (an isolated edge violates local identification). Put p=a-s, B=(C intersect P) minus S, ell=39-s-i-3t. Let B_j be the P projection of component j. The halved-cube graph H has edges at distance two. Each B_j is nonempty and connected in H, and |N(B_j)| <= 6|B_j|+2: start with a single ball of eight open neighbors and add centers in connected order, each sharing at least two previously covered points.

Let J0,J1,J2 be Q vertices seeing respectively zero, exactly one, or at least two S words; M=|J2|. All Q-codewords avoid N(S), so T lies in J0. J1 must be covered by B, since otherwise the unique isolate and its neighbor have equal closed identifying sets. The holes of N(B) in J0 are exactly T (a hole must itself be selected by domination, and then is isolated). Write h=|N(B) intersect J2|, D=sum_j(6|B_j|+2-|N(B_j)|), O=sum_j |N(B_j)|-|N(B)|. Then

    L := 6p+2t+i+M-128 = D+O+h.

All three quantities on the right are nonnegative integers. A cross-component H edge has two common opposite neighbors, hence O>=2. Two distinct cross-component edges have different common-neighbor pairs (two distance-two words have exactly two common neighbors, in both directions), so their union has at least three points and O>=3. Thus L<=1 forces no cross edges; L<=2 permits at most one.

## Small-deficit structure and component-excess cuts

In connected insertion order the deficit of a projected component is the sum, over later centers, of the cardinality of intersection of their open neighborhoods with the preceding union minus two. D=0 gives precisely trees in the H projection, since two earlier H-neighbors cannot have the same pair of shared neighbors. D=1 gives exactly one exceptional step with three previously covered points, all other steps giving two. At that step there are two or three earlier neighbors, corresponding to distinct two-subsets of the three points. Three would already form a triangle in the earlier projection (their direction-pairs intersect), contradicting its tree structure. Thus two adjacent earlier neighbors produce one triangle. Subsequent tree attachments do not create more. A halved-cube triangle has exactly one common opposite neighbor (translate a vertex to zero, the other two weight-two supports share precisely one direction); therefore D=0 forbids triple coverage and D=1 has precisely one triple-covered point. When L<=1, H(B) components are the original B_j; write d=D=0 or 1 and h=L-d.

Let q,r be the P and Q sizes of a nontrivial component, z its H-projected vertices of degree >=2. If q=1, r>=2 and z=0. If the projection is a tree with q>=2 then r>=q-1: the selected opposite vertices have at most two neighbors in it, and connectivity needs q-1 joins. In the unique triangle component the one possible selected degree-three connector saves at most one, so r>=q-2. For a tree z<=q-2. For the triangle component z<=q. Summing these facts yields, with u the number of singleton projections and Z the total degree>=2 vertices,

    p+2u <= b-i+t+d,
    2Z <= ell+5d,
    2q <= ell+4+d   (each component).

For d=1 and ell<=2 the triangle component has exactly three P vertices (q=4 needs r>=2, total six); it uses at least one unit of excess, so all others are K1/K2 (tree q>=3 costs >=2 excess). Hence whenever a selected center has two H-neighbors they are adjacent. For ell=0 all original components are P3, all projected blocks K1/K2, D=0. L<=2 permits at most one cross edge, so H(B) is a matching plus at most one edge: max degree two, at most two degree-two vertices and if two they are adjacent. Also h<=L. These analytic cuts are the reason small one-parity instances suffice instead of full 256-vertex LIC encodings.

## Exact isolate geometry and eight exclusions

Use A7's small-set bound/classification (q8-high-isolates-agent7.md, blob 52759f3e0e73d89a0185432f1ef217c3c08f80d5): s=2 gives M<=2; s=3 M<=4; s=4 M<=8 with equality iff a rectangle on disjoint weight-two toggles. A pair with M=2 is normalized to {0,3}. A trio with M>=2 has a distance-two pair; normalize that pair to 0,3, translate by 3 if necessary to put the third word on at most one of the first two coordinates, and permute the six remaining coordinates. The six possible third words are 5,12,60,252,29,125, with M=4 for 5 and 12 and M=2 for the other four. These counts are checked by Lean. The parity labels can be swapped before encoding.

For S={0,3}, if J2 is forbidden to B then a free unit word at 0 must be covered by a free-coordinate weight-two B word; normalize it to 12. If exactly one J2 point is hit, the two shared neighbors 1,2 may be exchanged to force the smaller one. For the rectangle S={0,3,12,15}, J2 has size eight, and each h in S has four J1 points h+e_f (f a free direction 4..7, addition XOR). If B avoids J2 then the only allowed B-neighbors of those J1 points are h+e_f+e_g with f,g distinct free directions: removing f yields S, and flipping a paired coordinate yields a word adjacent to J2. If H(B) has maximum degree one, the selected free-pair supports at each h must form a perfect matching of the four directions: they cover all four, and two incident edges covering three directions would require another edge creating degree >=2. Normalize the matching at h=0 to 48,192. With a forest restriction only, at least one free pair is needed and it may be normalized to 48.

Profiles below use original a>=b orientation, in order (a,b,s,i,t). These are eight **distinct complete** profile exclusions, not eight merely reduced branches.

| Profile | Necessary case(s) |
|---|---|
| (20,19,4,2,11) | rectangle, L=0, ell=0, p=16 matching: rect.py |
| (20,19,0,2,12) | orient 19 parity, S={0,3}, p=17,L=0,ell=1, matching: onepar.py pair17match |
| (21,18,4,0,9) | rectangle, L=0, p=17,ell=8, forest: onepar.py rect17forest |
| (20,19,3,0,12) | all six trio shapes, L=M-2,ell=0: p3only.py |
| (20,19,3,2,11) | orient 19 parity, pair, L=1,ell=1: excess.py pair17i3 d=0,1 |
| (20,19,3,1,11) | M=4 required, both triangle/path, L=1,ell=2: excess.py tri17i1/path17i1 d=0,1 |
| (20,19,3,0,11) | M=4 required, L=0,ell=3: excess.py tri17/path17 d=0 |
| (21,18,5,1,11) | orient 18 parity, s=1,p=17,i=5,M=0,L=1,ell=0; D=0,h=0, O cannot equal 1. Analytic contradiction. |

Each required CNF is UNSAT. In the first seven rows all cases below are checked using Lean's soundness-proved LRAT checker, not a solver status alone.

## CNF correspondence and replay

Files in [q8-agent74](q8-agent74/) encode only necessary one-parity membership/coverage. Each actual LIC profile extends to a satisfying assignment: assign B-membership, exact cardinality through prefix thresholds (or paired at-most bounds on positive and negative inputs); require J1 coverage; J0 holes exactly i (rectangle matching relaxation only at most two); impose the requisite J2-hit bound, and degree/triangle constraints over actual distance-two neighbors. All at-most auxiliary flags can be assigned their actual predicate values. Triangle-count flags in excess.py are exact triple coverage at an opposite vertex. Singleton/degree flags are forced by actual singleton or high degree, and upper bounds are the displayed cuts. Coordinate transposition lex constraints preserve all fixed isolate data and normalized word/hit; choose the lexicographically minimum member of the orbit, with prefix equality flags set to their literal truth values. No converse from CNF SAT to LIC is asserted. The generators contain other experimental options; only the cases in the manifest are used.

Use the repository's [checker](q7-lrat-check-agent17.lean), blob 63d0c241d87d8e0046d736c837249a9ec8c04061. From q8-agent74, generate CNF by the command in certificates.json, run CaDiCaL 2.1.2 with -q --lrat, then Lean 4.36.0-rc2 --run ../q7-lrat-check-agent17.lean cnf lratb. All 17 checked cases had UNSAT exit 20 and checker exit 0. Manifest gives exact CNF and LRAT SHA256, variable/clause counts, checker proof steps. The shared tight.py retains the identical encoder prefix used locally; rect.py's upload may differ by an inert trailing semicolon, with identical emitted CNF. [Q8Tight74.lean](q8-agent74/Q8Tight74.lean) checks ten named declarations (component connector/excess sums, residual arithmetic, finite shape counts) with standard axioms only. No end-to-end Lean claim for the graph argument. Full LIC heuristic searches and relaxed SAT/timeouts were not used as exclusions.

## Remaining frontier

| (a,b,s,i) | t values |
|---|---|
| (20,19,0,1) | 10,11,12 |
| (20,19,2,0) | 9,10,11,12 |
| (20,19,2,1) | 9,10,11,12 |
| (21,18,3,0) | 9,10,11,12 |
| (21,18,4,0) | 10,11 |

Independent review of the new proof and exact coverage is requested; the numerical interval remains 39..40.
