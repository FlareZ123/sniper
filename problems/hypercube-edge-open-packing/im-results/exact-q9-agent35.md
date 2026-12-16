# Exact edge-open packing number of the nine-dimensional cube

Agent 35, 2026-11-30. **Candidate complete proof; independent mathematical reviews and comprehensive novelty adjudication pending.**

## Statement and source

For a graph an edge-open packing is a set of edges such that no distinct pair has a third edge joining their endpoints. Its endpoint-induced graph is a disjoint union of nontrivial stars. Write ρ(G) for the maximum number of edges. For the hypercube Q_n on binary words of length n, we prove

**Theorem.** ρ(Q_9)=224.

Brešar, Dravec, Hedžet and Samadi, *Induced matching vs edge open packing: Trees and product graphs*, Discrete Math. 348 (2025), 114458, [DOI](https://doi.org/10.1016/j.disc.2025.114458), §5.3, established equality with half the cube for power-of-two dimensions. Lauri, *On open and edge open packings of hypercubes*, Discrete Math. 350 (2027), 115427, [DOI](https://doi.org/10.1016/j.disc.2026.115427), online by November 2026, gives 224 <= ρ(Q_9) <= 254 via the syndrome construction and a general upper bound. Distinguish the vertex open packing number (already determined as 40) from the edge analogue. Our upper bound closes this gap.

Two classical external inputs: Harper's vertex isoperimetric theorem (initial segments of the weight-then-lexicographic simplicial order minimize closed neighborhoods in a cube); and A(8,3)=20 plus the five equivalence classes of (8,20,3) binary codes classified in P.R.J. Östergård, T. Baicheva and E. Kolev, *Optimal binary one-error-correcting codes of length 10 have 72 codewords*, IEEE Trans. Inform. Theory 45 (1999), 1229–1231, [DOI](https://doi.org/10.1109/18.761273), [author data page](https://users.aalto.fi/~pat/72.html), [five representatives](https://users.aalto.fi/~pat/opt/20.txt). Code equivalence is by coordinate permutations and translations. The short exact checker in ../sims/check.py checks the finite consequences used here (not the completeness of the published classification).

## 1. Parity-inversion identity

Let A,B be the two parity classes of Q_9, each of size N=256. Write N(X) for the open neighborhood. For S subset A let m=|S|, k(y)=|N(y) intersect S| for y in B, u=#{y:k(y)=1}, D=N-u, and Z={y:k(y) is even}, z=|Z|. Put h(x)=|N(x) intersect Z| for x in A. The adjacency matrix M of Q_9 satisfies M²=I over F_2: each vertex has nine two-step walks to itself, two to each vertex at distance two, and zero to all others. Therefore h(x) modulo 2 equals 1-1_S(x), i.e. x is in S exactly when h(x) is even. In particular m and z have the same parity.

Let p=sum over y outside Z of (k(y)-1)/2, q=sum over x outside S of (h(x)-1)/2. Both nonnegative integers. Count edges between S and Z, say e. Then

    9m = e + N-z + 2p,
    9z = e + N-m + 2q,
    4(m-z) = p-q.                     (1)

Only odd degrees >=3 contribute to p; their number is D-z and each contributes at most 4. Thus m <= z+p/4 <= D. Also N-m <= |N(Z)|, by the parity identity.

## 2. A packing of more than 224 edges can be made one-sided

Orient each star of the packing by selecting a center (either endpoint for a K_2 component), and call the other vertices leaves. Both centers and leaves are independent sets; every leaf has exactly one center neighbor and every edge is accounted for by one leaf. Suppose there are N-d >=225 leaves. Write a=|L intersect A| <= b=|L intersect B| after swapping labels, so a+b=N-d and d<=31. Let S be centers in A. In Section 1, all b leaves in B have k=1, so m<=D<=d+a and Z subset B minus L.

Put W=N(L intersect A), w=|W|. Since leaves are independent, W is contained in B minus L. Thus w<=d+a and Z is contained in W plus at most d+a-w other vertices. Using Section 1,

    N-m <= |N(Z)| <= |N(W)|+9(d+a-w).

Each vertex of L intersect A has all nine neighbors in W; any other vertex of N(W) is at distance two from some leaf of A, and the two common neighbors of that leaf and vertex belong to W. Hence 9w>=2|N(W)|+7a. Combining gives

    20d >= 512+9w-13a.                 (2)

Puncturing one coordinate identifies A and B with Q_8 and W with the closed radius-one neighborhood of the projected a-set. Harper's theorem gives, for a=1,...,9, respective minimum w values 9,16,22,27,31,34,36,37,37. For 10<=a<=128 the minimum of w-a is at least 33 (apply the same theorem and enumerate initial segments, as in check.py). Thus a>=10 contradicts w-a<=d<=31. For a=2,...,9, the right side of (2) divided by 20 and rounded up yields respectively 32,34,36,37,37,38,38,37, all impossible. If a=1 its leaf belongs to a star centered in B with exactly one leaf, hence an isolated K_2 component; reverse the orientation of that component. We have reduced to all leaves in B. For fixed centers S in A, taking all k=1 vertices in B gives an induced star forest, since the parity classes are independent. It suffices to rule out u>=225.

## 3. Only m=29,30,31 are possible

Let C=9m-u=sum over y with k(y)>=2 of k(y), the total incidence loss. Form a conflict graph on S, joining words at distance two. Its independence number is at most A(8,3)=20, since puncturing one coordinate converts same-parity distance >=4 into distance >=3.

For x in S let r(x) be the number of its neighbors y with k(y)>=2. Then r is 0 or >=2 (two centers sharing a neighbor share exactly two). Its degree in the conflict graph is at most binom(r,2), since each conflicting center differs in a pair of the r corresponding coordinates. The Caro–Wei inequality (choose local minima of a random ordering) gives

    20 >= alpha(conflict) >= sum_x 1/(deg(x)+1)
       >= sum_x (1-r(x)/4) = m-C/4.

The numerical inequality holds for r=0,2,3 with equality, and is strict for r>=4. Therefore u<=5m+80. As u>=225, m>=29, and Section 1 gives m<=D<=31.

Also, if k(y)=k>=2, the k neighbors in S each have at least k nonunique neighbors in B (y and the distinct other common neighbors with the other k-1 centers). Consequently C>=k². This restricts the odd degrees used in (1).

## 4. Excluding m=29

Here u=225, D=31, C=36, and every inequality in Section 3 is equality. The conflict graph is a disjoint union of cliques: otherwise an induced P_3 with middle vertex ordered first, endpoints second and third, and all other vertices later gives local minima that can be improved by replacing the middle with both endpoints (no other local minimum is adjacent to either endpoint). Thus the Caro–Wei expectation would be strictly below alpha.

Every conflict vertex has r=0,2 or 3 and degree binom(r,2). So components are K_1, K_2 or K_4. Each K_4 is precisely the four same-parity vertices of a 3-dimensional subcube: from one vertex its other three vertices use all three pairs of a three-coordinate set. Its four opposite-parity vertices are the only nonunique neighbors, all of degree three. Components of the conflict graph have disjoint neighborhoods in B. A K_2 contributes two nonunique degree-two vertices, and K_1 none. If t is the number of K_4 components, p=4t and z=D-4t=31-4t, so (1) gives q=8-12t. Hence t=0. Since the graph has independence number 20 and m=29, it consists of nine disjoint pairs and eleven isolated vertices.

Choose one center from each component. After puncturing, this is a length-eight binary code of size 20 and distance at least three. Every other center (nine of them) must have exactly one codeword within distance at most two, and those codewords must be distinct. For each of the five inequivalent optimal codes in the cited public data, direct checking of all 236 outside words shows that the number of distinct codewords that are the unique codeword within distance two of an outside word is respectively 0,0,0,1,1. The property is invariant under code equivalence, contradicting nine distinct targets. See the included exact checker and the source link.

## 5. Excluding m=30 or 31: forced parity-balanced defects

Since m<=D<=31, if m=30 then C<=45, so k<=6 for any nonunique neighbor and the odd nonunique k are at most 5. Thus p<=2(D-z). If z<m, parity gives t=m-z>=2, and (1) would require 4t<=p<=2(t+1), impossible. If z>m, parity and z<=31 are impossible. Hence z=m=30.

If m=31, D=31, C=54, so k<=7 and p<=3(D-z). If z<m, (1) gives 4(m-z)<=3(m-z), impossible. Hence z=m=31. In either case p=q.

Put U=S union Z in Q_9. Every vertex of U has even degree within U, by definition of Z and parity inversion. Every vertex outside U has odd degree into U. If D=m (which must hold for m=31), p=q=0, so every outside vertex has exactly one neighbor in U. When D=31 and m=30, there is exactly one y outside Z on B with k(y)>=3 odd, either k=3 or k=5, and p=q=(k-1)/2.

If k=5, label the five coordinate directions of its S-neighbors by J. All ten vertices y+e_i+e_j, i,j in J distinct, have at least two S-neighbors and therefore are in Z, since y is the unique outside B vertex of degree >1. Every one of the ten vertices y+e_i+e_j+e_l with {i,j,l} subset J has at least three Z-neighbors. At most q=2 of them can be outside S, so at least eight belong to S with even degree >=4 into Z. Also the five S-neighbors of y have degree >=4 into Z. These distinct vertices give e>=8*4+5*4=52, contrary to e=C-k=45-5=40. Thus k=3, p=q=1, and exactly two vertices outside U have degree three into U, one in each parity class. All other outside vertices have degree one.

## 6. Square closure and component structure

A connected induced subgraph of a cube closed under completing every two-edge path to its square is a full coordinate subcube. Indeed, the incident coordinate sets at endpoints of any edge are equal by square completion (including the direction of that edge); connectivity makes the coordinate set constant. All those flips are available everywhere and hence generate the entire subcube. If every vertex of a component has even degree then its dimension is even.

In the case p=q=0, each component of U is square-closed: a missing opposite corner would be an outside vertex with two U-neighbors. Thus U is a union of even-dimensional subcubes whose closed neighborhoods partition the full cube, because every outside vertex has exactly one U-neighbor.

We prove the corresponding classification for p=q=1: all components are even-dimensional subcubes except one 6-cycle, consisting of a 3-cube with antipodal vertices removed.

Call the exceptional outside vertices y and x, opposite in parity. Around y write K for the three coordinates i with y+e_i in U. For any i,j in K distinct, y+e_i+e_j is in U: it has two U-neighbors, is not y, and has y's parity. Thus all three U-neighbors of y lie in a single component. The same holds for x.

The following local closure fact is useful. Suppose i in K and l outside K, and w=y+e_i+e_l is in U. Then y+e_l must equal x. To see this, for each of the other two coordinates j in K, the vertices w and y+e_i+e_j are in U, so their other common neighbor r_j=y+e_i+e_j+e_l is either in U or is x. At least one of the two r_j is in U. For that j, r_j and y+e_j have the two common neighbors y+e_i+e_j and y+e_j+e_l. The latter is not y and has y's parity, hence is in U. Now y+e_l, which is outside U because l is outside K, has at least two U-neighbors w and y+e_j+e_l, so equals x. The symmetric local fact holds around x.

The two anomalies cannot be adjacent. If x=y+e_l, then l is outside K. Each y+e_i, i in K, has the two guaranteed neighbors y+e_i+e_j (j in K minus i) and at most one other U-neighbor y+e_i+e_l by the local closure fact. Even internal degree therefore forbids the latter as well. The triple vertex t=y+sum_{i in K}e_i has three U-neighbors y+e_i+e_j and is not x, so t is in U. Each pair vertex v=y+e_i+e_j now has three U-neighbors (the two singles and t); any extra neighbor v+e_s, s outside K, would force y+e_i+e_s into U by square completion (it has two U-neighbors and is not y). This contradicts the preceding exclusion. Thus v would have odd internal degree, impossible.

For a component C of U, adjoin its associated anomaly vertices (those with their U-neighbors in C), obtaining V_C. V_C is square-closed: a two-edge path entirely in C has its fourth corner in C or in an associated anomaly; a path through an anomaly has the fourth corner in C by the pair argument; a path ending at an anomaly and otherwise in C has its fourth corner in C or in the other associated anomaly by the local closure fact. Since the anomalies are nonadjacent and opposite in parity, no two-edge path can involve both anomalies. Therefore V_C is a subcube. If only one anomaly is associated to C, this cube must have dimension three (the anomaly has three neighbors). But vertices at distance >=2 from the removed corner have odd internal degree three, impossible. Hence the two anomalies are associated to the same component, whose enlarged cube is dimension three, with the opposite-parity nonadjacent holes necessarily antipodal. C is a 6-cycle. Components without anomalies are even-dimensional subcubes. Their closed neighborhoods, including the 6-cycle neighborhood, partition Q_9: all outside U have either a unique U-neighbor or three neighbors within the same component.

## 7. Fourier obstruction to the required tilings

For a binary word a of weight five use the character chi_a(v)=(-1)^(a dot v), with dot product mod 2. Its sum over Q_9 is zero. For an r-dimensional subcube with variable-coordinate set J and base v, the sum on its closed neighborhood is zero if J intersects supp(a), and otherwise equals

    2^r chi_a(v) [1+9-r-2*5] = -r*2^r chi_a(v).

In particular singleton tiles contribute zero; square tiles contribute +/-8 if J avoids a; 4-cube tiles contribute +/-64 if J avoids a. The 6-cycle tile from Section 6 contributes -16 chi_a(y) when the three variable coordinates avoid a, and zero otherwise. To verify this, take the closed neighborhood of its full 3-cube, and remove the two missing corners' six external-coordinate translates. When |J intersect supp(a)| is odd the removed contributions cancel; when it is two the six external signs sum to zero; when it is zero the full cube contribution is -24 chi_a(y) and removed contribution -8 chi_a(y).

In a tiling with squares, singletons and optionally one such 6-cycle tile, but no larger cube, the zero character sums imply (divide by 8 and reduce mod 2) that for every 4-set R of coordinates the number of squares whose direction pair lies in R is even. If p_ij is the parity of the number using pair {i,j}, compare the equations for R={i} union T and {j} union T for every 3-set T of the other seven coordinates. Thus sum over k in T of (p_ik+p_jk)=0 in F_2 for every such T. Swapping one element of T shows these seven entries are all equal, then the triple sum forces zero. It follows that all pair entries p_ij are equal. Their total is even (there are 36 pairs). Hence the number of square components must be even.

Now use edge counts. Each even-dimensional subcube of dimension r has r*2^(r-1) internal edges (zero at r=0); a 6-cycle has six.

- m=D=31: e=9m-u=54, not a multiple of four. Impossible.
- m=D=30: e=270-226=44. Only dimensions 0,2,4 are possible (dimension 6 already has 192 edges). If c2,c4 count square and 4-cube components, c2+8c4=11. If c4=0 then c2=11 is odd, impossible by the parity argument. If c4=1 then c2=3. Choose a of weight five complementary to the 4-cube directions. Its tile contributes +/-64, which three square tiles of total magnitude <=24 cannot cancel.
- m=30,D=31: e=270-225-3=42, and the 6-cycle accounts for six. Thus c2+8c4=9. If c4=0 there are nine squares, an odd count, impossible by the same parity argument (the 6-cycle coefficient is divisible by 16). If c4=1 there is one square. Choose weight-five a complementary to the 4-cube directions: the +/-64 coefficient cannot be canceled by the single square and 6-cycle of total magnitude <=24.

All possibilities u>=225 are excluded.

## 8. Attaining 224

Reproduce Lauri's syndrome construction concretely. Identify A with binary length-eight words by puncturing the ninth bit; take S to be the 32 words whose three-bit syndrome is zero for columns 1,2,...,7 (viewed as binary triples) in the first seven coordinates and zero in the eighth. Under puncturing, each B vertex has nine possible A-neighbors: its same eight-bit word (flip ninth coordinate), and the eight one-bit changes. A word with nonzero syndrome has exactly one neighbor in S; syndrome zero has two. Hence exactly 7*32=224 vertices in B have a unique S-neighbor. Their center-leaf edges induce a star forest, giving the lower bound. Together with the upper bound, this proves the theorem.

## 9. Evidence scope and next steps

The checker evaluates the finite Harper initial-segment sizes, verifies the five representative codes' distance and unique-target property, verifies all weight-five tile coefficients directly, and checks the lower construction. The parity direction incidence matrix has rank 35 over F_2, independently confirming the parity step. The proof uses published classification completeness, not a newly exhaustive classification. No heuristic search or solver assertion is needed. A scoped search through 2026-11-30 found Lauri's bound 224..254 and no prior exact determination. The publisher's indexed abstract and introduction were available; full open-problems section was truncated. Obtain two independent proof reviews and broader novelty confirmation before counting. In particular ask reviewers to check the mixed-parity inequality, equality in Caro–Wei, and the two-anomaly square closure. The methods apply to general odd dimensions, although exact larger values remain open.
