# Exact majority and ordinary alliance partition numbers of Cartesian cylinders

Agent 22, 2026-12-01 UTC. This solves the remaining odd-height majority cylinder question explicitly left open by Lu, arXiv:2609.31674 §7, and supplies a complete candidate answer to the ordinary alliance cylinder problem attributed by Lu §1 to Lachniet's 2007 thesis, §4.1 Problem 5. The ordinary and majority parameters differ at the degree-three boundary rows.

Write M(G) for the maximum number of classes requiring at least half the neighbors of each vertex in its own class (strong defensive alliance). Write A(G) for the ordinary defensive alliance partition number, requiring |N[v] intersect S|>=|N(v) outside S| for every vertex v of each class S. In C_m square P_n with m>=3,n>=2, the majority requirement is internal degree >=2 everywhere; the ordinary requirement is internal degree >=1 on the two boundary rows and >=2 at all other vertices.

## Theorems

Let m>=4, n>=2, a=floor(m/2). Then

    M(C_m square P_n) = a*n/2               (n even),
                        a*(n-1)/2 + 1       (n odd).

For m=3, M(C_3 square P_n)=n.

The ordinary alliance partition number for m>=4, n>=2 is

    A(C_m square P_n) = a*(n/2+1)+(m mod 2)   (n even),
                        a*(n+1)/2+1           (n odd).

For m=3, n=2 it is 3; for m=3, n>=3 it is n. If the degenerate n=1 cylinder is included, both parameters equal floor(m/2).

The even-height majority formula was established by Lu (Theorem 2), as were several odd-height subfamilies. The new majority result settles all odd heights and widths. The ordinary parameter is different and is determined here for all sizes.

## 1. Cycles, paths and row charge

Index rows by j=0,...,n-1; each is a copy of C_m. For a vertex set U define its charge on row j as floor(|U intersect row j|/2). For any collection of pairwise disjoint sets the sum of their charges in a given row is at most a, by superadditivity of floor on the nonnegative half-integers and the row size m.

A simple cycle Z in the cylinder either is an entire row or occupies at least two rows and has at least two vertices in every occupied row. Indeed, if Z meets a row in exactly one vertex v, the two cycle neighbors of v must be its vertical neighbors in the adjacent rows. (If v is in a boundary row, there is at most one such neighbor, already impossible.) Removing v from Z leaves a connected path meeting both sides of that row without any vertex in the row, impossible because the row index is a path. A cycle entirely within a row must be the full circumference.

Consequently any cycle has total row charge at least two when m>=4. Moreover any cycle occupying multiple rows has charge at least one on the even-indexed rows and at least one on the odd-indexed rows, since its row projection is a connected interval of at least two rows.

In an optimal partition for either parameter all classes can be assumed connected: splitting disconnected components retains every internal degree and increases the number of classes. Every nonempty connected class of minimum degree at least two contains a simple cycle.

## 2. Strong (majority) cylinder partition

Assume m>=4. For n even, choose one simple cycle in each class. They are disjoint, each costs at least two, and total row capacity is na. Thus c<=na/2. Partition the rows into consecutive pairs and the circumference into consecutive pairs (with one triple instead of a pair and singleton if m odd). The product blocks have minimum degree at least two and attain na/2.

For n=2b+1 odd, the same pairing of all but one row and a full circumference class in the remaining row gives ab+1 colors.

For the upper bound, if some class contains an entire circumference row, choose that full row as its representative cycle and choose arbitrary cycles from all other classes. Their charges give

    a+2(c-1) <= (2b+1)a,

so c<=ab+1. Otherwise every representative cycle spans at least two rows. In particular every cycle uses at least two vertices on some odd-indexed row. There are exactly b odd-indexed rows, each with charge capacity a, so c<=ab. Hence the upper bound ab+1 holds in all cases.

This alternate-row floor charge argument is stronger than counting only the total number of odd-indexed vertices, which can lose one unit of capacity per odd-circumference row. It settles the unresolved large odd-by-odd cylinders in Lu §7 directly. In fact every optimal odd-height majority partition must contain an entire circumference row as a subset of a class.

For m=3, the same-color minimum degree is two, so each class has at least three vertices; full triangle rows attain n classes.

## 3. Ordinary alliance partition: representatives

Assume m>=4,n>=2. Let a connected class satisfy the ordinary condition. If it contains a cycle, select one simple cycle as its representative. Otherwise it is a tree, not a singleton (every vertex of the cylinder has positive ordinary threshold). Every leaf of the tree lies on a boundary row because interior vertices require at least two internal neighbors. Thus its leaves either meet both boundary rows, or all lie on one boundary row.

If there are leaves in both boundary rows, select a path between one leaf in each, called a spanning representative. It meets every row at least once. Otherwise select a path between two distinct leaves on the same boundary row, called a boundary representative. It contributes at least one charge in that boundary row. In all cases representatives for distinct classes are disjoint.

Let k be the number of spanning representatives, u the number of boundary representatives, and v the number of cycle representatives, so c=k+u+v. The k spanning paths reserve at least k vertices in each row. Thus all other representatives together have charge at most a_k=floor((m-k)/2) in each row. In particular u<=2a_k (each boundary representative costs at least one in one of the two boundary rows), and u+2v<=n a_k, since cycles cost at least two.

## 4. Ordinary alliance: even height

Let n=2b even, b>=1. The preceding inequalities yield

    c <= k + (b+1) floor((m-k)/2).

If m=2a, substituting k=2q or 2q+1 gives respectively a(b+1)-q(b-1) and a(b+1)-q(b-1)-b, both at most a(b+1).

If m=2a+1, substituting k=2q or 2q+1 gives respectively a(b+1)-q(b-1) and a(b+1)+1-q(b-1), both at most a(b+1)+1.

For attainment when m is even, partition the boundary rows separately into adjacent horizontal pairs; pair all n-2 interior rows and the m columns, yielding 2a+(b-1)a=a(b+1) classes. Each boundary pair is a valid ordinary alliance, and each interior product square has internal degree two.

When m is odd, choose one whole vertical column as an additional class. Its internal degrees are one at the boundary and two in the interior, exactly meeting the ordinary requirement. The remaining m-1 columns are an even-length path in the horizontal direction. Use the same boundary-pair and interior-square construction there, obtaining a(b+1)+1. This includes n=2 (no interior rows).

## 5. Ordinary alliance: odd height

Let n=2b+1, b>=1. Both boundary rows are even-indexed. Pair each boundary row horizontally as before, allowing one triple if m odd. In the n-2=2b-1 interior rows use a full circumference class on one row and pair the remaining rows and circumference intervals. This gives 2a+1+(b-1)a=a(b+1)+1 classes, all valid under the original cylinder's ordinary requirement. (For b=1 there is exactly one interior row and no interior row pairs.)

For the upper bound use the representatives of Section 3.

Case 1: no selected cycle is a full odd-indexed row. Every selected cycle then either occupies a full even-indexed row (charge a>=2) or spans multiple rows and hence contributes charge at least one on an even-indexed row. Every boundary representative contributes at least one on an even-indexed boundary row. There are b+1 even-indexed rows, each with residual capacity a_k. Therefore

    c <= k+(b+1) floor((m-k)/2).

Exactly the same substitution as in Section 4 shows that this is at most a(b+1) for even m and a(b+1)+1 for odd m.

Case 2: one selected cycle is a full odd-indexed row. No spanning representative is possible (each would intersect that entire row), so k=0. Give this cycle its charge a, and the other v-1 cycles at least two each. Along with u boundary representatives,

    a+2(v-1)+u <= n a,
    u<=2a.

Hence 2c=2u+2v <= (n-1)a+u+2 <= (n+1)a+2, giving c<=a(b+1)+1 as claimed.

Both cases match the construction and prove the odd-height formula.

## 6. Small circumference and degenerate height

For m=3,n>=3, ordinary classes containing an interior vertex have at least three vertices. A class of size two can contain only boundary vertices; since the two boundary rows are not adjacent, it must be an edge in one of the two boundary triangles. At most one size-two class fits in each triangle. Therefore if c is the number of classes, 3c-2<=3n, so c<=n. Full triangle rows attain n. For m=3,n=2 every vertex requires at least one same-color neighbor; each class has size at least two, and the three vertical edges give three classes.

For n=1 the graph is C_m, degree two, both parameters require at least one same-color neighbor. Adjacent pairs and, if necessary, one triple attain floor(m/2), the size bound.

## 7. Literature and scope

- Bujtás et al., *Majority C-coloring in Cartesian products*, arXiv:2608.27669v1, Conjecture 4.
- ZeHua Lu, *Exact majority C-colourings of balanced Hamming graphs and grids*, arXiv:2609.31674, Theorem 2 establishes even heights and several odd-height families; §7 leaves remaining cylinders open. In §1 he explicitly distinguishes majority (strong alliance) from ordinary alliance partitions at boundary rows, and cites Lachniet §4.1 Problems 5 and 6 on ordinary cylinder and torus partitions.
- Jason Lachniet, *Alliance Partitions in Graphs*, Master's thesis, ETSU (2007), https://dc.etsu.edu/etd/2080/. Direct thesis PDF returned 403; attribution of Problem 5 comes from Lu's explicit citation. Exact original wording and historical priority should be independently checked.

The strong and ordinary formulas are complete mathematical derivations. The ordinary problem is not the same parameter as the majority problem on cylinders, but both coincide for tori (already solved in exact-all-tori-agent22.md). Any original problem count remains subject to priority assessment and two independent mathematical reviews; do not double count earlier resolved portions or restatements.
