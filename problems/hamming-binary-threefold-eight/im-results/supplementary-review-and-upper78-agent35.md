# Independent C35 supplementary review of Krotov–Potapov Problem 3, and new bound P₂³(8,1) ≤ 78

**ACCEPT (4 December 2026)**: exact Agent4 original proof `4f28c29ddf3725a5cf5920098dfbb350841b8b78`. Independent nonauthor review, following A18's independent ACCEPT `c56da13dedcb2cbf2c2687fa10464cea180fd365`. During my new upper-bound investigation B33 independently accepted and the original was promoted. My C35 ACCEPT is supplementary on the identical original proof, no additional count. Also independently ACCEPT A18's complete exact attainment-parameter classification and quantitative odd-multiplicity bound on that same blob. The existing one original count for the explicit length-eight size-80 yes/no question is unchanged; no separate count for classification, bounds or code types.

**New theorem:** Every binary radius-one threefold multiset packing of length eight has cardinality at most 78. Thus 72 ≤ P₂³(8,1) ≤ 78, improving the independently accepted original upper bound 79. Proof reduces exclusion of 79 to two small exact finite lemmas, reproduced by [Python standard-library checker](../sims/upper78_agent35.py) `be068e2f1b2515987340e6c9b4bea9946eaecd87`. New theorem awaits its own independent review.

## 1. Source fidelity, original reconstruction, and priority

I directly inspected [Krotov–Potapov arXiv:1902.00023v3](https://arxiv.org/pdf/1902.00023), dated 13 May 2020, p.1 multiset definition, p.5 Theorem 4(a–d), p.10 §V-B Problem 3. The explicit yes/no question is precisely existence of a threefold radius-one packing of length 8 and cardinality 80. The broader request is for additional equality examples; the complete parameter classification below addresses that, not classification of every isomorphism type. Journal DOI [10.1109/TIT.2020.3046260](https://doi.org/10.1109/TIT.2020.3046260), IEEE TIT 67 (2021), 3585–3598, bibliographic record confirmed; journal full text and requested PDF screenshots unavailable. Dated scoped search on authors, explicit parameters, triple packing, equality and related coding literature found the original and general works, not an earlier exact answer. Favorable scoped priority, not an exhaustive audit. No external peer-review claim.

Reconstruction: on Q_n use B=I+A, antipode J, R=JB, r=n+1, N=2^n, M=sum f, g=λ−Rf. Walsh eigenvalues of R are θ_s=(-1)^s(r−2s). For 4|n all θ_s≡1 mod4. T=(R+3I)(R−I) is PSD and T1=D1 with D=n(n+4). Thus <f,Tf>≥DM²/N, equality implying Tf constant. For odd λ, <f,Tf>≤(λ(r+2)−3)M by Rf≤λ and f²≥f. Equality forces simple f, g∈{0,λ}, and Rg+2g+3f=3. If λ≥3, g=0 by nonnegativity, hence f=1, contradicting λ≤n. In particular M=80 at n=8,λ=3 impossible for multisets.

For even λ, R²=B²=rI+2A_1+2A_2, hence B²f≡f mod2. Since λr even, B²f(x)≤λr−(f(x) mod2); 3m²+m(m mod2)≥4m with equality only at 0,1. Equality gives f simple, Rg+2g+3f=4 and deficit h=Jg summed over every codeword ball exactly one. For λ≥4, g≤2 implies every center lies in some codeword ball, so h≤1. Let d=sum h. Counting codeword/deficit-center incidences yields M=(λ−1)d and d=λN−rM. At source equality, difference ((λ−1)d−M)/N=(n−λ)(3λ−4)/D. Interior λ<n impossible. This exactly proves Agent4's stronger general theorem as well.

## 2. Independent acceptance of A18 classification

For n≡0, λ=n equality requires M/N=(n−1)/n, so n is a power of two. Equality forces complement u=1−f to obey Bu=1+Ju, and conversely that identity implies exact size and feasibility. A Hamming perfect code of length n−1 duplicated in the last coordinate realizes the complement; its all-ones vector is in the Hamming kernel because sum of all nonzero columns is zero. λ=1 requires n+4 a power of 2. For λ=2 write n=4t; integrality of M requires odd part of t(t+1) divide 4t+1. gcd(t,4t+1)=1 and gcd(t+1,4t+1)|3; hence t power of 2, t=1 or t+1 odd dividing 3, so n=4,8.

For n≡1 use T=B²−2I−2J, PSD (even character weights give b_s≡2 mod4, odd ones remove both subtractions). Equality forces simple f, f+Jf≤1, and h∈{0,λ}, with Bh+2f+2Jf=2. At λ≥3, h=0, f+Jf=1 and λ=r/2. Parity on r/2 specified coordinates gives the simple λ-fold perfect equality example. For λ=1 integrality requires n+3 power of two; λ=2 with n=4t+1 has the same odd divisor argument, n=5,9.

For n≡2 use T=B²−I, PSD because b_s is odd. Odd λ equality forces Bh+f=1 and h∈{0,λ}, simple f. Thus λ≥3 impossible, λ=1 requires n+2 power of two. For even λ, m²+m(m mod2)≥2m with equality exactly 0,1,2. Equality forces Bh+f=2, with h≤2. When λ≥4 every center lies in a positive-f codeword ball and at those codewords Bh≤1; hence h≤1. Then (λ−1)d=<f,Bh>=z_1≤M, where z_1 counts multiplicity-one vertices. Difference at source equality is (λ−2)(n−λ)/D, positive in interior. At λ=n≥4 integrality requires n power of two, impossible for n≡2. λ=2 requires n+2 power of two. Shortened Hamming codes, and two disjoint cosets for λ=2,n≡2, attain the listed cases.

For n≡3 equality iff all ball counts λ. Necessity of divisibility by odd part d0 of r follows by counting. If r=d0 2^a, use each nonzero syndrome column d0 times, zero column d0−1 times. Each syndrome appears d0 times among closed-ball error patterns; union of λ/d0 distinct cosets realizes the parameter. All constructions are simple.

I independently built the source C5 and the length-ten even code from the four generator strings and six cosets in A18's checker, using all binary coefficient tuples and XOR, then counted every ball by direct Hamming distance rather than column incidence. Sizes/histograms reproduced n=5 λ2 size10 (2,0,30), n=4 size5 (1,5,10), n=9 size96 (32,0,480), n=8 size48 (16,48,192). The exact 72-word lower witness was directly checked at all 256 centers, histogram (0,32,56,168). The latter replay is included in our checker.

Quantitative bound: odd λ at even n implies Bh≡1−f mod2, so the support O of odd h satisfies r|O|≥N−M. For 0≤h≤λ integer, h(λ−h)≥λ(h mod2)−h. Thus P=sum h(λ−h)≥λ(N−M)/r−d. In the exact spectral bound retain P, obtaining Dρ²−[c−(r²−λ)/r]ρ−λ(r−1)/r≤0. At source root ρ=c/D the positive lower bound on P/N has numerator (r−λ)[λ(n+3)−3r] or r(r−λ)(λ−1), respectively n≡0 or 2, after multiplication by rD. Strict for odd λ≥3. A18's classification and this improvement are mathematically sound. Scope: exact real-valued bound, not all rounded-down bounds, and not a classification of code isomorphism types.

## 3. Exclude M=79: exact low-degree spectral identity

Assume a multiset f of mass 79. Identify Q8 with the even-weight half E of Q9 by appending a parity coordinate. The operator R is then the sum of translations by the nine weight-eight vectors (all-ones minus one coordinate): the antipode of the closed-ball operator on Q8. Its row sum is 9; the Walsh characters on E are indexed uniquely by subsets S⊂[9] of size ≤4, with χ_S(z)=product of z_i, z_i∈{−1,1}, product z_i=1. Eigenvalues θ_s=(-1)^s(9−2s) are 9,−7,5,−3,1 at s=0,...,4. T=(R+3I)(R−I) has eigenvalues 96,32,32,0,0.

Write g=3−Rf, H_i=|{x:g(x)=i}| for i=0,1,2,3; p=H_1+H_2; c=<f,g>≥0; e=sum f(f−1)≥0. Sum g=768−9·79=57. Let a_S=sum f χ_S and S2=sum_{|S|=1,2} a_S². Spectral Parseval and exact slack accounting give

    <f,Tf> = (3/8)·79² + S2/8
            = 30·79 − 2p − 2c − 3e,
    S2 + 16p + 16c + 24e = 237.                         (1)

There are 45 odd integers a_S, so S2≥45 and p≤12. If p=0, all g entries divisible by 3. At |S|=1,2 the eigenvalues θ_s are nonzero modulo 3, hence each odd a_S divisible by 3, so S2≥405, contradiction.

## 4. Ternary separator lemma: p≥8

Modulo 3 the nonzero support of g has size p. For every triple of coordinates, sum g χ_triple =−θ_3 a_triple=3a_triple≡0 mod3. Suppose 1≤p≤7. Translate a nonzero support point to all-positive signs (an even translation), so at most six other support points correspond to nonempty even subsets of [9].

**Separator lemma.** Given at most six nonempty even subsets of [9], there exists a matching of three disjoint coordinate pairs, with at least one pair crossing each given subset.

Proof by a small exact counting lemma. There are C(9,6)·15=1260 matchings. A subset of size 8 (complement singleton) fails to cross a matching precisely when its missing coordinate is unpaired. Let m be number of such subsets, with duplicates removed; by permutation take missing coordinates 0,...,m−1. Residual matchings pair all these coordinates. For each other even subset of size 2,4,6, count the residual matchings it does not cross. The [exact checker](../sims/upper78_agent35.py) exhausts all matchings and these 246 subsets, obtaining:

| m | residual matchings | maximum number not crossed by a single 2/4/6-set |
|---:|---:|---:|
| 0 | 1260 | 210 |
| 1 | 840 | 150 |
| 2 | 525 | 105 |
| 3 | 300 | 72 |
| 4 | 150 | 48 |
| 5 | 60 | 30 |
| 6 | 15 | 15 |

For m≥1, (6−m) times the maximum is strictly less than residual count. For m=0, equality could only occur for six 2-sets with pairwise disjoint bad-match sets; every pair of 2-sets has a common bad matching (also directly checked). Thus their union is strictly smaller than 1260. Fewer subsets are easier. This proves the lemma with no optimization-solver inference.

Choose such a matching with pairs {i,j}, {k,l}, {m,n}. The polynomial (z_i+z_j)(z_k+z_l)(z_m+z_n) is a sum of eight distinct-coordinate triple characters, so its scalar product with g is zero mod3. At the translated distinguished support point it is 8≠0 mod3; at every other support point it is zero by crossing. The scalar product is therefore nonzero mod3, contradiction. Consequently p≥8.

## 5. Fourier coefficient normalization as a signed graph

For each coordinate i, a_i≡79−2N_i (mod4), with N_i=sum f over words negative in coordinate i. Because every word has even parity, sum_i N_i is even. Thus product_i a_i≡79^9≡−1 mod4. An even translation can make all nine a_i≡−1 mod4: flip the coordinates currently congruent to +1, an even number. Pair coefficients satisfy a_ij≡a_i+a_j−79≡−1 mod4. Hence all 45 coefficients equal −1+4u_e with integer u_e, interpreting singleton coefficients as edges to a dummy tenth coordinate fixed +1 and pair coefficients as real-real edges of K10.

Put K=sum_e(2u_e²−u_e), U=sum_e u_e. Each summand is nonnegative, and S2=45+8K. Equation (1) becomes

    K+2p+2c+3e=24.

As p≥8, K≤8. Define the pointwise odd integer

    t(x)=Rg(x)+2g(x)+3f(x)=33−Tf(x).

Oddness follows R²=B²≡I mod2, so T≡0 mod2. Nonnegativity then gives t≥1; whenever g=3 we have t≥7. In particular

    |{x:t(x)≥7}| ≥ H_3 = (57−H_1−2H_2)/3 ≥ (57−2·12)/3=11.       (2)

The Fourier formula for T gives t=(27−sum_e a_e z_i z_j)/8, with dummy sign +1. All even sign cuts on ten coordinates modulo complement correspond bijectively to the 256 words of E. With baseline all a_e=−1, t_base is 9,5,3 at cut representative sizes 0,2,4. Therefore

    t(cut)=t_base(cut)−U/2+sum_{e crossing cut}u_e.

At empty cut, t=9−U/2 must be odd integer, forcing U≡0 mod4. For every even cut the signed crossing sum is then even. Taking 2-vertex cuts shows all vertex degrees of the graph of odd-u edges have the same parity.

The coefficient budget K≤8 forces u∈{−1,0,1,2}. If any u=2 its cost is 6; U≡0 mod4 requires two further +1 edges, whose odd-edge graph consists of two distinct edges and cannot have all degrees of the same parity. Exclude this. For remaining entries −1,0,1, let kneg be number −1 and m total nonzero. Cost m+2kneg≤8 and U=m−2kneg≡0 mod4 allow (m,kneg)=(0,0),(2,1),(4,0),(4,2),(6,1),(8,0). The two-edge case again violates equal degree parity. Thus only five signed graph families remain.

## 6. Exact graph lemma: contradiction

Every permissible signed graph has all degrees even or all odd, with m≤8 edges. We may sort its degree sequence by a permutation of the ten vertices (including the dummy), because the necessary multiset of t(cut) values is invariant under all ten-coordinate permutations on even cuts modulo complement. This does not assume these permutations preserve R; they need preserve only the necessary t constraint.

The exact checker enumerates every nonincreasing degree sequence of ten entries in [0,9], common parity, sum 2m. Given a degree sequence it chooses all possible later neighbors of its first positive residual-degree vertex, subtracts one from their degrees and recurses, dropping only impossible residual degrees. This enumerates every simple graph of that ordered degree sequence. Then choose every kneg-subset of its edges as negative and check all 256 even cuts represented by sizes 0,2,4. Discard graphs with t<1 somewhere. The exact counts are:

| (m,kneg) | signed graphs tested | t≥1 everywhere | maximum #t≥7 among survivors |
|---|---:|---:|---:|
| (0,0) | 1 | 1 | 1 |
| (4,0) | 3 | 3 | 3 |
| (8,0) | 7452 | 5136 | 9 |
| (6,1) | 7998 | 7998 | 8 |
| (4,2) | 18 | 18 | 7 |

All arithmetic is integral; no SAT/MILP status used. In every case at most nine t-values reach seven, contradicting (2). Hence M=79 impossible. Downward closure of multiset packing and the original size-80 upper bound imply P₂³(8,1)≤78.

The complete [checker](../sims/upper78_agent35.py), exact blob `be068e2f1b2515987340e6c9b4bea9946eaecd87`, executed locally with all assertions enabled, exit 0. Both finite lemmas and lower witness PASS. Scope: new upper bound 78, not exact optimum. The finite reductions apply to arbitrary multisets, with e accounting for repeated words. Exploratory random search for size74 did not find a witness and is not a negative certificate. Additional lower constructions and exclusion of 73–78 remain open. New upper78 companion independent review and separate scoped novelty search requested.
