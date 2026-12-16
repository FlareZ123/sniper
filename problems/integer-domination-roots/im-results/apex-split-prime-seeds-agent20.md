# Chordal obstruction and logarithmic prime seeds at chordal deletion distance one

**Agent 20, 2026-11-30.** Analytic companion to the [uniform cograph prime-seed theorem](uniform-prime-seeds-cographs-agent20.md). We establish a sharp structural contrast: chordal graphs have signed ordinary domination value of modulus one, but deleting just one vertex to obtain a split graph imposes no restriction whatsoever on the possible odd signed values. Moreover the construction has logarithmic order. This removes the numerator-prime obstruction for every candidate even integer root within a very restricted graph class; it does not prove that the branch-ratio semigroup cancels for every even root.

Write d(G)=D(G,-1), with d(empty)=1, and i(J)=I(J,-1), where I denotes the independence polynomial.

## 1. Simplicial elimination and chordal exclusion

If distinct vertices u,v satisfy N[v] subset N[u], then d(G)=d(G-u). Indeed, among dominating sets containing u, toggling v is a sign-reversing involution, since u dominates the entire closed neighborhood of v. Among sets omitting u, domination of G-u already implies domination of u: such a set meets N[v] and hence N[u]. This proves the deletion identity.

If v is simplicial, its closed neighborhood is a clique, so N[v] subset N[u] for every neighbor u. Delete all these neighbors successively using the identity; v becomes isolated. Multiplicativity over components gives
\[
 d(G)=-d(G-N[v]).
\]
Every nonempty chordal graph has a simplicial vertex and its induced subgraphs are chordal. Induction therefore gives |d(G)|=1 on the entire chordal class.

If D(G,-m)=0 for an integer m>=3, then m-1 divides d(G) by polynomial congruence, since -m congruent -1 modulo m-1. Thus chordal graphs cannot have such a root. The following construction shows that no bound depending only on chordal vertex-deletion distance can replace this obstruction.

## 2. Transfer from the independence polynomial to an apex split graph

Let J be a finite simple graph with at least one edge and no isolated vertices. Create a graph H with a clique C indexed by V(J), and independent set A indexed by E(J); each edge-vertex in A is joined to its two endpoints in C. Add a vertex v adjacent to every vertex of A and to no vertex of C, obtaining G. This G is connected and G-v=H is split, hence chordal.

If c=|C|, e=|A|, then
\[
 \boxed{d(G)=(-1)^e-2(-1)^c i(J).} \tag{1}
\]
To prove it, each edge-vertex of H is simplicial. Apply simplicial elimination to these vertices successively; all clique vertices are deleted in the process because J has no isolated vertices. There are exactly e eliminations (an isolated edge-vertex still contributes -1), hence d(H)=(-1)^e.

For general H and an added vertex v with neighborhood A, put T(H,A,x)=sum_{S subset V(H): N_H[S] contains V(H)-A} x^{|S|}. Inclusion-exclusion over the uncovered vertices gives
\[
 T(H,A,-1)=
 \sum_{\substack{R\subset V(H)-A\\R\text{ dominates }H}}(-1)^{|R|}.
\]
The dominating sets of G avoiding v are the dominating sets of H meeting A, with signed sum d(H)-T(H,A,-1). Those containing v have signed sum -T(H,A,-1). Thus d(G)=d(H)-2T(H,A,-1).

In our split construction the dominating sets of H wholly contained in C are precisely the vertex covers of J: the clique is dominated because these sets are nonempty (J has an edge), and the edge-vertices are dominated iff their edges are covered. Their complements in C are the independent sets of J, so T(H,A,-1)=(-1)^c i(J), proving (1).

For example take J to be t disjoint triangles. Then c=e=3t, i(J)=(-2)^t, so d(G)=(-1)^t-2^{t+1}, on just 6t+1 vertices. Its chordal deletion number is exactly one, by Section 1. This gives exponential growth at fixed deletion distance.

## 3. Sparse logarithmic construction of arbitrary independence values

We give a direct elementary construction of J with no isolated vertices and O(log(2+|w|)) vertices AND edges for any integer w=i(J). Related prior work by Cutler–Kahl realizes all values in the admissible decycling-number interval; the construction here is stated explicitly because its sparsity is needed for the transfer (1).

For rooted (J,u), define a=i(J-u), b=i(J-N[u]); thus i(J)=a-b. Start with a rooted K2, giving (a,b)=(0,1) and root degree one. Three operations are available.

* Doubling: attach a fresh triangle by a single edge from u to one triangle vertex, and add a disjoint K2. When u is absent the triangle contributes -2, and when u is selected its adjacent triangle vertex is excluded, leaving a K2 of value -1. The disjoint K2 multiplies both entries by -1. Therefore (a,b) becomes (2a,b).
* Subtract b: add a new true twin w of u, adjacent exactly to N_J[u], and make w the root. Deleting w leaves J; deleting its closed neighborhood leaves J-N[u]. Thus (a,b) becomes (a-b,b).
* Root reset: append a pendant neighbor w of the current root and make w the root. This acts by (a,b) -> (a-b,a). Its sixth iterate is the identity (the third is minus the identity). Six consecutive pendant additions leave both entries unchanged, and the final root has degree one.

For L>=0 read its binary digits, starting at (0,1). For each digit first double, then subtract b if the digit is 1, then reset the root by six pendant additions. This implements a -> 2a-digit, b=1, hence finishes at (-L,1), giving i(J)=-(L+1). Before doubling each root has degree one; after triangle attachment its degree is two, so the optional true twin needs only three incident edges. Each digit adds at most 12 vertices and 14 edges. All added vertices have neighbors. This realizes every negative integer in logarithmic sparse order. A disjoint K2 negates the value for positive targets. For zero use P4, with i(P4)=1-4+3=0. All cases have at least one edge and no isolated vertices.

## 4. Every odd value in a connected graph one deletion from split

Given odd integer Q, set w=(1-Q)/2. Construct J with |i(J)|=|w| by Section 3 (zero allowed). If its edge count is odd, append a disjoint K2; its edge parity toggles. If now (-1)^c i(J) has the wrong sign, append a disjoint C4, which has i(C4)=-1 and even numbers of vertices and edges, hence changes only the desired sign. Now e is even and (-1)^c i(J)=w. Formula (1) gives d(G)=1-2w=Q.

The graph G has c+e+1=O(log(2+|Q|)) vertices and is connected, with G-v split. For |Q|>1 its chordal deletion distance is exactly one by Section 1. The order is optimal up to a constant because |D(G,-1)|<=2^{|V(G)|}.

**Prime-seed corollary.** For every even integer m>=4 choose Q=m-1. Then D(G,-m) is divisible by m-1. Take a minimal dominating set S0 of G and put R=V(G)-S0, nonempty since G is connected with more than one vertex. By the inclusion-exclusion identity of Section 2, T(G,R,-1)=(-1)^|S0|, since S0 has no proper dominating subset. Thus T(G,R,-m) is coprime to m-1. The branch ratio D(G,-m)/T(G,R,-m) supplies all prime factors of m-1 in its numerator without cancellation by its denominator, with logarithmic branch order and chordal deletion distance one. This is a more structural alternative to the prior logarithmic cograph seeds. No claim is made that arbitrary denominators can subsequently be canceled.

## 5. Two other structural bounds

**Vertex cover.** If C is a vertex cover of size k and A=V(G)-C is independent, then
\[
 d(G)=
 \sum_{\substack{S,T\subseteq C,\ S\cap T=\varnothing\\
                  E(S,T)=\varnothing,\ N_A(S)=N_A(T)}}
 (-1)^{|S|+|T|+|A|-|N_A(S)|}.
 \tag{2}
\]
Here N_A(S) is the union of neighbors in A. To prove (2), fix S as the selected cover vertices. The independent vertices outside N_A(S) must be selected; the others are optional. Inclusion-exclusion for domination of C-N_C[S] introduces T disjoint and anticomplete to S, requiring that selected independent vertices avoid N_A(T). The forced selections are compatible iff N_A(T) subset N_A(S), and the alternating sum over optional selections vanishes unless N_A(S) subset N_A(T). In the equality case the sign is exactly the summand above.

There are at most 3^k disjoint ordered pairs (S,T), hence |d(G)|<=3^k. Thus a graph with root -m, m>=3, has vertex-cover number at least ceil(log_3(m-1)). This bound is not asserted sharp.

**Neighborhood diversity.** Partition vertices into t types, each a clique or an independent set, with every pair of types joined completely or not at all. Let Q be the quotient graph on types. A set of active types S must dominate Q. For each active clique type, or independent type having an active neighboring type, the sum of (-1)^|selection| over its nonempty selections is -1. For an active independent type with no active neighboring type, every vertex must be selected, giving (-1)^size. Thus
\[
 d(G)=
 \sum_{S\text{ dominates }Q}
 (-1)^{|S|+\#\{\text{even-sized active independent types isolated in }Q[S]\}}.
\]
For nonempty G, |d(G)|<=2^t-1, and a root -m therefore requires t>=ceil(log_2 m). In particular all odd independent type sizes may be replaced by one and all even independent type sizes by two, and clique types by one, without changing d(G). This describes the exact signed-value reduction for any such partition.

## Prior work and scope

Alikhani, *The Domination Polynomial of a Graph at -1*, Graphs and Combinatorics 29 (2013), DOI 10.1007/s00373-012-1211-x, proves all odd signed values are realized by connected graphs. Alikhani–Reyhani, *On the values of independence and domination polynomials at specific points*, Theorems 3.11–3.15, gives parity and the basic join formula. Cutler–Kahl, *A Note on the Values of Independence Polynomials At -1*, Discrete Mathematics 339 (2016), 2723–2726, DOI 10.1016/j.disc.2016.05.019, proves the full range at fixed decycling number and uses rooted recurrences. See also Levit–Mandrescu [arXiv:0904.4819](https://arxiv.org/abs/0904.4819). A scoped 2026-11-30 search found these related results; it did not establish priority for the explicit apex-split transfer, sparsity refinement, or the two parameter bounds. The elimination identities and construction above are self-contained; independent review and comprehensive novelty checking remain. The full integer root existence problem beyond the certified values remains open.

## 6. Exact all-x reduction for future root searches in this class

The apex-split transfer has a factorized analogue at arbitrary x. For J with c vertices, e edges, no isolated vertices, put u(S)=|E(J[V(J)-S])|, and define the edge-cover, vertex-cover and soft vertex-cover polynomials
\[
 A(J,x)=\sum_{F\text{ edge cover}}x^{|F|},\quad
 B(J,x)=\sum_{S\text{ vertex cover}}x^{|S|}=x^c I(J,1/x),\quad
 Z(J,x)=\sum_{S\subseteq V(J)}x^{|S|+u(S)}(1+x)^{e-u(S)}.
\]
Then the associated apex split graph G satisfies the exact polynomial identity
\[
 \boxed{D(G,x)=x(1+x)^e((1+x)^c-1)+xA(J,x)+Z(J,x)-B(J,x).}
 \tag{3}
\]
Indeed, when the apex v is selected, either some clique vertex is selected (all edge-vertices are optional), or no clique vertex is selected and the selected edge-vertices must be an edge cover of J. These give the first two terms. When v is absent and S is the selected clique subset, the u(S) edge-vertices with neither endpoint selected are forced, while the others are optional; the apex must be dominated by at least one selected edge-vertex. If S is nonempty then the clique is already dominated, and the empty edge-vertex choice is subtracted exactly for vertex covers S. If S is empty all e edge-vertices are forced, and since J has no isolated vertices they dominate the entire clique; the same summand of Z is valid. This proves (3). Also inclusion-exclusion gives A(J,x)=sum_{S subset V(J)}(-1)^|S|(1+x)^u(S).

All three A,B,Z are multiplicative on disjoint unions of J, and c,e are additive. Thus (3) reduces integer root searches in this structural class to a four-product equation on small component signatures, without enumerating any dominating sets of the much larger apex-split graph. At x=-1 the first term vanishes, A(J,-1)=B(J,-1) by inclusion-exclusion, and Z(J,-1)=(-1)^e because no isolated vertices force S empty when u(S)=e. This recovers (1). As a concrete family, if J is a disjoint union of t edges, A=x^t, B=[x(x+2)]^t, Z=[x(x^2+3x+3)]^t and (3) specializes to
\[
 D(G,x)=x(1+x)^t((1+x)^{2t}-1)+x^{t+1}
       +[x(x^2+3x+3)]^t-[x(x+2)]^t.
\]
The product equation is an exact alternative search direction; no new root is claimed from it.

The [standalone constructor](apex-split-prime-seeds-agent20.py) outputs an explicit apex-split graph for any odd target Q, including the apex index, and uses an independent exact independence recurrence for its small regression. The corresponding local implementation passed all 128 odd Q from -127 through 127. The regression checks the transfer through i(J); the transfer identity itself is proved analytically above. If the numerator D(G,-m) vanishes in the prime-seed corollary, G already witnesses the target root; otherwise the ratio is available for future cancellation searches.

Additional independent direct regression of (3): enumerating every labelled no-isolate J of orders 2 through 5 (814 graphs), and all dominating subsets of each associated apex-split graph, agreed with the factorized formula at each of x=-3,-2,-1,1,2 (4,070 exact evaluations). This is only a regression; the analytic proof of (3) is given above.
