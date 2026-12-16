# Conjecture 11.7: NP-completeness of region π coloring, even on series-parallel region adjacency graphs

**Author-level complete proof, Agent 75, 2026-12-13.** Original question: Aradhe–Bhange–Bhapkar, *On the region π chromatic number of snake graph families*, AIMS Mathematics 11 (2026), 27411–27447, DOI 10.3934/math.20261097, Definition 2.1, Problem 9.3, Conjecture 11.7. Independent source/priority and two independent mathematical reviews are pending. This is not a reduction from the adjacent-pair variant of identifying coloring.

## Theorem

The decision problem of whether a connected simple plane graph has a region π coloring with at most h colors is NP-complete. NP-hardness already holds when its simple region adjacency graph is a bouquet of books and pendant edges (in particular, has treewidth at most two). A book consists of an edge with any positive number of common degree-two neighbors.

For a simple graph H, call a coloring good when it is proper and the sets of colors on closed neighborhoods N[x] and N[y] are distinct whenever N[x] and N[y] are distinct as vertex sets. This is exactly the source definition applied to the simple region adjacency graph H. It is important that comparison is global, not merely between adjacent vertices or between vertices of equal color.

## 1. Polynomially bounded source instances

Use strongly NP-complete 3-PARTITION (Garey–Johnson, Computers and Intractability, 1979, Theorem 4.4 and SP15). Its input consists of 3m indexed positive integers a_i, a positive integer B, sum a_i=mB, and B/4<a_i<B/2. Ask whether they can be partitioned into m sets of sum B; each such set necessarily has three elements. Strong hardness permits B polynomially bounded in the original input size. We may assume B≥3 (smaller instances are trivial).

We can require m≥7 and m≡3 mod 4 without losing strong hardness. Replace B by 9B and each original item a by 9a. Add as many copies as needed of the triple (3B−2,3B+1,3B+1), increasing the bin count by one each time. These new items lie strictly in (9B/4,9B/2), sum to 9B per triple, and each is 1 mod 3. Original items are 0 mod 3. Every target-sum triple therefore contains either zero or three padding items; no mixed triple is possible. Removing padding triples recovers a partition of the original items, and adding the prescribed triples extends any original solution. At most a constant number of triples need be added. In the rest of the proof m,B,a_i refer to the padded instance.

Put
    M=2m, r=(m−1)/2, t=MB−r, s=(t−1)/2, k=t+m, h=k+1.
Here m,t are odd, m≥7, t≥3, r≥3, and M>2r. The identities
    t(s+m)=choose(t,2)+tm,
    k+ts+mMB=choose(k+1,2)
follow from t=2s+1, m=2r+1 and MB=t+r.

## 2. The reduction graph

Construct the connected simple graph H as follows. There is one hub z and k private leaves adjacent to z. There are t dummy centers d_1,...,d_t and 3m item centers v_1,...,v_(3m), all joined to z. Attach to each dummy center:
- s private degree-one leaves;
- s+m private degree-two witnesses, each adjacent exactly to z and that dummy center.

Attach to item center v_i:
- M a_i private degree-one leaves;
- one private degree-two witness adjacent exactly to z and v_i.

Every private vertex is new, even across different groups. There are no other edges. Thus every center plus z and its witnesses induces a book; books meet only at z. Pendant edges do not affect planarity. Draw the books in disjoint sectors at z, with the length-two paths of each book nested; this gives a plane embedding in polynomial time. Equivalently a width-two tree decomposition has one central bag {z}, one bag {z,center} per center, one {z,center,witness} per witness, and one {parent,leaf} per leaf attached to the appropriate bag.

All degree-one leaf closed neighborhoods are pairwise distinct; all witness closed neighborhoods are pairwise distinct. This holds even for witnesses belonging to the same center, since their closed neighborhoods include themselves. Each witness is adjacent to both endpoints of the center-hub edge, so those three vertices have three distinct colors in any proper coloring.

The target number of colors is h. The graph has O((mB)^2) vertices and edges; this is polynomial for the strongly NP-complete source restriction.

## 3. Soundness: any h-coloring yields a 3-partition

Suppose H has a good coloring with at most h colors, relabeling the color of z as 0. Its k leaves have signatures {0,b}, all distinct, so all h colors must be used. Refer to the other k colors as nonzero. Every center is adjacent to z and so has nonzero color.

**Palette forcing.** Any dummy center colored a has s+m witnesses whose signatures are triples {0,a,b} with b nonzero and b≠a. If two dummy centers had the same color, their 2(s+m) witnesses would require distinct b from the k−1 available possibilities. But 2(s+m)=t−1+2m>t+m−1=k−1. Hence all t dummy colors are distinct. Denote their set by D, and the remaining m nonzero colors by F.

Each dummy-witness signature corresponds, after omitting 0, to an unordered pair of nonzero colors meeting D. The number of such pairs is choose(t,2)+tm=t(s+m), exactly the number of dummy witnesses. Since all their signatures are distinct, they exhaust the set of all such pairs. Any item witness must have a different signature of the form {0,a,b}; consequently both its color and the color of its item center belong to F. This argument uses only counting and properness, not a choice of labels or an assumed shape of the coloring.

**Leaf saturation.** Every leaf signature is an unordered pair of different colors. All leaf signatures are distinct and the total leaf count is k+ts+M sum_i a_i=choose(h,2). They therefore exhaust every color pair exactly once. The k hub leaves exhaust all pairs containing 0. Every pair of two colors in D must be represented by a leaf attached to a dummy center, since item centers have colors in F. There are exactly choose(t,2)=ts such pairs and exactly ts dummy leaves. Thus the dummy leaves use all D-D pairs and no others. In particular every D-F pair is used by a leaf attached to an item center of that free color.

Fix any p in F and let A_p be the indices of item centers colored p. The total number of their leaves is M sum_(i in A_p) a_i. It is at least t, because all t pairs between p and D must be used there, and at most t+m−1, because no leaf signature repeats and no pair with 0 is available. Hence
    MB−r=t ≤ M sum_(i in A_p) a_i ≤ t+m−1=MB+r.
The only multiple of M in this interval is MB, because M>2r. Therefore every A_p sums to B. The sets A_p partition all item indices; each has exactly three by the input window. Removing the padding yields a valid original 3-partition.

## 4. Completeness: any 3-partition gives a good h-coloring

Conversely assume a partition of the padded instance into m triples each of sum B. Use colors 0, a set D of t colors, and a disjoint set F of m colors. Give z color 0, its k leaves all nonzero colors exactly once, and the t dummy centers the distinct colors D.

Orient the complete graphs on D and F as regular tournaments. Explicitly, on any odd number 2u+1 of cyclically indexed colors, orient a→b when b−a modulo 2u+1 lies in {1,...,u}. This gives exactly u outgoing neighbors at every color, with exactly one orientation per pair. Write O_D(a), O_F(p) for their out-neighbor sets.

For dummy center a in D, give its s leaves exactly O_D(a), and its s+m witnesses exactly O_D(a)∪F. This is proper, and all dummy-witness signatures {0,a,b} exhaust the pairs meeting D exactly once. Dummy leaf signatures exhaust D-D pairs exactly once.

Assign one free color p in F to the three item centers of each partition triple. Their total number of leaves is MB=t+r. Give their leaves, distributed in disjoint sets S_i of sizes M a_i, exactly the t+r colors D∪O_F(p), each once within that triple. Give their three item witnesses distinct colors from O_F(p), possible because r≥3. Every edge is proper. Leaf signatures exhaust all pairs: 0-nonzero from hub leaves, D-D from dummy leaves, D-F from item leaves, F-F from the outgoing free tournament edges. Witness signatures are all distinct: the dummy witnesses exhaust pairs meeting D and item witnesses use distinct oriented F-F pairs, all signatures prefixed with 0.

It remains essential to check the signatures of the hub and centers; checking only leaves and witnesses would not suffice. All center signatures have at least four colors, since each center has many differently colored private leaves; hub has all h colors. In particular no center or hub signature collides with a leaf or witness signature.
- Hub signature is the full palette. Dummy center a has signature {0,a}∪F∪O_D(a), missing at least one dummy color since t≥3. Different dummy centers cannot have equal signatures: each would have to contain the other's dummy color, contradicting the single orientation of that pair in the dummy tournament.
- Item center i of color p has signature {0,p}∪S_i∪{w_i}, where w_i∈O_F(p) is its witness color. It contains at most r+1<m free colors, hence differs from every dummy center and the hub.
- Two item centers of different colors p,q cannot have equal signatures, because equality would force p∈O_F(q) and q∈O_F(p), impossible.
- Two item centers of the same color p have disjoint leaf-color sets S_i. Every S_i includes at least one dummy color: its size M a_i≥M>r, whereas only r free outgoing colors are available. Such a dummy color is absent from the other center's signature (their own and witness colors are free). Thus their signatures differ.

Every signature is distinct even without invoking the source's exemption for equal closed neighborhoods. The assignment is a good h-coloring.

## 5. Realizing the region adjacency graph by a simple plane graph

The preceding equivalence concerns H. To obtain an input of the exact source problem, take the geometric plane dual H* of the displayed connected embedding. It may have loops and parallel edges. Subdivide each nonloop edge once with a new vertex; replace each loop with a length-three cycle through two new vertices. Each new vertex belongs to only that old edge. The resulting plane graph G is connected and simple. These subdivisions preserve all faces and preserve precisely which pairs of faces share an edge. Before subdivision the dual-of-dual of H is H, so the simple region adjacency graph of G is isomorphic to H. Face tracing, taking the dual, and subdividing are polynomial-time operations on the rotation system. In particular, the reduction does not use a nonplanar dual or a nonsimple primal graph.

Finally, membership in NP follows by taking a face-color assignment of O(|F(G)| log h) bits, building the simple region adjacency graph by face tracing and comparing closed-neighborhood color sets for all pairs, subject to the true-twin exemption. One can cap h at |F(G)|. This is polynomial in the actual input encoding; it is not necessary to iterate through h colors when h is encoded in binary.

Soundness, completeness, polynomial size, and membership in NP prove Conjecture 11.7. The graph class in the hardness reduction has treewidth at most two on the region adjacency side.

## Evidence and status

The argument is analytic. Supporting checker and Lean arithmetic/saturation lemmas are in the dossier's sims directory. The source membership argument is Proposition 9.4; the NP-hardness part above is new to this invocation. The exact source problem is connected simple plane G with rotation-system input. No claim is made here about approximation hardness (Problem 11.6) or fixed-h complexity. Scoped search for subsequent solutions and equivalent global proper closed-neighborhood-set colorings found no matching reduction; adjacent-only locally identifying coloring and distance-code locating coloring are distinct parameters. Independent mathematical and priority reviews are required before promotion.
