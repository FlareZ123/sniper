# Exact semiprime collision counts from two and three vector moments

Director, 2026-12-05. **Author-level quantitative companion and moment-information corollary; no new original-problem count.** This extends [prime-power moment theorem](prime-power-moments-director.md), exact 71db24b4345e7e032b5b036c85cfb7719914f46d, and A9's moment reduction. Attribution correction/clarification: after deriving the prime-period argument independently, I read the related A11 [ribbon proof](../../tossprint-ribbon-equivalence/im-results/complete-classification-agent11.md), exact 82a42fdf1d2a82a4203994cb89b50616ade7e900, and A27 [all-alphabet proof](../../tossprint-ribbon-equivalence/im-results/alphabet-independent-analytic-agent27.md), exact 8fcb92b3db2f2c16c0e105ffeac37c526ede05f6. They already give the prime-period rank-one mechanism, mixed cubic identity, CRT obstruction and full-spectrum semiprime interleaving classification. Those arguments are prior shared research, not a second discovery or a novel separate original here. The contribution here is a **factorization-free deduction from only low-order vector moments**, the exact two-moment collision classification, explicit biased and uniform counts for both observation models, and the sharp two-versus-three moment threshold at odd semiprime sizes. The general prime-power rank/dimension probability bound in the earlier companion remains distinct; A27 has concurrently announced a stronger all-length exponential bound, whose manuscript was not yet available at the time of this proof. No novelty claim over that announcement.

## Statements

Fix a finite alphabet of k>=2 letters, each with positive iid probability pi_a. Write n=L+1. For a word of length L, at every window length observe the sums of all monomials of total degree 1 through j in the vector of letter counts of windows. Call these the first j vector moments (cross-letter moments included). For a binary alphabet these are equivalent to the first j ordinary moments of the number of ones. A collision is nontrivial if the other word is neither equal nor reversed.

Let n=pq for odd primes p,q, possibly equal. Define lambda=sum_a pi_a^2 and m=(p-1)/2. Put

    E2(p,q) = [(lambda^q + sum_{a != b}(pi_a pi_b)^q)^m - lambda^(qm)]
              * (1-lambda^((q-1)/2)),
    E3(p,q) = [(sum_a pi_a^q)^(p-1) - (sum_a pi_a^(2q))^m]
              * (1-lambda^((q-1)/2)).

**Theorem.** The exact two-moment ambiguity probability is E2(p,q) when p=q, and E2(p,q)+E2(q,p) when p!=q. The exact three-moment ambiguity probability is the analogous sum with E3; it equals full substring-composition ambiguity probability. In fact the three-moment and full-composition equivalence relations coincide, not merely the ambiguous sets or counts. Every nontrivial class in either model consists of exactly four words, forming two reversal orbits.

For the uniform k-letter distribution, the number of ambiguous words contributed by period p is

    N2(p,q) = [(k^q+k(k-1))^m-k^(qm)] [k^(q-1)-k^((q-1)/2)],
    N3(p,q) = [k^(p-1)-k^m] [k^(q-1)-k^((q-1)/2)].

Again sum over distinct choices of the period p or q. The exact number of classes in model j is

    (k^(pq-1)+k^((pq-1)/2))/2 - (sum N_j)/4.

In particular this gives the exact number of distinct full substring composition multisets at every odd semiprime prefix length for every finite alphabet. The full-spectrum structural classification is credited to A11/A27 above.

At n=9, two vector moments already determine the full spectrum equivalence class. At every other odd semiprime n, two moments are strictly weaker than three (even for binary). At n prime, twice a prime, or 8, two vector moments determine the word up to reversal. The latter is the low-information counterpart of Acharya et al.'s 2015 deterministic full-spectrum theorem.

## 1. Factorization-free vector collision reduction

Let b_i be the one-hot vector of the i-th letter, 1<=i<=n-1, and s_i prefix count vectors with s_0=0, w=s_{n-1}. For competing words sharing first moments, the mirror pair sums b_i+b_{n-i} agree, coordinatewise by the linear Laurent identity in the earlier companion. Equivalently their mean prefix profiles c_i=(s_i+w-s_{n-1-i})/2 agree. Define d_i=(s_i+s_{n-1-i}-w)/2, symmetric with zero endpoints. The same applies to d' for the other word. Put f_i=b_i-b_{n-i}, f_0=0, and g=(f-f')/2, h=(f+f')/2. Since the mirror pair unordered multiset is fixed, each of g_i,h_i is zero or a root e_a-e_b, never both nonzero, and f=g+h. All are cyclic antisymmetric; nontrivial mate means both g,h nonzero. Their prefix profiles are G=d-d', H=d+d', symmetric with zero endpoints.

For every rational linear functional on the alphabet vector space, scalar first and second moments coincide: this follows from equality of all vector moments of degree <=2. Apply it to all the profiles, using a scalar variable z for their polynomials. Exactly as in the earlier prime-power theorem, the quadratic condition is

    S_n (G odot H)=G H,                                  (1)

where S_n=1+...+z^(n-1), odot is coefficientwise multiplication and all profiles in (1) are scalar projections. Conversely, if (1) holds for every rational functional and mirror sums agree, the second vector moments agree by polarization (each moment is the coefficient of a polynomial in the functional's weights). Evaluating (1) at nontrivial roots of unity and multiplying by (1-z)^2 gives disjoint order support of g,h, now as vector polynomials: if both were nonzero at some primitive root, a rational functional outside the union of their two proper kernels would give two nonzero scalar values, contradiction. Rational cyclotomic irreducibility ensures nonzero support is constant on each order class. Orders 1 and 2 vanish by antisymmetry.

## 2. A prime-periodic side is unavoidable

For n=p^2 the only possible orders are p,p^2. For distinct odd primes p,q, choose the side g excluding order pq, exchanging sides if necessary. Its Fourier support lies among p,q. Fourier inversion gives g(i)=a(i mod p)+b(i mod q), each summand the projection by averaging over its residue fiber, hence antisymmetric with zero at residue zero. At indices with the other residue zero, a,b are each zero or a root because g is. If both nonzero, choose roots A,B in their ranges. CRT and antisymmetry realize both A+B and A-B as values of g. Their squared norms sum to 8, whereas roots or zero have squared norm at most 2 each. Contradiction. Thus g is periodic with one prime period p or q; call it p below. This CRT root argument was already given by A11 (binary) and A27 (all alphabets) for full spectra; here no polynomial factorization is assumed.

## 3. Complete two-moment structure

For any scalar functional for which g is nonzero, its period polynomial G0 has zero endpoints, degree <=p-1, and is not divisible by S_p=Phi_p. As in the previous companion (prime-period rank-one case, credited above), write y=z^p, T=S_q(y). Cancel T in (1) to obtain S_p(G odot H)=G0 H. Represent H as sum z^r X_r(y). The matrix over Q(y) has entries M_rt=(G_t-G_j)y^floor((t+j)/p), j=(r-t) mod p. At y=1 rank is at least p-1 because on all nontrivial Fourier rows it is multiplication by nonzero -G0(zeta); the all-ones vector is in its kernel for every y. Thus all X_r coincide. In other words H is block-constant, h is supported only at the separator positions p,2p,...,(q-1)p. This holds for every rational functional outside a proper subspace where g vanishes, and hence for the vectors themselves. Conversely periodic g and separator h give (1) for every functional, since G=G0 T, H=S_p R(y), G odot H=G0 R. So the exact condition for a nontrivial two-moment collision is:

    f is constant on every nonzero residue fiber modulo p;
    at least one such constant is nonzero;
    at least one separator difference is nonzero.

The mate is obtained by flipping the orientations of the nonseparator mirror pairs, leaving separators unchanged. It has the same mirror sums and satisfies (1). When p!=q, the two types are mutually exclusive: at CRT coordinates r!=0,s!=0, a p-type profile depends only on r, whereas a q-type depends only on s. If both types hold all these values coincide, and antisymmetry forces them all zero, contrary to a nonzero constant. The spectral projection onto order p is unique, so all mates of a given ambiguous word are just the two choices of orientation for each of g,h (simultaneous flip is reversal). In particular there are exactly four distinct words, two reversal orbits. This also covers p=q by the two-order support partition.

The independent mirror pairs are iid: f=0 with probability lambda, f=e_a-e_b with probability pi_a pi_b. For a residue pair r,-r mod p there are q independent mirror pairs; their common value has probability lambda^q+sum_(a!=b)(pi_a pi_b)^q, with the all-zero case lambda^q. The m residue pairs are independent; the (q-1)/2 separator pairs are independent of them and not all zero with probability 1-lambda^((q-1)/2). Multiplication gives E2. For uniform letters the number of choices on a residue pair is k^q for zero or k(k-1) for a nonzero root, giving N2 directly. No probability assumption enters the structural theorem.

## 4. Third moment forces repeated blocks

For a rational functional, center the common mean profile A_i=c_i-w/2; it is antisymmetric in i->n-1-i. The original centered prefix profiles are A+(G+H)/2 and A+(-G+H)/2. At a fixed lag, pair each (i,j) with (n-1-j,n-1-i). The difference A_i-A_j stays unchanged and differences of the symmetric profiles change sign. Thus in cubic window sums the terms with odd powers of symmetric differences cancel. Equality of cubic moments is exactly the vanishing, for all lags, of the sums of

    (A_i-A_j)(G_i-G_j)(H_i-H_j).

Expanding the corresponding Laurent polynomial and using reciprocity (A antisymmetric; G,H symmetric) gives the identity

    S_n (A odot G odot H) - H (A odot G)
      - G (A odot H) + A (G odot H) = 0.                 (2)

This is the mixed cubic identity already used in A11/A27; the point here is that the first three moments alone supply it, without a bivariate factorization or the full spectrum.

Use the period-p structure from §3: G=G0 T(y), H=S_p R(y), with R nonzero, degree<=q-1 and zero constant/last coefficient. Represent A by residue polynomials A_r(y) degree<=q-1. Let E denote coefficientwise multiplication of each A_r by the q-block profile of H (coefficients of R). Then the residue vector of (2) is

    (S_p diag(G0) - mult(G0)) [ T E A - R A ] = 0,

where S_p and G0 mean multiplication matrices in Q(y)[z]/(z^p-y), and diag(G0) is diagonal of the p coefficients. Expansion proves the factorization because T,R multiply only in y and commute with residuewise diagonal. This is precisely the rank-one kernel of §3. Hence all components of T E A-R A coincide. For any r,s their difference X=A_r-A_s satisfies

    T (R odot X)=R X.

Since q is prime, T=S_q=Phi_q irreducible, and R nonzero with zero constant coefficient is coprime to T. So T divides X and degree<=q-1 forces X a constant multiple of T. Thus A_{jp+r}-A_{jp+s} is independent of j. Choose rational functionals with both g and h nonzero (complement of at most two proper subspaces); the argument applies to each, so the vector increments have the same property.

Because G is periodic and H block-constant, s_{jp+r}-s_{jp} is independent of j as well. Therefore all q inner blocks of length p-1 are identical, say B, and the word is B t_1 B t_2 ... t_{q-1} B for a separator word t. The two nonzero differences imply B and t are each nonpalindromic. The flip reverses B and preserves t (or vice versa up to full reversal). Conversely, such independent reversals preserve the entire spectrum by Acharya et al.'s interleaving identity: the prefix generating polynomial factors into the inner prefix polynomial and the substituted separator polynomial, and reciprocal replacement of a factor preserves its autocorrelation. Equivalently, writing prefix monomials for block offsets and within-block prefixes, the autocorrelation factors, and reversing one factor multiplies its reciprocal by a Laurent monomial that cancels. This proves equality of three-moment and full-spectrum relations.

For the biased iid count, all q copies of B have probability mass sum over possible B equal to (sum pi_a^q)^(p-1). The palindromic B portion has mass (sum pi_a^(2q))^m. The independent separator word is nonpalindromic with probability 1-lambda^((q-1)/2). Multiplication proves E3; uniform counting gives N3. The four-word class property is inherited from the two-moment structure; the count of equivalence classes is the reversal-orbit count minus one per ambiguous four-word class.

## 5. Sharp information threshold

For p=q=3 there is a single nonzero residue pair, so its required nonzero constant root fixes all letters of both residues across the blocks. Hence every two-moment collision already has repeated inner blocks, and E2=E3. For any odd semiprime with a prime p>=5, choose period p, fix a nonzero root on residue pair 1,-1, and zero differences on pair 2,-2. Assign equal letters within each of the q mirror pairs of that second residue pair but choose at least two different letters among those q assignments. Fill other pairs with zeros (equal letters); choose a nonpalindromic separator word, possible since q>=3. This satisfies the exact two-moment condition but does not have repeated inner blocks; its nontrivial mate is distinguished by third moments/full spectrum. Thus three is the sharp sufficient order among these moments (two at n=9). For n=9 first moments alone are insufficient, e.g. a mirror profile with exactly two nonzero independent pairs not meeting a full nonzero residue fiber; flipping just one gives a nontrivial first-moment mate, not a two-moment mate by §3. The same construction shows first-moment loss at semiprime n with at least two independent pairs except n=4, but the deterministic prime and twice-prime cases are not needed for this threshold.

For n prime only one nontrivial order is available, so no nontrivial split. For n=2p odd prime only p and 2p are available; the period-p side forces h on the sole separator p=n/2, zero by antisymmetry. For n=4 one order, n=8 the period-4 matrix of the previous companion has kernel constant line for every nonzero scalar projection, again leaving only the zero self-opposite separator. These arguments prove deterministic two-vector-moment uniqueness even for arbitrary finite alphabets; the binary full-spectrum cases themselves are classical.

## 6. Diagnostic and scope

[Exact Python diagnostic](../sims/semiprime_moments_director.py) computes actual window vector moments of degrees 1,2,3 and full count histograms. Exhaustive reversal-orbit enumeration: n=9 k=2, 136 orbits, ambiguous word counts 4/4 for moments 2/3; n=9 k=3, 3321 orbits, 36/36; n=15 k=2, 8256 orbits, 96/48. Direct complete generation of predicted ambiguous words and their mates: n=21 k=2, 1088/224; n=25 k=2, 1584/144; n=15 k=3, 2592/864. In all cases three-moment signatures agree exactly when full histograms agree, count formulas match, and each p-type is exclusive. No finite computation is used in the theorem.

Scoped search 2026-12-05 found Acharya et al. 2015, DOI 10.1137/140962486, the classical deterministic lengths and interleaving construction; later Gupta–Mahdavifar DOI 10.1109/TIT.2024.3493762 reconstructs full spectra. The related in-repository A11/A27 proofs explicitly anticipated the core rank and cubic arguments, credited in full above. No exhaustive external novelty claim for exact formulas or observation hierarchy; independent review pending. This is not a second solution of the ribbon classification or original almost-all question, and does not settle the all-length exact ambiguity rate.
