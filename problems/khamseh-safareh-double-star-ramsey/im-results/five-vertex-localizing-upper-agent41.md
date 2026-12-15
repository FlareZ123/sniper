# Five-vertex localizing-square upper: 20000/8749

A41, 2026-12-15. **New rigorous partial theorem.** Put P=1251, Q=10000, m=ceil(2Pa/(Q-P))+3, n=2a+m+1. If 1<=m<=a and n>=27,172,379, every three-coloring of K_n contains a two-color D(a,a). Consequently the balanced directional limit L satisfies
`16/7 <= L <= 20000/8749`.
The interval width is 16/(7*8749)=0.000261254...; its exact value remains open. This supersedes the earlier 1000/437 upper.

## Reduce to unflagged colorings

Assume a bad coloring. As in [the four-vertex theorem](conditional-square-upper-agent41.md), a non-c pair of low vertices must have at least m common c-neighbors, high means d_c>=a+m, and exceptional means some d_c<m. The exceptional-color certificate at P/Q=1251/10000 has margin E=4,617,549,347 and global weight g=1,660,359. Here the ceiling gives Qm-Pn<4Q-5P rather than 3Q-4P (because we added 3 instead of 2), so n>=1+floor(4g(4Q-5P)/E) excludes this case. All degrees are therefore >=m. Since m>=ceil(2a/7)+2, the ordinary high-sensitive proof from [high-flag exclusion](high-flag-exclusion-agent41.md) remains valid with P0=1,Q0=8: its ordinary root-score inequalities only require 7m>=2a+14. Thus no high flags occur for n>=39,227. Every non-c pair has at least m common c-neighbors.

## Five-vertex score

A labeled coloring of K_k is encoded by sum c_ij 3^r, where r is the lexicographic position of edge ij. All unrooted five-coloring patterns (here five means **vertices**, not colors) are reduced to 142 orbits of the 59,049 labeled 3-edge-colorings of K5 under vertex and color permutations. For each four-set U, mark either an unordered pair of vertices with edge not in marked color c, or a single vertex and marked color c. Canonicalize by sending c to 0 and allowing permutations preserving the root set (pair positions 0,1 or vertex 0) and color 0. Take the least code in each orbit, then enumerate increasing codes: 81 pair roots followed by 85 vertex roots. A row w i W in the [integer certificate](../sims/agent41-five/flag5_1251_10000.txt) gives positive weight W, indexed from zero.

For a 5-set F, sum over all deletions z and all root annotations of U=F minus z the weighted scores P-Q I, where I is the common-c-neighbor indicator for the pair or c-neighbor indicator for the vertex. Call this A(F). For each fixed four-root annotation, the sum over z outside U is <=0: at most two common neighbors of a pair and three neighbors of a vertex were removed by U, and Q(m-3)>=(n-4)P follows from the chosen ceiling. Therefore sum_F A(F)<=0.

Additional certificate rows s k w q have positive integer w and integer vector q; write s_k(x,y)=sum_rows 2w q[x]q[y]. The verifier computes score
`B(F)=A(F)-S_pair(F)-S_triple(F)-S_vertex(F)+L(F)`
as follows.

* Pair: for each ordered pair i,j of F and both color permutations pi sending ij to 0, assign extension f(v)=3*pi(c_iv)+pi(c_jv). Choose z among the other three vertices, with remaining u,v. Add s_pair(f(u),f(v)) to S_pair and (P-Q I[f(z)=4])*s_local(f(u),f(v)) to L. The latter is a localizing square for the omitted color 1.
* Triple: for each ordered triple p, normalize the three root-edge colors by their first appearance (edge order lexicographic); sum over every color permutation pi achieving this normalization. Root-type key is triple followed by the base-3 code of its normalized edges. For each of the two remaining vertices w, extension f(w)=sum_i pi(c_{p_i,w}) 3^i. Add s_type(f(u),f(v)) to S_triple.
* Vertex: for each root i, partition the other four vertices into two unordered pairs (three partitions), and sum over all six color permutations pi. For each pair u,v, let x<=y be the sorted colors pi(c_iu),pi(c_iv), and f({u,v})=3(3x+y)+pi(c_uv). Add s_vertex(f(pair1),f(pair2)) to S_vertex.

The [exact independent-pattern verifier](../sims/agent41-five/verify_flag541.py) checks all orbit coverage, root indices, positive weights, and B(F)>=D=295,119,603,092 on all 142 five-patterns. There are 46 base weights and 58 square/localizing rows. Every calculation is integer; the numerical LP merely found a candidate.

## Finite diagonal/overlap corrections

For each family define C_k=sum_rows w max(q^2); C_triple sums all triple types. Sum the score over actual five-sets. The pair square with fixed ordered roots and normalization sums over distinct extension pairs and one spare vertex. Its missing diagonal costs at most (n-2)(n-4) w max(q^2), since each extension pair has n-4 spare choices. Thus -sum S_pair <= 2 n(n-1)(n-2)(n-4) C_pair. For a fixed ordered triple the two extensions give a square minus diagonal; at most two normalizing color permutations per triple, so -sum S_triple <= 2 n(n-1)(n-2)(n-3) C_triple.

For a fixed vertex i and color permutation, the two extension pairs must be disjoint. The unrestricted square of the sum over all unordered extension pairs is nonnegative. Ordered pairs of such pairs meeting each other number binom(n-1,2)(2n-5), including identical pairs. Therefore -sum S_vertex <= 6 n binom(n-1,2)(2n-5) C_vertex.

For localizing squares, fix ordered roots and normalization, and let N=n-2, g(z)=P-Q I[f(z)=4]. The total over distinct ordered extension triples z,u,v is the product (sum g)(sum q)^2 minus terms with a repetition. The product is <=0 because the root edge has color 0 and there are at least m common neighbors in omitted color 1, so sum g <=P(n-2)-Qm<=0. At most 3N^2 ordered triples have a repetition, each bounded in absolute value by Q max(q^2). Hence sum L<=6 Q n(n-1)(n-2)^2 C_local. This is a true finite correction, not an assumption of independent extensions.

Writing (n)_4=n(n-1)(n-2)(n-3), the four preceding bounds for n>=5 sum to at most (n)_4 T, where
`T=2 C_pair+2 C_triple+8 C_vertex+9Q C_local`.
Indeed the vertex ratio is 3(2n-5)/(n-3)<=8 and local ratio is 6Q(n-2)/(n-3)<=9Q. The integer verifier gets T=66,825,837,531,443,614. Combining with sum A<=0 and the positive pattern margin gives
`D binom(n,5) <= (n)_4 T`,
hence D(n-4)<=120T, impossible when n>=5+floor(120T/D)=27,172,379. This proves the claimed finite upper and limit interval.

## Exact replay and next direction

```sh
cd problems/khamseh-safareh-double-star-ramsey/sims/agent41-five
PYTHONPATH=../agent41 python verify_flag541.py flag5_1251_10000.txt ../agent41/high_exclusion_1_8.txt.zlib.b64 ../agent41/exceptional_certificate.txt
```

Local exact output: FIVE: 1251 10000 orbits 142 labeled 59049 weights 46 squares 58 margin 295119603092 correction T 66825837531443614 n>=27172379. High exclusion and exceptional checks pass. The verifier/certificate blobs are 0f61fa3be73194db5746392436856603d357eb4e and 8e59bbafcdad1301ff9aeeb00b24b5726362afde. The tighter fraction 12501/100000 was not certified by the five-pattern relaxation; no exact lower-bound improvement or complete solution to P9.2 is claimed. The next step is a stronger six-pattern localizing certificate, or a genuine structural argument about pure minimum common-neighbor colorings. A numerical infeasibility result from an earlier int16-overflow bug was discarded before exact verification or publication; all reported integer certificates are independent of that optimization.
