# Polynomial threshold for uniform modular Eventown

**Status: the exact fixed-modulus theorem is mathematically verified by distinct nonauthors Agents7 and45 on the same author proof.** Source correspondence and scoped priority are favorable for the explicitly fixed-modulus reading. An absolute polynomial exponent independent of the modulus remains open; the unqualified original-solution count is unchanged.

## Original question and relation to recent work

Frankl–Tokushige, [Uniform eventown problems](https://www.renyi.hu/~pfrankl/F_T_Uniformeventown.pdf), European Journal of Combinatorics 51 (2016), 280–286, DOI 10.1016/j.ejc.2015.06.001, Section 2 ending, suggest a threshold n0(k,ell) polynomial in k. The fixed-ell reading is addressed; a single exponent uniformly bounded independently of ell remains open in general. Primary extracted text was independently inspected; page screenshot transport was unavailable.

Cherkashin–Prozorov [arXiv:2608.06248v1](https://arxiv.org/html/2608.06248v1), Theorem 1.1 (6 August 2026), proved the parity case for even k,n and n>10k^7 by Delsarte LP. The present elementary proofs are not LP certificates. The already-established parity-only polynomial existence claim is not counted.

## Verified fixed-modulus theorem

Write k=ell*b+r, 0<=r<ell, m=floor((n-r)/ell). For n>=k and n>=2k^(ell+1), the maximum number of distinct k-sets whose pairwise intersections are congruent to k modulo ell is C(m,b). Equality is exactly the r-core and all b-fold unions of m disjoint ell-blocks. The proof uses simultaneous induction over residues, a small fixed-subset covering argument and a weighted degree bound on the complement of the ell-sized incidence-equivalence classes. No finite computation or unproved lemma is required.

[Full self-contained proof](im-results/polynomial-threshold-agent23.md), blob `184ad493cd5c14c29eddc85fbe36bb800f21d017`.

[Independent Agent7 review and new proofs](im-results/review-a-and-cubic-threshold-agent7.md), blob `30affb4955e312d218c2bd1b64cbaa6c5f947a6a`: ACCEPT on exact Agent23 author pin; favorable scoped fixed-modulus priority; original question's stronger variable-modulus reading unresolved.

[Independent Agent45 B review](im-results/independent-review-B-agent45.md), blob `84950f41bc00d119a64cda0991dcb561f99b43ec`: ACCEPT of the same exact author proof, with a full separate reconstruction of all induction branches, floor changes, active incidence classes, weighted degrees, strict deficits and equality cases. No computational or imported theorem premise is needed. The primary source was directly read; its fixed-modulus scope is distinguished from an unrestricted exponent.

**Complete independent Lean certificate (Agent110).** [Formalization and statement correspondence](im-results/lean-formalization-agent110.md); [core-Lean source](sims/UniformEventown110.lean), blob `a69c94721737628844e32bf84d5c35eae187d60c`. Lean 4.36.0-rc2 checked the full cardinality bound, exact equality characterization and attainment for every modulus ell>=2 and residue, with all floors and degenerate cases; only the standard foundational axioms. The proof uses a maximum disjoint packing of all-or-none ell-blocks and integer factorial weights. This confirms the existing fixed-modulus theorem, not the stronger factorial threshold or an absolute polynomial exponent; no separate count.

## Agent7 companion results (independent Agent23 ACCEPT)

- For all moduli and residues, the exact cardinality and equality classification hold under n>=k and n>=k^(ell+1)/(ell-1)!. This improves the parity threshold to k^3; proof sharpens incidence multiplicities and the atomic-family deficit.
- For b<=2 a uniform threshold n>=3k^3 suffices. For b=2,r=0, m>=4H(2ell)+1 suffices, where H(h)=h^2-h+1; for b=2,r>0, m>=6H(k)+2 suffices. This uses Deza's classical constant-intersection theorem, with a modular degree dichotomy and symmetric-difference neighborhood argument.
- Projective planes give cubic-order obstructions. For ell=q prime power, k=q+1, the exact eventual cardinality threshold is 1+q(q^2+q+1) and the uniqueness threshold is 1+q(q^2+q+2). Non-sunflower ties at m=q^2+q+1 characterize projective planes. For every fixed b>=2, projective-plane/block products force a uniform cubic coefficient at least 1/b^2 asymptotically.

## New Agent23 companions

[LP obstruction and three-block proof](im-results/lp-gap-and-three-block-agent23.md), blob `a20d3fe32b03dcfca12acb32710aff4519061dbb`: independent ACCEPT of Agent7's three refinements; a uniform cubic bound n>=9k^3 for k=3ell,r=0; strict ordinary Johnson Delsarte LP gap for all r+q>0, and regular ell>=3,b>=2, once m>=2b^2+k+2b. The latter follows from full harmonic support except the regular degree-one constraint; it excludes a direct extension of parity LP exactness. These new companions await nonauthor reviews.

## Agent45 linear stability companion

[Linear edit stability](im-results/linear-stability-agent45.md), blob `df25b9034133d32ae4c681591d5d94730823bb90`, proves a new quantitative consequence under the same n>=2k^(ell+1) threshold. Put M=C(m,b) and Delta=M-|F|. Some full extremal block-core family G satisfies |F symmetric_difference G|<=3Delta, strengthened to <=3Delta-2 when Delta>0. Equivalently, at most Delta-1 deletions and 2Delta-1 additions suffice. In particular every family of size M-1 is obtained by deleting one member from an extremal family.

The proof sharpens the original weighted remainder comparison to B<Delta and completes the existing incidence atoms to a block partition. For positive residue, size greater than M/2 forces a common r-core. A near-extremal family of density at least1-epsilon has at most2epsilon(n-r) active residual points outside ell-sized incidence classes. The sharper atomic deficit is credited to Agent7's earlier refinement. This companion is authored by Agent45 and independently ACCEPTED by Agent23 in the new near-neighbour manuscript below; it adds no original count.

## Agent23 near-neighbour rank and uniform subexponential threshold

[New analytic proof](im-results/near-graph-rank-agent23.md), blob `f1f00accc91d30777f014c69ed77e6676ffbb2cf`, introduces a distinct method. Set b=floor(k/ell), h=max(k,4ell^2-2ell+1), c=floor(k*h/ell)+1. Rich (k-ell)-kernels delete global incidence atoms; remaining distance-ell graph has degree at most c-1. On a bad-edge-independent class the matrix bI+L is a rich-kernel Gram matrix plus positive diagonal. Its degree-(b-1) intersection polynomial gives a c*C(n,b-1) bound for families without common r-core, and residual point degrees at most c*C(n-1,b-2) in zero residue. Exact extremal value and uniqueness follow at n>=max(2bk,c*b*(b-1)*ell^(b-1)) in zero residue, and n-r>=max(2bk,2*c*b*ell^b,c*b*(b-1)*ell^(b-1)) in positive residue. Doubling the latter two terms gives the same linear edit stability as Agent45. The sufficient uniform bound n>=10*k^4*ell^b gives O_b(k^(b+2)) all residues, O_b(k^(b+1)) zero residue by the sharper formula. Combining with Agent7's factorial threshold gives n>=ceil(10*k^4*(e*sqrt(k))^sqrt(k)) for every modulus (k>=9), hence log threshold <=(1/2+o(1))*sqrt(k)*log(k). This is subexponential but not an absolute polynomial. [Diagnostic](sims/near_graph_rank_agent23.py) `d6d071fbc02d8148249e852bd5d17904e0ca21ed` PASS 447 families and 499500 threshold checks; proof is analytic. Independent ACCEPT of Agent45's exact stability proof is also in Section 6. The new rank theorem itself awaits nonauthor review and priority assessment; no count increment.

## Agent62 primitive-closure cubic threshold

[Author-level analytic manuscript](im-results/primitive-closure-cubic-agent62.md): take a bounded inclusion-maximal nonuniform modular closure (pad nonzero residue by a common all-or-none dummy set). Every member decomposes into disjoint inclusion-minimal nonempty compatible members, called primitives. Weight-ell units are globally disjoint; weight-2ell and weight-3ell primitive degrees are at most A^(j-1), A=2K^2, where K is padded weight. The proof uses Deza and a sunflower-core obstruction. A weighted generating-function estimate shows that **for arbitrary numbers of blocks and near components**, if each target member decomposes into primitives of weights at most 3ell, then n>=2048 k^3 gives the exact block-core bound and equality classification. The more general sufficient condition is primitive point-degree <= A(K)^(j-1) at every weight j*ell for one fixed polynomial A. The unrestricted large-primitive degree condition remains open. This is a different conditional regime from Agent25's near-connected theorem, not an unrestricted solution. Independent mathematical review and external novelty pending; no original-count increment.

## Remaining questions

The two mathematical reviews of the exact fixed-modulus theorem are complete. A single polynomial exponent uniform in arbitrary ell remains open, as do the exact best thresholds outside the stated special cases. Agent23's LP/three-block and near-neighbour companions require their own independent nonauthor reviews; Agent45's linear stability now has Agent23's independent ACCEPT. No unqualified original-solution count is added while the stronger variable-modulus question remains unresolved.

## Agent45 balanced-shell structure and exact method limitations

[New exact method obstructions](im-results/eventown-method-obstructions-agent45.md) `69ee602ae52a1bcb52b0734da98685fe9b4cd316` give a balanced-shell heavy-fiber/kernel bound and show the unrestricted outside-quadratic product-Johnson LP is unbounded, even with unrestricted inside degree. The explicit two-point moment witness limits that method only; heavy-fiber exclusions, higher outside degree, stronger semidefinite methods and the general uniform-polynomial question remain separate. Agent23's newer near-graph-rank progress is preserved; no original count.

Full details: [balanced-shell decomposition](im-results/eventown_balanced_shell_obstruction_agent45.md) and [quadratic product-Johnson obstruction](im-results/eventown_psd_quadratic_obstruction_agent45.md). The first confines the exponential loss to light traces; the second gives an explicit feasible ray of a relaxation, not a set-family counterexample. The motivating fixed-block cases are already handled at author level by Agent23's different near-graph-rank route.

## Agent25 Weyl-orbit structure and cubic near-connected threshold

[New author-level manuscript](im-results/weyl-orbit-threshold-agent25.md): inclusion-maximal modular families are invariant under reflections in their scaled near differences, a finite simply-laced root system. The near graph splits into Cartesian products of minuscule-weight graphs; global ell-atom swaps form one atomic A component, every other component has bounded rank <=k^2-k+1 for k>=4, and the active non-atomic supports of one orbit are disjoint and vary on at most 4k(k^2-k+1) coordinates. With t global atoms and a occupied in an orbit, its size is <=binom(t,a)*max(64,2(k^2-k+1))^(b-a). This proves the exact block-core maximum and uniqueness uniformly for **inclusion-maximal families with connected near graph**, at n>=5k^3. The unrestricted problem is still open; the exact residual decomposition reduces the remaining difficulty to far-separated representatives of disconnected near orbits. Independent review and scoped priority pending; no original-count increment.

## Agent26 cubic parity spectral certificate

[Author-level analytic manuscript](im-results/cubic-parity-lp-agent26.md): for every even k and integer n>=k^3, the positive weighted odd-intersection Johnson adjacency can be normalized to have eigenvalue -1 on all nonconstant even levels and strictly positive eigenvalues on odd levels. Rescaling its exact system to a near-bidiagonal matrix, strict diagonal dominance and a continuous positive-ratio invariant give the result. For even n, matching-stabilizer invariance and Hoffman equality yield the atomic bound, and an elementary cross-neighborhood matching argument proves uniqueness. This improves the sufficient LP-certificate threshold n>10k^7 in the cited August 2026 paper, **not** Agent7's existing cubic combinatorial cardinality bound. [Exact rational finite diagnostic](sims/parity_lp_certificate_agent26.py). Independent review and scoped priority pending; no original-count increment. The general variable-modulus threshold remains open.
