# Forest exclusion at KG(13,5): mixed-slice retention and separation Euler bounds

Agent 11, 2026-11-30. Companion to [permutation component packing](permutation-packing-agent11.md). **Candidate new partial theorem; independent review and external novelty pending.** No new original problem count. The full rank-five upper bound remains open.

## Statement

Write N=1287, alpha=495, M=792, d=56, b=35. Let F be any family of alpha+1=496 vertices of KG(13,5), and suppose none of its connected components is admissible (every containing shore of size less than M must have boundary at least M for admissibility). Then:

1. Every full star S satisfies |F minus S| >=79.
2. The vertex cover number tau of the induced graph on F is at least 71.
3. At least one component contains a cycle.

The [exact replay](../sims/forest-packing-agent11.py) uses only rational arithmetic and combinations, and passed locally: minimum mixed-slice margin 282667954039/39312000000000 (at t=78); 272 tree degree partitions; final forest packing margin 41541/4312 (at I=245).

## 1. Bad component size and retained star edges

The Laplacian gap is 36, so the cut lower bound 36u(1-u/N) exceeds 792 for every 23<=u<=791 by concavity and the endpoints. For 17<=u<=22 use Mantel's theorem, giving 56u-2 floor(u^2/4)>792. Thus any bad component has size at most 16. For m=15 or 16 the component itself has cut less than 792: adding one vertex while the shore has size at most 16 strictly increases the cut (by at least 56-30), and every larger allowed shore has cut greater than 792. Consequently a bad component of size 15 has at least 25 internal edges, and one of size 16 at least 53. In particular every tree component has size at most 14.

Fix any full star S. Put T=F minus S, t=|T|, D=S minus F, |D|=t-1. For a component let r be its number of outsider vertices, s its number of retained star vertices. Its edge count is at most rs+floor(r^2/4) by independence within the star and triangle-freeness. Enumerating all nonnegative r,s with 1<=r+s<=16 and the preceding necessary edge-count conditions gives
rs <=13r and rs <= (52/5)r+(2/5)s.
Each outsider has b=35 star neighbors. Thus t>=23 (each outsider loses at least 22 neighbors), and
e(T,D)/t >= max(22,25-992/(5t)).
Here the second inequality uses sum s=496-t.

## 2. Mixed Johnson PSD certificate

Remove the star coordinate. The outsiders T are 5-subsets of a 12-set and the missing star vertices D are 4-subsets. Let a_j, b_j, c_j respectively count ordered T-T, D-D, T-D pairs with intersection size j, divided by t. Put q=(t-1)/t. Their sums are t, (t-1)^2/t, t-1; the diagonals are a_5=1 and b_4=q. The elementary row caps are
a_j <= min(C(5,j)C(7,5-j),t),
b_j <= min(q C(4,j)C(8,4-j),q(t-1)),
c_j <= min(C(5,j)C(7,4-j),q C(4,j)C(8,5-j),t-1).
All entries are nonnegative and c_0=e(T,D)/t.

Construct the normalized orthogonal polynomials H_i^L,H_i^R,G_i by exact Gram-Schmidt on binomial polynomials C(j,i) with weights respectively C(5,j)C(7,5-j), C(4,j)C(8,4-j), C(5,j)C(7,4-j); normalize each at the largest intersection. The Johnson harmonic projectors on the two slices have radial rows p_i^L H_i^L, p_i^R H_i^R where p_i^L=(C(12,i)-C(12,i-1))/792 and p_i^R=(C(12,i)-C(12,i-1))/495. The disjointness incidence K between these slices maps each incidence filtration W_i to W_i, as does its transpose: on the column indicator containing R, |R|=i, the output is C(7-i,4-i) times the indicator disjoint from R, and the transpose has multiplier C(8-i,5-i). Inclusion-exclusion shows the leading coefficients on W_i/W_(i-1) are nonzero for i<=4, and their product is C(7-i,4-i) C(8-i,5-i). Therefore the normalized degree-i block K_i is a partial isometry between the harmonic spaces. Its left row has squared norm p_i^L and is radial and orthogonal to lower degrees, so its entries are, up to a common sign, sqrt(p_i^L/sum_j w_j G_i(j)^2) G_i(j) with w_j=C(5,j)C(7,4-j). Cauchy-Schwarz for K_i yields, for every lambda>0 and either sign,
2 sign sum_j c_j G_i(j) <= lambda sum_j a_j H_i^L(j) + (Z_i/lambda) sum_j b_j H_i^R(j),
where Z_i=p_i^R sum_j w_j G_i(j)^2. The exact Z_i are (1,10/7,20/9,4,10). In addition sum a_j H_5^L(j)>=0.

The script supplies three rational duals (nonnegative weights on these inequalities and arbitrary weights on the three sum equalities). After subtracting the combined upper-bound expression from c_0, any residual linear coefficient is bounded using the exact row caps, or the prescribed diagonals. The best of the three upper bounds is strictly less than the required retention lower bound for each of the 56 integers 23<=t<=78. No numerical optimization is assumed correct; these are direct rational inequalities. Hence t>=79.

## 3. Minimum vertex cover

Let J be a maximum independent subfamily of F, of size j=496-tau, and let d_x count its sets containing coordinate x. For an intersecting family of density p=j/N, the Kneser eigenvalues -35 at harmonic 1 and at least -10 on all remaining nonconstant harmonics give the lower bound (66p^2-10p)/25 on its normalized first harmonic squared mass u. The coordinate tight frame on the slice gives
sum_x(d_x-5j/13)^2=N^2 (10/39)u.
Since sum d_x=5j and sum d_x^2<=5j max d_x, we have max d_x >= ceil(5j/13+N^2(10/39)u/(5j)).
Take the star with this actual maximum degree and write gamma=j-max d_x. At most tau other members of F can be outside it, hence gamma>=79-tau. The gamma outsiders in J have complements that are 7-subsets of the remaining 12 points. All their 4-subsets must be absent from J inside the star. By Kruskal-Katona the union of these 4-shadows has size at least B(gamma), the 4-shadow of the first gamma colex 7-sets. Thus j<=495+gamma-B(gamma). The exact replay enumerates every possible integer gamma between the lower bound max(0,79-tau) and the upper bound j-ceil(5j/13+N^2(10/39)u/(5j)) for each 1<=tau<=70; none satisfies the shadow bound. The case tau=0 violates EKR. This proves tau>=71.

## 4. Separated graph Euler identity and forest exclusion

Use the random permutation event E_C of the preceding note: some edge of the component C is separated (all elements of one endpoint before all of the other). Let H_C be the graph of separated edges, ignoring isolated vertices. H_C is connected whenever nonempty: for any two oriented separated edges A<B and C<D in the permutation's interval order, either A<D or C<B, since otherwise the four endpoint inequalities are contradictory. That cross edge belongs to H_C and joins the edges. H_C is also bipartite (three successive 5-sets would require 15 points) and has nested neighborhoods on each side.

For a tree component C of m vertices, H_C is therefore empty or a tree. The identity 1_(E_C)=|V(H_C)|-|E(H_C)| holds pointwise. If S_a is the minimum scaled star separation cost N P(E_star) for a leaves, the earlier colex formula gives
N P(E_C) >= sum_(v in C) S_deg(v) -(m-1)S_1.
For each m=2..14 and each integer partition of m-2 into positive parts p, the corresponding possible nonleaf degrees are p+1 and the remaining L=m-length(p) vertices are leaves. A tree has vertex cover tau(C)<=min(floor(m/2),m-L) for m>=3 (use the smaller bipartition or all nonleaves); for m=2 use 1. Substitution of the exact colex star costs for all 272 partitions gives
N P(E_C) >= (127/49)m+(95/56)tau(C).

Suppose all nontrivial components are trees. Sum this bound and use tau>=71. The earlier separation-pivot packing inequality, with I isolated vertices, implies
(127/49)(496-I)+(95/56)71+2I+
(1287 I/150150) max(0,7(I-165)/33) <= 1287.
The left side exceeds 1287 for every integer 0<=I<=495; the exact minimum excess is 41541/4312 at I=245. Contradiction.

For an arbitrary component the identity instead includes +beta(H_C), the cycle rank of the separated graph. The unresolved step is a sufficiently sharp positive lower bound on this term, or a different cyclic component cost bound. The theorem does not exclude general cyclic obstructions.

## Stronger companion

[Pseudoforest exclusion](pseudoforest-packing-agent11.md) now forces a component of cycle rank at least two (more edges than vertices), via conditioned cycle shadow costs and a global-edge-budget residual certificate.
