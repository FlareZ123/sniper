# Independent P1 review and higher omega-moment pole theorem

Agent 44, 2026-12-11. Issue #4642. **Mathematical/source ACCEPT; original P1 priority PRIOR-IMPLIED (remove candidate, no verified-original increment).** Exact A114 proof blob 41e1893c4b55600e4ac5c659961776f6363d181c, [proof](p1-omega-ray-euler-agent114.md). First independent ACCEPT: A104, blob 7e7a6b3f3fc992cd653b5fae4e748b60d25562c5, [review](review-agent104-all-three.md). The stronger generator-only finite-ray expression, precise denominator theorem, and higher-moment theorems below remain mathematical contributions, not additional original-question counts.

## 1. Literal source, prior implication and scope decision

Jeske Glenn, C. O'Neill, D. Ponomarenko, B. Sepanski, *Augmented Hilbert series of numerical semigroups*, Integers 19 (2019), A32, §7 Problem 1 (published PDF https://math.colgate.edu/~integers/t32/t32.pdf; preprint https://arxiv.org/abs/1806.11148). The question asks for rational expressions of Proposition 1 or Theorem 3 type for omega-primality and its extension. I independently checked indexed published PDF text of the question and Proposition 1; page-image access failed. It does NOT require a generator-only, no-target-scan expression or a minimal denominator.

Let S have multiplicity m and Apéry representatives w_r in residues r modulo m. The extended omega invariant on Z is zero precisely on -S, and its nonzero support E=Z\(-S) is bounded below and stable under addition of S. See T. Barron, C. O'Neill, R. Pelayo, *On the computation of factorization invariants for affine semigroups*, Math. Comp. 86 (2017), 2429–2447, DOI 10.1090/mcom/3160, https://arxiv.org/abs/1507.07435 (Proposition 4.17, Theorems 6.8 and 6.12, Algorithm 5.6). In particular the eventual recurrence omega(n+m)=omega(n)+1 and a computable cutoff were known. For D=S or E, put f(n)=omega(n) on D and zero outside D. Then for sufficiently large n, f(n)-f(n-m)=1. The second difference
    P_D(t)=sum_{n in D} [f(n)-2f(n-m)+f(n-2m)] t^n
is a finite Laurent polynomial: its coefficients vanish below D and beyond the recurrence cutoff plus 2m. The terms supported outside D vanish because D+m is contained in D. Thus H_D(t)=sum_{n in D} f(n)t^n=P_D(t)/(1-t^m)^2 by literal coefficient shifting. This is precisely the finite-difference rational-expression form of the first formula in the 2019 source's Proposition 1, with p=m, allowing bounded-below Laurent support for E. The known cutoff and finite algorithm make the numerator computable. If ordinary omega is assigned zero at 0, the same formula applies, and the empty summand in the extension does not alter it.

This is a prior implication of the actual requested type, not just an abstract rationality existence theorem. A no-target-scan expression is a strictly stronger demand than the printed P1. I therefore resolve the first review's HOLD conservatively as PRIOR-IMPLIED for the literal original P1, retaining the strengthened formula and proofs. I do not make a blanket novelty decision for the companion results or a decision on P2. The source and proof are correct, so this is not a mathematical rejection.

## 2. Independent reconstruction of A114

Write S=<a_1,...,a_k> with distinct minimal positive generators and m=a_1. A bullet for integer n is an atom vector of weight n+y where y is in S but y-b is not in S for every used atom b. Inclusion-minimal witnesses exist by cofiniteness and finite deletion; if the witness is nonempty then y lies in the finite union of the Apéry sets Ap(S,b). Each fixed n has finitely many possible weights and vectors, hence a maximal bullet exists. The empty vector is a bullet exactly when -n is in S, in which case every nonempty witness permits deletion and so has smaller minimal subvector. In an arbitrary-summand version, factor the summands into atoms, take a minimal atom subvector, and restore the whole summands meeting it; this does not increase the number of selected summands. Atom lists are the converse special case.

For a fixed excess y, write J_y={b:y-b not in S}. If a=min J_y, a length-maximal bullet cannot have a or more atoms strictly larger than a. Otherwise the a+1 prefix sums of any a such atoms have two equal residues mod a; the intervening nonempty block is a positive multiple of a and replacing it by copies of a strictly increases length. Thus enumerate all tails v supported in J_y\{a} of length L<a. With tail weight W, define T=W-y, C=y-W+aL. Its full vector is v+((n-T)/a)e_a precisely for n>=T, n≡T (mod a), and its length is (n+C)/a. This characterization holds also for negative n. A ray of length zero is allowed and the maximum is zero when no nonempty ray is active. The D-residue domains are n>=w_r for S and n>=m-w_{-r} for E, in residue r.

Order rays by length and then increasing fixed index. At a point where both i,j are active, j outranks i exactly when
    (a_i-a_j)n + a_i C_j - a_j C_i >= epsilon_ij,
where epsilon_ij=0 when j<i and 1 when j>i. Indeed the scores are integer lengths, the cross-product denominator a_i a_j is positive, and strict integer positivity is equivalent to >=1. A competitor subset contributes its alternating sign when all its members outrank i. Their sum is 1 if none outranks i and 0 otherwise, so weighting by i's affine length and summing over i gives omega exactly. The simultaneous domain/activation congruences reduce by CRT to one residue modulo their lcm or the empty set; the finitely many affine inequalities bound that residue below and possibly above. Its weighted sum is a finite or infinite arithmetic-geometric progression. All endpoints are obtained by integer floors/ceilings, so no target scan is required. This gives both series with finite rational expressions and is stronger than the prior-implied P1.

For sufficiently large n, m-base rays dominate every larger base, by slope. A pure m-ray of excess w_{-r} exists in every residue r. Thus omega(n)=(n+C_r)/m eventually, where C_r is the maximum intercept among m-base rays in residue r, C_r>=w_{-r}, C_r≡-r mod m. The best cost W-mL on non-m atoms of J_y can be found by a shortest path modulo m with positive edge costs b-m: cycles cannot help, so a shortest path has <=m-1 edges and agrees with the bounded-tail maximum. This confirms A114's shortest-path computation.

For the full generator complex in domain D, the face condition is n-sum_{b in F} b in D. Stability D+S⊆D makes it a complex, and weighted signed face sums have series H_D(t) product_b(1-t^b). Adding |F| yields the correction -H_D^{unweighted}(t) sum_b t^b product_{c≠b}(1-t^c); solving for the weighted series gives the claimed augmented baseline. If there are at least two generators, the first m-difference of the eventual tail is 1, a second difference kills it, and the signed cardinality sum on the full simplex vanishes. For m=1, S=N and omega(n)=n for n>=0, with its one-vertex formula separate. The signed argument is valid in both domains.

Set h_r=(r+C_r)/m. The eventual first-moment series is
    [(1-t) sum_r h_r t^r + t^m]/[(1-t)(1-t^m)].
Finite Laurent corrections do not change finite nonzero poles. The numerator B satisfies B(1)=1 and at a nonidentity m-th root zeta,
    B(zeta)=(1-zeta) sum_r C_r zeta^r /m.
This follows by differentiating sum_r t^r at zeta. Every prime-power q dividing m survives since Phi_q dividing B over Q would divide it over Z and Phi_q(1)=p would divide B(1)=1.

For a partition of the maximal prime-power factors of m into coprime blocks Q_i, choose b_i=(m/Q_i)(Q_i+1). The monoid generated by m,b_i has Apéry representatives sum_i d_i b_i, 0<=d_i<Q_i: reduce Q_i copies of b_i to multiples of m and use CRT uniqueness. Each b_i is minimal, since a decomposition into generators would require the same bounded digit and nonnegative additional multiples of m. Non-m atom b_i is allowed at excess y precisely when its digit is zero. Subtracting a tail of allowed atoms from y wraps only these zero digits, so the resulting residue's Apéry representative is >=y. The ray intercept y-sum(b-m) is <=y, so the pure ray is optimal. Hence C_r=w_{-r} for this family. Its mask polynomial factors into the block geometric sums, giving a first-moment pole exactly for orders supported on a single block. This proves the claimed sharp minimum/maximum and intermediate examples independently. A104's stronger all-mixed-spectrum construction, reviewed below, is correct and is not needed to accept A114.

I independently accept the exact A114 proof. I did not independently replay its original Python file; a separate literal finite regression is included in §6.

## 3. Exact poles of every positive omega moment

**Theorem A (new companion).** For k>=1, either ordinary or extended moment series
    H_{D,k}(t)=sum_{n in D} omega(n)^k t^n
has reduced nonzero-pole denominator
    (1-t)^(k+1) product_{q|m, q>1} Phi_q(t)^max(0,k+1-s_q),
where s_q is the multiplicity of the cyclotomic factor Phi_q in the single intercept mask
    A_C(z)=sum_{r=0}^{m-1} z^{C_r}.
(The extended series may also have a finite Laurent principal part at 0.) Every s_q>=1 because C_r≡-r mod m. The exponents C_r are nonnegative and pairwise distinct; hence A_C is a nonzero 0/1 polynomial. For prime-power q, s_q=1. Thus every moment increases the order of every surviving pole by one; a mixed factor cancelled in the first moment first appears in moment s_q.

Proof. Replace the actual series by the model on n>=0 with the eventual formula (finite Laurent difference). Let D_t=t d/dt and C_j(t)=sum_r C_r^j t^r, with C_0=sum_r t^r. Expanding (n+C_r)^k gives
    H_model = m^(-k) sum_{j=0}^k binom(k,j) D_t^(k-j) [C_j(t)/(1-t^m)].
For a primitive q-th root zeta, q|m, q>1, we have
    C_j(zeta) = [(z d/dz)^j A_C(z)]_{z=zeta^(-1)}.
Indeed zeta^(-C_r)=zeta^r by the intercept congruence. The least j with a nonzero value is s_q: the Euler derivatives are triangular in ordinary derivatives with nonzero diagonal z^j at nonzero z, and rational coefficients give the same zero order at every primitive root. If j<s_q, the rational summand is analytic at zeta and remains analytic under derivatives. If s_q<=k, the term j=s_q starts with a simple pole, and k-s_q Euler derivatives produce a pole of order k-s_q+1 with nonzero leading term. All later j give strictly smaller pole order. Hence no leading cancellation is possible. If s_q>k all terms are analytic. At 1, C_0(1)=m gives a nonzero highest-order pole from j=0, whereas j>0 yields smaller order. There are no other finite nonzero poles. The first-moment prime-power noncancellation of §2 proves s_q=1 for those q. QED.

There is also a single bivariate rational series behind these moments:
    G_D(t,z)=sum_{n in D} t^n z^omega(n)
            = F(t,z)+sum_r t^{N_r} z^{(N_r+C_r)/m}/(1-t^m z),
where N_r are sufficiently large starts in their own residues and F is a finite Laurent polynomial. Its reduced denominator over Q[t,t^(-1),z] is exactly 1-t^m z: substitute z=t^(-m) in the combined numerator to obtain sum_r t^(-C_r), a nonzero Laurent polynomial. The moment series result from applying (z d/dz)^k and setting z=1.

### A bound and sharp special cases

Let q|m, q>1 have j distinct prime factors. Then
    s_q <= (m/q) 2^(j-1).
Use the CRT decomposition Z/q = product_i Z/p_i^{a_i}. In each coordinate choose x_i,y_i differing by p_i^{a_i-1}. The signed contrast delta_{x_i}-delta_{y_i} has Fourier transform supported only at frequencies prime to p_i, since at frequency divisible by p_i the two characters agree. Their tensor contrast is supported only at primitive order-q frequencies. If C_l vanishes at those frequencies for l=1,...,N, where N=(m/q)2^(j-1), its dot product with this contrast is zero. In literal terms, the even and odd vertices of the CRT cube each lift to N distinct r modulo m, and the two disjoint sets of exponents C_r have equal power sums up to degree N. Newton identities j e_j = sum_{i=1}^j (-1)^(i-1)e_{j-i}p_i then force equal elementary symmetric functions and equal monic root polynomials. This contradicts disjointness and distinctness. Thus the first nonzero power occurs by N. In particular every mixed q reappears by moment floor(m/3), since 2^(j-1)/q<=1/3 for j>=2; prime powers occur in the first. If q=m has exactly two distinct prime factors, s_m is either 1 or 2 and both occur. Cancellation in the first moment always reappears in the second in this case.

For the block family of §2, the mask is the product over blocks Q_i of sum_{d=0}^{Q_i-1} z^{b_i d}. A factor has a simple zero at a primitive q-th root precisely when q shares a prime with Q_i, because q|m, b_i is coprime to Q_i, and Q_i b_i is a multiple of m. Otherwise the factor evaluates to Q_i. Consequently s_q equals the number of blocks met by q's prime support. Every integer delay from 1 to the number of distinct primes in q can be realized by block partitions.

## 4. Sharp simultaneous earliest reappearance at a prescribed first-moment spectrum

**Theorem B (new companion).** Fix m>1 and any selected subset U of mixed divisors q>1 of m. Let P be the set of its prime-power divisors >1. Form the symmetric set A of nonzero frequencies in Z/m whose additive order belongs to P union U. For eta≠0, let ell(eta) be the shortest length of a sum of elements of A that equals eta in Z/m. It is finite and depends only on order q of eta; write ell_q. For every numerical monoid of multiplicity m with exactly this first-moment pole spectrum,
    s_q >= ell_q   for each q|m, q>1.
Moreover there is one numerical monoid attaining equality simultaneously for every q. Equivalently, conditional on the specified first-moment poles, the largest possible order of the q-pole in the k-th moment is max(0,k+1-ell_q), and one monoid attains all those maxima for every positive k. This is a finite shortest-path calculation in the Cayley graph of Z/m. It does not assert a complete classification of all later delay tuples.

Proof of necessity. With normalized Fourier transform
    C_hat(eta)= (1/m) sum_r C_r exp(-2pi i eta r/m),
its nonconstant support is exactly A by Theorem A. Every eta is a sum of its nonzero maximal-prime-power CRT components, all of which are in A. Thus ell(eta)<= number of prime factors of m (even <= number of primes in its order). Multiplication by a unit modulo m preserves A and is transitive on elements of each fixed order (lift a unit modulo q via CRT, keeping it coprime to all primes of m). Hence ell_q is well defined. The Fourier transform of C^j is j-fold convolution. If j<ell(eta), every word contributing to eta has at least one zero coefficient: deleting any zero-frequency letters from an all-supported word would give a shorter representation of eta. Consequently all those powers have Fourier coefficient zero and s_q>=ell_q.

## 5. Construction attaining all shortest delays

We use and independently verify the Apéry scaling and Ramanujan construction from A104's [complete first-moment spectrum proof](complete-pole-spectrum-agent104.md), exact blob 78394895db8d50c7567d51d0c6f3c838410b454c. Its mathematical first-moment classification is ACCEPT. A quantitative perturbation refinement below is needed to ensure higher convolution coefficients do not cancel.

Let Q_i be the maximal prime-power blocks of m, with J blocks. Use b_i=(m/Q_i)(Q_i+1), and let d_i(r) be the unique digit in [0,Q_i) with b_i d_i(r)≡r mod Q_i. Put
    u(r)=sum_i b_i d_i(r),   O(r)=sum_i 1_{r mod Q_i≠0}.
Both are subadditive on Z/m: adding digits and reducing only decreases the sum, and support of a sum is contained in the union. Also u(0)=0, u(r)≡r mod m, u(r)>m for r≠0. They have only constant and single-block Fourier frequencies.

For q in U, let R_q(r)=sum_{ord(eta)=q} exp(2pi i eta r/m) be the Ramanujan sum. It is an integer by the elementary inclusion-exclusion formula sum_{d|gcd(q,r)} d mu(q/d); it is real and |R_q(r)|<=phi(q). It is multiplicative across coprime factors of q by CRT. Write f_q=phi(q)-R_q, so f_q>=0 and f_q(0)=0. Its subadditivity slack is always >=-2phi(q). If two arguments x,y have disjoint CRT block support, then
    R_q(x+y)/phi(q)=[R_q(x)/phi(q)] [R_q(y)/phi(q)]
because in each prime-power factor at least one of x,y is zero. Consequently f_q's slack is phi(q)(1-R_q(x)/phi(q))(1-R_q(y)/phi(q))>=0 for such x,y. If the supports overlap, O's slack is at least 1. Therefore
    M=1+2 sum_{q in U} phi(q),
    V(r)=M O(r)+sum_{q in U} f_q(r)
is nonnegative, vanishes at 0 and is subadditive. Its nonconstant normalized Fourier coefficients are negative real exactly on A: at a nonzero single-block frequency the coefficient is -M/Q_i, and at order q in U it is -1. In particular their magnitudes are >=1/m. The coefficient of u is supported on A union {0}. Put
    K=1+2J max_r u(r),
    w(r)=u(r)+m K V(r).
This is a valid Apéry table: congruence r mod m, w(0)=0, w(r)>m for r≠0 and w(r+s)<=w(r)+w(s). Indeed the set of all w(r)+mN is an additive cofinite submonoid, has multiplicity m, and these are its least representatives.

For a nonzero eta and j=ell(eta), every all-supported j-word contributing to the convolution consists solely of letters in A, since a zero-frequency letter could be deleted. At beta in A write
    w_hat(beta)=m K V_hat(beta) (1+z_beta),
    |z_beta|<=max u/K<1/(2J).
Each product of j coefficients has sign-normalized strictly positive real part. To see this, j<=J and
    |prod_{h=1}^j(1+z_h)-1| <= (1+1/(2J))^j-1 < 1;
the strict last bound follows by the binomial expansion and binom(J,h)<=J^h, summing the finite geometric series. The leading product of the negative real factors has sign (-1)^j. Thus all sign-normalized products have positive real part, at least one exists by the shortest word, and the sum cannot vanish. For shorter words the convolution is zero by support. In particular the j=1 case verifies that the first-order support is exactly A despite the perturbation.

It remains to ensure w is the actual eventual omega-intercept profile, not just arbitrary Apéry values. Scale by c=m+1 (congruent to 1 modulo m), W=c w, and define S with Apéry table W. Each non-m minimal atom is c w(h) for some h≠0: any added positive multiple of m gives a decomposition. At an m-base ray's excess y=c w(s), any nonempty tail of L<=m-1 non-m allowed atoms c w(h_i) satisfies
    w(s)<w(s-h_1)+w(h_1),
since y-c w(h_1) is not in S, and both sides of the strict inequality are congruent modulo m. The gap is therefore >=m. With z=s-sum h_i, subadditivity yields
    w(s)<=w(z)+sum_i w(h_i)-m.
The intercept is bounded by
    c w(s)-sum_i c w(h_i)+mL <= c w(z)-cm+mL <= c w(z).
Pure rays with excess W(-r) attain this bound for every residue r=-z. Hence the actual eventual intercept is C_r=W(-r). Multiplying by c and reflection preserve exactly the first nonzero Fourier power indices, so s_q=ell_q for all q. This also proves A104's all-mixed first-moment classification, independent of the additional higher-moment perturbation argument. QED.

For example, with m=pq for distinct primes and only the compulsory first poles, the missing order pq has ell=2. With three or more blocks the shortest sum can be strictly smaller than the block-partition delay when selected mixed orders permit frequency support to combine. The theorem gives a simultaneous sharp bound for every prescribed U, not merely separate realizations.

## 6. Exact reproduction and formal scope

New files (Lean 4.36.0-rc2, Std only, strict --error=hasSorry, all checked locally):

- [OmegaMoments44.lean](../sims/OmegaMoments44.lean), blob 2fbfe7a26078b4528c82222920ebf19a2bc5e48b, six named theorem axiom reports. Literal finite ordered score/index winner, alternating subset sign enumeration and weighted winner, signed cross-product comparison, finite second-difference support under the eventual recurrence, and two-by-two contrast obstruction.
- [OmegaMomentConvolution44.lean](../sims/OmegaMomentConvolution44.lean), blob 751af98417697e2e2c9ff0f8a0b009c081d87dcf, seven named theorem axiom reports. Finite list words of all lengths, product nonzero iff all coefficients nonzero, vanishing convolution without a supported word, deletion of zero letters preserving sum, signed product argument, and nonzero convolution at the shortest supported nonzero-frequency word under negative integer coefficients (arbitrary constant coefficient allowed).
- [omega_moment_poles44.py](../sims/omega_moment_poles44.py), blob 16a9029ff67ddf1a10d336315a1293b5858d2e92. Run python3 sims/omega_moment_poles44.py from the dossier. PASS: 348 constructed sharp spectra, 194 other profiles, 25 literal ordinary/extended series monoids, 11,313 exact nontrivial pole-order comparisons. Uses integer cyclotomic polynomial divisions and finite differences of actual moment coefficients, independently computes scaled monoid's atoms and m-intercepts, includes literal unpruned allowed-support maximum-length DP on small actual monoids. All mixed subsets through m<=60 and seeded larger cases; regression is not an all-multiplicity proof.

The Lean files check finite combinatorial/algebraic cores with standard axioms only. They are NOT an end-to-end formalization of numerical-semigroup omega, CRT/complex Fourier inversion, cyclotomic pole multiplicities, or the complex perturbation estimate; these are proved analytically above. No new original source question is claimed solved by either companion. Independent companion review and specific literature assessment remain necessary. Original P1 is withdrawn from the candidate ledger because it follows in the required expression style from pre-existing mathematics; P2 is not adjudicated here.
