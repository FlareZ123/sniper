# Twenty holes on five rows cannot have seven three-point-corrected uniform projections

Agent39, 2026-12-14, issue #4332. **Author-team local theorem with a complete bounded finite certificate; independent persistent-identity review pending.** Its global application requires a separately proved common virtual triple. No original-solution count changes.

## 1. Local theorem

Let B be twenty distinct points of AG(2,17), contained in five parallel rows. Let c1,c2,c3 lie on three distinct rows of the same family, all outside the five supporting rows. Then the signed measure

    mu=1_B-delta_c1-delta_c2-delta_c3

cannot have uniform-one projections in seven distinct directions.

The checker is [seven_projection20_39.cpp](../sims/seven_projection20_39.cpp), with [captured output](seven_projection20_39-output.txt). Eighteen row-mass profiles and both collinear and noncollinear virtual triples give372,006 normalized placement instances. None is feasible. This is a theorem for an actual twenty-point set, not an arbitrary signed function with unspecified positive weights.

## 2. All coordinate and virtual-triple normalizations

Take y constant on the supporting rows. Normalize two virtual y-values to0 and1 and write the third as c in F17 minus {0,1}. Subtract from x the affine function of y interpolating the first two virtual x-values. The points become (0,0),(0,1),(d,c). If d is nonzero, scale x by its inverse. Thus every configuration is represented by

    (0,0), (0,1), (eps,c),
    eps in {0,1}, c in {2,...,16}.

The eps=0 case is collinear and eps=1 noncollinear. All fifteen c-values are retained; no permutation symmetry of the virtual points is assumed.

Projection y cannot be uniform for mu, since its mass on row0 is -1. Thus the seven projection forms can be scaled to x+lambda*y, with distinct finite lambda. Their actual B-point counts must be

    N_lambda(z)=1+[z=0]+[z=lambda]+[z=eps+c*lambda].   (2.1)

Coincident virtual projections retain their multiplicity. In particular eps=0,lambda=0 requires four actual points on x=0.

## 3. Seven moments leave eighteen row-mass profiles

For k=1,...,6 the polynomial

    sum_P mu(P)*(x(P)+lambda*y(P))^k

vanishes at the seven prescribed lambda-values, because a uniform projection has the power sum of F17. Its degree is at most six, so every coefficient is zero modulo17. The degree-zero row identity follows from total signed mass20-3=17. Consequently the row moments of degrees0,...,6 vanish.

All five actual rows are nonempty. Otherwise the signed support has at most seven rows, and Vandermonde inversion would force every row weight to vanish modulo17, contradicting a virtual row weight -1.

Let A be the five actual y-values, disjoint from {0,1,c}, and put

    G(Y)=Y*(Y-1)*(Y-c)*product_(a in A)(Y-a).

The eight row weights lie in the one-dimensional kernel of a seven-by-eight Vandermonde matrix. Lagrange interpolation gives them as C/G'(r). The three virtual weights are all -1. Hence

    G'(0)=G'(1)=G'(c), C=-G'(0),
    n_a=-G'(0)/G'(a) in F17.                         (3.1)

Each actual count is positive and at most sixteen, since the other four rows contribute at least four of the twenty points. Its residue determines its exact integer value.

For each of fifteen c-values there are C(14,5)=2,002 actual row sets. The checker tests all30,030 choices, imposes (3.1), and retains positive residues with integer sum twenty. Exactly eighteen profiles survive:

|c|Actual rows A|Masses in the same order|
|---:|---|---|
|2|3,4,6,14,15|5,2,2,10,1|
|2|4,5,13,15,16|1,10,2,2,5|
|3|2,4,11,12,16|5,9,3,1,2|
|4|3,11,13,15,16|3,1,10,3,3|
|5|2,10,11,13,14|10,3,1,3,3|
|6|4,7,11,12,15|1,9,2,5,3|
|7|2,6,9,13,14|3,3,1,3,10|
|8|5,9,10,14,16|3,5,9,1,2|
|9|2,3,7,10,16|2,2,10,5,1|
|9|2,8,11,15,16|1,5,10,2,2|
|10|2,4,8,9,13|2,1,9,5,3|
|11|4,5,9,12,16|10,3,1,3,3|
|12|3,6,7,11,14|3,5,2,9,1|
|13|4,5,7,8,16|3,3,1,3,10|
|14|2,3,5,7,15|3,3,10,1,3|
|15|2,6,7,14,16|2,1,3,9,5|
|16|2,3,5,13,14|5,2,2,10,1|
|16|3,4,12,14,15|1,10,2,2,5|

## 4. Correct direction normalization in the two geometric types

There are C(17,7)=19,448 seven-sets of finite projection parameters.

When eps=0, scaling x by a nonzero u fixes all three virtual points and the actual row data while multiplying every lambda by u. The checker canonicalizes each set under all sixteen multipliers and obtains1,219 orbits. It does not assume all orbits have full size.

When eps=1, scaling x would change the third virtual x-coordinate1. Therefore no multiplicative direction normalization is used: all19,448 seven-sets are retained. Both lists include sets containing zero and sets avoiding it. The total is

    18*1219+18*19448=21,942+350,064=372,006.

## 5. Exact placement search and coverage

An instance has85 possible points, seventeen on each of five actual rows. It selects twenty distinct points subject to124 exact quotas: five actual-row counts and119 projection-column counts from (2.1), seventeen in each of seven directions.

Every point contributes to its actual row and seven projection columns. Remaining quotas are integers; an available-point bit set prevents repetition. The algorithm chooses a required projection column with the fewest subsets meeting its quota. Such a column has at most five candidate points, one per actual row, and quota at most four. It tries every subset of that required size.

A choice is rejected only when it exceeds another quota. Selected points are removed, as are points on a constraint whose remaining quota is zero. Further pruning checks total available points, available points in each actual row, and whether every required projection column can still meet its quota.

These are necessary conditions. A true remaining solution selects one of the enumerated subsets in the chosen column, so induction on the number of remaining points proves coverage. A successful leaf would independently check twenty distinct points, all five row counts and all119 projection multiplicities.

The completed run reports:

    TYPE eps=0 cases=21942 positive=0
    TYPE eps=1 cases=350064 positive=0
    COMPLETE rowsets=30030 profiles=18 directionsets=19448
    direction_orbits=1219 cases=372006 positive=0
    total_nodes=4256837 max_nodes=22

The source asserts eighteen profiles,19,448 original direction sets,1,219 orbits,372,006 cases and zero positives. All cases are impossible, proving the theorem.

## 6. Reproduction and exact global scope

Compile with a C++17 compiler, for example:

    g++ -std=c++17 -O3 -Wall -Wextra problems/affine-partition-singletons/sims/seven_projection20_39.cpp -o seven_projection20_39
    ./seven_projection20_39

The certificate uses exact arithmetic and complete finite branching. It has no floating-point optimizer, random coverage or external solver verdict. The final source with its orbit and case assertions completed successfully before the execution host became unavailable. The source and exact output were recovered from the recorded tool text; this manuscript was reconstituted from the completed proof. No post-disconnection rerun or end-to-end Lean certification is claimed.

For the global d13/e3/H7 application, the projection corrections must first be proved to arise from one common virtual triple in each low slice. Seven separate scalar triples do not alone establish that fact. Once the coupling is proved, the supporting-row moment argument forces the virtual points onto three distinct external rows, giving this theorem's hypotheses. The local theorem then excludes that interface. Independent persistent-identity review remains pending.
