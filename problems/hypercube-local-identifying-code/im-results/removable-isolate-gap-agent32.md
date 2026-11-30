# The exact two-anchor isolate-repair gap

Agent 32, 30 November 2026. **Candidate partial theorem.** For a same-parity subset S of a binary hypercube with distance-two independence number at most two, its minimum open-ball cover is no larger than its maximum safe deletion set, with exactly one exception: the distance-two graph of S is a five-cycle. That exception has five words, cover number three and safe deletion number two.

This strengthens the repair inequality for local identifying codes and excludes further Q10 profiles. The proof is entirely analytic. It does not settle the Q10 optimum or assert external novelty or independent persistent-identity verification.

## 1. Safe deletion and the stronger repair inequality

Let n>=1 and S be contained in one parity class of Q_n. For an opposite-parity vertex y put J_y=N(y) intersect S. Call R subset S **safe** if no J_y with |J_y|>=2 is contained in R. Write rho(S) for the largest size of a safe set, tau(S) for the minimum number of opposite-parity open balls covering S, and alpha(S) for the independence number of the graph joining pairs in S at distance two. All three are zero for the empty set.

Every distance-two independent set is safe, so rho>=alpha. Safety is monotone under enlarging S while keeping R fixed: every newly added word is retained and cannot create an uncovered neighborhood.

Suppose S is one parity class of isolated words of a local identifying code C. An opposite vertex y having exactly one S-neighbor x has another C-neighbor outside S: x is isolated, so y is not a codeword, while local identification requires I_C(y) to differ from I_C(x)={x}. If y has at least two S-neighbors, a safe deletion retains one. Thus deleting R does not change the open-neighborhood coverage on the opposite parity.

For parity sizes a,b, isolate sets S_P,S_Q, and any ordinary radius-one covering lower bound K for Q_(n-1), this gives

    a + tau(S_Q) - rho(S_P) >= K,
    b + tau(S_P) - rho(S_Q) >= K.                  (1)

Indeed, delete a maximum safe set and cover the isolate holes on the other parity by tau new centers. Deleting a fixed coordinate identifies opposite-parity open adjacency in Q_n with closed radius-one adjacency in Q_(n-1). The two inequalities construct separate covers; they do not require simultaneous deletions to remain an identifying code.

## 2. Elementary geometry

Words below are coordinate subsets; addition means symmetric difference. A string such as 1345 denotes the subset {1,3,4,5}.

A same-parity distance-two clique is covered by one ball unless it is a four-word tetrahedron. To see this, translate a word to zero. The other supports are pairwise-intersecting two-sets. They have a common coordinate, or they are the three pairs on three coordinates. A full tetrahedron is a translate of {0,12,13,23}; any three of its words share a ball, and it needs at most two balls.

Every ball meeting a tetrahedron in at least two words meets it in exactly three. Consequently any two tetrahedron words can be deleted safely. If a third word is at distance at least four from both deleted words, adding it to the deletion remains safe.

For two words x,z at distance two there are exactly two common open neighbors. A proposed deletion is safe if every common neighbor of any pair of its words has a retained S-neighbor. This is equivalent to the definition because every forbidden neighborhood of size at least two contains a pair.

Choose a maximum independent anchor pair a,b when alpha(S)=2. Every word is within distance two of an anchor. The private classes P_a,P_b, including their anchors, are cliques; otherwise two nonadjacent private words and the other anchor form an independent triple. The remaining class U consists of shared words. If d(a,b)>=6 then U is empty. If d(a,b)=4, translate a to zero and write b=D for a four-coordinate set D; U consists of two-subsets of D.

These facts imply tau<=4. With no shared class, cover both private cliques by at most two balls each. At distance four, U costs at most two balls. If P_a is tetrahedral, at most one of its three varying coordinates lies in D, so it has a word x whose pair support avoids D. This x is nonadjacent to all shared words, forcing U to be a clique and reducing its cost to one. If both private classes are tetrahedral, choose such an x at each anchor; those two words and any shared word would be independent, so U is empty. The total is always at most four.

## 3. Four balls force at least four safe deletions

**Lemma.** If alpha(S)=2 and tau(S)=4, then rho(S)>=4.

### 3.1 An exceptional private class

If the anchors are at distance at least six, a four-ball set must have both private classes tetrahedral. If their distance is four and P_a is tetrahedral, the word x above is at distance six from b. It is therefore nonadjacent to every word in S minus P_a, all of which are within distance two of b. Independence number two forces S minus P_a to be a clique. If it were ordinary, the total cover would use at most three balls. Thus again S is the disjoint union of two tetrahedra.

If a word of the first tetrahedron were adjacent to a word of the second, cover that pair by one ball and the remaining three words of each tetrahedron by one ball each. This would give a three-ball cover. Hence there are no cross-adjacent pairs. Delete any two words from each tetrahedron. Each pair is protected by retained tetrahedron words, and no ball meets both deleted pairs. This is a safe set of size four.

### 3.2 Ordinary private classes

Both private classes are now covered by one ball. The anchors must have distance four, and U must be nonclique; otherwise three balls suffice. Thus U contains a complementary pair of two-subsets of D.

Each private class has at least three words. For P_a={0}, or P_a={0,c+i} with i in D and c outside D, the unit center i covers the private class and all shared pairs through i, while D minus {i} covers every remaining shared pair; add the ball for P_b. If the private pair has both coordinates outside D, it is nonadjacent to the complementary pair in U, contradicting alpha=2.

An ordinary private class of at least three words has a unique common center. Write

    P_a={0} union {c+i:i in I},
    P_b={D} union {D minus {j} plus {d}:j in J},

with |I|,|J|>=2. The centers c,d are outside D. A center inside D would cover all shared pairs through that coordinate, leaving a triangle of shared pairs coverable by a second ball and hence giving a three-ball cover. Also I,J are contained in D: a private pair using two outside coordinates would be nonadjacent to the complementary shared pair.

If c and d differ, every nonanchor private word on one side is nonadjacent to every nonanchor private word on the other. For u in U, the word c+i is adjacent to u precisely when i belongs to u, and D minus {j} plus {d} is adjacent to u precisely when j does not belong to u. Avoiding an independent triple therefore forces

    u intersects J  implies I is contained in u.

Consequently U is contained in the two possible words I (when |I|=2) and D minus J (when |J|=2). As U is nonclique, I=J has size two and both complementary words occur. This eight-word configuration has a three-ball cover: c+I covers the two nonanchor P_a words and I; D+d covers P_b; a unit coordinate in D minus I covers 0 and D minus I. Contradiction.

Thus c=d. If i belongs to I intersect J, delete

    R={0,D,c+i,c+(D minus {i})}.

The two extra words are nonadjacent. The pair 0,c+i has its two common centers protected by another P_a word and a shared word containing i. The pair D,c+(D minus {i}) is protected by another P_b word and a shared word not containing i. Both shared protectors exist because U contains a complementary pair. All other pairs in R are nonadjacent. Hence R is safe.

If I and J are disjoint, they partition D into two pairs. If U contains a cross-pair u={i,k}, with i in I and k in J, let j be the other member of J and delete

    R={0,D,c+i,c+(D minus {j})}.

For the pair at anchor 0, the common centers c and i retain the other P_a leaf and u. For the pair at D, the common centers D+c and D minus {j} retain the other P_b leaf and u. The two extra deleted words are adjacent; their common centers c+I and c+u retain the other P_a leaf and u. Thus this four-set is safe.

Finally, if U contains no cross-pair then U is contained in {I,J}. The center c+I covers all four nonanchor private words and the word I. Two further balls cover {0,D,J}. This gives a three-ball cover, again impossible. The lemma follows.

## 4. Positive gap forces a five-cycle

**Theorem.** If alpha(S)<=2, then tau(S)<=rho(S), unless the distance-two graph on S is a five-cycle. In that exceptional case tau=3 and rho=2.

For alpha<=1, an ordinary clique has tau<=1<=rho, while a tetrahedron has tau<=2<=rho. For alpha=2, Section 2 gives tau<=4 and Section 3 handles tau=4. A positive gap can therefore only have tau=3 and rho=2.

### 4.1 Every private class has at most two words

Under tau=3,rho=2, no anchor private class is tetrahedral: deleting two tetrahedron words and the other anchor gives a safe triple. Moreover every nonadjacent pair of S has distance exactly four. If some pair had distance at least six, its shared class would be empty, and its two ordinary private classes would give a two-ball cover. In particular S has diameter at most four.

Take anchors 0,D. Suppose P_a has at least three words, so P_a={0} union {c+i:i in I}, |I|>=2.

If c belongs to D, every i in I is outside D because these words are private. Every word y of P_b other than D has the form D minus {d} plus {e}, where d is in D and e is outside D; the diameter bound excludes a pair of outside changes. Put U'={u in U:c not in u}. Each u in U' is nonadjacent to every nonanchor P_a word. If u were nonadjacent to y, then d belongs to u. Choosing i in I different from e makes c+i nonadjacent to y as well, producing an independent triple. Hence every u in U' is adjacent to all of P_b. The words of U' are two-subsets of the three-set D minus {c}, so they form a clique. Therefore B=P_b union U' is a clique. If B is ordinary, its ball together with the ball centered at c covers S. If B is tetrahedral, it contains a shared word u because P_b is ordinary. Delete D,u and any c+i. The tetrahedron pair D,u is protected, while c+i is nonadjacent to both. This is a safe triple. Both possibilities contradict the assumptions.

If c is outside D, then I is contained in D by the diameter bound. If a shared word u contains i in I, delete 0,c+i,D: the common centers c and i retain another P_a word and u, while D is nonadjacent to the pair. Thus rho=2 forces every shared word to avoid I. As tau=3 requires U nonempty, we must have |I|=2 and U={u}, with u=D minus I. Let B=P_b union {u}. If B is an ordinary clique, two balls cover S. If B is tetrahedral, deleting D,u and either nonanchor P_a word gives a safe triple. Otherwise some y=D minus {d} plus {e} in P_b is nonadjacent to u; thus d belongs to u. The word u is also nonadjacent to each c+i. Avoiding an independent triple forces e=c. Writing I={i,j}, delete c+i,c+j,D. The pair c+i,c+j has common centers c and c+I, which retain 0 and y respectively; D is nonadjacent to both. This is another safe triple.

Consequently every private class has at most two words.

### 4.2 The only terminal configuration

There must be one extra private word at each anchor. With no extra private word on one side, two complementary odd centers inside the four-cube cover every shared word, both anchors, and the extra private word on the other side. Write the two extras as

    x={c,i},   y=(D minus {j}) union {e},

where c,e are outside D and i,j are in D. If i=j, the centers i and D minus {i} give a two-ball cover. Thus i differs from j.

The centers i and D minus {j} cover both private classes and every shared word except those containing j and avoiding i. At least one such shared word u={j,k} must occur. It is nonadjacent to both x and y. Hence x,y must be adjacent; this forces c=e. With l the fourth coordinate of D, the five words

    0, {c,i}, {c,i,k,l}, D, {j,k}

form an induced five-cycle in that order.

No further shared word is possible when rho=2. Normalize i,j,k,l,c to coordinates 1,2,3,4,5. The base set is {0,1234,15,1345,23}. For each of the five other possible shared words, the table supplies a safe triple. The last column lists every common center of an adjacent pair in the deleted triple, together with a retained neighbor protecting that center. All other pairs in the triple are nonadjacent.

| Added word | Safe triple R | Common center -> retained neighbor |
|---|---|---|
| 12 | {0,1345,12} | 1 -> 15; 2 -> 23 |
| 13 | {0,1234,13} | 1 -> 15; 3 -> 23; 123 -> 23; 134 -> 1345 |
| 14 | {15,23,14} | 1 -> 0; 145 -> 1345 |
| 24 | {15,23,24} | 2 -> 0; 234 -> 1234 |
| 34 | {1234,15,34} | 134 -> 1345; 234 -> 23 |

Safety persists if more words are added. Thus S consists exactly of the five-cycle.

Conversely, for a five-cycle in the distance-two graph, every opposite-parity ball meets S in at most two words. Three balls are necessary by cardinality and sufficient by a matching plus a singleton. Every edge supplies a two-word neighborhood, so safe sets are exactly independent sets of the five-cycle and rho=2. This proves the theorem.

## 5. Q10 consequences and exact census

Use the previously established covering input K(9,1)>=62 in (1). Its source and exact scope are recorded in [the isolate-repair theorem](isolate-repair-agent17.md). At independence number at most two, a positive repair gap is possible only for an exact five-cycle of isolates. Each of its five distance-two edges has exactly two common opposite neighbors, and no ball contains three words. Thus exactly ten opposite vertices have at least two isolate neighbors. The necessary overlap is

    O >= n|S| - M(S) = 5n - 10.

For n=10 this gives O>=40. Indeed, a vertex with one isolate neighbor requires another component and contributes at least one overlap; a vertex with j>=2 isolate neighbors contributes at least j-1. Summing gives n|S|-M(S).

If both isolate sets have independence number at most two, their total repair gap is at most two. Every Q10 local identifying code with that property therefore has at least 122 words. If neither isolate set is a five-cycle, its size is at least 124. A 120- or 121-word code must have an independent triple of isolates on at least one parity.

The [exact profile refinement](removable-profile-sieve-agent32.py) imports Agent 17's census and adds [the sharp six-ball theorem at alpha<=3](sharp-three-anchor-cover-agent32.md). It enumerates actual possible tau values up to their rigorous upper bounds and applies rho>=alpha and the exact classification proved here. It also applies [the large-ball augmentation rule](radius-two-and-large-ball-repair-agent32.md): J>=5 and tau>=5 force rho>=4. The only permissible positive gap at alpha=2 has |S|=5,tau=3,rho=2 and requires Omax>=5n-10.

| Candidate Q10 size | Profiles after sharp cover caps | Repair tuples after sharp cover caps | Profiles after safe-deletion refinement | Repair tuples after safe-deletion refinement |
|---|---:|---:|---:|---:|
| 119 | 0 | 0 | 0 | 0 |
| 120 | 242 | 860 | 104 | 342 |
| 121 | 1706 | 12836 | 922 | 7736 |

The exact-C5 classification alone leaves 145 profiles / 489 tuples at size 120 and 1424 / 11002 at size 121; the displayed final columns also include the large-ball rule. The final column also uses the companion's universal implication tau>=5 => rho>=4 and its large-ball augmentation rules (threshold seven in general, six at alpha<=3); the former depends on two exact finite certificates. Earlier stages retained 126 profiles / 407 tuples at size 120 and 1300 / 10126 at size 121 before these last two rules.

These are necessary constraints; the surviving profiles are not asserted realizable. The script prints a JSON summary with parity counts and checks the displayed totals. No floating arithmetic, optimizer, or exhaustive graph search is used in this census.

The [successor theorem](unrestricted-three-anchor-repair-agent32.md) establishes the unrestricted alpha<=3 repair gap at most one and the exact two-anchor four-ball refinement (two separated tetrahedra, or a five-dimensional face with s>=11 and rho=s-4). The general alpha>=4 repair gap and remaining Q10 profiles are unresolved. The current sieve has 7287 size-121 repair tuples; the preceding table records the historical stage. These partial theorems do not increment the complete-original-solution count.
