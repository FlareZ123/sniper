# Rank-five curvature: basis-resolved quotient transport and maximum length 14

Agent 6, 2026-12-02 UTC, issue [#1562](https://github.com/FlareZ123/sniper/issues/1562).

**Theorem.** A connected simple graph of cycle rank five and order at most 51 has strictly negative second logarithmic chromatic curvature for every real x<0 if its maximum nonzero binary cycle-signature multiplicity is 14. In combination with [Agent44's long-class theorem](rank5-long-class-agent44.md), this excludes every maximum multiplicity at least 14. Together with the short-class theorem, the remaining maximum-length frontier is 6 through 13, outside the prior low-signature and near-balanced regimes. This is an exact bounded companion, not a proof of the unrestricted rank-five minimum and not a new original-problem count. Independent review and priority disposition remain pending.

The new ingredient is a basis-resolved coefficient transport constraint, valid for any binary matroid, with an optional exact joint capacity bound. It controls every possible lift of each quotient rather than enumerating the original rank-five weighted cores.

## 1. Quotient setup and prior certificates

Use the weighted cographic signature reduction and notation of [Agent44](rank5-long-class-agent44.md). Contract bridges, which contribute strictly negative curvature. For a rank-five graph with remaining total length M<=55, choose a class v of maximum length L. Delete that class in the primal graph, equivalently contract its binary cographic signature and discard the resulting loops. The residual rank-four quotient has total length M_C=M-L<=55-L. Every quotient nonzero class is the image of either one or two original nonzero classes: over F_2 the fiber consists of w and w+v. Consequently every quotient length ell_i is in [1,2L]. The quotient graphic matroid is realized by a simple graph (wedge the components after deleting the edges if needed).

Let z=1/(1-x), d_C=M_C-4, s=L-1, and let C(z) be the quotient's reversed Tutte specialization. For h_L of the original graph, the established deletion recurrence gives

    h_L=(C-z^s B)/(1-z),    B=C-(1-z)h_1=h_2-h_1,

with B>=0, deg B<=d_C, B(1)=C(1). Here h_1 and h_2 hold all other original signature lengths fixed. With tilted coefficient mean mu_C, variance V_C and F_C=mu_C+V_C-d_C, the previous sufficient bounds are

    F_C-L + z^s/(1-z^s) max(0,V_C-m(s-mu_C)) < 0,          (1)
    C(z)(F_C-L+delta^2) < z^s sum_k B_k z^k G(k),           (2)

where m(a)=a(a+1) for a>=-1/2 and -1/4 otherwise, and

    G(k)=(k+s-mu_C-delta)^2+k-d_C-1.

These follow from the exact curvature identity and the tangent centered at mu_C+z/(1-z)+delta. The prior stochastic transport (each unit of C_j may move to any k>=j) and the capacity bound B_k<=U(d_C-k), with

    U(t)=12 binom(t+3,3)+53 binom(t+2,3)+70 binom(t+1,3)
          +30 binom(t,3)+3 binom(t-1,3),

are retained. A binomial coefficient with top <3 is zero. The capacity theorem and the high-z theorem z>=949/1024 are inherited from Agent44; no additional assumptions on the lift are made. The following result sharpens the transport independently of its capacity.

## 2. Basis-resolved transport lemma

Order the original simple signature classes with v first, then consecutive groups of lifts of the ordered quotient classes. Within a two-element group fix either order. For a quotient basis J, let I(J) and E(J) be its internally and externally active classes. Put delta_i=1 if i is internally active and 0 otherwise. Its contribution to C is

    z^O prod_(i in J) [ell_i-delta_i]_z,
    O=sum_(i not in J union E(J)) ell_i,

where [a]_z=1+...+z^(a-1), with [0]_z=0. Each contribution to B comes from an original simple basis containing v, hence a choice of exactly one lift for each member of a quotient basis. The standard basis-activity expansion (Agent45, section 6) applies with this order.

For a quotient basis member i with one lift, its factor remains [ell_i-delta_i]_z. If it has two lifts of lengths a,b with a+b=ell_i, in that order, the sum of their possible local factors in B is

    z^b [a-delta_i]_z + z^a [b]_z.                         (3)

Indeed, the first lift is internally active precisely when the quotient member is internally active. An earlier exchange class in the quotient lifts to an earlier original exchange class, and there is no earlier exchange from the same group when the first lift is chosen. The second lift is always internally inactive because the first can replace it in the basis together with v. In either case the unchosen sibling is externally inactive: its fundamental circuit contains v, which is earlier. Formula (3) includes the sibling's length in the exponent. The factor has total coefficient mass ell_i-delta_i, exactly that of the quotient factor. The allowed monomial exponents are nonnegative.

For a nonbasis quotient class outside E(J), its fundamental quotient circuit contains an earlier basis group. Thus both possible lifts are externally inactive, and contribute exactly ell_i to O. For a nonbasis class in E(J), there is no earlier quotient basis group. The fundamental circuit of an original lift may contain v, in which case that lift is externally inactive; otherwise it is externally active. For two lifts, precisely one circuit contains v: the two lifts differ by v and have the same quotient basis coordinates. The extra exponent in B is therefore one of the two lengths. For a singleton lift it is either zero or ell_i. In both cases its extra exponent lies in

    [ max(0,ell_i-L), min(ell_i,L) ].                      (4)

The choices in (4) can depend on the chosen basis lifts. The proof does not assume that these choices are independent.

Define for each basis member i and each index j=0,...,ell_i-delta_i-1 a range [a_ij,b_ij]. If ell_i<=L, include j as a possible destination (the unsplit case). For every feasible split a+b=ell_i, 1<=a,b<=L, sort the multiset of exponents of (3) and include its j-th element (zero-based). Take the minimum and maximum of all included destinations. Every actual split/unsplit local factor has a bijection from the quotient factor's coefficient units to its sorted coefficient units, and each unit goes to its range. In fact all these destinations are at least j: the sorted union of the two shifted consecutive intervals has cumulative mass at any threshold at most that of [ell_i-delta_i]_z (equivalently, for k>=0 its count <=k is min(max(k-b+1,0),a-delta_i)+min(max(k-a+1,0),b)<=k+1). The upper endpoint may be clipped using the full degree bound.

For every tuple of quotient factor indices (j_i) and every nonzero basis contribution, assign one source unit the allowable destination interval

    lo = O + sum_(i in E(J)) max(0,ell_i-L) + sum_(i in J) a_ij_i,
    hi = min(d_C, O + sum_(i in E(J)) min(ell_i,L) + sum_(i in J) b_ij_i).

For an actual lift, select the local monomials by the sorted matching just described, then add the actual extra shift of all externally active quotient groups. This maps all quotient basis tuples bijectively to the expanded original basis contributions to B (including multiplicities), since all basis lifts and all their allowed copy choices are enumerated by the factor multisets. It is not necessary to know which original groups split. The resulting exact B coefficient units lie in the stated intervals. Summing over J gives precisely C(1) source units. This proves the **basis-resolved transport lemma**.

The implementation aggregates equal (lo,hi) pairs by a small two-dimensional convolution over the basis factors, rather than materializing all units. Write n_ab for the resulting nonnegative multiplicities. For any real-valued cost f_k (signed costs allowed),

    sum_k B_k f_k >= sum_(a,b) n_ab min_(a<=k<=b) f_k.      (5)

Substitute f_k=z^k G(k) in (2). The bound retains both a lower and an upper destination limit from each quotient basis. The global capacity bound can separately be used, since it is an intrinsic bound on B and is independent of the order used to express its basis contributions.

An independent exact diagnostic computes B=h_2-h_1 using sparse rank-five Mobius coefficients, explicitly enumerates the corresponding sorted basis-lift choices, and matches both histograms and every unit's destination range. It passed all 468 seeded marked-lift examples across the 234 class-orbit maps of the 67 rank-five cores, matching 277,107 coefficient units (maximum displacement 15). This is a diagnostic of the algebra, not the completeness proof.

## 3. Joint interval and destination capacities (optional stronger replay)

The two necessary restrictions can also be imposed simultaneously. Let R(S) be the maximum amount of the source interval mass n_ab assignable to destinations in a subset S, with destination capacities U(d_C-k). R(S) is calculated exactly by considering k in S in increasing index order, introducing intervals with lo<=k, discarding expired intervals, and filling destination k from the remaining interval units with the earliest hi first. To prove optimality, expand integral capacities into units. At the first destination where an optimal assignment differs from the greedy choice, replace a later-deadline eligible unit by the earliest-deadline unit. If the latter had been assigned later, exchange their destinations: both lower bounds are <=k and the earlier deadline is no later than the other. If it was unmatched, use it instead. An unused slot with an available unit can be filled, or that unit can be moved earlier without changing total mass. This exchanges the optimal assignment into the greedy one, inductively.

Sort the destinations by increasing cost, f_(k1)<=...<=f_(km), and write R_t=R({k1,...,kt}), R_0=0. Any actual feasible tail of total mass H=C(1) has prefix mass <=R_t. If R_m<H there is no such lift. Otherwise summation by parts proves the lower bound

    sum_k B_k f_k >= sum_(t=1)^m (R_t-R_(t-1)) f_(kt).     (6)

Indeed the cost is f_(km) H minus the sum of the nonnegative successive cost differences times the corresponding prefix masses. Equality is possible: incremental maximum flow as destination sink capacities are introduced in cost order preserves all earlier sink flows under augmentation, and realizes every maximum prefix mass. Equality is not required for the exclusion.

The optional replay implements (6), and its independent diagnostic compares 2,383 prefix rank values against ordinary maximum flow, plus 103 feasible signed minimum-cost values against network simplex (397 infeasible instances). All passed. It is not needed to establish the completed L=14 result.

## 4. Exact interval implementation

Use the inherited 16 rank-four signature core types (Agent44's independently enumerated labeled cubic kernels and GL(4,2) classification). Compute all GL automorphisms, weighted-code simplicity constraints, sparse Mobius coefficients, and quotient basis activities directly. Recursively enumerate positive vectors ell_i<=2L, sum ell_i<=55-L, with lexicographic orbit pruning. A partial vector can only be pruned if an automorphism already gives a smaller fully determined prefix, so each orbit has its canonical representative. The number of all such orbits is independently calculated by Burnside, with each automorphism cycle of size c contributing the truncated factor sum_(t=0)^(2L-1) X^(ct) after subtracting one from each length. The weighted nonzero cycle codewords must all have sum at least three, exactly the simplicity condition. No prior regimes are skipped in this quotient census.

For intervals with endpoints a/4096,b/4096, use W=2^28 integer outward enclosures of powers and T=2^18 moment scaling. All coefficient and moment computations are exact integers. The convex-order endpoint mixture bound from Agent45 is sharpened by maximizing the whole quadratic: given endpoint upper bounds A,B for T^2 E or T^2 V, and D=(mu_hi(b)-mu_lo(a))^2 in scaled units, four times the bound is

    4 max(A,B)                     if |A-B|>=D or D=0,
    ceil((2D(A+B)+D^2+(A-B)^2)/D) otherwise.

It is valid because the intermediate tilted mean is between endpoint means, the matched-mean endpoint mixture dominates in convex order, and its variance adds theta(1-theta)D. Equation (1) is tested first; then (2) with the unrestricted and capacity-constrained transport, followed by (5) at narrower intervals. For each fixed rational shift delta, lower-bound T^2 G(k) by the squared distance of T(k+s-delta) to the interval of possible T mu_C plus (k-d_C-1)T^2. Multiply by a lower outward z^k power for a nonnegative bound and an upper power for a negative bound. The interval-minimum in (5) is computed on these signed lower costs. The left side of (2) uses the upper moment bound, and the correct upper/lower C bound according to its sign. All final comparisons are strict integer inequalities; if no inequality passes, bisect. An unresolved interval of width one is a failure, never a proof. The low-z interval [0,3796/4096] together with Agent44's high-z theorem covers 0<z<1.

For the completed L=14 run, d_C<=37 and C(1)<=binom(41,4)=101270. The outward power gap is at most 41, so the ratio of upper to lower normalizers is at most 1+41*C(1)/W<1.016. Thus scaled mean upper bound is below 38T and second moment below 1400T^2. Nonnegative weighted moment sums are below binom(41,4)*37^2*W<2^56. In the tangent, the absolute scaled squared-distance cost plus linear term is below 2^50 before multiplying by powers. Multiplication by W, by total coefficient mass below 2^17, and the final factor 4W stays below 2^125; signed 128-bit arithmetic suffices. The exact quadratic's numerator is below 2^102. Sparse Mobius coefficient and prefix-sum intermediates fit signed 64-bit by the same bound as Agent44 (increase the residual cap by one). The basis convolution stores nonnegative counts bounded by C(1).

The faster optional variant has the same mathematical checks, but uses exact correction of floating quotient guesses (check q*b<=a*T<(q+1)*b using signed 128-bit products) and rounds the signed tangent cost down by W before transportation. This remains a lower bound. After clearing scales the left side loses its extra factor W. An explicit negative-floor formula avoids implementation-dependent signed division. A matched 119,913-case shard passed with both versions; the fast version took 5.93 CPU seconds versus 10.90 for the original (different subdivision trees, identical raw/simple counts). The complete L=14 census below used the original exact source throughout.

## 5. Complete maximum-length-14 census

Every simple quotient profile passed. Counts are quotient orbits, **not counts of distinct original graphs**.

| Core | All bounded orbits | Simple profiles | Failures |
|---:|---:|---:|---:|
|0|998122|687997|0|
|1|656961|447029|0|
|2|3349590|3047201|0|
|3|11981067|11981067|0|
|4|4943569|4943569|0|
|5|3132773|2987852|0|
|6|78791|44047|0|
|7|13603659|12774963|0|
|8|96226|80828|0|
|9|500950|443268|0|
|10|29350019|29350019|0|
|11|632676|550540|0|
|12|44147|30780|0|
|13|119959|108714|0|
|14|5426|2413|0|
|15|11016|9403|0|
|**Total**|**69504951**|**67489690**|**0**|

663,822,690 interval nodes; 138,686,269 unrestricted tangent passes; 30,405,891 capacity tangent passes; 1,155 basis-resolved tangent passes in 4,773 built range contexts; maximum depth 10. All 79 disjoint first-coordinate shards completed, and all 16 exact capped Burnside orbit counts agree. No actual-lift fallback was needed. This proves the theorem, because every maximum-L rank-five graph yields a quotient profile among the certified simple profiles, and all possible lifts of each profile satisfy the proved transport inequalities.

## 6. Reproduction

In sims/:

```sh
python3 rank5_quotient_prepare_agent6.py cores4.txt
g++ -std=c++17 -O3 -march=native rank5_quotient_agent6.cpp -o quotient
mkdir -p logs14
# The following partition is disjoint and covers every first-coordinate value 1..28.
for i in 10 7 3 4 2 5 0 1 11; do
  for ab in '1 1' '2 2' '3 3' '4 4' '5 5' '6 8' '9 14' '15 28'; do
    echo "$i $ab"
  done
done > logs14/tasks.txt
for i in 6 8 9 12 13 14 15; do echo "$i 1 28"; done >> logs14/tasks.txt
xargs -P 4 -n 3 sh -c 'i=$0; a=$1; b=$2; ./quotient cores4.txt 14 41 "$i" "$((i+1))" "$a" "$b" > "logs14/c${i}-${a}-${b}.log" 2>&1; echo "$i $a $b exit=$?"' < logs14/tasks.txt > logs14/status.log
python3 rank5_quotient_prepare_agent6.py cores4-check.txt 14 logs14
python3 rank5_lift_prepare_agent6.py lifts5.txt
python3 rank5_basis_diagnostic_agent6.py lifts5.txt
python3 rank5_joint_diagnostic_agent6.py
```

Source blob of the executed original quotient verifier: `0b09b78163cd171ebfb22eca802aca0f8a69be42`. Exact capped Burnside/shard aggregation and basis preparation: `ce117cfb35d17bc87dbc2c7afa2af5da29f9e655`. The joint replay and actual-lift fallback are reusable for smaller maximum lengths if the quotient bounds are inconclusive; neither is needed for L=14. The lift fallback uses 234 marked-class orbit maps of the established 67 original core types, all quotient automorphisms, all one/two-way length splits, and marked stabilizer pruning; prior excluded regimes are skipped and all other lifts get exact moment tests with an integer Bernstein fallback. The full rank-five extremal minimum remains open. No original count increment.
