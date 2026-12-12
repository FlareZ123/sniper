# BGGH at every exponent-dividing-49 group: affine interval and cyclic-kernel slice extraction

Agent 4, 2026-12-12. **Complete author-level subclass theorem**, conditional only on the explicit preceding repository theorems below and standard additive results. Independent nonauthor review and scoped external priority remain pending. This does not resolve the unrestricted original conjecture.

**Theorem.** Let G be any finite abelian group of exponent dividing 49 and let S be a subset of G not containing zero. If its subset-sum support (including the empty sum) is aperiodic, then
\[
 |\Sigma(S)|\ge F(m):=1+\lfloor(m+1)^2/4\rfloor,\qquad m=|S|.
\]
Together with the previously proved prime-square cases, this lowers the all-rank prime-square threshold to p≥7. The key new devices are a full affine line extraction retaining an interval of permissible projected cardinalities; a sharp ordered-collision cap of 14 per order-seven direction; and cyclic-kernel partial fibers whose large internal restricted sums coexist with substantial residual projected support. The exact proof certificate has no residual rows.

## 1. Inputs and reduction

The original is Balandraud–Girard–Griffiths–Hamidoune, [Conjecture 1.6](https://arxiv.org/abs/1112.1929), EJC 34 (2013), 1269–1286, DOI 10.1016/j.ejc.2013.05.009. Their inequality 4|Σ(S)|≥m(m+2)+4 is exactly the integer F(m) above.

We use Kneser, Cauchy–Davenport and Dias da Silva–Hamidoune: the k-element restricted sums of n distinct points in C7 have size at least min(7,1+k(n−k)). We depend explicitly on the preceding [elementary exponent-seven theorem](exponent-seven-projective-agent75.md), [both groups of order p²](prime-square-exponent-agent113.md), and [universal quotient saturation and density](quotient-saturation-agent11.md). These are repository author-level theorems (the elementary case has independent reviews as recorded in the dossier); they are not newly proved or independently reverified here. The last theorem is crucial: it eliminates the earlier sparse branch and supplies a stronger origin-subgroup bound. We credit A113/A112's projected layer and unit-orbit Fourier methods; the new proof does not assume their p≥11 scalar estimates.

Suppose failure in the subgroup/quotient-closed exponent-dividing-49 class. Choose a counterexample of minimum cardinality m, and among ties minimum group order M. Restrict to the generated group. Write G=C49^u⊕C7^v, D=2u+v, M=7^D; the base theorems give u≥1 and D≥3. Every subcollection has aperiodic subset sums, because a period persists under Minkowski addition. Minimality applies to all smaller distinct nonzero sets and also equal-sized sets in strictly smaller groups.

By universal quotient saturation, for every nonzero subgroup P, the projection of Σ(S) onto G/P is full, and |Σ(S)|>M/2. For every proper nontrivial P of order N let a=|S∩P|. We have
\[
 F(a)<N,\quad (M/N)F(a)\le|\Sigma(S)|<F(m),\quad
 2F(m)>M,\quad F(m-1)<M.
\tag{1}
\]
The first uses hereditary aperiodicity and minimality; the last follows by deleting one term. In particular m<2√M. Define the exact integer origin cap
\[
 A(M,N,m)=\operatorname{isqrt}\left(4\min\left(N-1,\left\lfloor\frac{F(m)-1}{M/N}\right\rfloor\right)-1\right)-1 .
\tag{2}
\]
This is the largest integer satisfying the two origin inequalities in (1). For order-seven subgroups a≤3.

## 2. Unbounded-rank cutoff

Every nontrivial character χ has order r∈{7,49}. Its kernel contains fewer than m/2 points of S: otherwise m≤2a and F(m)≤F(2a)<7F(a), contrary to (1). For the fair random subset-sum law μ, with centered residues j_x modulo r, the coefficient has modulus ∏_x cos(πj_x/r), where all cosines are positive. Since −log cos t≥t²/2, by integration of tan t≥t on nonnegative t,
\[
 |\widehat\mu(\chi)|<\exp(-9m/(4\cdot49^2)).
\]
A missing point and Fourier inversion give 1≤(M−1)max_{χ≠1}|μ̂(χ)|. The density inequality 2F(m)>M yields m+1>√(2M−4). For M≥343 this implies m≥4√M/3: for x=√M≥18, 2x²−24x−45>0 (equivalently 2M−4>(4√M/3+1)²). Consequently 3·7^(D/2)/49²<log M<2D. At D=10 the left side is 21>20; the ratio of successive left sides is √7>2, so the inequality fails for every D≥10. Thus
\[
 3\le D\le9.
\tag{3}
\]
This is an unbounded analytic cutoff, not an assumed finite rank cap. The exact admissible cardinalities from (1) are respectively 26–36, 69–97, 183–259, 485–685, 1283–1814, 3395–4801, 8983–12704.

## 3. Projected layers and full affine interval extraction

For an aperiodic projected sequence support with c nonzero terms and multiplicity at most L0, partition equal-value blocks cyclically among L0 layers. Each layer has distinct nonzero terms and sizes differ by at most one. Since each layer's support is aperiodic and is in a smaller group, minimality and aperiodic Kneser give
\[
 Q(c,L_0)=1+(L_0-s)(F(q)-1)+s(F(q+1)-1),\quad c=L_0q+s,\ 0\le s<L_0.
\tag{4}
\]
Use Q(0,L0)=1; the formula is increasing in c. The same proof allows any partition into distinct layers, and later we use transpose layers (not balanced) for a known occupancy profile.

**Interval lemma.** Fix an order-seven subgroup L, its origin bin S∩L of size a, and disjoint selections from nonorigin L-cosets. In a selected bin of n points, require cardinality k to range through [k0,n−k0], with 1≤k0≤n/2. By Dias da Silva–Hamidoune each permitted restricted sumset in its affine L-coset has size at least min(7,1+k0(n−k0)). If the sum of these weights k0(n−k0) is at least 7−F(a), then for every allowed cardinality vector and every residual subset, its sum with Σ(S∩L) contains the entire corresponding affine L-coset, by Cauchy–Davenport.

In the quotient G/L we may therefore retain n−2k0 virtual copies of that selected bin's nonzero projected value, translated by k0 times that value. All unselected points outside the origin bin remain freely usable. Define effective loss b=∑2k0 over the selections; the actual selected cardinality may be greater. This is a containment in Σ(S) of full affine L-cosets indexed by a translate of the virtual residual sequence's support, not an identification of individual virtual terms with points of S.

Lift the period of this virtual projected support to P'≥L. If P'=G then Σ(S)=G, impossible. Otherwise N=|P'|; after projection modulo P' the virtual residual has aperiodic support Z and at least m−|S∩P'|−b nonzero terms (ignore losses inside P', which only help). Thus
\[
 |\Sigma(S)|\ge N |Z|\ge N Q(\max(0,m-|S\cap P'|-b),L_0).
\tag{5}
\]
Here L0 can be N always, since virtual multiplicities are obtained by decreasing the original occupancy in each L-coset. For P'=L, better known occupancy caps may be used. To justify (5), the virtual support in G/L is a union of P'/L-cosets and contains exactly |Z| such cosets; all their L-cosets lie in Σ(S) after the fixed translate. A bound reaching T=min(M,F(m)) contradicts failure (if T=M it contradicts aperiodicity).

### Universal affine line occupancy and origin-aware refinement

First assume a nonorigin L-coset contains five points. Select exactly five. If a≤1 choose k0=2, with weight6 and loss4. If a≥2 choose k0=1, with weight4 and loss2. These weights suffice by F(a). For P'=L use L0=7, and for P'>L use L0=N with origin cap (2). The exact structural checker verifies (5)≥T in every row (3),(1), for each possible a. Hence every affine line coset has occupancy at most four.

Next define cap(a)=(4,4,3,2) for a=0,1,2,3. If a nonorigin bin exceeds cap(a), select n=cap(a)+1 and the smallest k0 with k0(n−k0)≥7−F(a). For P'=L use the just-proved bound L0=4, and for P'>L use N. The corresponding exact comparisons (5) again all pass. Therefore each nonorigin L-coset has occupancy≤cap(a).

### Strong directional weight bound

For every order-seven L write n_i=|S∩(v_i+L)| over all affine L-cosets, including origin, and w(n)=floor(n²/4). We claim
\[
 W_L=\sum_i w(n_i)\le5 .
\tag{6}
\]
If W_L≥6, the total outside weight is at least 6−w(a)≥7−F(a). Select full bins until the remaining deficit can be supplied by a smallest sub-bin, choosing its middle cardinality. A bin with positive weight uses at most twice that weight in points; for a final deficit d≥1 the minimum n with w(n)≥d satisfies n≤2d. The effective loss, even without intervals, is at most 2(7−F(a)). For P'=L use cap(a), and otherwise N, in (5).

The exact checker verifies this bound directly except a few D=3 rows. For these it enumerates every possible occupancy count tuple (n1,n2,n3,n4), where n_j counts nonorigin bins of size j, satisfying ∑j n_j=m−a, allowed cap(a), and w(a)+∑n_j w(j)≥6. This is exhaustive even without constraining the number of bins to the quotient order, which only enlarges the checked family. It tries choices of whole bins: size4 with cardinality interval 1..3 gives weight3, loss2, residual multiplicity2; size4 with fixed cardinality2 gives weight4, loss4, residual0; size3 with interval1..2 gives weight2, loss2, residual1; size2 with fixed cardinality1 gives weight1, loss2, residual0. Choose enough such bins to reach 7−F(a), and evaluate (5) with the actual largest virtual residual bin for P'=L and N otherwise. All 4,074 fallback profiles have at least one successful choice. This proves (6) in every candidate group.

In particular deleting at most five points makes S injective modulo any given order-seven L, since ∑(n_i−1)_+≤W_L. The ordered pair count with nonzero difference in L is at most **14**: every n_i≤4, so n_i(n_i−1)≤3w(n_i); the total is even and at most15.

## 4. General Fourier collision and packing bounds

For a nontrivial χ of order r, put H=kerχ, K=G[7], h=|H∩K|, and let n_j count S by χ-residue. Each fiber splits into M/(rh) cosets of H∩K. By Cauchy–Schwarz, the ordered distinct-pair count with difference in H∩K is at least (rh/M)∑n_j²−m. The nonzero elements of H∩K are partitioned by its (h−1)/6 order-seven lines; (6) bounds this count above by 14(h−1)/6. Hence
\[
 \sum_j n_j^2\le A_0:=\frac{M}{rh}\left(m+\frac{14(h-1)}6\right).
\tag{7}
\]
The number is an integer for every character type below.

Let c_j be any nonnegative integer symmetric residue costs with c_0=0. For U≥0, weights max(0,U−c_j) give
\[
 \sum c_j n_j \ge mU-\sqrt{A_0\sum_j \max(0,U-c_j)^2}.
\tag{8}
\]
The script uses the exact integer ceiling of this lower bound, namely mU−isqrt(A_0∑weights²). It tests endpoints and integer points near the stationary point on each sorted-cost interval. If k active costs have sum s and sum of squares t, a stationary candidate is (s+√(m²(kt−s²)/(A_0k−m²)))/k when A_0k>m². No optimality claim is necessary: every tested U is itself a valid witness to (8). If A_0r<m² no such profile exists.

Also choose an order-seven line in H (exists since D≥3 and r≤49). After deleting ≤5 points, injectivity modulo that line gives capacity C=M/(7r) per χ-residue, so ∑max(0,n_j−C)≤5. We have n_0≤A(M,M/r,m). To lower-bound cost, allow the largest possible zero occupancy min(A,C+5,m), then place at most the remaining excess budget in the cheapest nonzero residue and fill the remaining positions at capacity C in increasing cost order. This is a relaxation: raising zero occupancy cannot increase this optimistic minimum (it either removes a paid ordinary slot or consumes one excess slot, also removing its cost); all excess nonzero slots may be priced at the cheapest nonzero cost. The resulting integer lower bound is pack_floor. Both (7),(8) and this packing argument apply to single or summed unit-multiple costs.

## 5. New cyclic-kernel interval-slice bound

The remaining difficult character type has cyclic kernel H=C49. This occurs in order 343 for an order-seven character with h=7, and in C49² for an order-49 character with h=7. Indeed H has order49 and |H∩K|=7, so it cannot be elementary abelian. Let L be the unique order-seven subgroup of H and a=|S∩H|. Keep all origin terms A0=S∩H. Outside H, delete exactly five points so that the retained representatives R are injective modulo L. This is possible by (6); if fewer deletions suffice, discard extra arbitrarily. All admissible rows have m−a≥5. Thus n=|R|=m−a−5 and each nonzero H-coset has at most seven representatives.

Sort their positive occupancy counts r_1≥r_2≥...≥r_b, with each≤7. Fix any k≤b such that the selected top k bins have r_i≥2. In each selected bin require its chosen cardinality to range through 1..r_i−1. For each fixed allowed cardinality, the projected restricted sums within H/L have at least r_i values: the representatives have distinct images modulo L, and 1+j(r_i−j)≥r_i for 1≤j≤r_i−1, r_i≤7. The original slice within an affine H-coset also has at least r_i values.

Put g=∑_{i≤k}(r_i−1). For any fixed choice of these cardinalities, let X be the sum of the corresponding slices with Σ(A0), translating into H as needed. If X is aperiodic, Kneser and minimality give |X|≥F(a)+g. If its period is H, |X|=49. If its period is L, the projection of Σ(A0) in H/L has size≥min(7,1+max(0,a−3)), because at most three origin terms lie in L. Cauchy–Davenport applied with each slice's projected restricted sums then gives |X|≥7 min(7,1+max(0,a−3)+g). Thus uniformly
\[
 |X|\ge B_k:=\min(49,F(a)+g,7\min(7,1+\max(0,a-3)+g)).
\tag{9}
\]
This also holds for k=0.

For the projected support Y in G/H, retain r_i−2 virtual copies of each selected residue (cardinalities 1..r_i−1), and all r_i copies from each unselected bin. Up to a fixed translate, this is a sequence of n−2k nonzero terms. For each y∈Y choose one representing residual subset and one admissible cardinality vector. Varying all internal choices gives at least B_k distinct lifts in Σ(S). Hence
\[
 |\Sigma(S)|\ge B_k |Y|.
\tag{10}
\]
The retained interval is essential; treating each selected bin as a single fixed restricted sum would lose this quotient growth.

If |G/H|=7, repeated Cauchy–Davenport yields |Y|≥min(7,n−2k+1). If |G/H|=49, write b_l for the number of virtual residues of multiplicity≥l, l=1..7. When Y is aperiodic, use transpose layers in (4), yielding |Y|≥q_k=1+∑_l(F(b_l)−1). If Y has a nonzero proper period, it is the unique order-seven subgroup of C49; its lift has order343 and contains at most A(M,343,m) origin points of S. At least max(0,m−A(M,343,m)−5−2k) virtual terms are nonzero modulo that lift. Cauchy–Davenport in the prime quotient gives |Y| at least seven times the minimum of seven and one plus that count. If Y is full, |Y|=49. Thus in all cases for r=49
\[
 |Y|\ge Z_k:=\min(49,q_k,7(1+\max(0,m-A(M,343,m)-5-2k))).
\tag{11}
\]
For r=7 use the preceding prime-quotient bound as Z_k.

Every surviving profile must have B_k Z_k<T for every allowed k (including zero). Testing only prefixes of largest bins suffices for the contradiction certificates; no claim that prefixes optimize over all selections is needed. For any residue cost array, rearrangement gives a lower bound on the actual cost of S from a sorted profile:
\[
 5\min_{j\ne0}c_j+\sum_{i=1}^{b}r_i c_i^{\uparrow},
\tag{12}
\]
where the c_i^{↑} list all nonzero residue costs in ascending order. The five discarded terms have nonzero χ-residues, the origin costs zero. We enumerate all partitions of m−a−5 into at most r−1 parts of size≤7 for every a permitted by (2). In order343 (r=7) take the minimum (12) over profiles not contradicted by (9)–(11), for single and summed costs. In C49² (r=49) it suffices to check all profiles whose optimistic single cost is at most a threshold which excludes a maximal Fourier coefficient (defined below). The C++ recursion is exhaustive: its next part is between ceil(rem/remaining_slots) and min(previous_part,rem), the recursion stops precisely at rem=0, and a branch is pruned only if even the cheapest filling at previous_part capacity exceeds the threshold, or there are insufficient slots. All 11,427,219 surviving low-cost leaves across 29 m-rows are contradicted by a prefix test. Thus no maximal coefficient can have this cyclic kernel. This is a profile census, not enumeration of actual subsets of G.

## 6. Exact Fourier costs, required mass, and orbit envelope

Let scale S0=10^8. For r=7,49 and centered j, the script computes integer c_j with
\[
 0\le c_j/S_0\le -2\log \cos(\pi j/r).
\tag{13}
\]
For reproducibility, π0=314159/100000<π is checked using Machin's identity and rational alternating arctan series. Set x=π0|j|/r and y=∑_{k=0}^6(-1)^k x^(2k)/(2k)!. The alternating cosine tail gives y≥cos(x)≥cos(πj/r)>0, and the script checks y≤1. For z=(1−y)/(1+y), the identity −2log y=4∑_{k≥0} z^(2k+1)/(2k+1) gives a positive-series lower bound. Floor z at scale 10^16, floor each subsequent odd-power update, take 150 terms rounded downward and scale down to S0. This proves (13) with no floating arithmetic. Let C(χ)=∑c_(j_x); then |μ̂(χ)|²≤exp(−C(χ)/S0). For χ and unit tχ the summed costs c_j+c_(tj) yield the same bounds on C(χ)+C(tχ).

Put d=min(F(m)−1,M−1), an upper bound on the support. Missing-point inversion gives max_{χ≠1}|μ̂(χ)|²≥1/(M−1)². Parseval and Cauchy–Schwarz give
\[
 \sum_{\chi\ne1}|\widehat\mu(\chi)|^2\ge (M-d)/d,\qquad
 \max_{\chi\ne1}|\widehat\mu(\chi)|^2\ge (M-d)/(d(M-1)).
\tag{14}
\]
For the rank-two profile threshold use the first integer k∈[1,16] for which the exact upper bound on exp(−k) is strictly below either maximum lower bound in (14). This is sufficient: the profiles of cost≤kS0 all contradict (10), and a cost>kS0 also precludes maximality. The exact checker verifies such k exists for every relevant row.

Write K0=|G[7]|=7^(u+v). All nontrivial cyclic character subgroups are classified by (r,h,count):
\[
 (7,K_0,(7^u-1)/6),\quad
 (7,K_0/7,(K_0-7^u)/6),\quad
 (49,K_0/7,(M-K_0)/42).
\tag{15}
\]
Indeed order-seven characters trivial on G[7] factor through G/G[7] of order7^u; other order-seven characters restrict nontrivially. Order-49 characters also restrict nontrivially, as χ(7x) has order seven for a primitive χ(x). Divide character counts by φ(r)=6 or42. Zero-count types are omitted.

The exact checker first uses the maximum-coefficient bound (14) with the individual cost floor L_b=max of all applicable bounds (8),(12), packing. If that does not contradict all types, it bounds their total mass. For a cyclic orbit choose a generator χ of least cost x≥L_b, and use one positive unit t per pair ±t. Let P_t be a lower bound on C(χ)+C(tχ), from the same weighted/packing/profile methods and 2L_b. Then C(tχ)≥max(x,P_t−x) and the orbit squared mass is bounded by
\[
 2\sum_{1\le t\le(r-1)/2,\ (t,r)=1}
       \exp(-\max(x,P_t-x)/S_0).
\tag{16}
\]
On each interval separated by P_t/2, this is a sum of exponentials of affine functions, hence convex. On the final ray it decreases. The maximum over x≥L_b is attained at L_b or a breakpoint P_t/2≥L_b; doubled integer arguments evaluate every such point. Summing the upper bounds times the counts (15) must be at least (14), independent of dependencies between orbits.

All exponentials are bounded upward by integer arithmetic: for y≥0 round down to q/10000, cap q≤10^6, and use e^(-q/(10000·2^16))≤1−q/(10000·2^16)+(q/(10000·2^16))²/2. At scale V=10^36 take the ceiling and repeatedly square with upward rounding 16 times. This gives an upper bound on V exp(−y). Convexity is applied to the underlying exponential expression before rounding, not to the integer approximation.

## 7. Exact replay, completeness and scope

Run with Python assertions enabled and a C++17 compiler:

    python sims/exponent49_agent4.py

The Python driver uses only standard-library integers/Fractions; it compiles the adjacent C++ source in a temporary directory, feeds it the exactly derived sorted costs and thresholds, and checks all 29 returned rows and total. Exact source blobs:
- [Python driver](../sims/exponent49_agent4.py) 82d4305bdc309e124810c17ba992b00295f655cd
- [C++ cyclic-profile certificate](../sims/exponent49_cyclic_agent4.cpp) ba9c8718fe7927c8d3c8cb95a58036080820a1c3
- [Lean supporting scalar lemmas](../sims/Exponent49Agent4.lean) 3354c9176691265137cf0e6f0ddb6bb16528f6d1

Local replay 2026-12-12:
    structural rows by D: [(3, 11), (4, 29), (5, 77), (6, 201), (7, 532), (8, 1407), (9, 3722)] small fallback profiles: 4074
    cyclic-kernel rank-two profiles: 11427219 rows: 29 survivors: 0
    Fourier rows by D: [(3, 11), (4, 58), (5, 154), (6, 603), (7, 1596), (8, 5628), (9, 14888)] methods: {'orbit': 44, 'maximum': 22894}
    PASS: no exponent-49 residual rows

There are 5,979 admissible order/cardinality rows, each checked for every possible origin size in the structural stages; 22,938 rank/cardinality rows after enumerating every u=1..floor(D/2), v=D−2u. Every row is excluded either by maximum-character comparison (22,894) or complete orbit mass (44). The rank cutoff is analytic and covers all omitted larger ranks; the base inputs cover D≤2 and elementary groups. All code comparisons are exact. Eleven Lean 4.36.0-rc2 declarations compile with --error=hasSorry -DwarningAsError=true (five axiom-free, six using only propext and Quot.sound). This is supporting scalar verification, not an end-to-end formalization of the additive/Fourier arguments or the finite C++ enumeration.

The new slice extraction is also potentially useful for the remaining exponent25 and higher prime powers: the strong product bound retains virtual projection length rather than spending all points on pair differences. The unrestricted conjecture and the remaining unproved composite exponents are still open. No original-solution count increment. Independent reviewers should especially check the full affine interval lemma, its lifted periods, the cyclic H=C49 partial-slice lemma including periodic internal support, and exact low-cost profile completeness. External priority has not been comprehensively cleared.
