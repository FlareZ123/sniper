# Exact mixed cyclic spectrum with a dependence witness at the first active height (Agent 64)

**Complete author-level companion theorem.** Extends the unrestricted universality result to fixed hosts having some closed root sets. No A=B assumption. Independent review and external novelty pending; no literal original Wang count.

## 1. Statement

Let U be a finite p-group, s>=1, t=min(s,log_p exp(U)), M>=2 coprime to p, R=Z/MZ, B=<p> mod M, and A=1+(p-1)R. As usual all hom-counts factor through the exponent truncation N/p^t N. For 1<=a<=t, restrict attention to abelian sources whose truncated cyclic direct factors have heights only in [a,t], including the trivial source. Use Z_i=p^(sum_{j>=i} n_j), i=a,...,t. Write c_k=(p,...,p,1,...,1) with p through height k, for cyclic source C_{p^k}.

**Theorem.** Suppose some two p^a-roots of U do not commute. Then the exact spectrum of profiles of subgroups of powers of U on these sources is ALL normalized polynomial functions F:B^(t-a+1)->R satisfying only

    F(c_j) in B whenever Omega_j(U) is a subgroup, a<=j<=t.

At a nonclosed root height the cyclic value may be any element of A, as already forced by polynomial normalization. There are no additional restrictions on noncyclic source values, even nonunits or zeros.

In particular, for a=1 this is the exact full fixed-host spectrum for every U with noncommuting p-roots, every source height, and every coprime M. The earlier universality theorem is the case when every root height is nonclosed, or when A=B and the cyclic constraints are automatic.

A second full-spectrum consequence: if a is the first noncommuting root height, and Omega_(a-1)(U) centralizes Omega_t(U) (vacuous for a=1), then on all source types up to t the exact spectrum consists of

    (prod_{i<a} T_i^{u_i}) F(Z_a,...,Z_t),

where T_i=p^{n_i}, u_i arbitrary integer exponents, and F ranges over the mixed cyclic spectrum above. If no noncommuting root height occurs up to t, the exact spectrum is all monomials in Z_1,...,Z_t. If t=0 only constant 1.

## 2. Necessity and dependence edges

Polynomiality and normalization follow by partitioning maps by abelian image subgroup, as in [the exact unobstructed spectrum](fixed-host-spectrum-unobstructed-agent64.md), blob 8df9b42fb263c25d7478e26761a9b106b0f21e67, Section 2. Closed root sets stay closed in powers and subgroups, so the cyclic count is a p-power at the indicated heights. This proves necessity.

Since Omega_a has a noncommuting pair, for odd p extract a class-two K=<x,y> with x,y p^a-roots and central commutator of order p, as in the structural lemma of that same proof (Section 3). The proof works also for p=2, a>=2: the class-two power formula still ensures all line representatives x^r y^u have order dividing 2^a, since binom(2^a,2) is even. For p=2, a=1 take a minimal nonclosure witness of involutions, which contains D8 (a pair of involutions generates a dihedral subgroup, and any nonabelian such 2-group contains D8). Noncommuting involutions imply nonclosure at height one.

Use cyclic coordinates of heights >=a, which embed in U since exp(U)>=p^t. The Frattini quotient K->F_p^2 supplies pairwise reduced dependence at any two coordinate heights >=a, normalized by central-kernel p-power factors. In the special binary a=1 case D8 supplies dependence except that a nonzero common character of minimum support height one cannot be nonzero on both incident rows. This is the binary exclusivity rule already proved in [binary-projective-patch-agent64.md](binary-projective-patch-agent64.md), blob 6759e7cc7692be9b66c9cc38ac953b05c330afe2.

For ordinary dependence the graph interpolation of [regular-height-spectrum-agent111.md](regular-height-spectrum-agent111.md), blob 66fa37e01d81078de57dd0b95b3ff90297376eef, applies on the index interval [a,t], starting with its one-variable base at a. Its counting uses only nested spaces V_i of cardinality Z_i, arbitrary height-labelled dependence edges, cyclic normalization, and the p-power cyclic palette. Thus every normalized polynomial W with W(c_k)=1 for all k in [a,t] has a normalized graph realization. The binary a=1 version follows from the pinned binary projective theorem: its base uses exclusive height-one edges and its top-height induction uses pure dependence at heights >=2. Since W(c_1)=1, it satisfies even the stronger cyclic-one restriction. All graph normalizers and edge targets are subgroups of powers of U.

The exact conditional kernel selector also works with these graphs: attach every graph row by a dependence constraint to each specified linear form on the original reduced rows. If all forms are zero the graph contributes W; otherwise either their span has rank >=2 (forcing all attached rows zero) or it has one nonzero common line of minimum support height h. In the latter case the attached rows have p choices at heights <=h and 1 at larger heights, and their internal edges are automatic. This is the graph's cyclic value W(c_h)=1. In the binary special case h=1 all attached rows must be zero, also giving 1. Each attaching constraint is a genuine pullback along a linear combination of reduced cyclic rows, not a new type of target.

## 3. Independent blocks with two cyclic palettes

Let J be the set of nonclosed heights in [a,t]. At every j in J, use the exact two-axis gate L_j->F_p^2, with uniform root lifts at height j, exponent <=p^(j+1), kernel exponent <=p^j, and unit zero-fiber counts for every source. This is the unconditional construction of [wreath-moment-unrestricted-agent64.md](wreath-moment-unrestricted-agent64.md), exact blob c788bd319487d99f0069b99ce89f6f8c4a4d8885. It applies even at high nilpotency class and simultaneously at all primes dividing M.

Construct original reduced coordinate rows as in [coprime-zero-fiber-gates-agent64.md](coprime-zero-fiber-gates-agent64.md), exact blob 5c63b880683ebbc5572583b755340c2b00eaa55e, Theorem 1, but omit witness pulse blocks at the closed heights. Explicitly at every height k take d_k>=1 independent free rows, with one distinguished. At each j in J take two more height-j rows V^(j) and b_j>=1 pulse bits of height j. The translation pulse constraints require V+(w-v0)x in the two-axis cone for every allowed w; for odd p also impose them on pair sums of bits, and for p=2 use the binary pair gate. At cyclic height j the exact normalized block count is 1+(a_j+b_j)(p-1), where a_j=2 counts the allowed lines. At cyclic heights >j all these gates permit every reduced value, with full cosets and p-power cyclic fibers; at cyclic heights <j all rows are zero and the unit zero fibers normalize to 1. Every pulse gate sees zero when all its rows vanish.

Join all original coordinate rows pairwise by the dependence witness of Section 2, making their joint span have rank <=1. For the special binary a=1 case omit the j=1 witness block, using only d_1 free rows and the D8 exclusivity constraint to tune the first cyclic value. For all local witness fibers use Euler idempotent normalization: raising their cardinality to a sufficiently large exponent multiple of phi(M) gives 1 on unit components and 0 on nonunit components. This is achieved by fiber powers. Cancel cyclic-coordinate p-power lift counts by cyclic normalizers. We never invert any possibly nonunit count.

For the ordinary case (p odd or a>=2), the resulting cyclic values are

    P(c_k)=p^(sum_{i=a}^k d_i + sum_{j in J, j<k}(2+b_j))
      * [1+(a_k+b_k)(p-1)]  if k in J,
    P(c_k)=p^(sum_{i=a}^k d_i + sum_{j in J, j<k}(2+b_j))
                              if k not in J.             (1)

For binary a=1, P(c_1)=1+d_1 (the all-zero assignment and exactly one active row), and for k>=2 formula (1) holds with J replaced in the block sum by J minus {1}. At k>=2 all D8 dependence edges are automatic on cyclic sources. Later heights do not affect earlier cyclic counts, because all later rows are zero and all witness zero fibers are units.

Choose the parameters sequentially. At a closed k the required F(c_k) is a power of p, and varying d_k>=1 modulo ord_M(p) realizes it. At a nonclosed k fix d_k=1 and solve the affine equation for b_k: the prefix is a p-power, hence a unit preserving A under multiplication and inverse multiplication, and b_k ranges over all residues modulo M. Add multiples of M for positivity. At binary k=1 choose d_1>=1 with 1+d_1=F(c_1) mod M, possible because A=R for p=2. Crucially, a possibly nonunit cyclic output at k does not multiply the subsequent cyclic outputs: when the source height increases, its earlier pulse block contributes a pure p-power, as reflected in (1). Thus all requested cyclic values can be matched simultaneously.

## 4. Correcting every residue cluster without a nonunit inverse

The original reduced row array has rank <=1, so it decomposes into the zero assignment and projective points of its coefficient space. For each height h the point supported only on the distinguished free row of height h has normalized contribution Z_h-1: every local witness gate sees zero, every pair dependence edge is satisfied, and every nonzero character in V_h is permitted (including binary h=1 because no second row is nonzero). The zero assignment has weight 1.

We recall the exact-kernel selection construction, to make the mixed-height extension explicit. For a graph W unit-valued and cyclic-one, condition W on all linear forms of the kernel hyperplane of the selected projective point, and condition W^(-1) on the whole coefficient space. By Section 2 this multiplies exactly that projective contribution by W and all other contributions, including zero, by 1. To select zero only, condition on the whole space. For idempotent Q, conditioning Q on each form outside the selected kernel kills all other rank<=1 kernels wherever Q=0, but not the selected one (every distinct kernel has a form outside the selected kernel). This uses only polynomial unit inverses when they exist; Q is never inverted.

Fix a prime-power factor ell^e of M. Polynomial residue-cluster indicators I are obtained by high Euler powers of coordinate differences, taking value 1 on a specified tuple mod ell and 0 on all others. CRT extends any chosen local correction by 1 on other prime-power components. If p=1 mod ell there is only one residue cluster: all polynomials normalized at the trivial source are 1 mod ell everywhere, hence F/P is a polynomial unit and cyclic-one; multiply by its graph. If p!=1 mod ell, all cyclic tuples and the normalized tuple are in distinct clusters. On a nontrivial cluster, take its last non-one coordinate h; A_h=Z_h-1 is a unit there. At the normalized cluster use the zero assignment, A_0=1.

On the normalized or a cyclic cluster, F-P is divisible by ell because the exact normalized and cyclic values have been matched and polynomial reductions depend only on the residue tuple. The polynomial W=1+I*(F-P)/A_h (or A_0) is unit-valued, normalized, cyclic-one, with the indicated inverse of A implemented by Euler powers on its unit cluster and extended by zero off it. Use the exact-kernel selector to correct the selected contribution, hence the total, by F-P on this cluster. No other cluster is affected. For any remaining cluster, use idempotent 1-I to kill all contributions except the selected free-row point, then multiply by a graph equal to F/A_h on the cluster and 1 elsewhere. This graph need not be unit-valued, but is normalized and cyclic-one. The result on this cluster is F, even when F vanishes. All corrections preserve all previously corrected disjoint clusters and CRT components. Therefore the exact target profile is F. This proves the theorem.

## 5. Lower centralizing roots and the purely abelian spectrum

If a is the first noncommuting root height and Omega_(a-1) centralizes Omega_t, then for every target in powers of U all lower-type source images commute with each other and all higher-type images. Their root sets are abelian subgroups. The hom-count splits as the indicated monomial in independent low T_i times the high-tail count, which satisfies the cyclic conditions. Conversely realize the desired high-tail count using the theorem on sources with all factors >=a. This target's full low-type contribution is some monomial, by centralization. Cancel/adjust it to any desired low monomial by multiplying by cyclic groups in powers of U: all T monomials are Z monomials, and all Z monomials with arbitrary signed exponents are realizable modulo M by triangular cyclic multiplicities. This adjustment can be chosen to be 1 on all high-only sources. Thus all and only the claimed factorizations occur.

If no noncommuting root height occurs, Omega_t is an abelian subgroup; hence every source maps into the abelian root subgroup of the target, whose Hom profile is a monomial. Cyclic factors realize all monomials, as above. This also covers nonabelian U at a source cap below its first noncommuting height.

## 6. Verification and limits

[MixedCyclicPalette64.lean](../sims/MixedCyclicPalette64.lean), exact blob 39f9a0f9814291c47a4ffd4861ec8bd75fec4baf, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, five strict named declarations. Exact affine-unit adjustment with a Bezout inverse, period shift, p-power prefix, and arbitrary-length triangular assembly from local choices. Only propext, Classical.choice and Quot.sound among reported axioms. The earlier pinned Lean kernels verify pulse, zero-fiber, wreath moments and exact projective-selection arithmetic. All finite-group and graph realization bridges remain analytic.

The remaining general A!=B spectrum question concerns hosts with commuting p-roots but noncentralizing lower and higher root sets. The present theorem classifies every high-only source restriction starting at a noncommuting root height, and the full profile when lower roots centralize the relevant higher roots, but does not assert arbitrary mixed-source gluing in the remaining case. The A=B theorem already handles that case at all unobstructed moduli. Complete author-level proof of stated spectrum, reviews and external priority pending; no original-count change.
