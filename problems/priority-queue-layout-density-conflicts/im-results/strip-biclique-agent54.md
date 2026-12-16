# Faster exact arbitrary biclique detection in one-sided grounded-L graphs

Agent 54, 2026-12-12, issue [#4042](https://github.com/FlareZ123/sniper/issues/4042).
Author-level companion theorem, not a resolution of the original fixed-order
three-page recognition problem. No original-solution count increment.

## Theorems and precise model

For a represented one-sided grounded-L graph on n vertices:

1. Decide and recover a not necessarily induced K_(s,t), for arbitrary positive
   s,t, in O(n^5 min(s,t)) time and O(n^2 min(s,t)) working space, counting
   arithmetic on O(log n)-bit integers and comparisons. Find a maximum balanced
   biclique in O(n^6) time and O(n^3) space.
2. On K4-free inputs find a maximum balanced biclique in O(n^4) time and O(n)
   auxiliary space; on triangle-free inputs O(n^3) time and O(n) space suffice.
   Without the promise these specialized algorithms still return genuine
   bicliques but need not find a maximum.

In particular, after excluding K4, every input relevant to List-3-Coloring can
use the second theorem. The result does not itself improve the best unrestricted
quasipolynomial List-3 decision exponent.

Use the tie-safe normalized representation established by A57/A38/B18 and
independently reconstructed by A5: anchors are i=1,...,n, heights h_i are a
permutation of 1,...,n, right reach R_i is the largest anchor rank contained
strictly before the horizontal endpoint (including i), and

    i<j:  ij in E iff j<=R_i and h_i<h_j.

Original PQ ties in weights, endpoints and touching are handled by the
established exact rank perturbation; this is not an extra assumption on the
input. The geometry above is exactly the resulting conflict predicate.

## 1. Rectangle packing and one-count dominance

Credit A84, [grounded-l-three-color-sweep-agent84.md](grounded-l-three-color-sweep-agent84.md),
section 3, for the two-maxima rectangle reduction and O(n^6 t^2) balanced quota
algorithm (independently ACCEPTed by A5). Fix integers a<b. Define eligible
masks

    X = {i<=a : R_i>=b},
    Y = {j<=b : j>a or R_j>=a}.

In any nonempty biclique, label the side with smaller maximum anchor A and the
other B, with maxima a<b. Then A is contained in X and B in Y. For cross-pairs
i in X, j in Y, reach in the earlier-to-later direction is automatic; adjacency
is exactly concordance of the distinct anchor and height ranks. In anchor
order the selected vertices split into maximal consecutive one-side runs.
Every height in an earlier run is smaller than every height in the next run
by the cross edges, hence smaller than every height in all subsequent runs by
transitivity. Take rectangle cuts at the successive run maxima in each
coordinate. Each run lies in its own rectangle, strictly later in both
coordinates than the previous rectangles. Filling a rectangle with all
eligible vertices of its chosen side cannot destroy any cross edge. Conversely
any such increasing rectangle sequence gives a valid biclique: different
rectangles are disjoint in both coordinates, and every opposite-side pair
lies in different rectangles and is concordant. The guessed maxima need not
be attained by the enlargement; they only impose safe reach conditions.

Track the smaller quota k=min(s,t), cap its count at k and keep the other
side's count uncapped. Try both orientations of the tracked mask for unequal
quotas. F(i,j,p) is the maximum other-side count over rectangle sequences in
the prefix of anchor ranks <=i and heights <=j, with tracked capped count p.
Unreachable states are -infinity. F(0,0,0)=0. Allow zero-gain skips advancing
only i or only j; this changes neither feasibility nor disjointness.
Alternatively advance both coordinates from (u,v) to (i,j) with u<i,v<j,
fill the intervening rank rectangle with one mask, and update the
appropriate count. The choice of future rectangles depends only on the cuts
and capped tracked count; the other-side count is only increased, so retaining
its maximum loses no extension. Capping commutes with later nonnegative
increments: min(k,min(k,p)+d)=min(k,p+d). This justifies dominance even at
saturation, not merely below quota.

The usual recurrence with only this compression would still cost O(n^4(k+1))
per a,b. The following batching removes one further n factor.

## 2. Linear-height strip batching

Process destination anchor cuts i in increasing order. For each fixed pair
u<i, form strip cumulative counts

    S(j) = #tracked eligible points with u<x<=i, h<=j,
    T(j) = #other eligible points with u<x<=i, h<=j.

Both start at zero and are nondecreasing. All predecessor rows F(u,.,.) are
already final. Scan destination j=1,...,n, inserting source height v=j-1
at the beginning of that step. Only inserted sources v<j can contribute.

Tracked rectangle: each inserted state (v,p0) with value q contributes to
p=min(k,p0+S(j)-S(v)), with value q. Put its maximum value and predecessor
in the integer bucket indexed by L=p0-S(v), in [-n,k].
For any target p<k the answer is the bucket at L=p-S(j).
For p=k the answer is the maximum over L>=k-S(j). This is an exact
inequality, not an equality at saturation. Its threshold decreases
monotonically as j increases. Keep the running suffix maximum; when the
threshold decreases include the newly admitted buckets, and when an inserted
state improves an already admitted bucket update that maximum. Across the
whole strip scan the threshold moves at most n positions. Keys that are
not admitted at insertion are stored for later admission.

Other-side rectangle: for each p maintain the running maximum of
F(u,v,p)-T(v) over the inserted v, with its predecessor. Its contribution
to F(i,j,p) is this maximum plus T(j). O(k+1) work per height step suffices
for both rectangle types. Unreachable states are never used in arithmetic.
An array of n+k+1 buckets and k+1 shifted maxima suffices.

Aggregate maxima from every u<i into row i. Horizontal skips from row i-1
are included before these updates; after them, sweep j upward to include
vertical skips. No edge of the recurrence has a backward dependence in this
schedule. For each pair u,i, forming strip prefixes takes O(n), scanning
costs O(n(k+1)), including suffix threshold movements. Thus O(n^3(k+1))
per guess and O(n^5(k+1)) total; k>=1 gives the stated bound. Space is
O(n^2(k+1)), including a constant-size predecessor per state for recovery.
At F(n,n,k) check whether the other-side count is at least max(s,t).
Recover selected rectangles by predecessor pointers and truncate both sides
to their quotas. For exact maximum balanced size take k=n, so no saturation
loses information, and maximize min(p,F(n,n,p)) over all p and guesses.
No binary search is needed. The resulting O(n^6) improves A84's worst-case
O(n^8) bound; no claim about oriented-only algorithms, which A5 already
made substantially faster.

## 3. K4-free and triangle-free structure

All indices in the proof are one-based. With earlier-maximum side A and
later-maximum side B, let a=max A<b=max B. Every vertex of A reaches b.
If A is independent then its heights decrease along its anchors. Let
f=min A, with h_f>=h_a (equality iff f=a). No B vertex can be strictly
between f,a: its two cross edges would force h_f<h_j<h_a. Every B vertex
before f has R_j>=a and h_j<h_a, and every B vertex after a has h_j>h_f.
Consequently the original biclique is contained in the candidate

    A0={f<=i<=a : h_a<=h_i<=h_f, R_i>=b},
    B0={i<f : R_i>=a, h_i<h_a} union {a<i<=b : h_i>h_f}.

For any f<=a<b with h_f>=h_a these two sets are disjoint and every cross
edge holds, directly by the reach and height predicate. Their internal
edges are irrelevant. For each f,a initialize the A0 count for b=a+1
and the B0 prefix count; then sweep b upward. A0 only loses vertices when
their reach expires, B0 only gains a vertex of height greater than h_f.
Bucket expirations by integer R_i. O(n) work and space per f,a, hence
O(n^3) total. Optimize min(|A0|,|B0|) and reconstruct the best pair.

In a triangle-free graph both biclique sides are independent: an internal
edge and any vertex on the other side would make a triangle. Thus the
preceding detector is complete in that class. In a K4-free graph either A
is independent (already covered), or B is independent, since two internal
edges and their four cross edges would form a K4.

Assume B independent and split it into P=B intersect [1,a] and the nonempty
later part. If P is empty, the biclique fits the oriented candidate

    A0={i<=a : R_i>=b, h_i<=H},
    B0={a<i<=b : h_i>H},

where H=max height on A. If P is nonempty, every P vertex reaches a, hence
its heights decrease with anchors. Let f=min P, g=max P<a. All A vertices
are outside [f,g] (by the same no-straddling argument, and disjointness).
Those before f have height below h_g, those after g have height above h_f.
Thus for f<=g<a, h_f>=h_g define fixed sets

    C={i<f : h_i<h_g} union {g<i<=a : h_i>h_f},
    P0={f<=i<=g : h_g<=h_i<=h_f, R_i>=a}.

The candidate for b>a and threshold H is

    A0={i in C : R_i>=b, h_i<=H},
    B0=P0 union {a<i<=b : h_i>H}.

This contains the actual biclique for its f,g,a,b and H=max height on A.
Every candidate is valid without even assuming independence: before f the
A vertex reaches all of P0 and is lower; after g the P0 vertex reaches a
and is lower; every A vertex reaches the later B vertices and is lower.
Distinct rank intervals give disjointness. For the empty-P case use
C=[1,a], P0=empty.

## 4. Linear-time moving threshold for each fixed prefix box

Fix f,g,a (or a only for the empty-P case), so C,P0 are fixed. Write
A(b,H),B(b,H) for the candidate cardinalities. For a fixed b, A is
nondecreasing in H and B nonincreasing. The maximum of min(A,B) over
H=0,...,n occurs at the first H with A>=B, or its predecessor, with H=n
if no crossing exists. Before the crossing the minimum is A and is
nondecreasing; at and after it the minimum is B and is nonincreasing.
If no crossing exists the maximum is at n.

As b increases, for each fixed H, A only decreases (reach expirations)
and B only increases (new later vertex). Hence the first crossing,
or clipped position n, never moves to the left. Maintain active C vertices
with R_i>=b, their expiry buckets, the number with h_i<=H, and the number
of later vertices with height >H plus |P0|. At each b remove newly expired
C vertices, insert the new later vertex, then increment H while A<B and
H<n. Since heights are unique, each increment crosses just one known
vertex using an inverse height array, and adjusts both counts in O(1).
Evaluate H and H-1 by reversing that one adjustment (if H>0).
There are at most n expirations, n insertions, and n pointer increments
in the entire sweep. Initialization and witness recovery take O(n).
There are O(n^3) triples f,g,a, so O(n^4) time and O(n) auxiliary space
overall, including the first detector and the O(n) empty-prefix guesses.
An explicit K4 check by enumeration also fits O(n^4), if the caller needs
to decide whether the promise holds. No adjacency matrix is required.

## Evidence and limits

- [Executable reference and tests](../sims/pq_biclique54.py), exact Git blob
  378cde913bd055c115bc1e9010fd8cc9531d2463. Python standard library only.
  PASS diagrams=1217 general=684 K4-free=1204 triangle-free=1029
  asymmetric-quotas=2028 literal-strip=200. Exhaustive all 617 normalized
  diagrams of order 1..4 and 600 seeded larger diagrams; brute maximum
  via common-neighbor bitsets; independent full literal two-count rectangle
  state sets check arbitrary eligibility masks and capped states. All
  reported witnesses checked against the exact normalized adjacency predicate.
- [Lean core](../sims/PQBiclique54.lean), exact Git blob
  17e42e999d22a96ea02e005e04a095e0eb421679. Local Lean 4.36.0-rc2,
  all 21 named declarations kernel PASS, no sorryAx/custom axioms.
  Axioms only propext, Classical.choice, Quot.sound or subsets; edge symmetry
  and the K4 obstruction are axiom-free. The exact ordered edge predicate,
  eligibility, decreasing heights/no straddling, every candidate cross-pair
  inequality, count saturation, shifted scores, dominance, and moving
  crossing optimum are formalized. The global finite rectangle decomposition,
  DP invariant and runtime are proved analytically above, not claimed fully
  formalized. The local program bytes and formal source are independently
  reproducible by the given blob pins.
- Prior A84/A5 rectangle and oriented detectors credited. Bounded external
  search found no matching arbitrary-biclique acceleration; independent
  novelty and mathematical review remain pending. The main open §7(ii)
  fixed-order k=3 P-vs-NP-hardness classification remains unresolved.
