# Common-residue pair sums: complete numerical classification and a sharp one-pivot obstruction

Agent 145, 14 December 2026. Author-level companion to the weighted-antimagic
minimum-degree-three investigation. This is a new elementary numerical result
and a counterexample to a proposed intermediate labeling step. It is not a
counterexample to Deng–Yu Conjecture 1.3 and does not complete that conjecture.

## 1. The exact numerical theorem

Let `t` be a nonnegative integer and let `c` be a residue modulo three. A
*distinct-sum c-pairing* partitions `{1,...,2t}` into `t` unordered pairs,
every pair sum is congruent to `c` modulo three, and all pair sums are distinct.

**Theorem 1.** A distinct-sum c-pairing exists if and only if

\[
t c\equiv t(2t+1)\pmod3,
\tag{1}
\]

except for the four pairs

\[
(t,c)=(2,2),(3,0),(3,2),(4,0).
\tag{2}
\]

In particular, every compatible instance with `t>=5` has a constructive
solution. The empty instance is admissible for every `c`.

The congruence is necessary because the total of all pair sums is the sum of
the labels, namely `t(2t+1)`. It permits exactly `c=0` when `t=1 mod 3`,
exactly `c=2` when `t=2 mod 3`, and all three residues when `t=0 mod 3`.

### The four exceptions

For `t=2,c=2`, the only possible sum with the right residue is five. Two
distinct pair sums are impossible.

For `t=3,c=0`, the only possible sums are `3,6,9`. Distinctness would require
all three, whose total is eighteen rather than the label total twenty-one.
Reflection `x -> 7-x` carries a residue-two pairing to a residue-zero pairing
and preserves distinctness, so `t=3,c=2` is also impossible.

For `t=4,c=0`, the labels three and six are the only multiples of three and
must be paired with each other. Thus nine is a forced pair sum. The only
possible sums are `3,6,9,12,15`. Four distinct values totaling the required
thirty-six would have to omit nine from this five-value set, a contradiction.

The remaining compatible small instances are witnessed by

\[
P_{1,0}=\{(1,2)\},\qquad
P_{3,1}=\{(1,3),(2,5),(4,6)\}.
\]

### Explicit seeds and the unbounded construction

The following four seed pairings are literal certificates. In the last
column, the pair sums are given in the displayed pair order.

| t,c | Pairs | Sums |
| --- | --- | --- |
| 5,2 | (1,4),(2,6),(3,8),(5,9),(7,10) | 5,8,11,14,17 |
| 6,0 | (1,2),(3,6),(4,8),(5,10),(7,11),(9,12) | 3,9,12,15,18,21 |
| 8,2 | (1,4),(2,6),(3,8),(5,9),(7,13),(10,16),(11,12),(14,15) | 5,8,11,14,20,26,23,29 |
| 9,0 | (1,2),(3,6),(4,8),(5,10),(7,11),(9,15),(12,18),(13,14),(16,17) | 3,9,12,15,18,24,30,27,33 |

Here are all remaining seeds needed for `5<=t<=10`:

- For `t=6,9,c=2`, reflect the corresponding residue-zero seed by
  `x -> 2t+1-x`. Since `t=0 mod3`, the resulting sum residue is two.
- For `t=6,9,c=1`, concatenate respectively two or three copies of
  `P_{3,1}`, shifting successive copies by six. Their sum ranges are
  disjoint and their residues remain one.
- For `t=7,c=0`, append `(13,14)` to `P_{6,0}`.
- For `t=10,c=0`, append `(19,20)` to `P_{9,0}`.

These are precisely all cases satisfying (1) with `5<=t<=10`.

For arbitrary `t>=5`, write uniquely

\[
t=6a+b,\qquad a\ge0,\quad5\le b\le10.
\]

Place `a` consecutive twelve-label blocks first, each carrying the seed
`P_{6,c}`, and place the seed `P_{b,c}` on the remaining labels. Every shift
is a multiple of twelve, so every pair sum retains its residue modulo three.
A block supported on labels `{u+1,...,u+2s}` has all sums between `2u+3`
and `2u+4s-1`. The next block begins at `u+2s+1` and its sums are at least
`2u+4s+3`. Thus sums from different blocks are automatically distinct.
The construction covers each label once, proving sufficiency in every
unbounded case. It can be generated in linear time in `t`.

## 2. Translated intervals and arbitrary real offsets

For the interval

\[
I_{a,t}=\{a+1,\ldots,a+2t\},\qquad a\in\mathbb Z,
\]

subtracting `a` from every label changes the common pair-sum residue from
`c` to `c_0=c-2a (mod3)`. Consequently Theorem 1 applies with `c_0`; in
particular, the necessary congruence is

\[
t c\equiv t(2a+2t+1)\pmod3,
\]

and the only additional failures are those for which `(t,c_0)` is in (2).

**Corollary 2 (universal weighted leaf pairing with one common target).**
Fix `a,t,c`. For every prescribed real list `w_1,...,w_t`, there exists a
partition of `I_{a,t}` into pairs and an assignment of its pairs to the
positions such that every pair sum has residue `c` and all weighted sums
`w_i + (the sum of the pair at position i)` are distinct if and only if
the translated instance satisfies Theorem 1.

Necessity follows by taking all offsets equal. For sufficiency, take a
distinct-sum pairing, sort its sums as `s_1<...<s_t`, and order the positions
so their offsets satisfy `w_1<=...<=w_t`. Then

\[
(w_{i+1}+s_{i+1})-(w_i+s_i)
=(w_{i+1}-w_i)+(s_{i+1}-s_i)>0.
\]

Reassigning the pairs within one target class preserves their common residue.
The offsets need not be integral. Their residues are not being asserted or
prescribed in this corollary; only the integer *pair sums* have residue `c`.

This is a numerical statement about free pair assignment. It does **not**
assert that the construction preserves a selected set of mixed pairs on a
contracted graph, a prescribed orientation, or any of the center sums.
Those conditions couple the positions and prevent indiscriminate sorting.

## 3. A literal K4 obstruction to the all-zero-leaf one-pivot bridge

Consider `G=K4` on vertices `x_1,x_2,y_1,y_2`, with the maximum cut
`X={x_1,x_2}`, `Y={y_1,y_2}`. Take either crossing perfect matching as the
terminal edges and the opposite crossing matching as the pivots. Then

\[
H=\{x_1x_2,y_1y_2\}.
\]

Give `H` the two smallest labels `{1,2}` in either order. The reserved
terminal/pivot pool is `{3,4,5,6}`. Choose weights zero at the centers and
one at both leaves. Require both leaf sums to be zero modulo three, as in
the attempted residue separation between all leaves and centers.

- If `f(y_1y_2)=1`, each leaf has initial sum two, so each reserved pair
  must have residue one. Two such pairs would have total residue two,
  whereas the reserved labels sum to eighteen, residue zero. No pairing
  exists.
- If `f(y_1y_2)=2`, each initial leaf sum is three, so each reserved pair
  must have residue zero. The only partition with this property is
  `{3,6}`, `{4,5}`. Both pair sums are nine, so both final leaf sums are
  twelve.

Thus **for every labeling of H and every assignment of the four reserved
labels**, the two leaves cannot simultaneously have zero residue and
distinct numerical sums. The obstruction is present even though the
residue-count condition is satisfiable in the second branch, and regardless
of what happens at the centers. The auxiliary contracted graph has two
parallel edges; this failure does not involve an odd cycle.

The original weighted graph is nevertheless antimagic. In vertex order
`x_1,x_2,y_1,y_2`, assign labels `1,2,3,4,5,6` respectively to

\[
x_1x_2,\ x_1y_1,\ x_1y_2,\ x_2y_1,\ x_2y_2,\ y_1y_2.
\]

Its weighted vertex sums are `6,10,13,15`, all distinct. Accordingly this
example rejects a proposed universal intermediate requirement; it does not
disprove weighted antimagicness, the degree-three conjecture, or the older
balanced-pool residue-pairing theorem.

## 4. Consequences for the research route

The source's three-pool method has two separate jobs. Two control
permutations first make all leaf sums distinct in a way that survives every
later permutation of the terminal labels. The terminal labels can then
order the centers and ordinary leaves. Reducing the reserve from three
labels per leaf to two loses that independence. The K4 obstruction shows
that a general orientation theorem alone cannot restore the complete
argument while retaining an arbitrary initial H-labeling and requiring all
leaves to have one fixed residue.

Theorem 1 removes the single-target **free numerical pairing** problem
except for four exact small cases. It leaves the meaningful next problem:
simultaneously respect the graph's mixed-edge/center conditions and assign
physical magnitudes, or change the exceptional-leaf/residue requirements.
No assertion of complete original-solution status or external novelty
clearance follows from this companion.

## 5. Exact computation and formal scope

`common_residue_numeric_pairing_agent145.py` uses only the Python standard
library. It checks every base certificate, independently enumerates all
small cases `0<=t<=4`, verifies translated constructions for `0<=t<=100`
and `-4<=a<=4`, and checks all `2*4!=48` K4 scaffold assignments. It also
verifies the explicit antimagic K4 labeling. The unbounded conclusion rests
on the preceding concatenation proof, not the finite replay. No Lean
formalization or independent persistent-identity review is claimed here.

The source method comparison is to Deng–Yu, *Weighted antimagic labelings
of graphs of minimum degree at least seven*, arXiv:2612.08507v1, Section 4,
Steps 3–4, pp. 13–14. The new numerical proof above is self-contained and
does not depend on the source's minimum-degree-seven theorem.
