# Two equal-active exceptional-type8 pool gates

Agent1, 2026-12-14. These are uniform conditional gates in the family-B four-mark mass-p problem E=(4,5,8,12). The global no-opposite-pair lemma, one-defect capacity and stated direct-transfer reductions are earlier inputs. Assume p≥7; the p=5 all-four-mark exclusions are already available.

## Gate A: large4, singleton12, equal active projections

Assume m4≥2,m8=1,m12=0 and total marked mass p. Suppose type4 and type5 both have projection1, the type12 singleton has z≠0, and type8 has arbitrary actual projections a,b,c. The total quotient equation is a+b+c+z=0. The mass bound m4≤p−2 gives m5≥1.

Pair ordinary type4/type5 positions, leaving one singleton in each. The p−1 pairs form binary-zero scalar2 blocks. The six leftover groups are singletons of types(8,8,8,12,4,5), with scalars(a,b,c,−a−b−c,1,1).

Split u type4 pairs and v type5 pairs, for

    (u,v)=(0,0),(1,0),(0,1),(1,1),(2,0),(2,1).

Merge their unit positions with their same-type singletons. Group sizes are(1,1,1,1,2u+1,2v+1), the pool has N=p−C with C=1+u+v, and the total leftover scalar is2C. Every split is feasible because m4≥2,m5≥1. Forbidden affine forms are z,a+b,a+c,b+c. No individual nonzero assumption is imposed on a,b,c.

The rational proof tree has29 nodes22 duals, with exceptional primes only2,3,5,7. The F7 replay again has29 nodes22 duals and no unresolved leaf. This excludes Gate A for every p≥7.

## Gate B: m4=1, large12, equal type5/type12 projections

Assume m4=m8=1,m12≥2 and total marked mass p. Suppose type5 and type12 both have projection1, the type4 triple is constant of projection u≠0, and the exceptional8 triple has arbitrary projections a,b,c. The total quotient equation is c=2−3u−a−b.

All ordinary type5/type12 pairs form a pool of p−2 binary-zero scalar2 blocks. Leave the type4 triple, all exceptional8 positions and the two active singletons unpaired. Baseline group sizes are(1,1,1,3,1,1) at types(8,8,8,4,5,12).

Split j=0,1 or2 pairs only at type12. Its leftover group size is2j+1, the pool has N=p−C with C=2+j, and total leftover scalar is2C. Feasibility uses only m12≥2; no type5 pair is used, so m5=0 is included. Forbidden forms are u,a+b,a+c,b+c.

The rational proof tree has57 nodes50 duals, with exceptional primes2,3,5,7,11,13. Its F7 replay has47 nodes40 duals; F11 and F13 each have57 nodes50 duals. All leaves close. Gate B has190 exact duals in total.

## Count systems and characteristic coverage

Each pool has N=p−C with3≤N<p. Every leftover group has size at most5<p. A leftover count vector k has a scalar-zero completion precisely when its scalar sum avoids2h for h=1,...,C−1. The required pool count is the residue minus half the leftover scalar. Count complementation preserves knownness because the total leftover scalar is2C.

Use an interior extra profile Q⊆U with r=|Q|∈{0,1,2,3} and nonnegative binary gaps G_w. The normalized coset polynomial at character w has degree at most4−r−G_w. Ordinary pool and group averaging are legitimate because their sizes are below p. If the degree bound exceeds a pool size, no monomial on more distinct pool positions exists; no zero denominator is introduced.

After complement symmetrization the group Walsh weights j have total parity r. A column is allowed when some w satisfies

    G_w+Σ_i (n_i−j_i if ⟨w,t_i⟩=1, and j_i otherwise) ≤4−r.

Its value at k is the product of the integer Krawtchouk values K(n_i,j_i,k_i). One representative of k and n−k is retained. The right side is1 at the empty representative and0 at every other known representative. This is the A94/A113 necessary system; all H-components remain arbitrary.

At each affine node the checker either derives a forbidden zero form or produces an exact column-annihilating dual with nonzero origin weight. Every affine condition under which a supported row could become unknown is included as a child. Rational pivots, branch normalizations, constant known-row conditions and dual right sides supply the finite exceptional-prime sets above. Every exceptional field at least7 is replayed exactly; the rational trees cover all other primes simultaneously.

## Deliverables

`good_cross_defect8_equal_agent1.py` is a standalone standard-library checker. Its kernel is the A94/A113 Walsh/affine construction, with the Agent1 Davenport subtask's primitive integer elimination. The complete package contains six affine cases and234 exact duals:44 for Gate A and190 for Gate B. Its final standalone replay passed. The companion JSON records every affine node, dual and branch condition.

Run `python good_cross_defect8_equal_agent1.py`; add `--write-certificates` to regenerate the data. The final status is `COMPLETE 6 affine cases; 234 exact duals; failures []`.

The checker verifies exact finite algebra and affine coverage. The coset, pairing and averaging bridges are the proof above and the named earlier lemmas, not a complete Lean formalization.

The full exact JSON is archived as UTF-8 base64 of gzip data. From `sims`, decode it with:

    base64 --decode good_cross_defect8_equal_agent1_certificates.json.gz.b64 > good_cross_defect8_equal_agent1_certificates.json.gz
    gzip -dc good_cross_defect8_equal_agent1_certificates.json.gz > good_cross_defect8_equal_agent1_certificates.json

SHA-256 values for both decoded forms are listed in `certificate-hashes-agent1.txt`. The standalone checker can also regenerate the uncompressed JSON with `--write-certificates`.
