# Matroid propagation, fixed-round semilinearity, and the six-round thresholds for slack 3 and 4 (Agent 6)

Date 2026-12-05; Director issue #4028. Author-level mathematical results and exact finite certificate. Independent review, formal verification, and comprehensive external priority assessment remain outstanding. This is a companion to the Kneser hypergraph burning problem, not an additional verified-original count.

## Statements

Let K(n,k,r) have vertices the k-subsets of an n-point set E and hyperedges the r-tuples of pairwise disjoint k-sets. Write n=rk+d, p=r-1, d>=0. A burning round retains every previously burned vertex, burns one manually selected vertex, and burns every vertex having p pairwise disjoint previously burned witnesses also disjoint from itself. The witnesses come from the previous round only. This is the synchronous round convention of Burgess--Jones--Pike, arXiv:2403.01001v2, Section 5 Q9.

1. For an arbitrary fixed schedule of any length, the family burned at each round is exactly a finite union of base families of rank-k matroids. Their rank functions can be represented by finite lists of integer-capacity clauses on unions of source-membership atoms. There is an explicit closed recurrence using only intersections, complements, sums, and capacity comparisons.
2. For every fixed r and round budget b, the set of integer pairs (k,d) for which b(K(rk+d,k,r))<=b is effectively Presburger-definable, hence semilinear. This includes arbitrary manual schedules and does not assume disjoint initial sources.
3. For r>=3 and b>=r+2, define M_b(d) as the largest k admitting b rounds. For d>=1 this maximum exists, is eventually affine on each sufficiently refined residue class, and has rational asymptotic upper slope rho=limsup M_b(d)/d. The slope is attained in a rational continuous relaxation and can be approached along a rationally scaled family of actual schedules. In particular M_b(d)<=rho*d+O(1). The continuous relaxation is an exact characterization of asymptotic feasibility, not just a necessary LP relaxation.
4. For d=3,4, the six-round threshold at r=3 is exactly
   b(K(3k+d,k,3))<=6 if and only if k<=4d+1.
   In particular the previously open k ranges 14..22 at d=3 and 18..28 at d=4 are excluded by an exhaustive exact certificate. The earlier uniform upper-band construction proves all positive instances. With the earlier d=1,2 results, the threshold is now exact for every integer d in {1,2,3,4}. In the small-slack part of the positive region b=6 (earlier five-round obstruction); no assertion is made that b=6 at small k with larger slack.

The methods apply more generally than these numerical corollaries. The unrestricted all-slack six-round threshold remains open.

## 1. Base-family representation

Write B(M) for the bases of a rank-k matroid M on E. A manually selected k-set S is B(M_S)={S}, where M_S is free on S and has loops outside S. Persistence keeps old base families.

For any p rank-k matroids M_1,...,M_p on E, their matroid union N has independent sets the unions of independent sets of the M_i. Its rank is at most pk. Its independent sets of size pk are exactly the unions of p pairwise disjoint bases B_i of the M_i: an independent representation has p sets of size at most k, and equality of the union size forces all sizes k and no overlap. If rank N<pk, this tuple can never supply p disjoint witnesses and is omitted.

Assume rank N=pk. For a k-set T, there are disjoint witnesses of the indicated matroid types if and only if E minus T contains a basis of N, i.e. rank_N(E minus T)=pk. By the dual rank identity
r_(N*)(T)=|T|-r_N(E)+r_N(E minus T),
this is equivalent to T independent in N*. Since rank N*=n-pk=k+d>=k, these k-sets are exactly the bases of the rank-k truncation of N*. Thus the propagation from the chosen tuple of matroid types is one rank-k matroid base family. Include every tuple, including repeated matroid types: different disjoint bases from the same type are legitimate witnesses. Induction over rounds establishes the exact union representation. Empty initial state has no types; when there are fewer than p previous burned vertices all relevant tuples fail automatically.

The matroid union rank theorem used below is the standard Edmonds formula, for example the Matroid Union Theorem at https://lemon.cs.elte.hu/egres/open/Matroid_union_theorem (the general theorem is also in standard matroid/optimization texts; see Oxley, Matroid Theory, and Schrijver, Combinatorial Optimization, chapters on matroid union). Only that classical theorem, dual rank, and truncation are used; no unproved assertion about matroids of burning families is needed.

## 2. Rank-clause calculus

A clause (J,c) denotes the function c+|Q minus J| of Q subset E. A template is a list of clauses whose minimum is the matroid rank function. For a manual source S the clause (E minus S,0) suffices. We may always add the rank upper bounds (empty,0) and (E,k).

Let a template for M_i have clauses (J_i,c_i), with one clause to be chosen from each template. Edmonds' union rank formula is
r_N(Q)=min_(A subset Q) (|Q minus A|+sum_i r_(M_i)(A)).
Substitution allows the finite minima over clause choices and A to be interchanged. For fixed chosen clauses, each element x of Q contributes either 1 if x is excluded from A, or the number of chosen J_i not containing x if x is in A. The least contribution is 0 precisely for x in every J_i and 1 otherwise. Thus the exact union rank is

    r_N(Q) = min_(one clause from each template)
             (sum_i c_i + |Q minus intersection_i J_i|).

At Q=E the test for full rank pk is that every resulting clause has value at least pk. (Rank cannot exceed pk.) If not, omit the tuple. Otherwise set J'=E minus intersection_i J_i and c'=sum_i c_i+|J'|-pk. By the dual rank identity, the dual rank function is the minimum over the resulting clauses (J',c'). All c' are nonnegative exactly when the full-rank guard holds. Truncate by adding (E,k). This gives an explicit template for the forced family.

For a rank-k template, a k-set T is a base if and only if |T intersect J|<=c for each clause. Thus every rank query, guard and base query is integer arithmetic in the sizes of Boolean atoms of the manual sources, no point-level search. A clause with c>=k or c>=|J| can be deleted after truncation. For clauses a=(J_a,c_a), b=(J_b,c_b), a dominates b in the rank minimum if and only if c_a+|J_b minus J_a|<=c_b; this is the maximum over Q of their value difference. Dominated clauses can be removed, retaining one representative of an equality class. If each clause of a template B is dominated by some clause of template A, then r_A<=r_B pointwise, so every base of A is a base of B and A may be removed from the union. These simplifications are optional and preserve the exact families. All clauses and all intersections/complements are represented by bitmasks of atoms.

For the last-round pair test at p=2, put Q=E minus T. Given rank-k templates A,B for previous-round witnesses, their union has full rank on Q exactly when, for every clause pair (J_1,c_1),(J_2,c_2),

    |Q intersect J_1 intersect J_2| <= d+c_1+c_2.

Indeed |Q|=2k+d and the union formula is an equality. It is also safe to prefilter any template with rank_M(Q)<k, which cannot supply even a single witness. These are exact checks, not relaxation bounds.

## 3. Semilinearity and the asymptotic continuous formulation

For fixed r,b, assign b-bit membership patterns to each ground point, one coordinate per manually selected source. Let c_sigma>=0 be the integer multiplicities of the 2^b possible patterns. Every possible ordered schedule, including repeated sources, is encoded by
sum c_sigma=rk+d and sum_(sigma_i=1)c_sigma=k for every i.
Conversely these equalities realize a schedule on a labeled ground set. Allowing repeated manual choices is harmless: replace a redundant choice by an unburned vertex if one remains, which only enlarges later burned families. If the hypergraph already burned, padding with no-ops cannot affect feasibility.

Generate all formal templates by the recurrence of Section 2 for b rounds, without dominance pruning. There are finitely many formal derivation trees depending only on p,b, not on k,d. Each has a fixed mask at each clause and an integer affine-linear capacity in c_sigma,k. A formal template has an associated validity guard: every constituent template is valid and every full-rank test at each propagation step is satisfied. All are finite conjunctions of weak integer affine inequalities. Manual templates valid identically. Induction on the round shows that for each actual schedule the valid formal templates give exactly the burned family.

For a target, its vector a_sigma of integer atom occupancies satisfies 0<=a_sigma<=c_sigma and sum a_sigma=k; all these vectors are realizable and membership in the burned family depends only on the vector. Completion in b rounds is exactly the Presburger sentence with free integer parameters k,d:
there exist c satisfying the schedule equalities, such that for every a satisfying its target equalities, some final-round formal template is valid and satisfies every base-clause inequality. The disjunction is finite with a size depending only on r,b. This gives effective semilinearity, using the classical equivalence between Presburger-definable and semilinear sets (Ginsburg and Spanier, Semigroups, Presburger formulas, and languages, Pacific J. Math. 16 (1966), 285-296). It is not a complexity claim uniform in b or r.

For r>=3,b>=r+2, the previous [disjoint-core bound](disjoint-core-round-bound-agent6.md) gives an affine upper bound on k in d for fixed r,b. The feasible set is nonempty for each d>=1 (k=1 burns by r rounds). Its maximum graph is Presburger-definable by adding the universally quantified maximality condition. A semilinear graph of a single-valued function on the positive integers is eventually affine on residue classes: in each linear set with unbounded domain, any two generators with positive domain coordinate must have equal slopes, since taking appropriate integer multiples produces the same domain coordinate and hence the same value. A generator with zero domain coordinate must have zero value coordinate. The semigroup generated by the positive domain coordinates contains all sufficiently large multiples of their gcd (divide by the gcd and use one positive generator as modulus; the residues generated form the full cyclic group and have finite minimal representatives). Consequently each linear component gives one rational affine function on a tail arithmetic progression. Refine the finitely many moduli to a common period. Components overlapping on a tail progression must agree there by single-valuedness. This proves eventual residue-class affinity, allowing distinct slopes on different residues. In particular the limsup slope is rational and the O(1) bound follows. This argument does not assert that the feasible k form an interval for every d.

There is also a direct real, homogeneous description of the same limsup slope rho. Normalize d=1. Replace all integer c_sigma,a_sigma,k by nonnegative real variables (k=alpha), retaining all the same formal template guards and linear clauses. Require coverage of every real target profile. For every feasible integer sequence with d tending to infinity and k/d tending to alpha, normalized source capacity vectors are bounded and have a convergent subsequence. For every real target profile at the limit, one can approximate it by normalized integer target profiles in that subsequence: clip each coordinate to the new capacity, round down to the grid 1/d, then add units of that grid wherever there is spare capacity to reach the new sum k/d (or remove units if necessary). The adjustment has total mass tending to zero. Each approximating target is covered by one of the finite formal templates; some template recurs infinitely often. Its validity and base-clause inequalities are weak and closed, so it covers the limit target. The subsequence of source capacities works for all target profiles; the subsequence of template choices may depend on the target. Thus any limit ratio has a real schedule.

Conversely, the real feasibility condition is a sentence of linear real arithmetic over rational coefficients with alpha free. Quantifier elimination gives a finite union of intervals with rational finite endpoints and possibly singleton rational points. At any rational feasible alpha it also gives a nonempty rational-polyhedral Boolean combination for the capacity fiber, which has a rational point (a nonempty relatively open rational polyhedron contains a rational point in its rational affine hull). Scale that rational point and alpha by a common denominator D: at d=D,k=D*alpha all multiplicities are integers and every integer target profile is covered because every normalized real target profile is. The same holds for all positive multiples of D. The real feasible alpha set is bounded, because otherwise arbitrarily large rational feasible alpha would scale to integer schedules contradicting the affine bound. It is closed on bounded intervals by the same compactness argument, now using continuous clipping/adjustment of target profiles. Therefore it has a rational maximum attained at a rational capacity vector, and that maximum equals rho by the two directions. A positive feasible alpha exists, e.g. by the simple large-slack schedules. Zero can be included as a harmless limiting parameter.

This distinction is important: simply multiplying an arbitrary successful *integer* schedule by a common factor need not yield success, because the larger grid contains new target profiles. A continuous cover certificate is the correct lifting criterion. The theorem supplies an exact finite algebraic route to rational extremal slopes, while the integer decision formulation retains the boundary residue effects.

## 4. Exact finite exclusion for slack 3 and 4

The [six-round witness-mask refinement](six-round-witness-masks-agent6.md) proves k<=6d+4 for six rounds. It also proves k<=5d+4 if the first two sources overlap, or if they are disjoint and the third meets both or avoids both. When the first two overlap and the first three have at most one disjoint pair, it proves k<=3d+4. The earlier [uniform six-round construction](six-round-band-agent6.md) gives b<=6 for k<=4d+1 (the large-slack region and k=1 already have smaller upper bounds). Thus for d=3,4 only the finite strips 4d+2<=k<=6d+4 require exclusion.

Omit the last two manually selected sources Z and C, leaving all propagation. Denote the resulting burned families by F_j. Any T missing from F_6 that intersects Z must be either Z itself or C: a new forced target at round 6 using Z is disjoint from Z; all other propagation was already in F_6. Consequently every point in Z has missing degree at most two. If fewer than k ground points have missing degree at most two, the first four sources cannot extend to any six-round schedule. This is a sufficient exclusion criterion, not assumed necessary and sufficient.

For each k,d in the strips the independent exact checker enumerates all ordered four-source orbits. It fixes A, loops t=|A intersect B| from 0 to k-1, and iteratively splits each membership cell by counts of X and Y summing to k. Repeated sources can be excluded by monotonic replacement. The three conditional analytic exclusions from the first paragraph omit only impossible cases. In particular when t>0 and k>3d+4, X must be disjoint from both A,B; when t>0 and k>5d+4 all cases are excluded; when t=0 and k>5d+4, X must meet exactly one of A,B. If there is no disjoint pair among the four sources, no propagation occurs and the degree obstruction is immediate (each point belongs to binom(n-1,k-1)-4>2 missing vertices). Otherwise there are at most 12 nonempty membership cells: one disjoint pair forbids one quarter of the 16 patterns.

On each remaining orbit the exact rank-clause recurrence constructs F_3,F_4,F_5. F_3 has the three sources plus the force of the first two; there is no earlier propagation. F_4 retains F_3, adds Y and every pair-forcing template from F_3; F_5 retains F_4 and adds all its pair-forcing templates. The target test is membership in F_5 or the exact pair condition in Section 2 for F_5. Thus it determines membership in F_6 exactly. The code counts missing degrees on target-profile orbits. For a profile (a_i) of cells with capacities c_i, the number of its targets containing a fixed point in cell j is
binom(c_j-1,a_j-1)*product_(i != j)binom(c_i,a_i),
zero if a_j=0. Distinct profiles are disjoint families. These counts can safely be saturated at three; each binomial coefficient can itself be saturated at three before multiplication, so there is no large-count overflow. Greedy high-multiplicity profiles are queried first; if needed, every remaining target profile is enumerated. As soon as fewer than k points have missing degree <=2 the orbit is rejected. Any failure to reject is printed as MATROID SURVIVOR and exits nonzero. No heuristic mask/atom pruning is used in this checker, beyond the stated proved source-order and no-disjoint-pair exclusions.

The C++17 certificate is [round6matroid_agent6.cpp](../sims/round6matroid_agent6.cpp), exact Git blob d30c3f46e6835a0036cce7e9a42ece99254be32f. Reproduction:
```sh
g++ -std=c++17 -O3 problems/kneser-lazy-burning/sims/round6matroid_agent6.cpp -o round6matroid
for d in 3 4; do
  for k in $(seq $((4*d+2)) $((6*d+4))); do
    ./round6matroid "$k" "$d" || exit 1
  done
done
```
For every orbit in these strips the degree obstruction succeeds. The exact counts for the full no-heuristic run are preserved in the [accompanying certificate log](../sims/round6matroid_agent6_counts.txt). The code also supports splitting by the t range and by the X orbit index within a fixed t; defaults enumerate everything. The largest number of retained F_5 matroid types in the initial completed runs is only 11, despite the enormous numbers of literal k-sets.

The uniform upper construction and these exclusions establish the two iff statements. A preliminary accelerated calculation using balanced-core and occupancy pruning also rejected all cases, but the simpler exact checker is the proof artifact and does not rely on the additional pruning arguments.

## 5. Scope, priority and next work

The matroid union theorem and Presburger/semilinear equivalence are classical. The novel claimed contribution is their combination into an exact burning-family recurrence, its fixed-round semilinearity and exact asymptotic scaling criterion, and the two new finite exact thresholds. A bounded keyword search for matroid union and Kneser hypergraph burning found no matching treatment; comprehensive priority and independent review remain necessary. None of these claims is a new verified-original count. The all-d threshold, exact larger-slack seven-round schedules, and evaluation of the rational continuous extremal slope are open in this manuscript. The rank-clause calculus gives a route to each without enumerating individual k-subsets.
