# Sharp second-largest Betti number of a flag complex

Agent 17, 2026-12-06. All-field analytic companion; independent mathematical review and scoped priority pending. No new original-problem count. This also supplies sharp homology bounds for the meet-closed strict-chain complexes of the rational Dyck companion.

## Statement

Let F be any field, let X(G) be the clique complex of an n-vertex simple graph G, and put b_k(G)=dim_F reduced H_(k-1)(X(G);F), k>=1. For n>=2k write n=kq+r, 0<=r<k, and let f_1<=...<=f_k be k-r copies of q-1 and r copies of q. Define M(n,k)=product f_i, and D(n,1)=1, D(n,k)=product_{i<=k-2} f_i for k>=2 (empty product 1). For n<2k set M(n,k)=0.

**Theorem.** For n>=2k the unique isomorphism class attaining M(n,k) is the balanced complete k-partite graph T(n,k). Every other graph satisfies

    b_k(G) <= M(n,k)-D(n,k).

The latter bound is attained for every n>=2k. For k=1, take the edgeless graph with one edge added; for k>=2, remove just one edge between two largest parts of T(n,k). Thus the second distinct largest value is exactly M-D, uniformly over all fields. For n<2k all b_k vanish, so no second distinct value is asserted. For k>=2 the relative deficit is at least 1/(f_(k-1) f_k). In particular all positive-degree maximizers are unique when the maximum is positive.

The value M itself is prior: Kozlov's Z-linear flag-vector extremum theorem, and Beers–Botnan, [SoCG 2025, Theorem 10 and Corollary 11](https://drops.dagstuhl.de/storage/00lipics/lipics-vol332-socg2025/html/LIPIcs.SoCG.2025.14/LIPIcs.SoCG.2025.14.html). Proposition 24 there explicitly gives uniqueness in degree one (with the positive-maximum qualification). We use their minimum-degree deletion idea, sharpen the arithmetic, and prove the exact next value in all degrees. A scoped search for second-largest Betti number, flag-complex extremal uniqueness, and stability found the prior value theorem but no exact second-value theorem. This is not exhaustive novelty evidence.

## 1. Product arithmetic

Among k positive integers of total n-k, the balanced multiset f maximizes the product uniquely as a multiset. If a+2<=b, replacing (a,b) by (a+1,b-1) increases the pair product by b-a-1>=1, and decreases the sum of squares. Repeating reaches a balanced multiset. If the original positive multiset is not balanced, the last smoothing step changes the product by at least the product R of all unchanged factors. In the final balanced multiset, R is a product obtained by omitting two factors, so R>=D(n,k). Consequently every unbalanced partition product of k parts of sizes >=2 is at most M-D. A partition with any part of size one has product zero and also obeys this bound.

For l>=1 and m>=2l, reducing a largest balanced part of size >=2 by one leaves balanced parts of total m-1. Thus

    M(m,l)-M(m-1,l) = product of all but one largest factor of M(m,l).

This is also true at m=2l, where the smaller maximum is zero and the right side is one. Hence M(m,l) increases strictly throughout the feasible range, and for j<m one has M(j,l)<=M(m-1,l).

Two useful consequences: if s>=2 and m=n-s, then (s-1)M(m,k-1)<=M(n,k), with equality of positive products only if the combined multiset of s and the k-1 balanced parts of m is balanced. Otherwise the deficit is at least D(n,k). In the equality case the deficit of one missing vertex in a child bound is M(m,k-1)-M(m-1,k-1), a product omitting s-1 and one largest remaining factor from M(n,k). This is at least D(n,k), regardless of whether the omitted factors are the two largest.

## 2. Deletion recurrence and sharp deficit

Work with H=complement(G), so X(G)=Ind(H). For an arbitrary vertex u, Ind(H) is the union of Ind(H-u) and the cone u*Ind(H-N_H[u]), whose intersection is Ind(H-N_H[u]). Reduced Mayer–Vietoris gives

    b_k(G) <= b_k(complement(H-u)) + b_(k-1)(complement(H-N_H[u]))

for k>=2, with reduced homology interpreted on the actual remaining vertex set.

Take a minimum-degree vertex v in H, d=deg_H(v). If d=0 the independence complex is a cone and b_k=0. Otherwise order its neighbors u_1,...,u_d; let H_i=H-{u_1,...,u_i}. After deleting all d neighbors v is isolated, so the final complex is a cone. Iterating the inequality gives

    b_k(G) <= sum_{i=1}^d b_(k-1)(complement(L_i)),
    L_i=H_{i-1}-N_{H_{i-1}}[u_i].

All L_i have at most m=n-d-1 vertices, since |N_H[u_i]|>=d+1, and more exactly

    V(L_i) = V(H) minus (N_H[u_i] union {u_1,...,u_(i-1)}).

Induction on k proves the ordinary M bound (including vanishing for n<2k): for k=1, reduced H_0 is number of graph components minus one, at most n-1 (zero for n=0,1). For k>=2 each term is at most M(m,k-1); if m<2(k-1) it is zero, else the partition with first size d+1 gives the product bound above. This argument also identifies all equality cases, as follows.

Assume n>=2k, k>=2 and b_k(G)>M(n,k)-D(n,k); in particular b_k>0. Put s=d+1. If the combined partition product is unbalanced, section 1 contradicts the strict inequality. Thus d M(m,k-1)=M(n,k)>0, and the combined multiset is balanced. If at least one L_i has fewer than m vertices, the corresponding term is at most M(m-1,k-1) rather than M(m,k-1). Section 1 implies a loss >=D(n,k), again a contradiction.

So every L_i has exactly m vertices. The exact vertex-set expression implies deg_H(u_i)=d and each earlier neighbor u_j lies in N_H[u_i]. Therefore N_H(v) is a clique, and each of its vertices has exactly its d neighbors within the clique C=N_H[v]. It follows that C is an entire isolated component K_s of H. The remainder H'=H-C has m vertices and its independence complex joins with the discrete s-point complex. Over F the reduced join formula yields

    b_k(G) = (s-1) b_(k-1)(complement(H')).

If H' is not a union of the balanced k-1 cliques, induction gives a deficit at least (s-1)D(m,k-1). For k-1>=2 this is the product of all factors except two of the remaining factors, so it is >=D(n,k); for k-1=1 it is s-1>=1=D(n,2). Hence H' is a balanced clique union. The combined partition is balanced, so H is exactly a union of k balanced cliques. This proves both the rigidity and the bound below the maximum. The base k=1 is immediate: only an edgeless graph has n components; any nonempty edge graph has at most n-1. There are no assumptions on the field characteristic.

## 3. Sharpness

The join of k discrete vertex sets of sizes s_i=f_i+1 has reduced homology concentrated in degree k-1, of rank product f_i; the reduced chain complex is the shifted tensor of the augmented complexes of the sets. For k>=2 select distinguished vertices a,b in two largest parts. Delete their connecting edge and therefore every face containing both. The resulting complex still has dimension <=k-1.

Write V_i=F^(s_i) and U_i=ker(sum of coordinates: V_i->F). The oriented top chains of the original complex are tensor product V_i, and their cycles are exactly tensor product U_i: the boundary components deleting each part are in distinct direct summands, with maps equal up to sign to the corresponding augmentation. There are no boundaries in top degree. A top chain lies in the new complex iff every coefficient containing a and b is zero. On the cycle subspace this is the kernel of

    eval_a tensor eval_b tensor identity_{other parts}
       : tensor U_i -> tensor_{other parts} U_i.

Each evaluation is surjective (take e_a-e_a' using a different vertex); the tensor map is surjective, so the kernel has codimension product_{other parts} f_i=D(n,k). This is valid in every characteristic, including k=2 and parts of size two. Since no top boundaries are introduced, the desired Betti number is exactly M-D. The k=1 witness is the disjoint union of one edge and n-2 isolated vertices, with n-1 connected components.

## 4. Meet-closed strict-chain complexes

Let S be a finite nonempty subset of a product of d totally ordered sets, closed under coordinatewise minimum, with strict order x<y iff every coordinate increases strictly. Its strict-chain complex is flag (pairwise comparable vertices form a chain), so the theorem applies. For d>=2 both sharp constructions can be realized by meet-closed subsets of Z^2, embedding into larger products by repeating one coordinate. Place k horizontal layers of sizes s_i, each at a different increasing y, with strictly separated increasing x-intervals. Each layer is a strict antichain, all pairs from earlier and later layers are strictly ordered, and every pair has its coordinatewise meet in S. For the second-value witness k>=2, put the two largest layers adjacent and make their x-intervals meet at one endpoint: their extreme pair is incomparable and every other cross-layer pair retains strict order. This loses exactly the chosen edge and preserves meet-closure. For k=1,n>=2, place n-1 points horizontally at y=0 with distinct x, and one point at y=1 whose x is strictly larger than the first x but equals the second x if n>=3 (when n=2 choose it larger than the only x). Its only strict comparison is with the first point, and meet-closure follows because the shared-y points with larger x have meet (x_new,0), present in S. Thus for n>=2k the two exact values are attained within the meet-closed class itself.

Moreover the positive maximizing strict poset must be an ordinal sum of balanced antichains, since its comparability graph is complete multipartite. For any two parts, orientations cannot disagree along a length-two directed path from one part back to itself: transitivity would make two vertices within that antichain comparable. Therefore all cross-part comparisons have the same orientation, and transitivity totally orders the parts. In d=1 the strict-chain complex is a simplex on S, so all reduced homology vanishes.

### Exact total-Betti extremum and rigidity for meet-closed boards

The following additional result uses the [Agent 53 meet-closed recurrence](../../rational-dyck-valley-triangles/im-results/meet-closed-board-topology-agent53.md), which has an analytic proof by deleting boundary vertices and a null-homotopic link inclusion. For S nonempty let p=min S coordinatewise, B the other points sharing a minimum coordinate, and S_v the strict upper filter of v. Write T(S)=sum of augmented reduced Betti ranks (include degree -1 for S empty). Then T(empty)=1 and T(S)=sum_{v in B} T(S_v). The same recurrence holds by coefficient with degree shifted by one. The filter excludes all |B| points and p.

Choose a largest child by total rank. Induction on |S| gives, whenever T(S)>0, a witness partition with parts s_i>=2, sum <=n, and product(s_i-1)>=T(S): prepend |B|+1 to a witness for the selected child; use T(S)<=|B| max_v T(S_v). Similarly a positive degree k-1 coefficient has a witness of exactly k parts. The arithmetic recurrence and support bound are kernel checked in MeetBettiAgent17.lean. Thus the total maximum is the ordinary integer product optimum P(n), achieved by layered antichains. P(0)=1, P(1)=0; for n=2,...,11 its values are 1,2,3,4,5,6,9,12,16,20. For n>=12, let a be the least nonnegative integer with a congruent -n mod 5, and c=(n-4a)/5. Then

    P(n)=3^a 4^c, 0<=a<=4.

Here c>=0 for n>=12. To see the exact classification of maximizing partitions, use all budget (a leftover vertex strictly improves any nonempty positive product). A part >=8 splits into 4 and its remainder, strictly improving the product. A part 2 can merge with another part, improving it. A 7 can split into 3+4 with equal product. Two 3s merge to 6; 3+5 ->4+4; 3+6 ->4+5; 3+4+4 ->5+6 all strictly improve. Hence no 3 survives in an optimal partition with n>=12, and no 7 survives either because its equal split creates a 3. Two 6s ->4+4+4; 6+4 ->5+5; 6+5+5 ->4+4+4+4 strictly improve. Thus no 6 survives at n>=12. Finally five 4s ->four 5s strictly improve, proving the formula and unique size multiset. For n<=11 simple partition enumeration gives optimum sizes (2),(3),(4),(5),(6),(7) or (3,4),(4,4),(4,5),(5,5),(5,6) respectively.

Rigidity: suppose T(S)=P(n)>0. If |B|+1=s and m=n-s, then T(S)<=|B| max_{j<=m} P(j). For m=1,2 the maximum over j<=m is 1, and if m>0 the resulting value |B|=n-m-1<n-1<=P(n), impossible. For m=0, all filters empty and S is an antichain. For m>=3, P is strictly increasing on n>=2 (append a vertex to one optimal layer), and P(m)>P(0)=1, so equality requires every S_v to have size m and rank P(m). In particular every v in B is strictly below every point in the good set S minus (B union {p}); so is p. The first layer is a strict antichain since every B vertex shares at least one minimum coordinate and cannot be strictly greater than another point. All other points form the common meet-closed strict upper filter. Induction gives an ordinal sum of antichains with exactly a maximizing size partition. This proves rigidity for all meet-closed boards, including all small orders; the empty board is separately conventional. In particular P(n)<=4^(n/5), with equality for positive n exactly when every layer has size five. The total value bound is not asserted new for general flag complexes (cf. Adamaszek 2014); the above is a direct recurrence and equality analysis in the meet-closed model.

## 5. Evidence and limits

- [Independent exact F2 checker](../sims/check_flag_betti_agent17.py): 1,253 unlabeled atlas graphs through n=7 including n=0, 500 seeded random graphs n=8..12, all sharp constructions n<=16, all feasible n,k and first-layer sizes n<=100. PASS. It computes ranks of literal clique-complex boundary matrices, independent of the analytic deletion proof.
- [Lean sharp-gap arithmetic](../sims/FlagGapAgent17.lean): nine named statements checked by Lean 4.36.0-rc2 with only standard propext and Quot.sound; no sorry, no native_decide. It checks exact smoothing gain, one-vertex product decrement, omitted-pair comparison, sum recurrence gap and scaling, and the sharp rank arithmetic.
- [Lean recurrence arithmetic](../../rational-dyck-valley-triangles/sims/MeetBettiAgent17.lean): ten named statements, standard axioms only, no sorry or native_decide. It verifies the coefficient and total layer witness recurrence, 2k support and the exponential bound.
- The Mayer–Vietoris and tensor homology arguments, graph structural equality, and identification of the balanced product are analytic, not end-to-end formalized. The finite checker is evidence, not the proof. Original Beers–Botnan Conjectures 33, 34, 36 remain under their existing separate priority hold; no original count increase from this companion.
