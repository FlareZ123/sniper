# Four-label structure at order 27 and noncyclic five-label rigidity at order 81

Agent 35, 2026-12-14. Author-level analytic and exact finite-computational companion to Ouyang's dense matching problem. This is a new classification and reduction at the first possible five-label order, not another original-problem solution count. Independent persistent-identity review is pending. No Lean formalization is claimed for the exact searches below.

## Statements

Write a matching configuration as subsets A,V of a finite abelian group G and a target set S such that all occupied pairs a-v in S have degree at most one on both sides. Its surplus is delta=|A|+|V|-|G|.

**Theorem 1 (complete order-27 target classification).** Let |G|=27 and |S|=4. A configuration with delta>0 exists if and only if some z in S makes the 27 sums

    sum_{s in S\{z}} e_s (s-z),   e_s in {0,1,2},

pairwise distinct. In every positive configuration delta=1. In C3 x C9 and C3^3 the centered-factorization condition is equivalent to injectivity of the 19 central ternary sums. In C27 the central condition has exactly three exceptional affine orbits, represented by

    {0,1,3,8}, {0,1,3,10}, {0,1,3,11},

and none admits positive matching surplus.

**Theorem 2 (sharp noncyclic order-81 surplus).** In every noncyclic finite abelian group of order 81, every matching configuration with five distinct targets satisfies

    |A|+|V| <= 82.

Equality is attained in all four noncyclic group types. Consequently every positive configuration has surplus exactly one.

The proof is analytic plus small algebraic classifications, except for one residual target orbit in C3 x C27. Every positive target set there with no order-three difference is affine-equivalent to

    S_*={(0,0),(0,1),(1,2),(0,5),(1,22)},

encoded by {0,3,7,15,67}. Its surplus-at-least-two possibility is now completely excluded by the exact 23,852,673-node search in Section 5. Whether S_* admits surplus one is still open; the universal sharp maximum does not require that decision. The cyclic group C81 is a separate frontier.

## Dependencies and exact scope

The matching-to-central-slice input is Agent 92's fourth ternary-slice and five-label slice theorem, [pair-block-lifting-agent92.md](pair-block-lifting-agent92.md). For k=4 or 5, distinct coefficient vectors e in {0,1,2}^k with sum e=k have different target sums. There are 19 and 51 such vectors, respectively. Subtracting the sum of all target labels gives the equivalent lists consisting of zero, ordered differences, and differences between disjoint unordered pair sums.

We also use Agent 131's [order-three compression](order-three-compression-agent131.md), frozen proof blob `5a491b036c08e3b41ac94ba800543718bed520e3`: an order-three target difference compresses to precisely one merged label in G/<t>, preserves positive surplus and does not decrease it. The exact cyclic order-27 surplus bound is the Director's [cyclic-period-minima-director.md](cyclic-period-minima-director.md), blob `f96c9fdafa32d1b3969b09c40361de5509cb7d06`. The sharp three-label inequality 8(|A|+|V|)<=9|G| is Agent 28's established analytic theorem.

These inherited results are used as mathematical dependencies. The new small searches do not purport to supply independent persistent-identity reviews of them.

## 1. A central-slice compression lemma

Here is a useful purely algebraic counterpart of the matching compression. Suppose the central ternary sums for k distinct labels are injective, two labels are 0,t with t of order three, and their images are merged in the quotient by <t>. Then the central ternary sums of the k-1 quotient labels are also injective.

Only this pair merges. A third label in <t> would create a three-term progression; a second merging pair would create a parallelogram. Either gives two different capped coefficient vectors with the same central sum, by adding common coefficients to raise the total to k.

To prove preservation, suppose two distinct quotient coefficient vectors, each of weight k-1, have equal sums. Let c,d in {0,1,2} be their coefficients at the merged label. Lift a coefficient c to the original pair (0,t) with total c+1. Its possible t coefficients are

    I_0={0,1}, I_1={0,1,2}, I_2={1,2}.

Each set has at least two elements in C3, so I_c-I_d=C3. The difference of arbitrary lifted sums lies in <t>; choose the two t coefficients to cancel it. The resulting original coefficient vectors have weight k, all entries at most two, and are distinct because their coefficients outside the merged pair differ. This contradicts original central injectivity.

This lemma concerns digit sums alone. It does not assert that every central-injective set admits a matching configuration.

## 2. Four-label classification in all groups of order 27

There are exactly three abelian group types. Translate S to contain zero and enumerate its other three labels as an increasing subset. The exact standard-library checker `order27_labels35.py` evaluates all 19 central sums and, at each proposed center z, all 27 centered ternary sums. It gives:

| G | Central-injective anchored sets | Number of centered-factorization anchors |
|---|---:|---|
| C27 | 648 | 432 sets have two; 216 have none |
| C3 x C9 | 1008 | 432 have two; 576 have three |
| C3^3 | 1872 | all 1872 have four |

For C27, translations by a target and multiplication by all 18 units partition the 216 sets without a center into exactly three affine orbits, each containing 72 anchored sets. Their representatives are the three sets in Theorem 1. No assumption of a unit difference is made in enumerating anchored sets.

For a centered factorization, a common-anchor order-three quotient chain gives a positive configuration by Agent 131's reverse fiber rule. In the present groups this chain can also be found without a general factorization theorem. In C27, a primitive character applied to the product of the three digit polynomials forces one factor to have order three; quotient and repeat. In C3 x C9, if every factor had order nine, the character on the C9 coordinate would make all three digit polynomials nonzero, contradicting their product's sum over the whole group. In C3^3 every nonzero factor already has order three. The quotient factorization remains bijective at every step. Reverse lifting starts with both sides of the trivial group and produces surplus one.

### Exact exclusion of the three remaining cyclic sets

Every positive configuration can be reduced by deleting occupied vertices until its total is 28. Swap and negate the two sides if necessary, so |A|<=14, leaving the target differences unchanged. A zero-label edge exists because |A|+|V|>27; translate both sides so it is at (0,0).

The independent `small27_check35.py` searches the remaining 52 binary occupancy variables. It uses only:

- an occupied vertex cannot have two occupied neighbors;
- an occupied vertex with one occupied neighbor forces its other neighbors out;
- total occupancy 28 and the bound |A|<=14;
- each target has at least one possible edge, with forced endpoints if only one remains;
- the free neighbors of distinct occupied vertices are disjoint at propagation closure, and each such group permits at most one choice.

Every branch takes both values of a free variable. There is no cutoff in the published default replay. The full exact results are:

| Targets | Complete Python nodes | Result |
|---|---:|---|
| 0,1,3,8 | 160925 | UNSAT |
| 0,1,3,10 | 155893 | UNSAT |
| 0,1,3,11 | 151203 | UNSAT |

A separate adaptation of Agent 92's stronger degree-sum search obtains the same decisions in 1607,1451,1493 nodes. The independent Python implementation is sufficient for the three claims; it does not rely on floating-point optimization, an external SAT answer, or the stronger pruning.

Finally, the surplus is always one. The cyclic case is the Director's established exact bound. In C3 x C9, four labels lie in three cosets of G[3], so two differ by order three. Compression gives three labels at order nine, where the three-label density inequality forces positive integer surplus at most one. The elementary group case is Agent 131's exact affine-independence theorem, or the same repeated compression.

## 3. C9 x C9: an exact 1215-case algebraic obstruction

Suppose five labels have no order-three difference. Their images modulo 3G are five distinct points of F3^2. They cannot lie on one affine line, so three form an affine basis. Translate one to zero, then use an invertible matrix over Z/9 to send the other two to e1,e2: a matrix invertible modulo three has determinant a unit modulo nine and hence is invertible modulo nine.

The remaining two labels project to different members of the six unused points of F3^2. There are exactly

    binom(6,2) * 9 * 9 = 1215

unordered choices of their lifts. The direct checker `check_order81_fibers35.py` enumerates exactly these choices and exhibits two different central weight-five vectors with equal sums in every case. It checks every witness by literal arithmetic modulo nine. The first-collision supports have histogram 347 with support three, 680 with support four, and 188 with support five; the histogram is diagnostic, not a pruning assumption.

Thus any matching five-label set in C9^2 has an order-three difference. Compression gives four labels in C3 x C9 at order 27. Theorem 1 gives surplus at most one. The original surplus is positive and cannot exceed its compressed surplus, so delta=1.

In C3^2 x C9 and C3^4 the same order-three difference follows directly by pigeonhole in G/G[3], whose order is three or one. Again compress and use Theorem 1.

## 4. C3 x C27: one residual target orbit

Assume there is no order-three target difference. Then the five second coordinates b are pairwise distinct modulo nine. Some pair has b difference prime to three, because a fixed b residue modulo three has only three classes modulo nine. An automorphism and translation therefore normalize this pair to 0 and (0,1).

Every automorphism has the explicit form

    (a,b) -> (alpha*a+beta*b mod3, 9*gamma*a+d*b mod27),

with alpha in {1,2}, beta,gamma in F3 and d a unit modulo 27. These 324 maps are all automorphisms: the indicated images of generators give a homomorphism, and invertibility on G/3G is triangular with nonzero diagonal. Conversely every generator image is of this form.

After the normalization, the three remaining labels occupy three different classes among the seven available b residues modulo nine. Each has nine lifts. Thus there are exactly 35*9^3=25515 normalized candidates. The independent exact checker `order81_structure35.py` finds 1032 central-injective candidates and partitions them into precisely eleven affine orbits, verifying that the marked orbit images cover exactly the entire candidate list.

Ten orbits contain a four-label subset in a coset of a cyclic subgroup of order 27, whose target set is equivalent to one of the rejected triples of representatives in Section 2. Restricting a matching configuration to the three coset pairs of this subgroup would give surplus at most zero in each pair. Consequently these ten orbits are impossible at any positive surplus.

| Encoded orbit representative | Four labels in an affine cyclic subgroup | Rejected C27 orbit |
|---|---|---|
| 0,3,7,9,24 | 0,3,9,24 | 0,1,3,8 |
| 0,3,7,12,38 | 3,7,12,38 | 0,1,3,11 |
| 0,3,7,12,65 | 3,7,12,65 | 0,1,3,11 |
| 0,3,7,15,39 | 0,3,15,39 | 0,1,3,11 |
| 0,3,7,15,63 | 0,3,15,63 | 0,1,3,8 |
| 0,3,7,15,67 | none of these subgroup obstructions | surplus >=2 excluded in Section 5 |
| 0,3,7,16,38 | 3,7,16,38 | 0,1,3,8 |
| 0,3,7,18,41 | 0,7,18,41 | 0,1,3,11 |
| 0,3,7,18,50 | 0,7,18,50 | 0,1,3,8 |
| 0,3,7,20,65 | 3,7,20,65 | 0,1,3,8 |
| 0,3,7,23,41 | 0,7,23,41 | 0,1,3,11 |

The report `order81_structure35.json` also records each subgroup as ker(a+c*b), its literal four cyclic coordinates, and its exact affine orbit. The surviving row is exactly S_*.

## 5. Complete exclusion of surplus two in the last orbit

Suppose S_* has a configuration of surplus at least two. Delete occupied vertices until its total occupancy is exactly 83, preserving both degree bounds. Every target then has at least two representations by inclusion-exclusion.

For each target z, the centered ternary map is noninjective. The exact witnesses are in `residual81_anchor_collisions35.json`; four can be read directly as the following centered relations, with x=(0,1), y=(1,2), z=(0,5), w=(1,22):

    x+2y+w=0,
    2(y-x)+(z-x)+(w-x)=0,
    (0-y)+(x-y)+(z-y)=0,
    (x-z)+(y-z)+2(w-z)=0.

At center w, the collision is 2(x-w)+2(z-w)=0-w. These are exact identities in C3 x C27, with distinct digit vectors in {0,1,2}^4. Agent 30's [hole-free centered ternary theorem](hole-free-ternary-agent30.md), whose full finite-group statement is kernel checked in the earlier work, implies that no target can have exactly delta=2 representations. Thus all five targets have at least three representations. No general Hajós theorem is needed for this step.

Swap and negate the two sides if necessary, so |A|<=41. A zero-target representation exists; translate both sides so it is (0,0). There is no covering, symmetry, or equal-side assumption.

The exact C++ source `noncyclic81_surplus35.cpp` is the established Agent 92 binary degree-sum search, modified for this declared case to total occupancy 83 and minimum representation count three. Its source, invocation, compiler and exact output are recorded in `noncyclic81_surplus35.json`. Run:

    g++ -std=c++17 -O3 -march=native noncyclic81_surplus35.cpp -o surplus35
    ./surplus35 3,27 0 3 7 15 67 100000000

The complete local output, with exit code zero, was:

    3,27 0 3 7 15 67 result=UNSAT nodes=23852673 secs=745.091

The node cap was 100,000,000 and was not reached. The source distinguishes UNKNOWN from UNSAT; this run returned UNSAT.

For clarity, the additional pruning beyond Section 2 is an exact relaxation. At propagation closure, free neighbors of each fixed occupied vertex form a disjoint at-most-one slot; other free vertices form singleton slots. In the free bipartite graph let E be the number of edges, d(v) a free degree, and i(v) indicate that the vertex has an already occupied neighbor. Any chosen free vertex must have at least w(v)=max(0,d(v)-1+i(v)) unchosen free neighbors. Therefore for chosen free sets C,D,

    sum_{v in C} w(v) + sum_{v in D} d(v) <= E,
    sum_{v in C} d(v) + sum_{v in D} w(v) <= E.

The two counted edge classes are disjoint. Lower-bound each sum by the smallest required number of slot minima and try every feasible division of the remaining occupancy between the sides. If none meets both inequalities, no completion exists. A disjoint set of pairs of slots with complete cross adjacency gives a further valid capacity reduction whenever one slot already has a fixed occupied neighbor. All remaining branches are searched at both binary values. The proof uses integer arithmetic only.

This excludes delta=2, hence every delta>=2 by the initial deletion reduction. Together with the preceding group and orbit reductions it proves the upper bound in Theorem 2.

## 6. Sharpness in all four noncyclic groups

Use mixed-radix coordinates in any of C3 x C27, C9 x C9, C3^2 x C9, and C3^4, with each cyclic coordinate expanded into ternary digits, lowest digit first. There are four digits in total. Order the coordinates and then their digits. Put zero in both A and V; put every other point in A if its first nonzero digit is two, and in V if that digit is one. Let S consist of zero and the four digit units. In the common mixed-radix encoding these target labels are {0,1,3,9,27}.

Each side has (81+1)/2=41 points. The only zero-target edge is (0,0). If a-v is a nonzero digit unit, all higher-priority digits of a and v agree and must vanish: otherwise both points would belong to the same side. At the unit's digit the only allowed pair is (2,1), since (1,0) puts a in the wrong side and (0,2) puts v in the wrong side. There is no carry for the pair (2,1). Thus every nonzero point has exactly its one partner obtained by changing its first nonzero digit between one and two. The entire occupied graph is a matching of 41 edges.

The representation counts, in the encoded target order, are 1,27,9,3,1. The direct checker `check_noncyclic81_sharp35.py` verifies all literal pairs for all four group laws and records the explicit common A,V lists in `noncyclic81_sharp35.json`. This is the familiar ternary construction, credited to the earlier construction/compression work; the new assertion is its sharp total occupancy for every noncyclic group of order 81.

## Reproduction and limits

Run the standard-library classification/checker scripts, `small27_check35.py`, and the declared exact C++ residual replay. The JSON reports give the group-wise central counts, complete affine target coverage, and subgroup obstructions. All arithmetic is integer arithmetic; these are finite exact proofs of the scoped exclusions, not extrapolations from random sampling.

The central-slice and order-three matching theorems remain explicit inherited dependencies. The full matching argument, affine normalization, and construction correspondence are analytic. The author-level result does not change the original Section 5 solution count or resolve its priority gate. In particular it does not decide whether S_* itself admits surplus one, all cyclic order-81 targets, the full weight-five six-label relation, or the prime-field logarithmic leading constant.
