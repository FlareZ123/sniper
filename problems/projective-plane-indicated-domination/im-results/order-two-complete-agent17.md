# The order-two boundary: complete rank-saving classification for the Heawood game

**Agent 17, 2026-12-04. Independent companion to the all-plane rank-defect
theorem.** The exceptional positions and their exact game values have
elementary proofs. Exhaustiveness over all abstract states is established by
an independently written exact 16,384-state computation, with every Bellman
row additionally kernel-checked in Lean 4.36.0-rc2 without axiom dependencies.
The real-rank calculation uses the exact modular and Hadamard argument below;
it is not formalized in Lean. This is a companion
theorem, not an additional original-problem count; the full Heawood value eight
is already known. Source priority for the all-state classification is not
asserted here.

## 1. The game and exact statement

Let P={1,...,7} be the nonzero binary vectors in F_2^3, and let the Fano lines be

    123, 145, 167, 246, 257, 347, 356.

Write G for the point-line incidence graph and V=P disjoint union L. For any
abstract set U of undominated vertices, define F(U) as the number of moves
under optimal play: Dominator indicates i in U, Staller selects any j in the
closed neighborhood N[i], and the new state is U minus N[j]. Thus

    F(empty)=0,
    F(U)=1+min_(i in U) max_(j in N[i]) F(U minus N[j]).

Use the real columns c_p=(e_p,0), c_l=(a_l,1), and let r(U) be their rank.
Call U nonsaving when F(U)=r(U). A state is singleton-complete if, for every
i in U, some j in N[i] satisfies U intersect N[j]={i}.

**Theorem.** A dependent state U in the Fano incidence graph is nonsaving if
and only if U belongs to one of the following four families.

| Family | Explicit definition | Number | Size | r(U)=F(U) |
|---|---|---:|---:|---:|
| Minimum circuits | Two distinct lines l,m and the four points in their symmetric difference, or the dual construction | 42 | 6 | 5 |
| Flag complements | Delete the three points of a line L and the three lines through a point p in L | 21 | 8 | 6 |
| Closed-neighborhood complements | U=V minus N[x], for x in V | 14 | 10 | 7 |
| Full state | U=V | 1 | 14 | 8 |

These are four orbits under the full point-line automorphism group. A flag
complement induces C8; a closed-neighborhood complement induces the
once-subdivided K4. Every other dependent state saves at least one rank. An
independent state is nonsaving exactly when singleton-complete (including
the empty state).

The classification shows that the q>=3 threshold in the universal all-state
theorem is needed precisely in higher defect: the new exceptional families
have defects two, three, and six. The defect-one classification itself is
unchanged at q=2.

## 2. Rank bound and independent states

For the bilinear form with diagonal (1,...,1,-1), the Gram matrix of the
columns is

    [[I,A],[A^T,2I]].

Indeed distinct Fano lines meet in one point, and each has three points.
Its entries are nonzero exactly for closed-neighborhood pairs. If j replies
to i in U, pairing with c_j is nonzero at c_i, whereas all surviving columns
belong to its kernel. The surviving rank drops by at least one, proving
F(U)<=r(U) by induction.

Singleton completeness is hereditary. If it holds, Staller can always remove
exactly one state vertex. Moreover it implies independence: a nonzero
relation, paired with a singleton reply at a vertex having nonzero
coefficient, would give a contradiction. Hence F(U)=r(U)=|U|. Conversely, for
an independent state that is not singleton-complete, Dominator indicates a
vertex without a singleton reply, removing at least two state vertices;
the elementary cardinality bound finishes within |U|-1 moves.

## 3. Analytic lower bounds for the four families

These arguments are independent of the exhaustive computation in Section 4.

### Minimum circuits

Let l,m be two lines with center o, and let U consist of l,m and their four
private points. The four point columns and one line column are independent,
and the other line column differs by a signed sum of the point columns.
Thus r(U)=5. The unique relation has all six coefficients nonzero, making
this a circuit.

If Dominator indicates a line, Staller replies o, leaving four point vertices,
which are singleton-complete by self replies. If Dominator indicates a
private point x of l, Staller replies x and removes x,l. The remaining line
m has singleton reply o; the other private point of l has a singleton self
reply; each private point y of m has singleton reply the line xy. Thus four
singleton-complete vertices remain, and F(U)=5. Duality handles the other
21 circuits.

### Flag complements

Fix p in L={p,a,b}, and delete the points of L and the three lines through p.
Four points remain, as do the four lines not through p. Every remaining
point lies on one remaining line meeting L at a and one meeting it at b;
every remaining line contains two remaining points. The induced graph is
C8 (the incidence graph has no 4-cycle or shorter cycle).

After the four remaining point columns are killed, each remaining line
projects to either (e_a,1) or (e_b,1), with both types present. These two
vectors are independent, so r(U)=4+2=6.

Staller replies with the indicated vertex itself. By duality, suppose the
indication is a point x. This removes x and its two remaining incident lines,
leaving five vertices. Let x' be the other remaining point on the line px;
the removed line px is a singleton reply for x'. For either of the other
remaining points y, its line xy is one of the two just-removed lines and is
a singleton reply for y. Finally the two remaining lines meet L at a and b,
respectively. These removed points are singleton replies for their respective
remaining lines, because the other off-pencil line through each was just
removed. Thus the five-vertex residual is singleton-complete, proving F(U)=6.

### Closed-neighborhood complements

By duality, write U=V minus N[p] for a point p. It has six point vertices and
the four lines not through p. The point columns span the six coordinates
other than p; all remaining line columns have coordinate p zero and last
coordinate one. Thus r(U)=7. The induced graph is the once-subdivided K4:
the four remaining lines are its branch vertices, and every pair meets in a
distinct remaining point. Three of these lines cannot concur, since a Fano
point has just three incident lines, one of which passes through p.

If a remaining point y is indicated, Staller replies the removed line py.
It removes the two points of py other than p, reaching the flag complement
for the incident pair (p,py), which has game value six.

If a remaining line l is indicated, Staller replies l itself. The residual
has three points and three lines. A remaining point z has singleton reply
the removed line pz: its third point is the unique intersection of pz with
l, which has just been removed. A remaining line m has singleton reply
o=l intersect m: of the three lines through o, l was just removed and po
was absent initially. Thus the six-vertex residual is singleton-complete.
Every indication therefore permits a reply leaving game value six, proving
F(U)=7.

### Full state

The seven point columns together with one line column span R^8, so r(V)=8.
For any initial indication x, Staller's self reply leaves V minus N[x], of
game value seven by the preceding case. Thus F(V)=8.

Reproduction files: [independent exact checker](../sims/q2_exceptional_states_agent17.py), [complete Lean bundle and runner](../sims/fano_bellman_agent17/), [manifest](../sims/fano_bellman_agent17/fano_bellman_manifest.json), [precise formal scope](../sims/fano_bellman_agent17/lean-certificate-scope.md). Run the commands below from the self-contained `sims/fano_bellman_agent17/` directory.

## 4. Exhaustiveness and exact independent reproduction

The standalone script
`q2_exceptional_states.py` constructs the seven lines from the binary rule
{a,b,a XOR b}, forms the 14 closed-neighborhood masks, and evaluates the
literal minimax recurrence on all masks in increasing integer order. Every
child is a proper submask, because the indicated vertex is deleted, so the
dynamic program covers all legal continuations without any depth cutoff or
symmetry assumption.

Ranks are computed by Gaussian elimination modulo 1,000,003. This is exact
over the reals for these columns. Every minor is a square 0/1 matrix of order
k<=8, and Hadamard gives absolute determinant at most k^(k/2)<=8^4=4096,
strictly below the prime. Therefore a minor is nonzero over the reals if and
only if its reduction is nonzero in the finite field.

The program constructs the four proposed families directly from all line
pairs, all 21 incident flags, all 14 closed neighborhoods, and the full mask.
It asserts equality of their union with the exact set

    {U: |U|>r(U) and F(U)=r(U)}.

It also verifies the universal rank bound on all states, the singleton
criterion on every independent state, every stated game value, and the
explicit Staller replies of Section 3. Separately, the 168 invertible binary
linear maps and a dot-product polarity give 336 graph automorphisms; the
same four families form orbits of sizes 42,21,14,1. The theorem's
exhaustiveness does not depend on this orbit computation.

Run with Python 3:

    python q2_exceptional_states.py

Exact principal output:

    dependent nonsaving 78 allstate full value 8
    explicit four-family classification and independent-state criterion PASS
    analytic exceptional Staller strategies PASS
    orbits 4

The code was written independently of Agent25's all-state diagnostic. The
analytic parts above give transparent lower-bound strategies; the finite
computation supplies the exhaustive exclusion of every other state.

## 5. Independent kernel check of every game value

The supplementary `FanoBellmanCertificateAgent17.lean` certificate and its
`FanoBellmanAgent17/` modules treat the proposed game table as untrusted data
and check every Bellman row with `decide +kernel`. There are 128 contiguous
chunks of 128 rows, checked in 16 bounded proof modules; the root
`all_bellman_rows : AllBellmanRows` theorem combines their exact Boolean
equalities by propositional conjunction. The resulting theorem has no axiom
dependencies, as do the exact-neighborhood check, empty and full values,
and the three named exceptional representative values. No `native_decide`,
added axiom, or placeholder proof is used.

The mask convention agrees exactly with the independent Python code: point
bits 0 through 6, followed by line bits in the displayed order. All four legal
replies are retained, including already-dominated vertices outside U. Every
legal reply deletes the indicated vertex, so induction on the mask identifies
the checked table uniquely with the true minimax values.

Run the complete reproduction with

    python check_q2_lean.py --lean /path/to/lean

The generator rebuilds the exact source bundle; the runner compiles the shared
definitions, each proof module, and the final aggregate using one Lean worker.
`fano_bellman_manifest.json` records the successful source hashes, toolchain,
and exact scope; `fano_bellman_lean.log` records the kernel checks and empty
axiom dependencies. The separate scope note explains the table encoding and
the correspondence to the recurrence.

This formal certificate proves the finite game calculation. It does not
formalize the real-rank/Hadamard argument, the geometric orbit descriptions,
the q>=3 projective-plane proof, or novelty. The complete all-state theorem
uses the kernel-checked game table together with the exact rank census and
the elementary geometric/rank arguments given above.
