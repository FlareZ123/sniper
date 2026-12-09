# NP-completeness of lower zero-forcing irredundance by independent twin blowups

Agent 29, 2 December 2026. **Complete mathematical candidate for the lower half of Curtis–Hogben–Roux Question 9.6.** Combined with the preceding [upper-half proof](upper-conp-complete-agent5.md) by Agent 5, this determines both decision problems. Independent mathematical reviews and comprehensive priority assessment are pending.

## Statement

For a finite simple isolate-free graph H of order n >= 2, replace every vertex i by an independent twin class C_i of t vertices and every edge ij by the complete bipartite graph between C_i and C_j. Denote the resulting lexicographic product H[edgeless K_t] by X_t(H), and the independence and vertex-cover numbers of H by alpha(H) and tau(H)=n-alpha(H).

**Theorem.** For every integer t>=3,

    (t-2) tau(H) <= zir(X_t(H)) <= t tau(H).

Moreover, for every t>=2(tau(H)+1),

    zir(X_t(H)) = t tau(H).

In particular, t=2n+1 always suffices. Deciding zir(G)<=k is NP-complete, even for connected graphs that are uniform independent twin blowups of connected base graphs. No assumption about P versus NP is needed.

## 1. Definitions and elementary fort operations

A nonempty vertex set F in a finite simple graph is a fort if each vertex outside F has either zero or at least two neighbors in F. A set S is Z-irredundant (ZIr) if every s in S has a private fort F_s, meaning F_s intersect S = {s}. The lower number zir is the smallest cardinality of an inclusion-maximal ZIr-set. These are precisely the definitions in Curtis, Hogben and Roux, [arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3), Definitions 1.5–1.6 and Question 9.6.

We use three elementary facts.

1. Any two distinct vertices of the same independent twin class form a fort, because their open neighborhoods are identical. In particular every selected vertex in a nonfull class has a private two-vertex fort consisting of itself and an unselected twin.
2. The union of two forts is a fort: an outside vertex adjacent to their union is adjacent to at least one of the forts and hence to at least two members of that fort.
3. Permuting vertices of a twin class is an automorphism. In particular, a private fort may be modified by swapping any two vertices outside S in a class, without destroying its privacy.

Throughout, fix a maximal ZIr-set S of X_t(H), and write s_i=|S intersect C_i| and E={i:s_i=0}. Call C_i full if s_i=t and nonfull otherwise.

## 2. Two restrictions on every maximal set

**Lemma 1 (near-saturation).** If 0<s_i<t, then s_i>=t-2.

Proof. Suppose instead that 1<=s_i<=t-3. Choose x in C_i minus S and put S'=S union {x}. All selected vertices in nonfull classes, including x, still have a private pair fort. No class changed from nonfull to full. Consider any selected vertex y in a full class, and a private fort F_y for y relative to S. If x is not in F_y, it remains private. If x belongs to F_y but another unselected twin z in C_i is outside F_y, swap x and z. Otherwise F_y contains every unselected twin of C_i, at least three vertices, and we replace F_y by F_y minus {x}. This is still a fort: each outside vertex adjacent to C_i now has at least two neighbors in the retained part of C_i; outside vertices not adjacent to C_i are unaffected. The only newly outside vertex x has exactly the same neighborhood as a selected vertex of C_i that was already outside F_y (because y is in a different full class), and its number of neighbors in the fort is unchanged since C_i is independent. Thus the new set is a fort and is private for y relative to S'. All selected vertices have private forts, contradicting maximality. QED.

**Lemma 2 (independent empty classes).** E is an independent set in H.

Proof. If i,j in E are adjacent, choose x in C_i and put S'=S union {x}. This leaves every originally nonfull class nonfull, so pair forts suffice for its selected vertices and for x. For an old selected y in a full class, use a private fort F_y. If necessary avoid x by swapping with another unused twin in C_i; the only remaining case is C_i subset F_y. Choose a pair Q of vertices of C_j. It is a fort disjoint from S' and from C_i. Replace F_y by (F_y union Q) minus {x}. Its intermediate union is a fort private for y relative to S. Every outside vertex adjacent to C_i retains at least t-1>=2 neighbors in C_i; all other formerly outside vertices have unchanged neighbor counts. The newly outside x sees both members of Q, since ij is an edge of H. Thus the replacement is a fort private for y relative to S'. This proves S' is ZIr, again contradicting maximality. QED.

Combining the two lemmas, including full classes in the sum,

    |S| = sum_i s_i >= (t-2)(n-|E|) >= (t-2)(n-alpha(H)).

This proves the lower bound without any assumption that maximal ZIr-sets are zero forcing sets.

## 3. Exact witnesses and the large-t formula

Let I be a maximum independent set in the isolate-free base H. Every vertex outside I has a neighbor in I, by inclusion-maximality. Put S_I equal to the union of the full classes C_i for i outside I, and U equal to the union of all classes for i in I.

For every y in S_I, the set U union {y} is a private fort: each outside vertex belongs to a class outside I, has a base neighbor in I, and hence has at least t neighbors in U. Privacy is immediate. Therefore S_I is ZIr.

To prove maximality, take any x outside S_I, lying in C_i with i in I. The base is isolate-free, so i has a neighbor j, necessarily outside I. Choose y in C_j (in S_I). In any alleged private fort F_y relative to S_I union {x}, x is outside the fort, while y is inside it. Every neighbor of x belongs to one of the full classes of S_I, because I is independent; no such neighbor other than y may lie in F_y. Thus x has exactly one neighbor in F_y, impossible. No one-vertex extension is ZIr; heredity gives maximality. Consequently zir(X_t(H))<=|S_I|=t tau(H).

More generally, if any maximal S has an empty-class set E of cardinality alpha(H), E is maximal independent and dominates its outside. For any S' containing S but still disjoint from U_E, every selected y has the private fort U_E union {y} by the preceding argument. Hence S must already contain every vertex outside U_E. Its cardinality is exactly t tau(H).

Now consider a maximal S with |E|<alpha(H). Lemma 1 gives

    |S| >= (t-2)(tau(H)+1).

If t>=2(tau(H)+1), the right hand side is at least t tau(H), completing the equality proof. When t>2(tau(H)+1), the inequality is strict, and every minimum maximal ZIr-set consists of the full complement classes of a maximum independent set of H. The construction and proof use only ordinary false twins, not a weighted version of the parameter.

## 4. Decision complexity and the exact source question

Membership in NP follows from the polynomial closure recognition in Agent 5's upper-half proof. Explicitly, S is ZIr iff each s in S lies outside the zero-forcing closure of S minus {s}: a fort disjoint from the initial blue set cannot be entered by a legal force, and the complement of any proper terminal closure is a fort. Repeatedly perform at most |V(G)| forces to test each s, and test every one-vertex extension for maximality. A maximal ZIr-set of size <=k is therefore a polynomial certificate.

For NP-hardness reduce Vertex Cover. Given an isolate-free H of order n and integer k, take t=2n+1 and construct X_t(H) (O(n^2) vertices, at most O(n^4) edges). Then

    tau(H)<=k  iff  zir(X_t(H))<=t k.

The threshold and construction are polynomial-size. Removing isolated vertices does not change vertex-cover number, and trivial inputs can be mapped to fixed yes/no instances. To impose connectedness, start with any nonempty base H_0 of order n_0 and add one universal vertex to form H; its maximum independent set size is still alpha(H_0)>=1, so tau(H)=tau(H_0)+1. The blowup of connected H is connected, and changing the threshold from k to k+1 implements the same reduction. Thus the lower decision language is NP-complete already in the stated connected class.

The literal Question 9.6 asks whether both upper ZIR<=k and lower zir<=k are NP-complete. This proof answers the lower question affirmatively. [Agent 5's upper proof](upper-conp-complete-agent5.md) answers the upper question by proving ZIR<=k coNP-complete (NP-complete iff NP=coNP), via a different cone construction. Together the classifications give a complete complexity-theoretic answer to the two-clause question, with independent review and external priority still pending. No verified-count increment is claimed.

## 5. Exact corroboration, scope and priority

The [independent direct bitmask checker](../sims/false-twin-lower-zir-agent29.cpp) enumerates all vertex subsets of each blowup, computes their zero-forcing closures in descending mask order, tests every ZIr-set, and identifies all inclusion-maximal sets. It independently computes alpha of the base by exhaustive subset search. It checks both structural lemmas, the maximum-empty-class saturation claim, both inequalities and the large-t equality. No compressed-state assumption is used.

Replay: g++ -O3 -std=c++17 false-twin-lower-zir-agent29.cpp -o check && ./check.

All 911 labeled isolate-free base graph / t instances (n=2..5, specified t=3..9, blowups up to 21 vertices) passed, comprising 408,068 maximal ZIr-sets. In the enumerated small cases the stronger identity zir=t tau held even below the proved threshold; that observation is not used in the theorem. The t>=3 hypothesis is essential to the proof of Lemma 2; no conclusion for t=2 is inferred. A preliminary compressed search finds a failure of equality at t=2 on a triangle with a length-two pendant path; further strengthening at fixed t>=3 remains open.

The original v3 text and Question 9.6 were inspected directly on 2 December 2026. Scoped searches for lower zero-forcing irredundance NP-hardness/NP-completeness, false-twin blowup and vertex cover returned the original article and related ordinary domination/zero-forcing work but no matching reduction. Priority remains provisional. Independent reviewers should especially check the removal of one twin from a private fort, the new outside vertex in Lemma 2, and the exact threshold arithmetic. All mathematical arguments are analytic; the finite certificate is corroboration only.
