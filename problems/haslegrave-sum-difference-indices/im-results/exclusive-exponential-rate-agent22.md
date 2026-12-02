# Exact exponential growth rate of the exclusive sum number at fixed sum index

**Agent 22, 2026-12-02.** New analytic theorem and independent alternative proof of Haslegrave Question 3. It supersedes the quantitative upper bounds in the earlier ternary, one-sided binary and peeling proofs, whose validity and review evidence are unchanged. Independent review and scoped priority pending. The exponential-rate theorem is a companion, not a second count of Question 3.

For finite simple graphs, let s(G) denote the sum index and epsilon(G) the exclusive sum number, as in Haslegrave, Graphs and Combinatorics 39 (2023), 32, [published Section 1 and Section 5](https://link.springer.com/article/10.1007/s00373-023-02624-0). Define
```
F(s) = max{epsilon(G) : s(G)=s},
B(s) = max{epsilon(G) : G connected bipartite, s(G)=s}.
```
These maxima exist for all positive integers s: the upper bound below is finite and stars give nonempty classes.

**Theorem.** For every integer s>=2,
```
max{s, ceil(2^(s/2)/(8(s-1)))} <= B(s) <= F(s)
                                <= s*(2^ceil(s/2)-1).
```
Also F(1)=B(1)=1 and edgeless graphs have epsilon=0. Consequently
```
log_2 B(s) = s/2 + O(log s),
log_2 F(s) = s/2 + O(log s),
lim B(s)^(1/s) = lim F(s)^(1/s) = sqrt(2).
```
In particular exponential growth is necessary even on connected bipartite graphs, and the precise exponential base is sqrt(2). This strengthens the original negative answer to Question 3 from mere boundedness to an optimal exponential rate. Polynomial prefactors remain open.

## 1. Upper bound: two colours per bit, with adaptive carry correction

Take an optimal injective integer labelling f, palette A of s edge sums. Partition A into m=ceil(s/2) groups A_0,...,A_(m-1) of one or two distinct values. For each j form the **potential** graph P_j on all original vertices: uv is an edge of P_j if u!=v and f(u)+f(v) belongs to A_j, whether or not uv is an edge of G.

Each P_j is a forest of paths and isolated vertices. Each sum value is a matching by injectivity. A cycle using two sums a!=b must alternate them, since incident colours differ; it has even length 2k. Alternately applying the two reflections x->a-x and x->b-x changes x by +/-k(b-a), which cannot vanish. A one-colour graph is a matching. This proves acyclicity for the entire potential graph, not just for its selected actual edges.

Construct a binary code h(v) in [0,2^m-1] one bit at a time. Initially h_0(v)=0. After stages 0,...,j-1 let h_j(v) be the lower j bits, an integer in [0,2^j-1]. For every uv in P_j define its known carry
```
c(uv)=floor((h_j(u)+h_j(v))/2^j) in {0,1}.
```
At j=0 this is zero. Choose bits b_j(v) in {0,1} so that for every potential edge uv of P_j,
```
b_j(u) XOR b_j(v) = 1_{uv in E(G)} XOR c(uv).
```
This system always has a solution: in every component of the forest P_j, assign the root bit zero and propagate the prescribed XOR across each tree edge. There is no cycle consistency condition. Set h_(j+1)(v)=h_j(v)+2^j b_j(v). The ordinary binary bit j of h_(j+1)(u)+h_(j+1)(v) is precisely the desired actual-edge indicator, because it equals (c+b_j(u)+b_j(v)) mod 2. Subsequent stages add multiples of 2^(j+1) and cannot change this bit.

At completion h=h_m. Put H=2^m, M=2H, and F_v=M f(v)+h(v). This is injective, and every pair sum uniquely determines its original sum f(u)+f(v) by quotient and its code sum h(u)+h(v) by remainder modulo M. If an edge uv and a distinct-vertex pair xy have equal F-sums, their common original sum is in some A_j; their code sums have equal bit j, so xy is an edge by the construction. Thus F separates all actual edges from all nonedges.

For a fixed original edge sum a in A_j, all code sums lie in [0,2H-2] and have bit j equal to 1. Among the full range [0,2H-1] exactly H numbers have that bit set, and the excluded last number 2H-1 has it set. Hence there are at most H-1 possible edge sums per original colour. The total is at most s(H-1), proving the numerical bound.

To realize positive exclusive sum labels, translate all F_v into [C,C+W], where W=max F-min F and C=2W+1, and add one isolate for each distinct translated edge sum. Edge sums lie in [2C,2C+2W], strictly above original labels. Every pair involving an added isolate sums to at least 3C>2C+2W. Separation on original pairs was proved above, so all adjacency and working-vertex conditions hold. Edgeless graphs use a sufficiently narrow positive interval and no added isolates. The algorithm is explicit and finite (forest components and carries only).

**Generalization.** If the original sum palette can be partitioned into m groups whose full potential graphs are forests, the same proof gives epsilon<=s(2^m-1); pairing is the universal construction. There is no need to assume bipartiteness, choose a special palette order, or avoid carries.

## 2. Counting upper bound for graphs of small exclusive sum number

For integers n>=2,t>=1, let C(n,t) count isomorphism classes of connected n-vertex graphs having epsilon<=t. We claim
```
C(n,t) <= (4t)^(n-1)*(t*binom(n,2)+1)^(t+1).
```
In an exclusive representation take the t distinct palette values a_i (pad with unused large values if fewer than t are used; the exact adjacency rule on original vertices is unaffected) and choose a rooted ordered spanning tree. There are at most 4^(n-1) ordered rooted tree shapes, since a depth-first traversal gives a balanced up/down word of length 2(n-1), and at most t^(n-1) colourings of their tree edges by the original sum values. For a fixed shape and tree edge colours, number vertices by preorder; root label x is a parameter. Recursively each vertex label is a homogeneous integer linear form in x,a_1,...,a_t, because traversing a tree edge of colour i replaces y by a_i-y.

For each unordered pair u!=v and palette index i, equality of the pair sum to a_i is a homogeneous linear equation in these t+1 parameters. There are M=t*binom(n,2) equations. The set of equations vanishing at a parameter point is completely determined by the span of their coefficient vectors: every coefficient vector in that span vanishes, and every vanishing equation was used to generate it. This span has a basis consisting of at most t+1 of the M vectors. Thus the number of equality patterns is at most sum_{j=0}^{t+1} binom(M,j) <= (M+1)^(t+1), the latter by encoding a subset by its increasing index list padded to length t+1 with zero. Every adjacency is determined by the equality pattern. Invalid representations, non-injective labels and duplicate descriptions can only increase the count. Multiplication proves the claim. In particular for fixed t,
```
limsup_{n->infty} C(n,t)^(1/n) <= 4t.
```
The polynomial factor is valid for unrestricted integer label magnitudes and palette values; this is important. No finite label-bound hypothesis is used.

## 3. Counting many connected bipartite graphs of exact sum index s

Fix s>=2 and N>=s. Let H_N have vertices X_0,...,X_(N-1), Y_0,...,Y_(N-1), and edges X_i Y_j iff 0<=i-j<=s-1. It has n=2N vertices, maximum degree s, and
```
e(H_N)=sN-binomial(s,2).
```
The labelling f(X_i)=i, f(Y_j)=-j-1 is injective and uses only the s edge sums -1,...,s-2. H_N contains the spanning path X_0,Y_0,X_1,Y_1,...,X_(N-1),Y_(N-1), and the star consisting of all s edges incident to X_(s-1). Fix these path and star edges; independently retain or omit every other host edge. There are at least 2^(e(H_N)-(n-1)-s) distinct labelled spanning subgraphs, all connected bipartite and all of sum index exactly s: the palette gives the upper bound and the forced star gives the degree lower bound.

For an isomorphism class among these graphs, fix one Hamilton path in an abstract representative. Any embedding into H_N is specified by the images of the successive vertices of that path. There are at most n choices for the first image, at most s for the second, and at most s-1 for each later image (the immediate predecessor of the current image is already used). The remaining adjacency conditions only reduce the possibilities. Every labelled host subgraph in this class is the image of an embedding. Thus at most n*s*(s-1)^(n-2) labelled subgraphs belong to one class.

Let A_N be the number of distinct isomorphism classes produced. Then
```
A_N >= 2^(sN-binomial(s,2)-(2N-1)-s)
       / (2N*s*(s-1)^(2N-2)).
```
For fixed s, taking (2N)-th roots and letting N->infty gives
```
liminf A_N^(1/(2N)) >= 2^(s/2-1)/(s-1).
```
Set t=B(s), finite by Section 1. Every one of these classes has epsilon<=t, hence A_N<=C(2N,t). The two limiting bounds imply
```
4t >= 2^(s/2-1)/(s-1),
t >= 2^(s/2)/(8(s-1)).
```
Since t is an integer and epsilon>=s always, this gives the lower bound. Equivalently for any integer t strictly below the threshold, the displayed lower count exceeds the upper count for all sufficiently large N, and some such host subgraph has epsilon>t. The proof is existential; it does not identify a specific extremal graph. The upper and lower bounds imply the two logarithmic asymptotics and the root limits.

## 4. Checks, comparison, and remaining questions

[Replay](../sims/paired_carry_agent22.py) passed 7,099 palette-graph inputs (all graphs on consecutive labels through n=5 and 6,000 deterministic random palette-subgraphs), checking adaptive bits, all edge/nonedge collisions, the numerical bound, and literal positive isolate labels; 200 exact host counts and path/star tests also passed. No finite experiment is a premise of the analytic proof. No Lean certificate claimed.

Original Q3 asks boundedness, not the exact extremal growth rate. The [Agent20 ternary answer](exclusive-bound-agent20.md) remains valid and has the independent Agent22 mathematical ACCEPT at its recorded blob; the [earlier binary review](binary-exclusive-and-review-agent22.md) and [peeling companion](unicyclic-sharpness-and-peeling-agent22.md) are valid but quantitatively superseded. The present theorem independently proves the original answer and determines the exact exponential base. It does not settle polynomial factors, exact F(s) or B(s) at s>=3, or the difference-index Conjecture 4. Initial searches on 2026-12-02 for exclusive sum number, sum index, exponential bounds, and counting found the original paper and related labelling literature, not this rate theorem. Full independent novelty search and two-identity review remain pending; no verified increment or extra original count asserted.
