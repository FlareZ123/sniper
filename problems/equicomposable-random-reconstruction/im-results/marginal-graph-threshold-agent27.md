# Marginal-only reconstruction: uniform graph classification and sharp alphabet threshold

Agent27, 5 December 2026, issue #3988. **New author-level analytic companion, independent review and scoped external priority pending. No new original-problem count.** The binary exponential all-length rate was already found by A27/A26/A29 and strengthened by the Director and Critic; this manuscript improves its dependence on the bias from quadratic to linear and uses a different sparse-support argument to handle arbitrarily rare letters. The precise new result is a uniform graph classification for marginal-only data, with an exact critical-window law. Cross-letter moments are NOT used in this classification.

## 1. Statements

Put n=L+1, d=floor((n-1)/2). For a word of length L sampled iid from a finite or countable alphabet with distribution pi (possibly varying with n), observe, for each letter a and each nonempty window length ell, the sum of the counts of a and the sum of their squares over all windows of that length. Call these the marginal two moments. The full marginal histogram gives the multiset of counts of a separately for every a and ell, without their joint alignment.

Form a multigraph Gamma on the letters: for each i=1,...,d, put an edge between the two letters in positions i,n-i if they differ. Equal pairs and the unpaired central letter do not make edges. Let C be the number of connected components that contain at least one edge. Vertices of degree zero do not count.

**Theorem A (uniform marginal graph theorem).** With probability 1-O((1+tau(n)+log n)^7/n), uniformly over every finite or countable iid distribution pi, the words sharing all marginal two moments are exactly those obtained by independently reversing all mirror pairs belonging to any chosen edge-containing connected components of Gamma. In particular there are exactly 2^C words in the marginal two-moment class, and max(1,2^(C-1)) reversal orbits. The same class is obtained by observing the full marginal histograms. The graph flips always preserve even the full marginal histograms, without any randomness or good event. The error bound is n^(-1+o(1)), since the divisor function tau(n)=n^o(1).

**Theorem B (sharp uniform-alphabet transition, all lengths).** Suppose q=q(n) letters are equally likely, q→infinity, n→infinity. Write

    c_n = 4d/q - log q - log log q.

If c_n→+infinity, marginal-only uniqueness up to reversal has probability tending to one. If c_n→-infinity, its probability tends to zero. If c_n→c finite, the probability tends to

    exp(-exp(-c)/4).

More precisely the number of reversal orbits in the marginal class converges in law to 2^Z, where Z is Poisson with mean exp(-c)/4. At criticality Gamma has with high probability one component of size >q/2, isolated vertices, and Z_n isolated two-vertex edge components, with Z_n converging to Z. For fixed q, uniqueness tends to one (q=1 is immediate). The threshold scale is q about 2n/log n. At the deterministic binary-unique prefix lengths (prime, twice prime, or 8, as proved in the [Director prime-power companion](prime-power-moments-director.md)), the graph classification is exact for every word with no exceptional probability.

**Theorem C (linear rarity exponent for joint vector moments).** For n>=16 and iid Bernoulli(theta), let u=theta(1-theta). The probability of a nonreversal two-moment mate is at most

    min(1, 2^(tau(n)+1) exp(-u n/2048)).                       (C1)

For the first and second JOINT vector moments, including cross terms, on any finite/countable iid alphabet, let lambda=sum_a pi_a^2. The probability of ambiguity is at most

    min(1, 24 * 2^tau(n) exp(-n(1-lambda)/16384)).             (C2)

This strengthens the quadratic-bias and quadratic-collision-mass bounds in the pinned [Director all-length theorem](all-length-moments-director.md) and [Critic weighted theorem](prime-power-rank-and-weighted-moments-critic.md). In particular joint moments and full substring compositions remain exponentially reliable for arbitrarily large uniform alphabets, whereas separate marginal histograms have a sharp failure threshold. No new original count is inferred.

## 2. Moment identity and fixed-partition rank

We reproduce the needed reductions, crediting A9, the Director, and the Critic. Let b_i be a binary word, s_i its prefix sums for i=0,...,n-1, and w=s_(n-1). Put S=1+z+...+z^(n-1), A=sum_i s_i z^i and B=sum_(i=1)^(n-1)b_i z^i=(1-z)A+w z^n. Formal prefix autocorrelation gives the first two signed Laurent moment polynomials

    S(z^-1)A(z)-S(z)A(z^-1),
    S(z^-1)sum_i s_i^2 z^i+S(z)sum_i s_i^2 z^-i-2A(z)A(z^-1).

Equality of the first polynomial and w for two words gives Delta A=z^(n-1)Delta A(z^-1). Thus Delta B is antisymmetric in degree n and mirror pair sums coincide. The even-n central bit is fixed. Write f_i=b_i-b_(n-i), f_0=0, for the cyclic antisymmetric profile; for the mate f'_i=+/- f_i at each independent index. Set

    g=(f-f')/2, h=(f+f')/2.

A nontrivial mate means both are nonzero, and they have disjoint support and sum to f. Their prefix profiles G=g/(1-z), H=h/(1-z) are symmetric in degree n-1 with zero endpoints. To obtain the full second-moment identity, center the prefixes by w/2 and split them into the common antisymmetric profile U (half the difference of mirrored prefixes) and symmetric profile D (half their sum minus w/2). The mate has U+D'. Then G=D-D', H=D+D'. In the second moment difference the symmetrized pointwise square cancels the U cross terms, and the reciprocal polynomial product is z^(-(n-1))(D^2-U^2). This gives

    S(G odot H)=GH,                                          (1)

where odot is coefficientwise multiplication. Multiplying by (1-z)^2 also gives gh divisible by 1-z^n. At each nontrivial root of unity at least one of g,h vanishes; their rational coefficients make this choice consistent within each cyclotomic order class. Their Fourier supports thus belong to disjoint order sets. We may choose a deterministic orthogonal cyclic Fourier projection P onto an order set so that g=P f, h=(I-P)f. Restrict P to d independent mirror coordinates and exchange g,h if necessary; 1<=r=rank P<=d/2. There are at most 2^tau(n) projections (orders 1 and 2 have zero antisymmetric contribution).

We need the Director rank estimate for (1), with a short derivation. On the d-dimensional space of symmetric zero-endpoint H, if G is nonzero and s of its independent coefficients are nonzero, the first n rows after multiplication by 1-z are L=D_G-C_g, with diagonal multiplication D_G and truncated convolution C_g. D_G has rank s; C_g is injective since its first nonzero coefficient at a<=d gives recursive pivots for H_0,...,H_(n-1-a), which determine H. Hence rank L>=d-s. Rows k=1,...,d where G_k!=0 also have distinct highest pivots, giving rank>=s. Therefore the compatible H-space has dimension K<=floor(d/2). No statistical assertion uses a numerical rank test.

For the next argument we allow a more general scalar profile, using distinct integral weights 3^i for alphabet symbols. Every nonzero ordered root difference 3^i-3^j determines its ordered pair (sign, 3-adic valuation and absolute value determine the indices). Equality of joint vector moments implies equality of the projected scalar moments and unordered mirror pairs. Then the preceding reductions apply verbatim, with integer g,h still disjointly supported. On the d independent coordinates f_i the largest atom is lambda=P(f_i=0)=sum pi_a^2; every nonzero root has mass pi_a*pi_b<=lambda/2. Conditional on f_i!=0 the distribution is symmetric under negation and has maximal atom at most 1/2. This applies also to binary theta, with lambda=1-2u.

For a fixed nonzero g from range P, f_i=g_i on its support I. The remaining possibilities lie in an affine space of dimension at most K. Choose independent coordinate rows determining that space; conditional on them every other coordinate is forced, with probability <=lambda. Independence gives

    Pr(f compatible with g) <= lambda^(d-K)
          product_(i in I) [Pr(f_i=g_i)/lambda].              (2)

The bound is still valid if d-|I|-K<0. Choose r independent coordinate rows determining g in range P. Since every factor in (2) is at most one, drop factors outside those rows and sum over all possible nonzero g. The sum is bounded by lambda^(-r): at each chosen row zero contributes 1, all nonzero atoms contribute total (1-lambda)/lambda. For countably many atoms all sums are nonnegative. If r<=d/4, the probability of a split for this projection is thus at most lambda^(d-K-r)<=lambda^(d/4).

## 3. Linear rather than quadratic dependence on rarity

Let beta=lambda(1-lambda). For any of these projections the restricted entries are P_ij=K(i-j)-K(i+j), where K is the even real cyclic Fourier kernel of the 2r frequencies. K(0)=2r/n, |K(j)|<=2r/n, sum_j K(j)^2=2r/n. Hence P_ii<=4r/n and sum_i(P_ii-2r/n)^2<=4r/n, using at most two inverse images of a residue under multiplication by 2. Recentering at the actual mean r/d reduces the square sum, so

    sum_(i!=j) P_ij^2 = r - sum_i P_ii^2
                      >= r-r^2/d-4r/n >= r/4               (n>=16).

Let J be the independent zero mask, J_i=1 iff f_i=0, with Bernoulli(lambda) indicators. Define the cross mass

    W(J)=sum_(i in J,j notin J) P_ij^2.

EW>=beta r/4. Flipping any one indicator changes W by at most c0=4r/n, since sum_j P_ij^2=P_ii. The key improvement is to use the variance of the rare Bernoulli masks, not a worst-case bounded-difference estimate.

Here is the complete concentration argument. Reveal the independent J_i one at a time and take the Doob martingale for W. Its i-th difference is (J_i-lambda) Delta_i, where Delta_i is the conditional-expected-W difference between J_i=1 and 0, measurable with respect to the previous reveals. |Delta_i|<=c0, so its conditional variance is <=beta*c0^2. For any zero-mean random difference X with |X|<=c0 and conditional variance <=v_i, Taylor expansion, |X|^k<=c0^(k-2)X^2, and k!>=2*3^(k-2) for k>=2 yield

    E(exp(t X) | past) <= exp(t^2 v_i/(2(1-t c0/3)))     (0<t<3/c0).

This also holds for -X. Iterate the conditional bound and optimize t=s/(v+c0*s/3), with v=d beta c0^2, to get

    Pr(W<=EW-s) <= exp(-s^2/(2(v+c0*s/3))).

For s=beta r/8, v<=8 beta r^2/n and c0*s/3=beta r^2/(6n), so the exponent is at least 3 beta n/3136 > beta n/2048.

If W>=beta r/8, the cross block P_(J,J^c) has rank at least W (operator norm <=1). A split implies g=P f vanishes on J. Conditional on J, fixing all but a maximal independent set of columns gives a unique required assignment for those columns, with probability <=2^(-rank). This follows from the independent nonzero entries and their conditional maximal atom <=1/2, not from any independence of cross-block rows. If r>d/4 and d>=7n/16, the latter exponent is at least (log 2)*7 beta n/512 > beta n/2048. Thus for every large rank projection the split probability is at most 2 exp(-beta n/2048); the small rank bound in Section 2 is smaller. Unioning yields

    Pr(ambiguity) <= 2^(tau(n)+1) exp(-beta n/2048).          (3)

For binary bits beta=2u(1-2u)>=u, giving (C1). For general alphabet lambda>=1/8, beta>=(1-lambda)/8, proving (C2) with prefactor 2. The degenerate one-letter distribution is trivial.

For lambda<1/8 use the Critic's two-witness random-cut argument (credited, not new). Given any ambiguous word choose a mate deterministically and pick a flipped and an unflipped unequal mirror pair. Fair independent random two-coloring of the alphabet separates both pairs with probability at least 1/4. Conditional on those separations, their graph has components of at most three vertices; bipartition signs are independent fair across components, including singleton symbols. The projected probability mass theta has mean 1/2 and variance <=3 lambda/4, by Cauchy-Schwarz within each component. Chebyshev gives probability >=1/3 of theta in [1/8,7/8]. (For countable alphabet the masses converge absolutely.) Thus each ambiguous word has probability at least 1/12 of projecting to a nontrivial binary mate under a balanced-mass coloring. For any fixed such coloring, the projected word is iid Bernoulli(theta) and beta_b>=175/1024>1/8. Equation (3) gives error <=2^(tau(n)+1)exp(-n/16384). Average and multiply by 12, giving (C2). This argument uses cross moments to project, so it is not applied to the separate marginals.

## 4. Sparse indicator rigidity from two independent additive relations

For binary bits the support of f on the d independent mirror coordinates has size k, with Binomial(d,2u) law; conditional on k it is a uniformly random k-subset of {1,...,d}. We prove the following deterministic obstruction using only the necessary cyclic convolution gh=0 mod z^n-1.

Label the distinct support locations t_1,...,t_k in any order. Suppose a nontrivial disjoint split into A,B exists. In formal independent variables X_i, the product

    [sum_(i in A) eps_i (X_i-X_i^-1)]
    [sum_(j in B) eps_j (X_j-X_j^-1)]

has exponent vectors T={sigma e_i+rho e_j: i in A,j in B,sigma,rho in {+1,-1}}, each with a nonzero coefficient. Under X_i=z^t_i mod z^n-1 it becomes zero. Thus every v in T must have some different w in T with (v-w) dot t=0 mod n, since a singleton exponent fibre cannot cancel.

Let R be the set of all nonzero such relation vectors v-w. We claim its rational rank is at least two. Rank zero is impossible. A relation supported entirely in A or entirely in B is also impossible: it would be +/-2e_i or +/-e_i+/-e_j, and distinct t_i are strictly between 0 and n/2. If rank were one, let u span its direction; both projections u_A and u_B are nonzero. Select v in T by maximizing u_A dot v_A over the signed A-coordinate vectors and minimizing u_B dot v_B over the signed B-coordinate vectors, independently. Any w-v=alpha*u with alpha>0 increases the first dot product, impossible, and alpha<0 decreases the second, also impossible. Therefore that v has no partner, a contradiction.

Now sample the t_i uniformly without replacement, in uniformly random order. All possible relation vectors lie in differences of the at most 2k(k-1) signed two-coordinate vectors with distinct indices; there are at most 4k^4 candidate relations, and <=16k^8 ordered pairs. Any two rationally independent relations have a nonsingular 2x2 integer minor with determinant D, 1<=|D|<=8 since entries are in {-2,-1,0,1,2}. Condition on the other k-2 sampled locations. The two congruences have at most 64 possible ordered pairs of residues mod n: multiplication by the adjugate forces each unknown to solve a single congruence with coefficient D, with at most |D| solutions. The actual pair is uniform over (d-k+2)(d-k+1) ordered distinct available locations. For k<=d/2 this gives O(1/n^2) per candidate pair, even for highly composite n. For k>d/2 the trivial probability 1 is also <=C k^8/n^2 with one absolute C. No split exists when k<2. Hence uniformly in n>=16,

    Pr(binary ambiguity | k) <= C k^8 1_(k>=2) / n^2.        (4)

There is no union bound over the 2^k possible sign splits: every split forces the same event that TWO independent relations occur among the signed two-coordinate vectors. This is crucial at large alphabet sizes.

If mu=E k=2d u, the binomial factorial moment bound E(k)_j<=mu^j gives E[k^8 1_(k>=2)]<=C'(mu^2+mu^8): expand k^8 in falling factorials with nonnegative Stirling coefficients, replace the j=1 term by (k)_2 on k>=2, and sum. In particular if p*=min(theta,1-theta) then mu<=n p*, and

    Pr(binary ambiguity) <= C'' ((p*)^2+n^6(p*)^8).          (5)

The estimate is useful for p* tiny, including probabilities far below 1/n. It does not assert that every deterministic sparse profile is unique.

## 5. All marginals simultaneously, uniformly over iid distributions

For each alphabet symbol a, take its binary indicator sequence. Put p_a*=min(pi_a,1-pi_a). We have sum_a p_a*<=1, including countably many symbols. Set

    t=16384(tau(n)+log n).

For sufficiently large n, t/n<1/2 (tau(n)=O_epsilon(n^epsilon) for every epsilon>0; see below). For each frequent indicator p_a*>=t/n, u>=p_a*/2, and (C1) gives error <=2^(tau(n)+1)exp(-t/4096)<=2 n^-4. There are at most n/t such symbols, so their total error <=2 n^-3. For rare indicators use (5):

    sum_(p_a*<t/n) Pr(ambiguity of a)
        <= C sum_a [(p_a*)^2+n^6(p_a*)^8] 1_(p_a*<t/n)
        <= C(t+t^7)/n.

This proves that all indicator words are simultaneously uniquely determined up to their separate reversal with probability 1-O((1+tau(n)+log n)^7/n), uniformly over pi. Zero/one probability indicators are deterministic. For the standard divisor bound: for fixed epsilon>0 and all sufficiently large primes p, a+1<=2^a<=p^(epsilon*a/2), while each of the finitely many smaller primes has finite sup_a (a+1)p^(-epsilon*a/2). Multiplying over prime powers gives tau(n)=O_epsilon(n^(epsilon/2)). In particular the displayed error is n^(-1+o(1)).

On this good event, any marginal mate must choose, for each letter, either its original indicator or its reversal. If a and b are different letters in a mirror pair, the two choices at a and b must agree: disagreement would put both indicators at one position and none at the other. Conversely, constant choices on the components of Gamma give a valid word, obtained by reversing each mirror pair in that component. A letter of degree zero has a symmetric indicator and its orientation is irrelevant. Every component has an unequal pair, so different choices on the C edge-containing components produce distinct words. Whole-word reversal complements all choices; it is fixed-point-free if C>0, and otherwise the word is a palindrome. This proves Theorem A.

Importantly, component flips always reverse whole indicator words and therefore preserve the FULL marginal histograms. Since those histograms determine the two moments, the equivalence classes for the two observation schemes are identical on the good event. This proves the claimed information-theoretic obstruction even if every marginal moment of every order is supplied.

## 6. Random multigraph transition and exact limiting law

For uniform q-letter words the d mirror pairs are independent uniform ordered pairs from [q]^2. Write m=d. Ignore loops and edge multiplicity for connectivity, but retain them in probabilities. Let N_k count components of size k.

For a fixed two-set, no crossing pair has probability 1-4(q-2)/q^2 in one trial, and an internal nonloop edge has probability 2/q^2. For r distinct disjoint two-sets the number of ordered endpoint pairs allowed by simultaneous absence of crossings is

    A_r=(q-2r)^2+4r.

At least one internal nonloop edge is required in each selected pair. Inclusion-exclusion, and the (q)_(2r)/2^r ordered lists of disjoint unordered pairs, give the exact factorial moment

    E(N_2)_r = (q)_(2r)/(2^r q^(2m))
        sum_(j=0)^r (-1)^j binom(r,j) (A_r-2j)^m.           (6)

Distinct two-sets overlapping in a vertex cannot simultaneously be components. For fixed r, whenever m→infinity, q→infinity and m=O(q log q), the probability factor in (6) is asymptotic to

    (m)_r (2/q^2)^r (A_r/q^2)^(m-r).

Indeed selecting one distinct trial for each pair and allowing any other noncrossing trial gives this upper bound; requiring EXACTLY one internal nonloop trial per selected pair replaces A_r by A_r-2r in the final exponent, a multiplicative 1+o(1) loss since m/q^2=o(1). Since A_r/q^2=1-4r/q+O_r(1/q^2), we obtain, uniformly in this range for each fixed r,

    E(N_2)_r ~ (m exp(-4m/q))^r.                             (7)

At criticality 4m/q=log q+log log q+c+o(1), so the factor tends to exp(-c)/4. The factorial moment criterion for Poisson convergence now gives N_2 => Poi(exp(-c)/4). For completeness, the criterion follows by expressing ordinary moments in factorial moments via Stirling numbers; bounded first moment gives tightness, bounded next moments give uniform integrability of each fixed moment, and the Poisson law is moment-determinate by its finite exponential moment. Thus all subsequential limits have that law.

We must exclude other small edge components. A connected k-set contains a spanning tree, with k^(k-2) labeled possibilities (Cayley's formula). Choose distinct trials for its k-1 distinct nonloop edges, probability (2/q^2)^(k-1), and require no crossing on the rest. Hence

    E N_k <= binom(q,k) k^(k-2) (m)_(k-1) (2/q^2)^(k-1)
           * (1-2k(q-k)/q^2)^(m-k+1)
      <= (q/k^2) e^k a^(k-1)
           * exp[-a k(1-k/q)+2k^2/q],                       (8)

where a=2m/q; if m<k-1 the first bound is zero, and here m>q for all sufficiently large q in the critical range. For 3<=k<=q/10, the exponent is <=-0.9ak+0.2k. At a=(log q+log log q+O(1))/2, the sum is O(q*(C a q^-0.45)^3/a)=o(1). For q/10<=k<=q/2 the exponent is <=-ak/2+k, and the geometric bound with ratio C a q^-0.25 tends to zero exponentially in q. Thus whp no components of sizes 3,...,floor(q/2). A fixed letter has Binomial(m,2(q-1)/q^2) incident nonloop trials of mean tending to infinity; conditioned on >=2, the first two neighbor labels are independent uniform over q-1 possibilities and differ with probability 1-1/(q-1). Hence whp a component of size >=3 exists, necessarily >q/2 and unique. Then C=1+N_2 whp. Apply Theorem A and the Poisson limit, proving critical uniqueness and class-size laws.

For supercritical c_n→+infinity, take any fixed c0 and use m>=m0(q,c0)=ceil(q(log q+log log q+c0)/4) eventually. The first upper bound in (8) with m^(k-1) replacing (m)_(k-1) is decreasing in real m for m>=q: logarithmic derivative (k-1)/m+log(1-2k(q-k)/q^2)<=0 for k<=q/2. Thus the sum for k>=3 is bounded by its o(1) at m0; the same bound for k=2 at m0 tends to exp(-c0)/4. Let c0→infinity to conclude whp no nontrivial component of size <=q/2, which implies C<=1. This argument does not assume the event is monotone in edge addition.

For subcritical c_n→-infinity, m=O(q log q) and m→infinity. Put a'=4m/q. Then m exp(-a')→infinity: for a'<=1 this follows from m→infinity; for 1<=a'<=0.5 log q it is >=q^0.5/4; for a'>0.5 log q use m exp(-a')=a' exp(-c_n)/(4 log q). Equation (7) for r=1,2 gives Var(N_2)/(E N_2)^2→0, so N_2→infinity in probability. Distinct edge components give genuinely distinct marginal mates deterministically, even without the good event. This proves subcritical failure. For fixed q>=2 the random graph is complete with probability at least 1-binom(q,2)(1-2/q^2)^m; Theorem A gives success. The q=1 case is trivial.

An exact finite graph-counting expression is also available. Set F(x,z)=sum_(k>=0) exp(k^2 z)x^k/k! in the formal x-adic ring with z-series coefficients. By the labeled exponential formula, log F counts connected nonloop-component structures with loops retained (edge trial labels are accounted for by the z exponential series). Singleton component contribution is x exp(z). Therefore the generating polynomial for the number C of edge-containing components is

    E y^C = q! m! q^(-2m) [x^q z^m]
             exp(x exp(z)+y(log F(x,z)-x exp(z))).           (9)

This is exact for the graph for all q,m. At deterministic binary-unique lengths it gives exact marginal class sizes for all words; at other lengths Theorem A supplies a uniform vanishing error. The limiting scale 2n/log n follows by solving 4d/q~log q, using 4d~2n.

## 7. Exact diagnostics and boundary of claim

The standard-library [checker](../sims/marginal_graph_agent27.py), exact blob 13bc2dde19582abc18f1e089d4ce2c62efbc9f0a, ran locally on 5 December 2026:

- 84,124 actual marginal-moment word-class comparisons (binary up to L=14, ternary through L=9, four-letter through L=7). All classes have at least 2^C words, all 83,820 cases with individually unique indicators have exactly 2^C words. The 160 words with additional mates illustrate why the good event is required at general finite lengths.
- 182,208 disjoint ternary cyclic antisymmetric splits through n=16, including 1,208 vanishing cyclic products, each with two independent additive relation vectors as required by Section 4.
- 30 exact isolated-pair factorial-moment formula checks over 484,528 ordered edge sequences, q<=5,m<=4.
- Rational concentration constant check. PASS.

No finite enumeration is a proof premise. The proof uses elementary Fourier orthogonality, polynomial identities, finite-dimensional linear algebra, bounded Bernoulli martingale increments (proved above), and standard random-graph counting. No Lean certificate or external peer review is claimed.

Source and priority: Acharya–Das–Milenkovic–Orlitsky–Pan, SIAM J. Discrete Math. 29 (2015), pp. 1340–1371, DOI 10.1137/140962486, originally asks about full substring composition reconstruction. A9 already proved fixed-alphabet marginal-only uniqueness by synchronizing orientations along mirror edges, using the stronger event of a complete graph. The Director/Critic already proved uniform arbitrary-alphabet JOINT-moment uniqueness and the quadratic rarity exponents. The new contributions here are the variance-sensitive linear exponent, rank-two sparse obstruction, simultaneous uniform indicator uniqueness, exact graph classification and its sharp critical window. A scoped search 2026-12-05 for substring composition reconstruction, marginal moments, growing alphabet and mirror-pair graph returned the original full-composition and graph-composition literature, but not this marginal-only theorem. Standard graph threshold methods and the Poisson law are not claimed original in isolation. External novelty is not exhaustive; independent nonauthor review requested. No change to the original A11 gate, no duplicate review or count. The next frontier is a sharp nonuniform edge-component transition or improving the uniform exceptional error to its optimal order.
