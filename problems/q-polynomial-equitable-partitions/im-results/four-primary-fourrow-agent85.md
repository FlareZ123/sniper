# Exponent-independent four-row marked-word exclusion

Agent85, 2026-12-11, #4375. Author-level computational partial theorem. Independent mathematical review, independent solver replay, and scoped external priority remain open. No original-conjecture count.

**Theorem.** For n=p^e q r s with distinct odd primes and **arbitrary e>=1**, every connected regular simple graph with a cyclic semiregular automorphism having two orbits of size n and a full Q-ordering satisfies Liu's conclusion (Schur closure or two nontrivial equitable partitions all of whose cross-intersections are singletons), at the current author-chain level. The new direct result is for rational first nonprincipal adjacency eigenvalue, primitive first support absent, d>=4 and e>=3. It includes all first-sheet shapes, all primary-axis shapes, arbitrary support connectivity and arbitrary prime magnitudes. Combine with the [full rank-cube theorem](four-primary-rank-cube-agent85.md) for e=2, A100's four-primary squarefree theorem for e=1, and the existing all-odd primitive-present, d<=3 and irrational-first author-level theorems.

The novelty of the reduction is to preserve an **exact sheet-specific unit-row word metric through projection to the thin factors**, without retaining witnesses for every intermediate word or rank. Only four p-order rows are needed for every exponent. The earlier finite a=2,3 proof and A96's common-support, all-thin-present theorem are subsumed in this size class. The same marked-word identity applies with any number of thin primaries.

## 1. Analytic setup and one-repeated-factor upgrade

Use the notation and established graph/Fourier arguments in [the full rank-cube manuscript](four-primary-rank-cube-agent85.md), exact blob c77798dc05bf36e87bd9a9a467c8bf960addb241. In particular assume no singleton equitable grid, all labels lambda_i integral, and primitive first support absent. For a nonzero frequency g let X_g,Y_g be the earliest projected degrees, L_g=min(X_g,Y_g), H_g the first full-plane degree, and PL_g,PR_g the first pure-coordinate degrees. The zero block is full by degree two; its label pair in grade notation is (0,sigma) with sigma=1 or 2. At every nonzero primary axis rank both projections occur by degree 2 and the full plane by degree 3. Axis mixed vectors at W_2 give d<=2*4+1=9. Thus 4<=d<=9.

We additionally use A96's [primary-axis upgrade lemma](prime-power-scalar-transport-agent96.md), exact blob 3b00236f3d2aa7836388b95e112640c515242c66. Importantly this lemma does not need common first-sheet support. For completeness, if a mixed first line at a nonzero p-axis frequency g remains deficient in W_2, odd-order doubling forces its slopes balanced. For every lower or equal-order first axis frequency u, a suitable first representative g' of the orbit of g has g'+u in that orbit; multiplication forces the first space at u balanced. For any higher axis first orbit, two copies can sum to g, excluding pure and full first alternatives. For every member h of that higher orbit, h-g stays in it; the product at g of first vectors at h and g-h forces |z(h)| |z(h-g)|=1. The translation by g has odd cycles, so every magnitude is one. Apply precisely the same argument to a first orbit with unit p-coordinate, which exists by separation. Its pure/full alternatives are excluded by its two-copy product at g, and its slopes become balanced. Two copies of this orbit supply a balanced degree-two vector at every other axis frequency, so the entire p-axis has equal diagonals and gives a grid, contradiction.

Every nonzero orbit with no unit coordinate, when only p is repeated, lies on the p-axis. Every other mixed first orbit upgrades by the earlier unit lemma. Consequently **all mixed first lines upgrade at W_2**, irrespective of sheet support. Thus at any nonzero orbit with X=Y, either H=L or H=L+1. If X!=Y, H=max(X,Y) as before. This strengthens the full rank model at lower p-axis ranks. In particular the possible unit-axis states are exactly A=(2,2,3), M=(1,1,2), L=(1,2,2), R=(2,1,2), C=(2,2,2), S=(1,1,1), and C,S are forbidden on thin axes.

## 2. Four retained rows

Write actual p-order ranks as 0..e. If e>=3, select exactly two distinct intermediate ranks between 0 and e, including the following witnesses whenever they are intermediate:

* the p-rank of a frequency with H=d (exists by terminal filtration, since the zero block is full by W_2);
* the p-rank of a nonscalar p-axis block (exists because an entirely equal-diagonal primary axis would give the grid).

If a witness is at an endpoint or both have the same intermediate rank, fill with arbitrary distinct intermediate ranks. Relabel the four chosen ranks, in order, as 0,1,2,3. Retain every one of the eight thin masks at each of these ranks, including the zero block for residue comparisons.

The actual rank sum relation at odd prime powers is determined solely by equality and order: unequal input ranks have sum rank equal to their maximum, and equal input ranks j admit every sum rank <=j. Relabeling selected ranks in increasing order preserves this relation exactly on all retained triples. Thin masks use the ordinary odd-prime sum relation. Consequently all retained axis-transfer and first-factor product inequalities of the full rank cube remain valid, as do the unordered characteristic-polynomial congruences, oriented diagonal congruences, degree bounds, absence of primitive first support, and nonscalar-axis witness. **Do not impose shortest-word existence or thin unit-slab nonconstancy solely on retained ranks**; those witnesses might have been removed. The next section supplies different exact witnesses.

## 3. Exact projected marked-word identity

Let the thin mask space be M={0,1}^3. Write A+C -> M for the exact possible thin mask sum, i.e. in each coordinate two unequal input bits force their maximum and two equal bits allow every output <= that bit. Fix one of the two sheets s. Let S_s be the set of actual nonzero first frequencies having nonzero projection on sheet s. A nonzero projected Fourier monomial exists at frequency g in degree l exactly when g is a sum of l elements of S_s (zero-frequency first factors do not improve a shortest word). This holds because on a single sheet multiplication is just multiplication of nonzero complex scalars, and linear combinations cannot create a projection absent from every monomial.

Define a flag F_s(A) when some first orbit from S_s has thin mask A, at ANY actual p-order rank. These are global flags, not first support at a selected rank. Let G_s(C) be the shortest word length of a frequency of thin mask C in the projected generating set on the thin product, with G_s(0)=0. Equivalently G_s(C) is the minimum sheet-projected degree among ALL actual p-ranks of mask C, including the constant at C=0. One inequality follows by projection of every actual word; the other follows by lifting each projected letter to an actual first orbit and taking its sum at some p-rank. Galois invariance gives all choices of thin unit representatives independently, so G_s depends only on the mask. Terminal separation supplies a first witness for every thin coordinate on each sheet; hence these lengths exist and are <=d. For C!=0, G_s(C)=1 iff F_s(C). The usual shortest prefix witnesses and upper inequalities hold on this eight-mask projected space:

    G_s(M) <= G_s(C)+1, whenever F_s(A) and A+C -> M.

Every nonzero C of length >1 has equality at a shortest first-letter/prefix decomposition (no projected zero letter is needed).

Let U_s(A) denote that the p-unit row block at mask A has a first projection on sheet s. Let X_s(U,M) denote the actual earliest projection on that sheet at p-unit frequency of mask M. Then the central identity is

    X_s(U,M) = min { 1 + G_s(C) : U_s(A), A+C -> M }.    (1)

Proof of <=: choose a first p-unit letter of thin mask A, and a shortest projected word of mask C; lift the latter to an actual word of some p-rank. For the desired p-unit target, if the lifted prefix has nonunit p-coordinate, choose the p-unit letter as its difference from the desired unit. If the prefix is unit, choose two units summing to the desired unit, possible since p is odd. The prefix's p-coordinate may be independently changed within its orbit by Galois substitution, preserving its projection and length. All thin choices are independent by CRT. Thus the product realizes the desired target with degree 1+G_s(C), even when C=0 (use the constant prefix). Proof of >=: in any shortest projected word to a unit p-coordinate, at least one first letter has unit p-coordinate because nonunits form a subgroup. Remove that letter (commutativity), project the remaining word to its thin mask C, and observe G_s(C) <= remaining length. Its thin sum with the marked first letter has mask M. This gives one term in the right side no larger than the left. Both inequalities prove (1), including exact equality at some witness.

This argument does not assume all first vectors are mixed or that both sheet word metrics coincide. Use it separately for each sheet. Its pure-coordinate corollaries used in the model are:
* if the marked p-unit first letter admits a pure sheet-s vector, then PL_s(U,M)<=G_s(C)+1;
* any global F_s(A) can multiply a p-unit prefix of thin mask C to reach any p-unit target M in A+C, preserving nonzero projection and preserving a pure prefix. Thus X_s(U,M)<=X_s(U,C)+1 and PL_s(U,M)<=PL_s(U,C)+1.
* two copies of any first orbit of mask A can reach the p-zero row with any thin submask of A, by canceling p-components and choosing the thin sums independently; hence the corresponding sheet projection degree is <=2 there.

For every retained rank row with mask M, G_s(M)<=X_s(row,M), and if its first projection is nonzero then F_s(M). The flags cover every thin coordinate, and the actual p-unit row contains first witnesses on both sheets. No converse flag implication at any one retained rank is assumed.

## 4. Residue and digit gates that survive rank deletion

For each prime ell use canonical residue partition f_ell of labels 0..d. The reduction of the Fourier characteristic polynomial at a prime over p gives the same unordered residue pair on all p-ranks of a fixed thin mask, even the origin pair when M=0. If F_s(M), some actual first pair contains label 1; therefore the p-zero block at M has a reduced pair containing f_p(1). This is a necessary gate for a global flag, without knowing its witness rank.

There is a stronger gate if a thin axis q is absent with state A=(2,2,3) and its bit belongs to M. Every actual first orbit with that thin mask is mixed rank one: otherwise two factors from a pure coordinate vector of its first space could produce a pure degree-two vector at the q-axis, contradicting its mixed W_2. It upgrades at W_2 by the unit lemma. Thus F_s(M) implies F_other(M), and the p-zero residue pair at M must equal the unordered pair (f_p(1),f_p(2)). This gate applies even if the global first witness was not retained.

The all-odd uniform slab theorem of A42 still supplies two necessary conditions independent of rank deletion. First the p-unit slab has nonconstant unordered p-residue pair; that entire slab has been retained. Second the residue partitions on nonprincipal labels have no greatest (coarsest) member: if f_i coarsened all f_j, every nonzero coordinate change in the punctured CRT product would preserve the i-residue pair, making it constant on the connected punctured product and contradicting uniform slab variation. In the model require for every i some j and distinct nonprincipal labels u,v that coincide modulo j but differ modulo i.

All partial Fourier-digit implications with first prime p are valid on the retained cube, since its full unit slab is retained. The trace of the ternary indicator and, when all that slab is diagonal, the separate binary diagonal transforms satisfy the exact digit lemma in the previous manuscript. For a thin first prime i, a residue-independence test limited to retained ranks would be unsound. Instead only use a sufficient **global refinement gate**: if the partition f_j on nonprincipal labels refines f_i, then every j-coordinate change anywhere on the full i-unit slab preserves the unordered i-residue pair, by the characteristic-polynomial congruence modulo j. Thus the actual trace on that full slab is independent of j by partial digit rigidity. Restrict its consequence to the retained edges. Do not impose the separate binary implication for thin slabs, nor their nonconstancy, nor other restricted-row tests. These deliberate weakenings preserve necessity.

As before abstract actual trace colors can represent equality of actual sums of integer labels; distinct pairs sharing a label or two different scalar pairs must have distinct colors. Other equalities are permitted. Neither numerical prime sizes nor p-adic divisibility assumptions enter the model.

## 5. Exact computation and scope

[rankcube85_abstract.py](../sims/rankcube85_abstract.py), exact Git blob 52b4dd9da21dd3b1a088cff201b105271b11edd9. The parameter a is the **retained top-rank index, not the actual exponent**. Use a=3, giving four rows and 31 nonzero cells. Python 3, libz3 4.13.3.0 via ctypes, exact QF_BV. The code adapts rankcube85.py by deleting intermediate-grade/mixed-first/shortest-word existence constraints on retained cells, strengthening the upgrade bound, adding global projected flags and exact marked-word minima, and using the safe residue/digit gates above. The optional flags --connected and --primitive are disabled, and --common means all sheet shapes (it only disables the forced-pure constraint).

    for d in 4 5 6 7 8 9; do
      for shape in A C L M S; do
        python3 rankcube85_abstract.py 3 "$d" "${shape}???" --common --timeout 120000
      done
    done

Global sheet exchange covers R by L. All 30 cases returned UNSAT in the exact local solver; [output table](rankcube85-fourrow.txt). The proof of necessity maps **every actual exponent e>=3** to one of these cases, without bounding actual exponent, prime magnitudes, or graph size. It does not assert that a graph of actual exponent e=3 realizes the compressed variables. The original full-rank theorem for e=2 and earlier e=1 result complete the stated layer-size family. No unresolved four-primary one-repeated lane remains at author level. The residual includes four-primary orders with at least two repeated primes and higher-primary counts.

[ProjectedWord85.lean](../sims/ProjectedWord85.lean), blob ac64cd55c779d3e0aeab544721ca09f4651e2cd7, five named declarations checked with Lean 4.36.0-rc2 and warningAsError=true: exact rank-order transport, two-copy retention, removal of a marked letter, the conditional min-plus equality, and unordered residue-pair refinement. Standard propext and Quot.sound only, two declarations axiom-free. The actual Fourier lifting, graph argument and exact solver verdicts remain handwritten/solver evidence, not an end-to-end kernel proof.

Independent mathematical review (particularly (1), the all-shapes axis upgrade and global residue gates), independent solver replay and scoped priority requested. No claim to resolve the unrestricted original conjecture and no new original-problem count.
