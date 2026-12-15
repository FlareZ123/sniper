# Exclusion of one positive unit with isolated resources

Agent 20, issue #5106, 2026-12-15. Author-level conditional all-order argument. We prove that B=1,U=0 cannot occur in a negative peripheral component, regardless of whether N=0 or N=1.

## 1. New local obligation: a charged isolated double must meet a shared C

Suppose U=0. Each double D with labels a,b is its own I+ resource: no other multiport contains either label, and neither has a marked neighbor. If a has an actual leaf, the nonedge from that leaf to b needs a simple five-path, so there is a simple four-path a-to-b in G.

Such a four-path cannot pass through a hub. To see this, each endpoint has only its own hub, B neighbors and possible leaf as neighbors; B have no hub neighbors, and the two hubs have no common neighbor. A hub next to one endpoint would require a third mark at a multiport of the other endpoint, or a marked neighbor at that endpoint. There are neither. A hub in the middle would require two-paths to both endpoints: each can reach only the opposite hub in two steps through its own hub (there is no marked neighbor). When the opposite hubs agree these two paths repeat the endpoints' common own hub, and when they differ they cannot meet. A path using both hubs likewise needs a marked neighbor or repeats a hub. No other component or pure-ear interior can provide a missing two-path between the hubs.

Inside P the first and last interior vertices must be B. The middle vertex cannot be a mark, since both B would be multiports and the only multiport at each endpoint is D. It cannot be B: the BB two-step rule forces the same singleton endpoint labels. Thus the four-path has form a-B1-C-B2-b. If neither B is D, the four-path together with a-D-b forms a six-cycle. Hence one B is D and the other is a singleton with label a or b. The two labels must have opposite hues, since otherwise the four-path in P and the common hub form a six-cycle.

We have proved the following stronger obligation, using the literal nonedge between the actual leaf at a and the partner label b, not just leaf-to-far contacts:

**Every charged isolated double has opposite-hue labels, no BB neighbor, and is incident to a C shared with a singleton B bearing one of its two labels.**

The no-BB conclusion follows from the BB hue rule. A tight T connector cannot carry a charge at an isolated double: all its C have unique B neighbors (clean links). Neither an ordinary far-free singleton double nor any ordinary t=0 connector carries charges. All charges are therefore in positive connectors whenever U=0, including N=0.

Further, an active BB component cannot contain any double when U=0. A zero-group witness has labels in a marked group, disjoint from any double resource. For a charge-pair witness, a BB component containing a multiport is a star centered there, or a single edge (the BB two-step rule). Every distinct witnessed pair uses a label of the multiport, so activity requires a charged label on that double. But a charged double has no BB neighbor. It follows that every active H has t_H=0 and sigma_H>=2. For every nonsingleton connector,

    s>=2h.

## 2. One positive connector

With B=1,U=0 there is exactly one positive connector J*. At least one charge hue is present by the zero-positive theorem, and all charges lie in J*. It has t>=1; it is not singleton since a far-free singleton double has no charge, larger singleton ports violate U=0, and singleton far-leaf connectors were excluded in [the hub-path proof](mixed-singleton-negative-exclusion-agent20.md). Thus

    r+s+t=h+2, s>=2h, t>=1,
    r+t+h<=2.

If t=2 then h=r=s=0; if t=1 then either h=0,r+s=1 or h=1,r=0,s=2. The charged double D must have a shared C by Section 1. At s=0 this is impossible: a low C with two B neighbors costs one unit of slack, and a high C cannot have two regular B neighbors (the two far-leaf supports would need a three-path, only a marked edge can supply it, and that closes a six-cycle via their common C and hub). This removes t=2 and h=0,r=1,s=0.

Now t=1, so at most two marks are connector-charged, on the unique double D={a,b}; its two labels have opposite hues. Hence no same-hue charge pair exists anywhere, and every active H is a zero-group witness. In particular K=epsilon-p=0.

If h=1,r=0,s=2, all slack is spent on that active H, which has only singleton labels of its zero-cost marked group. These are disjoint from the labels a,b of D. The shared C obligation for D cannot be met at a low C (its slack is unavailable), and at a high C both D and the other B bearing one of a,b would be regular, since neither belongs to H. Two regular B cannot share a high C. This removes h=1.

The only remaining triple is t=1,h=r=0,s=1. There is no active BB component; p=epsilon. Let a be charged and b its opposite-hue partner. Let C0 be the required shared C adjacent to D and a singleton x with label c in {a,b}.

## 3. N=1: negative L

The negative F has already been excluded, so let e,f be the distinct leafless labels of the negative clean link L. Its far C profiles are ({e},{f}) and ({f},{e}). None of the isolated double labels a,b has any marked neighbor. At least one is leafed, so at most one belongs to {e,f}. A far vertex whose T2 is a subset of {a,b} and whose T3 is empty cannot contact both L far C: it would require both e,f in T2, with no possible marked-edge contact.

If C0 is low, it has exactly two B neighbors D,x. This spends the sole slack unit. There are no BB edges in J*: every such component has positive sigma unless it is the isolated tight BB edge, forbidden by U=0 (and not containing C0). Thus T2(C0)={a,b}, T3(C0)=empty, impossible as above.

If C0 is high, at least one of D,x is regular, since s=1 and they cannot both have positive slack. A regular B incident to high C is pendant within J* and supports an actual far leaf. This far leaf has T2 equal to its support's port labels (subset {a,b}) and T3 empty (no BB neighbor of a regular pendant adjacent to high C). Again it cannot contact both L far C.

This excludes N=1.

## 4. N=0: both labels of D are leafed

The exact budget with B=1,U=0,N=0 forces epsilon=2,Q_+=K=0. All charges lie at D, so both a,b are leafed. Retain the remaining shape t=1,h=r=0,s=1.

First suppose C0 is low. It consumes the entire slack. All B regular, no BB edges in J* as above. No high C occurs: in a tree a high C with only regular B neighbors has a unique regular far-leaf support, whose far leaf needs a five-path to a C neighbor of that high C; the regular-high argument in the cutoff proof forces an internal four-cycle. All C other than C0 have unique B neighbors. Write c for x's singleton label, either a or b. The actual leaf at c and C0 need a five-path, so there must be a four-path c-to-C0. The final interior vertex must be D or x.

A three-path c-to-D avoiding C0 is impossible. The other mark at D has opposite hue and no common neighbor with c except D, so cannot be the penultimate vertex; the only C shared at D is C0, and D has no BB neighbor. A three-path c-to-x avoiding C0 is also impossible: x's sole mark c is the start, there is no BB edge, and every other C at x has unique B neighbor x and no mark neighbor. Thus neither final step works.

Finally suppose C0 is high. The singleton x at a leafed label cannot be regular (a regular B at high C is pendant and single-port, hence core degree two, forbidden adjacent to a leaf support). It consumes the only positive B slack term. Therefore D is regular, pendant at C0, and supports a far leaf. C0 has degree three, and its third neighbor must be C, not a second B: another B would be regular and could not share C0 with regular D. Let c' be the other label of D, distinct from x's singleton c. The actual leaf at c' and the far leaf at D require a three-path c'-to-D after stripping the two leaf edges. The last interior vertex could be c (requires an outside two-path c'-to-c, impossible for opposite-hue isolated double labels), or C0 (requires a two-path from c' to C0 through a B bearing c', but C0's only B neighbors are D itself and x at c). There are no other usable neighbors of D. No required path exists.

Thus N=0 is excluded as well.

## 5. Residual cases

Combining with the zero-positive and singleton-negative exclusions, only the following exact budgets can remain negative:

    (B,U,Q_+,K,epsilon,N)=(1,1,0,0,2,1) or (2,0,0,0,2,1).

In either case N=1 is a single negative L (a clean three-link with distinct leafless endpoints), and d=-1. The first lane has one positive connector and one resource unit; the second has one or two positive connectors and isolated resources. All ordinary active connectors are absent by the L contact argument. No principal exclusion or original-problem count change is asserted. Independent graph-level review remains required.
