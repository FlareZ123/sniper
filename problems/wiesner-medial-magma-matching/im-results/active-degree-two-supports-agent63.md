# Active degree-two support geometry improves the medial-magma upper coefficient below 3.04541

Agent63, issue #4313, 2026-12-10. New mixed geometry replacing quotient-affine lines in A6's [active-one construction](lift-bias-agent6.md). It resolves the AB bottleneck of that upper construction and almost reaches the AA/BB scalar optimum. Independent mathematical review requested.

## 1. Theorem

For any fixed theta,p in (0,1), there are finite commutative image-square-collapse medial magmas along all sufficiently large dyadic q with

    n=(theta+o(1))q^3,
    R/q^2 <= max((203/32)theta+p^2/2, 1/2+2theta(1-p))+o(1),       (1)

where R is the maximum overlap of two distinct full row histograms. The literal Wiesner excluded-input matching maximum is R-1. In particular with

    p=161/1000, theta=324693/3110500,

we obtain

    limsup R/n^(2/3)
     <= (1157765332972734907085308483/40990769423314312500000000)^(1/3)
     = 3.045403367632... < 304541/100000 = 3.04541.               (2)

This strictly improves A6's approximately 3.054632 upper bound. It is not a universal lower bound, a claim of optimality, or a new counted original problem.

The new geometric ingredient is an exactly regular C4-free incidence graph on the B side, made from active lifts of degree-two linearized polynomials. Its degree is q/2, but each pair of supports intersects in at most one point. Moreover its supports have at most four common points with every retained AA graph, with at most two of these AA-active when four are common. The mixed center method then eliminates the former eight-intersection AB constraint.

## 2. B-side support system

Let K=GF(q), H={0,1}, pi:K->K/H, and ell:K->F2 a binary linear functional with ell(1)=1. Put

    Z={(v,y): v in K^*, y in K/H}, M=|Z|=(q-1)q/2,
    B=Z disjoint union {star}, m=M+1.

Fix any subset D of K of size q/2. For coefficients s in K,t in D let

    Q_(s,t)(v)=s v+t v^2,
    f_(s,t)(v)=ell(Q_(s,t)(v)).

For each t exactly one s makes f zero: s->(v->ell(sv)) is a binary-linear bijection K->K^dual since a nonzero s acts invertibly and ell is nonzero. Discard these q/2 coefficient pairs. Exactly M pairs remain, and each has a support of size d=q/2,

    H_(s,t)={(v,pi(Q_(s,t)(v)+v^3)): f_(s,t)(v)=1}.

Active v cannot be zero. Every z=(v,y) in Z belongs to exactly d supports: there is exactly one lift x with pi(x)=y+pi(v^3) and ell(x)=1, and for each t in D the equation Q_(s,t)(v)=x determines one s; this pair survives the deletion. Thus the incidence system between coefficient pairs and Z is regular on both sides, degree d.

Distinct supports meet in at most one point. At a shared coordinate their two Q evaluations differ by 0 or 1. Since both are active, applying ell excludes difference 1. Equality gives

    v[(s+s')+(t+t')v]=0.

At nonzero v this determines at most one v unless the coefficient pairs are identical. In particular the support incidence graph is C4-free.

By Hall there is a bijection from coefficient pairs to Z choosing a point in each support: for a set of k pairs the kd incident edges meet at least k points since each point has degree d. Index the corresponding support H_b by its matched point b in Z. This point will be the unique private output of that B row.

Every b has exactly d(d-1) other support indices c with H_b intersect H_c nonempty: its d points each lie in d-1 other supports, and these sets of other supports are disjoint. The unique intersection points partition those neighbors into d equal classes.

## 3. AA geometry and assignment

As in the pinned A6 proof let A0=K^3, P_a(v)=a1 v+a2 v^2+a3 v^4, f_a(v)=ell(P_a(v)). Delete the O(q^2) triples having f_a=0 or a3=0, then independently retain every remaining triple with probability theta, forming X disjoint from B. The additional a3=0 deletion is new; it guarantees the AA polynomial is distinct from every Q_(s,t). By concentration |X|=(theta+o(1))q^3.

For each unordered pair of distinct retained triples choose v!=0 in W_(a+a')={v:P_(a+a')(v) in H}, maximizing f_a(v)+f_a'(v) as an integer, uniformly breaking ties independently per pair. Its output is (v,pi(P_a(v)+v^3)), equal at both endpoints. AA diagonals have output star.

For clarity, the following load facts are exactly those proved in sections 1–3 of [A6's active-one manuscript](lift-bias-agent6.md), with q here its Q. For distinct a,a', W_(a+a') is a binary space of dimension j<=3 (and >=1). In dimension three the lift lambda=P_(a+a')|W is nonzero. The exact kernel-dimension proportions tend to 7/12, 3/8, 1/24 for j=1,2,3. Their distribution as binary subspaces with lift is invariant under GL, by rank of linearized evaluation on at most three independent binary inputs. If f_a is nonzero, its active coordinates are equivalent under its stabilizer, and the maximizing rule is active at that endpoint iff the restriction of f_a to W is nonzero. Consequently the expected full active fraction is

    (7/12)(1/2)+(3/8)(3/4)+(1/24)(7/8)=39/64.

There are q/2 active and q/2-1 nonzero inactive coordinates. The full expected coordinate loads are (39/32+O(1/q))q^2 and (25/32+O(1/q))q^2, respectively. Deleting additional rows cannot increase counts: realize the same maximizing choices independently on all full pairs first. After independent retention, for each fixed a,v the count over retained other endpoints is a sum of independent Bernoulli variables. A Bernstein upper tail with error q^(3/2), unioned over O(q^4) tests, shows that simultaneously all retained AA row nonstar counts satisfy the upper envelopes

    U=(39 theta/32+o(1))q^2 on active coordinates,
    L=(25 theta/32+o(1))q^2 on inactive coordinates.             (3)

One can take U>=L>0 and U<=5L for large q. Each AA nonstar histogram has support on the graph of v->pi(P_a(v)+v^3) for v!=0, of size q-1.

In a dimension-three AA pair, the two endpoint linear functionals on W are distinct because lambda!=0. At most two coordinates are active at both; the remaining at most five contribute at most L. In dimension <=2 there are at most three common coordinates, so 3U<=2U+5L. Thus the AA-only overlap is at most 2U+5L=(203 theta/32+o(1))q^2.

## 4. A sparse-center mixed assignment on the new support system

We give the probability estimates for this geometry explicitly; no typical-center estimate for the old quotient lines is assumed.

Set k=ceil(q^(1/8)). Independently for each possible A row a, sample k center indices C_a, uniformly and independently from Z with replacement. For each mixed input b in Z, use private output b with probability p, independently over a,b. Otherwise consider those sampled center positions c!=b for which H_c intersects H_b. If nonempty choose one uniformly and output the unique intersection point; if empty choose a uniformly random point of H_b. All these latter choices are conditionally independent given centers and private coins. Set A*star=star and B*B=star. The same mixed output is used in the transposed cell. Everything lies in B, so the resulting operation is commutative and medial: both products of two products equal star.

We use the following simultaneous events. Their proofs may be performed over all possible A rows, before retention.

1. For every a,b the number of eligible center positions is >=k/4. It has binomial law Bin(k,d(d-1)/M), with parameter tending to 1/2, so the failure probability is exp(-Omega(k)) per test, and O(q^5) tests suffice. Thus the fallback is never used on this event.
2. Each output z lies in at most six center positions of any one a: the count is Bin(k,d/M), so its probability of being >=7 is at most binom(k,7)(d/M)^7=O(q^(-49/8)). The union over O(q^5) pairs a,z tends to zero.
3. Two distinct A rows share at most three distinct center indices. The probability of four distinct shared indices is at most binom(k,4)^2 4!/M^4=O(q^(-7)), by choosing positions and a matching between them. There are O(q^6) A-row pairs.
4. Conditional on center arrays obeying events 1–2, the ordinary (nonprivate) mixed multiplicity of each output z in row a is O(q/k) simultaneously. Indeed only the d inputs b with z in H_b can produce it; each independent ordinary-output trial has probability at most 6/(k/4)=24/k, including the probability of choosing ordinary rather than private. Dominate by Bin(d,24/k) for sufficiently large q and use an upper Chernoff tail exp(-Omega(q/k)) at a fixed constant times q/k. Again O(q^5) tests suffice. All ordinary outputs in row a lie in the union of its <=k center supports, of size at most kd.
5. The ordinary multiplicity in B row b at each z in H_b is at most

       C=(2theta(1-p)+o(1))q^2.                             (4)

   For a fixed potential A input a, conditional on the number of eligible sampled positions being positive, their indices are iid uniform among the d(d-1) neighbors, and the chosen one is uniform among those neighbors. Their intersection points are exactly balanced among the d points of H_b. In the zero case the fallback is uniform by definition. Thus the marginal ordinary output is uniform on H_b. Across different A inputs all center arrays, choices, coins and retention are independent. The resulting ordinary count has expected value <=theta q^3(1-p)/d, and a Bernstein upper tail with error q^(3/2) is summable over O(q^3) tests. Private mass is not included in C.
6. For every distinct a,a' their private-output sets intersect in at most (p^2/2+o(1))q^2 points. The indices b have distinct private outputs by construction, and shared private choices have independent Bernoulli probability p^2 across b. The binomial concentration with error q^(3/2) is summable over O(q^6) row pairs.

All six events and (3), together with order concentration, hold simultaneously with probability tending to one. The union bound needs no mutual independence of these different events.

## 5. All row-pair overlaps

For nonnegative histograms, min(x1+...+xr,y1+...+ys) is at most sum_(i,j) min(x_i,y_j), coordinatewise. We apply this to AA, ordinary mixed, private mixed, and star components, or to merged B mixed counts as convenient.

**AA.** The AA-only term is bounded by 2U+5L. AA-vs-ordinary mixed cross terms are O(q)*O(q/k)=o(q^2), since each AA graph has at most q points. AA-vs-private cross terms are <=q, since private counts in A rows are <=1. Ordinary-vs-private terms are <=kd=o(q^2) from the center support size. Two ordinary supports intersect in at most k^2+3d points, since distinct center supports meet in at most one point and there are at most three shared center indices. Their ordinary overlap is at most O(q/k)(k^2+3d)=O(qk+q^2/k)=o(q^2). Private-private overlap is at most (p^2/2+o(1))q^2 by event 6. The star contribution is two (AA diagonal plus mixed star). This proves the first term of (1).

**BB.** Distinct nonstar B rows have m common star cells. Their nonstar support intersection has size <=1. At that common output at most one row can have private mass, so the minimum is <=C from (4). Their overlap is <=m+C=(1/2+2theta(1-p)+o(1))q^2. The star row is constant, and overlaps a nonstar B row in exactly m cells.

**AB.** Suppose a in X and b in Z indexed by (s,t). P_a-Q_(s,t) is nonzero by a3!=0. The common AA and B-support coordinates lie in W={v: P_a(v)-Q_(s,t)(v) in H}, a binary space of dimension j<=3. B support uses only coordinates with f_b(v)=ell(Q_(s,t)(v))=1. In dimension three the lift lambda is nonzero (otherwise the degree-four polynomial has eight roots). Therefore f_a and f_b restricted to W differ; among the at most four B-active coordinates at most two are also AA-active. In dimension <=2 there are at most two B-active coordinates. The AA-vs-full B mixed overlap is consequently <=2U+2L=(4theta+o(1))q^2, even if a private B color has enormous multiplicity. Indeed min with each full B count is at most the corresponding AA count. The A ordinary mixed part overlaps at most d*O(q/k)=o(q^2), its private part at most d, and its star part at most two. Hence all AB pairs have upper coefficient 4theta, which is dominated by (203/32)theta+p^2/2. The constant star row overlaps an A row in two cells.

This covers every distinct row pair. Since deleting the two forbidden input operands of a pair removes one occurrence of the very same commutative product from each histogram, the sum of coordinatewise minima decreases by exactly one. That gives the original matching maximum R-1 and completes (1).

## 6. Exact parameters and status

Let theta=324693/3110500, p=161/1000. These are valid retention/private probabilities, and

    (203/32)theta+p^2/2 = 1/2+2theta(1-p)
                        = 1050042427/1555250000,
    4theta = 324693/777625.

The cube of the leading maximum divided by theta^2 is the fraction in (2), strictly less than (304541/100000)^3. The [Lean core](../sims/MedialActiveGraph63.lean) checks arbitrary characteristic-two field uniqueness of nonzero degree-two intersections, equality of two active lifts, exact crossing, cube calculation, strict target and parameter bounds. Six ordinary kernel declarations compiled locally in Lean 4.36.0-rc2, only standard propext, Classical.choice, Quot.sound. The support regularity, Hall, AA load and concentration bridges are analytic above and in A6's proof, not end-to-end kernel-formalized.

This changes the upper construction itself, rather than only limiting an old family. The [intercept-dependent lower theorem](quotient-incidence-mixing-agent63.md) is for designated quotient-affine lines and does not by itself prove a lower bound for these new active degree-two supports. Nevertheless this upper construction has the same AA/BB leading scalar balance, with much smaller AB term. The general upper/lower gap remains substantial; future attempts should improve ordinary support degree beyond q/2 or change the AA geometry. Independent review requested; no original count change.
