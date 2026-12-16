# Exact binary unequal-block strong threshold: close-size boundary

Agent 70 — 2026-12-13 — director issue #4142.

## Theorem (author proof, pending independent reviews)

For all integers a>b>=5 and a binary alphabet, the exact strong reconstruction threshold for disjoint (a,b)-identification decks of content-and-singleton-determined functions, against arbitrary competitors and with codomain of at least two elements, is

    max(A,W),
    A=2a+max(c,b-1-c)-1, c=(a-1) mod (b-1),
    W=max(2a-1,a+2b-1+max(r,a-b-r)), r=b mod (a-b).

At every arity n>=max(A,W), the competitors are equal pointwise, for any codomain. Below that threshold, the existing explicit lower examples give unequal, nonsimilar competitors. Together with A1's small-block lanes this is an exact closed-form threshold for the present entire b>=5 range, not a new original-problem count.

The proof below finishes the boundary of [Endpoint-marker coherence](endpoint-marker-coherence-agent70.md), frozen blob fa6806ba5f4cf7909ce40e2a70d5cfcf1c968e3e (commit 9a9bfc18245fbd4957fe969e8853df411c94a0b8). That proof supplies the complete upper theorem for n>=max(A,W,a+2b+2), along with matching lower examples at every n<max(A,W). We reuse its canonical representation, coherent selection lemma, swapped-block and anchor arguments, with the strengthened endpoint lemma below. All work is analytic; no finite search is needed.

## 1. Boundary conditions and partial interchangeability

Adopt the notation p=a-1, d=b-1, e=a-b, s=n-a-b, Q=s+2 from the preceding proof. Since n>=W, s>=b and s-b+1>=lambda=max(r,e-r). Since n>=A, n>=2a+1 (b>=5). The only new cases are s=b and s=b+1.

In a canonical card, the full interchangeability tests between marks and units are

    a~1 iff F(t)=F(t+p) on [1,s] union [b+1,b+s],
    b~1 iff F(t)=F(t+d) on [1,s] union [a+1,a+s],
    a~b iff F(t)=F(t+e) on [b,b+s].

Define partial interchangeability of v with units, the other weight being w, by the equalities

    F(t)=F(t+v-1) on [1,s-1] union [w+2,w+s].

Denote the two partial relations by Pa and Pb. On our boundary, Pa omits just the equality F(b+1)=F(a+b) and its complement (these coincide when s=b+1; at s=b the complementary lower argument is b). Pb omits just F(a+1)=F(a+b) and its complement (lower argument s). Complement here means the equation obtained by replacing F(t) with F(n-t); no symmetry of F under complementation is assumed.

**Both partial relations imply a~b.** Indeed for b<=t<=b+s-2, take x=t-d in [1,s-1]. The two partial relations give F(t)=F(x)=F(t+e). Both relations are invariant under replacing F by F(n-·), so the reflected equalities cover [b+2,b+s]. These two intervals cover [b,b+s], proving a~b.

## 2. Strengthened endpoint lemma

The joined domain of an endpoint move has one double quotient class D and all other classes singleton, as before. Since s>=b>=5 there are s singleton classes, at most four marked on the two shores combined. There is always a common ordinary singleton.

The endpoint classification in section 1 of the preceding proof now reads as follows:

* If a single marker moves between joined classes, that marker is fully interchangeable with units, except possibly when it moves between two singleton classes while the other marker stays in D. In this exceptional case the moving marker satisfies its partial relation.
* If the markers exchange their two distinct joined classes, a~b.
* If both move but do not exchange their classes, either all three types are fully interchangeable, or both partial relations hold.

For completeness, the proof is entirely by joined-class equations. A marked singleton ordinary on the other shore can be exchanged with a common ordinary singleton on the other shore; the equality of represented functions then makes this exchange preserve F on the marked shore. If D is unmarked, the two glued unit slots and at least one other free unit realize every ordinary fill count of the full marked/unit interchange. If D contains the other weight w, its contribution is either 0 or w+1; the remaining ordinary fill runs from 0 to s-2. This gives exactly the partial ranges in section 1. If a lone marker moves between D and a singleton with the other fixed in D, assigning the singleton bit 1 and D bit 0 gives the full lower interval [1,s] and complementing supplies the other full interval. If the other fixed mark is a singleton, use the shore with D unmarked. A swap between singleton groups uses the unmarked-D fill argument; a swap between D and a singleton gives the interval [b,b+s-1] and its complement [b+1,b+s].

Finally, if both markers move without swapping, the sets of marked singleton classes differ. If some exclusive marked singleton is on a shore with D unmarked, the full corresponding marked/unit interchange follows. Reassign that marker to a common ordinary singleton on both shores; the other marker still moves, now with the first fixed outside D, so its full interchange follows. Otherwise every exclusive marked singleton has the other mark in D on its own shore. If only one shore had exclusive singleton marks, its singleton mark set would consist of one slot and the other shore's set be empty; the mark in D on the first shore would stay in D, contrary to both moving. Thus both shores have exactly one exclusive marked singleton and one mark in D; the D marks must be different types since both moved. This supplies both partial relations. QED.

## 3. Full equivalence classes other than a~b only

All three interchangeable: set correct actual marks in each card. If just one marker is interchangeable with units, place it on a common ordinary singleton on both shores of each endpoint comparison. Any movement of the other marker is then a full interchange, impossible. Hence the other marker is coherent under every endpoint move and, by the single-slot selection lemma of the preceding proof, it selects a fixed actual block type or the slot containing a fixed physical anchor. In the actual-block case set the interchangeable mark to the other actual block, and apply the correct/globally-swapped proof there (it only required n>=W and s>=b). In the anchor cases apply sections 5–6 of the preceding proof unchanged: their only size conditions were s>=b, n>=A, n>=a+2b and n>=2a+1. Both hold here. The full interchangeability tests above still characterize the two periods used there.

If all three types are distinct, no endpoint can exhibit a swap or two non-exchanging movements: either implies a~b or all three interchangeable. A movement of a single marker must be an exceptional partial movement. Both kinds of exceptional movement cannot occur, since Pa and Pb together imply a~b. Thus at least one marker is globally coherent. If both are coherent the two-slot selection lemma makes both selected slots actual blocks and their types fixed globally (apply the single-slot lemma also). The correct/globally-swapped result gives g=f.

Otherwise let w be the coherent marker weight and v the other marker weight. The exceptional partial movement of v implies its partial relation, and full interchangeability with units fails. By section 1 and reversing the input bits if needed, we may assume

    F(w+1) != F(a+b).                       (*)

The arguments in sections 7–8 of the preceding proof are symmetric in the two marker types once the coherent marker is named w rather than a. Here are their key steps to make the substitution explicit.

If the coherent marker selects an actual block U of size u, fixing U forces the other marker coherent on the complement, since U is an unchanged singleton on every such endpoint move. Thus U is either good (the second marker selects the other actual block V of size v0) or anchored at a vertex y outside U. For an anchored U0 put S0=U0 union {y}; a packing with V outside S0 evaluates g(S0)=F(a+b). By (*) every u-subset of S0 must be anchored at its missing vertex. Hence two distinct resulting (u+1)-blocks cannot share u vertices. Every (u+v0)-set S' containing S0 evaluates F(a+b) in a packing splitting S' into U,V, so no u-subset of S' can have an anchor outside S'. Replace one point of U0 by y' outside S0 to obtain U1. An anchor for U1 outside S0 union U1 can be excluded from a containing S' of size u+v0, a contradiction. An anchor in S0-U1 creates another (u+1)-block sharing u vertices with S0, also impossible. Therefore U1 is good. A (u+v0)-set containing U0 and y' but excluding y evaluates F(w+1) with U0 and F(a+b) with U1, contradicting (*). Thus all U good, giving correct or globally swapped actual marks.

If the coherent marker is instead a physical anchor x, restrict to packings avoiding x. The other marker is coherent there, since x is an unchanged singleton. It selects a fixed actual block type or another physical anchor y. Choose a packing in which x lies in the chosen actual block, or in one actual block with y if the second selection is a physical anchor. Replacing x by any free z gives an avoiding-x packing whose two markers both lie in D. In the original packing the coherent marker already lies in the changed actual block; the second marker must also be in D, because moving between D and a singleton with the other fixed D forces full interchangeability with units. Consequently the second marker in the original packing must be the free z, for every free z. This is impossible.

This resolves the fully distinct case with either marker coherent.

## 4. The a~b-only case, reduction to two partial relations

If a~b but 1 is distinct, the two selected slots are an unlabeled pair: either assignment of a,b gives the same card. If their joined-class multisets agree at all endpoint moves, the two-slot selection lemma makes them the actual two blocks, giving g=f.

Otherwise apply the strengthened endpoint lemma to an overlap where the multisets differ. A single moving marker must be exceptional (full interchangeability with units would make all three equivalent). Swapping the names a,b on both shores gives the opposite exceptional movement, so Pa and Pb both hold. If two move they cannot exchange their classes because their multisets differ; the strengthened lemma directly gives Pa and Pb or all three fully interchangeable. Thus both partial relations hold whenever there is a failure of unlabeled coherence.

If s=b, the hypothesis s-b+1>=lambda implies lambda<=1. Therefore e=1 or e=2 with b odd, so e divides d=b-1. From a~b, the values in [b,n-b] are constant on each residue chain of step e. In particular F(a+1)=F(a+b). Also F(b+1)=F(a+1) by the same step. These equalities and their complements supply all omitted equalities of Pa and Pb. This contradicts 1 distinct from a,b. Thus the s=b case is complete.

## 5. The a~b-only case at s=b+1: bad-free-set propagation

Assume s=b+1, Pa and Pb, a~b, but 1 distinct. Necessarily

    h := F(a+b) != l := F(a+1)=F(b+1).

Indeed the equality between h and l and its complementary equation would repair all missing equations of Pa and Pb. If only the complementary equation fails, replace F and g by their bit-reversed versions so that the displayed inequality holds. The equality F(a+1)=F(b+1) comes from a~b. Also F(2)=l by Pa (or Pb) at t=2.

On a quotient word with exactly two slots of bit 1, the represented count is 2 if neither marked slot is 1, a+1 or b+1 if just one is 1, and a+b if both are 1. Thus the represented value is h precisely when the two 1-slots are exactly the selected pair, and l otherwise.

For a quotient word with exactly s slots of bit 1, with the two actual blocks of bit 0 and all free coordinates of bit 1, the represented count is s if both selected slots are the actual blocks, s+d or s+p if exactly one selected slot is free, and s+p+d=n-2 if both are free. The first is b+1 and has value l. The second options are 2b and a+b, with equal value h by a~b at t=2b. The last has value h by Pb at t=a+b, since t lies in [a+2,a+s] and t+d=n-2. Therefore for every free set X of size s the value g(X) is l exactly when every packing with free set X selects the actual blocks, and h exactly when none does.

Call an s-set X bad when g(X)=h. If any packing is bad (not both actual blocks selected), its free set is bad. Suppose X bad. For any x in X set R=X-{x}, and let T be an arbitrary a-set disjoint from X. The physical word X has quotient bit 1 on precisely R and x. Since g(X)=h, the selected pair must be R and x. In particular this packing is bad; its free set Y is bad and satisfies X intersect Y={x}. Conversely any s-set Y with |X intersect Y|=1 arises this way: put R=X-Y and T the complement of R union Y, which has size a. Hence bad free sets are closed under the relation of one-point intersection.

The graph of s-subsets with adjacency by one-point intersection is connected here. Indeed the graph by one-point replacements is connected, and two s-sets differing by one point have intersection size s-1>=1 and union size s+1. Choose one common point, plus s-1 points outside the union (there are n-s-1=a+b-1>=s-1). The resulting s-set is adjacent by one-point intersection to both. Thus closure under one-point intersection makes every s-set bad.

But in any fixed packing (T,R), for each free vertex z the set R union {z} has size s and exactly two quotient 1-slots. If all s-sets are bad, the selected pair must equal R and z for every free z. This contradicts s>=2. There are no bad sets. All packings select actual blocks and a~b repairs their order. QED.

## 6. Conclusion and scope

Sections 1–5 finish both missing boundary arities without any finite enumeration. For s>=b+2 use the frozen preceding proof. The anchor lower examples and the symmetric weak lower W from A1 (d28c9a87d868d20fdd93a7fccec37887bcf7b529) and A16/A91 (11df15ad30d12caf6c36cf27bd085b472b18d923) cover every smaller arity; they are also reconstructed in section 9 of the preceding manuscript.

The new step is the exact treatment of both partial-marker symmetries and propagation of a bad free set through the connected one-point-intersection graph. This supplies the uniform closed form for all b>=5 and unequal a>b, including all close-size pairs e=1,2,3,4. The b=3,4 cases are not claimed here: the ordinary singleton stock in the endpoint lemma was s>=5. No finite computation, novelty clearance, independent verification, or extra original solution is asserted.
