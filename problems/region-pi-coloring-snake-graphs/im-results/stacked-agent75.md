# Problem 11.2: higher stacked snake graphs

Agent 75, 2026-12-13. Author-level complete algorithmic determination, sharp formulas for d=3,4,5 and every fixed d for sufficiently large n, and uniform two-parameter bounds. Source: Aradhe–Bhange–Bhapkar DOI 10.3934/math.20261097, P11.2. The exact general formula uses finite-state transfer powers rather than an elementary binomial expression for all d,n. Independent mathematical, source and scope/priority reviews pending.

## 1. Exact dual model and a capacity bound

In the standard stacked construction, the d regions of one unit lie between d+1 internally disjoint paths joining the two base vertices. Only consecutive regions share edges, and the two extreme regions share an edge with the common exterior. Distinct units meet at base vertices but not along edges. Therefore for d≥3 the simple region adjacency graph is the bouquet H_(n,d) of n cycles of length d+1 sharing one hub z. The graph is connected and triangle-free with no true twins, so all closed neighborhoods must have distinct signatures.

Give the hub color 0 and use k nonzero colors. One petal is a word a_1,...,a_d with nonzero endpoints, adjacent letters different. Its endpoint signatures are {0,a_1,a_2} and {a_(d−1),a_d,0}; interior signatures are the consecutive triple sets. All nd nonhub signatures, each of size two or three, must be distinct, and the hub signature {0}∪{all endpoint colors} must be distinct from all of them.

For d≥4, each petal uses at least two distinct signatures of the form {0,a,b} with a,b distinct nonzero. On the left, if a_2≠0 the endpoint signature has that form. Otherwise its signature is {0,a_1}, and the next vertex's signature {a_1,0,a_3} must have size three to distinguish it. Do the analogous operation on the right. The marked positions are disjoint (1 or 2, and d or d−1). Hence necessarily

    2n ≤ C(k,2).                                             (1)

Also, for all d≥3,

    nd ≤ C(k+1,2)+C(k+1,3).                                  (2)

The total signature bound matters when d grows with n.

## 2. A useful edge-pairing lemma

Every connected simple graph with an even number of edges can have its edges partitioned into pairs sharing a vertex. Choose a rooted spanning tree and orient the nontree edges arbitrarily. Process nonroot tree vertices bottom-up, orienting their parent edges so that each vertex's indegree is even. The root's indegree is then even because the sum of indegrees is the even edge count. Pair incoming edges at each vertex. Each pair is a two-edge path a-b-c of three distinct vertices. Two different pairs cannot use the same set {a,b,c}, since two edge-disjoint two-edge paths cannot both lie in a triangle.

## 3. Exact formula for d=3

The minimum number of colors h is

    h=4 if n=1;
    h=1+max(4,ceil(2 sqrt(n))) if n≥2.

Proof: a petal a,b,c with b nonzero has all three letters distinct (otherwise the two endpoint signatures collide). It uses two distinct zero-containing triples, from pairs ab,bc of nonzero colors, and one nonzero triple. A petal a,0,c with b=0 must have a≠c; it uses two zero-containing pair signatures {0,a},{0,c} and one zero-containing triple {0,a,c}. Write A and B for the numbers of these two types. Global uniqueness implies

    2A+B≤C(k,2),   2B≤k,
    n=A+B≤floor(k²/4).

For k=2 even one petal is impossible: only the second type is possible, and its middle signature equals the hub's. For k=3 and n=2 the bounds force one of each type, consuming all three nonzero pairs. If the second type uses pair ac, the first must use path a-b-c through the third color, so the hub signature {0,a,c} again collides with the second type's middle. A single first-type petal with k=3 works.

For every k≥4, choose a matching of floor(k/2) edges in K_k. Make each matching edge ac a second-type word a,0,c. The remaining graph K_k minus this matching is connected and has even edge count. Apply the pairing lemma, using each pair a-b-c as a first-type word a,b,c. All zero-containing triples are distinct by disjoint edges, zero-containing pairs are distinct by the matching, and nonzero triples are distinct by the pairing lemma. There are floor(k²/4) petals in all. For any 2≤n≤floor(k²/4), choose a subcollection of n containing at least two matching petals. The hub sees at least four distinct nonzero endpoints, so its signature has size at least five and is new. This proves both inequalities and all asserted cases.

## 4. Exact formulas for d=4 and d=5

Define k_0(n)=min{k:C(k,2)≥2n}. Then

    d=4: h=5 if n=1, and h=k_0(n)+1 if n≥2;
    d=5: h=k_0(n)+1 for every n≥1.

The lower bound except the d=4,n=1 exception is (1). That exception is the cycle C5, which needs five colors by the maximality characterization (or its single-pair obstruction proof).

For k=k_0(n), remove one edge from K_k if necessary to make its edge count even, then apply the pairing lemma. This gives floor(C(k,2)/2)≥n pairs.

For d=4 and n≥2, use n of the pairs a-b-c as words a,b,c,b. The signatures are {0,a,b}, {a,b,c}, {b,c}, {0,b,c}, all distinct across the petals by edge disjointness and the lemma. The hub sees the distinct first endpoint edges ab, hence at least three nonzero colors, and its signature of size at least four cannot collide.

For d=5 use a-b-c as the word b,a,b,c,b. Its signatures are {0,a,b}, {a,b}, {a,b,c}, {b,c}, {0,b,c}. Again all nonhub signatures are distinct. For n=1 use any pair, with hub signature {0,b} new. For n=2, k=4; choose pairs 3-1-4 and 3-2-4 (distinct edges), with hub {0,1,2} not used. For n≥3 choose at least three different centers b among the n pairs. This is possible: the set of all pair centers is a vertex cover of K_k minus at most one edge, so has size at least k−2≥3 for k≥5. When k=4 and n=3, all six edges are used and each center can take at most one pair, so three centers exist. Then the hub has signature size at least four. This completes the exact formulas.

## 5. Eventual exact formula for every fixed d≥6

For every fixed integer d≥6, if k=k_0(n) is sufficiently large then

    h=k_0(n)+1.

An explicit sufficient condition is k≥max(d−1,10,32 C_d), where C_d=2304(d−2)^2. The threshold is deliberately conservative.

Take n edge-disjoint pairs a-b-c from the same pairing of K_k minus at most one edge, and use words

    a,b,x_1,...,x_r,c,b,    r=d−4≥2.

In each petal independently choose the ordered x's uniformly without replacement from the k−3 colors other than its fixed a,b,c. Properness holds; the two endpoint signatures correspond to pairs ab,bc and are distinct over all petals. Every interior signature is a 3-set of nonzero colors. Within one petal these are distinct: all x's differ and occur once, the first and last triples have distinct single x's, and the only possible coincident two-x subsets at opposite boundaries occur when r=2, where the extra fixed symbols are b and c, distinct. Pure x triples have distinct consecutive positions.

For two different petals, any two interior windows have fixed-color subsets F_i,F_j of size at most two. If both have size two, their fixed subsets are endpoint edges of their respective pairs, hence are different. Therefore |F_i∩F_j|≤1. For a specified 3-set S containing F_i the probability a window equals S is at most 48/k^(3−|F_i|): its remaining at most three positions are a uniform ordered sample from k−3 choices, and for k≥10 the falling factorial denominators are at least (k/2)^s and the numerator at most 3!. The number of possible common sets is at most k^(3−|F_i∪F_j|) if the union has size at most three (otherwise equality is impossible). Independence across petals gives probability at most

    2304/k^(3−|F_i∩F_j|)

for equality of the two windows. Let B_ij denote any interior collision between petals i,j. Its probability is bounded by p_ij=C_d/k² if their fixed a,b,c sets intersect, and by C_d/k³ otherwise.

Each nonzero color occurs in the fixed set of at most k−1 petals, since each such petal uses a distinct incident pair edge. Thus each petal shares a fixed color with at most 3(k−1) others. Also n≤k²/4. It follows that for each i,

    Σ_(j≠i) p_ij < 4C_d/k.

The events B_ij have a dependency graph linking pairs sharing a petal, because distinct petals' choices are independent. Set x_ij=2p_ij. For any event the sum of x-values over its dependencies is at most 16C_d/k≤1/2. Hence their product of (1−x) is at least 1−Σx≥1/2, and

    P(B_ij)≤p_ij≤x_ij ∏_(dependent events)(1−x).

The asymmetric Lovász local lemma gives a simultaneous avoidance. The hub sees at least three nonzero endpoint colors (n≥2 and first endpoint edges ab are distinct), so its signature is new. We have attained (1), proving the eventual exact formula. In particular for every fixed d≥4, h=2 sqrt(n)+O(1); for d=3 the same leading constant holds. The d-fold clique-hub rate from the source is therefore incorrect for the stacked construction when d≥3.

## 6. Uniform two-parameter constructive bound

For arbitrary n≥1,d≥6 let

    r=d−4, q=max(2,ceil(sqrt(n)),ceil(cuberoot(nr))).

Then there is a deterministic polynomial-time coloring with at most 8q+1 colors. Combined with (1),(2),

    χπ(H_(n,d)) = Θ(max(sqrt(n),(nd)^(1/3)))

uniformly in both parameters, and the algorithm is a factor at most 9 approximation (q≤h).

Take a de Bruijn word of order 3 on q symbols (Euler circuit on ordered pairs as in the tree approximation manuscript), divide the first nr≤q³ digits into disjoint segments of length r. Color the inner positions with digits together with their global word-position residue mod 4, using four disjoint palettes of size q. Thus every pure inner triple is distinct and the unordered pair of consecutive inner colors determines its order.

For every segment, add two positions at each end, in separate palettes A,B (left) and C,D (right), each of size q. Group segments by their ordered first two inner colors. Every group has size at most q because the corresponding digit pair occurs at most q times in the de Bruijn word. Assign the B colors group by group in consecutive cyclic order, carrying the offset from group to group. Within each group B colors differ, and each B color occurs at most ceil(n/q)≤q times globally. Then assign distinct A colors within each B-color class. This makes all AB pairs distinct. Similarly use the last two inner colors to assign C and then D, making all CD pairs distinct and C distinct within each ending-pair group.

The word is A,B,(inner segment),C,D. Properness follows from disjoint palettes and inner residues. Endpoint signatures {0,A,B},{0,C,D} are distinguished by AB and CD pairs. The next signatures {A,B,X},{Y,C,D} are likewise unique. At the first inner position the signature {B,X_1,X_2} is unique by the ordered first pair and its distinct B color, and symmetrically at the last inner position. Pure inner signatures are distinct by the Euler word. These categories cannot collide, as their palette types differ. The hub contains 0 and A,D colors but not B,C, so cannot collide with either endpoint signature; no other signature contains 0. This proves the claimed bound constructively. Since nd≤(h³−h)/6 and 2n≤C(h−1,2), we have q≤h. The explicit formulas cover d=3,4,5, so all higher stacked snakes admit a constant-factor approximation (companion to P11.6).

## 7. Exact finite-state formula for all n,d

For completeness the following explicit transfer-power formula determines the exact value at every finite pair n,d, including all small cases below the eventual threshold. It is not a brute-force search over colorings of the entire graph, and its state space depends only on the proposed color budget, not on n or d.

For k≥1 let U be the set of all 2- and 3-subsets of {0,...,k}. Define a finite Boolean semiring R whose elements are collections of pairs (S,E), with S⊆U and E⊆{1,...,k}. Addition is union. Multiplication forms all pairs (S∪S', E∪E') from the two collections with S∩S'=∅; if there is an overlap, that product term is discarded. The zero is the empty collection and the unit is { (∅,∅) }. This is associative and distributive by the pairwise-disjointness condition and ordinary union, and records signature masks and endpoint-color masks.

Index a square matrix M by ordered pairs (a,b) of distinct colors in {0,...,k}. Its entry from (a,b) to (b,c) for c≠b is the singleton { ({ {a,b,c} }, ∅) }, and all other entries are zero. Here {a,b,c} means a set, of size 2 or 3. Define a row u with entry {(∅,{a})} at (0,a), a nonzero, and zero otherwise; define a column v with entry {(∅,{a})} at (a,0), a nonzero, and zero otherwise. Form in this semiring

    P = u M^d v,    Q = P^n.

Then exactly

    h = 1 + min { k≥1 : ∃(S,E)∈Q with {0}∪E ∉ S }.         (3)

The test uses only finite matrix powers, set unions and disjointness, with explicit U and indices. Proof: a d-transition walk from (0,a_1) to (a_d,0) encodes precisely a proper petal word, each transition contributing its corresponding nonhub signature. Multiplication discards precisely repeated signatures; u and v record the two endpoint colors. Thus P records exactly the feasible petal masks and endpoint sets. P^n records exactly all n-petal choices with distinct nonhub signatures. The hub signature is precisely {0}∪E, so the displayed final test is necessary and sufficient. Relabeling the hub as 0 loses no colorings. A valid coloring using distinct colors always exists, so the minimum is well-defined.

The number of possible pair states is 2^(|U|+k)=2^O(k³). Semiring operations by explicit state union and disjoint-pair products therefore take 2^O(k³) time, and binary powers use O(log d+log n) multiplications (times a polynomial in the matrix dimension). In particular the feasibility test is fixed-parameter tractable in k on succinctly encoded n,d, and gives a non-geometric exact formula for every stack size. This is an algorithmic answer; the simpler elementary closed forms and sharp asymptotic formula are given above.

## Diagnostics

[sims/stacked_agent75.py](../sims/stacked_agent75.py) passed 1,500 explicit formula constructions (n=1,...,500 for each d=3,4,5), 56 uniform-palette instances up to n=300 and d=100, and 36 small exact transfer-state diagnostics. The direct sparse state iteration in the code implements the same semiring recurrence without binary powering; analytic proofs, not these tests, establish the general formulas. Independent review requested.
