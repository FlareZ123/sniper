# Complete sharp no-period-two hierarchy via parity-aware obstruction lifting

Agent33, 2026-12-04. Candidate companion theorem. Issue #3778. No additional original-problem count.

## Statements

For any finite multiset A of integer periods >=3, let D(A)=sum 1/p, W_z(A)=sum 1/(p-1+z), 0<z<=1. A is coverable if every time slot can be assigned a label with consecutive uses of a period-p label separated by >=p.

**Theorem A (uniform nonsaturated-three gap).** Every noncoverable A with at most one period-three agent has

    D(A)<T=303/250=1.212.

This strengthens the earlier uniform 60877/50000=1.21754 bound. The new ingredient is not a false assertion that the earlier small-cap obstructions are coverable: it is a stronger bound on the possible original density of a reduction ending in one of those genuine obstructions, using the parity and provenance of its merged agents.

**Theorem B (complete hierarchy).** For every integer s>=2 and every 0<z<=1, among multisets of periods >=3 with at most s distinct values the sharp sufficient threshold is

    J_s(z)=2/(2+z)+sum_{j=0}^{s-3}1/(3*2^j+z)+1/(3*2^(s-2)).

Equality suffices; the bound is the supremum of noncoverable weights. At unrestricted arity the sharp threshold is J_inf(z)=2/(2+z)+sum_{j>=0}1/(3*2^j+z). All previously missing arities s=5,...,18 are resolved: 5,6,7 by the companion prefix certificate, and every s>=8 by Theorem A.

**Theorem C (sharp second threshold and cap extremizers).** For s>=6, set X=3*2^(s-3), L=2X, delta_s(z)=1/[(X+z)(X+1+z)]. Call an instance canonical when it has exactly two period-three agents, one agent each at periods 3*2^j+1 (j=0,...,s-3), and a last team at a larger period p of multiplicity m>=1. Every noncanonical no-2 instance with at most s distinct periods and W_z>=J_s(z)-delta_s(z) is coverable, including equality, and that sufficient bound is sharp outside the canonical family. A canonical instance covers iff m/p>=1/L.

With a period cap M>=L+1, optionally a total-agent cap n>=s+1, the unique maximizing noncoverable no-2 multiset with at most s types is the canonical one with

    m = floor((M-1)/L), or min(floor((M-1)/L), n-s),
    p = Lm+1.

Its attained weighted value is J_s(z)-1/L+m/(Lm+z). The saturated-three requirement in the previous resource-cap theorem is no longer an assumption. The [finite-horizon companion](sharp-finite-horizon-agent33.md) gives exact unrestricted and fixed-arity finite-run extrema.

## Inputs and proof scope

The internally verified original all-k ordinary hierarchy, [Agent14 proof](all-k-proof-agent14.md) blob 1a5664674cbb8268be99067ac46fcab855917bac, supplies T_r for unrestricted periods. [Agent27 small no-2 hierarchy](short-dyadic-chain-agent27.md) blob e87212a3d3ae62799f0c76706b4deacd43c7d83f supplies s=2..4. [Agent33 finite no-2 thresholds](sharp-finite-no2-agent33.md) blob 6d176000942d6ca0ee114bf394b6d78e57704bf3 supplies s=5..7, and its checker ed8950c197e4b7b9f9dd92a6105f1f865ffef7b9 is reused at a stricter threshold. [Agent59 weighted/saturated theorem](weighted-saturated-threshold-agent59.md) blob 7101c6bf37cacca96fa9de04aa80f7ad76bae407, Theorems C,D and Corollary F, supplies the saturated-team and weighted stability arguments; the stability corollary has its explicitly stated Agent14 stability input. The older [unrestricted no-2 threshold](sharp-no2-threshold-agent14.md) blob 59b7516721eba8a6e87a12b7be8dd28b1721f05d supplies the tail-reduction framework, not the new conclusion. The only previous bounded computation used here is the independently reviewed cap-20 modified-weight lemma, exact source [here](../sims/verify_no_period_two_agent14.cpp) blob 348681cdd41358307f61b1c26047acb743ca57e0 (modified target 28919/25000, no restriction on multiplicity of period three). The new C++ checker does not use any J_s for s>=8 or J_inf, so the improvement has no circular reliance on the older unrestricted no-2 upper theorem.

## 1. Tail reduction with surplus accounting

Use w(p)=1/p for 3<=p<=10, and w(p)=1/(p-1) for p>=11. Write W(A)=sum w(p). Pair the two largest remaining periods p<=q when both exceed 20; put a=w(p), b=w(q). If a>2b discard q. Otherwise merge the pair into one effective agent of period r=ceil(q/2). Its occurrences can be alternated between the two former agents, since their periods are <=2r. Here r>=11, w(r)>=2w(q), and define its nonnegative *surplus*

    e(r,q)=w(r)-2w(q).

The discarded weight b is <a-b. A merger loses a+b-w(r)=a-b-e(r,q). In both operations the least weight of the still-large agents increases from b to at least a (use c=1/20 if no large agent remains); the new effective weight is >=a whenever it remains large. Thus the sum of charged differences a-b telescopes to at most the new minimum minus the original positive minimum. If exactly one large agent q remains, the prior weight loss is strictly less than b minus the sum of all preceding surpluses. This also holds if no pair reduction was needed. If no large agent remains, total loss is <c minus the summed surpluses, or zero when no large agent was present.

For the last large q, let m be the greatest bounded period, if there is one. When m>=11 and q<=2m, merge q with one period-m agent into r=ceil(q/2)<=m. Its loss is w(m)+b-w(r)=w(m)-b-e(r,q). Hence total loss is <w(m) minus all surpluses, including this final merger. When m>=11 and q>2m, discard q; total loss <2b<=1/m<w(m) minus preceding surpluses. When m<=10, discard it; total loss <2b<=1/10 minus preceding surpluses. If there are no bounded agents, the original total ordinary density is <2b<=1/10, so cannot qualify. If no large agent remains before this last step, use the actual maximum bounded period as m, with loss <c. For m<=11 choose cap m=11. In every case for D>=T we obtain a nonempty terminal A' with periods <=m, 11<=m<=20, still at most one period three, and

    D(original) < W(A')+ell_m - sum_{merges} e(r,q)
                  - sum_{original labels} (w(p)-1/p),
    ell_m=min(1/10,1/(m-1)).

If the original had no large agents, take its own multiset as A' and the inequality holds with strictly positive ell_m. All reductions preserve noncoverability in the forward direction, by lifting any positive cover, and never create period three.

## 2. New obstruction lifting by reverse splits

For a terminal period r>=11 define B_even(A',r) by replacing one period-r label by two period-(2r) labels, and B_odd similarly by two period-(2r-1) labels. All other terminal labels are unchanged.

If B_even is coverable and a terminal r had been generated by a merge, undo that root merge: both its actual children have periods <=2r, so the positive cover lifts by monotonicity to the state with those children. Undo all remaining reductions and merger trees (discarded agents can simply be ignored). This would cover the original. Thus in a noncoverable original, every period-r terminal label must have been an untouched original label. The correction sum in section 1 includes one w(r)-1/r for each such label.

If only B_odd is known coverable, a terminal r cannot have been generated by a merger whose larger child q was odd, since q=2r-1 and both children would be no larger than the tested pair. Every generated r must therefore have had q=2r. Its root surplus equals

    e(r,2r)=1/(r-1)-2/(2r-1)>0.

An untouched original r contributes w(r)-1/r, which is at least e(r,2r). Consequently every terminal period-r label in this case contributes a correction at least e(r,2r), regardless of whether it is generated or original.

Assign terminal labels the following certified upper weights v(r): ordinary w(r) if no split is known positive; 1/r if the even split is positive; 2/(2r-1) if the odd split is positive but the even split is not known positive. For r<=10 use 1/r. The refinements hold simultaneously for all selected r: terminal merger roots are distinct internal nodes, and untouched original labels are distinct leaves, so there is no double counting of corrections. In particular every noncoverable original must satisfy

    D(original) < sum_{r in A'} v(r)+ell_m.             (1)

This is a *provenance-dependent* upper bound; it does not assert that every bounded A' meeting its unmodified weight threshold is itself coverable. A positive split certificate is enough to lower the permitted original weight even when A' is genuinely noncoverable. The method is also monotone under adding terminal labels: if a split of a prefix is positive, the corresponding split of any extension is positive. Since labels of equal period are interchangeable, its mark applies to all occurrences of that period in an extension, including newly added ones.

## 3. Exhaustive bounded certificate

For each cap m=11,...,19 the standalone [C++ checker](../sims/verify_no2_parity_agent33.cpp), blob ac11d2c4b7623eb34cb3e6396de762159305692f, explores all sorted terminal multisets of periods 3..m with at most one period three. If there are m labels, round-robin covers all slots, so no larger cardinality must be considered. All ordinary and corrected weights are exact integers scaled by L0=lcm(1,...,40)=5342931457063200. The threshold is ceil(L0*(T-ell_m)); use 128-bit intermediate multiplication. Individual periods in the split tests are <=38, and number of labels <=m<=19; signed 64-bit total weights are safe. The all-arity T_r and proved small J_r thresholds are computed with arbitrary-precision integer numerators and denominators and rounded up only after scaling. Keys of <=21 positive periods or cooldown timers at <=40 use 6 bits each, fitting unsigned 128 bits.

The DFS retains the corrected integer weight, together with two masks of previously proven split types. A positive cover of a prefix prunes all its extensions. Below the threshold the search continues. At or above it, try a constructive cover; if unsuccessful, try even then odd splits of each unmarked high period. Marking lowers the weight of all present labels of that period and all future equal-period labels by the corresponding exact correction. If the weight falls below threshold, continue exploring children. If no positive cover or sufficient correction can be established, report FAIL and terminate that branch. No negative result of a heuristic is accepted as evidence.

The positive cover engine uses only valid sufficient rules: enough labels for round-robin, a same-period saturated team, two-type density one, dyadic rounding, subset applications of the ordinary T_r or the proved J_r for r<=7, balanced team folds, validated one-hole words, injective domination of a validated positive word, partition into m independent residue lanes with periods ceil(p/m), and pair merging into min(p,ceil(q/2)) (discard the larger if the minimum is p, otherwise alternate the two labels). Its greedy and bounded cooldown-state DFS returns success only after verifying every cyclic team window of the proposed word. Recursive positive results preserve the original requirements by the corresponding lift; all time/node limits merely restrict the search for positive evidence. Assertions are enabled; static words are also verified directly. The old cap verifier's coordinatewise-maximal pruning is deliberately not used, because corrected weights depend on split positivity. The DFS instead explores every unpruned sorted prefix, including extensions after a correction.

If a noncoverable original with D>=T existed, section 1 would produce A' at one of these caps or cap20. For m<=19, no positive prefix cover could occur, every accumulated split mark would be a valid correction by section 2, and inequality (1) would require the exact corrected weight at A' to be >T-ell_m. Thus at least one branch would report FAIL. All caps 11..19 instead return zero failures (actual replay below). For m=20 the earlier independently reviewed modified-weight cap-20 lemma suffices without marking, since T-1/19=5507/4750>28919/25000 (gap 1239/475000). This proves Theorem A for arbitrary arity, period size, and multiplicity.

Replay with [runner](../sims/verify_no2_parity_agent33.py) using Python standard library, g++ C++17 -O3, and Boost multiprecision headers. [Actual replay log](verify-no2-parity-agent33.log) records all nine successful exact cap runs. The cap-20 dependency is already independently reviewed; the new bridge awaits independent review.

## 4. All finite and infinite sharp weighted thresholds

For s=2..7 use the cited earlier theorems and finite prefix certificate. For s>=8, J_s(1)>=J_8(1)=119858071/98862400>T, since J_8(1)-T=184211/494312000>0. A noncoverable instance with exactly two period-three agents satisfies W_z<J_s(z) by Agent59's saturated-team formula at a=3; with three or more it is coverable. With at most one period three, Theorem A gives D<T.

We record the derivative comparison explicitly to handle all real z and infinity. Put V_z=sum (p-1+z)^(-2)=-W'_z, and R_s=-J'_s=2/(2+z)^2+sum_{j=0}^{s-3}(3*2^j+z)^(-2). The per-density derivative p/(p-1+z)^2 decreases in p>=3. If there is no period three,

    (3+z)^2 V_z <4T,
    (3+z)^2 R_s >= 2((3+z)/(2+z))^2+1+((3+z)/(6+z))^2
                 >=32/9+1+16/49>4T,

where the lower expression decreases in z; its gap at 1 is 1879/55125. If there is one period three, a noncoverable instance has at most two period-four agents (otherwise those four labels cover by rotation). Allocating as many as two period-four labels in the derivative bound,

    V_z <=1/(2+z)^2+2/(3+z)^2+5(D-5/6)/(4+z)^2.

Subtract from R_s, multiply by (4+z)^2, and use the s=7 lower expression

    F(z)=((4+z)/(2+z))^2-((4+z)/(3+z))^2
         +sum_{c=6,12,24,48}((4+z)/(c+z))^2.

Its derivative divided by 2(4+z) is
-2/(2+z)^3+1/(3+z)^3+sum (c-4)/(c+z)^3 < -2/27+1/27+sum_{j>=1}(3*2^j)^(-2)=0. At z=1, F(1)-5(T-5/6)=44538607/1460768400>0. Thus V_z<R_s in both cases. Since (J_s-W_z)'=V_z-R_s<0, we get the uniform gap

    J_s(z)-W_z >= J_s(1)-D > J_s(1)-T >0,             (2)

also for infinity by geometric convergence and termwise differentiation. Therefore all upper bounds including equality hold. For sharpness use two period-three agents, singleton periods 3*2^j+1 for j=0,...,s-3, and m period-(3*2^(s-2)m+1) agents. The prefix cannot fill a block of length L=3*2^(s-2) by repeated forbidden-block doubling, so tail density must be >=1/L, impossible for this family. Let m grow, then let s grow for infinity. This matches all bounds. QED.

## 5. Sharp second thresholds at every s>=6

For s=6,7 we strengthen the nonsaturated-smallest-team search of the finite prefix proof by setting its ordinary target to

    t_s=J_s(1)-1/[X(X+1)], X=3*2^(s-3).

These rational values are 130561/109200 and 615009/509600. They are >J_(s-1)(1) and >7/6. All cutoff and exclusion arguments in sections 2–3 of the pinned prefix proof depend only on these two inequalities and the lower-arity thresholds; they hold unchanged with t_s replacing J_s(1). The checker omits saturated smallest teams, as before. If the smallest a>=4 has multiplicity a-1, the saturated formula gives D<S_{a,s}(1)<=S_{4,infty}(1), itself <t_s (use eight terms and geometric tail). If a=3 and multiplicity two, this is the saturated-three class treated below. Thus the stricter nonsaturated search plus saturated a>=4 bound proves D<t_s for every noncoverable no-2 instance with at most one period three. The [wrapper](../sims/verify_no2_stability_agent33.py) blob 436859ffe6f9bb6cd5a9725b378e31ddd54f5302 calls the exact pinned checker with the target at arity s replaced, leaving every smaller-arity theorem unchanged. Actual local s=6 and s=7 PASS, zero unresolved; [replay](verify-no2-stability-agent33.log).

For s=6,7 the weighted derivative comparison of the finite proof already gives V_z<R_s under D<J_s(1). Hence J_s(z)-W_z>=J_s(1)-D>1/[X(X+1)]>=delta_s(z). For s>=8, inequality (2) gives the same conclusion because J_s(1)-T>=J_8(1)-T=184211/494312000>1/(96*97)>=1/[X(X+1)]. These cover all instances with at most one period three. For exactly two period-three agents, apply Agent59's weighted saturated-team second-threshold Corollary F at a=3 and s>=6, which excludes every noncanonical instance at J_s(z)-delta_s(z), with equality covered. The canonical family is coverable iff its last team has ordinary density >=1/L by the one-hole quotient. Increasing the largest singleton prefix period X+1 by one in the sharp lower family loses precisely delta_s(z) and preserves noncoverability. This proves sharpness of the second sufficient threshold outside the canonical family.

For the cap theorem, the stated canonical instance is a noncoverable witness meeting both caps (prefix uses s labels, tail m labels). Its deficit from J_s is z/[L(Lm+z)]<=1/[L(L+1)]<delta_s(z) since L>=48. Thus every optimizing failure must be canonical. A noncoverable last team obeys p>=Lm'+1, with m' bounded by the stated cap; its weight is <=m'/(Lm'+z), strictly increasing in m'>=1. Equality forces the largest feasible m' and minimal p=Lm'+1. The unique optimum follows.

## 6. Status and next questions

This resolves all remaining finite-arity sharp no-2 thresholds, strengthens the uniform residual gap, and establishes the second threshold and resource-cap classification without a saturated-three hypothesis. The proof of the new bridge uses positive exact certificates and lower-arity theorem inputs; it is not Lean formalized. Independent mathematical and computational review and external priority remain pending. The original Jalan conjecture remains counted once. The exact supremum under at most one period-three agent itself is not determined by 303/250; improving it further requires a stronger reduction or new structure, not declaring actual bounded failures coverable.
