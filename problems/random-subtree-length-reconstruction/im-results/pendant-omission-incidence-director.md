# Reconstruction from distinct pendant lengths, even with one duplicated pair

Director, 2026-12-03. Analytic companion to [Agent28's Remark 1.8 proof](remark-1-8-detectability-agent28.md). The full Evans–Lanoue deterministic conjecture remains open; independent reviews and external priority are pending.

## Statement

Let T be a finite reduced positive-real-edge-weight tree with n leaves, no degree-two internal vertex, and W_k the length of the hull of the first k leaves of a uniformly random permutation. If all pendant lengths are distinct, or exactly one pendant length occurs twice and all others occur once, the law of (W_2,...,W_n) identifies T among **all** reduced positive weighted competitors, without imposing any extra hypothesis on the competitor. No distinctness of pair distances or two-leaf omission lengths is required.

For n>=4, much less data suffices. Put L=W_n, A=L-W_(n-1), B=L-W_(n-2). Knowing L, the joint law of (A,B), the conditional first moment of W_2 given (A,B), and (only when there is a duplicated pendant pair) the conditional second moment of W_2 given A suffices. All statements concern exact laws, not sampling estimates. The n=2 case is one edge; n=3 is a star identified by the pendant-length multiset from A.

## 1. Determine the two-omission graph from the law of (A,B)

Let X be the leaf set. For x in X write p_x for its pendant length. Removing x loses only its pendant edge, since every internal edge of a reduced tree has at least two leaves on each side. Thus A is uniform over the pendant multiset, revealing every multiplicity. For x!=y write b_xy for the total length lost by deleting both leaves. Every lost internal edge must have a side whose leaf set is exactly {x,y}. There is at most one such edge: distinct edges with the same split would have a degree-two chain between them. The pairs with such an edge form a matching: two distinct size-two sides that share one leaf give crossing splits (all four intersections of sides nonempty for n>=4), impossible in a tree. Alternatively each size-two side is a binary cherry attached by its sole internal stem. This includes n=4, when opposite size-two sides of one internal edge contribute one stem each, for different omitted pairs.

Consequently
```
b_xy = p_x+p_y+e_xy,
e_xy >= 0, with positive e_xy supported on a matching.
```
Call a pair ordinary if e_xy=0, exceptional otherwise. All stems have positive length.

Group leaves by pendant value p; let c_p be its known multiplicity. Label the singleton leaves by p. In the duplicate case denote the nonsingleton class by D, of pendant length p_D. The observed ordered omission histogram in row p, namely n(n-1) Pr(A=p,B=b), counts ordered pairs (x,y) with p_x=p and b_xy=b. The baseline histogram with no stems is known: for row p and b=p+q it is c_p(c_q-1_{q=p}), and is zero otherwise.

In each singleton row p there is at most one exceptional pair. If it exists, the difference of the observed and baseline histograms consists of exactly one -1 at b_0 and one +1 at b_1>b_0; thus the partner class q=b_0-p and the actual b_1 are determined, even if the new value collides with ordinary values. Singleton-singleton exceptional pairs are learned twice consistently; singleton-D exceptions are learned once, with no need to identify which hidden leaf. In row D subtract the known changes for these singleton-D pairs; the only possible residual difference is -2 at 2p_D and +2 at some b_1>2p_D, identifying an exceptional pair between the two hidden leaves. Thus the law determines the multiset of unordered pairs of classes at each b, including multiplicity. No unknown adjacency is used.

For each b form a graph F_b on pendant classes by collapsing parallel ordinary edges between a singleton and D to one edge. Retain the single loop at D if the two duplicated leaves have omission length b. Its other edges are simple: between singleton classes there is only one possible pair; between D and a singleton an exceptional and an ordinary pair cannot have the same b (strict stem positivity). The graph has two types, ordinary and exceptional. Among singletons at most one ordinary edge (the complementary pendant length b-p) and at most one exceptional edge are incident to each vertex. At D there is at most one ordinary neighbor or ordinary loop and at most two exceptional edges; an exceptional loop consumes both hidden leaves and excludes other exceptions.

## 2. Full-column-rank unsigned incidence

**Lemma.** Each connected component of F_b is a tree or has exactly one cycle, which is odd (a loop is a cycle of length one). Hence its unsigned incidence matrix (a loop contributes 2 in its row) has full column rank.

Proof. A cycle avoiding D must alternate ordinary and exceptional edges. More generally an alternating cycle including D is impossible: sum b over its ordinary edges and over its exceptional edges; the two edge sets cover exactly the same vertices once, but the exceptional sum additionally contains strictly positive stems. Contradiction. Thus if there is no D all components are trees.

With D, any nonloop cycle must contain D. At every other vertex the edges alternate. An even cycle would alternate also at D, impossible by the preceding argument. An odd nonloop cycle must have two edges of the same type at D, necessarily exceptional because D has at most one ordinary distinct neighbor. On such a cycle there is one more exceptional edge than ordinary; subtracting their respective sums of b gives
```
b = 2 p_D + sum_{exceptional edges of the cycle} e > 2 p_D.
```
There are at most two exceptional edges incident to D, so there is at most one such cycle: every other vertex has degree <=2, and the paths leaving the two exceptional edges are forced until they meet or terminate. A loop at D cannot coexist with a nonloop cycle: an ordinary loop has b=2p_D contrary to the displayed inequality, while an exceptional loop uses both hidden leaves and leaves no other exceptional edge at D. These cases prove the structural assertion.

For a tree, successively remove a leaf and solve its edge variable from the leaf row. For an odd-unicyclic graph do the same on attached trees, leaving an odd cycle. On a cycle the homogeneous equations say adjacent edge values are negatives, so odd length forces all zero over the reals; for a loop the equation is twice its variable. Thus every homogeneous solution is zero, proving full column rank. QED.

## 3. Recover the labeled metric on singleton leaves from conditional means

For a subset S of leaves let P(S)=sum_{u<v in S} d(u,v), where d is the leaf metric; put P=P(X), P_x=P(X-{x}), P_xy=P(X-{x,y}). These are unnormalized sums of pair distances, with P and P_x known from the unconditional W_2 mean and conditional mean given A=p_x for singleton x:
```
P = binom(n,2) E[W_2],
P_x = binom(n-1,2) E[W_2 | A=p_x].
```
Conditional on the ordered last two leaves (x,y), the initial pair is uniform on the other n-2 leaves. Therefore for each row p and each observed b the law determines
```
Y_p(b) = n(n-1) binom(n-2,2) E[W_2 1_{A=p,B=b}]
       = sum_{x:p_x=p} sum_{y!=x:b_xy=b} P_xy.
```
These are precisely the unsigned incidence equations of F_b with unknown on each edge the sum of P_xy over the actual unordered pairs represented by that edge. A loop counts its pair twice, consistently with the formula. Existence follows from T; the lemma proves uniqueness. In particular P_xy for each two singleton leaves is recovered even when b_xy collides with other omissions. Inclusion-exclusion then gives exactly
```
d(x,y)=P-P_x-P_y+P_xy.
```
If every pendant is distinct, this recovers the complete leaf metric using first moments only.

## 4. Separate the two hidden leaves

Suppose D={a,b} are the two leaves with the same pendant length, and U is the set of singleton leaves. Let Q(S)=sum_{u<v in S} d(u,v)^2, Q=Q(X), Q_x=Q(X-{x}). These sums are obtained by replacing W_2 with W_2^2 in the preceding unconditional and singleton conditional mean formulas. All d(x,y) for x,y in U are known from section 3.

For each x in U set
```
M_x = P-P_x-sum_{y in U-{x}} d(x,y),
N_x = Q-Q_x-sum_{y in U-{x}} d(x,y)^2.
```
They equal d(x,a)+d(x,b) and d(x,a)^2+d(x,b)^2, so the unordered pair of distances is determined, including ties. In particular its absolute difference is sqrt(2N_x-M_x^2). The distance between the hidden leaves is
```
ell = d(a,b) = P-sum_{x<y in U} d(x,y)-sum_{x in U} M_x.
```
To consistently label the hidden pair, project each x to the path a--b. Write h_x for the distance to the projection and s_x for its coordinate from a. Then
```
h_x=(M_x-ell)/2,
v_x=sqrt(2N_x-M_x^2)/2 = |s_x-ell/2|.
```
For v_x>0 the only remaining choice is the sign of s_x-ell/2. For x,y with v_x,v_y>0, opposite signs hold **if and only if**
```
d(x,y)=h_x+h_y+v_x+v_y.
```
Indeed opposite signs imply distinct projections, so their connecting path traverses the interval between projections. If the signs agree and projections differ, the corresponding length is h_x+h_y+|v_x-v_y|, strictly smaller. If projections coincide, the path length is at most h_x+h_y, also strictly smaller. Thus the signs are recovered relative to any one nonzero v_x; choosing its sign arbitrarily simply exchanges a and b. If every v_x is zero there is no ambiguity. The full metric is now recovered by d(x,a)=h_x+s_x and d(x,b)=h_x+ell-s_x.

The recovered metric uniquely specifies the reduced positive weighted tree. For completeness, with n>=3 its pendant length at x equals half the minimum of d(x,y)+d(x,z)-d(y,z) over distinct other y,z. This is the distance from x to the path y--z, minimized when that path meets the neighbor of x (choose two other branches there). A pair is a cherry exactly when its distance is the sum of its pendant lengths. A reduced tree has a cherry, e.g. choose a deepest internal vertex in a rooting at an internal vertex. Delete one leaf of a cherry and suppress any degree-two vertex. Inductively recover the smaller tree (base two leaves, a segment); reinsert the deleted leaf at the point on the surviving cherry mate's incident segment at its original pendant distance from that mate. Positivity and the distance formula make this unique. The entire procedure used only observable data, so any equal-law competitor has the same pendant multiplicity and recovers the same metric and tree. QED.

## 5. Genuine collisions, diagnostics and remaining frontier

A five-leaf example has two binary cherry centers each joined to a central vertex: first cherry pendants 1 and 3, stem 3; second pendants 1 and 4, stem 2; central leaf pendant 5. Both exceptional pairs have omission loss 7, and the ordinary pair of singleton pendants 3 and 4 also has omission loss 7. The collapsed graph at b=7 is the triangle D--3--4--D (the graph may also have disjoint ordinary edges). Thus the odd-cycle argument is necessary; simply assuming distinct omission losses would miss it. In this example pair distances repeat: the first pendant-1 leaf has distance 9 to the central leaf, and the pendant-3 leaf has distance 9 to the second pendant-1 leaf. For distinct pendants, a five-leaf example with cherries (1,2) and (3,4), stems 2 each, central pendant 5 has collisions in both W_2 and B (b=5 contains a nontrivial alternating path). Hence the theorem strictly strengthens both distinct-support hypotheses in Agent28's proof and, in particular, the general-position sufficient condition.

[Diagnostic](../sims/pendant_reconstruction_director.py) generates direct path-union hulls independently of the omission formula, aggregates exact ordered omission rows and first/second pair-distance sums, solves every incidence system by exact rational elimination, and compares the entire recovered metric up to the hidden swap. Seed 20261203: 1,401 trees on 4..10 leaves (distinct and one duplicated pair, including the forced odd cycle) PASS, 1,271 collision-bearing omission classes and 702 unicyclic components including loops. The proof is analytic for arbitrary positive reals and does not rely on finite tests.

Source: Evans–Lanoue, [published article](https://pmc.ncbi.nlm.nih.gov/articles/PMC6135540/) (2018), Theorem 1.5 assumes full general position; the above requires only pendant multiplicities. Search on 2026-12-03 for random subtree reconstruction and distinct pendant lengths found the 2018 general-position argument, not this weaker hypothesis or the omission-incidence method. Lin [arXiv:2612.02091v1](https://arxiv.org/abs/2612.02091), abstract dated Dec 1, reports further classes and leaves full reconstruction open; full body remains unavailable. Priority against those classes is not established. This is a new candidate partial theorem, not an additional original solution count or persistent A/B review. The next mathematical target is multiple duplicated pendant classes: then F_b can acquire multiple odd cycles and even cycles, so the full-column-rank argument requires genuine new information. The unit-core equal-pendant case is not settled here.
