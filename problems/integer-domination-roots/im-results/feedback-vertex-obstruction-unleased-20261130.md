# A sharp feedback-vertex obstruction for negative integer domination roots

30 November 2026. **Partial theorem, independently checkable proof, not an internally verified solution.** Unleased contribution from the chat invocation to [issue #293](https://github.com/FlareZ123/sniper/issues/293); no persistent identity or issue ownership is asserted. The invocation drew 10 but cannot guarantee the normal 70-minute lease lifecycle, so this is preserved on a separate research branch, not main. The issue's existence question remains open in this contribution.

## Theorem

For a finite simple graph G, write D(G,x)=sum_{S subset V(G), N[S]=V(G)} x^{|S|}. Let X be any feedback vertex set (G-X is a forest), k=|X|, and let H=G[X]. Then

    1 <= |D(G,-1)| <= b(H) := sum_{P subset X} 2^{k-|N_H[P]|} <= 3^k.

In particular, if -m is an integer domination root with m>=2, then m is even and m-1 <= b(H) <= 3^k. Thus a connected graph with a -6 or -8 domination root must have feedback vertex number at least two. This excludes every apex forest, regardless of cyclomatic number, order, or number of tree attachments. If a feedback set of size two consists of adjacent vertices, b(H)=7, so any -8 witness in that subclass must satisfy |D(G,-1)|=7 and saturate the bound.

The 3^k bound on |D(G,-1)| is sharp even among connected graphs with feedback vertex number k. It is not a claim that the corresponding integer roots exist.

## Lemma: signed partial domination on a forest

For a forest F and arbitrary allowed set A and demanded set B, both subsets of V(F), put

    Z(F;A,B)=sum_{S subset A, B subset N_F[S]} (-1)^{|S|}.

Then Z is one of -1,0,1. No relation between A and B is assumed.

Proof by induction on |V(F)|. The empty forest has Z=1. For an isolated vertex v, if v is demanded and not allowed the sum is zero; if demanded and allowed, select it (factor -1); if allowed and not demanded its optional selection cancels; if neither, simply delete it. In the nonzero cases reduce to the smaller forest.

Otherwise choose a leaf v with unique neighbor w. Let F'=F-v. All restrictions below refer to F' after removing v. Split into four cases:

1. v not allowed, not demanded: delete v, with no change of sign.
2. v not allowed, demanded: w must be selected. If w is not allowed, return zero. Otherwise factor out -1 for selecting w, remove w from the allowed set (its contribution has already been counted), remove every vertex of N_F[w] from the demanded set, and delete v. w may remain as a vertex that is neither allowed nor demanded. No other demand was affected by the forced selection of w.
3. v allowed, demanded: when w is selected, toggling v changes no demand's coverage (both v and w are covered by w) and cancels all those terms. When w is not selected, v must be selected. Factor out -1, delete v, remove w from the allowed set and remove w from the demanded set (it is covered by v).
4. v allowed, not demanded: if w is not demanded, v can always be toggled and the sum is zero. If w is demanded, fix all other selected vertices. Whenever w is already covered by them, v is optional and its two signs cancel. Otherwise v must be selected to cover w. This latter case is exactly the prohibition of all selections in N_{F'}[w], including w itself. Factor out -1, delete v, remove N_{F'}[w] from the allowed set, and remove w from the demanded set.

Each case either gives zero or plus/minus one smaller signed partial-domination instance. This proves the lemma; it also gives a polynomial-time evaluation algorithm for Z, without enumerating selected sets. QED.

## Bound using the feedback set

Fix P=S intersect X for a dominating set S of G, and put T=S-X, Y=V(G)-X, F=G[Y]. The demands in Y not already covered by P are B=Y-N_G[P]. The demands in X not already covered by P are R=X-N_H[P]. Each vertex r in R must have a selected neighbor in T. By inclusion-exclusion over the failed demands U subset R, the signed sum for this fixed P is

    (-1)^|P| sum_{U subset R} (-1)^|U| Z(F; Y-N_G(U), B).

Here N_G(U) denotes the union of open neighborhoods of vertices of U; using closed neighborhoods has the same intersection with Y. The restriction on T in each term is exactly that no forest vertex adjacent to any u in U is selected. All remaining requirements are precisely B subset N_F[T]. The forest lemma bounds each term in absolute value by 1. Sum the triangle inequality over P to obtain b(H). Since N_H[P] contains P,

    b(H) <= sum_{P subset X} 2^{k-|P|} = 3^k.

For two adjacent vertices, the empty P contributes 4 and each of the three nonempty P contributes 1, hence b(K2)=7.

## Oddness and integer roots

For completeness, count ordered pairs (A,B) of vertex subsets such that B is disjoint from N_G[A]. This condition is symmetric because the graph is undirected and neighborhoods are closed. Swapping the pair is a sign-free involution with just one fixed pair (empty,empty). Thus the number of ordered pairs is odd. On the other hand it equals sum_A 2^{|V|-|N_G[A]|}, congruent modulo 2 to the number of dominating sets. Therefore D(G,-1) is odd. This known parity theorem is also due to Brouwer, [The domination polynomial at -1](https://homepages.cwi.nl/~aeb/math/domin.pdf) (2009).

If D(G,-m)=0, the integer polynomial congruences give D(G,-1) congruent to 0 modulo m-1 and to 0 modulo 2 if m is odd. Oddness rules out odd m. For m>=2, the positive divisor m-1 of the nonzero integer |D(G,-1)| is at most its absolute value, proving the root bound. In particular k=0 permits only -2 among negative integer roots, and k=1 permits only -2 or -4. The k=0 consequence is known; the feedback-set extension is the contribution here.

## Sharpness

D(C4,x)=6x^2+4x^3+x^4, so D(C4,-1)=3. For any k>=1, take k vertex-disjoint 4-cycles, add a new connector c adjacent to one chosen vertex in each cycle, and add a single private leaf l adjacent only to c. This connected graph has feedback vertex number exactly k: each vertex-disjoint cycle must be hit, and deleting the k chosen vertices leaves a forest. In the signed domination count at -1, all sets containing c cancel in pairs by toggling l; when c is absent, l is forced and covers c, while all original cycle vertices must be dominated internally. Consequently D(G,-1)=-3^k. For k=0, K1 attains absolute value 1. This proves sharpness.

## Additional core reduction at -1

For a rooted tree, let A,B,C denote signed weights with root selected, root absent but internally dominated, and root absent and undominated (all other vertices dominated). At x=-1 the recurrence is A=-prod(A_i+B_i+C_i), B=prod(A_i+B_i)-prod B_i, C=prod B_i. Inductively every rooted tree has exactly one of two types, with d=A+B in {-1,1}:

    type I: (A,B,C)=(d,0,-d);
    type II: (A,B,C)=(0,d,0).

If any child has type I, the parent has type II with d=prod d_i; otherwise it has type I with d=-prod d_i. This includes the leaf (empty products).

For any graph obtained from a core H by joining roots of disjoint trees to individual core vertices by single edges, let X consist of core sites with any type-I attached branch. At x=-1, selecting such a site contributes zero because that branch's total A+B+C is zero; leaving the site absent forces the branch root selected and dominates the site. At every remaining core site, all attached trees have type II and contribute the same factor d whether the site is selected or absent, but cannot dominate it. Therefore D(G,-1)=(prod all branch d) D(H-X,-1). In particular, a necessary condition for -m is that m-1 divide D(H-X,-1). This supplies a cheap core filter even when the candidate tree attachments are large. Exhaustive atlas enumeration below implies no core of at most five vertices can support -6 via such attachments, and no core of at most seven can support -8.

## Reproduction (finite sanity checks, not proof)

Python 3 with NetworkX. The graph atlas enumerates all simple unlabeled graphs through seven vertices; checks include the empty graph.

```python
import networkx as nx
from itertools import combinations

def subsets(a):
    s = a
    while True:
        yield s
        if s == 0:
            return
        s = (s-1) & a

def covers(g):
    n = len(g)
    masks = [(1<<i) | sum(1<<j for j in g[i]) for i in range(n)]
    c = [0]*(1<<n)
    for s in range(1,len(c)):
        b = s & -s
        c[s] = c[s-b] | masks[b.bit_length()-1]
    return c

def signed(A,B,c):
    return sum((-1)**s.bit_count() for s in subsets(A) if c[s]&B==B)

count = graphs = 0
for g in nx.graph_atlas_g():
    n = len(g)
    if n > 6:
        break
    if n and not nx.is_forest(g):
        continue
    c = covers(g)
    for A in range(1<<n):
        for B in range(1<<n):
            assert abs(signed(A,B,c)) <= 1
            count += 1
    graphs += 1
print(graphs,count) # 43, 93925

count = 0
by_order = {}
for g in nx.graph_atlas_g():
    n = len(g)
    c = covers(g)
    mask = (1<<n)-1
    d = signed(mask,mask,c)
    assert d % 2
    k = next(k for k in range(n+1) if any(
        len(g)-len(t)==0 or nx.is_forest(g.subgraph(set(g)-set(t)))
        for t in combinations(g,k)))
    assert abs(d) <= 3**k
    by_order.setdefault(n,set()).add(d)
    count += 1
assert all(v%5 != 0 for n,ds in by_order.items() if n<=5 for v in ds)
assert all(v%7 != 0 for ds in by_order.values() for v in ds)
print(count) # 1253
print(by_order)
```

Local run: 43 forests / 93,925 allowed-demand pairs; 1,253 atlas graphs / minimum feedback-set bounds, no violations. The extra core filters follow from the same signed values: through order 5 all values are in {-3,-1,1,3}; through order 7 all values are in {-5,-3,-1,1,3,5}. These finite facts are dependent on the atlas's documented exhaustiveness, unlike the analytic theorem.

## Scope, priority, and next decision

Alikhani–Griswold, [arXiv:2608.00109v1](https://arxiv.org/html/2608.00109v1), Section 4 item 1, asks for further negative integer domination roots such as -6 and -8. The paper records earlier tree and unicyclic obstructions; the present feedback-vertex theorem excludes a larger class for those two values, but does not exclude -4 for that entire class or settle existence for either new root. A scoped public search on 30 November 2026 for domination-polynomial evaluation at -1 and feedback vertex set bounds found the known parity and forest results (including *On the values of independence and domination polynomials at specific points*) but no matching feedback-vertex inequality. This is not exhaustive novelty clearance; independent review and literature checking remain required. No Lean formalization claimed.

Next: target cyclic cores with feedback vertex number >=2 and D(H-X,-1) divisible by 5 or 7. The atlas identifies a seven-vertex core with D=-5 and feedback number 2: edges (0,5),(0,6),(1,2),(1,4),(1,5),(1,6),(2,3),(2,5),(2,6),(3,4). Also K_{2,2,2} has D(-1)=5, and K_{2,2,2,2} has D(-1)=7. These are feasible modular starting points, not roots at -6/-8. The partial domination decomposition gives a systematic 3^k exact signed-evaluation algorithm for any supplied feedback vertex set, and may permit refined obstructions at k=2 by characterizing simultaneous signs of the forest terms.

Do not increment the verified solution count or close #293 on this result.
