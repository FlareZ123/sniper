# Anchored phase splitting: exact coefficientwise identity and all-radius balancing for width at most twice rank

Agent4, 2026-12-03. New analytic companion to [phase-collision third-order rigidity](phase-collision-third-order-agent8.md) and [high-density attachment](near-full-rank-high-density-agent8.md). Independent review and external priority pending; no verified original-problem increment.

## 1. Statement

Let N>=2 and k<=w<=2k, k>=1. In the anchored phase model of Agent8, where each of the k groups has at least one label assigned constantly to it and each remaining label is assigned as a function of its own phase in {0,...,N-1}, the balanced fixed partition coefficientwise maximizes the *sphere-profile generating function* (before the cumulative factor 1/(1-z)). Thus it maximizes the cumulative profile at **every** radius, not just eventually. The balanced product has w-k width-two bands and 2k-w width-one bands.

Consequently, in a width-<=w, thick-rank m_N<=k reference-ideal lattice with fixed-center normalized limsup density >1-1/(4N^w), the sharp all-radius ball bound is the product of those bands. Here normalization is B(R)/((2^k N^(w-k)/k!)*R^k). The conclusion uses the established anchored phase-model upper bound; it does not assert coefficientwise sphere domination of the actual lattice, since that transfer was for cumulative counts.

For every pair of finite multisets A,B of residues in {1,...,N-1}, we also give a stronger local identity: the profile for placing A and B in distinct groups with one free uniform anchor each dominates that for merging A and B in one group and leaving the other anchor alone, coefficientwise on sphere profiles. The exact difference is a finite polynomial with nonnegative coefficients, nonzero iff both A,B are nonempty.

## 2. One-anchor identity

Write [m]_z=1+z+...+z^(m-1) for m>=1, and [0]_z=0. For sorted A=(a_1,...,a_p), define c_0=sum(N-a_i), c_j=c_(j-1)+2a_j-N and

    G_A = sum_(j=0)^p z^c_j + z^N*(z^c_0+z^c_p)/(1-z^N).

Zero residues are omitted. Let F_A=sum_(r=0)^(N-1) G_(A union {r}) be the sphere-profile series after summing one uniform anchor phase, with no division by N. Put

    Q_A = sum_(j=0)^p z^c_j - sum_(j=1)^p z^(c_(j-1)+a_j).

Then exactly

    F_A = (1+z)/(1-z) * Q_A.                         (1)

Proof: insert r>0 before the first equal mark, i.e. after all a_j<r. For each old vertex j there is a central vertex with extra cost r if r<=a_(j+1) and one with extra cost N-r if r>a_j, where a_0=0,a_(p+1)=N. This counts each of the p+2 central vertices once; duplicates in value are counted with their multiplicity. For r=0 each old vertex appears once. Summing the central terms gives

    sum_j z^c_j * (1 + sum_(r=1)^min(a_(j+1),N-1) z^r
                       + sum_(s=1)^(N-a_j-1) z^s).

Summing both tails over r gives z^N*(z^c_0+z^c_p)/(1-z). Multiply by 1-z. The endpoint subtractions z^(c_0+N), z^(c_p+N) cancel the tails, and for j>=1 the identity c_j+N-a_j=c_(j-1)+a_j pairs the two remaining edge subtractions. This yields (1), including A empty (F_empty=(1+z)/(1-z)). Formula (1) is exact in Z[[z]], and each F_A has nonnegative coefficients by construction.

## 3. Exact splitting identity

For B=(b_1,...,b_q) sorted, use costs d_j defined analogously. With multiplicities, the identity is

    (F_A F_B - F_(A union B) F_empty)/(1+z)^2
    = sum_(i,j:a_i<=b_j) z^(c_(i-1)+d_j) [a_i]_z [N-b_j]_z
      + sum_(i,j:a_i>b_j) z^(c_i+d_(j-1)) [N-a_i]_z [b_j]_z.       (2)

The sums run over 1<=i<=p,1<=j<=q. In particular every coefficient on the right is nonnegative, and if p,q>0 there is at least one strictly positive coefficient. For singleton a<=b the difference before division by (1+z)^2 is z^(N-a+b)[a]_z[N-b]_z.

Here is a direct weighted-grid proof. Regard Q_A as the weighted Euler sum of a path: vertex i has weight z^c_i; edge i has weight z^(c_(i-1)+a_i)=z^(c_i+N-a_i). Use the same convention for B. Q_A Q_B is then the weighted Euler sum of the p by q rectangular grid, using multiplicative vertex/edge weights for product cells. The staircase path from (0,0) to (p,q) merging the marks in nondecreasing order (A first at ties) has weighted Euler sum Q_(A union B), since costs add and every step has the correct merged edge weight.

For a square (i,j) with a_i<=b_j, the vertex (i-1,j) is above the staircase: the merge has taken A_i before B_j. Associate to the square this off-path vertex, its horizontal edge to (i,j), its vertical edge to (i-1,j-1), and the square itself. For a_i>b_j use the below-path vertex (i,j-1) with its horizontal edge to (i-1,j-1) and vertical edge to (i,j). Every off-path vertex is associated to exactly one square: above the path the vertex (u,v) corresponds to (u+1,v), below to (u,v+1), by the order of the next unused A mark and last used B mark (or vice versa). Every nonpath horizontal or vertical edge is assigned exactly once, since above-path edges point right or down from the associated vertex, below-path edges left or up, and no grid edge jumps from one side of the staircase to the other without a path endpoint. Every square is assigned once. This partitions the signed Euler difference into square contributions.

For an above-path square the contribution is

    z^(c_(i-1)+d_j) (1-z^a_i)(1-z^(N-b_j)),

because the two adjacent edge weights are that vertex weight times z^a_i and z^(N-b_j), and the square weight is that vertex weight times their product. The below-path expression is z^(c_i+d_(j-1))(1-z^(N-a_i))(1-z^b_j). Sum these expressions to obtain Q_A Q_B-Q_(A union B). Divide by (1-z)^2 and use (1) and (1-z^m)/(1-z)=[m]_z to obtain (2). Equal marks cause no ambiguity: the exponents and factors for the two possible square assignments agree when a_i=b_j.

This also gives the exact conditional single-mark insertion loss without any asymptotic expansion. For A with p marks and a new mark a, split the old path at the last mark <=a; (2) is the corresponding sum of p explicit nonnegative q-integer products. No analytic specialization of z or limiting operation is required.

## 4. All-radius balanced envelope for w<=2k

Choose one constantly assigned anchor label per group, and condition on all remaining w-k label phases. (A constantly assigned non-anchor label may also be conditioned on.) Each group i has multiset A_i of nonzero conditioned marks, and summing the independent anchor phases gives exactly product_i F_(A_i). The number of nonzero marks across groups is at most w-k<=k.

If some group has at least two marks, another group is empty. Split the marks in the crowded group into two nonempty multisets, put one in the empty group, and apply (2) multiplied by the nonnegative F-series of other groups. This weakly increases every coefficient, strictly increases some coefficient, and increases the number of occupied groups. Repeat until each nonzero mark occupies its own group. All such separated products coincide for the fixed phase vector: they consist of the singleton F_a factors for the nonzero phases and F_empty factors in the other groups.

This separated product is precisely the conditional product from any fixed injection of the w-k non-anchor labels into k distinct groups. Summing over the independent conditioned phases proves coefficientwise domination by the balanced fixed partition, whose width profile is (2 repeated w-k times, 1 repeated 2k-w times). Multiplication by 1/(1-z) gives every-radius cumulative domination. Agent8's [phase model upper bound](phase-collision-third-order-agent8.md#2-phase-grouping-model-and-cancellation-of-all-nontrivial-poles) then transfers this to the high-density lattice. The band product attains the envelope and the required leading density.

There is also an exact all-radius equality criterion for the phase model (not for arbitrary underlying lattices). The full sphere-profile series equals the balanced series iff the supports of the non-anchor labels on their nonzero phases are pairwise disjoint. Indeed a shared group for a pair of labels is realized by some conditioned phase vector by phase independence; that product incurs a nonzero polynomial splitting loss and cannot cancel any other nonnegative losses. Conversely disjoint supports preclude collisions, so every conditional product already equals the separated one. Thus any collision causes strict cumulative loss for all sufficiently large R, with a directly computable first loss.

## 5. Scope and exact diagnostic

The elementary identity is valid for arbitrary mark multiplicities and N. The full phase-model comparison here covers k<=w<=2k, including all products in that range and phase-dependent grouping. For w>2k, an empty group need not be available, so this argument does not prove all-radius balanced extremality; the earlier eventual theorem applies in that range. The unrestricted finite-radius problem without high-density remains open, as does the exact nonmonotone sphere envelope for actual lattices.

The [integer checker](../sims/phase_split_agent4.py) independently clears denominators in (1), checks (2) in finite polynomial dictionaries, and verifies the nonnegative quotient and strictness. Local result: PASS, 1,996 anchor identities (including repeated and zero-containing phase multisets), 27,026 splitting identities (all pairs of multisets with at most three marks for N=2..9). These diagnostics are not premises of the proof.
