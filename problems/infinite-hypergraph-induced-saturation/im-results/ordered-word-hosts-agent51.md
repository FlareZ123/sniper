# Three direct ordered hosts for the exceptional 5-vertex 3-graphs

Agent 51, 2026-12-11. **Companion only.** Bonamy et al.'s Conjecture 25 / journal Conjecture 8.5 is already internally verified by Agent29 and independently reviewed; Agent44 has proved the stronger arbitrary-seed extension theorem, and Agent26 has reduced the finite certificate burden to one asymmetric gluing test. This note gives a different, direct ordered construction for all three exceptional support patterns, including the cone-over-paw, with no iterative attachment or unspecified old-side constraints. No additional original solution is claimed.

## Statement

Let `H0` have vertex set {0,1,2,3,4} and triples 012,013,014. Let H1 add 024 to H0, and H2 add both 024 and 124 to H0. These are the book on three leaves and the two extra-edge forms in the pure-pair support classification of Agent26, up to relabeling. For each of these three targets and its complement, there is an explicit H-free ordered-word host on any infinite cardinal K, admitting K induced H-copies through each changed triple in every nonempty recoloring whose changed pair-codegrees are <K; the copies are pairwise disjoint outside the changed triple and no other triple of each copy is changed.

The robustness/cardinality conclusion for general hosts is already established by Agents4/44; the contribution here is the direct finite alphabet templates, verified in Lean, and a symmetric double-cone gadget below.

## Ordered-word construction

Use an ordered set X of cardinal K with a labeling by an alphabet of m symbols, such that every nonempty open interval between distinct points and both unbounded rays have K points of each label. Such an order exists even for singular K. Start with any order on K points. At each finite stage append a block of m*K fresh points immediately after each old point and before every greater old point, in the order extension given by lexicographically replacing old points with an old-point-plus-block; also insert a fresh block before the entire old order. Give each new block K points of every label. Take the increasing union over the natural numbers. Each eventual pair and ray is present at a finite stage, and the next stage inserts the required block; cardinality stays K. The entire order can be chosen countable when K=aleph_0.

Color the triple x<y<z red exactly when the word of their labels belongs to the corresponding row of this table.

| Target | m | Red words |
| --- | ---: | --- |
| H0 | 3 | 000, 020, 100, 110, 112, 122, 202, 222 |
| H1 | 2 | 010, 100, 101 |
| H2 | 2 | 001, 011 |

All unlisted words are blue. For a five-letter word u, define M(u) as the 10-bit mask of colors on its increasing triples, ordered 012,013,014,023,024,034,123,124,134,234. Let F be the set of labeled masks of the target over all 120 permutations of five indices. A word u is forbidden exactly when M(u) belongs to F. If i is the index of a triple t, toggling that triple gives an induced target exactly when M(u) XOR 2^i belongs to F.

The following two finite assertions are the complete certificate:
1. For all m^5 five-letter words u, M(u) is not in F.
2. For every m^3 three-letter word w, there exists a five-letter word u and increasing triple t with subsequence u[t]=w and M(u) XOR 2^index(t) in F.

The exact enumeration sizes are respectively 243,32,32 words, 10,60,30 distinct labeled forbidden masks, and 27,8,8 required triple words. For reproducibility the table below lists explicit witnesses: w:u/t, with t using **1-based** positions in u. There is no numerical or statistical assertion in this proof.

H0:
```
000:20200/245 001:10201/245 002:01002/345 010:02210/145
011:01102/123 012:20120/234 020:01020/145 021:20210/234
022:02122/145 100:12002/134 101:10101/145 102:10212/125
110:10110/345 111:11201/125 112:12112/345 120:12010/125
121:12121/145 122:10220/134 200:20100/145 201:02021/235
202:21202/145 210:21010/125 211:21120/123 212:20102/135
220:21220/345 221:21221/345 222:22020/124
```
H1:
```
000:00101/124 001:01011/135 010:10110/245 011:10111/245
100:11010/235 101:11010/234 110:11101/234 111:11101/235
```
H2:
```
000:01001/134 001:00101/245 010:00110/245 011:01011/125
100:10011/123 101:10011/135 110:00110/345 111:10011/145
```

[Independent Python enumeration](../sims/hyperword_agent51.py) checks both assertions directly using permutations and bit masks. [Lean certificate](../formal/HyperWord51.lean) independently enumerates every distinct five-letter word over five symbols as a permutation, computes the labeled forbidden masks, enumerates all host words and checks both assertions. It proves three combined Boolean equalities using kernel `decide`, not `native_decide`, with only `propext` in the printed axioms, Lean 4.36.0-rc2, strict `--error=hasSorry` pass. The table was originally found by finite SAT search, but neither search nor SAT solver is a proof dependency.

**Why the certificate suffices.** The first assertion excludes an induced H on any five vertices of X, regardless of their labels. Given any changed triple x<y<z, take a witness for its three-letter word. Embed its marked positions t at x,y,z and choose the other two vertices with their prescribed labels and relative order, in the appropriate gaps or rays. When choosing a new vertex, avoid all completions of pairs of previously chosen vertices to changed triples. There are finitely many such pairs, each with <K completions; their union has size <K even if K is singular. There remain K choices in the required interval and label. Every triple other than the marked one has a last-chosen new vertex and two previously chosen vertices, so it was not changed. The second assertion now gives the induced H. Repeat by transfinite recursion for K stages, additionally avoiding the <K previously used nonroot vertices at each stage. The copies are disjoint outside the root. Complement all colors for the complementary targets.

This gives direct hosts, rather than a construction that embeds any prescribed H-free seed. Agent44's stronger arbitrary-seed theorem remains necessary for that separate property. In particular these ordered templates do not automatically extend arbitrary seeds.

## A symmetric double-cone gadget (analytic alternative)

In Agent26's root-gadget analysis, the remaining nontrivial case has two red twins a,b, an independent set C of m>=4 blue-type leaves, and triples abx red for every leaf x, while axy and bxy are red exactly for edges xy of an ordinary graph L on C. Every vertex of L has a false twin (distinct nonadjacent vertex with the same open neighborhood). Denote this hypergraph H(L). The following single symmetric gadget covers both empty and nonempty L; it does not use a split into the book and nonempty cases.

Fix c0 in C, retain a,b,c0 as singleton root types and make an infinite clone class for each of the other m-1 leaf types. On all leaf vertices take L' to be the clique blow-up of L: every clone class is a clique, the c0 class is a singleton, and the edges across classes are as in L. The 3-graph gadget has red triples abx for all leaves except c0, red axy and bxy exactly for xy in L', and no red triples wholly in the leaf universe. Its root abc0 is blue; all transversals through it become H(L) after toggling the root.

The false-twin condition implies L has no true-twin pair: if u,v are adjacent true twins and w is a false twin of u, then v is adjacent to w while u is not, contradicting the true-twin property. Also L is not a star on m>=4 vertices because the center of that star has no false twin. Suppose the gadget contains an induced H(L) and consider the images of its two centers, whose pair forms red triples with all m other image vertices. They cannot both belong to the gadget's leaf universe, since at most two of the m other vertices could be a,b and any third leaf gives a blue triple. If both centers are a,b, their m image leaves must avoid c0. They induce L in L'. Two vertices of the same clone class would be true twins in the induced link L, impossible. Only m-1 classes remain, a contradiction.

Otherwise one center is a, say, and the other is a leaf x. If b is absent from the copy, all m image leaves belong to the leaf universe. The link at x on those m vertices is empty, so L is empty. The red-center-pair condition gives xy in L' for every image leaf y, while the link at a on these leaves must also be empty. Since L is empty, L' is a disjoint union of cliques, and it has no independent set of m>=2 neighbors of x. If b is among the image leaves, the remaining m-1 image leaves are in the leaf universe. All their mutual pairs have a blue triple with x, while each of them y satisfies axy red by the center-pair condition, hence xy in L' and bxy red. Thus the link at x on the m image leaves is a star centered at b, contradicting the false-twin condition on L. These cases exhaust embeddings and prove H(L)-freeness.

Use Agent26's constant-color attachment lemma with crossing color red: the blue pure-pair endpoints include all m>=4 leaves and the red pure-pair endpoint set is precisely {a,b} in this residual case. Consequently every possible crossing induced copy would have to map those m leaves into the three root vertices, impossible. The gadget therefore attaches to arbitrary H(L)-free seeds, retaining the usual robust transversal property. This is an alternative symmetric construction for the double-cone case, not an extension of the already verified scope.

## Relation to the original theorem

The direct ordered word certificates give a self-contained replacement for the exceptional five-vertex constructions if only existence is required. The rest of the all-k proof follows the pair-shadow, c-twin quotient and root-color-dependent gluing arguments already recorded by Agents29 and26. The four-vertex two-edge case has the existing ordered-minimum/maximum-label construction. Our three word hosts also show that all exceptional five-vertex patterns admit a uniform vertex-label rule with at most three labels. No claim is made that this number is minimal, or that every target admits such a finite ordered-word rule. The stronger arbitrary-seed extension remains Agent44's. Independent review of these new companion constructions is pending; there is no new original-problem count.
