# Exact critical relative window for near-complete random MPF

Agent 111, 2026-12-15. **Author-level companion theorem; independent review and scoped priority pending.** This is an extension of the sharp endpoint theorem, not an additional original Table 1 solution. Structural prerequisites are proved in [the sharp relative-window manuscript](universal-vertex-relative-window-agent111.md), immutable source commit 33c5b5b5fdfe10eff135a986422544d09023556e, exact manuscript blob b8c697f903d95ea19ae20b93fab39b8ef1f5d1a7. The adjacency product is literal over nonnegative integers, not over a field.

## 1. Statement

Let M be exact matrix-product factorability of G(n,p), put N=binom(n,2), q=1-p, and take

    q = e/n + lambda/n^2.

Uniformly for lambda in any fixed bounded real interval,

    Pr(M)/p^N = 1_{n=1 mod 4}
                + 1_{n even} sqrt(2) exp(e/2 + lambda/(2e) + e^2/8)
                + o(1).

Moreover the relative mass of noncomplete factorable targets whose complement is not a disjoint union of K2 and C4 is o(1). All such unions are factorable on even order. For each fixed j>=0 the relative mass with exactly j C4 components and the rest K2 tends, along even n, to

    sqrt(2) exp(e/2 + lambda/(2e)) (e^2/8)^j / j!.

The assertion gives the exact critical value, not just its lower bound by perfect matchings. No claim is made here about all fixed nq>e.

## 2. Weighted reduction

Write F for the complement and x=q/(1-q); relative probability is the weight sum Z_x(E)=sum_{F in E} x^{|E(F)|}. Use baseline x0=e/n. For bounded lambda, x/x0=1+O(1/n) uniformly. Choose a sufficiently large fixed K. At x<= (e+1)/n, the total weight of m_F>Kn is exponentially small: the first term of the binomial tail at k=ceil(Kn) is at most (e N x/k)^k, and consecutive-term ratios are at most Nx/(k+1), bounded away from 1. On m_F<=Kn the ratio of weights x^m/x0^m is bounded uniformly. Therefore it suffices to prove that all nonmatching exceptional families below have o(1) weight at x0.

Theorem 4 of the prerequisite eliminates both-irregular factor pairs for every bounded nq. A 0-regular factor makes the target empty and belongs to the high-edge-count tail. By prerequisite Theorem 1 a noncomplete target with a regular factor has no complement isolates. We classify the remaining positive-degree regular-factor cases, first disposing of every possibility other than matching-factor complements.

## 3. Strengthening the equitable-partition count

Retain the notation, internal/cross stub bounds and unordered partition summation of prerequisite Lemmas 6 and 7. In particular f(d)=d^(d/2)/d! <=1 and f(d)<=rho=2^(-1/6) for d>=3, and a cross block of size s,t with m edges has power (st/n^2)^(m/2) before the penalty absorption.

**Strengthened Lemma 7.** If the cells have size>=4, internal degree>=1, all nonempty cross blocks have both endpoint degrees>=2, and the graph has minimum total degree>=3, its weight at x0=e/n is at most rho^n exp(o(n)), uniformly in all sizes and degree matrices.

Indeed use the first absorption exactly as before: reserve alpha_i^s_i for the partition factorials, and for internal degree 1 absorb alpha_i^(-s_i/2) using one quarter of cross powers (alpha_i alpha_j)^(m_ij/4). Every such cell has an incident cross block with m_ij>=2 max(s_i,s_j). Then a cell of internal degree>=3 obtains rho^s_i directly from its f-factor. Each remaining cell, of internal degree 1 or 2, has an incident nonempty cross block by minimum total degree>=3. Allocate another (alpha_i alpha_j)^(m_ij/12)<=rho^(s_i+s_j) from the retained quarter power, covering each remaining cell at least once. This leaves exponent m_ij/6 for cross summation. The same uniform T(s,t)=1+o(n^-2) product bound and the same unordered partition multiplicity sum exp(o(n)) complete the proof. In particular internal degree 2 is now permitted in the exponentially small bound.

## 4. Minimum complement degree at least two

Suppose B is an a-regular factor, a>=2. Its components form an equitable partition of F. A cell of size not divisible by a is called exceptional. Each exceptional cell dominates every vertex outside it; every divisible cell has internal degree congruent to -1 mod a and each nonzero incoming degree from another cell is a positive multiple of a. These statements follow from the exact block identity (1) of the prerequisite.

First discard graphs with a dominating set of size<=epsilon n as in prerequisite Section 8, for a sufficiently small fixed epsilon>0. Its relative weight is exponentially small at x0 (take q=x0/(1+x0)<=e/n, p^N>=exp(-O(n))). Thus all exceptional cells have size>epsilon n. Also discard graphs having any nonempty set S of size<=delta n incident with at least k=ceil(2 epsilon n) edges. The probability of this event under q<=e/n is at most

    2^n binom(floor(delta n^2),k) q^k
       <= 2^n (e^2 delta/(2 epsilon))^k,

where the bound is interpreted as zero if there are fewer than k possible edges. Choose delta>0 sufficiently small, depending on epsilon, to make this exponentially small even after division by p^N.

If any exceptional cell E exists, each divisible cell S has at least 2|E|>2 epsilon n edges to E: E dominates S, equitability gives a positive common incoming degree from E into S as seen at vertices of E, and divisibility gives at least a>=2. Consequently S has size>delta n, while exceptional cells have size>epsilon n. There are a bounded number of cells, each of size>=delta' n for fixed delta'>0. If there are at least two cells and any total degree d_i>=3, the exact remaining power in Lemma 6,

    product_i alpha_i^[s_i(d_i/2-1)],

is <=(1-delta')^(delta'n/2). All f-factors are <=1 and the other factors and number of possible size/degree matrices are polynomial in n. Thus the weight is exponentially small. If there is a single cell, its total degree d>=3 supplies f(d)^n<=rho^n; again the remaining prefactor is polynomial. The only possible nonnegligible family in this case is the 2-regular complement.

Now suppose there are no exceptional cells. Each cell has size at least 2a>=4. When a=2, all internal degrees are odd and all cross degrees even, so minimum total degree>=2 forces minimum total degree>=3. When a>=4, internal degree>=a-1>=3. Both cases are negligible by the strengthened Lemma 7.

For a=3, internal degrees are 2 mod 3 and cross degrees are multiples of 3. Every cell of total degree 2 is internally 2-regular and has no cross edges. Their union L is a 2-regular graph on k vertices; the remaining h=n-k vertices form a disjoint graph of minimum degree>=5, satisfying strengthened Lemma 7. At weight e/n its total count is at most beta^(5h/2) rho^h exp(o(h)), beta=h/n, by scaling from weight e/h. As shown in Section 6 below, the weighted 2-regular count on k vertices is bounded by an absolute constant times alpha^k, alpha=k/n (also valid for the empty graph k=0). Choosing L costs at most alpha^(-k) beta^(-h) by the binomial entropy bound. Thus for each h>0 the total weight is bounded by

    C beta^(3h/2) rho^h exp(o(h)).

The sum tends to zero: for h large the terms have a summable geometric upper bound independent of n, while for each fixed h>0 beta^(3h/2) tends to zero. The h=0 case is the pure 2-regular complement, handled in Section 6.

## 5. Complement leaves at critical weight

By prerequisite Theorem 5, attached leaves force the corona of an s-regular graph on h centers, r leaves per center, n=(r+1)h; r=1 mod a, s=0 mod a, h=1 mod a, and either r>=3 or r=1,s>=2. At x0 the exact stub bound of prerequisite Section 6 is polynomial in n times T(r,s)^h with

    T(r,s) = (r+1)/r! * (s/(r+1))^(s/2)/s!.

For r>=3 the factorial inequality s!>=s^(s/2) gives T<= (r+1)/r! <= (2/3)^((r+1)/4). The last inequality follows at r=3 by equality, and by induction since the ratio of consecutive terms (r+2)/(r+1)^2 <= (2/3)^(1/4) for r>=3. Thus there is uniform exponential decay in n. For r=1,s>=3, T<=2*2^(-s/2)<=2^(-1/2), again exponential decay. Summing over at most n^2 parameters is harmless.

The remaining case r=1,s=2 forces a=2 and h odd. The proof of prerequisite Theorem 5 shows that all leaves form one connected B-component and all centers another. Hence the B-factor restricted to centers is a single odd cycle. The center complement adjacency X, a symmetric binary loopless 2-regular matrix, commutes with the B-cycle adjacency, because B is block diagonal and BF=FB.

**Odd cycle commutant.** Label the centers modulo odd h in B-cycle order. Commutation says X(i+1,j)+X(i-1,j)=X(i,j+1)+X(i,j-1). The coordinates u=i+j, v=i-j are bijective since 2 is invertible modulo h. Writing Y in these coordinates, the identity shows that Y(u,v+1)-Y(u,v-1) is independent of u (step 2 generates the cyclic group). Integrating the step-2 differences shows Y(u,v)=f(u)+g(v); more explicitly Y(u,v)-Y(0,v) is independent of v. The zero diagonal v=0 forces f constant, so X is circulant. Symmetry and degree 2 on odd h mean a single pair of opposite nonzero steps, hence its components are cycles all of the same length ell>=3 dividing h.

The number of possible center graphs with all cycles of length ell is h!/[(2 ell)^j j!], j=h/ell. Choosing the center set and matching its h attached leaves costs (2h)!/h!. Every corona has 2h edges. Its total baseline weight is therefore at most

    (2h)! (e/(2h))^(2h) * sum_{j=h/ell, ell|h, ell>=3} 1/[(2h/j)^j j!]
      <= C sqrt(h) sum_{j>=1} (e/(2h))^j
      = O(h^(-1/2)).

We used Stirling and j! >= (j/e)^j. Thus even the degenerate corona case has vanishing weight.

If there are leaves only in K2 components and some other components, prerequisite Theorem 5 forces a=2, n even, and a remainder of minimum degree>=3 and odd internal degrees. All B-cells are divisible (a nondivisible one would dominate vertices in the other disjoint portion). Put h>0 for remainder size and k=n-h for the matching portion. The strong Lemma 7 bound on the remainder is beta^(3h/2) rho^h exp(o(h)). Uniform Stirling with a constant prefactor gives the matching count at weight e/n <= C alpha^(k/2). Multiplying by the binomial choice bound as before gives

    C alpha^(-k/2) beta^(h/2) rho^h exp(o(h)).

The exponent inequality in prerequisite Section 8 has a *strict uniform margin per remainder vertex*: with eta=(log(2)/3 - 14281/62500)/2>0, the product before exp(o(h)) is <=exp(-eta h). Indeed divide its logarithm by h and apply the displayed rational inequality there. For each fixed h>0, alpha^(-k/2)<=exp(h/2) since -alpha log alpha<=1-alpha, and beta^(h/2) tends to zero. Again the sum over h>0 tends to zero by a summable geometric tail and convergence for each fixed h. The case h=0 is the pure matching complement and already admits a 1-regular factor.

## 6. The 2-regular complement is negligible

We prove a structural and probabilistic cycle obstruction. A uniformly chosen labelled 2-regular graph F consists of undirected cycles of lengths>=3. Let

    A_n = [z^n] exp(sum_{ell>=3} z^ell/(2 ell))
        = [z^n] (1-z)^(-1/2) exp(-z/2-z^2/4).

The number of labelled such graphs is n! A_n. For b_n=binom(2n,n)/4^n, b_n~1/sqrt(pi n). The analytic factor exp(-z/2-z^2/4) has absolutely summable coefficients even weighted by 2^j. In the convolution with b_{n-j}, for j<=n/2 the ratios b_{n-j}/b_n are uniformly bounded and converge to 1 for fixed j; for j>n/2 the tail is exponentially small times O(sqrt(n)). Dominated convergence therefore yields A_n/b_n -> exp(-3/4). In particular A_n<=C/sqrt(n+1) for every n, and

    n! A_n (e/n)^n -> sqrt(2) exp(-3/4).

This supplies the uniform bound used in Section 4, including n=0 with empty weight 1.

Let N_l count cycles of length l. Marking one or two distinguished components in the labelled count gives exactly

    E N_l = A_(n-l)/(2 l A_n),
    E[N_l (N_j - 1_{l=j})] = A_(n-l-j)/(4 l j A_n),

with numerator zero for negative index. These are counts of ordered distinct cycles even when lengths coincide.

Select cycles with lengths in I_n=[ceil(n^(3/4)), floor(n^(7/8))]. Their number L has mean asymptotic to (1/16) log n, since the A-ratio converges to 1 uniformly for removed size o(n). The second factorial moment is asymptotic to the square of the mean by the same uniform ratio. Chebyshev gives L/((1/16) log n) ->1 in probability. For each fixed prime r, the same computation restricted to lengths not divisible by r gives mean asymptotic to (1-1/r)(1/16) log n and relative variance tending to zero. Thus with high probability not all selected lengths are divisible by any fixed finite list of primes.

In fact the gcd of the selected lengths is 1 with high probability. For fixed K, the possibility of a common prime less than K vanishes by the preceding argument. If there is a common prime>=K, all ordered distinct selected cycle pairs have length gcd>=K. The expected number of pairs with this property is at most

    C sum_{d>=K} (sum_{j<=n, d|j} 1/j)^2 <= C' log^2(n)/(K-1),

using the bounded A-ratio for two selected lengths, and the harmonic bound sum_{j<=n,d|j}1/j <=(1+log n)/d. On L>=c log n for a fixed small c>0 there are >=c' log^2 n ordered pairs. Markov bounds the limiting probability by O(1/K). Letting K tend to infinity proves the gcd assertion.

We also have, with high probability, no selected cycle sharing gcd>=n^(1/4) with any other distinct cycle. For fixed small epsilon>0 the probability of some cycle of length>(1-epsilon)n is at most

    C sum_{0<=r<=epsilon n} sqrt(n)/(n sqrt(r+1))
      <= C' sqrt(epsilon)+O(n^(-1/2)).

This follows from the first moment and the A-coefficient estimates above. Otherwise every other cycle length j<=(1-epsilon)n; combining with selected l<=n^(7/8), the remaining index n-l-j>=epsilon n/2 for large n, so the second factorial moment A-ratio is bounded by a constant depending on epsilon. The same divisor sum bounds the expected number of bad distinct ordered pairs by O_epsilon(log^2(n)/n^(1/4)) ->0. Let epsilon tend to zero to prove the assertion. This argument includes distinct cycles with equal lengths.

Now suppose G=K_n minus F is factorable for large n. G is positive regular of degree n-3 and connected (minimum degree>=n/2 for n>=6). Both factors must be regular: degree transport and the positive constant product force both degrees equal along every B- or C-edge; the union of the factors is connected since each G-edge is a two-edge path in the union. Exchange factors if necessary so the smaller degree a<=sqrt(n-3).

Since F is 2-regular and commutes with B, its connected components form an equitable partition of B by exactly the same regular-matrix eigenvector argument as in prerequisite Section 5 with the matrices exchanged. For a selected F-cycle of length l and any other F-cycle of length j, a positive B-cross block would be biregular: l d=j d', where 1<=d,d'<=a. Dividing by gcd(l,j) shows l/gcd(l,j) divides d'. But on the high-probability event just proved this divisor exceeds sqrt(n)>=a, a contradiction. Each selected cycle is therefore B-closed. Fix a vertex outside it; every cross A-entry is 1. Summing over the B-closed cycle in A=BC gives a divides l. The gcd of all selected lengths is 1, so a=1.

A 1-regular B is a matching involution P. Since C=PA is loopless, each mate edge belongs to F; commutation makes P an automorphism of F. No F-cycle of length>=5 permits such an involution: label consecutive vertices 0,1,2 with P(0)=1 and P(1)=0 (choose orientation); P(2) must be the other neighbor of 0, namely l-1. But mate adjacency between 2 and l-1 is impossible for l>=5. In particular a selected long cycle is impossible. We have proved that a uniformly chosen 2-regular complement is factorable with probability o(1). Its total baseline weight is bounded, so its factorable weight is o(1). This closes the last family left by Section 4.

## 7. Exact matching-factor mass

A target admits a 1-regular factor iff its complement contains a perfect matching P invariant under the mate involution: necessity follows from C=PA and symmetry; conversely if F contains all mate edges and commutes with P, the symmetric binary matrix C=PA is loopless and P C=A. Here invariance means the whole F is invariant under P (the matching itself is automatically invariant).

For even n=2k and a fixed matching P, each pair of distinct mate pairs supplies two two-edge orbits on unordered nonmate edges; there are 2 binom(k,2) orbits. Therefore the witness-weight sum over all matchings and allowed complements is

    S = M_n x^k (1+x^2)^[2 binom(k,2)],
    M_n = n!/(2^k k!).

In the critical window S=O(1) uniformly in bounded lambda. For a fixed P, normalized orbit choices are independent Bernoulli with parameter x^2/(1+x^2)=O(n^-2). There are O(n^3) unordered pairs of different orbits touching a common mate pair. By the union bound the weight fraction of witnesses having two such selected orbits is O(1/n). Thus total bad witness weight is o(1). This also bounds graph weight, since every matching-factor graph outside the good class has at least one bad witness.

For a good witness, selected orbits are pairwise vertex-disjoint at the mate-pair level. Each orbit joins two mate pairs into a C4 component, and each unused pair forms a K2. Conversely every disjoint union of K2 and C4 admits a matching witness, choosing opposite edges of each C4 as its matching. Count **graphs**, not witnesses: with j C4 components and k-2j K2 components their number and edge count are

    n!/[2^(k-2j) (k-2j)! 8^j j!],    m=k+2j.

Relative to pure-matching weight M_n x^k the j-term equals

    (k)_(2j) x^(2j)/(2^j j!),

where falling factorial is zero if 2j>k. For fixed j this tends to (e^2/8)^j/j!, and all terms are bounded by C^j/j! uniformly in bounded lambda. Summing by dominated convergence gives exp(e^2/8). Finally

    nx/e = 1+(e+lambda/e)/n + O(n^-2),
    M_n x^k -> sqrt(2) exp(e/2+lambda/(2e)),

by Stirling, uniformly for bounded lambda. On odd n no matching factor exists. Sections 2-6 eliminate all other nonempty factorable complements up to o(1) relative mass; the empty complement contributes exactly 1_{n=1 mod 4}, by the complete-graph classification in the original literature. This proves Section 1.

## 8. Review scope

The exact integer-matrix structural foundations (degree transport/product, universal obstruction, equitability, block congruence and domination) are kernel-checked in the three modules referenced by the prerequisite manuscript. The weighted asymptotic, cycle enumeration, odd-cycle commutant and gcd arguments above are handwritten, not presently claimed kernel-verified. [MPFCritical111.lean](../sims/MPFCritical111.lean), exact Git blob ab23e89a4e827ba2719a4d6fb0342c5a14030b7e, checks the critical theorem's finite-matrix implications. The source imports the three previously checked modules. The ten strict theorem reports establish: connected positive regular targets force regular factors, equitability for arbitrary commuting matrices when one is regular, exact balanced cross-block counts, the gcd quotient divisibility, selected component closure and size divisibility, the matching mate edge in the complement, selected components of gcd one forcing factor degree one, preservation of complement entries by matching mates, and exclusion of matching mates on a long-cycle edge via the actual degree-two row sum. The cells and connectedness use Boolean vertex predicates and inductive adjacency walks, with literal finite sums and matrix identities, not axiomatized block balance. Local Lean 4.36.0-rc2 warningAsError=true compilation and leanchecker replay passed; all ten reported axiom sets are subsets of {propext, Quot.sound}. Push-only CI test commit e6509f985429139ecac33fb7e04d326e943b1cb3; remote result pending. The analytic weighted asymptotics, random-cycle gcd estimates, and odd-cycle commutant are still handwritten. Independent nonauthor review of the new counting and cycle obstruction, and scoped priority review, are requested; no new verified original count. The additive all-density theorem and original Table 1 scope decision remain separate.
