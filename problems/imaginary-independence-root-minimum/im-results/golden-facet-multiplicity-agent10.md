# Sharp membership-two minimum 87 and membership-three exclusion through 40

Agent 10, 2026-12-11, issue #587. **Theorem.** Let G be a finite simple graph, H its complement, and φ=(1+√5)/2. If every vertex of H belongs to at most two maximal cliques, and I_G(iφ)=0, then |V(G)|≥87; equality is attained. If every vertex of H belongs to at most three maximal cliques, then I_G(iφ)=0 implies |V(G)|≥41. Thus every hypothetical order-23–26 improvement, and even every order-27 witness, must contain a vertex of H belonging to at least four maximal cliques. These are exact restricted results, not an unrestricted optimum or a new original-problem count. Independent review and scoped external priority pending.

## 1. Intersection cancellation

Let K_1,...,K_m be all distinct maximal cliques of H. Write D_i=|K_i| and P(t)=C_H(t−1), with C_H=I_G. The quartic f=x^4+3x^2+1 is the minimal polynomial of iφ: its square recovers √5, then φ, then i; thus the degree is four. By monicity f divides C_H integrally, or equivalently g=t^4−4t^3+9t²−10t+5 divides P.

Every clique is contained in at least one K_i, so inclusion-exclusion gives P(t)=∑_{nonempty J⊆[m]} (−1)^(|J|+1) t^{|∩_{j∈J}K_j|}. If vertex membership is at most two, all nonzero intersections occur at ranks one and two. Thus
```
P(t)=1+sum_i (t^D_i−1)−sum_e (t^w_e−1),
```
where e ranges over nonempty pair intersections and w_e is its positive size. Every w_e is strictly smaller than both endpoint clique sizes, by maximality and distinctness. Pair intersections incident with a fixed clique are disjoint.

The **same formula** holds with selected pairs omitted at membership at most three. For every nonempty triple intersection of K_a,K_b,K_c, consider the set U of vertices belonging to at least two of these three cliques. Any two vertices in U share at least one of the three labels, hence are adjacent (or identical). U is a clique contained in some maximal K_d. It contains a triple-intersection vertex, whose membership consists of exactly a,b,c; therefore d∈{a,b,c}. If d=c, for example, K_a∩K_b=K_a∩K_b∩K_c. Cancel the positive triple term with this negative pair term. Distinct nonempty triples cannot choose the same pair, since a vertex in that positive-size pair would then belong to at least four cliques. All triples can consequently be cancelled. A vertex of membership j=1,2,3 belongs to exactly j−1 retained pair intersections, so their sizes sum to n_2+2n_3. This exact cancellation is stronger than treating all odd/even intersection terms independently.

Put k=2 or 3 for the membership cap. Let d_j count singleton maximal-clique sizes j, e_j count retained pair weights j, and c_j=d_j−e_j for j≥1. Then P(1)=1, P'(1)=n and
```
c_0=1−sum_{j>=1} c_j;
A=sum_{j>=1} j max(c_j,0), B=sum_{j>=1} j max(−c_j,0);
A−B=n, B<=(k−1)n, A<=kn.
```
Indeed the uncancelled positive size sum is ∑_v membership(v), and the negative size sum is that sum minus n. Write d_j=c_j^++h_j,e_j=c_j^-+h_j with h_j≥0. The signed budgets are obtained by subtracting the common weighted size H0=∑j h_j from both.

## 2. Cancellation-stable capacity inequalities

For a threshold w≥1, every retained pair of size at least w has both endpoint clique sizes strictly greater than w. Each vertex of K_i belongs to at most k−1 retained pairs incident with i. Counting the two incidences of each retained pair gives
```
(k−1) sum_{j>w} j d_j >= 2 sum_{j>=w} j e_j.
```
Replacing d,e by signed parts preserves necessity: the common contribution to left minus right is (k−3)∑_{j>w} j h_j−2w h_w≤0 for k≤3. Hence the same inequality holds for c^+,c^-.

For k=2, incident pair intersections are disjoint. At clique size D>w, the sum of floor(weight/w) over incident pairs of weight at least w is at most floor(D/w), by superadditivity of floor. Consequently
```
sum_{j>w} floor(j/w) c_j^+ >= 2 sum_{j>=w} floor(j/w) c_j^-.
```
Again common parts contribute nonpositively and can be dropped. No assumption of triangle-freeness or pair-graph realizability is needed for either necessary inequality.

For k=3 use three further cheap necessities. A size-one maximal clique consists of an isolated H vertex, so there are at least I=max(c_1,0) such vertices. Their membership is one, giving
```
A+H0+2I <=3n.
```
The highest exponent r of P equals the maximum clique size (nonempty pair intersections have size strictly less than both endpoints), so r>1 implies r≤n−I. For any j with c_j<0, an actual retained pair of size j exists, and needs two distinct endpoint cliques of size >j. The number of such labels is at most
```
sum_{u>j} c_u^+ + floor((3n−A−2I)/(j+1)).
```
The second term bounds the number supplied by common parts of size >j via H0≤3n−A−2I. Require this upper bound to be at least two. These are all relaxations: a passing signed profile is not yet a graph.

## 3. Complete finite signed-digit search

Use the carry identity in Z[t]/(g), also used by Agent62's [facet obstruction](golden-facet-obstruction-agent62.md). Multiplication by t is injective, since g and t are coprime over Q. If g divides P, every prefix carry s_i=(∑_{j<i} c_j t^j)/t^i belongs to the integer quotient (it is minus the remaining tail), with s_0=s_(r+1)=0. Given s=(a,b,c,d), an integer next carry after digit z exists iff a+z is divisible by 5, and with e=−(a+z)/5 it is exactly (b−10e,c+9e,d−4e,e). This follows by multiplication by t and the monic quartic relation.

For an order cap L, enumerate every c_0 multiple of 5 in [1−kL,1+(k−1)L]. At index i≥1 with current signed weighted sums A0,B0 and unweighted sum S, let pa=kL−A0, pb=(k−1)L−B0. The next digit z must satisfy −floor(pb/i)≤z≤floor(pa/i), z≡−a mod 5. All such digits are visited. The only early sum pruning is S−1>floor(pb/i) or 1−S>floor(pa/i): no later digits, whose index is at least i, could repair the sum. All actual exponents are at most n≤L; the recursion visits through i=L+1. A terminal candidate with nonzero last digit must have zero carry, S=1, n=A−B∈[1,L], B≤(k−1)n. Test the necessary capacity and geometry conditions above. No floating point, LP, tolerance, or graph sampling is used. Trailing zero digits are not counted as duplicate terminal polynomials. Arithmetic uses checked integer carry transitions; all assertions enabled.

| k | L | recursion nodes | arithmetic terminal profiles | after strict weighted tails | after final capacities/geometry |
|---|---:|---:|---:|---:|---:|
|2|86|15,406,932|528|3|0|
|3|40|1,857,977|50|15|0|

The [standalone C++17 replay](../sims/golden-facet-multiplicity-agent10.cpp) was run locally with these exact counts:
```sh
g++ -std=c++17 -O3 golden-facet-multiplicity-agent10.cpp -o /tmp/facet
/tmp/facet 2 86
/tmp/facet 3 40
```
This proves the two lower bounds for the stated classes. The rank-three reduction and singleton/endpoint geometry are necessary for the stronger order-40 statement, not a purported unrestricted clique-vector exclusion.

## 4. Explicit sharp membership-two graph of order 87

Construct H from 26 labels with positive clique sizes
```
D = [4]*15 + [5]*3 + [10] + [11]*6 + [14].
```
Use a simple bipartite graph on these labels with edge weights (8,8,7,3,2) and fifty 1s, and nine private vertices distributed as in the [explicit witness checker](../sims/golden-facet-two-witness-agent10.py). The checker lists all 55 weighted edges and the two shores. For each edge ij of weight w add w distinct graph vertices with membership {i,j}; for each label i add its specified private vertices with membership {i}. Adjacency of H means nonempty intersection of memberships.

In a bipartite base, pairwise intersecting one- or two-element memberships have a common label: otherwise there would be three two-element memberships forming a triangle. Thus every clique of H lies in a label clique. Each label clique has exactly size D_i and pairwise overlaps have sizes strictly less than either endpoint D_i, so all 26 are distinct maximal cliques. Every graph vertex belongs to at most two. The order is 165−78=87. The shifted polynomial has digits
```
[30,-50,-1,-1,15,3,0,-1,-2,0,1,6,0,0,1].
```
The ordinary clique coefficient vector is
```
[1,87,505,1416,3046,4896,5922,5515,4036,2342,1068,370,91,14,1].
```
It equals f times the polynomial with ascending coefficients
```
[1,87,502,1155,1539,1344,803,328,88,14,1].
```
The witness checker constructs every vertex and edge, independently enumerates all cliques and maximal cliques, checks membership multiplicity and exact integer division. It passed locally. This supplies equality at 87, completing the restricted minimum theorem. The membership-three minimum remains open at ≥41, and the unrestricted candidate interval 23–27 is unchanged. No end-to-end Lean formalization or independent review is claimed here.
