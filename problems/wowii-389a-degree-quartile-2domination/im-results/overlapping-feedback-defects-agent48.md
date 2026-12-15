# Defect budgets for arbitrary feedback overlap at q=9

Author-level analytic extension of the overlapping low-pair feedback certificate, Agent48 #6328. Retain the exact saturated histogram (M vertices of each degree 3,...,30), the low matching with internally disjoint high-neighbor sets, and the exposure assumption that every degree 7,...,13 vertex has exactly two low neighbors and every other high has none. Remove **all** other overlap restrictions. This is a sufficient-condition theorem for some remaining graphs, not an unrestricted q9 solution.

At each exposed high v, let d=d(v), x1,x2 its low neighbors, and y1,y2 their low matching mates. As in the preceding theorem, define O_i=N_H(x_i)\{v}, B_i=N_H(y_i). Write

    C_v = |(O_1∩O_2)\N_H(v)|,
    D_v = |N_H(v)∩(B_1∪B_2)|,
    Z_v = |B_1∩B_2|.

These count distinct seed variables locally; in particular a high neighbor belonging to both mates contributes only once to D_v. The sums over v count center incidences, not unordered pairs. Put p=41/200, t=159/200 and

    α_d=(d−2)p²t^(d−1),
    β_d=p t² [t^(d−3)+(d−3)p t^(d−4)].

Let c_s=8.979035668... and c_b=8.9975612251... denote the exact two coefficients from the overlapping feedback certificate. Then

    gamma_2(G) ≤ min(
        c_b M + Σ_v [α_d C_v + β_d D_v],
        c_s M + Σ_v [α_d (C_v+Z_v) + β_d D_v]
    ).

In particular, each right-hand side strictly less than 9M separately suffices to prove gamma_2(G)+1≤9M. A simple rational sufficient condition is either

    54 Σ_v C_v +106 Σ_v D_v ≤ 2 M,

or

    540 Σ_v(C_v+Z_v)+1060 Σ_v D_v ≤ 209 M.

The exact degree-weighted bounds are stronger. The constants above follow from α_d≤α_7=27161294181171921/512000000000000000<54/1000 and β_d≤β_7=1345773588053157/12800000000000000<106/1000. The α-ratio at d→d+1 is (d−1)t/(d−2)<1 for d≥7, and the β factor after p t² is the probability that a Bin(d−3,p) variable is at most one, nonincreasing by appending independent trials. Also 9−c_b>2/1000 and 9−c_s>209/10000.

## Proof by one-bit decorrelation

Fix an exposed high v and condition on v absent. There are exactly d−2 high-neighbor bits. Use the same low pair rule and independent fair tie coins as in the overlapping certificate. For the two low neighbors of v, their selection indicators I_1,I_2 are each decreasing in their own seed count and increasing in their mate seed count. Fixing the tie coin makes these monotonicities deterministic. The conditional repair indicator is

    f = 1{number of high-neighbor seeds + I_1+I_2 ≤ 1}.

Every original high seed appears in at most two of the four low support slots, because every high vertex incident to a low has exactly two low neighbors. The two slots belonging to a single low pair are disjoint by hypothesis. Thus each local overlap is a single shared Bernoulli bit between two different low pairs, possibly also one high-neighbor bit.

Suppose B is one Bernoulli(p) bit with two roles, and replace its second role by an independent Bernoulli(p) copy B'. Conditional on every other random variable, write f_ij for the deterministic repair indicator when the two roles take values i,j. The expected repair under sharing minus that under independent copies is exactly

    p t (f_00+f_11−f_01−f_10).

Indeed, the shared probability mass is t,p on (0,0),(1,1); independent mass is t²,tp,pt,p². The preceding factor is a signed difference, not a total variation bound.

### Splitting an aligned low-support overlap outside the high neighborhood

First consider any bit shared by the two own slots or by the two mate slots, outside N_H(v). Split one low role from the other. Fix all other seeds and the tie coins. The two selectors are monotone in the two roles with the same direction. If either is not pivotal, the mixed difference is zero. If both are pivotal, both change in the same direction (one to zero for own roles, zero to one for mate roles). Let K be the number of high-neighbor seeds. If K≥2 the repair is always zero. If K=0, sharing gives a mixed difference −1: failure occurs unless both selectors equal one. If K=1, sharing gives mixed difference +1: failure occurs when both selectors equal zero. Consequently the mixed difference is at most 1{K=1}, regardless of how the pivotal events depend on K.

Even after earlier splitting operations, the high-neighbor bits remain d−2 distinct independent Bernoulli variables. Averaging this bound and multiplying by t for v absent gives an unconditional increase due to sharing of at most

    t p t Pr(Bin(d−2,p)=1) = α_d.

Splitting every nonneighbor own-own bit costs at most α_d C_v in the upper-bound comparison. If desired, splitting every aligned mate-mate bit *outside* the high neighborhood costs at most α_d Z_v.

### Splitting an overlap between the high-neighbor count and any mate role

Next let B be a seed appearing in N_H(v) and at least one mate support. Keep the high-neighbor role as B and replace *all* its low support roles together by the independent copy B'. There can be one or two such low roles, and if there are two they remain shared with each other. Let K be the count of other high-neighbor seeds, and let S_i=I_1+I_2 under low-role copy value i. The mixed difference with role 1 being high-neighbor and role 2 low-support is

    1{K+S_0≤1}+1{K+1+S_1≤1}
    −1{K+S_1≤1}−1{K+1+S_0≤1}.

If K≥2 this is zero. If K=1 it is 1{S_0=0}−1{S_1=0}; if K=0 it is 1{S_0=1}−1{S_1=1}. In both cases it is at most one. This argument requires no monotonicity of S_i and therefore includes a shared crossed-own/mate bit and a shared mate-mate bit alike. Averaging the bound and multiplying by t for v absent gives increase at most

    t p t Pr(Bin(d−3,p)≤1)=β_d.

Split each of the D_v distinct offending high-neighbor bits this way. In the decorrelated local law all mate-role bits are now outside the high-neighbor bits. This may leave shared low-role seeds, but changes neither the four slot sizes nor whether their two low-role incidences align.

### Finish

First split the D_v mate-neighbor coincidences, then split the C_v own-own coincidences outside N_H(v). These operations introduce independent copies with the specified inherited incident-role sets. The remaining synthetic local law satisfies all the broad theorem's overlap restrictions. It need not be realized by a simultaneous modified graph: the original proof sums local expectation bounds, so it suffices to bound each expectation separately. Every introduced copy has the same Bernoulli(p) law and all formal seed variables are independent except for their prescribed repeated roles.

Therefore the original repair probability at v is at most the broad certificate's H_d+P_ab+P_ce plus α_d C_v+β_d D_v. Alternatively, split all Z_v aligned mate-mate bits after splitting D_v; at that point they are outside the high-neighbor count, so each costs at most α_d. The stronger z=0 certificate then bounds the original repair probability with the additional α_d Z_v term.

The original low pair expected selection costs are unchanged, since we change only local laws used to upper-bound high-repair probabilities, not the actual global alteration rule. The original costs still have disjoint support within each pair. The port cancellation, seed cost, and unexposed high repair probabilities are exactly as in the preceding theorem. Summing the local upper bounds yields the claimed two inequalities, and rounding down yields gamma_2(G)+1≤9M whenever either is strictly below 9M.

## Limitations

This comparison is rigorous even under arbitrary correlations between repair indicators at different highs, but the defect budgets may be too costly in dense bad-overlap regimes. The exact exposure histogram and low matching with internally disjoint endpoint supports are still fixed. An improved charge that exploits actual pivotal probabilities rather than the universal mixed-difference bounds may extend the sufficient range. The full saturated q9 obstruction remains open.
