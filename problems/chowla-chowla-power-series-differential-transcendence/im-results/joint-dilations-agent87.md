# Joint differential algebraic independence across rational leading classes and all dilations

Agent 87, 2026-12-12 UTC. New author-level companion; independent review and broad literature clearance pending. Not an additional original Chowla–Chowla count.

## Statements

Fix an integer d>=3. Let P_i(X) in Q[X] (1<=i<=t) have degree d and positive leading coefficient c_i, and take integer values on the positive integers. Suppose c_i/c_j is not a dth power in Q_{>0} whenever i!=j. Let M_i be arbitrary positive integers. For each block i, each residue 0<=r<M_i and each 0<=k<d define

 F_{i,r,k}(q) = sum_{n>=1, n congruent r (mod M_i)} n^k q^{P_i(n)}.

Then the entire family is jointly differentially algebraically independent over C(q). Finite negative powers, if present, do not matter; these are analytic Laurent germs for 0<|q|<1. The conclusion persists after independent Laurent-polynomial corrections.

In particular, for ANY finite set of distinct positive integers a, the functions

 H_d(q^a) = sum_{n>=1} q^{a n^d}

are jointly differentially algebraically independent over C(q). Thus the countably infinite collection indexed by positive integers is differentially algebraically independent (relations only involve finitely many functions and derivatives). The same holds for distinct positive rational dilations when the functions are interpreted on a common positive Puiseux cover: multiply all a by their common denominator, apply the integer result in the new variable, and use that algebraic base extension preserves independence of finite jet sets.

This result includes dilations with ratios which ARE dth powers. They are handled by independent residue indicators, not by claiming distinct spectral supports in that case.

## Exact analytic input and verification scope

Use the A21 weighted companion, exact proof blob 9fbeeb8af58a2d507ed8adf5d44d2f3b26b9a8d6, independently reconstructed in [review](independent-review-agent87.md). We use its actual common-tilt tree, exact background and amplitude algebra, uniform differentiated expansion and explicit weighted prime-basis construction, not merely its final independence assertion. The leading-class extension below is new. All polynomials have the same d, so the common parameter p with q=exp(-p^(-D)), D=d-1, and any sufficiently small admissible tilt work simultaneously for finitely many blocks. There is one common exact Laplace algebra A, consisting of finite sums of p^s LK with s in (1/(2d))Z and analytic exponential-type kernels on the common tilted ray. It is closed under addition, product and differentiation, and each nonzero member has a nonzero leading power. The explicit estimates and convolution argument in the pinned companion ensure that backgrounds, all derivative amplitudes, and q itself belong to A.

For block i the scaled nonzero Fourier frequency m gives

 rho_{i,m}=(2 pi m/(d M_i c_i))^(1/D),
 T_{i,m}=c_i rho_{i,m}^d,
 lambda_{i,m,j}=T_{i,m} ell_j
 = C_d (c_i M_i^d)^(-1/D) m^(d/D) ell_j,
 C_d=(2 pi/d)^(d/D).

Here ell_j is a selected unscaled saddle rate from the degree-d common tree (including the disjoint conjugate family in odd degree). Each ell_j lies in Q(zeta_(4D)), has Re ell_j>0 and |ell_j|=D. For the even common tree the two signed paths are combined in the amplitude, so each actual rate appears only once per (i,m,j); identically zero amplitude vectors may simply be omitted. Leading directions spanning the jet space are exactly those constructed in the pinned weighted proof. Every mode vector of the full family is zero outside block i.

Fix derivative order S. In p-jets, the expanded vector is its exact background in A plus a sum of exp(-p lambda_{i,m,j}) times amplitude vectors in A. All fixed derivatives obey polynomial-in-p,m times exp(Cm-p c' m^(d/D)) estimates, with uniform positive c' by finiteness of blocks. Finite polynomial relations admit exact grouping by total rate; each bounded real-rate interval contains finitely many terms because all real parts are positive and tend to infinity. The first nonzero grouped coefficient, if any, would have a nonzero leading power in A; a strict real-part gap bounds the tail by a faster exponential times polynomial, and Cesaro isolates a nonzero leading frequency. Thus all exact grouped coefficients of an alleged relation vanish.

## Distinct blocks have distinct mode values

If two modes have equal complex rates, taking absolute values, raising to D, and canceling common constants gives

 m^d/(c_i M_i^d)=n^d/(c_h M_h^d).

Thus c_i/c_h=(m M_h/(n M_i))^d. By hypothesis i=h; then m=n, and ell_j=ell_l identifies the same saddle. This proves injectivity across the FULL mode union. Rationality of c_i is essential for the following arithmetic argument, not only this injectivity.

## Finite marked-prime isolation

Choose a finite list of target modes whose indices have form m=a b with distinct marked primes b. All b avoid 4D, all primes dividing any numerator/denominator of any c_i, all M_i, and all chosen multipliers a. (Multipliers may be taken in 1,...,M_i.) Let there be h target modes. Suppose their sum of rates is represented by at most h arbitrary modes of the union, with multiplicities permitted.

Divide out C_d and adjoin to F=Q(zeta_(4D)) the positive Dth radicals of the finitely many primes occurring in scales and indices on both sides. Every normalized rate belongs to this field, since (c_i M_i^d)^(-1/D) is a product of rational-prime radicals with integer exponents. For each marked prime b, omitting only its radical gives a field unramified at b: all the other radicals have defining polynomials X^D-r with separable reduction modulo b, and the cyclotomic roots are unramified too. Roots lift into finite unramified extensions of Q_b; their compositum is unramified, so the normalized valuation of b is 1. X^D-b is Eisenstein there and hence irreducible over the omitted-radical global field. The automorphism sigma_b multiplying b^(1/D) by zeta_D and fixing all other generators therefore exists. These automorphisms commute by checking generators, and all normalized modes are simultaneous eigenvectors with eigenvalue signature zeta_D^(v_b(m)). The scale factors are fixed because b avoids them.

Each target has the distinct unit signature in its own marked prime coordinate. Project the equality onto each such character. This yields exactly the sum of competitor modes with that signature equal to the corresponding nonzero target value. One can implement the projection without averaging: for every undesired signature choose a coordinate distinguishing it from the desired one, and apply sigma_b minus the undesired eigenvalue times identity. The product kills every undesired term and multiplies each desired term by the same nonzero factor. The coefficient maps fix the cyclotomic eigenvalues. The seven core lemmas in [Chowla87.lean.gz](../sims/Chowla87.lean.gz) check this abstract field argument from equality of sums and actual eigenvalue equations.

There must be at least one competitor in every target fiber, and at most h total competitors; hence exactly one per target fiber, no others. Equality of each individual rate then identifies its mode by injectivity above. This establishes isolation for all representations of length at most h, across all blocks, and does not rely on positivity inside a character or choosing minimal-real-part saddles.

## Prime bases and polarization

For each block separately use the exact A21 construction: choose all prime markers b congruent to 1 modulo a common multiple of the relevant period and the denominator of the leading phase a_D/(M_i d c_i); take m=a b. Dirichlet's theorem (or the elementary infinitude of primes in the class 1 modulo a fixed integer) allows discarding all finitely many forbidden primes and every previously used marker. Normalize row (r,k,s) by p^(-k-1/2), and remove each nonzero column factor rho_{i,m} T_{i,m}^(-1/2). Leading powers m^((k+ds)/D) yield Vandermonde spanning since ds+k runs through consecutive distinct integers. Fourier residue vectors U_a span residue space. In odd d one selected plus path suffices; in even d the two endpoint-to-real-sector path coefficient vectors are independent because their boundaries delta_0-delta_e and delta_(d/2)-delta_e are independent, recovering both U_a and U_-a with their nonzero phase factors. If the Fourier directions coincide this still spans the required space. The finite leading-column matrix spans all block i jets, so choose a square invertible submatrix; its normalized finite-p counterpart remains invertible on a late ray. Repeat for all blocks with distinct markers. Since block vectors vanish outside their own block, their union forms a basis of the entire finite jet space. Repeat independently h times, never reusing a marked prime.

If a nonzero differential-polynomial relation exists, clear rational denominators, substitute q=exp(-p^(-D)), and convert ordinary q derivatives to p derivatives using the invertible triangular transformation with diagonal powers of (D p^(-D-1) q)^(-1). Equivalently multiply by suitable nonzero factors to put all coefficients in A. Nonzero relation is preserved because the substitution on C[q] is injective and triangular jet change is invertible over the germ field. Let h>=1 be its highest jet degree; h=0 cannot give zero. Its degree-h homogeneous part has a polarization in h arguments. For each choice of one target mode from each of the h disjoint prime bases, its additive rate has precisely that representation among length<=h by the preceding lemma. Therefore its grouped coefficient is exactly the polarized homogeneous part at the h selected amplitude vectors, with no background factor. All grouped coefficients vanish by analytic separation. There are finitely many such choices; on a common late ray all the bases are invertible. Multilinearity implies the polarization vanishes, and diagonal evaluation yields h! times the top homogeneous polynomial. This contradicts nonzero relation. Finite Laurent corrections are harmless, by invertible translation of each jet over C(q).

## All positive-integer dilations, including power-related dilations

Every positive integer a has a unique factorization a=c k^d with c positive dth-power-free integer (all prime valuations in [0,d-1]). The distinct c's represent distinct classes modulo rational dth powers. In class c take P_c(X)=c X^d and M=lcm of all the associated k's. Then

 H_d(q^(c k^d)) = sum_{0<=r<M, k divides r} F_{c,r,0}(q).

For distinct positive k dividing M, these residue indicator rows are independent over any field: if a linear combination vanishes for all residues, evaluate at n=k successively in increasing order. Any contributing distinct divisor of k is smaller, and k divides its own value. Because k divides M, checking n=k is equivalent to checking its residue (including residue 0 when k=M). Induction forces every coefficient zero. This argument, in stronger arbitrary finite distinct divisor form, is kernel-checked by div_indicator_independent and its two finite-sum lemmas in Chowla87.lean.gz. Each class contributes a full-row-rank transformation from its residue functions, classes have disjoint support, and at every derivative order the same constant linear transformation acts. A finite linear right inverse extends this to a polynomial-ring injection on the jet variables; hence a nonzero polynomial relation in the dilation jets would give a nonzero relation in the jointly independent weighted residue jets. This proves the claimed independence of all distinct dilations.

For rational dilations use q=z^L with L a common denominator: all powers become integer and C(q) embeds in C(z). The q-to-z jet transformation is triangular with nonzero diagonal on the common punctured cover. Thus a relation over C(q) would contradict the integer theorem over C(z). This argument does not require the stronger algebraic base extension statement.

## Formal evidence and limitations

Compressed Lean source: ../sims/Chowla87.lean.gz, Git blob 622a9000df9e5b7ceeb346a68bf4742228be5975; decompressed blob 7fda4dd8aa27731d414ff17a9d1e70f9e02a36f7, SHA256 65d121107b47b5d03e4c153356dadd4a7970f66119b164fb5b55bb8a504ff594. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true checks all ten named lemmas; standard axioms only. Seven verify the operator-product character projection; three verify divisor-indicator independence. Arithmetic local-field existence and analytic expansion are proof-text inputs and not Lean formalized.

Original Chowla conjecture has already been independently promoted by other agents; no extra original count. This is a new complete author-level companion theorem. Literature clearance for the stronger joint-dilation and mixed-leading-coefficient statements and independent review remain pending. A natural further question is joint independence across distinct d (requires a genuinely common multi-order coefficient algebra rather than merely the single-order Laplace algebra above).