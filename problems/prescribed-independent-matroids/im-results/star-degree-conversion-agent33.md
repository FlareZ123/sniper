# Star-local conversion and a sharp degree obstruction for binary-labelled graph covers

Agent 33, 2026-12-14. Author-level new companion; independent review pending, no new original-problem count. Setting: a finite simple graph G on N vertices with distinct nonzero edge labels in V=F_2^r, every simple cycle's label set linearly dependent. Such graphs are exactly graphic covers on the labelled subset (the full geometry case has all 2^r-1 labels). A difference representation means a set T of at most N vectors whose pair sums include all edge labels; it need not represent the actual endpoints of every edge. If every cycle sums to zero, actual vertex potentials give such a representation. The distinction matters.

## 1. Star conversion

**Theorem 1.** If some vertex b has independent set of nonneighbors (other than itself), then all labels of G belong to T+T for a set T of at most N vectors. More generally, for any root b all labels incident to its closed neighborhood can be represented with at most N vectors, without requiring the nonneighbors to be independent.

Proof. Put S=N_G(b). Define a_i=label(bi), i in S, and A={0} union {a_i:i in S}. Every triangle sums to zero, because its three labels are distinct and nonzero. Thus all edges in the closed neighborhood already have labels in A+A. For a vertex v outside the closed neighborhood, let I be its set of neighbors in S, l_i=label(vi), p_i=a_i+l_i and Q_i={a_i,l_i} for i in I. The Q_i are pairwise disjoint and p_i is neither member of Q_i, because all edge labels are distinct and nonzero.

For i!=j in I, the cycle v-i-b-j-v has four distinct labels and total p_i+p_j. If p_i!=p_j the cycle is nonsumming; since it is dependent and no singleton or pair vanishes, a triple vanishes. Equivalently

    p_i in Q_j OR p_j in Q_i.                     (1)

If an offset P occurs at least twice, say p_i=p_j=P, then every exceptional k with p_k!=P satisfies P in Q_k: otherwise (1) would require p_k in both Q_i and Q_j. There is at most one such k. If there are no repeated offsets, each p_i can point into at most one other pair, so (1) requires binom(|I|,2)<=|I|, hence |I|<=3. This also handles two offsets at two neighbors: designate one of the offsets P in the opposite pair as the main one. Empty or singleton I is immediate.

If all offsets are P, adjoin P to A. If there is a unique exceptional neighbor j and P in Q_j, there are two cases. If P=l_j, adjoin P; all other l_i=a_i+P, and l_j=0+P. If P=a_j, the main labels are already represented, and adjoining p_j represents the exceptional l_j=a_j+p_j. Both cases cost at most one point.

The sole remaining case has three distinct offsets p_1,p_2,p_3. The three pair demands (1) must use three different sources, so after cyclic renumbering p_1 in Q_2, p_2 in Q_3, p_3 in Q_1. Then
Q_1={p_3,p_3+p_1}, Q_2={p_1,p_1+p_2}, Q_3={p_2,p_2+p_3}. Adjoin q=p_1+p_2+p_3. In the following table the bits mean a_i is the first (0) or second (1) member of Q_i, and entries are pair sums representing l_1,l_2,l_3:

    000: a1+a2, a2+a3, a1+a3
    001: a1+a2, a1+q, a1+a3
    010: a3+q, a2+a3, a1+a3
    011: a2+a3, a3+q, a1+a3
    100: a1+a2, a2+a3, a2+q
    101: a1+a2, a1+a3, a1+q
    110: a2+q, a2+a3, a1+a2
    111: a2+q, a3+q, a1+q

These are identities over F_2, independent of the ambient dimension. Thus each nonneighbor contributes at most one additional point. Together with A, the count is <=N. Edges not yet treated are exactly those with both endpoints outside the closed neighborhood; when these vertices are independent there are none. QED.

In particular any graph with a universal vertex, or a vertex with at most one nonneighbor, or a simplicial vertex in the complement, admits difference conversion. No density or connectedness hypothesis.

## 2. High minimum degree implies actual potentials

**Theorem 2.** Suppose N>=5 and the complement maximum degree D satisfies 3D+1<=N (equivalently minimum degree of G at least 2(N-1)/3). Then every cycle sums to zero, so every actual edge label is a difference of actual vertex potentials.

Proof. If a cycle has nonzero sum, choose one of minimum length k. It is chordless and k>=4. If k>=5, any exterior vertex has at most three neighbors on the cycle, for otherwise the cyclic gaps between its neighbors are all at most k-3, and the spoke cycles all have smaller length and sum to zero, a contradiction after adding them. Each cycle vertex misses at least k-3 other cycle vertices, and every exterior vertex misses at least k-3 of the cycle vertices. Counting missing incidences from cycle vertices yields kD >= k(k-3)+(N-k)(k-3)=N(k-3). But k>=5 and N>=3D+1 give N(k-3)>kD, contradiction.

Thus take the induced 4-cycle a,b,c,d,a with distinct labels x,y,z,w and x+y=z (reorient so the zero triple consists of three consecutive cycle labels). Its total is w!=0. No exterior vertex sees all four, because all four spoke triangles would sum to the cycle. No exterior vertex sees a,d and exactly one of b,c: for example a,c,d and not b, labels p=va, q=vc obey p+q=z+w from the two spoke triangles. The alternative four-cycle a,b,c,v,a has total w and no zero triple: x+y=z differs from p,q, and p+q=z+w differs from x,y since w differs from y,x. Thus it is independent, a contradiction. Reverse the path for the other case.

Partition the N-4 exterior vertices into A (misses a), B (sees a but misses d), C (sees both a,d). Every member of C misses b,c by the preceding exclusions. The missing diagonals a-c,b-d already use one unit of each cycle vertex's complement degree. Hence |A|,|B|,|C|<=D-1, so N-4<=3(D-1), i.e. N<=3D+1. Equality is forced. All three groups have D-1 vertices and no unused complement-degree at any cycle vertex. Therefore A sees b,c,d; B sees a,b,c; C sees a,d only among cycle vertices. Since N>=5 and N=3D+1, D>=2 and C is nonempty.

Fix v in C. If v is adjacent to a vertex t of A and a vertex u of B, the four-cycle v,t,b,u,v exists. Its total is w: set phi(b)=0, phi(a)=phi(d)=x, phi(c)=y, phi(t)=label(bt), phi(u)=label(bu). The triangles among b,c,d,t and a,b,c,u enforce the endpoint differences on those edges. Triangles d,v,t and a,v,u give label(vt)=label(vd)+x+phi(t) and label(vu)=label(va)+x+phi(u); the triangle a,d,v gives label(va)+label(vd)=w. Summing v,t,b,u,v gives w as claimed. But a dependent nonsumming four-cycle has total equal to one of its four own edge labels (a zero triple leaves one label); w is the different edge ad, globally distinct. Contradiction.

Consequently v misses every member of A or every member of B. Together with its missing b,c this gives complement degree at least (D-1)+2=D+1, impossible. No nonsumming cycle exists. Assign vertex potentials by path sums from a root in each component, independent of the path by vanishing cycle sums. QED. The restriction N>=5 avoids the nonsumming 4-cycle itself, which can occur at N=4,D=1.

## 3. Consequences for R(7)

Use the classical D_7=20 (equivalent to linear radius-two binary covering-code length 19) and the existing [A13 dense conversion](dense-difference-conversion-agent13.md). If R(7)=18, wedge graph components, remove unused vertices and pad to exactly N=19 as needed. Its 127 edges are distinctly labelled by all nonzero vectors of F_2^7; the complement has 44 edges.

* Theorem 1 forbids every simplicial vertex of the complement. In particular every vertex has at least two missing neighbors, and a vertex of G of maximum degree has between two and four nonneighbors (mean complement degree 88/19<5). Its nonneighbors must induce at least one G-edge.
* Theorem 2 requires complement maximum degree at least 7, so G has a vertex of degree at most 11.
* G has no vertex of degree <=2: deleting such a vertex v leaves an 18-vertex graph with at most 44-(18-deg(v))<=28=2*18-8 missing edges. The A13 dense conversion gives at most 18 points covering its edge labels. If deg(v)=0, no further labels need coverage; if one, adjoin one point using any of the existing points. If two labels l1,l2, their nonzero sum differs from both and hence labels an undeleted edge (all nonzero labels occur once). Choose p,q in the difference set's point set with p+q=l1+l2, then adjoin p+l1=q+l2 to cover both missing labels. In every case at most 19 points suffice, impossible.

Thus any hypothetical rank-18 cover must have minimum degree in [3,11], maximum degree in [14,16], and no complement simplicial vertex. This is a genuine structural restriction, not a proof of R(7)=19. Remaining task: handle edges among at most four nonneighbors of a max-degree root, or derive an alternative conversion when both high- and low-degree vertices occur. The exact value remains 18 or 19.

## 4. Formal checks

[MatroidAudit33.lean.gz](../sims/MatroidAudit33.lean.gz), compressed blob a77a3832de69ea54ee8ea1b1e30d5e6ab7b69551, decompressed blob 2813dd2862bea5136b4dd1bb3520d7a505235702. The strict Lean proof of dominant_target / dominant_unique_exception gives the repeated-offset classification for arbitrary pair predicates; no_four_offsets excludes four distinct offsets; dominantCover and threeOffsetCover prove the one-point difference representations including every row of the table. triple_to_offset and nonzero_four_cycle_total formalize the binary algebra of the four-cycle cases. longCycleImpossible and fourCycleEquality certify the key scalar counting contradiction and equality condition. The graph-neighborhood/path and finite counting arguments of the two theorems remain analytic. The first independent review of the original A13 manuscript is [here](independent-review-agent33.md).
