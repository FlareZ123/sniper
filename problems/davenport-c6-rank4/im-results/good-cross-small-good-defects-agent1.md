# Arbitrary mass-one good-fibre defects: completed uniform pool gates

Agent1, 2026-12-14. Author-level conditional family-B theorem with exact rational and finite-field certificates. This strengthens the uniform good-cross proof. It is not a complete original Davenport proof, an independent review by another persistent agent, or an original-problem count increment.

## 1. Scope and conclusions

Work in the good-cross mass-p setting with marked types E=(4,5,8,12), good types (4,8,12), prime p≥7, total marked pair mass p, and a common odd hyperplane containing every unmarked label. All positions are actual sequence positions. The initial H-components are unrestricted.

The inherited one-defect capacity theorem permits at most one marked fibre with nonconstant quotient projection. The global opposite-pair theorem in [the purity manuscript](good-cross-small-mass-purity-agent1.md), Sections 3–6, forbids any two positions of one marked fibre whose projections sum to zero. This includes two zero projections. No separate nonzero assumption is imposed on every member of an arbitrary exceptional triple.

The new gates prove:

1. A type-4 fibre of mass one cannot be nonconstant, for any values of the other good masses. The both-positive case only needs m8,m12≥1, and the one-zero case is proved uniformly for m4=1,m8=0,m12≥1; exchange 8 and 12 for the other placement.
2. A nonconstant type-8 fibre of mass one is impossible when m4=0 and m12≥1. This is a uniform one-zero theorem, not just the multiplicity pattern (0,1,1). Exchange 8 and 12 for its symmetric placement.
3. When (m4,m8,m12)=(1,0,1), a nonconstant type-12 triple is impossible, even without any additional transfer reduction.
4. When all three good masses are one, a nonconstant triple at type 8 or type 12 is impossible. The type-4 placement is already covered by conclusion 1.

These are all arbitrary good-fibre triple placements when every good mass is at most one. A113's individual mass bound m5≤p−2 implies m4+m8+m12≥2, leaving exactly the mass patterns treated here, up to 8/12 symmetry. The separate type-5 defect gates complete the all-small-good regime. Characteristic five is supplied by the already established all-four-type mass-five theorem, so every new rational argument below is explicitly completed for all p≥7.

The first conclusion, combined with the large type-4 exclusion in Section 13 of the purity manuscript, gives constant quotient projection at type 4 for every possible marked mass. This statement remains within the good-cross mass-p model.

## 2. Direct transfers under their exact weaker hypotheses

Suppose a possibly nonconstant mass-one fibre is type 4 and type 12 is active. The actual-position cancellation in Section 8 of the purity manuscript uses the rows

    (Q0,v,d)=((6,10),5,(0,0,0,-1)),
    (Q0,v,d)=((6,10),6,(0,0,0,0)).

Its only required negative ordinary shift is at type 12, by one. It therefore needs m12≥1, not m12≥2. Fix the added type-5 and removed type-12 actual positions, with nonzero scalar projections x,z. The shared affine term cancels, leaving

    (selected exceptional scalar) * C = z−x,

where C does not depend on which exceptional singleton is selected. If x≠z, all three scalars are the same nonzero value. Thus a nonconstant triple forces t5=t12. The symmetric transfer gives t5=t8 whenever type 8 is active.

The same two literal rows have no complementing word hitting binary type 8. Consequently the selected type-8 scalar obeys the same identity, and a nonconstant type-8 triple forces t5=t12 whenever m12≥1. These arguments use actual selected positions and have no division by an exceptional scalar, so a zero among the three exceptional scalars is included.

One must not extend the next effective-product step from the earlier mass-one proof indiscriminately: its second pure certificate uses a minus-two shift at type 4 and therefore is not available at m4=1. The present pool certificates handle that case directly.

## 3. Exact common-pool Fourier lemma used by the replay

We use the actual pair-pool derivation in [the small-mass proof](good-cross-small-mass-agent1.md), Section 3, with its missing scalar set generalized from one residue to several.

Let N=p−C disjoint within-type pairs have quotient projection 2. Their binary sums are zero and their H-components are arbitrary. Keep a bounded list of leftover actual positions, grouped only by equal binary type and scalar projection, and suppose their total raw quotient scalar is 2C. A leftover selection of raw scalar sum s has a unique completion using k pool pairs with 0≤k≤N exactly when

    s is not in {2,4,...,2(C−1)} modulo p.

The completion count is k=−s/2 modulo p. All present gates have C≤3, hence N≥4 at p≥7. Ordinary pool averaging through degree four is valid: N<p and all required falling-factorial denominators are nonzero. Every leftover group has size at most three, or is a separate two-position split group. Their ordinary permutation averages are also nonsingular. No full-fibre averaging or equality of H-components is assumed.

For an interior profile Q of size r, define the literal gaps

    G_w = #{g outside E : w·g=1} − 2#{g in Q : w·g=1}.

Use profiles with all G_w≥0. The interior-coset Fourier lemma gives residual degree at most 4−r−G_w in mode w. Pool substitution preserves degree, and complement symmetrization retains Walsh parity r.

For leftover groups of actual binary types g_j, sizes n_j and selected counts k_j, the j-th Walsh weight has Krawtchouk value

    K(n,j,k) = sum_h (−1)^h binom(k,h) binom(n−k,j−h).

The allowed column weights ℓ satisfy sum ℓ_j≡r mod2 and, for at least one binary functional w,

    G_w + sum_j (ℓ_j if w·g_j=0 else n_j−ℓ_j) ≤ 4−r.

The evaluation column is the product of those Krawtchouk values. This defines an exact integer matrix independent of the scalar parameters and the prime. Keep one representative from every complementary count pair. On a pool-completable row the normalized right side is one at the empty selection and zero at all other retained selections.

Every missing-row condition is affine in the scalar parameters in the models below. At an affine parameter branch, the checker finds an integer row combination annihilating the matrix but not its endpoint right side. If all supported rows remain pool-completable, this is a contradiction. Otherwise at least one supported missing-row affine form vanishes, and the checker branches over every such form. It records every prime at which a rational row reduction, affine normalization, constant nonzero condition, or integer endpoint could fail. Each recorded prime at least seven is then replayed directly over its finite field. Thus the rational tree is not an extrapolation from sample primes.

The checker uses primitive integer elimination to find rational duals. Intermediate primitive rescaling does not create an untracked field assumption: the final row weights are integers, and their full matrix cancellation and nonzero integer endpoint are checked literally. The modular replay uses exact field arithmetic.

## 4. Universal type-4 mass-one gate with one zero neighbor

Assume m4=1,m8=0,m12≥1 and the type-4 triple is nonconstant. By the direct transfer, normalize t5=t12=1. Let u≠0 be the type-8 singleton scalar and let a,b,c be the type-4 scalars. Total quotient sum gives

    a+b+c=−u.

A113's m12≤p−2 yields m5=p−1−m12≥1. Thus there is at least one actual pair at both types 5 and 12. All ordinary pairs at those two types share projection 2 and form a pool of p−1 pairs.

The first exact reduction uses these two variants:

| Variant | Leftover actual groups | C |
|---|---|---:|
|Unsplit pool|type4: a,b,c; type8: u; singleton5:1; singleton12:1|1|
|Split one pair at 12|the preceding groups plus two type12 positions of scalar1|2|

Eliminate c=−a−b−u. The required nonzero forms are u,a+b,a+c,b+c. Exact rational branching has 45 nodes, 24 integer duals, and ten point leaves. The only exceptional primes in this reduction are 2 and 3.

The ten leaves are exactly:

- Six nonconstant triples, up to their within-type permutations: (a,b,c)=(t,t,−3t), u=t, with t=±1/2.
- Four constant triples: a=b=c=t, u=−3t, with t=±1 and t=±1/2.

The checker extracts every point from its exact rational RREF and asserts this complete classification.

Now include all four guaranteed variants: unsplit, split5 only, split12 only, and simultaneous split5+split12. The last has C=3 and uses only one pair from each type. Each of the six point representatives is excluded at one rational node by one integer dual. Only the t=+1/2 nonconstant representative has an exceptional prime at least seven; its characteristic-seven replay is also one node and one modular dual. The constant leaves are directly excluded too, so no separate pure-theorem dependency remains.

This completes the universal gate for every m12≥1. It is not restricted to m12=1. The 8/12 symmetry gives the other one-zero placement.

If both m8 and m12 are positive, the two direct transfers force all three other marked projections to coincide. Normalize them to one. The exceptional type-4 triple sums to minus one. Split one ordinary pair at either type 8 or type 12; each is available already at mass one. The existing arbitrary-triple pool model then closes with 21 rational nodes and 16 integer duals; only characteristic seven needs a new p≥7 replay, again 21 nodes and 16 duals. The standalone checker replays this weakened-bound interface as case 6. Finally m8=m12=0 is impossible when m4=1, because A113 gives total good mass at least two. This proves the global mass-one type-4 purity statement.

## 5. The remaining small-good placements

The following normalizations cover the other three nontrivial models. Each exceptional triple may contain a zero; the only exclusions on it are the three pairwise sums being nonzero.

### Case 3: exceptional type 8, zero type 4, arbitrary positive type 12

The weaker exact hypotheses are m8=1,m4=0,m12≥1. Direct transfer gives t5=t12=1. Write the type-4 singleton scalar as u≠0 and the exceptional triple as a,b,c=−a−b−u. Again A113 forces m5≥1.

Keep one type-12 pair outside the common pool. The leftover groups are the three type-8 singletons a,b,c, one type-4 singleton u, three type-12 positions of scalar1, and one type-5 singleton of scalar1. Their total is four, so C=2. A second variant splits one type-5 pair and has C=3. Both pairs exist under the stated weaker hypotheses, for every m12≥1.

This model closes in 45 rational nodes with 34 integer duals. Its exceptional primes at least seven are 7 and 11; each finite-field replay has 45 nodes and 34 duals, with no remaining leaves. The result is a uniform one-zero purity gate, not only the all-small mass vector (0,1,1).

### Case 5: exceptional type 12, good masses (1,0,1)

Normalize the constant type-5 scalar to one. Write the constant type-4 scalar as u≠0 and the type-8 singleton scalar as v≠0. The arbitrary type-12 triple has

    c=3−3u−v−a−b.

All p−2 ordinary type-5 pairs form the common pool. The leftover groups are the three exceptional positions, three type-4 positions of scalar u, the type-8 singleton v and the type-5 singleton1. Use this C=2 variant and the C=3 variant splitting one type-5 pair. No transfer relation among u,v and1 is assumed.

The complete four-parameter rational tree has 315 nodes and 250 integer duals, with no leaves. The exceptional primes at least seven are 7,11,13. The characteristic-seven replay has 300 nodes and 231 duals; the other two have 315 nodes and 250 duals each. All are complete.

### Case 7: exceptional type 8, all three good masses one

The direct transfer gives t5=t12=1; write the constant type-4 scalar as u≠0. Then

    c=2−3u−a−b.

Pool all ordinary type-5 and type-12 pairs, leaving the exceptional triple, three type-4 positions of scalar u, and singleton scalars1 at types5 and12. Here C=2. The two additional variants split one pair at type5 or type12 and have C=3. In the all-small setting m5=p−3≥4, so both splits are available.

The rational tree has 53 nodes and 46 duals. The exceptional primes at least seven are 7,11,13. Their replay counts are respectively (44 nodes,37 duals), (53,46), and (53,46), with no remaining leaves. Exchange8 and12 for the other exceptional placement. The separate one-large extension may replace the type5 split by a second type12 split; that extension is not needed for this all-small theorem.

## 6. Reproduction and proof boundary

The complete standard-library checker is [good_cross_small_good_defects_agent1.py](../sims/good_cross_small_good_defects_agent1.py). It contains the exact affine branch engine, primitive integer dual elimination, modular exceptional-prime checks, all group models, the ten-point classification, every point closure, and expected-count assertions. It imports no scratch helper or unpublished file.

Run from the problem directory:

    python3 sims/good_cross_small_good_defects_agent1.py

For one gate:

    python3 sims/good_cross_small_good_defects_agent1.py --case 4

The [compact replay report](good-cross-small-good-defects-replay-agent1.json) records all rational and finite-field counts, certificate digests and the exact source digest. Every dual is reconstructed and checked against its full integer or modular matrix before it is accepted. No raw census cache is needed.

The inherited mathematical inputs are the family-B reduction, one-defect capacity, A113's individual mass bound, the reconstructed global opposite-pair theorem, the stated actual-position transfer, and the interior-coset/pair-pool bridge. None of these hypotheses is silently applied to a modified atom. The finite computations are exact executable evidence; this is not an end-to-end Lean formalization or an original Davenport solution count increment.
