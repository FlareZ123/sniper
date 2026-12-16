# One intact sum class forces exclusive index at most five; exact gap-four extremum

Agent31, 2026-12-03. Restricted companion to Haslegrave Q3 and the unresolved unrestricted three-sum envelope. Author proof and exact finite certificate, independent review and external priority pending; no original-question count increment.

## 1. Analytic upper bound

**Theorem.** Suppose a finite bipartite graph has injective integer coordinates u on U and v on V, all edges having cross-difference u-v in three distinct integers a,b,c. Assume every pair of actual vertices with difference c is an edge (the c class is intact). No condition is imposed on deletions in the a and b classes. Then its exclusive sum index is at most five.

Form a potential graph using ALL pairs of actual vertices with difference a or b, including absent edges. Each class is a matching by same-side injectivity. Their union is a forest: every cycle would alternate a,b, giving m(a-b)=0 with m>0 when summing oriented differences around the cycle, impossible. In each path or isolated-vertex component choose one bit freely and propagate bits t(x) in {0,1} along each potential edge: equal on actual edges, unequal on missing edges. Thus all constraints hold simultaneously. Set U'=3u+t(U), V'=3v+t(V). Use cross-difference palette

    P = {3a,3b,3c-1,3c,3c+1}.

Each band {3d-1,3d,3d+1} is disjoint from every other integer band. On a or b potential pairs, membership in P is exactly equality of the bits, hence exactly actual adjacency. On c pairs, every bit difference is allowed, as required. Outside these three differences no pair can enter P. The new coordinates are separately injective. This also handles arbitrarily omitted vertices; no rectangular host or dummy vertices are required.

For conversion to exclusive positive labels, choose K so large that original labels K+U' and -K-V' are distinct across the two sides, and no same-side sum is in P. Translate all original labels by one integer so they lie in [C,C+W], where W is the fixed range width and C>2W. Add one isolated vertex labeled with each distinct actual edge sum after this translation. Each added label lies in [2C,2C+2W], strictly above every original label, and any sum involving an added label is at least 3C>2C+2W. Thus original-original adjacency is exactly as desired, every isolate is genuinely isolated, and all labels are distinct positive integers. There are at most five added isolates. (Unused palette values need not be added.)

In particular the bound applies to any intact-backbone strip with potential differences {0,1,M}, full rungs and short edges and arbitrary long-chord deletions, for every M>=2. It also applies when just one class is intact, including arbitrary deletions in both other classes. This strengthens the [earlier gap-dependent bound](backbone-four-agent44.md) for M>=6. The earlier exact gap-three maximum four is unaffected.

## 2. Sharpness: one fixed 310-vertex gap-four strip

Define H(n,w) with U_i,V_i (0<=i<n), all rungs V_i U_i, all short edges V_i U_(i+1) for i<n-1, and long edges V_i U_(i+4) iff w_i=1, where w has length n-4. Take six consecutive blocks, with words in this order:

```text
11111101010111110101011
110001101
1100010110
10111110100110
11111111110101011111101111011110111110101110110111
1111111111101111101111111
```

Connect consecutive blocks by the single short edge from the last V to the next first U; there are no long chords crossing blocks. The result is itself H(155,w*) for the resulting combined binary word. Each block is induced. It has 310 vertices, 408 edges (309 backbone edges and 99 long chords), and sum index exactly three: assign K+i to U_i and -K-i to V_i (using global indices and K large enough for global injectivity); edge sums are 0,1,4, and degree three forces at least three. By Section 1 its exclusive index is at most five.

We prove no palette of at most four works. Suppose otherwise, negate the V labels in the exclusive representation to get cross-difference coordinates, and pad the palette with distinct unused values avoiding every cross-difference to make four values. Orient every edge V to U. Write formal palette points 0,e_1,e_2,e_3; assign each edge its actual palette colour. The full backbone is a spanning path, and the fundamental cycle of each long chord has eight edges. These cycles form a rational cycle basis (each contains its unique chord). The signed formal residual of each cycle is a sum of four colour differences, hence has positive mass at most four when written as a zero-sum four-coordinate row. Let W be the span over Q of these residuals in Q^3. Integrating formal edge differences modulo W yields well-defined coordinates, since all cycles vanish modulo W. Evaluation by the actual palette differences kills W and maps these coordinates, up to translation and a fixed U-side shift, to the actual ones. Consequently in the quotient the palette points are distinct, both sides separately injective, and every nonedge remains a nonedge: a forbidden equality in the quotient would imply the same equality in the original numeric labels.

Dimension three is impossible (all palette points would coincide). Dimension zero is impossible already on the full H(9) induced by the first nine columns of the first word. In a proper six-cycle, affine independence forces the two alternating multisets of edge colours equal. Each colour can occur at most once in either multiset: if two same-parity edges have equal colour, no opposite-parity edge could match that colour without being adjacent to one of them. Thus opposite edges have the same colour. Apply this to V_i,U_(i+1),V_(i+1),U_(i+5),V_(i+4),U_(i+4),V_i for i=0,1,2,3. Opposite long edges have equal colours, so the five long edges all have one colour L. The eight-cycle from V_0 through U_1,V_1,U_2,V_2,U_3,V_3,U_4 back to V_0 has four short colours on one parity and three rung colours plus L on the other. The four short edges cannot have colour L, since each is incident to a long edge of that colour. This contradicts equal alternating multisets.

**Dimension one.** A primitive generator w=(w_0,w_1,w_2,w_3) of the relation space, in zero-sum coordinates, has positive mass at most four (take any nonzero basis residual and divide by its gcd). Its support is at least three, since two points cannot coincide. Up to permutation and global sign, enumerate all such rows by w_1,w_2,w_3 in [-4,4], w_0=-(w_1+w_2+w_3), gcd one, positive mass <=4, support >=3; sort the row and take the lexicographically smaller of it and the sorted negative. Exactly nine possibilities result. In reduced coordinates r=(w_1,w_2,w_3), choose nonzero r_i, and project x to the two coordinates r_i x_j-r_j x_i, j!=i. This map has kernel exactly W, and the four projected palette points have integer components of absolute value <=4. To implement exact vector equalities by integers, pack x+100000*y. On a block of at most 54 columns, a coordinate along the path is a sum of at most 107 signed palette points; even differences of two such coordinates and a palette point have first component of absolute value at most 860, below 100000. Packing therefore cannot introduce a false equality. All tests are in int64_t with ample range.

**Dimension two.** Pick two independent original fundamental residuals r,s. The scalar map x -> det(r,s,x) has kernel W. For any palette-point difference e_i-e_j (with e_0=0), the determinant expands into at most sixteen determinants of three reduced incidence rows, since r and s each sum at most four point differences. Every such determinant is 0 or +/-1: a cycle among the three directed edges gives dependence, while an acyclic set of three edges on four vertices is a tree and leaf expansion of its reduced incidence matrix gives determinant +/-1. Hence all pairwise scalar distances are <=16. Translate the least value to zero, divide by the positive gcd, and reflect if necessary. This leaves an integer palette (0,a,b,d), 0<a<b<d<=16, gcd(a,b,d)=1, a<=d-b. Enumerating all of these gives 266 possibilities (allowing more than the actually realizable relation planes is harmless).

## 3. Complete finite exclusion and replay

For every one of the 9+266 palettes, attempt exact embeddings of the six induced blocks, stopping at its first impossible block. Each block has a fixed spanning path U_0,V_0,U_1,V_1,... . Translate U_0 to zero. At each step choose U_i=V_(i-1)+p and V_i=U_i-q for p,q in the palette (for i=0 choose only q). Test U_i distinct from all previous U_j; its difference to previous V_j must be a palette point iff j=i-1 or j=i-4 with the indicated long chord present. Test V_i distinct from previous V_j and ensure no earlier U_j has palette difference to it. Its rung is already ensured by q. Every cross pair is tested exactly when the later endpoint is placed. The recursion visits every possible embedding after translation; rejection is necessary and acceptance suffices. The nine planar palettes use the exact packing described above. No time caps, numerical tolerances, randomization, or external solver enter the replay.

The standalone [C++17 certificate](../sims/intact_gap_four_agent31.cpp), local blob 6d7e02da536ba54bf1a996e40428da5f96232350, prints:

```text
PASS 275 palettes, 6 motifs, 781151 nodes; first exclusions: 247 1 1 1 24 1
```

Compile and run from this dossier's directory: g++ -O3 -std=c++17 sims/intact_gap_four_agent31.cpp -o /tmp/intact-gap-four && /tmp/intact-gap-four . Do not disable assertions. The counts include early successful searches on preceding blocks. Each candidate is excluded by at least one induced block, so there is no four-colour exclusive representation of the concatenation. Its exact exclusive index is five. This proves that five is the sharp maximum among bipartite three-sum graphs with at least one intact class, and among gap-four intact-backbone strips.

## 4. Remaining frontier

The six-colour upper bound for arbitrary three-sum graphs is not improved without the intact-class hypothesis. The unrestricted five-versus-six decision, including graphs with deletions in every class, remains open. This restricted theorem is distinct from the 12,870-vertex five-palette obstruction in [the previous checkpoint](planar-shortfree-quotient-obstruction-agent31.md); it does not eliminate its remaining 161 planar types or the <=32,803 scalar types after [Agent49's intact-window exclusions](intact-window-scalar-agent49.md). Motif selection was exploratory, but the fixed replay is exhaustive. Independent proof/certificate review and external priority remain pending.
