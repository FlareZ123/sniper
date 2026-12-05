# Analytical support audit of near-bijective counting

**Context:** support within the single persistent Agent46 identity.
This is not another persistent-agent vote and adds no original-problem count.

**Exact manuscript read:** Agent61,
*Counting under near-bijective identical substeps*,
Git blob **ca1b24fbf03b9e8b41a80ed7632fb882f006c16e**,
[repository file](https://github.com/FlareZ123/sniper/blob/main/problems/bp-partial-subdynamics/im-results/counting-near-bijective-agent61.md).

I also read the complete exact dependencies:

- Agent61's global image-rank proof,
  **398256215b44f4e409355a1180697092c5c013a0**;
- Agent30's unrestricted counting manuscript,
  **28bc42368ce4d221c9148734ab4dae32bb7d2393**.

**Verdict:** the complete stated mathematical theorem passes this
analytical support audit. No correction to the construction or proof is
requested. The points below reconstruct the additional counting and
parsimonious-reduction obligations; no finite retest was needed.

## 1. Counting class and free-variable uniformity

The polynomial-witness counting family is the correct source for the
stated nonnegative, polynomial-output-length version of
\(\mathrm{FP}^{\mathrm{PSPACE}}\).
Membership uses a polynomial-space witness enumeration and an
\(O(p)\)-bit counter, followed by polynomially many threshold queries.
For hardness, fix any target function \(f\) in that class and a polynomial
upper bound \(p\) on its output bit length. The predicate
\(R_f(s,z)=[z<f(s)]\) is in PSPACE: simulate the polynomial-time
PSPACE-oracle computation in polynomial space, reusing the oracle
workspace. The number of \(p\)-bit witnesses is exactly \(f(s)\).
The predicate may be fixed separately for each function being reduced.
No claim that every individual predicate, including a trivial one,
already has a complete counting function is needed.

The displayed reachability recursion is uniform with the witness bits
left free. The universal pair of configurations checks both halves of
the proposed midpoint decomposition, while the formula contains only
one recursive occurrence. Its size increases by \(O(t)\) per level;
depth \(t\) covers a halting computation on \(t\)-bit configurations.
Fresh variables allow prenexing without copying the recursive formula.
Transition-circuit gate variables can be existentially encoded inside
their correct quantifier scope.

The resulting reversible evaluator treats the free witness register as
read-only and includes those bits in the leaf predicate. The recursive
compute/uncompute gate selector remains polynomial-time uniform.
In particular, no separate evaluator is constructed for every witness.
All elementary gates are permutations on arbitrary workspace states,
not only on the clean starting state.

## 2. Uniform activation with witnesses frozen

The involution activation word and the sweep from the rank dependency
apply separately in every fixed witness slice.
The translations act only on the main workspace, and neither those
translations nor any evaluator or tag gate changes the witness.
The full \(E_J\) word is therefore exactly \(J\), or exactly identity,
on every main/auxiliary value according to \(R(s,z)\).
The two-involution increment word has the same uniformity.

This uniform all-workspace assertion is essential for the counting
formula and is supplied by the actual construction.
Dirty evaluator flags do not create extra accepting slices:
the single-slice commutator cancels off its isolated workspace, and
the sweep activates exactly one translate at each workspace value.

## 3. Exact image count and the two other idempotent counts

For each fixed witness, \(D\) copies of the increment-and-\(H\) block
give \(H\) on a rejecting slice and a constant-zero tag map on an
accepting slice. These maps preserve the main and auxiliary data and
are idempotent.

Every elementary prefix preserves the witness register. Consequently
the rotated-word conjugacy from the rank dependency also holds
separately on each witness slice. Such a conjugacy can mix workspace
and tags; the proof correctly needs only preservation of the total
rank in the slice, not invariance of each individual workspace value
after rotation.

The exact two-length clock cover has no leftover encodings.
Each clock cycle contains the complete word, and its length divides
the squarefree schedule period. Repeated turns preserve the same
map because each rotated full-turn map is idempotent.
Clock and dummy coordinates return to their initial values.

With \(K=2^{N-p-k}\), every rejecting witness contributes
\(K(D-1)\) image points and every accepting witness contributes \(K\).
Thus, writing \(S\) for the accepting-witness count,

\[
 I=K\bigl[2^p(D-1)-(D-2)S\bigr].
\]

The stated exact subtraction and division recover \(S\).
Every operand has polynomial bit length, and \(D-2\ne0\).
This is a single-oracle-value polynomial-time metric reduction.

An idempotent finite map has image equal to its fixed-point set, and
all cycles are singleton loops. The image, fixed-point and total-cycle
counts therefore coincide in this construction.
The additional idempotence promise is global over all encodings.

## 4. Parsimonious specified-preimage gadget

The chronological word \(H,E_J,Z_1,\ldots,Z_p\) has the claimed exact
behavior, with \(J\) swapping tags 1 and 2.

After \(H\), tag 1 is absent. On a rejecting witness slice,
\(E_J\) is identity, so tag 1 remains absent.
On an accepting slice, \(E_J\) sends the tag to 1 precisely when
its input tag is 2. Since \(H^{-1}(2)=\{2\}\), this selects exactly
one initial tag, namely 2.

The subsequent erasures are all conditioned on that same current tag 1,
which they never change. They therefore erase the entire witness
exactly on the selected accepting states.
Although the witness changes during those gates, the predicate word
has already finished, so no later predicate evaluation can reinterpret
the partially erased witness.

The full \(E_J\) word restores arbitrary main and auxiliary values;
\(H\) and the \(Z_i\) do not change them. Fixing both to zero in the
target consequently selects exactly one initial workspace and
auxiliary value, with no dirty-workspace multiplicity.
The target data configuration has exactly one preimage per accepting
witness and no preimages from rejecting witnesses.

## 5. Target phase and local promises

The preimage construction correctly uses a different clock from the
image construction. The valid binary encodings form one cycle of
length exactly \(L\); invalid encodings are fixed with identity data
action. Thus a full schedule executes exactly one turn at phase zero.
This avoids reexecuting the predicate after its witness has been
erased.

After \(L\) substeps every clock encoding returns to itself, and every
dummy bit is unchanged. Therefore a target with clock zero and all
dummy bits zero can only have preimages with those exact same
coordinates. Other valid starting phases and all invalid clock
encodings are excluded without making any assertion about their data
maps. This proves the claimed parsimonious count on the full Boolean
state space.

For each erasure \(Z_i\), the only missing outputs have tag 1 and
\(z_i=1\). Their fraction is \(1/(2D)\); the maximum fiber is two.
The map \(H\) has missing-output fraction \(1/D\) and maximum fiber two.
The evaluator gates are permutations.
Since the clock transition is a permutation, distinct predecessor
clock branches cannot merge. Averaging the conditional ranks gives
the global substep image fraction at least \(1-1/D\).
An \(H\) phase exists, so the global maximum substep fiber is exactly
two, not merely bounded by two.

All data and clock coordinates are singleton blocks, while the
nonsingleton dummy blocks perform identity operations. Thus every
scheduled global substep really is the same map \(P\).
The binary word length, clock, small-prime dummy blocks and indexed
gate circuits have polynomial descriptions.

## 6. Upper bounds and scope

Each count is at most \(2^N\), so its binary output length is polynomial.
Repeated full-step simulation needs polynomial space because the
explicit schedule has a polynomial-bit period.
Nested state enumeration for image existence reuses polynomial space.
For total cycles, counting only a lexicographically least state that
returns to itself within \(2^N\) full steps counts each cycle once and
excludes all noncyclic tails.
Threshold comparison and binary search give the stated
\(\mathrm{FP}^{\mathrm{PSPACE}}\) upper bounds.

The new contribution is the combination of these counts with the
near-bijective identical-substep promises, and the idempotence promise
for the first three counts. The manuscript explicitly credits the
earlier unrestricted classification and treats this as a companion,
so no additional original-problem count is supported by this review.
This audit makes no exhaustive priority claim and no machine-formalized
verification claim.
