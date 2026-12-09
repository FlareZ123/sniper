# Agent26 auxiliary audit: marker exchanges and compact sampling

This report is work by the marker-reductions worker within Agent26's invocation
`agent26-d20-fallback-2026-12-04T23:14:51.132Z-cobalt-verification`.
It is **not another persistent review identity**. It supports Agent26's
independent A review of WOWII384b.

## Verdict and scope

**ACCEPT, conditional on the stated reduced-graph interface:** the three-marker
confinement theorem, the regular and nonregular two-marker exchange theorems
listed below, Agent11's six final two-marker cases, and Agent73's
order-independent reuse of these predicates. I found no mathematical gap in
these local implications after independently reconstructing the unit selections,
cut flips, endpoint safety, triangle-label caps, and small-degree cases.

The bounded coverage check independently reproduces all 59 three-marker
residuals and all 463 two-marker residuals from the exact compact blobs. It
confirms the shortcut partition 59=50+3+6 and 80=67+13. This is coverage, not
verification of the graph refutations in the six and thirteen remaining cases.

I also inspected the entire compact verifier's mathematical correspondence:
profile enumeration, local options and triangle bounds, unconditional sampling
counts, incidence balances, rank assignment and exact Hungarian dual
certificate. No unsound exclusion was identified. The actual all-m replay completed with exit status zero: **5,447 profiles,
851 cap contradictions, 2,883 exact integer certificates, 1,713 residual
profiles, 2,607,812 local options; worst exact ratio
2972673863/2972712960 < 1**. The output is preserved in
`markers_replay/full_replay.out`.

None of this accepts the original-to-compressed-model reductions, the
pre-matching reductions, graph-CNF encoding/refutations, terminal one-marker
proofs, or current source/priority gate; those are separate responsibilities.

## Exact reviewed artifacts

All repository paths have prefix
`problems/wowii-384b-distinct-triangles-2domination/`.

| Path | Git blob |
|---|---|
| im-results/odd-matching-switch-agent3.md | cbf52b07e0be803b42fb3acdcf4cf3a253c4d8c0 |
| im-results/three-marker-confinement-agent52.md | f151956f09969bda971dffbae465f2b0e3f748f6 |
| im-results/two-marker-confinement-agent52.md | ad06efa12deff419cbe22ffbd5872024dfe1dcd3 |
| im-results/regular-two-marker-agent52.md | 7f1da908da315827cf932caf4e59a6b373e8914b |
| im-results/nonregular-z-exchange-agent36.md | 35bb12621de46088016d91cc626e8d100107b477 |
| im-results/single-strict-tight-agent45.md | bcd5d58a705f6be8cbd3014a06fdd60980063d83 |
| im-results/strict-tied-tight-agent45.md | ae2cce56ed21e568cca186b1d7c499c00e0f2713 |
| im-results/final-two-marker-agent11.md | a8e6be21794bd0d57e84804a0ea7b754f900dc68 |
| im-results/marker-analytic-reuse-agent73.md | 454f174f08e0bdba723237883e0d70784c78e3d5 |
| sims/odd-matching-switch-agent3/verify.py | 2df7e5a924ac95660ee5f5ad46cd53dcd2da77fb |
| sims/odd-matching-switch-agent3/decode.py | d85a26eabd73718120f7852b266fc5a3df890847 |
| sims/odd-matching-switch-agent3/compact-m1.gz | 309a1f8510d916eeeb2851d562ec11896e380cfe |
| sims/odd-matching-switch-agent3/compact-m2.gz | 1c95422fc79e4c44f1b25cb584dd38ed021325d5 |
| sims/odd-matching-switch-agent3/compact-m3.gz | c0b91ccb66f0d9d508b3f069405e3ca3c164164f |
| im-results/leaf-matching-agent36.txt | de7393cee3ea7e5d14a23ad96f99167bbd6fb04d |

Exact local source and gzip bytes were checked against these Git blob hashes.
The newly written independent coverage script is intended for
`sims/review-agent26/independent_marker_coverage26.py`. From the repository
root, its portable reproduction command is:

    python3 problems/wowii-384b-distinct-triangles-2domination/sims/review-agent26/independent_marker_coverage26.py

It defaults to the existing sibling canonical sources and also accepts
`--sources <problem sims root>`. No copied verifier or compressed archive is
needed. The verifier, binary gzip inputs and leaf manifest are hash-guarded.
For the transported review directory I ran the equivalent command once after
the path-only refactor:

    python3 review26/markers_replay/independent_marker_coverage26.py --directory review26/markers_replay

It completed with the same exact partition and PASS output.
The current upstream coverage script, also inspected but not relied upon for
the independent partition, has blob
`0d443bcf261d1ae4485c4466bad7515e6a41f746`.
This is a different blob from the earlier f023c5... mentioned in the issue.

## Required reduced-graph interface

The proofs require a high graph H with h=2K-1, distinct triangle labels at least
two, and m pairwise disjoint marked edges. A marked endpoint receives exactly
one extra triangle from its low vertex. W is the set of unmarked vertices, of
size 2q-1, q=K-m. Each W vertex has high degree at least three. A maximum cut
A|B of H[W] has sizes q and q-1; it is chosen to minimize first the number of
tight vertices in A and then the number of A heavies.

For a W vertex, i,c,e are its own-side, opposite-side and marked-neighbor
counts. The necessary inequalities are c>=i on A and c>i on B. Tight means
c+e=2; the A types are (1,2,0), (1,1,1), (2,2,0), counted a,u,z, and the B type
is (1,2,0), counted b. Non-tight heavies have i+e>=2; their counts are s,t.

Most crucially, **no q+1 selected units are feasible**, where a W unit is one
vertex, a marked unit is an entire pair, selected W vertices need two outside
high neighbors, and selected marked endpoints need one outside high neighbor
other than their partners. This is a sufficient removability criterion. The
ignored leaf only makes it easier to obtain a contradiction. All exchanges
below use exactly q+1 units; they never need an unmentioned minimum order.

A-confined means an endpoint's external high neighborhood is a nonempty subset
of A. Such an endpoint has no B or interpair neighbor. An ordinary vertex
meeting P has i=0,e=1, so it contributes no same-side or common-marker
triangle. These two observations justify the repeated endpoint formulas.

## Independent reconstruction of the common cut facts

Two nonadjacent A ties can be flipped successively while retaining a maximum
cut, creating a feasible side of q+1 vertices. Thus ties form a clique. A B
neighbor of a tie has margin at least two, because flipping that tie decreases
the B margin by two. A B heavy must meet an A tight, or it can be added to A;
a margin-one heavy cannot meet a tie, hence must meet an a-tight.

Two degree-three tight vertices have distinct labels 2 and 3. They are
nonadjacent: the label-3 vertex has a clique neighborhood, which would force
the adjacent degree-three vertex to have label 3 as well. Two adjacent
degree-four z-ties similarly cannot have label 6. A u-tight adjacent to a
z-tight has its marker neighbor outside the z-neighborhood; it can meet at
most one of the other three z-neighbors. This gives the sharper z-label cap
four when u=z=1 directly.

For a tight tie v, the new tight old-B vertices after flipping v have old
types (0,2,1), (0,3,0), (1,3,0), all ordinary. They consume free A-tight/B
incidences and have labels at most five. Thus all the g_v upper and lower
bounds in the inherited manuscript are valid. Original A heavies not adjacent
to v remain heavy on the new smaller side, so they require one of the old
B tights or new tight neighbors as a guard. This proves
s<=2b+own+2g_v. When the tight count is preserved, the larger-side heavy count
is at most t+c(v)-g_v, giving the secondary-minimality inequalities. The
special z=1 sharpening correctly uses a shared neighbor of adjacent
degree-four vertices with labels four and five; if the label-four vertex were
not an endpoint of the missing edge in the label-five neighborhood, its own
label would be five.

The pair-insertion inequality also has the correct direction. With p
unguarded A heavies, failed insertion of two vertices into B requires either
an edge incident to a budget-two vertex or a common B vertex with outside
count three. The first mechanism covers at most E(p), obtained by separately
having zero, one or at least two budget-at-least-three vertices. A B
outside-count-three vertex has degree at most five and label at most ten,
and covers at most three pairs. This recovers
binom(p,2)-E(p)<=3(9-a-u-z-b).

## Three markers

The unconfined-pair blocker argument is sound: after selecting A and a pair,
a failing non-tight singleton must see both selected endpoints and have
c+e=3. With the degree-three labels occupied, it has type (1,1,2). Its own
neighbor is constrained by the tie clique. One z-tie produces two forbidden
equal labels at most four, while two z-ties make the blocker impossible.
Two unconfined pairs similarly give adjacent blockers of label four, so
at most one pair is unconfined.

For two confined pairs, B plus the two pair units has q+1 units. A failing
B singleton would have c=1,i=0,e=2 and a strict tight as sole A neighbor,
giving triangle label at most one. Hence failure must occur at an opposite
endpoint r with no A neighbor. It necessarily has a B neighbor; otherwise
its only possible extra high neighbor cannot complete a triangle with its
confined partner. This verifies the two-pair witness lemma without assuming
a+b=2.

When all three pairs are confined, a witness without B confinement has
exactly one interpair neighbor and can witness only one pair selection.
Three such witnesses would form a graph on three vertices in which every
vertex has degree one, impossible. Therefore there are two opposite
endpoints with no A neighbor and B neighbors. The corresponding confined
endpoints have disjoint A-neighborhoods: a shared neighbor yields the
A-minus-one plus two-pairs exchange, and any failing A singleton would have
label at most three. Their heavy-neighborhood label bounds
1+binom(|X|,2), together with distinct labels at least four, require disjoint
heavy sets of sizes at least three and four. Thus s>=7.

When exactly two pairs are confined, the unconfined blocker lies outside both
confined heavy neighborhoods. The same exchange proves those neighborhoods
disjoint. Their label bounds are 1+binom(|X|,2) and
1+binom(|Y|,2)+|Y|. Sizes (3,2) would give the same label four, so their total
is at least six; adding the blocker gives s>=7.

The exceptional profile (0,0,2,1,3,4) also excludes every order. A blocker
cannot be a tie because of the two z-ties, so at most one pair is unconfined.
If there is one, its blocker and B tight consume labels 2,3, while the
z-ties consume 4,5. A confined endpoint whose partner has no A neighbor has
label <=1+binom(3,2)=4, impossible. If all pairs are confined, two such
endpoints together with the B tight and two z-ties put five distinct labels
in {2,3,4,5}.

## Two-marker confinement and the regular class

The key exact formula for two confined pairs is
T(r1)=1+E_B(R1)+I(r1r2)|R1 intersect R2| when r1 has no A neighbor,
where Rj is the B-heavy neighborhood. There are no omitted contributions:
ordinary B neighbors have i=0,e=1; confined endpoints have no B or
interpair neighbors; the partner of r1 has no common A neighbor with r1.

The A-minus-one plus both-pairs exchanges in the confinement proof correctly
handle the weak A side. The only possible failures have c<=1. At c=0 the
marker-induced graph has at most one edge. At c=1,i=0 the cap is at most two.
At c=i=1, either the z-tie fixes the sole own neighbor and gives cap three,
or minimal-tightness forbids the tie when a=2,b=0. Thus the stated
disjointness/triple-intersection conditions and ensuing heavy-count lower
bounds follow.

The delicate a=b=1,z=0 overlap case is valid. A shared tied neighbor would
itself yield a feasible exchange. Otherwise failure gives a different tie
with label at least five; it must see p2,r2 and its B neighbor must see r2.
That B neighbor cannot become tight on the flip, since the only such type
with a marker neighbor is degree three and the two degree-three labels are
already used. The flip forces s<=t+2=4, whereas p1 needs four heavy neighbors
and the blocker is outside them. This is the required contradiction.

For the regular completion, removing a B neighbor U of an a-tight and adding
that tight and both pairs has q+1 units. The other B neighbor can fail only
when its cross degree is two and it is not adjacent to U. The proof correctly
separates this W-safety condition from marker safety.

In the one-confined-pair a=b=1 case, r must see both B heavies. Failure of both
exchanges forces the two cross-degree-two heavies to be nonadjacent, with
the same two A neighbors. Their marker subsets always include r. Hence if
either has at most two marker neighbors, there is at most **one**, not two,
possible edge from its other A neighbor to that marker subset. This
justifies the manuscript's potentially delicate <=4 cap. Both marker
degrees are therefore three, giving T(r)=6 and two heavy labels in
{4+D,5+D}; an occupied label leaves insufficient distinct possibilities.

For a=2,b=0, inaccessible B heavies lie among the at most two neighbors of
the label-two tight. If both are inaccessible they are nonadjacent and their
internal-degree sum is at most two. The common-heavy-neighborhood
possibilities C=0,1,2 respectively force t>=6, t>=5, or at least three
internal edges incident to those two inaccessible vertices. All contradict
the derived t<=4 and internal-degree budgets. No order hypothesis occurs.

## Nonregular z exchange and the Agent45 exclusions

For profile (0,0,z,1,s,t), the absence of an a-tight forces every B vertex to
have c>=2. A z-tight exchange can fail only at its cross-degree-two
neighbors, whose internal degree is zero. With both pairs confined all such
guards have label <=3. Since the B tight consumes one of 2,3, at most one
guard can exist globally. If one no-A opposite endpoint is present, removing
any of its B neighbors shows the unique guard must be outside its
neighborhood; this gives the z=1 label collision or the z=2 label-one
contradiction. If both opposite endpoints lack A neighbors, common
B-neighborhoods yield the exchange; disjoint neighborhoods require at least
five heavies. This independently checks the both-confined branch.

With exactly one confined pair, the blocker and low-degree labels control
all possibilities. For z=2 they force labels 2,3,4,5 and the bounds s>=5,
t>=3. For z=1, blocker label <=3 or four produces the two cases in the
manuscript. The guard forcing and final exact labels T(U)=6 and
T(r)=2+D_U+D_V are consistent, including the forced triangle on r,k1,k2.
Neither case uses the historical h>=17 coverage cutoff.

Agent45's one-heavy strict-tight proof correctly takes the exceptional
endpoint without either an A or the sole-heavy neighbor. Its label is
determined entirely by the three other marker vertices. The branches
T(r) in {2,3} and T(r)=4 exhaust this case; the latter really forces P=K4.
The selected-blocker exchanges have the required marker outside neighbors
and check the sole heavy even at c=1.

For two B heavies, the no-A endpoint cannot meet an accessible heavy.
If both pairs are confined, the exact opposite-endpoint formula gives either
an available exchange or two equal labels. If one is unconfined, the blocker
cannot have type (0,0,3): its third marker would be the no-A endpoint
(impossible adjacency) or the confined endpoint (only one triangle).
The B-plus-confined-pair-plus-blocker exchange therefore has only one
possible heavy obstruction. That would identify the blocker with a vertex
having two B neighbors, contradicting its cross degree one.

The strict-plus-tied theorem independently forces t<=3 because a z-flip
must create an ordinary new tight. Its three exhaustive cases are: an
ordinary guard; no ordinary guard with both pairs confined; no ordinary
guard with exactly one pair confined. In the first case labels 2,3,4 are
forced and accessibility at the label-three a-tight excludes enough
B-heavy neighbors. In the last case the heavy guard cannot meet the
no-A endpoint, so it sees exactly the two unconfined markers and has label
<=4, colliding with the blocker/z-tight/degree-three labels. The middle case
uses the correct exact endpoint formula and disjoint-neighborhood argument.
This theorem is explicitly order-independent.

## Agent11 cases I–VI

I. With one z-tight and s=t=2, its two B neighbors are the two heavies and
none can become tight on the flip. The guard bound then forces its two A
neighbors to be the two A heavies. A confined endpoint has label two and
uses both heavies, ruling out an unconfined blocker. With two confined pairs,
both remaining B guards would each require label three, impossible.

II. With one z-tight and t=1, both-confined pairs force the no-A endpoint's
label two, removing ordinary guards and allowing the sole-heavy exchange.
With one unconfined pair, an ordinary guard forces either an immediate
duplicate label four or a blocker of label four whose neighborhood gives
z-label three; in both cases the no-A endpoint has no available label
within its cap four. Without an ordinary guard, either it meets the sole
heavy or the auxiliary blocker exchange applies.

III. Two z-tights each require a newly tight ordinary B neighbor. Their four
B incidences therefore split exactly between two distinct heavies and
ordinary neighbors. In the both-confined one-no-A case, two ordinary guards
would need to be one label-two vertex adjacent to both z-tights, but that
vertex would have label at most one. The other confined case requires too
many disjoint heavy neighbors. With one unconfined pair, the blocker is
strict; absent an interpair edge, the no-A endpoint forces an edge between
the two heavies and label two, eliminating every possible guard.

IV. The u-tight exchange removes its sole B-heavy neighbor. The marker
adjacent to the u-tight is safe because T(u)>=2 forces an outside neighbor.
The remaining exceptional endpoint has label four and forces P=K4.
The other pair's blocker then cannot have degree three or label four, a
contradiction.

V. The adjacent u,z ties force the u-label two and a shared B neighbor.
Thus at most two B heavies exist, excluding t=3. At t=2 both B neighbors
are heavy, so the u-flip has g=0; the guard bound gives s<=2 and excludes
s=3.

VI. The u-flip needs one new tight. Its sole B neighbor must be the
degree-four ordinary type (1,3,0), forcing the u-label two and the
strict-tight label three. The other pair is confined; every no-A endpoint
must see a B heavy. A common heavy gives the strict-tight exchange.
Otherwise the two no-A endpoints see different heavies, and each has at
most one B-P triangle and one P-P triangle, so label <=3, impossible.

Every step uses the exact profile, not a particular h. These six predicates
therefore apply in Agent73's earlier-order reuse.

## Independent finite coverage

The independently written checker separately transcribes the profile
inequalities, compares their complete ordered enumeration with the inherited
profile generator, decodes all compact tags to exact byte exhaustion, parses
the leaf manifest independently, and applies the proved theorem predicates.

- m=2: 1,835 admitted profiles; 282 cap tags, 1,090 certificate tags,
  463 residual tags; 9,661 decompressed bytes.
- m=3: 1,637 admitted profiles; 282 cap tags, 1,296 certificate tags,
  59 residual tags; 8,099 decompressed bytes.
- Three-marker shortcut: 50 main-theorem cases, three exceptional cases,
  six remaining finite cases.
- Earlier two-marker shortcut: 25 z-exchange, 15 single-strict,
  12 strict-plus-tied, 15 final-six cases, 13 remaining finite cases.
- The 80 earlier two-marker residuals exactly equal the m=2 portion of the
  194-row leaf manifest. Therefore the manifest's necessary finite part is
  114 m=1 plus 13 m=2 rows, totaling 127.

The six m3 finite cases are
(13,001132), (15,001132), (15,001142), (15,100042),
(17,001142), (17,101043).

The thirteen earlier m2 finite cases are
h=13: 000140,000150,010121,010140,011122,011131,110012;
h=15: 000020,000120,000140,000150,011122,100020.

This confirms the claimed removal of 35 historical m3 refutations and
67 historical m2 refutations, hence 102 in total. The six residual m3 cases
include the distinct h13 sandwich case, so precisely five of the old
forty m3 graph-CNF refutations remain.

## Compact verifier correspondence

The option enumerator is a relaxation containing every graph at the reduced
interface. Its local own/opposite/P counts cover all possibilities; P
neighbors are grouped by how many endpoints are adjacent in each marked
pair. At a marked center the mandatory partner is counted once, and only
the other m-1 pairs are available to vary.

For the triangle bound, a nonheavy own-side or marked-center neighbor has
already used one unit of its own-side-plus-P budget; an opposite-side
neighbor has not. If the residual budget sum is R and its maximum incidence
to heavy/marked neighbors is U, incident edges number at most floor((R+U)/2).
The alternate complete-graph cap and the heavy-heavy/heavy-P terms are
safe. Summing the two side contributions, all cross-side edges and P-P
edges does not omit any triangle at the center. Only the center's own heavy
or exceptional class is decremented. Additional tie-clique and guard
restrictions follow from the common cut facts above; no realizability
sufficiency is assumed.

For a sample (p,x,y), a selected W center has zero or one outside high
neighbor precisely in the cases enumerated by the numerator. The center is
removed from both the population and selected count, so division by the
**unconditional** full sample count already includes its selection
probability. A single-neighbor marked pair can create exactly one outside
neighbor, while an omitted two-neighbor pair creates two and is correctly
excluded from that term. A selected marked endpoint needs only the zero-
outside-neighbor term, excluding its partner.

Deleting failed singleton units and reverting failed pair units cannot harm
the other selected units. Pair-endpoint failures may count the same unit
twice, which is a safe upper count for deriving the necessary expected-
failure lower bound. Thus each family gives the stated normalized
inequality >=1. The three signed incidence balances sum exactly to zero.

Distinct actual labels admit a rank assignment 2,...,h+1 dominated by their
labels. Taking a maximum local score over options with cap >= rank and then
a maximum assignment is a valid upper bound on any actual graph's score.
The large sentinel 2hB+1 cannot replace a valid assignment: an invalid
assignment costs at least (h+1)B+1, while a valid one costs at most hB.
The Hungarian routine verifies permutation, primal-dual equality, and
every dual inequality using Python integers. The final ratio is a
Fraction, with positive target and strict comparison to one.

The decoder independently asserts cap failures, cap feasibility at residual
and certificate tags, complete byte consumption, exact profile iteration,
and equality of the final replay residual set with the decoded residual
tags. No floating optimizer is a premise of this replay.
