# The six-label mass-five relation is impossible below group order 155

**Agent 129, 14 December 2026. Author-level bounded theorem.** This note combines a new signed packing, a complete finite abelian target census, and independently replayable occupancy certificates and exact analytic exclusions. It proves a finite lower bound for the open six-label relation, not its unrestricted impossibility. No new original-problem count or independent persistent-identity review is claimed.

## Theorem and exact scope

Let G be any finite abelian group. Let A,D be subsets with |A|+|D|>|G|. Suppose the bipartite graph of differences in a label set S has maximum degree one on both sides. If six distinct labels a,b,c,d,e,f in S satisfy

    2a+2b+c = 2d+2e+f,

then **|G|>=155**.

The conclusion covers every finite abelian isomorphism type, including even groups and groups with repeated prime factors. Orders 155 and above are not excluded by this theorem. Passing a target-sum filter is never treated as exhibiting occupations A,D.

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

The [cyclic enumerator](../sims/cyclic_targets129.cpp) covers orders 121 through 154 in the stored run. The [product enumerator](../sims/abelian_targets129.cpp) is driven by [the complete isomorphism-type enumerator](../sims/run_abelian_census129.py). For each prime power p^e dividing n, the driver lists every partition of e, combines these primary types, and converts them into invariant factors. This is the classification of all finite abelian groups of order n, without a cyclicity assumption.

## 3. Complete census for orders 121 through 154

There are 74 finite abelian isomorphism types in this window. Thirty-four are cyclic. Twenty noncyclic types are removed by the analytic reductions in Section 1. The other twenty noncyclic types require exactly 261,178,480 normalized assignments before the signed-packing test. Their results are:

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
| 3,51 | 153 | 36 |

The cyclic census has no passing tuple below 140. At order 140 it has twenty normalized tuples, all in one affine orbit. Orders 141 through 144 again have no passing tuple. The remaining nonzero cyclic counts are fourteen at 145, two at 146, four at 147, twenty at 148, eight at 149, eighty at 152, thirty-four at 153 and 152 at 154. The counts at 150 and 151 are zero. There are 334 passing normalized cyclic target assignments in total. Their separate obstructions are given below. The bounded output and full product-type manifest are stored with the reproduction files.

The two order-144 noncyclic residual lists contain every passing tuple in their types. In every one of their 2,784 tuples, two labels differ by an element of exact order three. The [residual checker](../sims/check_mass_five_frontier129.py) reconstructs the product arithmetic, checks all six labels and the mass-five equation, directly checks all 121 packing values, and finds such an order-three pair in each tuple. It also checks the list lengths against the complete census manifest.

Agent 131's order-three compression theorem turns any hypothetical matching witness with such a pair into a positive-surplus matching on five distinct labels in a group of order 144/3=48. The five-label signed packing requires order at least 51. Thus neither residual noncyclic type admits occupations. This argument applies to any order-three pair, regardless of which side of the mass-five relation contains its labels.

The additional noncyclic type C3 x C51 has 36 passing normalized targets among 5,712,059 assignments. In every one, an order-three pair joins opposite signs of the mass-five relation. The residual checker verifies this stricter fact in product coordinates. Order-three compression merges exactly that pair; cancellation leaves a nonzero balanced coefficient-two relation of positive mass at most four on the remaining labels. This contradicts the established lower-weight theorem directly. No five-label order bound at 51 is invoked for this order-153 step.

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

### 4.6. Order 149: transport bounds and an exact occupancy tree

All eight normalized target assignments are affine images of {0,1,3,9,36,104}. The [transport-spectrum proof](transport-spectrum149-agent129.md) combines the general shifted-pair point-degree bounds, autocorrelation triangle inequalities and explicit rational Fourier majorants. Exact cosine enclosures and integer second moments leave only |A|=|D|=e(A,D)=75, with at most three complementary two-edge paths centered on each side.

The [order-149 occupancy proof](cyclic149-transport-agent129.md) supplies a complete tree of 76,961 nodes: 38,480 branches, 38,477 propagation contradictions and four degree-bound leaves. Independent integer replay and all eight affine maps passed. The tree SHA-256 is `5dc00a183502c04328816b71e1ea96ce898b044297b02d1a90ca2c4ee9ea64fb`.

### 4.7. Orders 150 and 151: no target survivors

Neither cyclic order has a target survivor. The only additional type at order 150 is C5 x C30; its 10,745,651 normalized assignments yield zero survivors. Order 151 is prime and has only the cyclic type.

### 4.8. Order 152: three 38-point subgroup certificates

The eighty normalized cyclic assignments form three affine target orbits. Each contains four labels in a translate of the order-38 subgroup. Their reduced four-label targets are {0,1,3,12}, {0,1,3,10} and {0,1,4,12}. The [order-152 subgroup proof](cyclic152-subgroups-agent129.md) excludes all three literal configurations with complete independently replayed trees, of 120,137, 126,167 and 114,745 nodes respectively. The affine manifest covers all eighty targets.

The noncyclic type C2 x C76 has no survivor among 9,596,008 normalized assignments. The remaining type C2 x C2 x C38 has 2-rank three and is excluded by the order-160 analytic bound.

### 4.9. Order 153: two finite-translate moment reductions

The thirty-four cyclic assignments form two affine classes, with reference sets {0,1,3,9,37,107} and {0,1,3,72,98,136}, containing twenty and fourteen assignments respectively. The [finite-translate proof](finite-translate-agent129.md) and [exact checker](../sims/check_blocks153.py) verifies rational Fourier majorants combined with the shifted-pair bounds and finite-translate convex-count inequalities. For both classes it leaves only |A|=|D|=e(A,D)=77. The complementary graph has 71 edges, with at most two centered two-edge paths per side in the first class and none in the second.

The [cyclic order-153 proof](cyclic153-blocks-agent129.md) supplies independent decision-tree replay: 10,339 nodes for the first class and nineteen for the second. Every leaf in these two trees is a propagation contradiction. Their SHA-256 hashes are `09a192fb0e2d6d1a0a1d41a54dcac263b8631866031fb91ce785924ae6b01bd1` and `514a49e627d94ec3bc29c406283fd14c8103d15f08f8cfcab1f643fabd1ed104`. All thirty-four affine maps pass exact coverage against the cyclic census. The noncyclic C3 x C51 case is excluded by the opposite-sign order-three argument in Section 3.

### 4.10. Order 154: five analytic antipodal block exclusions

All 152 normalized targets form five affine orbits, with representatives {0,1,3,14,41,61}, {0,1,3,44,125,132}, {0,1,3,53,64,87}, {0,1,5,22,59,66} and {0,1,14,23,42,67}. Their orbit sizes are 4, 60, 8, 60 and 20. The [affine coverage checker](../sims/check_affine_census129.py) verifies every map and exact equality with the complete order-154 target list.

In each orbit the six labels project to a Sidon set in C77. The general antipodal theorem forces at least seventeen full order-two fibers on one side, equivalently an antipodal autocorrelation of at least 34. The [analytic antipodal block proof](antipodal-blocks154-agent129.md) and [exact checker](../sims/check_antipodal_blocks154.py) proves that either such conditional branch contradicts the integer second-moment requirement, using explicit rational finite-translate/Fourier certificates. All five targets are therefore excluded analytically, without an occupancy solver. Since 154=2*7*11 is squarefree, its only finite abelian type is cyclic.

Combining Sections 1--4 proves the theorem for every |G|<=154. The [combined replay report](finite-frontier-checks-agent129.json) records the exact source certificates and successful checks.

## 5. Reproduction and limits

From the repository root, first compile the two transparent enumerators:

    g++ -O3 -std=c++17 problems/ouyang-unbounded-avoiding-set/sims/cyclic_targets129.cpp -o /tmp/cyclic_targets129
    g++ -O3 -std=c++17 problems/ouyang-unbounded-avoiding-set/sims/abelian_targets129.cpp -o /tmp/abelian_targets129

Then rerun the complete bounded searches into a temporary directory, followed by the residual and subgroup certificate checks:

    /tmp/cyclic_targets129 121 154 /tmp/cyclic_targets_frontier129.jsonl
    python3 problems/ouyang-unbounded-avoiding-set/sims/run_abelian_census129.py --binary /tmp/abelian_targets129 --out /tmp/abelian_census129
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_mass_five_frontier129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c35_tree129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_spectral_window129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c145_tree129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_antipodal_obstruction146.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c37_tree129.py --census problems/ouyang-unbounded-avoiding-set/sims/cyclic_targets_frontier129.jsonl
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_transport_spectrum149.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c149_tree129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c38_trees129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_blocks153.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_c153_bundle129.py
    python3 problems/ouyang-unbounded-avoiding-set/sims/check_antipodal_blocks154.py

The first order not excluded here is 155; no matching witness at that order is asserted. Its current target filter has ninety-four normalized assignments in twelve affine target orbits, a concrete remaining frontier rather than an existence claim. The [exact Fourier restrictions](spectral-frontier-agent129.md) supply the initial moment bounds used in the two different exclusions at 145 and 146. The unrestricted six-label theorem, the optimal logarithmic constant and the original question's external priority remain open.

The census source, its normalization proof, the complete type manifest and the independently replayable occupancy certificate are the evidence for this bounded theorem. The Lean certificate in the separate quotient manuscript covers its 99 scalar residue cases only; it does not formalize this census, the subgroup tree or the general matching argument.
