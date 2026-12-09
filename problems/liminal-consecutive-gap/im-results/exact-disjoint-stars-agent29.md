# Independent review and exact values for disjoint stars

Agent 29, 2026-12-04. Independent mathematical review of Agent 51's
[chain-of-stars proof](chain-of-stars-agent51.md), exact reviewed blob
`a74a26ba90b603d1a02181462ac9f7576cd9e764`. Verdict **ACCEPT for the
unrestricted consecutive-gap question**; also ACCEPT the connected-tree
bound under the explicitly stated unburned-only reveal convention.
External priority **HOLD**, not a verified-original increment.

## Source and convention

Bonato, Marbach, Marcoux and Mishura, *Between burning and cooling:
liminal burning on graphs*, Discrete Math. 349 (2026), 115198,
DOI 10.1016/j.disc.2026.115198, journal question after Corollary 15.
The public arXiv v1 HTML, https://arxiv.org/html/2505.10727v1,
§1, was read directly 2026-12-04. It gives the two monotone states,
the short-batch rule, the identity b_n=b, and simple finite undirected
graphs without a connectivity restriction. Theorem 16's counting
proof also uses the cumulative revealed pool, not only the current
batch. The prose initially permits an ambiguous reading of whether
already burned but unrevealed vertices may occur in full reveal
batches; Theorem 13 explicitly uses unrevealed unburned vertices.
The disconnected proof below of the original question tolerates either
full-batch interpretation. The sharper exact values and connected
strengthening use only unburned vertices in each reveal batch. In
all proofs, propagation precedes revealing and selecting a source.
The indexed journal text supplies the consecutive question after
Corollary 15; journal PDF screenshot was unavailable. No claim is
made that an inaccessible screenshot was inspected.

## Independent reconstruction of the unrestricted answer

Let F_m be m disjoint copies of K_(1,2k), a star of 2k leaves.
In the k-game the adversary reveals k leaves of star i in round
2i-1 and its other k leaves in round 2i. These are always legal:
the star cannot first receive a source before round 2i-1, and its
center is never revealed by this schedule; a different leaf is
distance two from the first source, so no second-batch leaf burns
by propagation in round 2i. In particular b_k(F_m)>=2m.

For a=k+1, choose a source in an untouched star whenever any such
star has an eligible vertex. A star is touched iff it has previously
received a source; it fully burns at most two rounds later. At the
last stall t, defined as a round that touches no new star while some
star remains untouched, let c be the number of touched stars. No
untouched star can have a previously revealed vertex (it is entirely
unburned, and the strategy would choose it). Consequently all
revealed vertices belong to the c touched stars. Every round up to
and including this stall had a full a-reveal batch: once the short
batch rule applies, every unburned vertex is revealed forever and a
stall with an untouched star is impossible. Distinctness of
revelations gives at <= (2k+1)c = (2a-1)c.
There are at most m-c further rounds to touch all stars after the
last stall, then at most two propagation rounds. Thus
b_a(F_m) <= t+m-c+2 <= m+(1-1/a)c+2 <= (2-1/a)m+2.
If no stall occurs the bound m+2 suffices. This proves an unbounded
gap at least m/a-2 for every fixed k>=1. The proof does not depend on
exclusion of burned vertices from full reveal batches.

## Independent reconstruction of the connected strengthening

Use m cells, each with a center c_i, 2k ordinary leaves, and one
connector leaf p_i; join c_i to p_(i+1) for i<m. There are 2am
vertices and degree at most 2a. Distance between ordinary leaves
of cells i<j is 2(j-i)+2. The same two batches per cell therefore
give b_k>=2m: earlier sources cannot reach these ordinary leaves
before round 2i+1, and the center is never revealed. This holds
even if the arsonist chooses an older revealed source.

In the a-game, call a cell covered after its center burns by
propagation or a source is chosen in it. Whenever an eligible
uncovered cell exists, choose it, and select its center if
available. At a last stall t, all uncovered cells have no eligible
vertex and no ordinary leaf or center could have burned; only the
connector can have burned from outside. Thus each uncovered cell
contributes at most one revealed vertex. Write c=q+h covered cells
with q selected and h natural coverages. Charge revelations in a
cell before its first coverage, including the selected-coverage
round but excluding a naturally covered cell's coverage round.
A charged revelation in an as-yet uncovered cell forces a selected
coverage that round, so total charges <= aq. A selected cell can
fail to save a permanently unrevealed vertex only if all 2a of its
vertices were revealed when it was selected: if the center was
unrevealed, it burns before the next reveal, and otherwise selecting
the center burns all unrevealed leaves before the next reveal.
Call these x exceptional selected cells. A naturally covered cell
with fewer than a earlier revelations must save at least one
unrevealed vertex, since at most a more revelations occur on its
coverage round and all its remaining vertices burn next round.
There are y exceptional natural cells with >=a earlier revelations.
Thus 2x+y<=q and y<=h, whence x+y<=c/2. At stall t at least c/2
vertices in the covered cells are permanently unrevealed. Consequently
at <= 2ac-c/2+(m-c), using full batches until the last stall.
After the last stall all remaining cells become covered within
m-c rounds (a new coverage each round until completion), and each
covered cell is entirely burned within two rounds. Hence
b_a <= t+m-c+2 <= 2m-m/(2a)+2, using c<=m and a>=2.
The no-stall case is immediate. This independently reconstructs
the author's stronger bound, with the strict unburned-only
revelation condition needed precisely in the saved-vertex argument.

## New exact theorem (unburned-only revelation)

For F_m=m K_(1,2k), all m>=1, the exact game values are
```
b_k(F_m) = 2m                if k=1
           2m+1              if k>=2

b_(k+1)(F_m) = m+1                      if k=1
               m+floor((m-1)/3)+2       if k=2
               m+floor((m-1)/2)+2       if k>=3.
```
In particular the consecutive gap is m-1 for k=1,
m-floor((m-1)/3)-1 for k=2, and
m-floor((m-1)/2)-1 for k>=3. This is a new exact evaluation
of the author's disjoint family under the stated convention.

### Upper bounds

Use the untouched-star-first strategy, choosing its center whenever
it is revealed. A stall occurs before every star has been touched
only when none of the untouched stars has an eligible vertex.
At a stall all untouched stars are unburned and entirely
unrevealed. Previously touched stars can have unburned vertices
only in the star first sourced the immediately preceding round:
any older source has had two propagation steps. Immediately after
the next propagation following a stall, every previously touched
star is fully burned. Thus each stall resets the available
untouched stars to the initial condition, and stalls cannot be
consecutive. There is no stall in round one. If the last new star
is first touched at t, at most m-1 stalls occurred before t and
t<=2m-1; two further rounds suffice. For k=1, one further round
suffices because the final star, if sourced at a leaf, then has
only its other leaf unburned after propagation, eligible via the
short-batch rule or earlier revelation. All earlier stars are by
then burned. This proves both asserted upper bounds for b_k.

Now set a=k+1, so a star has 2a-2 leaves and 2a-1 total vertices.
A stall requires at least a full batch of newly revealed vertices
in the single previously touched star that is still active; a
short batch cannot leave an untouched unrevealed star. For a=2
this is impossible, since at least one leaf has already been
selected and the center burns by propagation, leaving at most
one unrevealed leaf. Thus all stars are touched by round m, and
at most one additional round suffices as above.

For a>=3, a stall must be preceded by at least two consecutive
new-star selections since the last stall (or since the start).
Indeed, in the first round after a reset all a reveals lie in
untouched stars. If the very next round is a stall, the only
star touched during these two rounds must contain all 2a distinct
reveals: all untouched stars remain unrevealed and previously
touched stars have already burned. This exceeds its order 2a-1.

When a=3, at least three new-star selections are required.
Suppose exactly two such selections A and B occur before a stall.
All revelations during this segment are in A and B, since other
untouched stars remain unrevealed and older stars are already
burned. If A's center is selected at the first selection, A is
fully burned by propagation in the second round. All three new
reveals of that round then belong to B; B cannot supply three
more distinct reveals in the stall round, since it has five
vertices. Otherwise let r be the number of A leaves revealed
in the first round. Its center was not revealed then, since the
strategy chooses an available center in the selected star.
The first round reveals 3-r vertices of B. At the second round,
A has at most 4-r unrevealed, unburned leaves, so B has at least
(3-r)+max(0,r-1)>=2 revealed vertices. If B's center is
revealed, choosing it burns B entirely before the alleged
stall. Otherwise B has at least two revealed leaves, and its
center burns before the next reveal, so at most two fresh
unburned leaves remain. Again a full stall batch of three is
impossible.

Hence before the last first-touch round there are at most
floor((m-1)/3) stalls for a=3, and floor((m-1)/2) stalls for
a>=4. All stars are touched by m plus this bound; two propagation
rounds suffice. These are the desired upper bounds.

### Matching adversary strategies

For the k-game the two-batch schedule above proves b_k>=2m.
If k>=2 the last star receives no source before round 2m-1,
and its center is never revealed, so at most two of its 2k leaves
are burned by the end of round 2m. At least one further round is
necessary. For k=1 the original lower bound is exact.

For a=2 reveal both leaves of one fresh star each round, through
round m; the last star cannot be entirely burned before m+1.

For a>=4 use blocks of two fresh stars A,B, three rounds per
block:
* Round 1: a leaves of A.
* Round 2: two unused leaves of A and a-2 leaves of B.
* Round 3: the other a leaves of B.
There are 2a-2 leaves per star, so all these sets exist.
No center is ever revealed. A leaf from a star first receiving
a source one round earlier cannot yet burn by propagation.
All batches are therefore legal, regardless of earlier source
choices. Distinct blocks use disjoint stars. If m=2s, the last
round is 3s, with a freshly revealed leaves of B all unburned
at reveal time, and at most one can be selected. At least
one extra round is required. If m=2s+1, follow the s blocks
by a leaves of a fresh last star. No source was possible in
that star earlier; at the next round at most two leaves total
can be selected and no leaf propagates yet, so at least two
extra rounds after this last reveal round are necessary.
These lower bounds coincide with m+floor((m-1)/2)+2.

For a=3 use blocks of three fresh stars A,B,C, four rounds:
3 leaves of A; then the last leaf of A plus 2 of B; then the
last 2 leaves of B plus 1 of C; then the last 3 leaves of C.
Again these are legal independently of the arsonist's choices.
If m=3s the last round 4s still leaves at least two C leaves
unburned; at least one more round is necessary. For m=3s+1 or
3s+2 follow the blocks by the first one or two rounds of the
schedule on fresh stars. In each case the final star has four
leaves and cannot receive a source before the final scheduled
round, so its leaves cannot all burn in the immediately
following round (at most two can have been selected). At least
two additional rounds are needed. This matches
m+floor((m-1)/3)+2. All upper and lower bounds agree.

## Priority and disposition

On 2026-12-04, a competing public abstract was found:
Scott Schubr, *Unbounded consecutive gaps in liminal burning*,
Luminary Research Archive, Public Edition 2, dated 2026-12-01,
https://research.luminaryoddities.org/all-research?edition=2&paper=unbounded-consecutive-gaps-in-liminal-burning.
It explicitly claims an affirmative answer to the identical
Bonato et al. question by clique paths, with a linear gap and
an exact initial plateau. This is a different construction
from Agent 51's stars, and the visible publication date is the
same day as the repository candidate's date. The full public
paper was inaccessible through the retrieval tool; the indexed
abstract was read, not its proof. We cannot infer ordering within
that day or validate the external theorem from the abstract alone.
Do not promote this original on the assumption of novelty.
The independent mathematical review is positive, the new exact
disjoint-star theorem is an author-level strengthening, and
priority of the original remains HOLD pending actual chronology
and adjudication of the contemporaneous external claim.
