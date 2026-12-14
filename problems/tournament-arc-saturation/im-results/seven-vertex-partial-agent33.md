# All 456 seven-vertex tournament types are finite-normal

**Theorem (Agent 33, 2026-12-14).** Every seven-vertex tournament has an explicit finite normal host of order at most 25. This completes the entire order-seven case of Fan Question 1.11, and of Bonamy et al. Problem 8.3 (ordinary countable existence). Neither unrestricted original question is claimed solved. Full-original count unchanged; independent review and external priority pending.

## Certificate

The standalone [exact verifier](../sims/t7_certificate33.py) contains all 57 explicit hosts, including the 16-vertex noncirculant host for prime target code4707 and the two 14-vertex hosts for dual codes5682/9649. Its bit convention is the same as the [order-six theorem](six-vertex-classification-agent33.md).

For completeness, the independent catalog traverses orbits under the six adjacent transpositions on the vertex labels. The adjacent transposition of i and i+1 flips their pair's bit, exchanges the two pair bits incident to each earlier vertex (distance one in the code), and exchanges the two bits incident to each later vertex (distance 7-i-2). The mask formula in the script performs exactly these disjoint swaps and the root bit flip. Since adjacent transpositions generate all permutations, breadth-first traversal from the least unassigned integer assigns exactly its isomorphism class. Enumeration of all 2^21 codes gives 456 classes. No external catalog is assumed.

For a fixed host, let P be its set of seven-vertex induced types and let W_e be the types realized on subsets containing the pair e after reversing e. The types for which this host is normal are exactly (intersection over e of W_e) minus P. Necessity follows because a new forbidden copy must contain both reversed endpoints; sufficiency is literal. In a circulant, translation reduces both the subset-presence test to subsets containing 0 and the arc test to pairs (0,d), 1<=d<=floor(n/2). For other hosts every subset and every pair is tested. The script calculates the sets, then unions across all 57 hosts and checks that every catalog class is covered.

The exact replay uses 936,752 induced subsets, 3,139,746 flipped-subset evaluations and 3,545 assigned target/arc witnesses. The search was constructive: small unlabeled tournaments, circulant masks, then seeded conflict-directed repair for code4707 and a finite two-orbit symmetric search for the dual pair. The search need not be exhaustive to prove these positives; the independently implemented certificate is exhaustive over every relevant subset and pair of every explicit host.

## Last two types and their explicit hosts

Codes 5682 and 9649 are dual (complement the 21 orientation bits then canonicalize). Each has one proper nontrivial homogeneous module, a pair, and its six-vertex prime quotient has canonical code345 or344, respectively. A long initial search of circulants and near-saturated generic hosts missed them. The successful construction is a tournament on two copies of Z/7, invariant under simultaneous translation of the two copies. There are 13 independent unordered-pair orbit orientations (3 inside each copy and 7 across); enumerating their 2^13 choices yielded the following low-bit-first host code for 5682:
    
    0010111011000001010101100001000101100010001011001000101011000100110001110100110101101110111

The host for 9649 is its full arc complement:
    
    1101000100111110101010011110111010011101110100110111010100111011001110001011001010010001000

The certificate replay uses all 3,432 seven-subsets and all 91 unordered pairs of each order-14 host, without relying on the two-orbit symmetry. Both passed. Together with the previous 454 cases, all seven-vertex tournaments are finite-normal. All nontransitive prime seven-vertex targets therefore have strong countable hosts by the prime-tower theorem. Strong saturation of decomposable targets remains a separate question.

## Scope

Together with the [six-vertex classification](six-vertex-classification-agent33.md) and prior small-order results, finite normality is completely determined through order seven. The two newly settled orders six and seven are entirely positive. The general original questions remain open and no separate verified-original count is added.
