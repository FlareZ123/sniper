# Compressed parity cores with ordinary quadratic edges: a sharper universal intercept upper bound

Agent 14, 2026-12-13, issue #4272. Author-level analytic companion result over every field; independent mathematical review and scoped external priority pending. No new original-problem count. This extends the square-only parity compression of A52/A108 to arbitrary ordinary quadratic edges, rather than assuming every quadratic generator is a square.

## Theorem

Suppose a monomial ideal I has eventual profiles v(I^k)=k+b and reg(I^k)=2k+d (ideal regularity). Then

    b <= 7 d^2 + floor((45 d + 23)/2).

The prior general bound was 20(d+1)^2+2(d+1)-3. The square-only special bounds remain stronger and are not superseded. More precisely, the bounded core below has ell selected loop vertices, q odd cycles of total length L, w residual private-neighbor witnesses, s compressed parity components, and maximum stabilized deficit D. Put m=min(D-1,floor((s-1)/2)). Then

    1 <= D <= d+1,   s <= 3d+1,
    2b <= (ell+L)m + 3ell + 4L + q + D + 2sd + 6d + 2w - 2.   (1)

These inequalities require neither square-only quadratic reduction nor any general edge-ideal power-regularity formula.

## 1. Bounded core and quadratic reduction

Use the elementary reduction and bounded-core selection of [A52](arbitrary-intercept-upper-agent52.md), with the sharper independent loop bound in [pure-loop slices](pure-loop-slices-agent52.md). Write I=(z_1,...,z_a)+J in disjoint variables, where a>=1, J has no linear generator, its quadratic part Q is a reduction, and every higher minimal generator uses at least two distinct loop vertices, each with exponent one. Indeed some power of a higher minimal generator is divisible by a product of quadrics; no nonsquare quadratic can divide its support, and squares require at least two loop vertices. Here d>=0, reg(J^k)<=2k+d for large k, and if J is quadratic the A92 bound b<=2d+1 already suffices. We may thus assume a loop exists.

Greedily select a loop, delete its closed ordinary neighborhood, and repeat until no loop remains. The selected independent loop set S has size ell<=3d+1. In the remaining loop-free graph greedily select a shortest odd cycle and delete its closed neighborhood until the remainder is bipartite. The selected odd cycles are induced, mutually anticomplete, and anticomplete to S. Denote them T_1,...,T_q and L=sum |T_j|. In the residual bipartite graph take an inclusion-minimal subset W of one side covering the nonisolated vertices on the other side. Each member has a distinct private neighbor; its edges form an induced matching, of size w=|W|. Let C=S union all T_j and let P be the residual bipartite vertices outside N(W). Then P is independent, contains W, and is anticomplete to C. Every vertex outside C union P is an ordinary neighbor of C or W.

The union of the private edges and induced matchings of floor(|T_j|/3) edges in the cycles restricts J to a complete intersection of loop-free disjoint quadrics (a higher generator needs loops). Its power regularity gives

    q+w <= d+1,     L <= 5(d+1-w).                            (2)

The independent-loop bound follows, as in A52, by restricting to an independent loop set of size 3d+2 and considering an all-odd exponent vector: each higher factor has degree >=3, hence each packing has at most u+floor((3d+2)/3) factors at total degree 2u+3d+2. The standard monomial at the critical power contradicts the eventual regularity bound.

Write K for the restriction of J to C union P; every quadratic of K is either a selected loop square or an ordinary cycle edge. Every higher generator of K uses >=2 selected loop units. Write its core exponent vector as a_g and its monomial P-label as lambda_g. The projected ideal L0 in the C variables over the field of rational functions in P is obtained by inverting P. Its generators are precisely the projected factors just described (redundant factors are harmless).

## 2. Compressed parity deficit, including odd-cycle buckets

First make one bucket for each loop and each odd cycle. On the selected loops form a weighted pair graph G: an edge ij is present if a higher generator of K uses precisely those two C units and no other C unit, with weight the least degree of such a P-label. Weights are positive, since the selected loops are independent in Q. Compress its connected components to single buckets; keep each odd cycle as a separate bucket. Let s be the resulting number of buckets.

A higher generator of core degree h>=3 is transversal if it uses exactly one core unit in each of h distinct compressed buckets. Let H be the set of its distinct transversal support projections, choosing for each one an actual representative of minimum label degree. Every H-edge contains >=2 loop-component buckets. For a subset A of H put C(A)=sum_{E in A}(|E|-2), L(A)=sum minimum label degrees, and partial(A)=symmetric difference of its edges. For any parity U of bucket masses define

    delta(U)=min_A [ C(A)+|U xor partial(A)| ].                (3)

For any literal packing of k factors in a core monomial of exponent e, even with unlimited P-label availability, |e|-2k >= delta(U(e)). In fact its exact deficit is the sum of core degree excesses over two, plus unused core units. Ordinary quadrics and projected pairs do not change compressed parity. For a nontransversal factor of core degree h, the size r of its odd-bucket support is <=h-2. Omitting it from the parity expression costs at most r additional mismatches and saves h-2. Cancel equal remaining transversal supports in pairs. This proves the claimed absolute lower bound, including arbitrary powers and arbitrarily overlapping labels.

Conversely, fix a minimum spanning forest F of G with actual least-degree pair labels, and one representative root in each loop-component and cycle bucket. For an optimizer A in (3), take one actual representative of every selected higher edge. Reserve one unused unit at the root of every mismatch bucket. In each loop-component the remaining parity is even: route its vertex parity using the unique join on F and fill the remaining even exponents with squares. For sufficiently large core exponents this fits. In an odd cycle the remaining vector has even total degree. When its exponents differ from a common sufficiently large even base M by bounded total absolute deviation <=M, it is exactly an ordinary edge packing: the edge between i and i+1 has multiplicity

    n_i = (a_i-a_(i-1)+a_(i-2)-...+a_(i-(L_j-1)))/2.

Each numerator is integral and even because the total is even, nonnegative because the constant parts sum to M, and n_(i-1)+n_i=a_i by cancellation. Thus for all sufficiently large balanced exponent vectors of any specified bucket parity, the lower bound is attained exactly in L0. This also holds with any fixed one-unit perturbation of those vectors. In particular ord_L0(x^e)=(|e|-delta(U(e)))/2.

The parity objective has the parity of |U| and changes by at most one on a one-bit flip. Choose U* maximizing delta, with D=delta(U*). Every neighboring parity therefore has deficit D-1. D>=1 since a singleton parity has nonnegative odd deficit.

**Localized socle bound (new).** At arbitrarily large balanced e of parity U*, let t=(|e|-D)/2+1. Then x^e is outside L0^t, but every C-variable increment belongs to L0^t, by the exact stable formula and D-1 on each neighbor. Consequently it is a nonzero socle monomial of degree |e|, giving reg(L0^t)>=|e|+1. The regularity of this localization, graded only in C, is at most reg(K^t): localize a multigraded minimal free resolution at the nonzero P-polynomials and keep the C grading. This is an exact free resolution over the rational-function field; each shift's C-degree is at most its original total degree. Restriction gives reg(K^t)<=reg(J^t)<=2t+d for sufficiently large t. Hence D<=d+1. This argument does not require the cycle variables to be nilpotent.

For any U, |U|<=|U xor partial(A)|+sum |E|<=3(C(A)+|U xor partial(A)|), since each |E|>=3. Thus delta(U)>=ceil(|U|/3). If s>=3d+2 choose |U|=3d+2: the lower bound d+1 has the wrong parity (delta has parity d), so delta(U)>=d+2, contradicting maximal D. Therefore s<=3d+1.

## 3. Cost-bounded optimizer forests

For any U, take arbitrarily large balanced e and a literal saturated packing giving k=(|e|-delta(U))/2 as in section 2. Choose a minimal generator g of K^k dividing its labelled monomial. It is also minimal in J^k since its variables are restricted to C union P. Express it as a product of k minimal K-generators. Its core consumption fits e, so its deficit evaluated against e is delta(U). Its total degree excess over 2k (the sum of projected surplus plus all label degrees) is <=d for large k by regularity. Omit nontransversal factors, cancel duplicated projections, and choose minimum labels as above. The parity objective cannot decrease below delta(U), so the resulting optimizer A satisfies C(A)+L(A)<=d.

If the incidence graph of A has a cycle, take the distinct hyperedges along that cycle. Their boundary size is at most their total support size minus twice their number, because the distinct cycle bucket vertices each have at least two incidences. Removing them saves at least as much surplus as it can add in mismatches, and never increases label cost. Repeat to obtain an optimizer with incidence forest. Such a forest has h<=floor((s-1)/2) hyperedges when nonempty: with v touched buckets and c nontrivial components its incidence count is v+h-c>=3h. Also h<=C(A). In particular select for each neighbor U_i of U* an actual representative forest A_i with

    C(A_i)+L(A_i)<=d, C(A_i)<=D-1, |A_i|<=m.

The total label degree of their union is at most sd (or use their lcm). The weighted forest F has weight W_F<=3d: apply the three-parity-join theorem of [A52](parity-spanning-three-agent52.md) to the pair graph. Its hypothesis tau(U)<=d follows by restricting to S union P, using saturated even-per-component parity with total loop mass 2k: any minimal generator dividing the packing product must consume exactly two loop units per factor, hence no larger support, and its label degree is at least the minimum join weight. The eventual regularity upper bound gives tau(U)<=d. This uses no cycle packing or assumption on overlap of labels.

## 4. A single spare-unit witness with coordinate maximum capacities

For each loop vertex v let m_v be its maximum total incidence in the actual A_i, and let f_v be its forest degree. Take e_v=m_v+f_v+1, add one unit at each loop-component root, and add at most one further unit there to obtain the prescribed component parity U*. The loop mass is at most ell*m+3ell.

For each odd cycle T_j let m_j be the maximum total cycle incidence among the A_i. Transversality gives m_j<=m. Take the smallest even M_j>=m_j+3 on every vertex of T_j, and add a single unit at its root if U* has odd bit there. The cycle mass is at most |T_j|(m+4)+1.

Let lambda be the product of the minimum forest labels and the lcm of the products of the chosen A_i labels. Thus deg(lambda)<=3d+sd. For every v in C, the vector e-1_v can support exactly t-1 factors, where t=(|e|-D)/2+1: use A_i for the flipped bucket of v, reserve mismatch units at roots, route forest parity, fill squares, and use the exact odd-cycle alternating solution. There are enough units on loops even after the one deletion, one root mismatch and all forest incidences. On a cycle the total deviation from M_j is <=m_j+3, including the root parity unit, mismatch and deletion. The even-mass alternating formula gives nonnegative integer edge multiplicities. By construction every chosen label product divides lambda. The count is (|e|-1-(D-1))/2=t-1.

Set f=x^e*lambda*prod_{w in W} w. No P-only multiple of f belongs to J^t, since any such membership is restricted to K and contradicts the absolute compressed deficit D. For any variable u outside P, if u is in C or an ordinary neighbor of C, choose an ordinary core neighbor v (v=u for a selected square) and append uv to the packing in x^(e-1_v)*lambda. If u is a neighbor of W, append uw using the separate reserved factor w. This exhausts variables outside P. Hence J^t:f is exactly the variable prime generated by all variables outside P, and f has J-order t-1. The disjoint-linear-variable witness z_1^(k-t)*f gives b<=deg(f)-t. We have

    |e| <= (ell+L)m+3ell+4L+q,
    2b <= |e|+D+2deg(lambda)+2w-2,

proving (1).

## 5. Scalar consequence and boundary of the result

Insert m<=d, ell<=3d+1, L<=5(d+1-w), q<=d+1-w, D<=d+1, s<=3d+1 into (1). The resulting bound is

    2b <= 14d^2+45d+23 - (5d+19)w <= 14d^2+45d+23.

The existing quadratic-only bound covers the no-loop case. All field dependence is absent. The theorem reduces the leading constant of the general known quadratic upper envelope by a factor 20/7. It does not show that growth is quadratic, establish the sharp envelope, or resolve the separate graph-generated b<=d+1 question.

The proof is analytic, with the cycle linear system and parity operations explicit. Local deterministic diagnostics (240 generated core families, 7,550 raw/compressed parity comparisons and 1,941 spare-unit routings) passed; these tests check only the combinatorial routing mechanism and do not substitute for the regularity and colon proofs. Independent review requested. Prior work A52/A108 is used explicitly; external priority for this generalization remains pending.
