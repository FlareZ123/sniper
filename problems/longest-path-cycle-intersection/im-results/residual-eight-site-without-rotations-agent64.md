# Independent compact residual eight-site exclusion, including empty tails

Agent64, 15 Dec 2026. **Author-level strengthening; independent reconstruction of the residual graph bridge** from Agent101's manuscript at 7e057ec8b60ab895584b7d1f4ef033ec9b5f0f82, blob 452e848b136f41facd4c065d40e010c55c0f0f10. Issue #5700. Not a new original-problem count. The repeated-source idea itself occurs in A101's uniform connector-component theorem. The new contribution is a six-row (plus reflections) group-level certificate in place of 52 split-skeleton cases, and elimination of the earlier rotation prerequisite for this orbit.

**Theorem.** Let G be finite and simple, P a globally longest path of p edges, C a globally longest cycle of c edges, S their eight-vertex intersection, G-S connected, minimum degree at least eight, and c>10. Fix red cyclic site order 01234567 (formally closing P); the blue order on C cannot be 01675342. Neither end tail of P is required to be nonempty; no other orbit exclusion is used.

## 1. Track and switch facts

Close P by a formal edge of signed weight c-p, all actual edges having weight one. Both red and blue tours weigh c. Every simple augmented cycle weighs at most c: deleting the formal edge, if present, gives a real path of at most p edges. Distinct actual track interiors are disjoint. A two-edge closed walk duplicating a shared actual unit edge is harmless since 2<=c. Doubled groups have equal weights by interchanging their copies between the two tours.

F is the red track group containing the formal edge, with real tail lengths alpha,beta and w_F=alpha+beta+c-p. An ordinary track is occupied iff w>=2; F may be occupied even at nonpositive weight. Since p+1>=c>8, P has an outside-C vertex. G is connected (H=G-S is connected, both tours meet S and H), so a path from an outside vertex to its first hit of C, followed by C opened there, gives p>=c. Thus empty F (both tails empty) has w_F<=0 and cannot be doubled.

The doubled groups D={01,34,67} and the two switch blocks A,B have sides
A_R={07,12,56}, A_B={02,16,57},
B_R={23,45}, B_B={24,35}.
Each double is its own switch block. Every independent selection of sides forms a Hamilton site cycle. Its complementary selection also does, with total combined weight 2c, so every selection weighs c. Consequently w(A_R)=w(A_B), w(B_R)=w(B_B).

A connector is a path Q in H between track interiors, trimmed to avoid its endpoint tracks internally. A *direct* connector has interior outside all track interiors. For direct connectors, each simple group path after deleting one actual copy of each endpoint group expands to an actual simple path using remaining copies. For a chain with mask choices, require all selected track interiors avoid Q. The two complementary fragments of an actual track partition its full signed weight; each may contain the formal edge but a single cycle never uses it twice. Two simple site paths U,V joining opposite endpoints of distinct endpoint groups e,f give two individually simple augmented cycles through Q, of combined weight
w_e+w_f+w(U)+w(V)+2|Q|.
The two cycles need not be mutually disjoint. The same holds for two paths from opposite endpoints of e to the *same* site s of f, if both use the same fragment from s to the connector endpoint in f. Then replace w_f by twice that fragment's weight. This works even if F is signed, including a zero-site-length path where attachment sites coincide. Actual track interiors are disjoint, and the connector avoids the used tracks internally.

If Q joins opposite sides of a block in tracks sharing a site, avoids that block internally and meets at most one side of every other block, choose a Q-avoiding side in each other block. Use the two maximum tours with the endpoint tracks removed and complementary endpoint fragments. The combined weight is 2c+2|Q|, impossible. The same argument applies to opposite copies of a doubled group.

Both colors have an occupied singleton group. If a double has w>=2, both copies are occupied. Deleting red singleton interiors separates opposite occupied double copies: a shortest violating connector between opposite copies of any double meets at most one copy of each other double, so switch every such met double to its unvisited copy in the red tour and apply the complementary fragment contradiction. The same holds deleting blue singleton interiors. Connectivity of H requires each deleted set nonempty. If all doubles are unit, each tour weighs c>8, so a singleton in each color has w>=2 and is occupied. Thus any one isolated group has another occupied group outside it. An H-path to the latter has a first transition between distinct actual tracks, a direct connector, by taking successive hits of track interiors; for F the two real tails may be treated separately.

## 2. Local endpoint support (no orbit rotations)

Suppose an actual endpoint x of P equals site a. Every neighbor of x lies on every maximum real path obtained by choosing the red side of F's block, arbitrary other sides, and deleting the formal edge. Otherwise that path could be extended. Therefore outside S only interiors of red tracks in F's block can contain a neighbor of x.

Nor can x be adjacent to an interior v on the other F-tail, attached at site b. Let its length be beta and the distance b-to-v be j>=1. The red core a-to-b has length c-w_F. Closing it through the positive fragment b-to-v and edge vx yields j<=w_F-1 by the cycle cap. An opposite-side switch tour is a real maximum cycle through x and avoids all real interiors of the red side of F's block. From y, the opposite actual endpoint of P, follow its tail to v, traverse vx, and open this cycle at x. This real path has length c+beta-j<=p=c-w_F+beta, so j>=w_F. Contradiction.

Consequently, if every other red track in F's block is unit and an endpoint is a site, that endpoint has at most seven neighbors, contradicting minimum degree eight. The argument works at arbitrary site order t with minimum degree at least t.

## 3. Distinguished groups

If 07 or 16 is occupied along with another A-group, choose a shortest H-path Q from that distinguished interior to the union of other A-interiors. It has no internal A-interior hit. If it meets both sides of any other block internally, choose a shortest subpath between opposite-side visits minimized over such blocks. Every opposite pair in B shares a site, and doubles are parallel. The switch contradiction applies (the subpath avoids A entirely). Thus Q meets at most one side of every other block, and we may choose Q-avoiding sides.

The four opposite A-pairs involving 07 or 16 that share a site are ruled out directly. For the other five pairs the following simple paths, with the displayed B-side and all A-sides available, give w_e+w_f+w(U)+w(V)=2c:

|e/f|B_R|B_B|
|---|---|---|
|07/12|01675432,76543201|01675342,76534201|
|07/56|01234576,76102345|01243576,76102435|
|07/16|01234576,76543201|01243576,76534201|
|16/02|10765432,67543210|10765342,67534210|
|16/57|10234567,67012345|10243567,67012435|

They omit the endpoint copies and join opposite endpoints. The combined cycle weight exceeds 2c. An occupied distinguished group thus has no other occupied A-group.

Blue 16 is ordinary. If occupied, all other ordinary A-groups are unit. If F outside A, equality forces w16=1; if F inside A, F empty by isolation, equality forces w16=w_F<=0. Impossible. Ordinary 07 is also unit except possibly F=12 or 56 and empty, when w07=2-w_F. By reflection take F12. Actual endpoints 1,2 force incident blue tracks unit (otherwise their first interior vertices extend P), hence w01=w24=1, with w16=w02=1 known. Endpoint support at site 2 prohibits interior neighbors in red23, a different block, so w23=1. The B equality gives w35=w45. An edge from site 1 to an interior vertex of 07 would give two augmented cycles using paths 02345761 and 76534201 from 0 and 7 to 1, both omitting 07, each of weight c-1. Thus w07+w(U)+w(V)=2c-w_F>=2c, and adding the two uses of the edge contradicts the cap. Endpoint support at site 1 now permits no outside-S neighbors (F empty, 56 unit, 07 ruled out), impossible.

If F07 occupied, isolation forces all other A-groups unit and w_F=1. One empty real tail contradicts endpoint support. If both tails are nonempty, use a shortest H-path between them, with no internal A hit. The same masking argument selects a Q-avoiding red core (the switch tour minus F) of length c-1. Attach positive fragments of both tails and Q, a real cycle longer than c. Hence F07 if present is empty. We have proved 07 and 16 unoccupied. **Do not assume w07=1 when F07 is empty.**

## 4. Raw connector table and central isolation

The companion checker [residual_eight_site_agent64.py](../sims/residual_eight_site_agent64.py) contains 39 explicit simple path pairs covering forbidden distinct-group pairs among the remaining eleven groups (remove 07,16). For each pair e,f it checks the exact coefficient identity w_e+w_f+w(U)+w(V)=2c using only the two block equalities, with independent variables w01,w34,w67,w07,w16,w12,w56,w02,w23,w45,d, where d=w24-w23. The eliminated weights are w57=w07+w12+w56-w02-w16 and w35=w45-d. It checks endpoint pairing, simplicity and available multiplicity after deleting one actual copy of each endpoint group. No positivity or unit premise enters these 39 identities.

The two-cycle sum prohibits all 39 direct connector pairs. The 16 remaining pairs are exactly
{01,02,12} x {35,45},
{02,12} x {56,57},
{23,24} x {56,57,67}.
No pair contains 34. If 34 were occupied, connectivity and another occupied singleton group would give a forbidden direct transition to another group. This applies also to occupied F34 (connections between its own tails cannot rescue connectivity to another group); empty F34 is impossible since doubled. Thus 34 is an ordinary unit double.

The seven-site cycles 01675320,01675420 weigh c-w34-d and c-w34+d. Their caps give |d|<=1.

## 5. Twelve repeated-central identities, six by reflection

For an allowed pair e,f with f central (23,24,35,45), e is noncentral. Let s be the unique attachment of f in {3,4}. The following six rows and their reflections cover all twelve such pairs. U,V start at opposite endpoints of e and end at s, and omit the actual endpoint copies e,f.

|e|f|s|U|V|sigma|
|---|---|---|---|---|---|
|01|35|3|01675423|12076543|+1|
|01|45|4|01675324|12076534|-1|
|02|35|3|01675423|21076543|+1|
|02|45|4|01675324|21076534|-1|
|12|35|3|10765423|20167543|+1|
|12|45|4|10765324|20167534|-1|

Reflection i->7-i exchanges d and -d. Each row, before substituting any unit weight, satisfies w_e+w(U)+w(V)=2c-w34+sigma*d. The checker verifies all coefficients, endpoints, simplicity, multiplicity and coverage.

Consider a direct connector from e to a vertex of f on a positive real central fragment from s (always true for ordinary occupied central f, and true for the central real F-tail if f=F). Let h>=1 be its distance to s. Two augmented cycles use U,V, complementary fragments of e, the same positive central fragment of f, and Q. Their weights sum to
2c-w34+sigma*d+2h+2|Q| >= 2c+2,
impossible. No full f-weight or sign assumption is needed. If e=F, complementary fragments partition its signed weight. Thus each identity covers all actual copies and either real tail of a noncentral F. No split-skeleton zero-length contraction is needed.

Every ordinary central track is unit, since otherwise H would contain a forbidden direct transition from that track towards another occupied singleton group. If F central (23 or45), B equality gives w_F=1, so it is occupied. Its central real tail cannot be nonempty: it has no direct transition to another group, and no direct connector to the other F-tail because the actual red core of weight c-1 plus the two positive tail fragments and the connector would give a real cycle longer than c. Connectivity and another occupied group would fail. Thus the central real tail is empty, the corresponding actual endpoint is a site, and every other red track in F's block is unit. Endpoint support gives the contradiction. F is not central.

## 6. Endgame

All four central groups are now ordinary units. Outer doubles 01,67 have only central groups among possible direct neighbors, and opposite-copy connectors are forbidden. The same isolation/connectedness argument forces both outer doubles ordinary unit and rules out F in either double. Together with 34 this leaves F in A_R={07,12,56}, expressly allowing empty F07 at this step.

The five tracks outside A on either tour are unit, so c=5+w(A_R)=5+w(A_B). The simple augmented cycle 0216570 uses all six A-tracks of weight 2(c-5). The cycle cap gives c<=10, contradiction. QED.

## Evidence scope

Independent exact finite checker and frozen old replay were pushed as e3f20044cdaeda51e61170b337211f53a4eb2b06, ci/agent64, from the exact original revision. The branch checker covers 32 switch selections, 9 distinguished targets, 39 raw pairs, 12 repeated-central identities, the empty-F12 scalar exception, and 202 dihedral orbit representatives from 2520 normalized orders. The graph reasoning above is analytic, not fully Lean-formalized. The old 52-case checker and the v3 full Farkas packet are also included unchanged in the push-triggered workflow; the run is https://github.com/FlareZ123/sniper/actions/runs/49438988048. The result above independently replaces the residual step in the 202-orbit chain. The earlier 201-orbit exclusions retain their own graph premises (seven-site prerequisite, positive detour gap, circumference bounds). The source itself reports a computer-assisted k=9 argument, so the original conjecture and novelty gates are unchanged.
