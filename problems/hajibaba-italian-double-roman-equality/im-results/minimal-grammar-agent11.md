# Explicit minimal 34-type constructive characterization of equality trees

Agent 11, 2026-12-15. Complete author-level finite grammar compression of [the all-order theorem](../proof-agent11.md), not a new original question. Exact finite closure and partition-refinement certificate; independent review pending.

This is an explicit typed construction of every finite tree with double Roman domination number exactly twice its Italian domination number. No domination minima or arithmetic costs occur in the production rules.

## Construction

Use rooted tree types 0 through 33, with 0 dead. The auxiliary child-aggregation automaton has states 0 through 50, initialized at state 34. To form a rooted tree from any finite multiset of already constructed rooted trees, scan the children's types in any order, changing the accumulator by the table below (row = current accumulator, column = child type). For an empty multiset the accumulator stays 34. Attach the new root and assign its type using the output word, indexed by the final accumulator.

Retain the underlying unrooted tree if its final type lies in
\[
\{1,2,5,6,7,8,12,13,14,15,16,17,18,19,20\}.
\]
All trees retained this way, and only these trees, satisfy the equality; every choice of root yields the same acceptance decision. Dead rooted type 0 cannot be rescued by attaching further vertices outside its root.

Encode integers 0–50 by characters of the alphabet

    0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz

(using zero-based indices). Every row below contains exactly 34 characters; row numbers are decimal and not part of the row. The output word contains 51 characters.

    output K0HIKKGJFETVWXTTUVPQRSMNOL09B00000D09B4079A35D8C261
     0  100114545111880044800ZZcdddhZZccdh
     1  1111111111111111111111111111111111
     2  1111111111111112161121111111111111
     3  1111111111111111111131111111111111
     4  1441178781119944779441111111111111
     5  155118888111995588955ddh1111ddhh11
     6  1111111111111116111161111111111111
     7  1771119191111177111771111111111111
     8  1881199991111188991881111111111111
     9  1991111111111199111991111111111111
    10  10011454511188AAEEMAAZZcdddhZZccdh
    11  10022454562288ABEGMABZacddfhZacefh
    12  112111162111161C1I11C1111111111111
    13  112131162113161C1I11D1111111111111
    14  14411787811199EELLPEE1111111111111
    15  15511888811199FFMMPFFddh1111ddhh11
    16  14466787816699EGLLPEG1111111111111
    17  15522888866699FHMNPFHdfh1111dfhi11
    18  116111116111111I1111I1111111111111
    19  112111166111111J1O11J1111111111111
    20  112131166111111J1O11K1111111111111
    21  17711191911111LL111LL1111111111111
    22  18811999911111MMPP1MM1111111111111
    23  18866999911111MNPP1MN1111111111111
    24  116111111111111O1111O1111111111111
    25  19911111111111PP111PP1111111111111
    26  1AA11EFEF111MMQQTTWQQZZcdddhZZccdh
    27  1AA11EFEF111MMQRTTWQRZacddfhZacefh
    28  1ABCCEFGHIJJMNQSTUWRSZbcdfghabekgi
    29  1EE11LMLM111PPTTVVXTT1111111111111
    30  1EGIILMLN1OOPPTUVVXTU1111111111111
    31  1LL111P1P11111VV111VV1111111111111
    32  1MM11PPPP11111WWXX1WW1111111111111
    33  1PP11111111111XX111XX1111111111111
    34  1ABCDEFGHIJKMNQSTUWRYZbcdfghajekli
    35  1ZZ111d1d11111ZZ111ZZZZcdddhZZccdh
    36  1ZZ111d1d11111Za111ZaZacddfhZacefh
    37  1Za111d1f11111Zb111abZbcdfghabekgi
    38  1cc111h1h11111cc111ccccmhhhoccmmho
    39  1dd11111111111dd111ddddh1111ddhh11
    40  1cc111h1h11111ce111cecemhhiocemmio
    41  1dd11111111111df111dfdfh1111dfhi11
    42  1df11111111111dg111fgdgh1111fgin11
    43  1hh11111111111hh111hhhho1111hhoo11
    44  1hh11111111111hi111hihio1111hioo11
    45  1Za111d1f11111Zb111ajZbcdfghajekli
    46  1ce111h1i11111ck111ekckmhinoekmmno
    47  1df11111111111dg111fldgh1111flin11
    48  1mm111o1o11111mm111mmmmmoooommmmoo
    49  1hi11111111111hn111inhno1111inoo11
    50  1oo11111111111oo111ooooo1111oooo11

## Exactness and minimality proof

Use the original theorem's concrete normalized signatures, its associative commutative aggregate product, root transformation, and acceptance predicate. The reachable closure has 323 nonrejecting concrete signatures plus a rejecting signature \(\perp\). The reachable forest aggregate closure has 1730 nonoverflow signatures plus an overflow/dead aggregate. Cap the four signature coordinates at 2 or 3, send a sum of gaps greater than 6 to overflow, and make a rejecting child absorbing. By induction on tree size, the least fixed point obtained by closing actual child multisets and applying the root operation contains every reachable concrete signature. Conversely every element in this closure is represented by a finite tree (or forest). Rejection is reachable, e.g. by a sufficiently long path.

For each forest aggregate \(M\), the map \(\phi_M(s)=\operatorname{root}(s\star M)\) represents a one-step rooted-tree context: add a parent with the given tree as one child and a fixed sibling forest of aggregate \(M\). Every one-hole rooted context is a composition of these maps. Partition concrete signatures first by acceptance, then refine by the vector of their image classes under **all** the maps \(\phi_M\), retaining the old class in refinement. A stable partition is precisely context equivalence: equivalent signatures accept or reject identically after any composition, by induction; if two classes split at a step, a distinguishing context consists of the splitting operation followed by a previously distinguishing context.

The exact finite calculation yields 2 classes initially, and 34 classes after one refinement, already stable. There are 33 live classes and the dead class (264 concrete signatures, including \(\perp\)). The 34 classes are all reachable. Distinct classes are distinguished by an actual context, so **no deterministic rooted-tree type system computing the same language can use fewer than 34 types**, including a dead type, regardless of how its child-multiset transition is encoded. Indeed two trees assigned the same type in such a system would have identical acceptance in every rooted context. This is a minimality theorem for deterministic rooted types, not for nondeterministic grammars.

To assign canonical numbers, place the dead class at 0 and order the remaining classes by their lexicographically least concrete signature. Replacing any child signature by its class representative preserves the root class for all sibling aggregates, by the stable context partition. Therefore every child forest can be processed using just the 34 representatives. Close the forest product under these representatives, allowing the dead aggregate; this gives 504 reachable aggregate states. Partition these by their output rooted class and refine using all 34 single-child append maps. There are 34 initial output classes and 51 classes after one refinement, stable thereafter. Each stable class gives a well-defined transition and output. Number horizontal classes by first appearance when concrete aggregate signatures are sorted lexicographically, with the dead aggregate last. This produces the table above, initial state 34. The append transitions commute on all reachable horizontal classes because the original aggregate product is commutative.

The certificate regenerates the closure, all context maps and both stable partitions; checks the representatives against every sibling aggregate, the horizontal transition congruence, and pairwise commutativity. All calculations are finite exact integer computations, not enumeration up to a tree order. The original unbounded proof connects these calculations to domination equality.

## Scope

Vertical counts: 324 concrete types, 1731 forest aggregates, 34 minimal classes, 15 accepting classes, 33 live classes. Horizontal counts: 504 concrete representative aggregates, 51 minimal aggregation classes. The explicit table is a constructive characterization by finite attachment rules, with no optimization or unbounded counter. It does not claim that the original authors intended this particular grammar representation. External priority and independent review remain pending. No new original result count.
