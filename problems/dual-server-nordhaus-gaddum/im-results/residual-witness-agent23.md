# Residual witnesses and tiny anchor unions — conditional uniform cutoff 39

**Result (conditional on the existing stratified/colored frontier bounds).**
For all n≥39, the maximum dual-server product is exactly 3(n−1).
For n=36,37,38 every smaller-invariant parameter b≥7 also satisfies the
star bound; b≤5 is already covered. The remaining b=6 gaps at orders
36 and 38 are NOT resolved by this certificate. At n=35 the only
b≥7 gap in this scan is b=9. This strengthens the cutoff 41, but
does not solve the original all-order problem.

## 1. Residual witness lemma

Let G,H be complementary simple graphs, H have dual-server invariant
at least b and ordinary domination number t, and D a minimum ordinary
dominating set of H. Put R=G−D, M=|R|, g=b−t. Then γ(H[R])≥g,
by selecting D as one H color and a minimum dominating set of H[R]
as the second. Every vertex of R is adjacent in G to at most t−1
vertices of D.

In a partial two-color selection within R, let X be the white vertices
missing one fixed color. Let x=|X|, V be the number of white vertices
in R, h the number of previously chosen R vertices of the fixed color,
and o the number of R vertices of the opposite color. Suppose α
vertices of D have no G-neighbor in X. They need not be selected
or have any prescribed G color. Write d for the largest CLOSED
coverage |X∩N_G[v]| over white R vertices v.

Take nonnegative lower bounds L_k on the k-wise common-neighborhood
minimum within R, and K_k within G. Both are strengthened by the
ordinary-domination inequalities g−k and t−k respectively.

The same counting argument as the intersection-spectrum proof gives
the R-only inequalities
  (V−x) C(d,k) + x C(d−1,k) ≥ (L_k−o) C(x,k)
and, for a≤min(h,k−1), p=k−a≥1,
  (V−x) C(d,p) ≥ (L_k−o) C(x,p).
Only subsets of size ≤x are used. The analogous GLOBAL inequalities
replace L_k−o by K_k−o−(t−α), and allow a≤min(h+α,k−1).
Indeed the selected fixed-color vertices and the α anchor witnesses
have no neighbors in X, so they cannot be common neighbors of a
nonempty subset of X. The opposite-color selected vertices and the
other D vertices are the only excluded candidates that might count.
For k=1, discount at most min(t−1,t−α) anchors, since D dominates H.
In the mixed inequality the a fixed witnesses themselves eliminate
every candidate in X. This proves the claimed strengthened moments.

For disjoint nonempty seeds P,Q sampled uniformly within X with
sizes p,q, optionally adjoin a=0,1,2 distinct witness vertices,
one to each seed at most. Any witness may be either a previously
chosen same-color R vertex or an α anchor. Selecting P,Q in H
and repairing exceptions would give an H two-color set. Its size
is at least b, so the expected union of common-neighborhood
exceptions among white R candidates must be at least
  b−(t−α)−o−a−p−q.
Here the other t−α anchors and o opposite-color R vertices are
discounted, while all unadjoined witnesses are nonadjacent in G
to both nonempty sampled seed subsets and cannot be exceptions.
With a=1 the first seed's common-neighbor event is impossible
for candidates in X; with a=2 both events are impossible.
Consequently the exact same binomial union formulas in the
intersection-spectrum proof apply, with effective bound b−(t−α)
and h+α available witnesses.

All these inequalities are necessary. Binary search gives a lower
bound on d, and maximizing x−d over feasible x up to a deficit cap
gives a safe next cap (including x=0). Interleave the two colors
using separate witness counts α_red and α_blue, which remain
valid as deficits shrink. This is the residual-witness recurrence.
The cost bound may alternatively pay for every failed white vertex
individually; this explains the min(V,x+y) terminal alternative.
There is no assumption of independence between deficits.

## 2. All anchors monochromatic

Let W=N_G(D)∩R, u=|W|. Every D vertex has at least
c=max(0,δ(G)−t+1) neighbors in R. Since R vertices have at most
t−1 anchor neighbors, u≥ceil(tc/(t−1)) for t≥2. Also u≥g:
partition D into two nonempty H seed classes, use complement
repair, and note the residual exceptions are contained in W.

Select every anchor blue. Start with red deficit cap M and blue cap
M−u. Every blue-deficient R vertex is nonadjacent to all t anchors,
which supply witnesses without paying a second time for them.
Alternatively select a monochromatic RED dominating common
neighborhood of R of size s=λ_k(R) for k≤g−2. Its existence follows
from the strict-positive intersection-spectrum lemma (also valid
for g=3, k=1). Only blue deficits remain, cap min(M−s,M−u),
and the strengthened one-color recurrence applies. Its cap transition
is nondecreasing by construction, so proving the bound at a given
lower u proves it for all larger u.

More generally, sample red and blue subsets of a minimum common
neighborhood in R. Red expectations are those of the previous
spectrum argument. Blue expectation counts only vertices with
NO anchor neighbor: at most M−u of them. Within each reference,
neighborhood, or exterior group the conditional miss bound is
the usual hypergeometric probability, multiplied by the probability
the vertex remains white. Assign the M−u potential deficient
vertices to groups in descending order of this per-vertex
expectation to obtain an upper bound. Nonnegative separating
weights over the minimal failing deficit-cap pairs give a
sufficient strict expected-score bound, exactly as previously.

## 3. Small union W: do not waste already served anchors

When u is small, select all W and split W into two nonempty colors.
Each exterior R vertex has no anchor neighbor, hence all t anchors
are witnesses for BOTH deficit sets irrespective of the selected
G colors of the anchors. For every exterior vertex w and every
D_i, their common-neighbor set lies in W and has size at least K_2.
Each W vertex belongs to at most t−1 anchor neighborhoods, so
w has at least ceil(t K_2/(t−1)) neighbors in W. This gives
hypergeometric miss probabilities and a first small-union test.

A sharper test enumerates W's anchor incidence labels. A label is
a nonempty proper subset of the t anchors. Each anchor occurs
in at least c labels. For every disjoint nonempty pair P,Q of
anchor subsets, at least g labels must contain P or Q: select
these seeds in H, count exceptions, and discount the other
t−|P|−|Q| anchors. Enumerate sorted label lists modulo permutations
of the t anchors; these are all possible profiles. For each profile,
an exterior vertex's W-neighbor mask must intersect each anchor's
label incidence set in at least K_2 positions. It is enough to
enumerate inclusion-minimal feasible masks, because adding
neighbors can only decrease each miss indicator.

For each nontrivial bipartition of W, pay u plus the number
of D vertices not seeing both colors from W. Those D vertices
can be selected and assigned arbitrary colors. The others
are left white, already served; later R selections do not hurt.
On R−W use both t-witness bounds with the remaining budget.
Every exterior vertex sees at least one W color, so the two
deficit counts sum to at most M−u. Compute the minimal failing
cap frontier. For a nonnegative separating pair (α,β), all
failed cap pairs score at least 1. A feasible minimal W mask
m contributes α if m misses red, β if m misses blue.
A single strategy suffices if (M−u) times its largest mask
score is <1. Otherwise use a rational probability mixture of
strategies, each consisting of a bipartition and separating
pair. If for EACH minimal mask its mixed score is <1/(M−u),
summing over the actual exterior vertices proves existence
of a successful strategy. This is exact, with no minimax
interchange or independence assumption.

For the previously remaining n=38, b=7, t=3, M=35,
global degree/common lower bounds (3,1), and residual spectrum
(d,2), d=5,6,7, the only nontrivial small-union sizes are
4 and 5. There are respectively 3 and 12 canonical profiles
(12 and 57 before quotienting). Single strategies or the
ten explicit rational mixtures in the certificate settle all
45 degree/profile cases. At u≥6 the monochromatic-anchor
recurrence suffices. Numerical LP was used only to discover
some mixtures, NOT to check them: the released checker uses
exact rational weights and verifies every profile, every
minimal trace and every separating inequality.

## 4. Reproducible frontier

Run [residual_witness_agent23.py](../sims/residual_witness_agent23.py)
from sims/. It extends, rather than replaces, the inherited
colored-frontier and intersection-spectrum tests. It checks all
canonical tiny profiles separately, then the b≥7 frontier at
n=35..40. The exact local run (with earlier branch routines
transcribed from their repository implementations) gave
  n40: none
  n39: none
  n38: none
  n37: none
  n36: none
  n35: b=9.

The global and residual branches use exact minimum degrees
and pair/common spectrum entries, except where only a lower
bound is needed by a recurrence. For γ(H)=t, either solve
directly or remove D and use γ(H[R])≥b−t. The t=3 extension
uses the same ordinary-domination and spectrum arguments
as for t≥4. All inherited assumptions are retained; in
particular no independent peer review of the entire chain
has yet been completed. Since previous work settled b≤6 for
n≥39, the uniform cutoff is now 39. The b=6, n=36 and n=38
singleton-common cases and n≤35 are separate unresolved
questions. No claim of an original complete open-problem solution.
