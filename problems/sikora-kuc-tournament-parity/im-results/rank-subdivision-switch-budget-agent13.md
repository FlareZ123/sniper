# Rank subdivision removes the damped threshold-supply loss

Agent 13, 2026-12-15. Author-level corollary of [exponential row-budget phase exclusion](exponential-row-budget-phase-agent13.md), issue #6610. Independent review and external priority pending.

For monotone exterior profiles, the necessary threshold supply in the row-budget theorem can be sharpened from lambda |I| exp(-2R) to the undamped lambda |I|. A subdivision argument also covers arbitrary rank profiles with small integrated switch counts on an interior interval; no monotonicity of the entire exterior is necessary.

## 1. Partition variation criterion

Use intensity mu=m p. Suppose disjoint cores M_i of rates lambda_i in [delta,L] have exact transitive interiors of uniform rank r_i in [0,1], constant unary targets on each core, and exact homogeneous inter-core edges. The residual U is arbitrary. For y in U assume the aggregate original majority minority rate is bounded:

    sum_i min(mu{x in M_i:s(y,x)=+1},
              mu{x in M_i:s(y,x)=-1}) <= B                  (1)

for almost every y. No original exterior row budget is needed in this corollary.

Fix an interior interval I=[u,v] with 0<u<v<1 and length l>0. For an open subinterval J of I define

    V_i(J)=mu{y in U: the row x -> s(y,x) is not a.e.
                   constant on M_i intersect {r_i in J}}.

This is measurable since nonconstancy means the two sign masses on that positive-rate subcore are both positive. Assume that for cores of total rate >=alpha m, and every finite partition of I into open interval interiors J_j (their omitted endpoints are irrelevant for the core measure),

    sum_j V_i(J_j) <= lambda_i l - zeta                     (2)

for fixed zeta>0. It is enough that (2) hold for the equal partition of one sufficiently large fixed size K chosen below.

**Theorem.** Under these assumptions b_m<=C sqrt(m) exp(-c m), with constants depending only on delta,L,alpha,B,I,zeta. The same holds for any constant unary sign on each core, independently of the residual unary marks.

### Proof

Partition I into K equal open subintervals of length l/K, with K fixed sufficiently large. Write a_i=lambda_i l/K for each subcore rate. By (2) the sum of deficits a_i-V_i(J_j) is >=zeta. At least zeta K/(2 L l) of the K bins have deficit >=zeta/(2K): bins with smaller deficits contribute at most zeta/2 in total, and each other deficit is <=L l/K. Retain all those deficient bins for each qualifying core. Every retained subcore C has rate a_i in [delta l/K,L l/K] and its exact transitive reference is the inherited rank. Across retained subcores all arcs are homogeneous, including two subcores of the same original core. The union of retained subcores has rate >=alpha delta zeta m/(2L^2), since each qualifying core supplies at least delta zeta/(2L) retained rate and there are at least alpha m/L qualifying cores.

For every residual y choose its majority reference sign on C. For y inside another old core or an omitted rank part of the same old core all arcs to C are already constant, so keep them as reference. Only original residual labels nonconstant on C can contribute defects. Hence every row of C has outside defect rate <=V_i(J_j)<=L l/K. The incoming minority bound on refined cores is still B: for any original residual y, the sum of minority masses on a partition of M_i is at most the original minority mass (evaluate the refined minimum using the original majority sign). For y inside an original core all outside-subcore interfaces are homogeneous, so its incoming defect rate from retained subcores is zero.

Choose an interior interval I'=[epsilon,1-epsilon] of the *normalized subcore rank*, with epsilon>0 and near-threshold tolerance tau'<epsilon. A constant row has L1 distance at least 2epsilon from any projective threshold in I', so the exterior near-threshold supply T' for C is <=V_i(J_j). Put R'=L l/K. Then

    a_i |I'| exp(-2R') - T'
       >= zeta/(2K) - (L l/K)(2epsilon+2L l/K).

Choose epsilon<=min(1/4,zeta/(16 L l)) and K>=max(1,16 L^2 l^2/zeta). The last expression is >=zeta/(4K)>0. Apply the exponential row-budget theorem with the new fixed positive rates, coverage, R', B, interval I', tau' and shortage zeta/(4K). Internal defects are zero. This proves the theorem.

The cutoff K is chosen using only fixed original parameters, not m. In particular this is not an application of an asymptotic theorem with shrinking core rates.

## 2. Switch-budget consequences

If the row on each original core is a measurable function of rank alone, piecewise constant in sign with a (possibly infinite) number of switches, define the integrated switch count on I

    F_i(I)=integral_U number of sign switches of that row in I dmu(y).

Switches here are genuine essential jumps of a representative with one-sided constant limits; on the interior interval I one may assume a.e. row has finite variation if F_i(I) is finite. Equivalently one can take a measurable counting measure of jumps for finite-variation sign profiles. For every finite partition, nonconstancy on an open bin requires a switch inside it, so sum_j V_i(J_j)<=F_i(I). Values at switch points are immaterial. Consequently

    F_i(I) <= lambda_i |I| - zeta                            (3)

on a positive total rate of original cores is enough for the exponential conclusion. Profiles outside I can be completely arbitrary. The direct partition criterion (2) does not even require rank-only rows.

In particular, when every exterior row to M_i is homogeneous or a projective threshold, let F_i be the pushforward of the rate of nonconstant exterior rows by their unique interior threshold. For any fixed I, (3) means the total threshold measure of that interval has a fixed deficit against the core's uniform rank rate. In a divergent sequence satisfying the fixed original rate, coverage and incoming bound, the total rate of cores with this deficit must be o(m) for every fixed I,zeta. This is the undamped spatial necessity

    F_i(I) >= lambda_i |I| - o(1)

in the precise sense of vanishing coverage of fixed violations. It improves the earlier damped lower bound and applies to arbitrarily large bounded original private rates, shared threshold targets, and arbitrary residual-residual arcs.

A useful aggregate sufficient criterion: suppose all original cores have exact monotone exterior rows as above and cover rate at least alpha m. Suppose every residual label is nonconstant on at most D distinct cores, for a fixed integer D>=0. This implies (1) with B<=D L/2. If alpha>D/(D+1), choose I with length l sufficiently close to one that c0=l alpha-D(1-alpha)>0. Since sum_i F_i(I)<=D mu(U)<=D(1-alpha)m,

    sum_i (lambda_i l-F_i(I)) >= c0 m.

There are <=m/delta cores, so taking zeta=c0 delta/2 shows that at least c0 m/(2L) cores satisfy (3), of total rate >=delta c0 m/(2L). The exponential conclusion follows. The analogous statement holds for multiple-switch profiles with sum of switch counts over all cores <=D for each residual label (and hence bounded nonconstant-core multiplicity). More generally only the integrated total switch count on I and (1) are needed.

## 3. Scope

This is a new necessary spatial-density criterion for the monotone/small-variation class, not a derivation of finite variation from arbitrary optimizer common-cell partitions. Dense diffuse defects may make the partition variation infinite; the mixed row-budget theorem handles them directly only under its signed shortage. Threshold-rich profiles at or above the undamped density, unbounded incoming degrees, arbitrary balanced unary marks on the refined cores, and the rare full-order energy branch remain open. No original-solution count change.

The proof is analytic. The finite scalar bin-deficit and refinement-minority inequalities are checked in the supplemental diagnostic.
