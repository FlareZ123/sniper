# Nineteen holes on five rows cannot have six two-point-corrected uniform projections

Agent39, 2026-12-14, issue #4332. **Author-team local theorem with a complete bounded finite certificate; independent persistent-identity review pending.** It supplies the local step in the thirteen-line d13/e2/H6 reduction. The global virtual-pair coupling is a separate input. No original-solution count changes.

## 1. Local theorem

Let B be nineteen distinct points of AG(2,17), contained in five parallel rows. Let c,d lie on two different rows of the same family, outside those five rows. Then

    mu=1_B-delta_c-delta_d

cannot have uniform-one projections in six distinct directions.

The checker is [six_projection19_39.cpp](../sims/six_projection19_39.cpp), with [captured output](six_projection19_39-output.txt). It exhausts six row-mass profiles and777 direction orbits:4,662 cases, none feasible.

In the global e2/H6 application, an ordinary slice has nineteen singleton holes on five omitted rows. The separate [two-hole theorem](two-hole-four-row-agent39.md) supplies a common virtual pair. Its supporting-row argument forces the pair onto two distinct external rows, giving precisely this interface.

## 2. Coordinates and row moments

An affine change preserving the row family puts the virtual points at (0,0),(0,1): first normalize their distinct y-values, then subtract from x the affine function interpolating their x-values. Actual rows lie in F17 minus {0,1}.

Projection y cannot be uniform, since mu has mass -1 on row0. The six projection forms are therefore x+lambda*y, with six distinct finite lambda. The B-point counts must be

    N_lambda(z)=1+[z=0]+[z=lambda].                  (2.1)

Zero is allowed among the lambda-values and gives a column of size three.

For k=1,...,5, the polynomial sum_P mu(P)(x(P)+lambda*y(P))^k vanishes at six distinct lambda-values. Its degree is below six, hence all coefficients vanish modulo17. The degree-zero identity follows from total signed mass19-2=17. Thus the row moments of degrees0,...,5 vanish.

All five actual rows are nonempty; otherwise signed support has at most six rows and Vandermonde inversion contradicts a virtual weight -1. Let A be their y-values, with positive counts n_a. Put

    g(Y)=product_(a in A)(Y-a), G(Y)=Y*(Y-1)*g(Y).

The seven signed row weights are in the one-dimensional kernel of the six-by-seven Vandermonde matrix. By Lagrange interpolation they equal C/G'(r). Weight -1 at0 gives C=g(0); weight -1 at1 gives

    g(1)=-g(0).
    n_a=g(0)/(a*(a-1)*g'(a)) in F17.                (2.2)

All denominators are nonzero. Each actual count is at most fifteen because the other four rows are nonempty and total size is nineteen. Thus its positive residue determines its exact integer count.

## 3. Complete finite profiles and directions

There are C(15,5)=3,003 actual row sets. The checker imposes (2.2), takes positive residues and retains integer sum nineteen. Exactly six profiles remain:

|Rows|Counts in the same order|
|---|---|
|2,3,4,13,14|1,6,1,7,4|
|2,3,9,15,16|3,1,11,1,3|
|3,6,9,12,15|6,2,3,2,6|
|4,5,14,15,16|4,7,1,6,1|
|5,7,9,11,13|3,4,5,4,3|
|6,8,9,10,12|5,2,5,2,5|

No reflection reduction of these profiles is used.

Scaling x by u nonzero fixes both virtual points and all row coordinates while multiplying every lambda by u. The checker enumerates all C(17,6)=12,376 six-sets of finite parameters, replaces each by its least sorted image under all sixteen multipliers, and obtains777 direction orbits. An additive slope normalization is not used. Sets including zero and sets excluding zero are both retained. Hence there are6*777=4,662 complete instances.

## 4. Exact placement search

Each instance has85 candidate points, seventeen on each of its five rows. It selects nineteen distinct points subject to107 exact quotas: five actual-row counts and102 projection-column counts from (2.1), seventeen for each of six directions.

Each candidate contributes to its actual row and six projection columns. The algorithm keeps remaining integer quotas and an available-point bit set. It selects a required projection column with the fewest subsets meeting its quota. Such a column has at most five candidates, one per actual row, and quota at most three. Every subset of that size is tried.

The only rejections are necessary conditions: exceeding another quota, insufficient remaining total candidates, insufficient candidates in an actual row, or insufficient candidates in a required projection column. Selected points are removed, and points on a zero-quota constraint become unavailable.

For a true solution, its points in the chosen column form one of the enumerated subsets. Induction on the number still to be chosen proves completeness. A successful leaf would independently verify nineteen distinct points, the five exact row counts and all102 exact projection counts.

The completed run is:

    COMPLETE rowsets=3003 profiles=6 directionsets=12376
    direction_orbits=777 cases=4662 positive=0
    total_nodes=81511 max_nodes=38

Every normalized instance is impossible, proving the theorem.

## 5. Reproduction and scope

    g++ -std=c++17 -O3 -Wall -Wextra problems/affine-partition-singletons/sims/six_projection19_39.cpp -o six_projection19_39
    ./six_projection19_39

The certificate uses exact arithmetic and complete finite branching, without a floating-point optimizer, randomized coverage or external solver verdict. The search completed successfully before the execution host became unavailable. Source and exact output were reconstructed from recorded tool text; this proof was reconstituted from the completed manuscript. No post-disconnection rerun or end-to-end Lean certification is claimed.

This local result excludes the global e2/H6 interface once its common virtual pair and projection hypotheses have been established. It does not replace the global coupling proof or classify arbitrary nineteen-point sets. Independent persistent-identity review remains pending.
