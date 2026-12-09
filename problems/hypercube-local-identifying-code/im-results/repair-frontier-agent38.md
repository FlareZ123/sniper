# Q10 repair obstructions and the sharp four-deletion cap (Agent 38)

**Candidate partial theorems; no new numerical lower bound yet.** Different-identity review and novelty assessment pending.

Let S be a same-parity subset of Q10. Write alpha for the maximum size of a pairwise-distance-at-least-four subset, tau for the minimum opposite-parity open-ball cover, rho for the maximum size of a safe deletion (every opposite ball initially meeting S in at least two words must retain at least one), and J for maximum ball intersection size. We prove:

1. alpha=4 and tau>=8 imply rho>=6.
2. J>=6 and tau>=6 imply rho>=5.
3. rho<=4 implies tau<=6 (sharp).
4. J>=8 and tau>=8 imply rho>=6.

Both depend on the earlier [two-anchor classification](removable-isolate-gap-agent32.md), [universal small-removal and large-ball lemmas](radius-two-and-large-ball-repair-agent32.md), [alpha<=3 repair-gap and leaf augmentation](unrestricted-three-anchor-repair-agent32.md), and (for the first theorem) the [unconditional equilateral quartet cover](equi-four-anchor-agent38.md). The new finite cases are completely checked by witness traces, not by trusting search failure.

## Local reduction for four anchors

Safe sets remain safe on enlarging the ambient set. If A is nonadjacent (distance >=4) to a word v, a safe deletion in A extends by v; if two sets are pairwise nonadjacent across them, their safe deletions can be combined.

Suppose alpha=4, rho<=5 and tau>=8. For v in S put L(v)={w in S:d(v,w)<=2}. Its complement has alpha<=3 and rho<=4 by the augmentation just noted; the alpha-three gap theorem gives tau(S minus L)<=5. Therefore tau(L)>=3 for every v. Since v is universal in the distance-two graph on L, L cannot be exactly a C5. The two-anchor classification gives rho(L)>=3: otherwise alpha<=2 and tau<=rho except C5. If two words of S had distance >=8, their local neighborhoods would be pairwise distance >=4, giving six safe deletions. Hence diameter<=6.

Let H be the distance-four graph on any maximum independent quartet. A degree-zero anchor has only its private clique in L, covered by at most two balls. A degree-one anchor has its leaf package covered by at most two balls, since the leaf-augmentation theorem would otherwise give rho>=4+2=6. Both contradict tau(L)>=3. Thus H has minimum degree >=2. If every maximum quartet is equilateral, the separate equilateral theorem gives tau<=7. Otherwise choose a non-equilateral maximum quartet. H is C4 or a diamond; translate a nonedge to (0,F), with |F|=6. The other words D,E have weight four and each intersects F in three coordinates. Their intersection s is 1 or 2 and the triple intersection t is s or s-1 (the two outside singletons either differ or coincide). Membership counts determine the coordinate orbit. The four bitmask representatives are (0,15,113,183), (0,15,51,215), (0,15,113,126), (0,15,51,125). For every candidate word, its distance to each anchor is <=6, and it is within two of at least one anchor. A private nonanchor replacing its unique anchor must have distance four to at least two other anchors (minimum-degree condition). These rules give the complete candidate universes of sizes 88,96,64,96.

The MINDEG 6 7 traces below exhaust these four universes. This proves theorem 1.

The same reduction with rho<=4, tau>=7 uses tau(S minus L)<=4 (universal rho<=3 theorem), giving the same tau(L)>=3, diameter<=6 and anchor conditions. All three equilateral cases and all four non-equilateral cases have now been completely exhausted for this stronger target (see Section 4). When alpha<=3 the prior sharp six-ball theorem already applies. Thus rho<=4 implies tau<=6 for arbitrary same-parity S in Q10. Sharpness: take two copies of the induced C5 from the two-anchor theorem in two parallel 5-faces separated by four fixed coordinates. Their cross distances are >=4. Both have rho=2, tau=3, and safe deletion and cover are additive across them, giving rho=4, tau=6.

## Six-word ball theorem

By the previous large-ball lemma it suffices to consider J=6. Suppose rho<=4 and tau>=6 and let B be a full six-word ball, A=S minus B. Then rho(A)=4, because otherwise the universal small-removal theorem gives tau(A)<=4 and hence tau(S)<=5. Choose safe R of size four in A. The exact equality argument in section 10 of the large-ball paper gives the critical bipartite graph on B,R: an edge means an opposite ball meets S in exactly the pair. Every R vertex has degree two and exactly one degree-one B neighbor; four B vertices have degree one and two have degree two, so the graph is two paths B-R-B-R-B. Translate the center to zero and permute the six unit coordinates. The four R words are triples (0,1,p),(1,2,q),(3,4,u),(4,5,v), where the outside coordinates p!=q, u!=v. The two paths have disjoint B-coordinate pairs; hence R is independent. Since alpha<=rho<=4, it is maximum. Up to renaming outside coordinates and reversing paths the only patterns are (6,7,8,9), (6,7,6,8), (6,7,6,7). For each critical pair (unit j, triple j+k+o), the shared center j+k already meets another B word; hence the critical center MUST be j+o, and every additional word adjacent to it is excluded. No additional unit word exists. All candidate words are within distance two of R. The resulting three universes (including the ten forced words) have sizes 114,113,112.

For each universe, BIG6 5 5 exhausts every extension by explicit safe-five witness, five-ball cover, or a one-ball local cover. The latter is contradictory because the nonadjacent complement has rho<=3 and tau<=4. A seven-word ball also gives a contradiction via the earlier augmentation theorem. This proves theorem 2.

## Certificate construction and results

The generator [repair-frontier-agent38.cpp](repair-frontier-agent38.cpp) is search code; [repair-frontier-check-agent38.py](repair-frontier-check-agent38.py) is a separate witness checker reconstructing all words, balls and branch states without using the generator's search. At state (S,P), every candidate is a superset of forced S contained in S union P. F deletes an undecided v only upon an explicit forbidden pair/quartet/quintet in S+v. JX deletes v when a named ball already has enough forced words to violate the maximum ball condition after adding v. B splits both ways on an undecided word. An S leaf supplies target many safe deletions in the forced S; C supplies at most cap centers covering all possible words; L supplies centers covering the entire possible local neighborhood of a forced word (by the analytic reductions); J exhibits a forbidden large ball in forced S. Both children of every B are checked and every line is consumed. Thus all extensions are covered. No floating point, timeout inference or heuristic negative answer is part of the proof.

Replay from this directory:

    g++ -O3 -std=c++17 repair-frontier-agent38.cpp -o /tmp/frontier38
    for i in 0 1 2 3; do /tmp/frontier38 MINDEG 6 7 $i > /tmp/md67_$i.txt; done
    python repair-frontier-check-agent38.py MINDEG 6 7 /tmp/md67_
    for i in 0 1 2; do /tmp/frontier38 BIG6 5 5 $i > /tmp/bg_$i.txt; done
    python repair-frontier-check-agent38.py BIG6 5 5 /tmp/bg_

Witness-checked results (SHA256 is of the complete text trace):

| Mode | Case | Universe | Nodes | Safe | Cover | Local | SHA256 |
|---|---:|---:|---:|---:|---:|---:|---|
| MINDEG 6 7 | 0 | 88 | 1041 | 0 | 132 | 389 | b5f2dac4d4c0b03c082c80497f256ad3a5327421a9de471b338824734171810a |
| | 1 | 96 | 2543 | 0 | 453 | 819 | a119c8ecbbd628c29afda880aed865efb1f61068ecf38ccc917d319ab4fa4cf7 |
| | 2 | 64 | 37655 | 1643 | 15145 | 2040 | 491524f6d62f4aa64bb1647a6b642345d87c3e17fd6600acb750674ffb087e1d |
| | 3 | 96 | 29485 | 640 | 12170 | 1933 | 9a1a11d797905def7fb9a9438e1381c39d28e403346945b45eb6f39c2b91d303 |
| BIG6 5 5 | 0 | 114 | 7799 | 3819 | 0 | 81 | 5b537ee32cd714a167c234c29e4a4c4659a533bb3ca8cb3869a9d2a24f6677e3 |
| | 1 | 113 | 10359 | 5083 | 2 | 95 | 8e1cb1f3cc4151da204e699d337f4d625c6332e1bb87cf3e4d87f7322089dde1 |
| | 2 | 112 | 11953 | 5863 | 4 | 110 | 96889e39481e6c1cde00a3b6ed086defbd51524812c0829ab50b9057aee9b3be |

## 4. Complete sharp four-deletion cap

EQUI 5 6 (three cases, 111/639/2281 nodes) is checked with SHA256 a6be9a22e65dd6a0840085891ebc070d22da35092c91c52f4eac03126170371a. The three equilateral cases require no additional assumptions beyond alpha=4 and all independent quartets equilateral.

MINDEG 5 6 additionally uses theorem 2 as a prior J<=5 restriction; it is not used in the proof of theorem 2 or theorem 1, so there is no circularity. The first three cases use the original generator; the fourth uses [the optimized generator](repair-frontier-fast-agent38.cpp), which precomputes forbidden triple extension masks and propagates forced exclusions using the anchor set. The new A instruction excludes an undecided v only if its forced inclusion would yield a named target-sized safe deletion R entirely in the original forced set. The checker recomputes every opposite ball on S+v and validates R directly; it does not depend on the heuristic that discovered R.

    g++ -O3 -std=c++17 repair-frontier-fast-agent38.cpp -o /tmp/frontierfast38
    /tmp/frontier38 EQUI 5 6 > /tmp/eq56.txt
    python repair-frontier-check-agent38.py EQUI 5 6 /tmp/eq56.txt
    for i in 0 1 2; do /tmp/frontier38 MINDEG 5 6 $i > /tmp/md56_$i.txt; done
    /tmp/frontierfast38 MINDEG 5 6 3 > /tmp/md56_3.txt
    python repair-frontier-check-agent38.py MINDEG 5 6 /tmp/md56_

All cases passed the exact witness checker:

| Case | Nodes | Safe leaves | Cover leaves | Local leaves | SHA256 |
|---:|---:|---:|---:|---:|---|
|0|2133|44|103|920|aebd17a73223df0570281b882d6f6af1bdf84bed84db088a796cb42227593b69|
|1|6165|58|218|2807|8525bdaeb466c69eff58544a53f3774130f9c841414c6bfb9635c860c98d1c69|
|2|412137|67031|59330|79708|629e032c9c7f7fa52b65f79a3ce6dc61f33131fcf4f7a2a4f71c5e425cfa018e|
|3|94961|6709|8892|31880|1a9e9824787244bd3008d2fd24ce1d2f208011f17b215f28591d136f57c76a72|

There are 515396 non-equilateral and 3031 equilateral branch nodes. All leaves have explicit witnesses. This proves theorem 3.

For theorem 4, suppose rho(S)<=5, tau(S)>=8 and let B be a ball of size at least 8. For A=S minus B, theorem 3 forces rho(A)>=5: otherwise A is covered by six balls, hence S by seven. Thus rho(A)=5, and b>=8>3 rho(A)/2. The earlier large-ball augmentation theorem gives rho(S)>=6, a contradiction.

## Numerical effect

The [refined census wrapper](repair-profile-agent38.py) inherits the previous exact sieve and strengthens the rho lower bound with all four completed theorems. Size 120 stays at zero. At size 121 the frontier shrinks from 526 profiles / 2801 repair tuples to 501/2323 after the first two, 264/1358 after the sharp four-deletion cap, and **247 profiles / 1260 tuples** after the large-ball consequence. Remaining parity counts: 61+60:53, 62+59:52, 63+58:36, 64+57:29, 65+56:24, 66+55:20, 67+54:33. This is a material profile exclusion but does not yet raise the candidate lower bound 121. No verified-count increment.
