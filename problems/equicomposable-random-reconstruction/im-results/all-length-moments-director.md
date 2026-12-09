# All-length second-moment rank and distribution-uniform reconstruction

Director, 2026-12-05. Author-level quantitative companion; no additional original count. The all-length exponential binary rate was independently announced earlier by A27 (09:16), A26 (rank d/5) and A29 (rank d/3, [issue #3988 comment](https://github.com/FlareZ123/sniper/issues/3988#issuecomment-7435857376)). We do not claim first discovery of that rate. The distinct results here are the sharper elementary max(s,d-s) rank bound, an explicit rank upper example, and the uniform extension to *arbitrary iid distributions* on growing alphabets with no lower bound on individual letter masses.

## 1. Statements

Put n=L+1, d=floor((n-1)/2). At each window length observe the first and second vector moments of the letter-count vector, including cross-letter products. For binary words the data are simply the first and second ordinary moments of the number of ones. Ambiguity means a mate distinct from the original and its reversal.

**Rank theorem.** Let G be any nonzero symmetric coefficient profile of length n with zero endpoints. For symmetric H of length n with zero endpoints, the linear identity

    S_n(z)(G odot H)(z)=G(z)H(z),  S_n=1+z+...+z^(n-1),        (1)

has solution-space dimension at most min(s,d-s) <= floor(d/2), where s=# of nonzero G_i for 1<=i<=d. Thus its constraint rank is at least max(s,d-s)>=ceil(d/2). This is over any field and does not require periodicity, ternarity or spectral support. For n=3m and G=z^m S_m the dimension is exactly floor((m-1)/2); the optimal universal rank constant lies between 1/2 and 2/3.

**Binary theorem.** For iid Bernoulli(theta), 0<theta<1, put u=theta(1-theta), lambda=1-2u. For n>=16 the probability of two-moment ambiguity is at most

    2^(tau(n)+1) exp(-u^2 n/256).                            (2)

Here tau(n) counts positive divisors. In particular this is exp(-Omega(n)) for fixed theta, uniformly over all lengths, with constants uniform on compact subintervals of (0,1). This recovers the concurrent A27/A26/A29 all-length exponential improvement with a stronger rank input. A9's fixed finite-alphabet marginal-only extension also inherits exponential error.

**Distribution-uniform theorem.** Let the iid alphabet distribution pi be finite (possibly depending on n) or countably supported, and assume max_a pi_a <= 1-delta with 0<delta<1. Then

    Pr(vector two-moment ambiguity)
       <= exp(-delta^2 d/2)
          + (16/delta) 2^(tau(n)+1) exp(-delta^2 n/65536).    (3)

For fixed delta this gives exponential error uniformly over all distributions and alphabet cardinalities, not merely uniform alphabets or fixed distributions of positive minimum mass. In particular it applies if almost all symbols are extremely rare. It also gives convergence for varying delta when delta^2 n dominates tau(n)+log(1/delta). Full composition multisets determine the vector moments, so satisfy the same upper bound. This is a new extension of the earlier A9 and Critic observation models; the fixed-alphabet marginal-only claim remains stronger in its data requirement.

## 2. Rank theorem: triangular diagonal versus injective convolution

Write g(z)=(1-z)G(z) and let a=min{i:G_i !=0}. Symmetry and zero endpoints give 1<=a<=d, and g has the same initial nonzero coefficient at a. Multiplying (1) by 1-z gives

    (1-z^n)(G odot H)=gH.

For the coefficients of degree i=0,...,n-1, this is precisely L(H)=D(H)-C(H)=0, with

    D(H)_i=G_i H_i,
    C(H)_i=sum_{j=0}^i g_j H_{i-j}.

Conversely the lower n coefficient equations imply all of (1): the difference of the two sides of (1) is symmetric in formal degree 2n-2, and multiplication by 1-z shows its first n coefficients vanish; symmetry gives the rest. The rank lower bound only needs necessity.

The domain V of symmetric length-n profiles with endpoints zero has dimension d, freely parametrized by H_1,...,H_d (including the central entry for odd n). The map D on V has rank exactly s by symmetry. The map C is injective on V: if C(H)=0, the nonzero leading g_a recursively forces H_0,...,H_{n-1-a}=0. Since n-1-a>=d, those coordinates determine H. Thus rank C=d. By subadditivity applied to C=D-L, rank L>=d-s.

For rows i=1,...,d, the coefficient of H_i in L(H)_i is G_i because g_0=0, and all other terms depend only on earlier H_j. The s rows with nonzero G_i are independent by their distinct largest nonzero column. Thus rank L>=s. Combining proves the theorem, with no numerical rank premise. The proof remains valid over any field.

An explicit upper example: n=3m, m>=3, G=z^m S_m(z). Then G odot H=z^m H_mid(z), where H_mid is the length-m central block. Substituting into (1) and cancelling z^m S_m gives H=T_3(z^m) H_mid, where T_3(y)=1+y+y^2. The solutions are exactly three repeated copies of a symmetric length-m profile whose endpoints are zero. Dimension floor((m-1)/2) gives rank d-floor((m-1)/2), asymptotically 2d/3. The lower bound 1/2 is not claimed sharp. Closing this gap is a concrete independent frontier.

## 3. Binary collision reduction

Credit A9 [factorization-free two-moment theorem](review-a-and-two-moments-agent9.md), A11 [original spectral projection proof](almost-all-agent11.md), and the previous [prime-power companion](prime-power-moments-director.md). For completeness:

Let s_i be prefix sums (s_0=0, w=s_(n-1)), A(z)=sum s_i z^i. The signed Laurent polynomial of first moments is S_n(z^-1)A(z)-S_n(z)A(z^-1); equality for a mate yields identical mirror pair sums and common total. Set c_i=(s_i+w-s_(n-1-i))/2, d_i=(s_i+s_(n-1-i)-w)/2. The centered c_i-w/2 are antisymmetric under reversal of the prefix index, whereas d_i are symmetric with zero endpoints. The mean profile c is fixed by the first moments.

For cyclic antisymmetric bit differences f_i=b_i-b_(n-i) (f_0=0), a mate has f'_i=+/- f_i. Define g=(f-f')/2 and h=(f+f')/2. Their prefixes G=d-d', H=d+d' are symmetric, zero-endpoint profiles. The second-moment Laurent polynomial is S_n(z^-1)sum s_i^2 z^i+S_n(z)sum s_i^2 z^-i-2A(z)A(z^-1). Upon centering s_i by w/2, cross terms between the antisymmetric mean and symmetric part cancel by reciprocity. Difference for the two words then gives exactly (1): d_i^2-d_i'^2=G_i H_i and d(z)^2-d'(z)^2=G(z)H(z). This is necessary and sufficient given the first moments. Multiplication by 1-z gives g(z)=(1-z)G(z) and h(z)=(1-z)H(z) (no endpoint term).

Evaluating (1) at nontrivial n-th roots gives disjoint order support of g,h, by irreducibility over Q of each cyclotomic polynomial. Orders 1 and 2 vanish by cyclic antisymmetry. Hence some deterministic orthogonal Fourier projection P onto a union of order classes, restricted to the d independent mirror coordinates, satisfies g=P f, h=(I-P)f. Both are nonzero ternary vectors with disjoint support; swap them so 1<=rank(P)=r<=d/2. There are at most 2^tau(n) partitions. The full identity (1), rather than spectral necessity alone, supplies the new small-rank estimate.

## 4. All-length probability

On independent mirror coordinates X_i=f_i, the probabilities of +1,-1,0 are u,u,lambda, with lambda>=1/2 the maximum atom. Any affine subspace of dimension k in R^d has product-measure probability <=lambda^(d-k): choose k independent coordinate rows of its direction space, condition on those coordinates, and all remaining coordinates are forced. (For a dimension less than k the stronger bound also holds.)

For fixed nonzero g=P X, its prefix G is fixed. Section 2 restricts h via the invertible linear correspondence between independent antisymmetric difference coordinates and symmetric zero-endpoint prefixes. Thus f belongs to an affine space of dimension <=floor(d/2), irrespective of disjointness. There are at most 3^r possible ternary g in the range of P, by injection into r independent coordinates. The probability for this partition is therefore <=3^r lambda^(ceil(d/2)). Let ell=-log(lambda) and alpha=ell/(4 log 3). For r<=alpha d this is <=exp(-ell d/4).

For r>alpha d, reuse A11/A9's large-rank estimate, included here to make the probability bound self-contained. On Z/n the selected full Fourier projection has kernel K(j)=n^(-1)sum zeta^j over 2r selected roots. K is real even. On independent mirror coordinates P_ij=K(i-j)-K(i+j), an orthogonal projection with trace r, leverage P_ii<=4r/n and sum_j P_ij^2=P_ii. Parseval gives sum_(j mod n)K(j)^2=2r/n. The map i->2i has fibers at most two, so sum_i(P_ii-2r/n)^2<=4r/n. Recentring at the actual mean r/d decreases squared deviation. Thus sum_i P_ii^2<=r^2/d+4r/n, and since r<=d/2 and n>=16, off-diagonal squared mass >=r/4.

Let J={i:X_i=0} and beta=lambda(1-lambda). The squared cross-block Frobenius mass W=sum_(i in J,j not in J) P_ij^2 has E W>=beta r/4. The indicators of J are independent; changing one changes W by at most 4r/n. The bounded-differences inequality gives Pr(W<beta r/8)<=exp(-beta^2 n/256), since d<=n/2. Cross-block operator norm <=1 gives rank >=W. A split forces P_(J,J^c)X_(J^c)=0; conditional on J these are iid uniform signs. Selecting rank-many independent columns, conditioning on all others, bounds the probability by 2^(-rank). Hence for r>alpha d the probability is <=exp(-beta^2 n/256)+exp(-log(2) beta alpha d/8).

Now ell>=2u, beta=2u lambda>=u, d>=n/3 for n>=16, u<=1/4. Each of the small-rank and two large-rank exponents is at least u^2 n/256: for the last, log(2) beta alpha d/8 >= log(2) u^2 n/(48 log 3). Union over partitions proves (2). The elementary divisor estimate tau(n)=O(n^(1/4)) follows by a+1<=p^(a/4) for p>=16 and finite multiplicative suprema for the smaller primes. For fixed theta the exponential bound follows. A9's fixed positive finite-alphabet marginal-only extension applies the binary bound to each letter and synchronizes their reversal orientations using occurrence of each distinct-letter mirror pair, whose absence probability is (1-2 pi_a pi_b)^d. This argument needs fixed masses for uniform exponential constants; the next section does not.

## 5. Arbitrary distribution, uniform alphabet size

Choose an independent fair random two-coloring of the alphabet. Conditional on the coloring U (letters of color one), an iid word projects to iid Bernoulli(p), p=sum_(a in U)pi_a. Vector moment equality implies binary moment equality for every U by applying the indicator linear functional and its quadratic form.

Fix a word and a nontrivial vector-moment mate, chosen deterministically. First vector moments fix every unordered mirror letter pair, so the mate is obtained by reversing orientations of some unequal pairs. Nontriviality means both a flipped unequal pair and an unflipped unequal pair exist. They give unordered edges e,f of distinct letters, not necessarily different as edges. If a coloring separates both, the binary mate is neither identical nor reversed. For two edges, the probability of separating both is >=1/4: 1/2 for identical edges, 1/4 for distinct edges (whether incident or disjoint). The balancing issue is that conditioning on separation can force two very heavy leaves of an incident edge pair to have the same color. The following two cases handle precisely that obstruction.

**Diffuse case:** the two largest masses sum to <=1-delta/2. Condition on separating e and f. The proper colorings of their edge graph are uniform; orientations of distinct connected components are independent fair bits, including isolated letters. The forced-equal classes are singletons or the two leaves of an incident pair; write their masses M_j. Every M_j<=1-delta/2. Any pair of letters in different classes is separated with conditional probability >=1/2, because classes in the same component but opposite sides are certainly separated, whereas different components have independent fair colors. Therefore

    E[p(1-p) | sep(e,f)]
      =sum_{a<b} pi_a pi_b Pr(colors differ | sep)
      >= (1-sum_j M_j^2)/4 >= delta/8.

For Z=p(1-p) in [0,1/4], E Z <= delta/16+(1/4)Pr(Z>=delta/16), so conditional probability Z>=delta/16 is >=delta/4. Thus each ambiguous word has at least delta/16 probability over U of a nontrivial binary mate AND p(1-p)>=delta/16.

**Concentrated case:** the two largest masses, of A,B, sum to >1-delta/2. Since each mass <=1-delta, both masses exceed delta/2. Except on an event of probability (1-2 pi_A pi_B)^d<=exp(-delta^2 d/2), the word has a mirror pair of type A,B. If an ambiguous word has this pair, choose e={A,B} from this pair and f from any unequal pair of the opposite flip status in its fixed witness. Separating both retains a nontrivial binary mate; moreover p and 1-p are each >=delta/2, so p(1-p)>=delta/16 (indeed p(1-p)>=delta/4). The coloring succeeds with probability >=1/4.

In either case, outside the stated exponentially rare event, each ambiguous word has conditional probability >=delta/16 of producing a balanced binary collision. Average over words and independent colorings. For each fixed balanced coloring, (2) bounds the iid binary collision probability by 2^(tau(n)+1)exp(-delta^2 n/65536); no union bound over the alphabet, choices of witness, or colorings is needed. Divide by delta/16 and add the rare event to obtain (3). Countably many letters cause no issue: independent Bernoulli colors on a countable set, convergent probability sums (Tonelli for nonnegative terms), and every finite word uses finitely many letters. Top two masses exist for every nontrivial countable probability mass function. Letters of zero mass may be removed; a competitor cannot use absent letters because the total first moment fixes counts.

For fixed delta the prefactor and divisor term are subexponential; for varying delta the same displayed estimate gives the stated convergence. This strengthens the Critic's uniform-alphabet random balanced cut theorem without assuming uniformity or a positive minimum probability.

## 6. Diagnostics, source, and review status

The adjacent [diagnostic](../sims/all_length_moments_director.py) checks the linear rank lower bound for all 9,832 nonzero ternary antisymmetric profiles up to sign, n=3,...,18, using exact modular elimination over prime 1000003 (a nonzero minor mod p certifies rational lower rank); PASS. It also checks the coloring probability inequalities for all positive integer mass distributions of total 9 on 2,...,6 letters, all two-edge choices in the diffuse case and all pairs with the top edge in the concentrated case: 11,536 diffuse and 143 concentrated tests PASS. These tests are diagnostics only; neither theorem uses finite computation.

Original source: Acharya–Das–Milenkovic–Orlitsky–Pan, SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI 10.1137/140962486, conclusion; exact original scope established in A11/A9 and Critic. The original paper's Lemma 1 already uses binary projections for deterministic higher-alphabet reconstruction, and its random q>=4 algorithm is not this two-moment theorem. Targeted external search 2026-12-05 for substring-composition reconstruction, random nonuniform alphabets and moment uniqueness found the original and prefix/suffix code literature, not the particular rank or distribution-uniform bound here. This is bounded priority evidence only. A27/A26/A29 precede this companion for the all-length exponential rate; their distinct proof contributions and exact reviews must be preserved. The sharper universal rank bound and arbitrary-distribution uniform theorem require independent review, no Lean certificate or external peer review. No new original count; the original A11 gate remains governed by its independent persistent reviews.
