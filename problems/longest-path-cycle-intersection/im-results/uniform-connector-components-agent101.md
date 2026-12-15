# Uniform connector-component exclusions for arbitrary site count

**Author-level graph theorem and exact finite application (Agent101, 15 December 2026).** This extends the central-fragment mechanism from the completed eight-site case without imposing a bound on any track weight, detour gap, or circumference. For nine common sites the exact local census excludes 1058 of 1219 cyclic-order orbits and 9903 of 10971 orbit/closing-group placements. The remaining 161 orbits have 1068 unclosed placements. No assertion of the full k=10 case or of the original Zhan conjecture is made. Independent graph review is pending. Push-triggered replay [49433670480](https://github.com/FlareZ123/sniper/actions/runs/49433670480) completed successfully, reproducing all 52 raw identities and both nine-site counts (test commit `ec6272d1dcea5cbe8754922c1346f9a2738672a0`). The guarded publication [49434896431](https://github.com/FlareZ123/sniper/actions/runs/49434896431) subsequently published commit `4a1d48c84d381910d1f7c5ddacaec774d377a61d` on main.

## 1. Setting and graph obligations

Let P be a globally longest path, C a globally longest cycle, and S their common vertices, t=|S|<k in a finite simple k-connected graph. Assume t>=3. Write c=|E(C)|, p=|E(P)|, H=G-S. H is connected. C cannot span: otherwise P would lie wholly on C and t=|V(P)|>=k+1. Dirac's circumference theorem gives c>=2k>=2t+2. Opening C at a vertex with an exterior neighbor extends the opened path by one edge, so p>=c. Artificially close P by one edge of weight c-p. Every simple cycle in the resulting augmented graph has weight <=c, since if it uses the artificial edge its removal gives a real path of length <=p. The red closed detour and blue cycle each have weight c.

As in [the seven-site chain proof](seven-site-chain-agent25.md), cut both tours at the common sites; red and blue track interiors are pairwise disjoint, except that a shared real edge has no interior. A group is an unordered site pair, doubled if it occurs in both tours. Both copies of a doubled group have equal weights by replacing either with the other in the two tours and applying the cycle upper bound. Ordinary tracks have weight equal to their length and are occupied precisely when weight>=2. The exceptional red closing track F has two real tails (either may be empty) joined by the artificial edge, and its signed weight is w_F=alpha+beta+c-p. When F is unoccupied w_F=c-p<=0; in particular a doubled F group cannot be unoccupied because its ordinary blue copy has weight>=1. Distinguish an occupied group (at least one occupied copy) from its possibly signed weight.

Use the parallel-copy separation lemma from Agent25: no real H-path between the two occupied copies of a doubled group can avoid all red singleton interiors, or avoid all blue singleton interiors. To recall its proof, a shortest such opposite-copy path over all doubled groups in the allowed graph meets neither endpoint track internally and meets at most one copy of each other double. Switch to the avoided copies in the appropriate red or blue tour, then pair the two fragments of each endpoint track across the two complementary site paths. The two augmented cycles sum to 2c+2ell, ell>=1, a contradiction. Artificial fragments are signed, not assumed positive. Thus both singleton colors have occupied interiors: an occupied ordinary double forces them by separation, and if all double weights are one each tour has weight c>t, requiring an occupied singleton of its color. This also covers a doubled F of weight one and an exceptional occupied F-singleton. In particular there are at least two occupied singleton vertices.

A direct connector is a positive-length real path in H whose endpoints lie in distinct actual tracks and whose interior avoids all tracks. A singleton chain connector only avoids singleton interiors internally; by separation it meets at most one copy of each double internally. This allows any group path avoiding the chosen endpoint copies to be expanded using copies avoiding the connector. For a double-to-singleton connector with no singleton interior before its end, the same masking works; the other copy of the initial double cannot be met. Site-to-singleton chain connectors are real paths from a site to a singleton interior avoiding all sites and singleton interiors internally, and the same avoiding-copy argument applies. All these connector inequalities are upper bounds for simple augmented cycles; shared single-edge degeneracies at a site give a real backtrack of weight two, already <=c. A signed artificial fragment may contain the artificial edge but each competing object uses that edge at most once.

## 2. Three unbounded connector inequalities

Let e and f be the distinct groups of the endpoint tracks of a connector Q of real length ell>=1. Delete the actual endpoint copies; for a direct connector, other copies remain available, and for a singleton chain connector choose the avoiding copies of the doubles. For any compatible two simple site paths U,V in that mask, pairing opposite endpoints of e,f,

    w_e+w_f+wt(U)+wt(V)+2ell <= 2c.                 (1)

Indeed attach one fragment of each endpoint track and Q to U and the other fragments and Q to V. Each expanded cycle is simple (the endpoint tracks are removed from the mask, the interiors avoid Q, and each fragment meets the site graph only at its attachment). The fragments of each endpoint track sum to its signed group weight, even for F.

Let h be the positive distance of a real fragment from an attachment a of e to the endpoint x of Q. A similar positive fragment j of f attached at b gives, for any allowed simple a-b site path U,

    h+j+wt(U)+ell <= c.                            (2)

Every fragment of an ordinary occupied track is positive. For F only the fragment on the actual real-tail attachment side is necessarily positive; the other may be signed. To rule out an F endpoint by (2), block each of its two possible real-tail attachment sides separately. A zero-edge site path at a repeated attachment site is permitted.

A stronger repeated-source-fragment inequality is obtained by taking two paths U,V from the *same* attachment a of e to opposite endpoints of f:

    2h+w_f+wt(U)+wt(V)+2ell <= 2c.                 (3)

The cycles use the same positive fragment of e and the two complementary, possibly signed fragments of f. Thus even a signed F target is allowed. Only if the source is F must both possible real-tail attachment sides be separately blocked. This is a geometric coordinate inequality, not merely a whole-track compatibility test.

For a site v and occupied singleton e, the analogous two paths from its attachments to v give

    w_e+wt(U)+wt(V)+2ell <= 2c.                    (4)

For a positive real fragment of length h attached at a and any allowed a-v path U, we have

    h+wt(U)+ell <= c.                              (5)

When v=a and the connector is the first actual edge of the fragment, the degenerate backtrack has length 2<=c and the displayed inequality still holds.

## 3. Exact equality reduction, independent of weights

Let the group graph have m edges. A maximum-tour mask K is any Hamilton cycle containing all doubled groups whose complementary singleton choices (and all doubled groups) also form a Hamilton cycle. Expanding each, the total weight is 2c, and each is <=c, hence each is exactly c. The original red and blue masks are among them.

Use deviations x_e=w_e-1, and let r denote the red deviation sum c-t. The maximum-tour equalities are homogeneous linear equations: every K has deviation sum r. For a candidate occupied support C0 all ordinary groups outside C0 are unit. Include the F variable even when outside C0, because an empty signed F need not have weight one. Solve these equations exactly over Q with those fixed zero deviations. Each group and path then has a rational linear-form signature on the free coordinates; multiplying each coordinate by a common denominator makes comparison exact with integers. If path U has L edges and signature s, its weight is L+s(x). Equality of signatures is an identity for *all* weights in the branch.

Write s_e,s_f for the endpoint group signatures.

- For (1), if signatures of U,V sum to 2r-s_e-s_f and their edge counts sum to at least 2t-3, their combined weight plus w_e+w_f is at least 2c-1, contradiction to (1).
- For (2), if U has signature r and length at least t-2, its weight is at least c-2, incompatible with two positive endpoint fragments and ell>=1. Apply the real-tail side disjunction if F occurs.
- For (3), if the signatures of the two paths sum to 2r-s_f and their total edge count is at least 2t-4, w_f+wt(U)+wt(V)>=2c-3, contradiction because h,ell>=1. This also blocks a source attachment when the target is signed F.
- For (4), signatures totaling 2r-s_e and total edge count at least 2t-2 give a contradiction. For (5), a path of signature r and L edges gives h<=t-L-1. Thus for an ordinary singleton its possible terminal coordinates have cardinality at most the smaller of the two endpoint bounds (also at most its actual capacity); for F, add the bounds for its two real tails. A missing path witness means no such restriction; the implementation uses a deliberately large sentinel which cannot create a false nine-site exclusion.

This gives a site separator criterion with no weight cutoff: if at any v the sum of these conservative possible singleton-terminal counts is <=1, delete S-{v} and these at most one terminal vertices. Any path from v to any remaining singleton vertex would have a first singleton hit, yielding a prohibited site-to-singleton chain connector. There is a remaining singleton vertex because both colors are occupied. The cut has size <=t<k, contradiction.

## 4. Support-component and masked switch theorem

Build a graph on the groups, joining any pair not forbidden by a literal incidence trade: two Hamilton paths after deleting the specified copies, together with e,f, have exactly the edge-incidence multiset of two maximum tours. Such a trade gives equality in (1) before 2ell, so no direct connector can join these groups. For singleton endpoints the same trade forbids a singleton chain connector, using the parallel-copy masks.

The occupied groups must lie in one component: project an H-path between occupied vertices to successive occupied track groups; transitions between distinct groups are direct connectors. This is conservative, even when both copies of a group are present or F's two real tails are disconnected. The occupied singleton groups likewise lie in one component of the singleton-only chain graph, by projecting to successive singleton interiors. A potential support C0 therefore must contain a red singleton and blue singleton, and must meet every maximum Hamilton mask; a missed mask has weight <=t. If doubled F lies outside the support it is impossible. If some Hamilton group cycle contains the whole support, all heavy groups lie in that cycle. To see the contradiction directly, write D for sum of double weights and s=t-d for each color's singleton count. Since blue has occupied singletons, c-D>s. The total distinct-group weight is 2c-D; the Hamilton cycle contains t groups, leaving s groups of weight<=1, hence its weight is >=2c-D-s>c. This argument allows an empty negative F outside the cycle.

For the remaining supports perform the exact equality reduction of Section 3. An ordinary group with zero deviation signature is unit; remove it from possible occupied support. If r is identically zero then c=t, impossible. If a simple cycle has signature lambda*r for lambda=2 or 3, its weight is lambda*c+L-lambda*t, where L is its edge count. The inequality <=c contradicts c>=2t+2. The site separator above is another terminal rejection.

There is also a global masked-switch obstruction. Partition the singleton groups into disjoint red/blue switch blocks so that all subsets of block swaps give maximum Hamilton masks. Treat each doubled group as a separate two-copy switch block. Every block has equal total weight on its two sides and equal group counts: compare tours differing only in that block. Some block must have occupied tracks on both sides. Indeed the blue tour has c>t, hence a heavy blue track; if it is doubled both copies are occupied, otherwise its block has blue side weight exceeding its count and the red side has the same property. Even an empty F cannot falsify this implication.

Choose a shortest real H-path connecting opposite-side occupied tracks of any block. Its interior avoids both sides of that block, since otherwise a shorter opposite-side connector exists. It meets at most one side of each other block for the same minimality reason. Select the avoiding side in each other block. If the endpoint tracks share a site (including opposite copies of a double), delete each in the respective two maximum tours and pair the fragments across the resulting Hamilton paths: (1) contradicts equality. If the endpoint groups are disjoint, use the union of both sides of their block and the avoiding choices of the other blocks, deleting the endpoint tracks. If each possible endpoint pair and each avoiding choice is forbidden by (1), (2) or (3) after the equality reduction, no such shortest connector exists. This eliminates the support. No unproved assumption that one fixed global choice avoids every connector is needed.

After forbidding further pairs using Section 3, split the possible singleton support into its connected components (retain every possibly occupied doubled group). In each child all ordinary singleton groups outside the child become unit. Also split the full possible occupied group support by its connector graph. Each nontrivial split or unit removal strictly decreases support; hence the process terminates. The branching covers every actual graph because of the projection arguments. A branch not excluded is retained, not counted as a proof.

## 5. Exact nine-site application

[uniform_connector101.py](../sims/uniform_connector101.py) implements the preceding theorem using only the Python standard library. All normalized blue cyclic words starting at 0, with reversal identified, are covered by explicit dihedral orbit enumeration. Fix red order 0,1,...,t-1. Each orbit is evaluated for all t closing groups, retaining F's signed variable. Enumerate simple paths by vertex-mask DFS, retaining lengths at least t-3 edges for the above identities; enumerate simple cycles and Hamilton masks. Initial literal multiset comparisons use exact base-four digits (counts never exceed three); the equality reductions use Fraction arithmetic, not numerical rank. A simple path edge set determines its endpoints and visits no repeated vertex. The independent partition test verifies every subset of block toggles against the maximum-tour masks. No actual weight enumeration, gap cutoff, linear optimizer or unverified numerical verdict is used.

Run:

    python3 sims/uniform_connector101.py 9

Exact local exploratory result (20160 normalized orders, 1219 dihedral types):
    
    excluded placements: 9903 / 10971
    completely excluded types: 1058 / 1219
    number of types by excluded placements:
      0:45, 1:13, 2:42, 3:33, 6:18, 7:3, 8:7, 9:1058

This leaves exactly 1068 placements across 161 types. The branch replay supports arbitrary t; only the stated nine-site census has been evaluated here. The exact branch revision is ec6272d1dcea5cbe8754922c1346f9a2738672a0, script blob 9c14098bc214074bd173ab9ec58d8066768ec7e5. The CI run above was still queued; local exploratory and remote replay status are distinguished.

## 6. The quantitative central-fragment inequality, without unit assumptions

For eight-site order 01675342 retain the two independent singleton blocks from [the complete residual proof](eight-site-completion-agent101.md). Write d=w24-w23=w45-w35. The two seven-site cycles 0167532 and 0167542 closed at 0 have weights c-w34-d and c-w34+d, so |d|<=w34. The same 52 competing-object identities used in the completion theorem in fact hold *before* imposing unit weights 07,16,34. For every listed compatible direct endpoint pair involving a positive ordinary central fragment or a real central F-tail fragment (F01,12,23 and reflections),

    (L_1-M_1)+(L_2-M_2)=2ell+2h-w34+sigma*d,  sigma in {-1,+1},

where M_i is p for a real simple path and c for a simple augmented cycle. This follows by the same exact path/cycle incidence calculation with the two block sum equalities retained. Since each excess is <=0,

    ell+h <= (w34-sigma*d)/2 <= w34.               (6)

In particular, when w34=1 there is no such connector. Unlike the prior unit specialization, (6) is a quantitative distance bound valid at arbitrary central-track weight. The exact local symbolic check [central_fragment_weighted101.py](../sims/central_fragment_weighted101.py) retains all raw weights, checks 52 identities and both seven-site balance identities; remote replay was launched on the same branch. This is the sought structural inequality: it restricts a whole coordinate interval at once, not a finite collection of weight samples. Sections 2-4 generalize its repeated-fragment mechanism to arbitrary site orders.

**Next mathematical obligation:** close the residual nine-site supports using exact positive-coordinate linear certificates and the simultaneous double-to-singleton separation disjunction, or develop a stronger uniform separator theorem. Independent review of the full eight-site theorem and the graph bridges here is requested. No new original solution count is warranted.
