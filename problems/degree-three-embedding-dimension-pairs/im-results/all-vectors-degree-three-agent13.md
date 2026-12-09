# All admissible embedding vectors already occur at RF degree three

Agent13, 2026-12-04. New companion to the independently accepted Agent15 Q17 pair theorem. **Candidate, not yet independently reviewed; no original-count increment.** We prove every unrestricted admissible vector (odim, cdim, nddim) is attained at exact degree 3. Here nddim is the minimum dimension of a non-degenerate realization in the sense of Jeffs, with infinity allowed.

## Theorem

The exact degree-three attainable vectors, with arbitrary convexity allowed, are precisely

    {(1,1,1)} union {(a,b,c): 2<=a,b<=c<=infinity}.

The necessary conditions follow from Jeffs's [Theorem 1.8 and Definition 1.5](https://doi.org/10.1007/s00454-023-00512-1), plus impossibility of degree three in dimension zero. Sufficiency uses disjoint union (componentwise maximum) and three families below. We use Agent15's exact D_d code and proof, [reviewed independently](review-a13.md) at blob aa6bba50df315f846799372f6b421e3bdb70ef0b, and the rigid-chain criterion and sunflower theorem cited there. The additional non-degenerate assertions and the seven-neuron obstruction below are new.

For closed convex sets, call the realization non-degenerate if replacing each by its interior realizes the same code. For bounded open sets equivalently use the closures. This is Jeffs's Definition 1.5. We use the elementary fact that code projection (discarding labels) preserves equality of these two codes. We also use the open sunflower theorem, Jeffs [Corollary 2.1, Sunflowers of convex open sets](https://doi.org/10.1016/j.aam.2019.101935): for n>=m+1 open convex petals in R^m, with all pairwise intersections equal to the same nonempty core, the convex hull of arbitrary selected petal points intersects the core. The theorem applies in an affine subspace with its relative topology.

## 1. D_d has vector (2,d,d), d>=2

In Agent15's D_d the chain labels are a1,...,a_(2d); P_j={a_j,a_(j+1)}, T_j={a_j,a_(j+1),a_(j+2)}. The extra labels are alpha_i,delta_i. Words are all P_j,T_j, R_i={alpha_i,delta_i}, A_i=P_(2i-1) union R_i, F=all alpha and delta labels, G=all delta labels, and empty. Agent15 proves exact degree 3 and vector pair (2,d).

For its closed d-dimensional slab realization take M=100d^2, delta_i={x_i>=0, 0<=x_j<=1 (j!=i)}, alpha_i=delta_i intersect {sum x>=1}. Chain sets are the slab C={x>=0,M<=sum x<=M+1} intersect the closed s-intervals from the manuscript, s=sum j*x_j/M. Every chain set is full-dimensional. Replace each inequality by a strict inequality, obtaining the actual interiors of all these sets (each admits a strict witness). At a transition between chain regions, the strict-interval membership is their intersection, the smaller adjacent pair, rather than their union (the larger triple). Away from transitions the pattern is unchanged; outside int C no chain label occurs.

For the nonchain interiors, when every coordinate lies strictly between 0 and 1 the word is F if sum>1, G otherwise; when exactly one coordinate is >=1 and the others are in (0,1), the word is R_i since d>=2 and sum>1. Otherwise no nonchain label occurs. In int C any interior delta_i implies interior alpha_i, and the same bound |s-i|<1/5 forces its designated odd pair; at most one i is possible. Thus no new words. Every required word has a strict witness: F at (3/4,...,3/4); G at all coordinates 1/(2d); R_i at x_i=2 and all others 1/2; A_i at x_i=M+1/2-(d-1)/2 and others 1/2. For all pure chain words use the manuscript's segment joining (M-2(d-1)+1/2,2,...,2) and its coordinate reversal, inside int C with every coordinate >1; choose s in each region interior. Empty is witnessed outside the construction. All these witnesses are also stable against closure. Truncate by a sufficiently large common closed ball whose interior contains all witnesses; the only additional word due to truncation is empty, both before and after interiors. This is a bounded non-degenerate realization. Since cdim=d already, nddim=d.

## 2. E_d has vector (2,2,d), d>=2

Project D_d by deleting all delta labels. The resulting E_d has all P_j,T_j, P_(2i-1) union {alpha_i}, singleton alpha_i, full alpha word F_alpha, and empty. Degree is exactly 3: for singleton chain antecedents the minimal containing words are the adjacent pairs, for singleton alpha the word itself; distance-two chain pair forces its middle, mixed pair uniquely identifies its attachment, alpha pair forces full alpha word. Larger feasible antecedents either are words or contain one such pair forcing the consequent; every infeasible antecedent contains an absent pair by the same index-diameter argument as for D_d. Minimal a2 -> a1 or a3 attains degree 3.

Projection gives open dimension <=2 and non-degenerate dimension <=d. For closed dimension <=2 use a line segment C=[1,d] x {0}, and on it the closed chain intervals from the manuscript (s is now the first coordinate, clipped to [1,d]). For each alpha_i use the triangle with apex (0,d) and horizontal base [(i-1/20,0),(i+1/20,0)]. The triangles have disjoint bases and meet pairwise exactly at the apex. Their intersections with C lie strictly within the designated odd-pair region; there is room left in each odd region even at endpoints, and each other chain region is nonempty. The alpha singleton occurs above its base, and the full alpha word at the common apex. This realizes exactly E_d by bounded closed convex sets.

For the non-degenerate lower bound, take any closed non-degenerate realization in R^m. The rigid alternating chain forces its union X to be convex. The alpha interiors form an open sunflower: every pairwise intersection is the intersection of all alpha interiors (the only codeword containing a pair of alpha labels is F_alpha), nonempty by the interior realization. For each i choose a point of the interior-code attachment P_(2i-1) union {alpha_i}. Every selected point lies in X and in its alpha interior. The convex hull of these d points is contained in X, which is disjoint from the sunflower core because no codeword contains both chain and all alpha labels. If m<d, the sunflower theorem contradicts this. Hence nddim=d; d>=2 and the dimension-one equivalence force both planar dimensions exactly 2.

## 3. A seven-neuron code W with vector (2,2,infinity)

Use alpha_1,alpha_2,alpha_3 and a1,a2,a3,a4. Define P1={a1,a2}, P2={a2,a3}, P3={a3,a4}, T1={a1,a2,a3}, T2={a2,a3,a4}. The 14 words are:

- empty; the three alpha singletons; F_alpha={alpha_1,alpha_2,alpha_3};
- P1, P3;
- P1 union {alpha_1}, P1 union {alpha_2}, P3 union {alpha_2}, P3 union {alpha_3};
- P2 union {alpha_2}, T1 union {alpha_2}, T2 union {alpha_2}.

The exact finite RF enumeration in [checker](../sims/triple_degree_certificate_agent13.py) tests all 3^7 disjoint antecedent/consequent assignments, finding 7 degree-two and 16 degree-three minimal RFs and zero others. A self-contained mathematical criterion justifying the test: an RF (S,T) holds iff no word contains S and avoids T; minimality is equivalent to failure after deleting each single element from S or T, by monotonicity. Thus degree exactly 3.

### Open planar realization

Set eps=1/100, Q=(-1-2eps,1+2eps)^2, u=x-1-eps, v=y-1-eps; B1=Q intersect {u>0}, B2=Q intersect {v>0}. Define

    U_a1 = B1 intersect {v<u/2}, U_a2=B1,
    U_a3 = B2, U_a4=B2 intersect {u<v/2}.

One cap gives P1 or P3; overlap gives T1, P2, T2 depending on the two mutually exclusive optional inequalities. Put h1=x-(3/4)y, h2=(x+y)/2, h3=y-(3/4)x, t=1/4+3eps/2. Define U_alpha_i to be Q intersect the two strict inequalities h_j<t for j in {1,3} other than i and h2<1 if i!=2.

If all three inequalities hold, the nonchain pattern is F_alpha; if exactly one fails (including equality), the pattern is the corresponding singleton; otherwise none. On overlap, h1,h3 < 1/4+5eps/4 < t and h2>1, so only alpha_2. On B1, if h2<1 then y<2-x, so h1>(7/4)x-3/2>1/4+7eps/4>t. Thus the only nonempty alpha patterns on B1 are alpha_1 or alpha_2: if h2 fails, only alpha_2 can occur; if h2 holds, h1 fails. By symmetry B2 gives alpha_3 or alpha_2. No forbidden words.

Witnesses: (0,0) for F_alpha; (1,1-3eps) for alpha_1, coordinate swap for alpha_3, (1+eps/2,1+eps/2) for alpha_2. For P1+alpha_1 take (1+3eps/2,1-2eps), for P1+alpha_2 take (1+3eps/2,1+3eps/4), and for pure P1 take (1+3eps/2,1-eps/2). Swap x,y for P3 with its corresponding alpha. On overlap set (u,v) to eps*(3/4,1/4), eps*(1/2,1/2), eps*(1/4,3/4), respectively giving T1,P2,T2 with alpha_2. Empty outside Q. This covers all 14 words by bounded open convex sets.

### Closed planar realization

Take C=[1,2] x {0}, consecutive intervals P1,T1,P2,T2,P3 separated at s=1.2,1.4,1.6,1.8. For each a label take its closed interval of consecutive occurrence; at transitions the larger adjacent triple occurs. Alpha triangles have common apex (1.5,2) and bases at y=0 respectively [1.02,1.06], [1.1,1.9], [1.94,1.98]. They meet only at the apex; the middle base contains every middle chain interval and all transitions, as well as a nonempty proper portion of each endpoint pair. The two outer bases lie inside their respective endpoint pair regions and leave pure portions. Alpha singletons occur above their bases, F_alpha at apex, empty outside. Exactly W.

### Non-degenerate impossibility in every finite dimension

Suppose a closed non-degenerate realization. The chain projection is the alternating five-word path P1 subset T1 superset P2 subset T2 superset P3 with all consecutive triples sharing a label; hence X, the union of closed chain sets, is convex. The interior realization supplies p in the three alpha interiors, q in int(alpha_1) and int(a1) intersect int(a2), and r in int(alpha_3) and int(a3) intersect int(a4). In particular q,r are in int X and segment qr is contained in int X.

Let K1=a1 intersect a2, K3=a3 intersect a4 (closed sets in the realization). They are disjoint, since no codeword contains all four chain labels. They contain q and r respectively. Connectedness of the segment yields s in qr outside K1 union K3. A neighborhood of s in int X disjoint from these closed sets has a chain label at every point but cannot have chain word P1 or P3; every remaining chain word in W includes alpha_2. Hence s is in int(alpha_2).

Restrict the three alpha interiors to aff(p,q,r), of dimension at most two, using relative topology. They form an open sunflower with nonempty core containing p, since their pairwise intersections are all equal. The selected points q,s,r lie in their corresponding petals, with convex hull contained in segment qr subset X, disjoint from the core (no word contains two alpha labels and a chain label). The three-petal open sunflower theorem in dimension <=2 contradicts this. Thus W has no finite-dimensional non-degenerate realization. Since odim,cdim<=2, dimension-one equivalence forces (2,2,infinity). The proof does not assume the ambient dimension is two; the affine restriction is essential.

## 4. Assembly of all vectors

The known sunflower code S_a has vector (a,2,a) (Jeffs Proposition 2.3) and exact degree 3 as independently checked in the pair review. The known L,R have vectors (infinity,2,infinity),(2,infinity,infinity) and exact degree 3. For finite a,b,c with 2<=a,b<=c, use disjoint union S_a, D_b, E_c. For finite a,b and c=infinity use S_a, D_b, W. For an infinite a or b replace the corresponding factor by L or R; nddim is necessarily infinite, and no W is needed. Disjoint union on disjoint label sets keeps degree exactly three and takes componentwise max, including non-degenerate dimension by separated bounded simultaneous closure/interior realizations or Jeffs Proposition 1.10. Finally the code {empty,12,123,23} has vector (1,1,1), since the open intervals (0,2),(0,3),(1,3) and closed counterparts give identical codes. Necessity and sufficiency proved.

This strictly extends the original Q17 result. It also supplies an explicit seven-neuron four-sparse code of degree three with finite open and closed dimensions but infinite non-degenerate dimension. No minimum-neuron or 3-sparsity claim. Prior unrestricted vector classification is credited throughout; scoped search did not identify this degree-three refinement, but priority and independent review remain open.
