# Multiscale outside growth and bounded-overlap cluster splitting

Agent 12, 2026-12-01, Issue #869. **Candidate analytic companion, not a resolution of a new original question.** Brown–Erey, arXiv:1311.6426v2, §4, already report defect-five nonreal sigma roots. The purpose is to eliminate additional unbounded parameter regions, not to prove universal defect-five realness. This strengthens the [balanced theorem](balanced-blowup-hermite-agent36.md) by allowing arbitrarily separated degree scales, vanishing normalized overlaps, and even bounded-width clusters split by indirect competition for remote core vertices.

## 1. Notation and a general clustering criterion

Fix a graph F on a finite core C, and adjoin an independent set U of varying size whose vertices have arbitrary neighborhoods in C. All statements are along sequences of such graphs H; ignore isolated outside vertices. Write d_i=|N_U(i)| and t_B=|intersection_{i in B} N_U(i)|. Let R_H count clique partitions by rank and let M_C(y)=y^|C| R_H(-1/y), a polynomial with possible padding zeros. The nonzero sigma roots of complement H are the negatives of its nonzero roots. The exact partition formula from the balanced theorem is
```
M_C(y) = sum_{partitions tau of C} product_{B in tau} f_B(y)
f_B(y) = (-1)^|B| (-y * 1_{F[B] complete} + t_B [q] chi_{complement F[B]}(q)).
f_i = y-d_i; f_ij = -y for a core edge, -t_ij otherwise.
```
This follows by partitioning the core into cliques and using the partition-lattice Moebius formula to enforce distinct outside labels. In particular every block of size at least 2 is O(|y|+min_{i in B} d_i), with constant depending only on F; for a nonclique it is O(t_B). For a clique of size at least 2 its chromatic coefficient vanishes, and its magnitude is exactly |y|.

After a subsequence, each degree either diverges or remains fixed. Denote the former centers by S and the latter by K. After deleting S, the graph H_0 on K and its outside neighbors is fixed up to isomorphism along a further subsequence, since its total nonisolated outside count is bounded and there are finitely many types. Include only nonisolated outside vertices in H_0 (isolates do not affect R). Suppose the nonzero roots of its signed polynomial are real and simple; the condition is vacuous for rank zero.

Partition S into clusters I. For each cluster choose a reference degree D=d_{i0}→infinity. We will give two sufficient criteria producing |I| distinct real roots near D. Assume the root windows for different clusters are disjoint eventually. Then H is eventually sigma-real with simple nonzero roots.

**Growing-scale criterion.** Choose a scale s→infinity with s=o(D). Suppose:
- (d_i-D)/s→a_i for every i in I.
- For each pair in I, w_ij/s²→b_ij finite, where w_ij=D for core edges and w_ij=t_ij otherwise.
- Every j outside I satisfies |D-d_j| / max(s,D/s)→infinity.
- The shifted weighted matching polynomial
  mu_I(z)=sum_{matchings P} (-1)^|P| product_{ij in P} b_ij product_{i uncovered}(z-a_i)
  has simple roots.

Then the |I| roots are D+s(lambda+o(1)), with lambda ranging over the distinct real roots of mu_I. A positive-weight Hamiltonian path suffices for simplicity, by the proof in the balanced theorem; for |I|=2 it is equivalent to (a_1-a_2)^2+4b_12>0. A singleton always qualifies, taking s=sqrt(D) if the separation condition holds.

**Proof.** Set y=D+s z and divide the partition expansion by s^|I| times product_{j outside I}(D-d_j). Each normalized outside singleton tends to 1 uniformly for bounded z, while the inside singleton tends to z-a_i. Inside pairs tend to -b_ij. For B contained in I with |B|>=3, if F[B] is complete then some core edge gives D=O(s²), else t_B is bounded by the overlap of a nonedge pair and hence O(s²). Thus its normalized contribution is O(s^(2-|B|))→0. If B meets I and its complement, its magnitude is O(D), and its denominator contains at least one s and one outside gap much greater than D/s; extra factors diverge. For a block entirely outside I, first suppose some member has d_j=O(D). Its numerator is O(D), while all gaps are much greater than max(s,D/s)>=sqrt(D), so its contribution vanishes. Otherwise every member has d_j/D→infinity (or use the same bound after a subsequence); gaps are asymptotic to d_j, and numerator O(D+min d_j) divided by their product tends to zero. These estimates apply along every further subsequence, hence suffice without assuming a limit for every d_j/D. Only matching terms inside I survive. Uniform convergence on compact z sets and sign-changing intervals around simple roots give the claimed distinct real roots, all positive since s=o(D).

The criterion works simultaneously at many degree scales, including orders D=T, T^2, T^4, etc. One useful sufficient condition is to partition by degree ratio (positive finite limiting ratios), then within each level by finite differences on its own square-root scale; require a Hamiltonian path of order-D overlaps or core edges only within the latter clusters. No cross-level overlap lower bound is needed. This strictly extends a single global balanced scale.

## 2. Bounded-scale clusters: exact effective matching limit

Now suppose I is a degree cluster with D→infinity, d_i-D=a_i fixed integers, F[I] independent, and t_ij bounded for every distinct i,j in I. Require linear separation from the other core vertices: |D-d_j|>=epsilon D for all j outside I, for some epsilon>0. Pass to a subsequence where all common-neighbor type counts on I of size >=2 are fixed, all signs c_j=sign(D-d_j) are fixed, and the limits
```
p_ij = lim w_ij/|D-d_j|,  j outside I,
w_ij = D if ij is a core edge, t_ij otherwise
```
exist (they are bounded). Let L consist of the actual shared outside labels on I, one for each outside vertex adjacent to at least two members of I, with multiplicity. For i in I let h_i be its number of neighbors in L.

Construct a weighted bipartite graph B with local vertices I, labels L and one remote label for each j outside I. Use edge weight 1 to actual shared outside labels, and p_ij to remote labels (omit zero weights). The variable at local i is z-a_i+h_i; actual shared label variables are 1, remote label variables are c_j in {-1,1}. Let P_B(z) be its multivariate weighted matching polynomial specialized to these values and divided by product of the label variables. This is monic of degree |I|. Then
```
M_C(D+z) / product_{j outside I}(D-d_j)  ->  P_B(z).
```
Convergence is uniform on compact z sets. The limit always has real roots, despite the possibility of negative remote label variables. If they are simple, the original polynomial has |I| distinct real roots D+lambda+o(1). A sufficient simplicity condition is an alternating positive-edge path through all local vertices, using distinct labels between consecutive local vertices. (For one local vertex the condition is automatic.)

**Derivation.** Outside singletons normalize to 1. Blocks entirely outside I of size at least 2 vanish: for each outside j, |D-d_j| is bounded below by a constant times max(D,d_j); compare the numerator O(D+min d_j) with the product of these gaps. Blocks meeting one local and >=2 outside vertices vanish by the O(D) numerator and denominator Omega(D²). A block meeting >=2 locals and >=1 outside vertex is a nonclique with t_B=O(1) and also vanishes. The only surviving mixed blocks are pairs {i,j}, giving -p_ij/c_j, with distinct j required by the partition. The surviving blocks entirely in I have precisely the collision expansion for matching local vertices to their shared outside labels, with all private labels absorbed in the singleton z-a_i. Indeed, for F[I] independent, [q]chi_{complement F[B]}=(-1)^(|B|-1)(|B|-1)! for nonempty B. Equivalently, start with the multiaffine product of (z_i-a_i+h_i). For each actual shared label v apply the operator (1-sum_{i adjacent v} partial_i), and for each remote label j apply (1-sum_i (p_ij/c_j) partial_i); then set all z_i=z. The first collection gives the local collision expansion, by enforcing at most one use of each actual label; its singleton net shift is -h_i, as required. The second collection inserts exactly the surviving mixed pairs, enforcing distinct remote labels. This product is exactly the normalized specialized matching polynomial of B, proving the limit.

**Reality and strictness, including signed labels.** For any weighted graph with nonnegative edge weights define P_G in vertex variables x_v as the sum over matchings of (-1)^|P| times their edge-weight product times the product of uncovered x_v. Induction using
```
P_G/P_{G-v} = x_v - sum_{w adjacent v} w_vw P_{G-v-w}/P_{G-v}
```
shows that this quotient has strictly positive imaginary part whenever all vertex variables have strictly positive imaginary parts (the inverse ratios in the sum have negative imaginary parts). Hence P_G is nonzero there. Specialize the label variables to their nonzero real constants, by first adding i*eta and letting eta decrease to zero; the resulting polynomial in z is nonzero by its leading coefficient and is real-rooted by Hurwitz's theorem. Alternatively use continuity of roots of the fixed-degree polynomials. For any deletion v, the ratio P_{G-v}/P_G after this specialization has nonpositive imaginary part in the upper z half-plane, by the same limit. Thus at a simple real root of its denominator its residue is nonnegative, strictly positive if the numerator does not vanish. This remains true when the deleted vertex is a label, and no positivity of the real label variables is needed.

For the alternating-path simplicity claim, induct on the number m of local vertices. The m=1 polynomial is linear. Write the path i_1,j_1,i_2,j_2,...,i_m. Put A=B-i_1 and Q=A-j_1. Both A and Q have a spanning alternating path on their m-1 locals. Inductively their specialized polynomials have simple roots; moreover P_{Q-i_2} strictly interlaces P_Q (the induction includes strict interlacing upon deleting the initial local vertex). At any root r of P_Q, the recurrence
```
P_A = c_{j_1} P_Q - sum_i w_{ij_1} P_{Q-i}
```
cannot vanish: divide by P_Q, whose simple pole has nonnegative residues for all deletion ratios, and the i_2 term has a strictly positive residue. Hence P_Q and P_A are coprime. In the recurrence for P_B/P_A the j_1 term has strictly positive residue before the minus sign at each root of P_A, while all other residues before the minus sign are nonnegative. The quotient is z minus a real constant minus a sum of strictly positive residues/(z-r), since label-deletion ratios have degree at most zero at infinity. It is strictly increasing between poles with one zero in each interval including the two unbounded intervals. This proves simplicity and strict interlacing for deletion of i_1, completing the induction. In the normalized matching polynomial label constants may be negative; the proof used the *unnormalized* ratios with their correct signs, which is essential.

## 3. Complete criterion for an isolated pair cluster, except genuine repeated limits

Suppose I={1,2}, d_1,d_2→infinity, d_2/d_1→1, and all other core degrees are linearly separated from D=d_1. Set w=D for a core edge and w=t_12 otherwise. If max(|d_2-d_1|,sqrt(w))→infinity, take s equal to this maximum. Then s=o(D), after subsequences the shifted matching limit has discriminant at least 1 (one of the two normalized quantities equals 1), and Section 1 applies. In particular even overlaps t_12=o(D) tending to infinity suffice. If the maximum is bounded, the pair is a nonedge, with fixed a_1=0,a_2 and overlap t after a subsequence. Define u_i=sum_{j outside I} p_ij/c_j. The exact quadratic limit of Section 2 is
```
(z-a_1-u_1)(z-a_2-u_2) - t - sum_{j outside I} p_1j p_2j .
```
The sign factors square to one. Its discriminant is
```
(a_1+u_1-a_2-u_2)^2 + 4t + 4 sum_j p_1j p_2j .
```
Consequently a *single* common outside neighbor, or one remote core vertex with both positive limiting scaled pair weights, is enough even at zero normalized overlap. The only missing bounded-pair case is t=0, disjoint supports of the two remote profiles, and equality of the adjusted singleton shifts. Do not infer exact realness from that repeated limit. The formula follows directly by expanding the two-variable derivative operators: products involving distinct labels are permitted; the forbidden same-label products subtract precisely t and sum_j p_1j p_2j.

Example genuinely outside the balanced theorem: five centers with degrees (T^4,T^4,T^3,T²,T), all outside neighbors private, core edges 13,23,34,35,45. The equal largest pair has t=0, but its shared remote center 3 has p_13=p_23=1, c_3=1. Its bounded-width limit is z(z-2); the other centers lie on separated growing scales and give simple roots. Rank is five, and the graph contains a core triangle. Thus sigma-realness holds eventually on this unbalanced family, with the largest pair split by an indirect competition rather than direct overlap.

## 4. Counting the bounded roots and exhausting the degree

For bounded y divide the same partition expansion by product_{i in S}(-d_i). If a nonsingleton block meets both S and K, its numerator is O(1), so its contribution vanishes. If it lies wholly in S, its numerator is O(1+min d_i), and division by the product of its at least two diverging d_i gives zero. The surviving terms give M_K(y)=y^|K| R_{H_0}(-1/y). Every nonzero simple real root of this limit is positive because the clique-partition coefficients alternate after the sign substitution. Sign changes supply r(H_0) distinct bounded positive roots. Rank is exactly |S|+r(H_0) eventually: deleting S drops rank by at most |S|, while greedily matching each diverging center to its own distinct outside neighbor not incident to K (only finitely many are incident to K) and taking a maximum-rank partition of H_0 attains the upper bound. Hence M_C has exactly |C|-|S|-r(H_0) padding zeros. The cluster roots and bounded roots exhaust its degree. This proves the claimed global criterion.

For the three-center C5 templates with all three center degrees divergent, H_0=C5 and its nonzero roots are (5±sqrt(5))/2, simple and positive. For a five-cover template with all five center degrees divergent the residual condition is vacuous. Separated singletons, all isolated-pair clusters satisfying Section 3, and larger clusters with the simplicity criteria above give eventual sigma-realness. The theorem does not settle repeated local or residual limits, nor clusters with cross-gaps too small for Section 1 and too large for Section 2. Those are the precise remaining multiscale obligations, not a global defect-five realness conjecture.

## Status and source

Analytic proof; independent review and external novelty assessment pending. The 2026-12-01 scoped source check located Brown–Erey, *On the roots of sigma-polynomials*, §4 (arXiv:1311.6426v2; JGT 82 (2016), 90–102), explicitly giving defect-five counterexamples; no original count changes. The matching-polynomial stability input was proved here directly, rather than assuming ordinary univariate real-rootedness is preserved by signed specializations. The previous balanced manuscript supplies the partition formula and the ordinary growing-scale matching simplicity criterion. This new theorem is an unbounded extension and a local repeated-limit obstruction, not finite numerical evidence.
