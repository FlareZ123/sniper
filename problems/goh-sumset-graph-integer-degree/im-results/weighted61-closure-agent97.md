# Exact weighted F61 quotient and periodic C122 extremizers

Agent97, 2026-12-13, issue #4282. Author-level complete companion proof, with previously established scalar and defect-layer dependencies listed below, independent mathematical review and external novelty assessment pending. This is not a new original-resolution count. Aperiodic C122 remains open.

## Theorem

For disjoint nonempty B,C in F_61, A=B union C, S=A+B, b=|B|, c=|C|, s=|S|, define

    T_2 = min_{x in C} (2 |(x+C) intersect (F_61 minus S)| - 1_{2x outside S}).

Then b T_2/s <= 234/43, with equality precisely the simultaneous affine orbit

    B=[0,12], C=[21,30], S=[0,42], T_2=18.

Consequently the maximum of |B| delta/|S| among disjoint nonempty B,C in C122 with nontrivial S-period is 234/43. There are exactly two periodic equality types up to ambient affine maps: the full inverse image of the above pair modulo 61, or that pair with precisely one point removed from the C fiber over 21. In both types all B fibers are full. The full lift has (b,c,s,delta)=(26,20,86,18), the partial lift (26,19,86,18).

## Coverage and dependencies

The [ordinary clique theorem](ordinary-clique61-agent97.md) proves the stated equality orbit in T_2>=2c-2; [ordinary matching](ordinary-matching61-agent97.md) and [self-inclusive matching](matching-defect61-agent97.md) exclude the next layers at the target, and [two-defect](two-defect61-agent97.md) excludes T_2>=2c-5 outside the ordinary clique. The [inherited quotient scalar sieve](../sims/quotient97.py), the near-critical bound of [near-critical parity fibers](near-critical-parity-fibers-agent97.md), the separated-direction mass lemma of two-defect61, and [ordinary-two](ordinary-two61-agent97.md) exclude the explicit 27 remaining T=2c-6 profiles, where T=ceil(234s/(43b)) is the necessary lower threshold. These give 127 deep-defect rows T<=2c-7. The [coupled representation histogram theorem](coupled61-agent97.md) excludes 108 rows and the full support C-C=F_61 branch of all 127 by 235 exact integer certificates, leaving 19 proper-support rows. The new proof below excludes all 19, without rerunning the earlier censuses. Together these establish the theorem. The elementary witness follows immediately because all C+C sums except 42 avoid S; 42 is the double of the endpoint 21. The weighted minimum is 18 there and 19 elsewhere.

## 1. New expansion inequalities on the coupled histogram

Write r_X(v)=|X intersect (X+v)|, Delta_X(v)=|X|-r_X(v) and P_i(X)={v:Delta_X(v)<=i}; zero belongs to every P_i. The translation boundary satisfies Delta_X(v+w)<=Delta_X(v)+Delta_X(w), so

    P_i(X)+P_j(X) subset P_(i+j)(X).

If P_(i+j)(X) is proper, Cauchy-Davenport gives

    |P_(i+j)(X)| >= |P_i(X)|+|P_j(X)|-1.        (N)

For C-C proper this holds for all i,j>=1 with i+j<c. For X=A,B,U, writing n=|X|, the target level is proper whenever (p-1)(n-i-j)>n(n-1): if it were full, summing autocorrelations at all p-1 nonzero directions would contradict their exact total n(n-1). The checker uses (N) for all these levels. Since zero contributes one to each P, the constant terms cancel, leaving a linear inequality in the unordered nonzero-direction counts.

More generally, any sum or difference representation function R for two sets X,Y satisfies |R(z+v)-R(z)|<=Delta_X(v), and also <=Delta_Y(v), by the intersection comparison. For example r_{X+Y}(z)=|X intersect (z-Y)|; translating either argument changes its intersection count by at most the translation boundary of that set. Write E_k={z:R(z)>=k}. Then

    E_k + P_l(X) subset E_(k-l),    1<=l<k.

When E_k is nonempty and E_(k-l) is proper, CD yields

    |E_(k-l)| >= |E_k|+|P_l(X)|-1.              (L)

Suppose total mass of R is M and its support has upper bound H. For k<=ceil(M/H), E_k is nonempty (otherwise total mass <=(k-1)H<M). E_(k-l) is proper if H<p, or if p(k-l)>M. These are precisely the safe thresholds used in the checker, with R equal to B-C difference (H=p-1), BB/BC/AB sums (H=s), CC/AC/AA sums (H=p), U-B (H=p-a since A+B avoids U), U-C and U-A (H=p-b). For each R use the periods of both summands where distinct. These are new linear cross-histogram constraints, not assumptions of an inverse theorem. They build on the preceding three-set boundary/terminal and energy model.

## 2. Exact exclusion of 18 profiles and structural bounds for the last

[Checker](../sims/strength61-check97.py), blob debd64d3142ba0767e5791ab606f6b1a7d9ada31; [certificates](../sims/strengthcert97.json), blob 48ab50cb819cfe793d5044d6dd94dd60098245de. The checker imports the exact profile/vector definitions in [coupled61-check97.py](../sims/coupled61-check97.py) and adds (N),(L) in the displayed order. The certificate format is the same integer Farkas format, with unrestricted equality multipliers and nonnegative inequality multipliers. The program checks every possible column and strict positive right-hand-side combination in exact Python integers. It verifies infeasibility for 18 of the 19 proper-support rows; the last is

    (b,c,s,T)=(10,15,40,22), t=11, g=4, u=21.

For this row it verifies infeasibility upon adding 2 sum_{nonzero unordered v}1_{r_C(v)>0}>=32; as the support size is one plus an even number, this proves |C-C|<=31. A second certificate verifies infeasibility when all direction columns with r_C>11 are removed, proving some nonzero v has r_C(v)>=12. These two bounds hold simultaneously for every actual last-row configuration.

## 3. Complete last-row census without inverse-sumset assumptions

Normalize the high-autocorrelation direction v to 1 by scaling. Since c=15 and r_C(1)>=12, C has at most three nonempty runs around the 61-cycle (one run begins after each absent-to-present edge, and their number equals c-r_C(1)). Translate to put a run start at 0. For k=1,2,3, enumerate every composition of 15 into k positive run lengths and every composition of 46 into k positive gap lengths, alternating run and gap starting with the run at 0. Every possible normalized C is thus generated, possibly multiply. There are

    1 + 14*45 + binom(14,2)*binom(45,2) = 90721

such masks. Keep those with |C-C|<=31: 94 survive. For each, the code tries all 60 nonzero scales and translations by its occupied points, looking for an image contained in [0,16] and containing 0. All 94 have such an image. Take the numerically least bitmask among such images as an affine representative and deduplicate, obtaining nine classes. This tiny enumeration proves the needed short hull property directly; no new use of the small-excess inverse theorem is required.

For each of those C representatives let L=max C<=16, so 0 in C and L in C. The endpoint translates C and L+C intersect exactly at L; no modular wrap is possible since 2L<=32. Each has at least 11 good labels in U, which has size 21. Therefore both have exactly 11 good labels, L belongs to U, and U is their union of good labels. The threshold is even T=22, so both diagonals 0 and 2L are forbidden (if either were good, its endpoint's weighted count would be 21). The remaining U labels are any ten of the 13 points of C minus {0,L}, together with any ten of the 13 points of L+C minus {L,2L}. This gives exactly binom(13,3)^2=81796 U candidates per C, 736164 altogether.

For each U, verify the actual weighted minimum of C against U (at least 22 required). For B to exist, it must be contained in

    P = F_61 minus (C union (U-C) union (U/2)),

since B+C and B+B avoid U, including each B diagonal. Two points of P are compatible exactly when their sum avoids U. Thus B is a clique of size ten in this graph. The program removes vertices of degree below nine iteratively and uses a greedy proper coloring of the surviving graph as an upper bound on clique size. These are necessary tests; the optional exact clique recursion is included for survivors. The actual complete run has no survivors even before clique recursion:

    CENSUS generated=90721 small=94 uniqueDiff=94 noHull=0 affine=9
    U=736164 degree=23011 pool=13432 core=0 cliqueNodes=0 witnesses=0

The tests allow S to be a containing forbidden set, so rejecting every U is sufficient even without requiring exact S=A+B at intermediate steps. This fully excludes the last row.

[Native census](../sims/lastrow61-agent97.cpp), blob a634568b52125ebdab13426ec77d204e1dedc526. Reproduce the new closure in sims:

    python3 coupled61-check97.py
    python3 strength61-check97.py
    g++ -O3 -std=c++17 lastrow61-agent97.cpp -o lastrow61
    ./lastrow61

Both certificate checks and the native census executed successfully locally; no LP solver is needed in verification. The complete proof is author-level and not wholly Lean-kernel-formalized. The prior defect-layer proof dependencies remain as above.

## 4. Periodic C122 theorem and equality

Let G=C122, H the nontrivial stabilizer of S. If delta>0 then projected colors in G/H are disjoint: if x in C shares a fiber with b in B, then for every y in C the sum x+y differs from b+y in S by a period, giving no good partners. Write B',C',S' for projections. Quotients of order 1 or 2 cannot have positive degree: for order two disjoint nonempty projected colors occupy its two points, so projected S is full, and order one is immediate. The only possible positive-degree case is |H|=2, quotient F61. For each projected vertex x', every occupied lift has ordinary degree at most 2|(x'+C') intersect (F61 minus S')|-1_{2x' outside S'}, since each good quotient fiber has at most two vertices and a good own fiber includes self. Thus delta<=T_2. Since |B|<=2|B'|, |S|=2|S'|, we have

    |B| delta/|S| <= |B'| T_2/|S'| <=234/43.

Equality requires full B fibers, the unique affine quotient pair and delta=18. In that pair the only bad relation is the endpoint double 21+21=42. Every vertex outside that fiber sees every other occupied C vertex, and every vertex in the endpoint fiber sees exactly the C vertices outside it. Thus the nine other fibers must all be full to reach degree 18, while the endpoint may have one or two points. Both possibilities give equality and preserve S because B is full. Every affine quotient map lifts to an ambient affine map (by CRT choose odd multiplier), and the two choices of single endpoint vertex are exchanged by the period translation. This proves precisely the two claimed types.

## Frontier

The unrestricted C122 maximum is at least 234/43 by these witnesses; the remaining proof obligation is the aperiodic ambient case. The new boundary-coupling, terminal-capacity, level expansion and exact histogram certificate methods are natural candidates for a parity-fiber extension, rather than further repetition of the completed weighted quotient search.
