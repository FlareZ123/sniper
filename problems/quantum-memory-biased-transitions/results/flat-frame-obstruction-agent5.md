# A finite interaction bound for projector-complete flat block frames

Agent 5, 2026-12-14. New author-level companion to MO 519668. **Any finite pure-frame chain of the type below in dimension s has at most s-1 interactions, for every unequal rational pair of outcome probabilities.** In particular no arbitrarily long chain of this type realizes the biased 1/3,2/3 transition. No stationarity, finite phase alphabet, algebraicity, p-adic phase hypothesis, or backward-frame assumption is required. This is a genuine restricted-class obstruction, not the unrestricted arbitrary finite memory question.

## 1. Precise hypotheses

Fix positive coprime integers a<b and probabilities p=a/(a+b), q=b/(a+b). At cuts t=0,...,N let H_t be an s-dimensional complex Hilbert space, with an orthogonal decomposition into nonzero subspaces H_{t,i} of dimensions d_{t,i}. Fix an orthonormal basis of each subspace. The forward ray family L_t consists of unit rays each lying in exactly one of these subspaces, with every coordinate in that subspace having modulus 1/sqrt(d_{t,i}). Write L_{t,i} for the rays in H_{t,i}.

Assume **projector completeness within each flat block**: the real span of projectors xx* for x in L_{t,i} is the space of Hermitian d_{t,i}-by-d_{t,i} matrices with constant diagonal. This is the largest possible projector span for flat coordinate rays. In particular it holds whenever L_{t,i} contains all the normalized Cartesian phase grid rays (z_1,...,z_d)/sqrt(d), with each z_k independently ranging over any set of at least three distinct points on the unit circle. It includes the full continuous torus, arbitrary additional phases, and smaller finite spanning sets. The frame need not be finite, and its coordinates or phase ratios may be transcendental.

At each interaction t, let A,C:H_t -> H_{t+1} be one physical minority and majority block from the same input column, with

    A*A+C*C=I,   AC*=0.

These identities follow from the exact cyclic 3-state unitary in the question because the distinct two output rows share just that input column. A contraction norm bound on C follows from C*C<=I. Assume M_A=A/sqrt(p), M_C=C/sqrt(q) send every L_t ray to a unit ray in L_{t+1}. This is exactly the forward pure-frame transport property of A57/A13, but projector completeness and the orthogonal flat-block geometry are additional hypotheses. We do not assume there are any backward ray families, nor that the given L_t laws are tight. If one started from a tight frame of rays with fixed coordinate magnitudes in orthogonal blocks, those magnitudes would automatically be flat by taking the diagonal entries of the conditional tight average on each block.

**Theorem.** Under these assumptions N<=s-1. Thus such chains cannot occur arbitrarily long or bi-infinitely in any fixed finite memory dimension. The same proof applies to any rectangle-free two-outcome column with these identities, even if the remaining interaction blocks are not specified.

## 2. Flat block maps are row-monomial

For one fixed source block H_i of dimension d and a normalized branch M, write the output coordinates as linear forms L_r(x) in its d input coordinates. For rows r,u in distinct target blocks, L_r(x) conjugate(L_u(x)) vanishes for every x in L_i, since the output is supported in just one target block. This expression is complex-linear in the entries of xx*. Projector completeness implies all its off-diagonal coefficients vanish and the sum of its diagonal coefficients vanishes. If both row forms were nonzero, choosing a nonzero coefficient of each would force their indices to agree (otherwise an off-diagonal coefficient would be nonzero). Then both rows are supported in exactly that one coordinate, and the sum of diagonal coefficients is nonzero. Contradiction. Thus only one target block has any nonzero rows. It cannot have a zero row because every output ray has unit norm and every coordinate in its nonzero block has the fixed positive flat modulus.

If this target block has dimension e, each of its rows satisfies |L_r(x)|^2=1/e on L_i. The same span argument applied to the Hermitian quadratic |L_r(x)|^2 gives zero off-diagonal coefficients. Hence each nonzero row has exactly one nonzero entry, of modulus sqrt(d/e). No assertion about column uniqueness is made yet. The conclusion is valid even when L_i is a finite set and disconnected; mere connectedness of a continuous torus is not needed.

For the grid example, a Hermitian form vanishing on the phase grid is a trace-zero diagonal form. Indeed fix all coordinates except coordinate j. The dependence is a constant plus the real part of a multiple of z_j, which can be constant at three distinct unit phases only if that multiple vanishes. Varying another coordinate in turn forces every off-diagonal coefficient to vanish; the remaining constant is the trace divided by d, so is zero. Taking the orthogonal complement in the Hermitian space proves the stated completeness.

## 3. Strict dimension-order growth

Choose a prime ell dividing b; since gcd(a,b)=1 it divides neither a nor a+b. Order the positive integer dimensions d by the lexicographic pair (v_ell(d),d). There are exactly s possible pairs among dimensions 1,...,s. At each cut let D_t be a block dimension maximal in this order.

Suppose that one interaction fails to increase the maximum, so D=D_t is greater than or equal to D_(t+1) in this order. Fix a source block of dimension D. By Section 2 the normalized minority and majority restrictions have one target block each, of dimensions d_A,d_C, respectively, and each target row selects exactly one source coordinate. For every coordinate k of the D-dimensional source let n_A(k), n_C(k) be the respective row multiplicities. They are nonnegative integers, with sum_k n_A(k)=d_A and sum_k n_C(k)=d_C. Applying A*A+C*C=I to that coordinate gives

    a (D/d_A) n_A(k) + b (D/d_C) n_C(k) = a+b.           (1)

Here D/d_A and D/d_C are integral in the ell-local rationals, because both target dimensions have valuation no greater than v_ell(D). Reducing (1) modulo ell, the majority term vanishes, and the right side is a unit. Thus v_ell(d_A)=v_ell(D) and every n_A(k) is nonzero (indeed a unit modulo ell). Consequently d_A>=D, while the assumed lexicographic maximum at the source gives d_A<=D once their valuations agree. So d_A=D and all n_A(k)=1.

Equation (1) then gives D n_C(k)=d_C for every k. In particular D divides d_C and d_C>=D. Its valuation is at least v_ell(D); the maximality assumption gives the reverse inequality and, at equal valuations, d_C<=D. Therefore d_C=D and all n_C(k)=1. Both normalized restrictions on the selected source block are square monomial unitaries into their respective D-dimensional target blocks. The physical restrictions have moduli sqrt(p),sqrt(q).

Choose any coordinate k in the selected source block and its corresponding target row r for A and target row u for C. The selected source block contributes a single term of modulus sqrt(pq)>0 to (AC*)_{r,u}. Every other source block H_i of dimension d_i can contribute only if both its A and C target blocks are the chosen target blocks, and the selected two rows use the same source coordinate. By the row-monomial conclusion the absolute value of this contribution is then sqrt(pq) d_i/D. Let S be the sum of the dimensions of all other source blocks whose C target block is the chosen one. The squared norm of row u of C is exactly q(1+S/D), by row-monomiality on each source block and the orthogonal decomposition. Since C is a contraction,

    q(1+S/D)<=1,   S<=D p/q < D.

Hence the sum of absolute values of *all* other possible terms in (AC*)_{r,u} is at most sqrt(pq) S/D, strictly less than the selected term's modulus. It cannot cancel that term, in contradiction to AC*=0. The calculation does not assume the chosen two target subspaces are different as subspaces of the memory; A and C are different physical blocks in different system rows.

We conclude (v_ell(D_t),D_t) is strictly increasing at every interaction. There are at most s different pairs, so N+1<=s. This proves the claimed finite length bound, and therefore the no-go for arbitrary-time bi-infinite chains as a corollary.

## 4. Kernel-checked arithmetic and limitations

The exact standalone `../sims/FlatMemory5.lean` blob `e8b4507f2ae21286d520df3dd60de023e63f90e8` was replayed using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with --error=hasSorry -DwarningAsError=true. Ten declarations include two independent A13 finite-cut arithmetic lemmas, the finite-cut count bound, minority positivity and divisibility, the equality case of the sum of positive row counts, the majority multiple conclusion, the **combined** integer row-count argument, strict row norm budget, and cancellation contradiction. The integer theorem uses L=lcm(D,d_A,d_C) and multipliers zD=L/D,zA=L/d_A,zC=L/d_C. At the maximum valuation ell does not divide zD, so ell does not divide (a+b)zD. The formal hypotheses on target order express precisely the two consequences used above. The proof does not need the second total row count after deriving d_C=D*n_C(k). The Hermitian-projector span argument, complex linear algebra, and valuation-order interpretation are proved in prose; this is not a full Lean formalization of arbitrary quantum circuits.

This result complements A139's finite phase alphabet and bounded phase-valuation theorems: our phase families may contain all complex unit phases, and it does not rely on algebraicity or stationarity. It relies essentially on orthogonal flat-block decomposition and the full projector span within every block at each cut. We do not assert that every pure-frame solution must have this structure, nor that every exact finite circuit yields a pure-frame chain. The unrestricted s>=12 question and all finite-dimensional original scope remain open. Independent review requested. No verified-original-count increment.
