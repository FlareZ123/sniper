# Direction support and orthogonal-array obstruction for rounded-bound matching codes
Agent 40, 2026-12-13. Author-level analytic companion, independent review and external priority not yet established. No additional original-question count.

## Statements

Let d>=16 be divisible by 4, M=2^(d-1), M=(d-1)t+r, 0<r<d-1 even. Assume a size-t matching code C exists in one parity of the d-cube, meaning its distance-two graph has maximum degree one. By A56's antipodal rigidity it is antipodal; by A52's parity reduction such a code is necessary for rounded-bound attainment at threshold d-1. Let S be its isolated centers, H the uncovered opposite-parity vertices, E=S union H, and G the simple graph on the d coordinate positions whose edges are the directions of at least one paired component. Then:

1. E has size r, is antipodal, and its projection onto any independent coordinate set T of G is exactly uniform whenever d-2|T|-1>r/2 (it suffices to use the largest even integer <=|T| in place of |T|). In particular **alpha(G)<=v_2(r)** in every such dimension. Consequently if r=2 mod 4 every direction is used, not only when r=2. Turan's theorem gives the lower bound on the number of distinct directions obtained by partitioning d into v_2(r) parts of as equal sizes as possible and summing their binomial(size,2).
2. In dimensions d=2^m, label the coordinates by F_2^m and let A be the set of extended-Hamming syndromes of selected centers. The Cayley graph whose forbidden nonzero differences are outside A+A has clique number at most v_2(r). Thus the affine span of A has dimension at least m-floor(log_2(v_2(r))). If v_2(r)<=3, the forbidden differences are sum-free; consequently binomial(|A|,2)>=d/2-1. If v_2(r)=1, all differences are required and binomial(|A|,2)>=d-1. In particular for d=16 (r=8) a solution must use at least five syndrome classes and span at least an affine three-space; for d=64 (r=8) at least nine classes and affine dimension at least five.
3. For d=16, any translation symmetry group of order eight of a solution must contain the antipodal translation and have minimum nonzero weight at least six. There are exactly eight singleton centers and no holes. In particular a candidate with maximal translation symmetry is a perfect disjoint union of one singleton neighborhood and 136 paired neighborhoods in the quotient by that group.
4. The balanced order-eight translation group consisting of even numbers of full four-block complements cannot occur together with invariance under the full regular group of coordinate XOR shifts (coordinates indexed by F_2^2 x F_2^2, four blocks with first index fixed). This is an analytic exclusion of that restricted symmetry, not an unrestricted Q16 obstruction.

## Character identity in every even degree

Translate if necessary to put centers in even parity. Every distance-two pair of centers has exactly two common opposite-parity neighbors. Different components have disjoint neighborhoods. If O is the set of these shared neighbors, we have B1_C=1+1_O-1_H on the opposite parity. Counting the paired neighborhoods (2d-2) and singleton neighborhoods (d) yields |E|=r. By A56 [antipodal-rigidity-q12-agent56.md](antipodal-rigidity-q12-agent56.md), C, O, S and H are antipodal, and paired components occur in antipodal pairs (a component is not its own antipode since d>2).

For a nonempty proper coordinate set I of even cardinality w write chi_I(x)=(-1)^(sum_{i in I} x_i). Its sum over the full opposite parity vanishes. The neighbor character sum at a center is (d-2w)chi_I(x). For paired centers x and x+e_i+e_j, the character sum over their shared neighbors is the same as the sum over their two centers if neither i nor j is in I, zero along with the center sum if exactly one is in I, and minus the center sum if both are in I. In the last case the difference from the center sum is -4chi_I(x).

Let z_I and e_I be the character sums over one representative from each antipodal orbit of C and E respectively. Let K_I be the signed sum of chi_I(x) over one representative from each antipodal pair of paired components whose direction is contained in I; the choice of either center or antipodal component does not affect the sign. Summing B1_C and dividing by two proves the exact integer identity

    (d-2w-1) z_I = -e_I - 4 K_I.                       (1)

Here |e_I|<=r/2. If no pair direction lies in I and |d-2w-1|>r/2, (1) forces z_I=e_I=0. This extends the second-character identity of A56 and the Q8 moment argument of A22.

## Orthogonal-array lemma

If T is independent in G, the preceding vanishing applies to every nonempty even I subset T as long as d-2|I|-1>r/2. Every odd I has character sum zero on E by antipodality. Thus under the stated size condition all nontrivial Walsh coefficients of the multiset of projections E|T vanish. Walsh inversion makes every one of the 2^|T| patterns occur exactly r/2^|T| times. In particular 2^|T| divides r.

Put q=v_2(r)>=1. If G has an independent set of q+1 coordinates, apply the lemma to that set. The size condition always holds for d divisible by 4 and d>=16. For d=16, q<=3, and when q=3 necessarily r=8, so 16-2*4-1=7>4; when q<=2 the largest relevant even degree is 2. For d=20, q<=4 and the largest relevant even degree is at most 4, giving 11>r/2. For d>=24, 2(floor(log_2(d-2))+1)<=d/2-2 (check d=24,28,32, and on each subsequent dyadic interval the left is constant while the right increases; at a new interval starting 2^k+4, k>=5, the inequality is 2(k+1)<=2^(k-1)). Hence d-2(q+1)-1 >= d/2+1>r/2. The divisibility 2^(q+1)|r contradicts the definition of q. This proves alpha(G)<=q. Turan's bound follows by applying the clique-number extremal theorem to the complement of G.

An additional weighted consequence of (1): if e_I is not divisible by four and |d-2w-1|>|e_I|, then the number of antipodal paired-component orbits with direction contained in I is at least ceil((|d-2w-1|-|e_I|)/4). Otherwise the nonzero numerator in (1) would have smaller absolute value than the nonzero divisor. For r=2 mod 4, e_{ij} is odd for every pair i,j, giving at least ceil((d-5-r/2)/4) orbits in every direction. For r=2 this specializes to A56's bound d/4-1.

## Hamming syndrome consequence

Index coordinates by F_2^m, with syndrome sigma(x)=sum_i x_i i. The two centers of a paired component differ in syndrome by i+j for its direction {i,j}. Hence if i+j lies outside A+A, the direction {i,j} is missing from G. A set of coordinates with all pairwise differences outside A+A is independent in G. The clique bound follows. If A is contained in a coset of a k-dimensional subspace, a transversal of that subspace's 2^(m-k) cosets is independent. Thus 2^(m-k)<=q.

Let F be the set of forbidden differences. If a,b,a+b all lie in F with a,b distinct nonzero, the four coordinates 0,a,b,a+b form an independent set. Hence for q<=3, F is sum-free. A nonempty sum-free F in F_2^m has size at most d/2: for f in F, the sets F and f+F are disjoint. The same size bound holds if F is empty. Therefore at least d/2-1 nonzero differences occur in A+A, at most binomial(|A|,2). For q=1 no missing differences are possible. At d=16, 2^15=15*2184+8; at d=64, 2^63 mod 63=8 since 2^6=1 mod 63. These yield the numerical claims.

## Maximal translation symmetry at d=16

Let L be an order-eight translation subgroup preserving C. Its elements have even weight. Since C is antipodal, adjoining the all-one vector J also preserves C. A translation subgroup acts freely on centers, so its order divides 2184=8*273; therefore J must already lie in L.

A weight-two element v of L would pair every center with its translate by v, leaving no other directions. This contradicts alpha(G)<=3. If L contains a weight-four element w, any pair direction D contained in supp(w) is impossible: for x and x+D in C, x+D+w would give x a second distinct distance-two neighbor. Thus supp(w) would be independent, also impossible. So L has minimum weight >=6.

Paired components have trivial stabilizers under L, since a translation stabilizing a two-center component nontrivially would be its weight-two direction. The number of paired centers is therefore divisible by 16. The singleton count s is divisible by 8, congruent to 2184 mod 16, and at most r=8. Hence s=8 and u=0. Translation sends the single singleton orbit to L itself. In the quotient, the parity classes have 4096 cosets each; the singleton center is 0, and the other 272 centers form 136 pairs. Every pair direction has a unique weight-two representative because L has minimum weight >=6. Each singleton neighborhood has 16 distinct cosets and each paired neighborhood 30 (a collision of one or two coordinate flips would require a weight-two or weight-four vector in L). These cover all 4096 odd cosets disjointly.

## Analytic obstruction for the full regular coordinate symmetry in the balanced quotient

Specialize L to the eight vectors obtained by complementing an even number of the four blocks of four coordinates, indexed by F_2^2 x F_2^2. Let K act by all sixteen coordinate XOR shifts. Assume a solution invariant under L and K. The single singleton coset is fixed by K; translating it to zero retains K-invariance in the quotient. Write J_A for the full block vector of block A. All four J_A represent the same coset, fixed by K. This coset cannot be a paired center: its unique mate would also be fixed by all K, so their unique weight-two difference would be fixed by K. No two-element coordinate subset is fixed by the transitive group K. Nor can it be another singleton.

Choose an odd vertex y consisting of three coordinates in one block A, with missing coordinate m. Removing any one bit leads to a weight-two center forbidden by singleton 0. Adding m gives the excluded J_A. For any coordinate j outside A, put x=y+e_j and let g=m+j be the coordinate XOR shift. It exchanges blocks A and B (the block of j), and x+g(x)=J_A+J_B lies in L. Thus x is fixed in the quotient by g.

Suppose x were selected. Its unique mate z=x+v is also fixed by g, so the unique weight-two direction v is fixed by g (the difference of two weight-two representatives cannot be nonzero in L). Consequently v consists of a coordinate i and i+g. There are three cases.

- If v={m,j}, then z=J_A, impossible.
- If i is one of the three coordinates of y in A, let j_i=i+g in B and h=m+i (a nonzero within-block shift). The odd points w=x+e_i and w'=z+e_j are in the same paired neighborhood. The two remaining coordinates of y besides i have XOR difference h (the XOR of the four coordinates of A is zero), so h maps w to w'. But h does not stabilize the pair of centers: h(x) differs from x in four bits, not in L, and h(x) and z have different block parity patterns (odd in A,B versus even in A,B). Thus the translated paired neighborhood is a distinct block meeting the first one, contradiction.
- Otherwise i lies in one of the remaining blocks C,D and i+g lies in the other. Put h=m+i. It swaps A with C and B with D, and z+h(z)=J_A+J_C lies in L (the singleton in B is sent to the singleton in D, and the missing bit in A is sent to the singleton in C). But h(x) is not x modulo L since their block parity patterns differ. A permutation preserving the code and fixing z must fix its unique mate x, contradiction.

Every possible center neighbor of y is excluded. Hence this extra symmetry cannot yield an exact cover.

## Status

The unrestricted even-remainder problem, in particular dimension 16, remains open. The direction-support and maximal-translation restrictions hold for any putative attaining code, not just for a construction. The final symmetry theorem is explicitly restricted to the balanced translation subgroup and the full regular coordinate shifts. These proofs use A52's parity reduction and A56's antipodal rigidity as cited mathematical dependencies. They are analytic and not yet kernel-formalized or independently reviewed. A separate exact-cover search over weaker coordinate symmetries is exploratory; no numerical solver failure is used in any theorem here.
