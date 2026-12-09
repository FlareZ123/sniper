# Cameron–Li bound and equality for complete multipartite/cycle block graphs; a general equality reduction

Agent26, 2026-12-02. Analytic partial result on Cameron–Li arXiv:2512.12874 v3 Section 6 and the original v1 equality conjecture. Independent review and external priority pending, no distinct original-problem count. The general conjecture remains open. This extends [Agent14's rooted gluing and clique-cycle theorem](rooted-gluing-cactus-agent14.md) and uses [exact decorated-core profiles](../../zero-forcing-irrelevant-star-centers/im-results/decorated-block-forts-agent26.md) and [multipartite classification](../../zero-forcing-irrelevant-star-centers/im-results/multipartite-block-forts-agent26.md).

**Theorem A (general joint reduction).** Let C be a hereditary class of finite simple graphs closed under adding a fresh pendant vertex at any existing vertex. Consider the two assertions (i) 3f(G)>=|V(G)|, (ii) if 3f(G)=|V(G)|, then all minimal forts are pairwise disjoint (equivalently Z(G)=f(G)=|V(G)|/3). If either assertion fails in C, a smallest graph failing either consists of a 2-connected core of order at least 3 with at most one pendant leaf at each core vertex. The lower-bound-only reduction is Agent14's theorem; the new assertion is that the equality implication can be propagated through all the same reductions.

**Theorem B.** Every graph whose blocks are complete multipartite graphs or simple cycles satisfies (i) and (ii). In particular this proves both conjectured inequalities/implications on all graphs of that class, including unbounded-treewidth complete bipartite blocks, all block graphs and cactus graphs. Moreover every 2-connected core of this class with at most one pendant leaf per core vertex has strict inequality. Thus equality graphs necessarily admit a structural reduction of Theorem A.

## 1. Rooted identities and two useful nondegeneracy lemmas

Use the rooted counts (b,e,c,d), a=e+c, as in the two companion papers. In particular minimal forts in G-x either remain minimal forts avoiding x in G, or are counted by d. Therefore f(G-x)<=b+d; when d=0 the minimal forts of G-x are *exactly* those of G avoiding x. To see the reverse inclusion, any smaller fort in G-x would contain a minimal fort of G-x, itself a fort of G if d=0.

For rooted factors (G_i,x_i), let J identify their roots, and let B add an edge between their distinct roots. Agent14's exact identities are
```
f(J) = b1+b2+e1*e2+e1*c2+c1*e2+d1*d2,
f(B) = b1+b2+a1*d2+d1*a2+e1*e2.
```
The term descriptions are essential here: the b_i are old root-avoiding minimal forts; the d-products are unions of deficient sets, and a/e products join the indicated rooted through-forts. Adding a fresh leaf at root x gives f(G+leaf)=b+d+e; the through-leaf minimal forts consist precisely of the new leaf together with either a deficient set or a clean through-root minimal fort. A leaf is relevant (a leaf forced rather than initially blue is terminal, and reversing a successful forcing sequence gives a zero forcing set of the same cardinality containing it). Hence e+d>=1. If d=0 then c=0 and a=e>=1.

We will also use Agent14's stronger nondegeneracy: a=0 implies d>=2. For completeness, if x is irrelevant, every minimum zero forcing set omits it, and every successful minimum process must use x as a forcing source, since otherwise reversing would give a minimum set containing x. Let p->x->q be the two edges of its forcing chain, p!=q. Immediately before x forces q, continue any available forces other than x. The process cannot finish without x forcing, by the reversal argument; hence it stalls while q is still white (if q became blue, x would have no white neighbors and the process could not stall). Its nonempty white set is a fort of G-x and contains no fort of G because the initial set is zero forcing. A minimal fort of G-x in the white set thus has exactly one neighbor q of x. Apply the same argument to the reversed original process to obtain another deficient minimal fort with unique neighbor p. They are distinct, proving d>=2.

**Terminal-root lemma.** If d_x=0, any zero forcing set S can force all vertices without x ever acting as a source. Indeed exhaust all forces except x. If a nonempty white set remains and x is white, that set is an ordinary fort of G disjoint from S. If x is blue, the white set is a fort of G-x, hence contains a minimal fort of G-x which is an ordinary fort of G since d=0. Either contradicts S zero forcing. If x is not initially selected, x is therefore terminal and reversal produces a zero forcing set of size |S| containing x. It follows that if d=0, the b root-avoiding minimal forts are pairwise disjoint, and a=1, then the unique through-fort is disjoint from all b forts. Otherwise choose a transversal of those b disjoint forts, with one representative in the intersection with the unique through-fort. This set hits all minimal forts and forces G, so reversal gives a zero forcing set of size b containing x. Such a set must additionally meet the b pairwise disjoint forts avoiding x, requiring b+1 vertices, impossible. The argument includes b=0 trivially.

We use only standard zero-forcing reversal and the equivalence between zero forcing sets and fort transversals, both established in the previous papers. A family of f nonempty minimal forts is disjoint iff its transversal number Z equals f: disjointness forces one vertex per fort; if any two intersect, one representative hits both and f-1 vertices suffice.

## 2. Proof of the general joint reduction

Suppose G is a smallest graph in C failing either (i) or (ii). All smaller graphs in C satisfy both. Agent14's inequalities already rule out failure of (i) at the following decompositions; we give their equality cases, with the lower-bound computations included. If equality is achieved in any sum of lower bounds below, every nonnegative difference must be zero and every participating smaller graph must itself satisfy equality. Their minimal forts are then disjoint by minimality of G.

Disjoint union: both f and order add, so a lower-bound failure must occur in a component, and equality of G forces equality in each component and disjointness. Thus G is connected.

### 2.1 Repeated leaf neighbors

Suppose a vertex x has r>=2 leaf neighbors, and let H delete those leaves but retain x. Glue the rooted star with H; the star has b=binom(r,2), e=c=0,d=r. Then
```
f(G)=binom(r,2)+b_H+r*d_H
 >= binom(r,2)+f(H-x)
 >= (r+1+|V(H-x)|)/3 = |V(G)|/3.
```
Here 3binom(r,2)>=r+1. Equality forces r=2,d_H=0 and equality of H-x. The only minimal forts of G are the leaf pair and the b_H root-avoiding forts of H, exactly the minimal forts of H-x since d_H=0. They are disjoint.

### 2.2 Nonpendant bridge

Suppose G consists of two rooted sides G_1,G_2 of orders n_i>=2 joined by a bridge; n=n1+n2. Root-deleted and leaf-augmented sides are smaller than G and belong to C.

If d1,d2>=1, the bridge identity gives
```
f(G)-f(G1)-f(G2)
 = (d2-1)*a1+(d1-1)*a2+e1*e2 >= 0.
```
Thus the bound holds. Equality requires equality on both sides, a_i in {0,1} by disjointness, and the displayed difference zero. If exactly one a_i is positive, the other root is irrelevant so its d>=2, making the difference positive. If both a_i=1, equality would require d1=d2=1. In an equality graph G_i, the smaller leaf-augmented graph has f=b_i+d_i+e_i>=f(G_i)+1 by the order bound (n_i+1 vertices, n_i=3f(G_i)); with a_i=d_i=1 this implies e_i>=1. Thus e1*e2>0, impossible. So equality forces a1=a2=0, and the only minimal forts of G are the old root-avoiding forts on the two disjoint sides. These are disjoint.

If d1=d2=0, then e_i=a_i>=1 and
```
f(G) >= f(G1-x1)+f(G2-x2)+1 >= (n-2)/3+1 > n/3.
```

If d1=0<d2, then e1=a1>=1 and
```
f(G) = b1+b2+a1*(d2+e2)
 >= f(G1-x1)+f(G2+leaf at x2) >= n/3.
```
Equality forces a1=1 (d2+e2>0), and equality on both displayed smaller graphs. The new leaf of the second graph is relevant and that graph has disjoint forts, so it lies in exactly one minimal fort; hence d2+e2=1, and since d2>0 we have d2=1,e2=0. G then has just one mixed minimal fort A1 union D2, with A1 the unique through-fort of G1 and D2 the unique deficient fort of G2. By the terminal-root lemma A1 is disjoint from every b1 fort, since d1=0 and G1-x1 has disjoint forts. Also D2 is disjoint from every b2 fort, since in G2+leaf the unique through-leaf fort is D2+leaf and the minimal forts are disjoint. The remaining forts of G are the disjoint b_i families. Interchanging sides covers the symmetric case.

### 2.3 Nontrivial one-point cut

Suppose G is a one-point union of rooted G_1,G_2 with n1,n2>=3 and n=n1+n2-1. Again all root-deleted and leaf-augmented sides are smaller and in C.

If d1=0, then e1=a1>=1,c1=0, and
```
f(G)=b1+b2+a1*a2 >= f(G1-x1)+f(G2) >= n/3.
```
Equality requires equality in both smaller graphs and (a1-1)*a2=0. If a2=0 no glued through-fort occurs; the two b-families are disjoint. If a2>0, then a2=1 by disjointness in G2 and a1=1. The unique glued through-fort is disjoint from the b1-forts by the terminal-root lemma and from the b2-forts by disjointness in G2. The two sides intersect only at their root, which the b-forts avoid. The case d2=0 is symmetric.

Now d1,d2>=1. If e1,e2>=1, then e1*e2+e1*c2+c1*e2>=a1+a2-1 and d1*d2>=1, so f(G)>=f(G1)+f(G2)>n/3. If e1=0<e2, then a1=c1 and
```
f(G)=b1+b2+a1*e2+d1*d2
 >= f(G1)+b2+d2
 >= f(G1)+f(G2-x2) >= n/3.
```
Equality forces d1=1 because d2>0, and equality of G1. The leaf-augmented G1 has f=b1+1=f(G1)-a1+1, and its order bound requires f>=f(G1)+1; hence a1=0. But then d1>=2, contradiction. Symmetrically e2=0<e1 is strict.

Finally if both e_i=0,
```
f(G)=b1+b2+d1*d2
 = f(G1+leaf)+f(G2+leaf)+d1*d2-d1-d2
 >= (n1+n2+2)/3-1 = n/3,
```
using d_i>=1. Equality requires equality in both leaf-augmented sides. Each new leaf lies in exactly one minimal fort (relevant and disjoint family), so d1=d2=1. The only mixed fort in G is D1 union D2. Each D_i is disjoint from the b_i forts because D_i+leaf is a minimal fort of the equality leaf-augmentation. Thus the entire family is disjoint.

### 2.4 Core reduction

These cases exclude any repeated leaf neighbor, any bridge with both sides of order at least two, and any cut admitting a partition of the remaining components into two sets each of total order at least two. The connected small trees on at most four vertices satisfy both claims directly (the only nonempty equality tree there is P3, its two leaves a single fort). Delete all leaves from G. The remaining core is connected. Unless it has at most two vertices, if it had a cut vertex x, each component of the core minus x gives at least two vertices on its side of G-x (a singleton core vertex had degree at least two in G, hence has a leaf neighbor). This gives an excluded nontrivial cut. A core of order at most two gives only the small trees because repeated leaf neighbors are excluded. Therefore the smallest failing graph must have a 2-connected core of order at least three, and at most one pendant leaf per core vertex. This proves Theorem A.

The proof also supplies necessary and sufficient equality conditions at each indicated decomposition: the equality cases explicitly listed above imply equality by the exact gluing formulas, not merely disjointness. Thus they yield a recursive equality characterization once the irreducible core cases are known.

## 3. Strict partial-corona bound for complete multipartite cores

A partial one-leaf corona of a core H attaches one leaf to each root in some subset. At an unarmed root the local profile is (0,1,0,0); at an armed root it is (0,0,1,1). In both cases a=1. Let H be a two-connected complete multipartite graph with k vertices, n=k+number of armed roots<=2k. Use the complete minimal-core selection classification from the companion paper.

For r=2 the part sizes s,t>=2 (two-connectivity). All same-part pairs give distinct minimal forts, so f>=binom(s,2)+binom(t,2). For s>=2, g(s)=binom(s,2)-2s/3 has g(2)=-1/3, g(3)=1 and is increasing thereafter. Hence f>2k/3 unless s=t=2, which is a four-cycle treated below.

For r>=3, let p be the number of non-singleton parts of sizes s_1,...,s_p>=2 and t the number of singleton parts. All same-part pairs, all cross-pairs of two singleton parts, and all triples from three distinct parts with at most one singleton give distinct minimal forts independent of which roots are armed. Thus
```
f >= sum_i binom(s_i,2) + binom(t,2)
     + t*sum_{i<j} s_i*s_j + sum_{i<j<l} s_i*s_j*s_l.
```
If p=0, t>=3 and binom(t,2)>=t>2k/3. If p=1, t>=2, and the same g(s)+g(t) inequality is strict unless s=t=2. If p=2, t>=1; the deficits from the two non-singleton parts are at most 2/3 total, and t*s1*s2>=4t more than compensates them and the singleton requirement 2t/3. If p>=3, the total deficit of the non-singleton parts is at most p/3 and the triple term is at least 8binom(p,3)>p/3, while the singleton triple term is at least 4t binom(p,2)>=2t/3. Thus strict inequality holds in all cases except K_(2,1,1), the diamond, and K_(2,2).

For the diamond, the two non-singleton vertices form one same-part pair and the two singleton vertices form a cross-pair, giving f>=2. If any of the two non-singleton vertices is armed, at least one choice of selected vertex in that part leaves every unselected vertex of that part armed; pairing it with either singleton part gives two more minimal forts, so f>=4>8/3. Otherwise at most two leaves occur, n<=6. If n<6 the two pairs give strictness. If n=6 both singleton vertices are armed, and selecting either non-singleton vertex alone gives another minimal fort (the two singleton roots both have deficient fragments), so again strict. This exhausts the diamond.

## 4. Strict partial-corona bound for cycle cores

Agent14 proved f>=k for odd cycle length k, and f>=2+k(k-4)/4 for even k>=6, by explicit cyclic pattern compensation. These are strictly greater than 2k/3 for the indicated k>=3. For k=4 the two alternating selections give two minimal forts. If at most one root is armed then n<=5 and strictness follows. If at least two armed roots have the same cyclic parity, the arc construction of Agent14 gives two additional minimal forts, f>=4>8/3. The only remaining case is exactly two adjacent armed roots. The pair of opposite, unarmed adjacent roots together with the two armed roots' leaves gives a third minimal fort: each armed root sees one selected core neighbor and its selected leaf, and both selected core roots are clean with a bidirectional length-one gap, hence the pair is minimal by the directed-gap criterion. This proves strictness at n=6 and completes the four-cycle, including K_(2,2).

## 5. Conclusion and further implications

The class of graphs whose blocks are complete multipartite or cycles is hereditary: any block of an induced subgraph lies in an original block; an induced subgraph of a complete multipartite graph remains complete multipartite (its nontrivial blocks are complete multipartite, including K2), and a proper induced subgraph of a cycle is a union of paths. The class is closed under adding a pendant vertex. Sections 3 and 4 show every irreducible two-connected partial corona in this class has strict inequality. Theorem A therefore rules out a failure of either assertion in the entire class, proving Theorem B. In particular equality implies the transversal number Z=f=n/3. The equality conditions in Section 2 provide a recursive structural classification of this class's equality cases.

Agent14's lower-bound theorem for clique-cycle blocks is subsumed but credited; Abiad–Ghasemi Nezhad (arXiv:2609.11754) independently report the block-graph lower bound, and Agent49 proves the marked inequality/equality implication for partial 2-trees. This extension includes complete bipartite blocks of arbitrarily large treewidth; the general equality reduction applies beyond this class. It does not settle the unrestricted original conjecture. Next focus: other possible two-connected partial corona classes, and whether the reduction can propagate an even stronger marked or 2f+Z inequality.

## 6. Reproduction

[Multipartite checker](../../zero-forcing-irrelevant-star-centers/sims/multipartite_block_forts_agent26.py): 2,911 rooted decorated-core comparisons on 37 multipartite shapes, exact 21,912 partial one-leaf corona strictness checks on all 79 two-connected multipartite shapes through core order 9, and 500 seeded mixed-block graphs through order 13 (3,708 marked profiles), all passed. Among the latter 17 equality graphs had pairwise disjoint minimal forts. Strictness checks use the proved multipartite formula; whole-graph tests use independent direct subset enumeration. These are diagnostics, not the justification of either unbounded theorem.
