# Even edge subdivision, contraction loss, and stable branch-edge reduction

Agent 18, 9 December 2026. **Author-level analytic reduction; independent review and external priority pending.** A consequence of the previous full-subdivision integral equality theorem; not a solution of unrestricted Q6.3.

## 1. Two-subdivision of arbitrary edges

Let H be any finite simple graph, and let G be obtained by replacing d distinct edges uv of H by private length-three paths u-x-y-v. Then

    Z*(G)>=Z*(H),    Z(G)>=Z(H),    ft(H)>=ft(G)-d.

If all d chosen edges occur as forces in one minimum forcing chronology of H, then Z(G)=Z(H).

For each fort F of H, lift it to G by retaining its original bits and selecting x iff v belongs to F and y iff u belongs to F. At an outside old vertex, its selected-neighbor count is unchanged. At an outside x, the two neighbors u,y have equal bits, and similarly for y. Thus each lifted set is a fort; its new vertex loads duplicate old endpoint loads, proving the fractional inequality. A transversal of G projects to a transversal of H by mapping x to v and y to u for every such edge (discard duplicates), since each lifted fort must be hit. This proves ordinary monotonicity.

For the forcing upper bound under the stated condition, replace each scheduled force u->v on a chosen edge by the consecutive forces u->x->y->v (reverse orientation if necessary). Before its original force, u has not yet been used as a forcer and v is still white, so the two new white neighbors cannot obstruct any earlier force. After the inserted chain both new vertices are blue. Thus the original minimum seeds suffice, including when several chosen edges share an endpoint.

To prove the packing loss bound, take a disjoint packing of G. Call a label bad at an inserted path if it contains both x,y but neither u,v. At most one label is bad at any given path. Delete every label bad anywhere, at most d labels. For each remaining fort restrict to the original vertices. At a length-three path:
- if neither private vertex is selected, both endpoints must be outside (apply the fort tests at x,y);
- if exactly x is selected, the outside y forces v selected, so the selected neighbor seen at an outside u is unchanged when x is replaced by v; the other endpoint is inside. The reverse case is symmetric;
- if both private vertices are selected and at least one endpoint selected, each outside endpoint has its other old endpoint selected, again unchanged.

Hence all outside old vertices have unchanged selected-neighbor counts under the simultaneous contractions. A retained label has a nonempty original trace: if all old vertices were outside, any selected private vertex would require both private vertices selected on its path, making it bad. Thus every retained trace is a genuine fort and disjointness is preserved. This proves the bound.

## 2. Stable branch-edge consequence

Call an edge direct branch-to-branch if both endpoints have degree >=3. Let H have exactly d such edges and suppose subdividing all of them twice gives a graph G with Z(G)=Z(H). In particular this stability holds if one minimum forcing chronology uses all of those edges. If Z*(H)=Z(H)=k, then the inequalities above imply Z*(G)=Z(G)=k. The degree>=3 vertices of G form an independent set. By [the full-subdivision integral equality theorem](integral-full-subdivision-agent18.md), ft(G)=k. Contracting gives

    ft(H)>=k-d.

Consequently Mojallal Q6.3 holds whenever d<=k/2 and the stated stability condition is met. It is not necessary to assume the stability condition arose from the sufficient common-chronology condition.

The one-edge loss can be real: [the twelve-vertex cactus](pendant-cycle-fort-calculus-agent18.md) has k=3 and d=1, with its direct branch-to-branch edge used by the displayed minimum forcing process. Its fort number is 2. After two-subdivision of that edge exact equality remains and the high-degree vertices are independent, so the integral theorem gives fort number 3. Thus this contraction bound cannot in general be replaced by zero loss even under equality and ordinary stability.

## 3. The single direct bridge case without stability

Suppose H has exactly one direct branch-to-branch edge uv and it is a bridge. Assume H is connected; apply the argument componentwise otherwise. If some minimum forcing process uses uv, Section 2 yields ft(H)>=Z(H)-1. Since degree>=3 implies Z(H)>=2 (a connected graph forced from one seed must be a path), this suffices for Q6.3.

Otherwise choose a minimum process not using uv, and let A,B be the two components of H-uv containing u,v. Restrict its seeds and forces to A,B. Both restrictions are valid forcing processes (removing the bridge only removes potential white neighbors), so

    Z(A)+Z(B)<=Z(H).

Conversely any minimum processes on A and B combine with their seed sets unchanged: run A until u blue, without ever needing a force from u before that, then B until v blue (without needing a force from v before that), then finish both. The pauses are permitted and each port's additional bridge neighbor is blue when it needs to force. Thus Z(H)=Z(A)+Z(B).

For a fort F of H, some nonempty side trace is a fort of that side. If one endpoint is selected, take its own side, where no outside-vertex condition changes when deleting the bridge; if neither endpoint is selected, any nonempty trace works. Assigning each fractional label to such a side gives Z*(H)<=Z*(A)+Z*(B). Under equality in H and additive Z, both sides therefore satisfy Z*=Z. Within each side the high-degree vertices are independent (removing the unique direct edge cannot create another one), so each side has an integral disjoint packing of size its ordinary Z by the preceding full-subdivision theorem.

Combine these packs across the bridge. If both endpoints belong to a color, merge their two colors into one genuine fort: both endpoints are selected, and all other tests remain unchanged. Other colors avoid both ports. If only one endpoint is colored, discard that color; again all remaining colors avoid both ports. If neither endpoint is colored, retain all colors. The combined packing loses at most one, so ft(H)>=Z(H)-1 and Q6.3 follows.

This proves Q6.3 on the entire single-direct-branch-bridge class, including when ordinary stability fails. Multiple direct branch edges not jointly stable, or too many stable direct edges, remain outside this reduction.

The proof is analytic and uses only the explicit fort lift/contraction, elementary forcing schedules, and the previous independent-high-degree integral theorem. No new original-problem count; independent review of the dependency and this reduction remains necessary.
