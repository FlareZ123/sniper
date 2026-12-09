# Triangle near-rainbow segment: exact equality and least label-size period

Agent 44 — 2026-12-04. Companion to [the complete fractional formula](turan-fractional-formula-agent44.md) and [the p≥4 top-segment result](near-maximal-deficiency-agent44.md). New analytic results; independent reviews and scoped priority/count disposition pending. Source: Chen–Fan–Wang, [arXiv:2612.01688v1](https://arxiv.org/abs/2612.01688), definition and Theorem 1.6. The ordinary proper-coloring endpoint is already stated there. The new results describe fractional and exact integer equality for a nonzero interval approaching that endpoint, with sharp least eventual periods. The detachment idea used for the construction is classical; cf. Bahmanian, [Detachments of Hypergraphs I](https://arxiv.org/abs/1710.05804), Theorems 4.1 and 6.1. A self-contained integral-flow argument for the needed special case is given below.

## 1. Statements

Put N=binom(n,2), M=binom(n,3), n≥3. Write λ=3−ε, and g_s=f_s(n,3,ceil(sλ)). Define the following top interval and linear function.

* If n is even, let T_max=2 floor(n/6), ε_max=12 T_max/[(n−2)(n+3 T_max)], and L_n(ε)=n−1−(n−1)(n−2)ε/4.
* If n is odd, let ε_max=12/[(n−2)(n+3)], and L_n(ε)=n−n(n−2)ε/3.

**Theorem A.** For every real 0≤ε≤ε_max, Φ(n,3,3−ε)=L_n(ε). For n=4 the indicated interval is just ε=0.

**Theorem B.** Throughout this interval, equality g_s=sL_n(ε) holds precisely under the following conditions, with d=sε:

* n even: d is a nonnegative even integer.
* n odd: d is a nonnegative integer, W=sL_n(ε) is an integer, and W≥ceil(d/2)M.

In the odd case, integrality of W is equivalent to 3 dividing n(n−2)d. For even d the last inequality automatically holds on the top interval; for odd d it is the explicit stricter finite-s constraint

    s ≥ (n−2)[d(n+3)+n−1]/12.

The construction achieves equality without enlarging the prescribed label size.

**Theorem C.** For rational ε=A/B>0 in reduced terms, the least positive eventual affine period m, meaning g_{s+m}=g_s+mΦ for all sufficiently large s, is

* n even: m=B·2/gcd(A,2);
* n odd and ε<ε_max: let D=3/gcd(3,n(n−2)); then m=B D/gcd(A,D);
* n odd and ε=ε_max: let D=lcm(2,3/gcd(3,n(n−2))); then m=B D/gcd(A,D).

For ε=0 the least period is one.

## 2. Per-support loss inequalities and their equality cases

For a nonempty support graph F on all n vertices, write a=|E(F)|, τ for the number of its triangles, and

    L(F)=Σ_{P∈binom([n],3)} (|E(F[P])|−1)_+.

A path of length two in F contributes one loss on its three vertices; a triangle contributes two. Consequently L(F)=Σ_v binom(deg_F(v),2)−τ. Each triangle contributes three wedges and the wedges it contributes are distinct, so τ≤(1/3)Σ_v binom(deg_F(v),2). Also binom(j,2)≥j−1 for each integer j≥0, with equality precisely j=1,2. Thus

    L(F) ≥ (2/3)Σ_v binom(deg_F(v),2)
         ≥ (2/3)(2a−n).                       (1)

Equality in (1) holds iff all components are K2 or K3: every vertex must have degree one or two and every wedge must lie in a triangle.

For n odd a stronger bound at the very top is

    L(F) ≥ a−(n−1)/2.                        (2)

To prove it with its equality case, apply (1) separately to connected components with v vertices and e edges. A component of even size v≥4 has e≥v−1>v/2, so (1) is strictly greater than e−v/2. For odd v≥5, (1) exceeds or equals e−(v−1)/2 because the difference is (e−v/2)/3−1/2≥(v−5)/6≥0. Equality would require v=5,e=4 and equality in (1), impossible for a connected component of order five. For v=1,2,3 the component is K1,K2,P3 or K3, and direct calculation gives L=e−floor(v/2). Sum over components; Σ floor(v/2)≤(n−1)/2, with equality for odd n iff exactly one odd-order component is present. Hence (2) is exact precisely for a union of K2 components and one component from {K1,P3,K3}.

For any fractional coloring of edge weight one and total palette W, the weighted sum of L(F) is at most εM, whereas Σ a=N. Thus (1) gives W≥L_n(ε) in even order, and (2) gives the same bound in odd order. To attain it, start from maximum matchings, which have zero triangle loss and meet the respective inequalities with equality. For even n, a support consisting of T_max disjoint triangles and (n−3T_max)/2 disjoint edges has a=(n+3T_max)/2 edges and L=2T_max. For odd n, a triangle and (n−3)/2 disjoint edges has a=(n+3)/2 and L=2. Uniformly permuting each support and normalizing the edge weights gives uniform loss ε_F=N L/(Ma), exactly the stated ε_max. A convex interpolation of normalized edge-weight solutions gives every ε between zero and ε_max and preserves equality in the bound. This proves Theorem A.

Moreover, at fractional equality every positive-weight support attains the applicable per-support bound, and every triple has loss exactly ε, because the summed inequalities are tight. These equality conditions will be used at integer scale.

## 3. Mixed-size fair partition lemma

The following special case of the classical fair-detachment construction is useful in both parities.

**Lemma 1.** Suppose a finite collection of rows of positive block sizes is specified, each row summing to n. Let M_h be the total number of entries of size h. There exist partitions of [n], one with exactly the specified block sizes for each row, such that every h-subset occurs as a block either floor(M_h/binom(n,h)) or ceil(M_h/binom(n,h)) times.

Proof. Regard every entry of size h as a block with h initially empty slots. Insert vertices one at a time; each row receives each vertex in exactly one of its blocks. When r vertices remain uninserted, each row has r slots remaining. A pattern is the pair (h,U), where U is the subset already inserted in a block of original size h; it has k=h−|U| remaining slots. Among the c blocks of a pattern, choose approximately ck/r to receive the next vertex, specifically either its floor or its ceiling, with exactly one chosen block in each row. This is feasible by an integral bipartite flow: left vertices are rows with supply one, right vertices are patterns with respective lower/upper demands floor(ck/r),ceil(ck/r), each row-pattern incidence has unit capacity if a block of that pattern occurs in the row. The fractional assignment k/r for each block (aggregated over a row-pattern) is feasible; the aggregate never exceeds one because a row has r remaining slots. All flow bounds are integral, so an integral feasible flow exists. Choose any one corresponding block for each unit of flow. Patterns with k=0 receive none.

For every h, let L_h=floor(M_h/binom(n,h)), U_h=ceil(M_h/binom(n,h)). Maintain that a pattern with k slots and r remaining vertices has count between L_h binom(r,k) and U_h binom(r,k). Initially this holds by definition. When the next vertex is inserted, chosen and unchosen counts round ck/r and c(r−k)/r respectively. The induction bounds for these reals are integers L_h and U_h times binom(r−1,k−1) and binom(r−1,k), respectively, by the binomial identities, so rounding stays within them. (At k=0 or k=r one of the two branches is absent.) At the end r=0, every final h-subset occurs between L_h and U_h times. Each row partitions the vertices since every vertex was inserted exactly once there. □

This proof works for arbitrary M_h, including noninteger target multiplicities; it requires only the standard integral network-flow theorem. The construction in Bahmanian's Theorem 4.1 yields the same result via amalgamating the vertices.

## 4. Arbitrary balanced missing-edge demands on triples

**Lemma 2.** Let n≥3 and prescribe integers m_e on the edges of K_n, each floor((n−2)/3) or ceil((n−2)/3), with Σ m_e=M. It is possible to choose one edge of every triple so that each edge e is chosen exactly m_e times.

Proof. This is a bipartite matching/flow problem from triples to their three edges. The necessary and sufficient capacity Hall inequalities are that for every subset X of edges, Σ_{e∈X}m_e≤I(X), where I(X) counts triples meeting X. (Equivalently clone each edge e into m_e slots and apply Hall to those slots.)

Let a=|X|, N=binom(n,2), and μ=(n−2)/3. For each triple T write i_T=|E(T)∩X|. Then

    I(X)−μa = Σ_{T:i_T>0}(1−i_T/3)
              ≥ (1/6)Σ_T i_T(3−i_T).         (3)

The last sum counts the cross adjacencies between X and its complement in the line graph of K_n. Its lower bound is n a(N−a)/N. Here is a short proof: let B be the unsigned vertex-edge incidence matrix of K_n. The line-graph Laplacian is 2(n−1)I−B^T B, and BB^T=(n−2)I+J (J the all-ones matrix). On vectors perpendicular to the constant edge vector, the norm squared of B is at most n−2 (since their image is perpendicular to the constant vertex vector). Apply the resulting Laplacian lower bound n to the centered indicator of X, of squared norm a(N−a)/N. This gives the claimed cross-adjacency lower bound.

Write ρ=μ−floor(μ). The total demand in X exceeds μa by at most min((1−ρ)a, ρ(N−a)), using the upper bound in X and the lower bound on its complement. For ρ=0 this excess is zero. For 0<ρ<1 and n≥6,

    n a(N−a)/(6N) ≥ min((1−ρ)a, ρ(N−a)),

as is seen by dividing by a when a/N≤ρ and by N−a when a/N≥ρ (trivial at the endpoints). Thus (3) implies all Hall inequalities. For n=3 there is one triple and the assertion is immediate. For n=4,5 the only needed odd case n=5 has μ=1 and the uniform fractional assignment suffices; the n=4 assertion also holds because μ=2/3 and any four of the six edges can be matched to the four triples: any set of at most three edge slots has at least as many incident triples (each edge hits two, and three distinct edges cannot all hit the same two triples), and any four edges hit all four triples (avoiding a triple leaves only three edges). This completes the proof. □

## 5. Exact integer equality

If d=sε is not an integer, the rounded requirement actually permits at most floor(d) repetitions per triple. The strict positive slope of the lower bound in Section 2 then rules out g_s=sL_n(ε). Assume d integer.

Even n. Equality requires every support to be a union of K2 and K3 components with all vertices covered. A triple then loses either zero or two colors from a given support, so d must be even. Conversely let a=d/2. Use exactly a copies of each triple as triangle blocks and h=s−a(n−2) copies of each pair as edge blocks. Put T=aM and W=sL_n(ε)=(2sN−3T)/n. This is integral because n is even and d is even. The interval condition implies T≤W T_max, equivalently ε≤ε_max by rearrangement, and h≥0 (since ε_max≤2/(n−2)). Also M is even for even n, because n(n−2) is divisible by 8 and M=n(n−1)(n−2)/6. Thus T is even. Distribute T triples among W rows with an even number t_i≤T_max in each row; fill row i with (n−3t_i)/2 pair blocks. Total pair count is (nW−3T)/2=hN. Lemma 1 partitions the rows with exact multiplicities a and h (the averages are integers). Give each row one color, shared by every graph edge internal to its blocks. Every edge receives exactly s colors, every triple loses d, and W colors suffice. This proves the even case.

Odd n. Equality requires every support to have one odd component (either an isolated vertex, a path P3 or a triangle K3), with all remaining components K2. Hence every triple must get its d losses from at least ceil(d/2) odd components on precisely that triple. Since each color has at most one such component, W≥T=ceil(d/2)M is necessary, in addition to integrality of W.

Conversely, assuming these conditions, form T rows with one block of size three and (n−3)/2 blocks of size two each, and W−T rows with one singleton and (n−1)/2 pair blocks each. Apply Lemma 1. Each triple occurs exactly ceil(d/2) times; the total pair block count is P=((n−1)/2)W−T.

If d is even, write d=2a; then T=aM and P/N=s−a(n−2) is integral. Use every triple block as K3 and every pair as K2. This gives s colors per edge and d losses per triple.

If d is odd, write d=2a+1; then T=(a+1)M and

    P/N = s−(a+2/3)(n−2).

Let h_e be the pair-block multiplicities supplied by Lemma 1, each floor(P/N) or ceil(P/N). If all triple blocks were K3, edge e would have h_e+(a+1)(n−2) color occurrences. We need to delete

    m_e=h_e+(a+1)(n−2)−s

of these. These are precisely balanced integers floor((n−2)/3) or ceil((n−2)/3), summing to M. By Lemma 2 choose a missing edge of every triple with those multiplicities. On one occurrence of each triple block use P3 obtained by deleting its chosen edge; on the other a occurrences use K3. Every edge now has exactly s colors, and every triple loses 1+2a=d. Every row still has an admissible support; each component is on disjoint vertices. This realizes W colors, establishing the odd case of Theorem B. The explicit constraint for odd d follows by substituting W=n s−n(n−2)d/3 into W≥(d+1)M/2; even d reduces exactly to ε≤ε_max.

## 6. Least eventual affine period

For ε=A/B>0 reduced, d=sε is integral iff B divides s. On that progression the even-order condition is d even, giving exactly the period modulus in Theorem C. In odd order, integrality of W is equivalent to 3 dividing n(n−2)d. At the endpoint ε=ε_max, W=dM/2, so d must also be even. In the strict interior, the positive linear gap W−dM/2 grows with s, and eventually exceeds M/2, so the extra odd-d inequality is automatic for all sufficiently large s. Thus in every case equality holds exactly on the multiples of the claimed modulus m, apart from possibly finitely many early misses in the odd interior.

To see this modulus is a period of the integer function, not merely of its zero-gap positions, set Δ(s)=g_s−sΦ≥0. The sequence g_s is subadditive, since combining disjoint color palettes gives the sum of the two required ceiling-rounded union sizes, at least the combined ceiling requirement. In each residue class modulo m, Δ takes values in a fixed discrete rational lattice, bounded below; choose an index attaining its minimum. For all sufficiently large indices in that residue, their difference from the chosen index is a sufficiently large multiple of m, with zero gap. Subadditivity forces the new gap to equal the minimum. Thus Δ is eventually constant on each residue, proving the asserted recurrence. Conversely any eventual affine period must send every sufficiently large zero-gap position to another zero-gap position, hence is a multiple of m. At ε=0, the ordinary proper-coloring endpoint gives g_s=sχ'(K_n), so period one. □

## 7. Reproduction and scope

[Constructive checker](../sims/triangle_top_period_agent44.py), Python 3 + NetworkX: implements the fair partition lemma by integral flow, the missing-edge selection by max flow, and builds the exact supports. PASS 35 actual constructions for n=3,…,12 (including odd d and n≡0,1,2 mod 3), and 144 exact rational comparisons with the independent balanced-complement LP for n=3,…,50 at zero, midpoint and endpoint. These tests are diagnostics, not proof premises.

The results complete the near-rainbow fractional attainment and least-period question for triangles. The full fractional function is already evaluated by the general manuscript. Equality at intermediate λ beyond this segment and full finite-label values where equality fails remain open. No verified distinct-original count increment is claimed.
