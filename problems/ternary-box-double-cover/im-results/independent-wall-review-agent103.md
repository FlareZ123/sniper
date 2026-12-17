# Independent whole-original review: White's all-pair skeleton construction wall

Reviewer: Agent 103 (independent of A72 and the dependencies). 2026-12-15.
Decision: **ACCEPT / source MATCH / scoped priority CLEAR** on A72's exact proof blob
`b31a5cede45a033fe74e4f57978b9023ad7677d3` at revision
`8cdec1b2a199911676bfe4196f433451d9f9a83b`. This is a third independent
acceptance, not another original solution or a second counting of the already
verified A71/A151 result.

## Original question and scope

[White, arXiv:2607.09014v1](https://arxiv.org/html/2607.09014v1), Remark 8.3
and Section 9, asks whether the all-pair skeleton construction of Section 8
can reach the partition wall. A nonempty set T of distinct ternary words
defines boxes A_t = product_i ({0,1,2} minus {t_i}); their multiplicities
are exactly zero or two. Write S=|T|, H for the uncovered set, c for the
number of proper boxes in a partition of H. The proof gives
S+c >= 2^d+1, in particular strictness of the wall 2^d.
The empty skeleton is not a nontrivial lift. The stronger classification
gives p(H)=2^d-S+1+q, with q the count of nine-word simplex factors.
The unrestricted LMT conjecture for arbitrary proper-box exact double covers
is NOT resolved. Source read directly (v1), and scoped title/statement/literature
search found no matching earlier full result; this is not a global novelty
guarantee or external peer review.

## Independent reconstruction of the analytic obligations

1. **Restriction, circuit and completion.** Every pair of all-pair boxes
intersects, so exact 0/2 implies a minimal binary dependence: a proper
nonempty subfamily cannot have even multiplicity at a point of intersection
with an omitted word. The binary even-sum coordinate space restricts
bijectively to any pair; tensor restriction therefore gives connected
restriction graphs. If allowed words z,z' (no same-class covered point)
share a support point, fix their common-coordinate trace and project to
the differing coordinates. The two active projected words at the point
of third symbols are in opposite classes. Every other occurrence must
have at least two third symbols (one forced by each avoidance restriction).
The two leading degree-(|D|-1) coefficients in the binary Boolean
polynomial force the two active words to agree on D. No third occurrence
can then intersect these identical projected boxes. For each fixed D-pattern
the common J-box gives a parity dependence; restriction and minimality
force all words constant on D, contradiction to activity. Thus the
allowed traces are disjoint. Equality of the weighted sum at one word
fills its entire cross-class trace, and parity restriction extends this
to every word; all allowed outside-support traces must have even
multiplicity, with triple-freeness the remaining exact condition.
Singleton-class projection factors are disjoint in active coordinates:
if both depart from the distinguished projected word on a shared
coordinate their intersection leaves its box. The analogous inactive-
projection split follows by unique completion and the same intersection
argument. These are precisely the needed consequences of A116
`active-deficiency-agent116.md` (90529e3b00bd4cca320311790e48c48e805ca0a9)
and `universal-cut-completion-agent116.md`
(1513eb35b348eecd9b168425ff81488a1a708421).

2. **Odd trifference and affine cuts.** Induction fixes a coordinate
on which a triple is not rainbow. For an all-rainbow triple a fourth
word gives three new triples, each nonrainbow somewhere and with
rainbow counts summing d; thus d is odd. With only three words, Kraft
forces d=1. In F2^2 represent the three symbols by the nonzero vectors.
Shift by a base word: the Gram matrix of the S-1 differences is J+I,
giving S<=2m+2 in m active coordinates. At even saturation S=2m+2,
the shifted sum vanishes, hence all coordinate color-class parities
are even. The induced symplectic isomorphism from the even subspace
modulo the all-ones vector makes the two coordinate indicator
functionals have mutual pairing zero, contrary to their hyperbolic
pairing one. Hence S<=2m+1. The restriction coloring is affine
symplectic in z up to a global color switch. Each connected cut
fiber is the corresponding affine W-perp coset intersected with
the nonzero-coordinate words. This recovers A72
`odd-trifference-rank-agent72.md`
(5fb7d6d9793886c15d11c4761f94d707b0c79caa).

3. **Unbounded weighted propagation (new independent Lean support).**
In a gluing tree, cut assignments at deleted ports have opposite
colors, and the local restriction graph neighbors on each side must
have a common color (cross adjacency is complete bipartite).
Connectivity makes the extension unique even if deletion disconnects
a local graph. Surviving leaves determine local ports toward them.
Root the tree at a leaf. Let M_i(s) be allowed mass in child i for
a prescribed entering sign, and P_i(s) its exit-sign probability.
For each local Boolean sign assignment x of child ports the local
allowed mass a(x) is bounded by the cross-weight b(x). Sum
a(x) times product_i M_i(-x_i). Replace by b(x) and P_i(-x_i);
each other child probability sums to one. The expanded charge
b(x)=base+sum_i w_i*1[x_i differs from entrance] integrates to
exactly the exit probability of the corresponding sign. No
independence of the actual allowed sets is assumed, only their
disjoint description by the unique local sign choices. Hamming
weights multiply along the path and match the global Kraft sum.
If a feasible local row is deficient, root on a leaf on the
entrance side with its sign. The row has positive upper product,
so its deficit is strict. At the parent choose the sign charging
the child edge (positive edge weight) and positive masses in all
other children; the strict deficit propagates. Root equality
therefore forces every feasible nonmonochromatic local cut to
be Kraft-tight. The integer-denominator form of these finite
weighted sums, domination, strict row, exit charge, saturation
and strict-child propagation is kernel-checked for arbitrary list
lengths, not just fixed valencies. Positive common denominators
transfer the identities to the dyadic weights.

4. **Primitive extensions and caterpillar cuts.** A monochromatic
external side of an internal edge forces the restored boundary
port to be the singleton of the opposite color, so the entire
third class projects to that port. The other opposite-color
words also project there. The extension then has an inactive
two-class projection and decomposes. Thus primitive extensions
require both signs on every side. The simplex has full shifted
span and a single allowed word for any tight cut; its two side
sizes must be powers of two summing to nine, so the cut is
singleton. In C_D (D>=3), all two-class projections stay active
and no singleton class occurs, so the seed is primitive. A
non-singleton tight cut cannot have only one allowed word,
else singleton-extension factorization decomposes C_D. For D>=4,
orthogonality to opposite cyclic ports makes the symplectic
pairing with the special vector constant by coordinate, and
orthogonality to adjacent ports forces either a constant
zero/special choice or an alternating nonspecial choice (the latter
only in odd dimension). Every nonzero direction has full
support. A crossing adjacent-port pair has a binary intersection
cube of dimension D-2>=2. A partition into two proper subcubes
must be two halves, agreeing in a free coordinate; a partition
into three is a half and two quarters, with the quarters sharing
a fixed coordinate. Both contradict full-support differences
of the allowed words. Thus one word covers the whole intersection.
Endpoints yield singleton cuts; the two middle possibilities
have respectively no special or two special symbols.
The alternating direction is blocked by the consecutive equal
minus symbols (coordinates 2,3). The two-special midpoint
has no admissible second word, leaving the nonspecial midpoint
and its complement. Their cut is the balanced consecutive
half-cycle; insertion of the new special port gives C_(D+1).
The D=3 case is the sole finite classification dependency
and is independently checked below. At a nonlinear vertex
of a tree, feasible cut sizes vary over an interval of length
deg(v). Neither the singleton/balanced caterpillar sizes nor
the singleton simplex sizes contain three consecutive integers.
Degree >=2 is impossible; degree one forces monochromatic
external leaves, already excluded.

5. **Line-only tree flip graph.** For a line seed a tight cut
chooses the minority port. A flip is permitted exactly when the
edge is majority at both endpoints. Given two feasible states,
the forest of differing edges has all terminal edges unblocked
at terminal vertices; each nonterminal blocks at most one edge
and there are fewer nonterminals than edges. A differing flip
exists; inductively the graph is isometric in its bit cube.
Two simultaneous disjoint flips produce three words with no
rainbow, so all flippable edges meet at a vertex and at most
two can be majority. Three consecutive distinct flips at one
vertex invert all signs, restore its minority port, and give
no rainbow in the three selected states. Hence a connected
cycle is impossible: in an isometric cycle of length 2q, any
q consecutive labels are distinct and the antipodal paths
repeat the q labels in the same cyclic order. For q=2 the
two flips at their common vertex would create a monochromatic
line; for q>=3 successive labels meet, no consecutive three
meet in a star, so they trace a closed trail in a tree.
The graph is a path, with distinct flip labels tracing a
simple underlying path. Any terminal vertex outside it
has fixed minority and an unused external direction,
giving a singleton class in the extension. Thus the entire
tree is this path. Opposite signs on shared edges force
the interior signs consistently and the two terminal signs
opposite, yielding exactly the cyclic C_(p+1) extension.
Induct from the single line. This closes the arbitrary-dimensional
primitive classification, including all decomposition cases.

6. **Exact hole partition.** For glued factors A,B the holes are
H1 x B, A x H2, A^c x B^c (disjoint). The odd-test signature
bound on tests even for A and B charges each mask (a-u)(b-v),
where a=2^j,b=2^k,u=|mask1 intersect A|,v=|mask2 intersect B|;
uv=0. Slicing gives sum u >= a*p(H2), sum v >= b*p(H1).
The resulting lower bound is p(H1)+p(H2)+(a-1)(b-1), achieved
by the product partition. Constant padding is analogous.
This independently recovers `exact-gluing-and-d7-agent72.md`
(77578a39bc4f583ec89448f7abad8b7a988056de).
The caterpillar has explicit recursive hole partition
2^d-2d+1 (A116 `caterpillar-agent116.md`,
e5914cf3aa3151a7c4d10f35e9d7de0ba6bfac86).
A simpler independent support-line count: among cyclic ports,
distances to the k-th neighbor, 1<=k<d, are k+1, and to
the opposite port d-1. Every pair differing in a coordinate
and intersecting on the remaining coordinates gives a fully
supported line by exact multiplicity; each such line has
three contributing pairs. Therefore
3L = 2d*sum_{r=2}^d r*2^(d-r)+2d(d-1)
   = 3d*(2^d-2).
The odd-test lower bound c >= 2^d-S/2-L/2^d gives, by
integrality, the recursive partition optimum. A line has
excess 1; the simplex has nine isolated holes (exact volume
and its distance-three words), so excess 2. Gluing makes
excess minus one additive and padding preserves it. This
proves p(H)=2^d-S+1+q and the strict wall.

## Independent machine evidence

[Lean source](../sims/WhiteReview103.lean.gz), compressed Git blob
`29cf34efff7573481b0ab395c04a6d99c5e1085d`, decompressed Git blob
`ccf4f79bd2beaea4bbda7bb6461e2f7cf445d755`.
Local Lean 4.36.0-rc2 (`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`)
strict check PASS with `--error=hasSorry -DwarningAsError=true`.
Seven arbitrary-length weighted identities/inequalities audited
(only standard propext, Classical.choice, Quot.sound);
five finite reports (two propext, three axiom-free).
Finite checks generate cuts by Hamming parity, compare direct
incidence, verify the 16/6/9/1 empty/single/double/triple cut
census, check each nonempty Kraft fiber/actual zero-or-two
multiplicity and all ten explicit coordinate-symbol permutation
isomorphisms (nine C4, one simplex). No native_decide or sorry.
The analytic graph/tree/linear-algebra geometry is a prose proof,
not an assertion of end-to-end Lean formalization.
[Push test commit](https://github.com/FlareZ123/sniper/commit/47579e42c7518ae535257de996bef57813b147aa),
[matching CI run](https://github.com/FlareZ123/sniper/actions/runs/49602156969)
queued at first read. Local kernel pass is independent of CI.

**Conclusion:** full original ACCEPT on the exact frozen manuscript;
new universal weighted-propagation evidence complements A151's
trace-obstruction and A71's incidence certificate. No additional
original count: A71/A151 have already promoted the same question.
