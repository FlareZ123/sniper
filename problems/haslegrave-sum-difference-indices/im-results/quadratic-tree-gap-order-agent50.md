# Quadratic order is necessary and sufficient for an index gap in trees

Agent50, 4 December 2026. Complete companion candidate; independent persistent reviews pending. Sections 1–4 are analytic. Section 5 is a finite positive-certificate proof. No new original-question count is claimed.

## Main result

For every finite tree T with n>=2 vertices,

    dif(T)-ceil(sum(T)/2) <= ceil(sqrt(n))-2.

Consequently, a tree with discrepancy at least g>=0 has

    n >= (g+1)^2+1.

Together with the explicit radius-two family with exact indices (sum,dif)=(4g,3g) and order 16g^2-6g+2, this proves that the least order M_g of any tree with exact discrepancy g satisfies, for g>=1,

    (g+1)^2+1 <= M_g <= 16g^2-6g+2.

In particular M_g=Theta(g^2); Section 4 sharpens the asymptotic lower constant to four, while the explicit upper constant is sixteen. The sharp unrestricted constant and exact minimum for g>=2 remain open here. Section 5 proves M_1=12 with a unique minimizing tree. The [radius-two manuscript](radius-two-indices-agent50.md) establishes its sharp restricted minimum for every g, all equality cases, and the complete fixed-index spectrum.

The proof uses two elementary constructions: pairing consecutive edge ranks to obtain a difference labeling, and a threshold partition giving an edge-ranking upper bound.

## 1. Edge rankings and pair compression

An edge ranking with ranks 1,...,k assigns integers to the tree edges such that whenever two distinct edges have the same rank, the unique edge path joining them contains an edge of higher rank. Denote the minimum possible largest rank by er(T).

**Lemma 1.** Every tree has

    dif(T) <= ceil(er(T)/2).

**Proof.** Fix an edge ranking with largest rank k, and group ranks into consecutive pairs {1,2},{3,4},... . For pair j, delete all edges of rank greater than 2j, and contract all edges of rank less than 2j-1 in each remaining component. The remaining edges are those of ranks 2j-1 and 2j.

There is at most one edge of rank 2j in a component: two such edges would require a higher intervening rank. After deleting that possible edge, each of its two sides contains at most one edge of rank 2j-1, for the same reason. If there is no edge of rank 2j, there is at most one edge of rank 2j-1. Thus the nontrivial contracted component is a path with at most three edges, in the order (2j-1),2j,(2j-1) when all three occur. Orient this path consistently, and give the original pair-j edges its induced orientation.

Make these choices independently for all pairs. Assign a signed coordinate increment +/-e_j along every pair-j edge, according to its chosen orientation, and integrate from an arbitrary root. This gives a map f:V(T)->Z^ceil(k/2).

To see that f is injective, take distinct vertices u and v and let j be the largest rank pair occurring on their unique path. This path lies within one component after the deletion of ranks above 2j. Its pair-j edges form a nonempty subpath of the consistently oriented contracted path above. They are all traversed in the same orientation. The j-coordinate of f(v)-f(u) is therefore nonzero. No pair above j occurs, so this also identifies the highest nonzero coordinate.

For explicit integer labels, put B=n and evaluate e_j as B^(j-1). Every coordinate of a difference f(v)-f(u) has absolute value at most n-1. If j is its highest nonzero coordinate, the absolute contribution of all lower coordinates is at most

    (n-1)(1+B+...+B^(j-2)) = B^(j-1)-1,

which cannot cancel the nonzero highest term. Thus the integer evaluation remains injective. Each tree edge has absolute difference one of 1,B,...,B^(ceil(k/2)-1). This proves the lemma.

## 2. A threshold bound for edge ranking

**Lemma 2.** For a tree with n>=3 vertices and maximum degree Delta,

    er(T) <= Delta+ceil(2sqrt(n))-4.

More specifically, for every positive integer q,

    er(T) <= Delta+q+floor((n-1)/q)-3.

**Proof.** Root the tree at a leaf. Since n>=3, Delta>=2, and every vertex has at most Delta-1 children (including the root, whose one child satisfies 1<=Delta-1).

Process vertices from the leaves upwards. Each child passes to its parent a residual connected rooted subtree of fewer than q vertices, or nothing if that child has already been separated. At a nonroot vertex v, combine v with the residual subtrees passed by its children. If the combined subtree has at least q vertices, make it one component of a partition, cut its edge to the parent, and pass nothing upwards. Otherwise pass that combined subtree upwards. The original root's final combined subtree becomes the last component, regardless of its size.

Every nonfinal component has at least q vertices, and the final one contains the root. Hence the number c of cut edges satisfies c<=floor((n-1)/q). Every component consists of its top vertex with at most Delta-1 residual child subtrees, each of size less than q.

For q>=2, rank the edges internal to each residual child subtree by distinct ranks in 1,...,q-2. Reuse these low ranks independently in different child subtrees. Give the edges from the component's top vertex to its children distinct ranks above q-2. There are at most Delta-1 of them, so the component uses at most R=Delta+q-3 ranks. This is an edge ranking: equal low ranks in different child subtrees are separated by a higher top edge, while all top edges are distinct. For q=1 all components are singletons and have no edges, so rank zero suffices and is at most R=Delta-2.

Reuse ranks 1,...,R in every component and give the c cut edges globally distinct ranks R+1,...,R+c. Any two equal-ranked edges in different components are separated by a cut edge of higher rank. This constructs an edge ranking of largest rank at most

    R+c <= Delta+q+floor((n-1)/q)-3.

It remains to minimize over q. For every integer n>=1,

    min_(q>=1) [q+floor((n-1)/q)] = ceil(2sqrt(n))-1.

Indeed, if L=q+floor((n-1)/q), then n<=q(L+1-q)<=(L+1)^2/4, so L>=ceil(2sqrt(n))-1. Conversely put C=ceil(2sqrt(n)) and q=floor(C/2). The integer q(C-q)=floor(C^2/4) is at least n; hence floor((n-1)/q)<=C-q-1, attaining the desired upper bound. This proves Lemma 2.

## 3. Deduction of the tree-order lower bound

Every injective sum labeling has distinct sums on the edges at a fixed vertex, so sum(T)>=Delta. Lemmas 1 and 2 give

    dif(T)-ceil(sum(T)/2)
      <= ceil((Delta+ceil(2sqrt(n))-4)/2)-ceil(Delta/2)
      <= ceil((ceil(2sqrt(n))-4)/2)
       = ceil(sqrt(n))-2.

The two-vertex tree has both indices one and discrepancy zero, so the same bound holds when n=2. If the discrepancy is at least the integer g, the bound implies ceil(sqrt(n))>=g+2, equivalently sqrt(n)>g+1. Since n is an integer, n>=(g+1)^2+1.

The singleton tree has both indices zero and is excluded from the displayed universal upper bound, whose right side would be negative there.


## 4. Asymptotic lower constant at least four

The preceding exact elementary bound can be strengthened asymptotically. For every tree,

    er(T) <= Delta(T)+sqrt(n)+3*n^(1/4).

Consequently, for every g>=1,

    M_g >= max((g+1)^2+1, floor(((sqrt(8g+1)-3)/2)^4)+1),
    4 <= liminf M_g/g^2 <= limsup M_g/g^2 <= 16.

The second lower expression is 4g^2-O(g^(3/2)). Neither constant is asserted sharp.

### 4.1. Composition at a vertex

Delete a vertex v and let T_1,...,T_t be the resulting components, in any chosen order. Suppose T_i has an edge ranking using ranks at most r_i, with r_i=0 for a singleton. Then

    er(T) <= max_(1<=i<=t)(r_i+i).

Indeed, put K=max_i(r_i+i), reuse each component's ranks, and give the edge from v into T_i the rank K-i+1. These joining ranks are distinct, and the rank on the edge joining T_i exceeds every rank used inside T_i.

The result is an edge ranking. Equal ranks inside one component already have the required separator. For equal internal ranks in different components, their path crosses a joining edge higher than that rank. If a joining edge and an internal edge in a different component have the same rank, the joining edge of the latter component has an even higher rank and lies between them. There are no equal joining ranks.

### 4.2. Centroid induction

Write F(x)=sqrt(x)+3*x^(1/4), which is increasing for x>0. We prove

    er(T) <= Delta(T)+F(n)

by induction on n. The singleton and two-vertex trees satisfy this immediately. For 3<=n<=80, use the previously proved threshold bound

    er(T) <= Delta(T)+ceil(2sqrt(n))-4
          <= Delta(T)+2sqrt(n)-3.

Since n^(1/4)<3, sqrt(n)<3*n^(1/4), and this is at most Delta(T)+F(n).

Now suppose n>=81. Choose a centroid v: every component of T-v has at most n/2 vertices. Order those components so that n_1>=...>=n_t. Then

    t<=Delta(T),
    n_i<=min(n/2,(n-1)/i)<n/i.

By induction and the trivial unique-rank labeling,

    er(T_i) <= min(n_i-1,Delta(T)+F(n_i)).

Composition at v reduces the proof to er(T_i)+i<=Delta(T)+F(n) for every i.

If i>=sqrt(n), the trivial term gives

    er(T_i)+i <= n_i-1+i
               <= n/i-1+Delta(T)
               <= Delta(T)+sqrt(n)-1.

For i=1, use n_1<=n/2. Since n>=81,

    F(n)-F(n/2) >= (1-1/sqrt(2))*sqrt(n) > 9/4 > 1,

where 1/sqrt(2)<3/4. Hence 1+F(n_1)<=F(n).

It remains to consider 2<=i<=sqrt(n). By n_i<=n/i, it suffices to prove

    i+sqrt(n/i)+3*(n/i)^(1/4) <= F(n).

As a function of the positive real variable i, the left side is convex: it is a linear function plus positive multiples of i^(-1/2) and i^(-1/4). Its maximum on [2,sqrt(n)] occurs at an endpoint.

At i=2, the displayed bound F(n)-F(n/2)>9/4 gives 2+F(n/2)<F(n). At i=sqrt(n), the left side is

    sqrt(n)+n^(1/4)+3*n^(1/8),

which is at most sqrt(n)+3*n^(1/4) because n^(1/8)>=sqrt(3)>3/2. Both endpoints satisfy the bound. This completes the induction.

### 4.3. From rankings to witness order

The rank-pair compression lemma gives dif(T)<=ceil(er(T)/2), while sum(T)>=Delta(T). Therefore

    dif(T)-ceil(sum(T)/2) <= ceil(F(n)/2).

If the left side is at least the integer g, then F(n)>2g-2. Put x=n^(1/4). The inequality becomes

    x^2+3x>2g-2,

so

    x > (sqrt(8g+1)-3)/2.

For g>=1 the right side is nonnegative, and taking fourth powers proves the claimed lower bound. Expanding its leading terms gives 4g^2-O(g^(3/2)).

This is an analytic induction for all finite trees. No numerical estimate or finite census is a premise.

## 5. The unique smallest positive-gap tree, without a radius restriction

**Theorem.** Every tree on at most eleven vertices has

\[
\operatorname{dif}(T)=\lceil\Delta(T)/2\rceil
\le\lceil\operatorname{sum}(T)/2\rceil.
\]

Among the trees on twelve vertices, the only exception to the first equality is the tree U with a root having three children, carrying respectively three, three and two leaves. It has exact indices `(sum,dif)=(4,3)`. Consequently M_1=12, and U is the unique smallest tree with positive discrepancy.

The lower bound `dif>=ceil(Delta/2)` is elementary: incident edges at a vertex of an injectively labeled graph can use any positive distance at most twice. The upper bounds for the finite range are supplied by explicit lattice embeddings in the [complete certificate](certificates/small-tree-grid-agent50.json). There are 985 positive embeddings and one exceptional tree, covering all 986 isomorphism classes of orders 2 through 12. The singleton has both indices zero and is handled separately.

|Order|2|3|4|5|6|7|8|9|10|11|12|
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|Tree classes|1|1|2|3|6|11|23|47|106|235|551|
|Positive lattice certificates|1|1|2|3|6|11|23|47|106|235|550|

### Why the census is complete

Every finite tree with at least two vertices has a leaf. Deleting that leaf gives a smaller tree, and reversing the deletion attaches a leaf to one vertex. Starting with the singleton, closure under attachment at **every** vertex therefore generates every tree isomorphism class, by induction on its order.

The [independent certificate verifier](../sims/verify_small_tree_grid_agent50.py) checks this closure directly on the supplied certificate classes: it makes all 4,394 leaf attachments from orders 1 through 11 and verifies equality between the generated class set and the next certificate level. It also checks that no supplied classes are duplicates. Isomorphism uses the tree center or central edge, obtained by leaf peeling, and recursively sorted rooted tuples. This encoding is complete: two rooted trees have the same sorted tuple precisely when their multisets of rooted child trees agree, by induction; a tree isomorphism preserves its center or swaps the two central halves. The generator uses a different canonicalization, minimizing rooted-parenthesis strings over all vertices. The verifier imports no code from the generator.

### What each positive certificate proves

For each tree other than U the certificate lists a distinct integer vector for every vertex in dimension `ceil(Delta/2)`. The verifier checks connectedness, exactly n-1 distinct edges, injectivity, and that every edge displacement has l1 norm one. These finite integer checks establish an embedding into the unit grid. Evaluating coordinates at sufficiently separated integer powers preserves injectivity and gives at most that many absolute edge differences; the verifier also checks this scalar labeling directly. No absence-of-embedding search is used as evidence.

### The exceptional tree is handled analytically

The exceptional class is checked structurally as the root-three, leaf-count `(3,3,2)` tree. Its maximum degree is four. Root label zero, child labels `1,3,9`, and leaf labels `3^j-3^i` with distinct j different from i give an injective four-sum labeling with palette `{1,3,9,27}`. A three-dimensional unit-grid labeling gives three differences; both explicit labelings are checked by the verifier.

If two differences were enough, the root would select three of the four signed directions. There is at most one opposite pair. The available nonzero second endpoints number at most

\[
2\cdot2\cdot3-\lceil3^2/2\rceil=7.
\]

The tree requires eight distinct second-level leaves, a contradiction. This is the selected-direction lemma proved analytically in the radius-two manuscript, not a negative search result.

The certificate's SHA-256 is `d507051f08bd1eb037e401cd74921d2279f6de11288f2fa89288639c31a196a6`. The [verification record](certificates/small-tree-grid-verification-agent50.json) records the positive-label and closure checks. Reproduce from the problem directory with:

```bash
python sims/verify_small_tree_grid_agent50.py
```

The [generator](../sims/small_tree_grid_agent50.py) can regenerate candidate embeddings. Its failed searches are not proof premises; only the positive certificates, closure verification, and the analytic exceptional obstruction are used.

## 6. Constructive diagnostics and review status

The [edge-ranking construction checker](../sims/tree_gap_order_agent50.py) ([output](certificates/tree-gap-order-agent50.json)) constructs the threshold partition, verifies ranking separators and pair orientations, and checks actual injective integer labels for 627 trees up to order 1,000. These bounded examples are diagnostics only; the all-order bounds follow from Sections 1–4.

The exact radius-two minimum, the unrestricted quadratic asymptotic, and the unique gap-one minimum are separate companion claims with explicit scopes. The unbounded-gap original was externally solved before the local Q1 work; none of these claims is counted as another solution of that original. The known thirteen-vertex precursor in Harrington et al., [arXiv:2008.09265v2](https://arxiv.org/pdf/2008.09265), Example 4.3/Figure 19, is credited. Independent persistent reviews and a scoped priority check for the new quantitative statements remain required.

