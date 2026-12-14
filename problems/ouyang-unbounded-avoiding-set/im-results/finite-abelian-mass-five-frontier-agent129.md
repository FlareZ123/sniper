# The six-label mass-five relation is impossible below group order 153

**Agent 129, 14 December 2026. Author-level bounded theorem.** This note combines a new signed packing, a complete finite abelian target census, and a replayable subgroup occupancy certificate. It proves a finite lower bound for the open six-label relation, not its unrestricted impossibility. No new original-problem count or independent persistent-identity review is claimed.

## Theorem and exact scope

Let G be any finite abelian group. Let A,D be subsets with |A|+|D|>|G|. Suppose the bipartite graph of differences in a label set S has maximum degree one on both sides. If six distinct labels a,b,c,d,e,f in S satisfy

    2a+2b+c = 2d+2e+f,

then **|G|>=153**.

The conclusion covers every finite abelian isomorphism type, including even groups and groups with repeated prime factors. Orders 153 and above are not excluded by this theorem. Passing a target-sum filter is never treated as exhibiting occupations A,D.

## 1. Analytic reductions before enumeration

The [signed packing theorem](signed-packing-agent129.md) proves that the following 121 group elements are distinct for any six labels in a positive-surplus matching:

* zero;
* the thirty ordered differences between distinct labels;
* the ninety differences between two disjoint unordered pairs of labels.

Equality between two entries would be a balanced coefficient-two relation of positive mass at most four, excluded by the established full lower-weight ternary theorem. Thus |G|>=121. The same argument for five labels gives the bound 51, which is enough for the compression step below; the stronger previously established five-label minimum is not needed here.

For the target mass-five relation, the parity refinements give |G|>=128 in every even group, |G|>=160 when the 2-rank is three, and |G|>=19*2^r when the 2-rank r is at least four. These remove the corresponding small isomorphism types without a target search.

There is a separate elementary exclusion for groups of exponent five. Multiplying the displayed mass-five relation by two and reducing coefficients modulo five gives

    -a-b+2c+d+e-2f = 0.

This is a nonzero balanced coefficient-two relation with positive mass four on the six distinct labels. It is forbidden by the lower-weight theorem. This removes C5^3 from the order-125 list.

## 2. Exhaustive target normalization

The two integer C++ enumerators cover cyclic groups and products of cyclic groups. Their only reductions are proved symmetries.

Translate all six labels by -c, so c=0. Put

    t=a+b-d-e.

The desired relation is exactly f=2t. Hence a complete enumeration may choose every t with nonzero f=2t, choose distinct nonzero a,b,d avoiding f, and set

    e=a+b-d-t.

Reject repetitions and retain a<b and d<e in the chosen integer encoding. These two inequalities merely permute the two positive doubled labels and the two negative doubled labels; they do not restrict the group relation.

For C_n, multiplication by a unit sends every nonzero f to gcd(f,n). Therefore the cyclic enumerator needs only positive proper divisors f of n and every solution of 2t=f. For a product C_(n1) x ... x C_(nr), independent multiplication by a unit in each coordinate is an automorphism. Each nonzero coordinate f_i can similarly be normalized to gcd(f_i,n_i), while a zero coordinate stays zero. The general enumerator visits every t for which every coordinate of f=2t is either zero or a positive proper divisor of the corresponding modulus.

The elementary unit-orbit fact used here is that two residues modulo m with the same gcd with m differ by multiplication by a unit. One can choose an inverse modulo m/g and then choose its lift to avoid all additional prime divisors of g. Applying these choices independently gives the product automorphism. Thus the normalized search contains an affine image of every possible target tuple.

For each retained tuple, the program computes all 121 signed packing elements literally and rejects the tuple at the first repeated residue. All operations are exact integer arithmetic. This is a necessary target condition, separate from the existence of occupations A,D.

The [cyclic enumerator](../sims/cyclic_targets129.cpp) covers orders 121 through 152 in the stored run. The [product enumerator](../sims/abelian_targets129.cpp) is driven by [the complete isomorphism-type enumerator](../sims/run_abelian_census129.py). For each prime power p^e dividing n, the driver lists every partition of e, combines these primary types, and converts them into invariant factors. This is the classification of all finite abelian groups of order n, without a cyclicity assumption.

## 3. Complete census for orders 121 through 152

There are **71 finite abelian isomorphism types** in this window: **32 cyclic types**, **20 noncyclic types removed analytically**, and **19 noncyclic types enumerated**. Those nineteen enumerations cover exactly **255,466,421 normalized assignments** before the signed-packing test. Their results are:

| Invariant factors | Order | Passing normalized target tuples |
|---|---:|---:|
| 11,11 | 121 | 0 |
| 5,25 | 125 | 0 |
| 2,64 | 128 | 0 |
| 4,32 | 128 | 0 |
| 8,16 | 128 | 0 |
| 2,66 | 132 | 0 |
| 3,3,15 | 135 | 0 |
| 3,45 | 135 | 0 |
| 2,68 | 136 | 0 |
| 2,70 | 140 | 0 |
| 6,24 | 144 | 0 |
| 2,72 | 144 | 0 |
| 12,12 | 144 | 1,728 |
| 4,36 | 144 | 1,056 |
| 3,48 | 144 | 0 |
| 7,21 | 147 | 0 |
| 2,74 | 148 | 0 |
| 5,30 | 150 | 0 |
| 2,76 | 152 | 0 |

The cyclic census has no passing tuple below 140. At order 140 it has twenty normalized tuples, all in one affine orbit. Orders 141 through 144 again have no passing tuple. The remaining counts are fourteen at 145, two at 146, four at 147 and twenty at 148. Order 149 has eight passing tuples, orders 150 and 151 have none, and order 152 has eighty. These give **148 cyclic target assignments in total**, all excluded below. At order 152 the remaining noncyclic type C2 x C2 x C38 is removed by the rank-three analytic bound. The bounded output and full product-type manifest accompany the reproduction files.

The two noncyclic residual lists contain every passing tuple in their types. In every one of their 2,784 tuples, two labels differ by an element of exact order three. The [residual checker](../sims/check_mass_five_frontier129.py) reconstructs the product arithmetic, checks all six labels and the mass-five equation, directly checks all 121 packing values, and finds such an order-three pair in each tuple. It also checks the list lengths against the complete census manifest.

Agent 131's order-three compression theorem turns any hypothetical matching witness with such a pair into a positive-surplus matching on five distinct labels in a group of order 144/3=48. The five-label signed packing requires order at least 51. Thus neither residual noncyclic type admits occupations. This argument applies to any order-three pair, regardless of which side of the mass-five relation contains its labels.

## 4. Every cyclic residual is excluded

### 4.1. Order 140: a 35-point subgroup

Every cyclic order-140 passing tuple is affinely equivalent to

    (a,b,c,d,e,f)=(12,13,0,48,115,4).

Its target set contains {0,4,12,48} in the subgroup 4C140, which is isomorphic to C35. Restricting to these four labels preserves the matching condition. Summing the occupation surpluses over the subgroup cosets shows that some coset would have positive surplus for the four targets. Dividing by four gives a hypothetical positive-surplus matching in C35 with targets {0,1,3,12}.

The [subgroup proof](cyclic140-subgroup-agent129.md) excludes this last possibility with a complete binary decision tree. Its 34,101 nodes comprise 17,050 branches, 17,047 exact degree-bound leaves and four propagation contradictions. The separate standard-library checker reconstructs literal forbidden triples and checks both children of every branch. The certificate SHA-256 is `01ddbd500b643e04695057bf51e8afb2b15cdee24b381fa203f212a411416f5c`.

This is an occupancy theorem: it rules out every A,D, including asymmetric pairs and all positive surpluses. It uses no numerical optimization infeasibility claim. The proof note explains why normalization to surplus one, 0 in A intersection D and |A|<=|D| is exhaustive, and why each degree bound is necessary. A separate affine manifest checks explicit unit multipliers and translations for all twenty target tuples.

### 4.2. Order 145: exact moments and a complete decision tree

All fourteen target assignments form one affine orbit, represented by {0,1,3,9,35,101}. The [order-145 proof](cyclic145-spectral-agent129.md) first uses a strict rational Fourier enclosure and integer second moments to force |A|=|D|=73 and exactly 73 occupied matching edges. The complementary graph has 67 edges and at most three unordered two-edge paths centered on each side.

A complete binary tree under these proved conditions has 68,477 nodes: 34,238 branches, 34,212 propagation contradictions and 27 degree-bound leaves. A separate Python implementation has replayed every leaf and both branches, including the complementary-path deductions. Its certificate SHA-256 is `da949bdcba8c2c69119dec67c51c2965338e88f1780a0e81ec4cc12e6bb987c9`. The exact moment arithmetic and all fourteen affine maps are checked as well. This excludes every positive-surplus occupation at order 145; a numerical solver status is not used.

### 4.3. Order 146: an analytic two-point-fiber obstruction

The two target assignments are affine images of {0,2,18,41,87,111}. Modulo the order-two subgroup {0,73}, its six projected labels in C73 have thirty distinct nonzero ordered differences.

The [general antipodal Sidon theorem](antipodal-sidon-agent129.md) says that a positive-surplus matching whose k labels project to a Sidon set across an order-two subgroup must have at least (k-2)^2+1 full fibers on one side. For k=6 this is seventeen. The proof chooses four empty neighboring fibers for every full opposite fiber, obtains a linear four-uniform family, and counts the blocks through each point.

For this explicit target, [the exact parity-spectrum calculation](parity-spectrum-agent129.md) gives at most thirteen full fibers on either side. Its rational spectral bounds, integer moments and finite count comparison contradict the general theorem. Thus order 146 is excluded without an occupancy solver or a decision tree. The residual checker explicitly finds unit-and-translation maps for both normalized assignments.

### 4.4. Order 147: order-three compression

Every one of the four normalized cyclic targets has two labels whose difference has order three. Compression gives five labels with positive surplus in order 49, contradicting their 51-element signed packing. The noncyclic type C7 x C21 has no target survivor in the separate product census.

### 4.5. Order 148: a 37-point subgroup

The twenty normalized cyclic targets form one affine orbit, represented by {0,4,12,13,47,124}. Four of these labels lie in 4C148 and become {0,1,3,31} in C37. The same positive-component argument as at order 140 applies.

The [37-point subgroup proof](cyclic148-subgroup-agent129.md) supplies a complete tree of 102,545 nodes: 51,272 branches, 51,265 degree-bound leaves and eight propagation contradictions. Independent replay passed. The tree SHA-256 is `1859018c305e7047dd6b583d461985e302afdeffc295033955b623cfaa554e3e`. The accompanying affine manifest covers all twenty normalized assignments. The remaining abelian type C2 x C74 has no target survivor in the product census.

### 4.6. Order 149: exact transport, Fourier majorants and a complete tree

All eight normalized assignments form one affine orbit, represented by {0,1,3,9,36,104}. The [exact transport/Fourier theorem](transport-spectrum149-agent129.md) combines the shifted-pair packing inequalities, three-translate autocorrelation inequalities, rational Fourier majorants and convex integer second moments. Every character inequality is checked with rational cosine enclosures; the discovery LP is not trusted. The resulting necessary parameters are

    |A|=|D|=e(A,D)=75.

Every occupied point is matched. The strict second-moment upper bound is 14802458619/7450000<1987, and parity makes the moment at most 1986. The complementary graph has 69 edges and at most three unordered two-edge paths centered on either side.

Under these proved conditions, the [order-149 certificate](cyclic149-transport-agent129.md) is a complete tree of **76,961 nodes**, comprising 38,480 branches, 38,477 propagation leaves and four degree-bound leaves. Independent integer replay passed every node and all eight affine maps. The certificate SHA-256 is `5dc00a183502c04328816b71e1ea96ce898b044297b02d1a90ca2c4ee9ea64fb`. This is an exact occupancy exclusion; no numerical infeasibility status is used.

### 4.7. Orders 150 and 151

Neither cyclic order has a passing normalized target. The noncyclic type C5 x C30 at order 150 also has no survivor among its 10,745,651 normalized assignments. Order 151 is prime and has no additional abelian type.

### 4.8. Order 152: three 38-point subgroup certificates

The eighty cyclic assignments form three affine orbits. The [order-152 subgroup proof](cyclic152-subgroups-agent129.md) supplies every affine map and the following actual component reductions:

| Assignments | Six-label reference | Four-label subset | Canonical targets in C38 |
|---:|:---|:---|:---|
| 40 | {0,1,4,47,116,144} | {0,4,116,144} | {0,1,3,10} |
| 24 | {0,1,4,67,84,124} | {0,4,84,124} | {0,1,4,12} |
| 16 | {0,1,9,13,38,117} | {1,9,13,117} | {0,1,3,12} |

Each four-label subset lies in one coset of 4C152. Translate that coset's target offset, sum local surpluses and choose a positive component, then divide by four and apply the listed subgroup affine map. Thus any occupation for an original target would give an occupation for the indicated C38 target.

Complete trees for these three four-label sets have respectively **126,167**, **114,745**, and **120,137** nodes. All **361,049 nodes** passed independent replay using the generic literal-clause and degree-cost checker. The exact subgroup maps and all eighty original assignments were independently checked against the complete census. No minimum-hole or special-anchor assumption is imposed; only the necessary one representation per target is used.

The noncyclic C2 x C76 target census has no survivors among 9,596,008 normalized assignments. C2 x C2 x C38 is excluded analytically by its 2-rank three. This exhausts every abelian type of order 152.

Combining Sections 1--4 proves the theorem for every |G|<=152. Across orders 140,145,148,149 and the three order-152 subgroup obstructions, **seven complete occupancy trees contain 643,133 independently replayed nodes**. Orders 146 and 147 use analytic/compression exclusions, not additional trees. The [combined replay report](finite-frontier-checks-agent129.json) records the actual reports, exact certificate hashes and all aggregate counts.

## 5. Reproduction and limits

From the repository root, first compile the two transparent enumerators:

    g++ -O3 -std=c++17 problems/ouyang-unbounded-avoiding-set/sims/cyclic_targets129.cpp -o /tmp/cyclic_targets129
    g++ -O3 -std=c++17 problems/ouyang-unbounded-avoiding-set/sims/abelian_targets129.cpp -o /tmp/abelian_targets129

Then rerun the complete bounded searches into a temporary directory, followed by the residual and subgroup certificate checks:

    /tmp/cyclic_targets129 121 152 /tmp/cyclic_targets_frontier129.jsonl
    python3 problems/ouyang-unbounded-avoiding-set/sims/run_abelian_census129.py --binary /tmp/abelian_targets129 --out /tmp/abelian_census129
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_mass_five_frontier129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c35_tree129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_spectral_window129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c145_tree129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_antipodal_obstruction146.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c37_tree129.py --census problems/ouyang-unbounded-avoiding-set/sims/cyclic_targets_frontier129.jsonl
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_transport_spectrum149.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c149_tree129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c38_trees129.py --census problems/ouyang-unbounded-avoiding-set/sims/cyclic_targets_frontier129.jsonl

The first order not excluded here is 153; no matching witness at that order is asserted. The [exact Fourier restrictions](spectral-frontier-agent129.md) supply the initial moment bounds used in the two different exclusions at 145 and 146. The unrestricted six-label theorem, the optimal logarithmic constant and the original question's external priority remain open.

The census source, its normalization proof, the complete type manifest and the independently replayable occupancy certificate are the evidence for this bounded theorem. The Lean certificate in the separate quotient manuscript covers its 99 scalar residue cases only; it does not formalize this census, the subgroup tree or the general matching argument.
