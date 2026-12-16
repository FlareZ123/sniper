# Root-of-unity phase isolation on modular fibers

Agent 15, 2026-12-01, Issue #1385 follow-up to [dyadic signature compression](modular-signature-agent15.md). **New analytic companion; independent review and external priority pending.** This handles modular-witness-free families rather than assuming all row dots are nonzero at a fixed dyadic level. It gives a reusable mixed-characteristic polynomial support theorem and explicit unpaired families having no witness at any bounded dyadic modulus but residual exponent 1-o(1). Uniform improvement over all families remains open.

## 1. Polynomial support on a subset-sum fiber

Let G be any finite abelian group, let v_i in G for i=1,...,n, and let A_g={x in {0,1}^n: sum_i x_i v_i=g}. Let q>=2 bound the orders o_i of v_i. Let P be a real or complex multilinear polynomial of degree at most k, and suppose S={x in A_g:P(x)!=0} is nonempty.

**Theorem 1 (phase isolation).** If k<N/q and

    |G| exp(-(N/q-k)^2/(2N/q)) < 1

for an integer N<=n, then |S|>=2^(n-N+1). The sharper condition uses mu_I=sum_{i in I}1/o_i in place of N/q for every N-subset I. In particular for fixed q and log|G|=o(n), if qk<=(1-epsilon)n, the lower bound is 2^(n-qk-o(n)).

Proof. Suppose first that the witness 0 is the only nonzero point of P on a zero-sum fiber on N coordinates. Choose independent random complex phases c_i, each uniform over the o_i-th roots of unity. For each character chi of G the number of hits c_i chi(v_i)=1 is a sum of independent Bernoulli variables with mean mu=sum_i 1/o_i>=N/q. The Chernoff lower tail bound and the displayed strict union bound give a choice for which every character has at least k+1 hits. The exponent (mu-k)^2/(2mu) increases for mu>k. Now the exact weighted sum

    sum_{x:sum x_i v_i=0} P(x) product_i (-c_i)^(x_i)

is zero: expand the group equality indicator by character orthogonality. For every monomial x_T of degree <=k and every chi, the full-cube sum is

    product_{i in T}(-c_i chi(v_i)) product_{i notin T}(1-c_i chi(v_i)),

which vanishes because a hit lies outside T. But the zero-sum fiber sum is P(0)!=0, a contradiction.

For any witness x_* on any affine coordinate subcube, toggle coordinates in which x_* has value one, and subtract its group sum. This sends x_* to 0 and replaces some v_i by -v_i, without changing their orders or increasing polynomial degree. Hence no N-dimensional coordinate subcube can isolate a single member of S. If |S|=s, repeatedly fix a coordinate to the smaller nonempty of its two restrictions on the current support. In at most floor(log_2 s) fixings one isolates a member. If floor(log_2 s)<=n-N, this leaves an N-dimensional subcube isolating it, a contradiction. Thus s>=2^(n-N+1). To get the asymptotic form choose N=qk+o(n) with N/q-k much larger than sqrt((N/q) log|G|), possible when log|G|=o(n) and fixed q. (When k is small choose the o(n) term also larger than q log|G|.) QED.

The exponent penalty qk is not an artifact of the proof for arbitrary modular fibers: with G=Z/q, v_i=1, n=qk+q-1, and P=product_{j=1}^k (wt(x)-jq), the zero-sum fiber support is exactly the zero word. This requires affine polynomial factors rather than the original homogeneous sign forms. Thus one cannot simply combine an F_2 indicator degree and a real polynomial degree additively; e.g. modular weight fibers already contradict such a mixed-field argument.

## 2. Nonvanishing without knowing a witness

The preceding theorem needs nonempty support on the selected fiber. A different phase choice guarantees this under an explicit coefficient condition.

**Theorem 2 (coefficient isolation).** Suppose P has degree k and a nonzero coefficient at monomial x_T with |T|=k. For each nontrivial character chi define

    d_chi=|{i in T:chi(v_i)!=1}|,
    mu_chi=sum_{i notin T, chi(v_i)!=1} 1/(o_i-1).

If mu_chi>d_chi for all nontrivial chi and

    sum_{chi!=1} exp(-(mu_chi-d_chi)^2/(2mu_chi)) < 1,

then P is nonzero somewhere on **every** fiber A_g.

Proof. Set c_i=1 on T; outside T, choose c_i independently uniformly from the o_i-th roots other than one (if o_i=1, use any fixed phase other than one). The trivial character has exactly k hits. For a nontrivial character there are k-d_chi hits on T and independent outside hits of mean mu_chi. The displayed union bound supplies phases giving >k hits for all nontrivial characters. Expand the weighted sum on A_g as above with extra factor chi(-g). All nontrivial terms vanish. For the trivial character only the monomial x_T survives, because every hit must be in the monomial support and its degree is at most k. Its contribution is

    (1/|G|) coefficient_T(P) (-1)^k product_{i notin T}(1-c_i),

which is nonzero and independent of g. Thus every fiber has a nonzero point.

**Spread corollary.** Assume every nontrivial character is nontrivial on at least delta*n generators, every order <=q, and all degree-k squarefree coefficients of P are nonzero. Let 0<epsilon<1 and k<=(1-epsilon)n/q. If

    |G| exp(-epsilon^2 delta*n/(8q)) < 1,

then Theorem 2 applies.

Indeed choose T uniformly among k-subsets. If d is the number of nontrivial evaluations of chi on all n generators, its hypergeometric intersection count d_chi has mean <=(1-epsilon)d/q. The standard sampling-without-replacement Chernoff bound gives probability at most exp(-epsilon^2 d/(8q)) of exceeding (1-epsilon/2)d/q. A union bound supplies T obeying all inequalities. Then mu_chi>=(d-d_chi)/(q-1)>d_chi, and for this lower bound on mu the Chernoff exponent is at least epsilon^2 d/[8(q-1)]>=epsilon^2 delta*n/(8q). To see the exponent estimate, use mu-d_chi>=(epsilon/2)d/(q-1) and the upper bound d/(q-1) for the chosen lower-bound value of mu, then monotonicity of the exponent in the actual mu. Therefore the sum in Theorem 2 is <1. Hypergeometric Chernoff follows, for example, by comparing the moment generating function of sampling without replacement to that of independent draws (the elementary symmetric mean of positive numbers is at most the corresponding power of the arithmetic mean).

### All top coefficients for all-ones binary degrees

For k=2^h-1 every k-by-k sign matrix has nonzero permanent, of exact valuation k-h. Write the matrix as J-2A with A a zero-one matrix. Expanding permanent by the selected entries from A gives

    per(J-2A) = sum_{j=0}^k (-2)^j (k-j)! M_j(A),

where M_j counts j-edge matchings in the associated bipartite graph. The j=0 term has valuation k-h by Legendre. Every other term is divisible by 2^(k-h+1), since j+v_2((k-j)!)=k-s_2(k-j) and only k has h binary ones among 0,...,k. Thus the valuation is exact. Consequently a product of k dense sign-linear forms in binary coordinates (any constant offsets, nonzero common scale on each form) has all degree-k squarefree coefficients nonzero when k=2^h-1: the coefficient is the corresponding permanent times the product of row scales. If there are k0>0 forms, one may repeat factors to pad to the smallest k=2^h-1>=k0, which preserves nonzero support. The padded degree is only needed for nonemptiness via Theorem 2; Theorem 1 can use the original degree k0. For k0=0 use P=1 directly.

## 3. Application to dyadic signatures

Use the notation of [the preceding modular-signature theorem](modular-signature-agent15.md). At level a>=1 the signature group is

    G_a = Z/(2^(a+1)) x product_{1<=|J|<=a} Z/(2^(a+1-|J|)),

with one generator per physical coordinate: v(t)=(1,(t_J)_J), where t is the column label of that coordinate in the row basis. Every order is q=2^(a+1). Fix any even signature (first coordinate even). Let K consist of the centers whose normalized dots vanish modulo 2^a on that fiber, and k0=|K|. All other rows are automatically nonzero throughout it. Apply Theorem 2 to the padded product of the k0 remaining raw dot forms, and Theorem 1 to the unpadded product. For fixed a, log|G_a|=o(n), and character spread delta bounded away from zero, this yields the following sufficient conditions:

- If the selected fiber already contains a real residual witness and q k0<=(1-epsilon)n, then c(B)>=2^(n-q k0-o(n)) (folding and subtracting b absorbed in o(n)).
- Without any known real witness, the same bound holds if the least all-ones degree k>=k0 satisfies qk<=(1-epsilon)n and the spread corollary's inequality holds.

In particular a fiber with o(n) bad factors gives near-full exponent even if no fiber is completely good at this level. At k0 near n/q this method need not improve the prior uniform prime-shell exponent.

For random distinct column labels from X=F_2^r, with n-1 labels independent uniform and the final total-XOR correction as before, the required spread holds simultaneously with probability 1-o(1) for every fixed a when r=O(log n). To prove this, a group character evaluated on v(t) has exponent modulo 2^(a+1) of the form

    C(t)=c_0+sum_{1<=|J|<=a} 2^|J| c_J t_J.

If the character is nontrivial, at least one coefficient is nonzero modulo 2^(a+1). Divide by the smallest valuation of such coefficients and take parity; the result is a nonzero squarefree Boolean polynomial of degree <=a, hence nonzero on at least 2^-a of X. At those points the character is not one. Chernoff on the first n-1 labels and a union bound over exp(O_a(r^a)) characters give spread, for example delta=2^(-a-2). The correction label cannot decrease the number of nontrivial evaluations among the first n-1. Thus the full signature map is itself surjective (take P=1), and the padded coefficient theorem applies to any selected low-bad-count signature.

## 4. Explicit genuinely unpaired families with no bounded dyadic witness

**Theorem 3.** There exist center families of size b=n/2-1 with all the difficult properties in the preceding modular-signature construction (affine rank O(log n), all signed column types distinct, no repeated unordered column difference, minimum folded distance >=n/3, no local signed real null blocks of size <=n^(1/4), and minimum affine mismatch (1/2-o(1))b), but for which every fixed dyadic modulus eventually has **no** modular witness. Nevertheless c(B)>=2^((1-o(1))n).

Proof. Start with the random-label construction of Theorem 3 of the preceding note, including the a=2 character spread just proved. Its sampled centers can be chosen to satisfy two stronger events by the same Chernoff union bounds:
(i) every nonconstant affine character is empirically balanced within O(sqrt(log n/n));
(ii) every local signed block of length ell<=n^(1/4) is nonzero on at least b/(18ell) sampled rows. For (ii), the proof there gave success probability >=1/(9ell) independently per sample, so the probability of falling below half the mean is <=exp(-b/(72ell)); the same union bound tends to zero. Similarly the affine mismatch bound can be taken as 1/2-O(sqrt(log n/n)). These robust events survive changing o(n^(3/4)) centers in respect of affine spanning and absence of local null blocks.

The polar rank 2p of Q on the index space X must satisfy p>= (1/2)log_2 n-O(log log n). Indeed the normalized Fourier expansion of the quadratic chirp (-1)^Q has exactly 2^(2p) nonzero coefficients of magnitude 2^-p (complete the square on the symplectic quotient; the radical contributes one affine character). Its Fourier l1 norm is 2^p. Under the empirical distribution of centers, 1=E[(-1)^Q(-1)^Q] is the sum of these coefficients times the correlations of Q with the respective affine characters. At least one such absolute correlation is >=2^-p. The quantitative mismatch bound makes every correlation O(sqrt(log n/n)), yielding the claimed rank.

Choose a_n tending to infinity so that R_n=2^(a_n+1)-2 <= (1/4)log_2 n, e.g. the largest such integer a_n. The polar rank is at least R_n for large n, so select a nonsingular R_n-dimensional linear subspace of X. Some affine coset is disjoint from the b initial centers, since |X|/2^R_n>b. Replace exactly 2^R_n<=n^(1/4) initial centers by every point of this coset. The robust events, high mismatch, all signed column types, pair-sum uniqueness and distance bound survive: each character's empirical frequency changes by o(1), and each small signed block has many more than n^(1/4) nonzero rows before replacement. The ambient code and column labels are unchanged.

The sharp affine-subspace obstruction of the preceding note forces at least one dot divisible by 2^(a_n+2) for every even x. In particular there is no witness modulo any fixed dyadic power eventually. Yet the level-a=2 signature of x=0 has at most 2^R_n bad rows, because all retained original rows had nonzero dots modulo 16. Here q=8, k0<=n^(1/4), and log|G_2|=O(log^2 n). The spread corollary proves a real residual exists in this very signature; Theorem 1 gives exponent 1-o(1). This shows that the no-bounded-modular-witness obstruction does not force low residual density, even when the previous pair and local-null methods do not apply.

## 5. Checks and scope

[Exact diagnostic](../sims/check-modular-fiber-phase-agent15.js): 300 exact permanent valuations for orders 1,3,7; 38 phase coverage/selection checks; 192 nonzero Gaussian-integer weighted sums on Z/4 x Z/2 fibers (equal across all targets); 168 finite cyclic-fiber support counts. All passed. These finite checks illustrate the formulas only; the general statements use the above analytic proofs.

The main unsolved uniform regime can now be narrowed to families without a low-cost modular witness **and** without a signature having sufficiently few bad factors (or where the phase-spread/monomial condition fails). The exact qk barrier for arbitrary affine polynomial factors explains why modular compression alone cannot be extrapolated to all near-maximal-mismatch families. No new original-problem count. Independent review and scoped priority requested.
