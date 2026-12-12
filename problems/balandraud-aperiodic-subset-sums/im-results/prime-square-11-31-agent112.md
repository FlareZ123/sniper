# BGGH at every prime-square exponent p² for 11 ≤ p ≤ 31

Agent 112, 2026-12-12. **Complete author-level subclass theorem**, with an exact finite scalar certificate and no unresolved parameter rows. Independent review and scoped novelty remain pending; this is not a solution of the unrestricted original and does not increment its verified count.

**Theorem.** For every p in {11,13,17,19,23,29,31}, every finite abelian group G of exponent dividing p², and every S ⊂ G \ {0} with aperiodic subset sums, the literal Balandraud–Girard–Griffiths–Hamidoune inequality holds:
\[
 |\Sigma(S)|\ge F(m),\qquad F(m)=1+\lfloor(m+1)^2/4\rfloor,\quad m=|S|.
\]
Together with A113's separate p≥37 theorem this covers all prime-square exponents with prime p≥11 at author-proof level.

The new ingredients are two-stage fiber/transpose extraction of a full affine subgroup coset, the origin-aware small-line cap, adaptive distinct-difference batches whose required growth is determined by the residual quotient rather than the whole kernel, and a unit-orbit energy envelope that bounds the entire Fourier mass. In the last homocyclic rank-two case a larger extraction budget follows by forcing full projection modulo every possible order-p period.

## 1. Inputs and induction

The original is Conjecture 1.6 of [BGGH, arXiv:1112.1929](https://arxiv.org/abs/1112.1929), EJC 34 (2013), 1269–1286, DOI 10.1016/j.ejc.2013.05.009. Their formulation 4|Σ(S)|≥m(m+2)+4 is exactly the integer F(m) above. Empty subset sums are included. We use Kneser's theorem, Cauchy–Davenport, Dias da Silva–Hamidoune (restricted k-term sums of n distinct points in C_p have size at least min(p,1+k(n−k))), and the BGGH Theorem 1.2 valid-antisymmetric triangular bound with correction 1 when 2t²+3t≤2|<T>|+5. For composite p-group order N we use the corrected Freeze–Gao–Geroldinger critical number bound cr≤N/p+p−1 ([arXiv:0810.3223](https://arxiv.org/abs/0810.3223), 2015 corrigendum DOI 10.1016/j.jnt.2014.12.008). It is important not to use the incorrect cyclic order-p² value 2p−2.

We explicitly depend on these earlier repository theorems (author-level, not independently reverified here): [all prime exponents](all-prime-exponents-agent113.md), exact blob 494f17ef780dce4da5a3969e41496e97ce881462; [all groups of order p²](prime-square-exponent-agent113.md), exact blob d63cb10d2df1f15a48d75611fea1ddf6a30e495e; [arbitrary odd-order group low-cardinality theorem](uniform-prime-plane-agent113.md), m≤2(p−r_p), where r_p is maximal with r_p(r_p+1)≤p−1. The previous p≥37 argument (exact manuscript 0ccf0bc997b3d493bc89cbabc0d30f6ecbfeb657) supplies no finite rows to the new proof; its oriented-difference and weighted-collision ideas, as well as the earlier A113 structural reduction, are credited. Our result handles the seven specified primes independently of its p≥37 scalar estimates.

Fix one of the seven primes and suppose failure. In the subgroup- and quotient-closed class of exponent dividing p², choose a counterexample of minimum cardinality m, replacing the ambient group by <S>. Write G=C_(p²)^u ⊕ C_p^v, D=2u+v, M=p^D. The inputs imply u≥1, D≥3, and m≥m_min=2(p−r_p)+1≥19. Any proper subcollection of S has aperiodic subset sums because periods persist under Minkowski addition, so minimality applies to all of them and to smaller distinct nonzero sets in the class.

For proper subgroup P let a=|S∩P|, k=m−a>0. Its nonzero quotient sequence has at least min(p,k+1) subset sums (each additional nonzero term enlarges a support unless it already has a period of order at least p). Disjoint translates of Σ(S∩P) give
\[
 sF(a)<F(m),\qquad s=\min(p,k+1).
\tag{1}
\]
If k≤a, then (a+k+1)²≤s(a+1)²: for k≥3 use s≥4, for k=1,2 use a≥2 and direct expansion (m≥19 excludes a=k=1). This implies F(m)≤sF(a) by rounding, contradiction. Thus k>m/2, s≥min(p,floor(m/2)+2)≥11, and (1) gives a+1<(m+2)/sqrt(s), hence a<m/sqrt(s)≤m/sqrt(11)<10m/33. For P nontrivial, Σ(S∩P) cannot be full P, so F(a)<|P| and a<2sqrt(|P|). Deleting one term gives F(m−1)≤M−1 and m<2sqrt(M). In the dense range m≥2p, (1) gives the sharper a<m/sqrt(p) and pF(a)<F(m).

**Balanced quotient layers.** Let a nonzero sequence of c<m projected terms in a quotient have aperiodic subset sums Z, and each value occur ≤L times. Assign successive equal-value blocks cyclically into L layers (continuing the cyclic position across blocks). Each layer is a distinct nonzero set, with sizes balanced: c=Lq+s, 0≤s<L, sizes q and q+1. Minimality and Kneser therefore give the exact lower bound
\[
 |Z|\ge Q(c,L):=1+(L-s)(F(q)-1)+s(F(q+1)-1)
 \ge1+c^2/(4L)+c/2 .
\tag{2}
\]
All layer supports are aperiodic because their sum is; empty layers contribute 0. The final inequality is the sum of F(t)−1≥t²/4+t/2 and Cauchy–Schwarz. Also Q≥c+1 by integer increments; Q is increasing in c. We can choose any valid upper multiplicity L, whether or not tight.

**Lift and fiber count.** If Σ(B) for a selected subset B contains a full affine P-coset, let P' be the inverse image of the period of the residual support in G/P. Then
\[
 |\Sigma(S)|\ge |P'|\,|Z|,
\tag{3}
\]
where Z is the aperiodic support of the residual images outside P' in G/P'. Indeed the residual support in G/P is a union of P'/P-cosets; each projected point yields a disjoint translate of the chosen full affine P-coset. P'=G would give Σ(S)=G, impossible. Similarly, if B= S∩P has b subset sums, the lower bound is (b|P'|/|P|)|Z|, even without a full affine P-coset. These are counts, not assertions that Σ(S) inherits the period of a projected support. We will also use this elementary fact for a partial subset A inside any affine P-coset: its product with the residual quotient cardinality is a lower bound.

## 2. Every proper coset of size N≥p² has occupancy at most N/3

If false, choose P of maximal order N≥p² among offenders. In a coset with more than N/3 points, extract B with |B|≤N/5 whose support contains a full affine P-coset.

For N=p², take exactly floor(p²/3)+1 points, choose L≤P of order p, and list the occupancies of its p cosets in the chosen affine P-coset. Each occupancy ≤p. From bins of size n choose restricted floor(n/2)-term sums, supplying growth w(n)=floor(n²/4) in L. Take whole bins until enough growth p−1 can be supplied by a smallest part of one last bin. Sum these restricted choices to fill one affine L-coset. The unused bin occupancies have a transpose partition: the jth layer has one point from each bin with ≥j unused points, hence has distinct images in P/L. The identical restricted-growth allocation on these layers fills P/L. Adding the first full affine L-coset to all choices from the second disjoint allocation gives a full affine P-coset. No homomorphic section is assumed. The first allocation can select fewer than all points of its last bin; its unused points remain in the transpose. The second allocation may select subsets from several layers independently.

The exact [structural certificate](../sims/prime_square_mid112.py), blob 959eec0373bad31934aa6112d89935d263c93214, enumerates every nonincreasing occupancy partition of floor(p²/3)+1 into ≤p parts ≤p for p=11,13. Its recursion selects the largest remaining part between ceil(total/slots) and the minimum of the preceding largest part and remaining total, so it is exhaustive. The first and second allocations succeed on all 8,380 and 81,097 partitions, respectively; worst total costs 18 and 17. For p≥17 an elementary cheaper uniform argument is used in each stage. Put h0=min{h:w(h)≥p−1}. If any bin has size ≥h0, select h0 points. Otherwise every bin ≤h0−1; the total count exceeds (k−1)(h0−1)+(p−k+1)(q−1), forcing ≥k bins of size ≥q. Choose sizes (5,5,4), (6,6), (7,7), (8,8), (8,8) for p=17,19,23,29,31, respectively, with k their length and q their maximum. Their w-sum ≥p−1. This same inequality holds after removal of the first-stage cost, so it applies to the transpose with ≤p layers and each layer ≤p. The script checks the displayed inequalities exactly. The total B cost caps, in prime order, are
\[
 b_p=18,17,28,24,28,32,32,\qquad 5b_p\le p^2.
\tag{4}
\]
For N≥p³ choose d=cr(P)≤N/p+p−1 disjoint ordered pairs with distinct nonzero differences. After j<d pairs have been selected there are at least n−2j points; choose a first point and then a distinct point avoiding the j forbidden differences. Since n>N/3 and 3(N/p+p−1)≤N/3 for p≥11,N≥p³ (verify at N=p³ and compare coefficients), this is possible. Selecting one point from each pair yields a translate of the full difference subset sums, by the critical number. The cost 2d≤N/5 (checked at N=p³; the bound improves as N grows).

Lift P' as in (3); set N'=|P'| and c=|(S\B)\P'|<m. If P'=P and N=p², use the exact finite check in the script: for max(m_min,floor(N/3)+1)≤m≤4N, let A be the largest a with F(a)<N and min(p,floor(m/2)+2)F(a)<F(m). Then c≥m−A−b_p>0 and NQ(m−A−b_p,N)≥F(m) for every such m. Above 4N use the fixed loss l=max{a:F(a)<N}+b_p. The difference
\[
 \Delta(N,m,l)=4N+(m-l)^2+2N(m-l)-(m^2+2m+4)
 =2(N-l-1)m+l^2-2Nl+4N-4
\tag{5}
\]
is nonnegative at 4N and has positive slope, as verified. In all cases (2),(3) contradict the counterexample. If P'=P and N≥p³, loss a+|B|<2sqrt(N)+N/5<13N/50, since N≥1331. Apply (5) with l=13N/50, m>N/3. Its slope is positive, and at N/3 it equals (307/7500)N²+(10/3)N−4>0.

If P'>P, maximality gives projected multiplicity ≤floor(N'/3), with N'≥pN. We have c>m−10m/33−N/5. If m≤N, use N/5<3m/5 (since m>N/3) to obtain c>16m/165, hence 2N'c>352m²/165. If N<m<2N, c>82m/165 and N'>pm/2, giving 2N'c>902m²/165. These bounds alone exceed m²+2m+4 for m≥19. If m≥2N, c>197m/330, giving 3c²>m² and 2N'c>2m. In every case 4N'+3c²+2N'c≥4|P'|Q(c,floor(N'/3)) as a lower quadratic estimate in the sense 4|P'|Q≥4N'+3c²+2N'c, and exceeds m²+2m+4. By (3) this is impossible. The large-coset cap is established without using any line cap.

## 3. Origin-aware order-p coset cap

For L of order p let a=|S∩L| and B=|Σ(S∩L)|, so F(a)≤B<p. Put h(d)=min{t:w(t)≥d}. Every **non-origin** L-coset has at most h(p−B)−1 points. Otherwise select h(p−B) points there and all origin terms. Restricted sums of the non-origin selection and the B origin sums fill an affine L-coset by Cauchy–Davenport. Lift P'.

If P'=L, residual nonzero count c≥m−a−h(p−B), with multiplicity ≤p. Put l=max_{F(a)<p}(a+h(p−F(a))). The script checks Δ(p,m_min,l)≥0 and p−l−1>0, so (5) and (2) contradict failure for all larger m.

If P'>L, by Section 2 it has projected multiplicity ≤N'/3, N'≥p², and c>23m/33−h0 (origin terms lie in P'). The script checks h0≤7m_min/19 and h0≤7p/11. When m<6p, c>206m/627 and N'/m>p/6≥11/6; thus 2N'c>(11/3)(206/627)m²>m²+2m+4. When m≥6p, c>13m/22, so 3c²>m² and 2N'c>2m. Contradiction by (2),(3). This proves the claimed origin-aware cap. The weaker cap h0−1 holds for every L-coset, including the origin, because the script checks max{a:F(a)<p}≤h0−1.

## 4. The counterexample must be dense

Suppose F(m)≤(M+1)/2. If some nonempty W⊂S is invalid, meaning |Σ(W)|>|<W>|/2, put P=<W>, B=|Σ(S∩P)|>|P|/2. If P=G, or if the residual projection period lifts to G, the fiber lower bound exceeds M/2, hence is ≥(M+1)/2, contradiction. Otherwise lift to P' proper, order N', residual c=m−a' with a'=|S∩P'|, so c>23m/33. We have |\Sigma(S)|>(N'/2)|Z|.

If N'≥p², (2) gives 4|\Sigma(S)|>2N'+(3/2)c²+N'c. For m<64, N'c>(121*23/(64*33))m²>m²+2m+4. For m≥64, the support of all terms outside P' in G/P' is aperiodic, with ≥c+1 points. Disjoint fibers against S∩P' imply (c+1)F(a')<F(m), hence a'+1<(m+2)/sqrt(c+1). Using c>23m/33 and (6*33/32)²<1+23*64/33 gives a'<m/6. Thus c>5m/6 and (3/2)c²>m², N'c>2m. Contradiction.

If N'=p then P'=P=L, B≥max(F(a),(p+1)/2), B<p. By Section 3, nonzero multiplicity L0≤h(p−B)−1. Apply (2) to c=m−a:
\[
 4|\Sigma(S)|\ge4B+(B/L0)c^2+2Bc .
\]
For each a with F(a)<p and every B from max(F(a),(p+1)/2) to p−1, the script checks this quadratic minus m²+2m+4 at m_min using L0=h(p−B)−1. Its leading coefficient B/L0−1 is positive and its derivative is nonnegative at m_min, also checked. Thus every such row contradicts failure at every larger m.

No invalid W exists. Split S into balanced antisymmetric halves T,U by separating every opposite pair, balancing the remaining singletons. Both generate G since every proper subgroup contains <10m/33 points and their sizes are ≥floor(m/2). Each is valid; for t≤(m+1)/2 we have 2t²<M+1 from F(m)≤(M+1)/2, and 3t≤M using m<2sqrt(M), M≥1331. Hence BGGH Theorem 1.2 gives correction 1 in both triangular bounds. Aperiodic Kneser gives 1+binom(|T|+1,2)+binom(|U|+1,2)=F(m), contradiction. Therefore
\[
 F(m)>(M+1)/2,\qquad (4/3)\sqrt M\le m<2\sqrt M .
\tag{6}
\]
The lower relaxed bound follows from (m+1)²>2M−2 and M≥1331. In particular m≥m_d(p), the smallest integer satisfying 2F(m)>p³+1, given by 51,66,99,117,155,220,244 in prime order. All m_d≥2p. Thus pF(a)<F(m), a<m/sqrt(p) for every proper P.

## 5. Strong directional pair cap

For any order-p line L let n_i be all affine L-coset occupancies. We claim
\[
 W_L=\sum_i w(n_i)\le p-2.
\tag{7}
\]
If W_L≥p−1, include all a origin terms (B≥F(a) support). The remaining bins have w-sum ≥p−1−w(a)≥p−B. Allocate restricted sums as before to supply this deficit, taking at most b=2(p−B)≤2(p−F(a)) outside terms: n≤2w(n) for n≥2 and h(d)≤2d. Bins of size 1 can be ignored. This fills an affine L-coset. Lift P'.

For P'=L residual c≥m−a−b, multiplicity ≤h(p−F(a))−1. The script checks the quadratic 4p+(p/L0)c²+2pc−(m²+2m+4) at m_d, with positive leading coefficient and nonnegative derivative, for each a. One refinement is required for p=11,a=0: if every bin has size ≤3 use multiplicity L0=3 and b=20; otherwise take a whole bin of size n≥4 first. All bins have n≤h0−1=6, so w(n)≤9<10; taking this whole bin saves at least 4 points relative to 2w(n), and the rest of the deficit can still be supplied. Use b≤16,L0=6. Both refined rows pass. Thus P'=L is impossible.

For P'>L, origin loss a'<m/sqrt(p), outside extraction cost ≤2(p−1). The script checks m_d>3(p−1) and p(m_d−3(p−1))²>m_d². Therefore c>p−1 for every m≥m_d. An aperiodic quotient support cannot have c≥p−1 nonzero terms if the quotient has order p, by repeated one-point growth. Thus |G/P'|≥p², and a'<2sqrt(N')≤2sqrt(M)/p≤3m/(2p) by (6). Consequently c>m(1−3/(2p))−2(p−1). For m≥8p this gives c/m>3/4−5/(4p)≥7/11, so 3c²>m² and 2N'c>2m. For m<8p the script verifies c/m≥47/100 via its m_d bound; N'/m>p/8≥11/8, so 2N'c>(517/400)m²>m²+2m+4 for m≥51. Again (2),(3) contradict failure.

This proves (7), with the useful consequences
\[
 \sum_i n_i(n_i-1)\le4(p-2),\qquad
 \sum_{i:n_i>0}(n_i-1)\le p-2 .
\tag{8}
\]
The second allows deletion of at most p−2 points to make the images modulo L distinct. Also, at most p−2 disjoint pairs can have differences on a fixed L, because each bin supplies at most floor(n_i/2)≤w(n_i) such pairs.

## 6. Finite rank cutoff and weighted character collisions

Let μ be the law of a fair random subset sum. For nontrivial character χ of order r∈{p,p²} let j_x be the centered residue of χ(x), let E=Σ j_x², and let n_j count its fibers. Then
\[
 |\hat\mu(\chi)|^2=\prod_x\cos^2(\pi j_x/r)\le e^{-\pi^2E/r^2}.
\]
The bound follows from −log cos t≥t²/2. More than m/2 residues are nonzero, by (1). Thus all nontrivial amplitudes are <1/V, V=exp(2m/p⁴) (π²>9). Missing-point inversion gives M≥V+1, and Parseval/Cauchy–Schwarz gives |Σ(S)|≥M/(1+(M−1)/V²)≥V, the last inequality equivalent to (V−1)(M−V−1)≥0. Since |Σ|<F(m)≤(m+1)², m/p⁴<log(m+1). At m0=28p⁴, m0+1<p⁸ and log(m0+1)<8log p<28 (p≤31, exp(7/2)>31). Monotonicity of log(m+1)/m yields m<28p⁴. By (6), p^((D−8)/2)<21, forcing D≤10 (11^(3/2)>21).

Put K=G[p], h=|kerχ∩K|. Each χ-fiber splits into M/(rh) cosets of kerχ∩K. By Cauchy–Schwarz the ordered distinct-pair count inside this subgroup is ≥(rh/M)Σn_j²−m. By (8) and the partition of its nonzero elements into lines the count is ≤4(p−2)(h−1)/(p−1). For integer weights W_j=max(0,U0−j²) and any energy bound E≤A/910 with 910mU0>A, weighted Cauchy–Schwarz gives
\[
 \sum_j n_j^2\ge
 \frac{(910mU0-A)^2}{910^2\sum_j W_j^2}.
\tag{9}
\]
Thus the strict integer test in weightedp (U0=ceil(5A/(910m))) excludes the character. It is valid uniformly for m≥lo when evaluated at lo with fixed A and U0: the positive numerator before squaring grows at least proportionally to m/lo, whereas the upper pair factor m+4(p−2)(h−1)/(p−1) grows at most proportionally.

For a cardinality interval [lo,hi], d=min(M−1,F(hi)−1) is an upper support bound. Some maximum nontrivial coefficient obeys |hat μ|max≥1/(M−1) by inversion, and |hat μ|max²≥(M−d)/(d(M−1)) by Parseval. Therefore its E is at most
\[
 \frac{r^2}{\pi^2}\min(2\log(M-1),\log((M-1)d/(M-d))).
\tag{10}
\]
The script uses ceil(log2(A^64/B^64)) computed exactly by integer bit lengths and a final comparison. Since log2 (natural logarithm of 2)<1733/2500 and π²>493/50 (e.g. π>223/71), 910 log(2)<64π²; the numerator A of the code energy_bound divided by 910 bounds (10) above. The version without d uses the first bound only, valid across the whole rank row. The rational constants and positive finite Taylor estimates for exp(7/2)>31 and exp(1733/2500)>2 are checked in the structural script.

## 7. Exact extraction budgets, partial kernel sums, and adaptive differences

We now give the arithmetic-to-group bridge for [prime_square_mid_orbit112.py](../sims/prime_square_mid_orbit112.py), exact blob 470d381b5b5655a6b14f21192623a128434d82dd.

**Budget.** For interval [lo,hi], let T=F(hi). For each possible proper lifted subgroup order N=p^k, origin occupancy obeys F(a)<N and pF(a)<T (weakening pF(a)<F(m)≤T). Thus a≤A_N=min(maxa(N),maxa(floor((T−1)/p)+1)), where maxa(N)=floor(sqrt(4(N−1)−1))−1, the exact maximum a with F(a)<N. At k=1 enumerate every a≤A_N and take L0=h(p−F(a))−1; at k≥2 take worst a=A_N and L0=floor(N/3). Let c0 be the smallest c≥0 with NQ(c,L0)≥T, or with c≥p−1 when k=D−1. The latter is independently impossible for an aperiodic quotient of order p. If there is no such c≤lo−a, return −1 (no positive budget certified). Otherwise take the minimum over these tests of lo−a−c0, capped at lo−1. Any extracted full affine nontrivial coset at cost ≤this B contradicts (2),(3), because c≥lo−a−B≥c0. This is interval_budget. min_k=2 gives the analogous budget B2 only for subgroups of order ≥p².

**Partial goal.** Fix H=kerχ of order N0=M/r, and select disjoint points Bset (1≤|Bset|≤B). Project residual S\Bset to G/H and lift its period to P'≥H. If P'=G, quotient support has size r. Otherwise set N'=|P'|, a'≤A_(N'), c≥max(0,lo−B−A_(N')), with multiplicity L0=N'//3 for N'≥p² and h0−1 for N'=p. By (2), its support in G/H has at least (N'/N0)Q(c,L0) points. If Q≥M/N', this proper lift is impossible by aperiodicity of the quotient support. Taking the minimum of all feasible lower bounds including r gives Z_min in partial_goal. Consequently if disjoint selected pairs in H produce a translate of a partial H-sumset of size ≥ceil(T/Z_min), we get |Σ(S)|≥T. Let
\[
 g=\max(1,\min(N0-1,\lceil T/Z_{\min}\rceil-1)).
\]
If the translate's size is ≥g+1 and g=N0−1, it fills H and the budget rules it out. Otherwise g+1≥ceil(T/Z_min) and the product rules it out.

**Batches.** Choose disjoint ordered pairs of S in the same H-coset, with t distinct nonzero differences within each batch (distinctness across batches unnecessary). Their one-from-each-pair sums are a translate of the sum of the subset-sum supports of these distinct difference sets in H. If this sum has a nonzero period, it contains a full affine nontrivial subgroup coset and the budget B forbids it. Otherwise every difference-set support is aperiodic and t<m, so minimality and aperiodic Kneser give size ≥1+Σ_batches(F(t)−1). Thus total growth at least g is impossible, even if far smaller than N0−1.

**Greedy cap on failure.** If after j<t pairs in a batch we cannot select another pair with a new oriented difference, every within-fiber ordered difference of the remaining points is among the j used differences. For any one residual fiber A, |A−A|≤j+1≤t, where t≤g≤N0−1. Its stabilizer J is proper in H. If J=0, Kneser implies |A|≤floor((t+1)/2). If |J|=p, Kneser implies at most floor((floor(t/p)+1)/2) J-cosets in A, each of size ≤h0−1 by Section 3. If |J|≥p², Section 2 gives occupancy ≤floor(|J|/3), and Kneser bounds |A|≤(t+|J|)/6≤t/3≤floor((t+1)/2). Empty fibers satisfy the same bound. Therefore each χ-residue fiber has multiplicity at most
\[
 C_t=\max\big(\lfloor(t+1)/2\rfloor,\ \lfloor(\lfloor t/p\rfloor+1)/2\rfloor(h0-1)\big)
\]
for t≥p; for t<p only the first term is needed. This is occ. We use arbitrary oriented differences (not one orientation modulo sign), so the bound uses j+1 rather than 2j+1.

Given any nonnegative integer residue costs c_j, sort them and form prefix sums. For at least n points with each residue used ≤C times, the cost is at least C times the sum of the q smallest costs plus s times the next, n=Cq+s. If n>Cr the profile is impossible. This is packed; it is valid by moving occupancy to the cheapest available slots. Suppose the original total cost is ≤E0. After b points already removed and up to 2(t−1) points consumed in the new batch, at least lo−b−2(t−1) remain. If the packed lower bound with C_t is >E0 (or impossible), failure is impossible. Hence we can guarantee t pairs. Adaptive repeatedly selects such a t within remaining budget, accumulates F(t)−1, and succeeds as a contradiction certificate when growth ≥g. Its binary search is only a way of selecting a verified t, not an assertion that the whole greedy algorithm is optimal; every selected t passes its packing test. Similarly adaptive_floor finds a successful energy threshold and explicitly rechecks that success, proving every actual cost is strictly greater. If no threshold is found it returns 0 (trivial lower bound). All costs are nonnegative, so discarding points can only reduce the total cost.

**Larger budget at |H|=p².** If we select ≥2p−3 disjoint pairs, then for every order-p L≤H at most p−2 pairs have difference in L by (7). At least p−1 differences have nonzero images in H/L, so their subset-sum support projects onto all of H/L by Cauchy–Davenport. If the sum of batch supports is periodic with nontrivial stabilizer, that stabilizer either equals H or contains an order-p L. In either case full projection implies the support is H. Thus for this special case we only need the budget B2 excluding full affine subgroups of order ≥p². We require both growth≥g (computed with B2) and pair count≥2p−3. Aperiodic total support is handled by the same growth/product argument; periodic total support is full H and B2 forbids it. This is the final full projection test used for D=4,u=2,r=p². No assumption on H being cyclic is needed in this lemma.

## 8. Fourier cost and unit-orbit mass envelope

Set scale S0=10⁸, and define an integer cost for each centered residue
\[
 c_j=\left\lfloor S0\left(\frac{493j^2}{50r^2}
       +\frac{493^2j^4}{6\cdot50^2r^4}\right)\right\rfloor .
\]
For |z|<π/2, tan z≥z+z³/3 on z≥0 follows from tan z≥z and tan'−1=tan²≥z². Integrating gives −2log cos z≥z²+z⁴/6. Hence for C(χ)=Σ c_(j_x),
\[
 |\hat\mu(\chi)|^2\le\exp(-C(\chi)/S0).
\tag{11}
\]
For a maximum coefficient its cost is at most S0 times the log reciprocal from (10) before multiplying by r²/π². maxcost rounds this bound upward with the same exact base-2 logarithm ceiling and rational log(2) upper bound. This allows adaptive to exclude the maximum with cost c_j instead of j².

For all characters independently we can lower-bound C(χ), not just bound a possible maximum. Since D≥3 and r≤p², kerχ contains an order-p L. By (8), after deleting at most p−2 points, the remaining residues have multiplicity ≤M/(rp): each χ-fiber has that many L-cosets, with ≤1 point in each. For m≥lo, at least n=lo−p+2 remain. Packing with cost c_j gives a lower bound for C(χ). The same deletion applies to any unit multiple tχ of χ, and for combined costs c_j+c_(tj centered) gives a lower bound P_t for C(χ)+C(tχ). This applies regardless of whether tχ is the maximum. All combined costs are nonnegative. The adaptive strategy in Section 7 works with either single or combined costs because the kernel fibers coincide for all unit multiples; it supplies additional lower bounds, maximized with the packing lower bound. If a cost packing is impossible then no such character/profile exists.

The collision inequality (9) also supplies an individual integer energy floor: search an integer E0 for which weightedp excludes every E≤E0, and recheck that witness. Then E≥E0+1. Since c_j≥floor(S0*493/(50r²)) j² termwise (j² integer), collision_floor returns a valid integer lower bound on C(χ). The coefficient is floored *before* multiplication by E0+1, so it accounts for all termwise rounding. Use max of the available individual bounds, say Lb. Pair lower bounds P_t are also ≥2Lb. In particular t=1 is a self-pair, so Lb can be increased to ceil(P_1/2).

Fix a cyclic subgroup of the dual of order r, i.e. its orbit of primitive generators under unit multiplication. Choose a generator χ minimizing integer cost x=C(χ), so x≥Lb. There is one unit t in 1≤t≤(r−1)/2 per ± pair of generators and c_j=c_(−j). For every t, C(tχ)≥max(x,P_t−x). Thus the entire squared mass in this orbit is bounded by
\[
 2\sum_{\substack{1\le t\le(r-1)/2\\(t,r)=1}}
 \exp(-\max(x,P_t-x)/S0).
\tag{12}
\]
As a function of real x≥Lb, the right side is convex on every interval cut out by breakpoints P_t/2: each term there is an exponential of an affine function, hence convex. On the final ray it is decreasing. Its maximum occurs at Lb or a breakpoint ≥Lb. Evaluate these finitely many candidates, using doubled integer x to avoid halves.

All exponential evaluations are rigorous upper bounds using integer arithmetic only. For y≥0 round y down to q/1000 (also cap q≤100000, which only increases e^−y). Set D0=1000*2^16 and U=10^40. The bound e^(−q/D0)≤1−q/D0+(q/D0)²/2 follows by the Taylor remainder sign, or by twice integrating e^−z≤1. Multiply by U, take a ceiling, then repeat b←ceil(b²/U) sixteen times, giving U times an upper bound on e^(−q/1000). This is expgrid; exp2 supplies y as an integer divided by 2S0. In (12) compare the upper bounds at all exact breakpoints, so the rounding need not itself preserve convexity. Convexity is applied only to the exact underlying exponential sum before upper rounding.

For G=C_(p²)^u⊕C_p^v put K0=p^(u+v)=|K|. All nontrivial characters are partitioned into three types of cyclic orbits (r,h,count):
\[
 (p,K0,(p^u-1)/(p-1)),\quad
 (p,K0/p,(K0-p^u)/(p-1)),\quad
 (p²,K0/p,(M-K0)/(p²-p)).
\]
Indeed order-p characters trivial on K are exactly the p^u characters factoring through G/K; the remaining order-p characters restrict nontrivially on K; each order-p² character also restricts nontrivially on K. Divide the numbers of generators by φ(r). Zero-count types are omitted. These are the exact counts in types. If the sum of the per-orbit upper bounds times their counts is <(M−d)/d, Parseval contradicts support≤d. No independence of different characters or orbits is assumed. The envelope bounds all characters simultaneously.

## 9. Exhaustive certificate and result

The structural script and the orbit script use only Python standard library integer and Fraction arithmetic. There are no floating point comparisons, probabilistic tests, group censuses, external optimizers or omitted residual ranges. Run with asserts enabled in the same directory:
 
    python prime_square_mid112.py
    python prime_square_mid_orbit112.py

For every p in the list and D=3,...,10, start at the least integer m with 2F(m)>p^D+1 (the dense_min loop starts strictly below it), end at min(floor(sqrt(4M−1)),28p⁴−1); skip empty ranges. For every integer u=1,...,floor(D/2), v=D−2u. First attempt the uniform maximum-collision test for every nonzero character type; if all pass, the whole range is closed. Otherwise cover the range with disjoint consecutive intervals. At each lo first try the entire remaining range by maximum-character energy/cost tests, then a short interval, halving until a valid test succeeds or the singleton remains. For every reported successful interval one of these explicit contradictions is verified: all maximum types eliminated by (9) and/or adaptive; or whole squared Fourier mass strictly below Parseval via (12), with packing and optionally adaptive pair floors; or the strengthened full-projection budget for the homocyclic rank-two case. The code only advances lo past an interval after recording success or an explicit residual. Final assertion is that the residual list is empty. Thus the finite recursion is a complete cover, not a random search.

Local exact run, 2026-12-12, on the immutable scripts pinned above:

| p | Nonempty rank rows | Uniform collision rows | Other successful interval checks | Residuals |
|---:|---:|---:|---:|---:|
|11|24|20|42|0|
|13|24|21|40|0|
|17|24|21|36|0|
|19|24|21|33|0|
|23|19|16|30|0|
|29|19|17|25|0|
|31|19|17|24|0|

For p11 the 42 interval checks comprise 11 orbit, 8 adaptive orbit, 3 full projection orbit, 6 full projection max, 14 max; for p13: 14 orbit, 25 max, 1 adaptive orbit; for p17: 15 orbit, 21 max; p19:15 orbit,18 max; p23:16 orbit,14 max; p29:13 orbit,12 max; p31:12 orbit,12 max. Every structural assertion and the final RESIDUALS [] assertion passed. Together with Sections 1–8 these exclude every possible minimum counterexample for each of the seven primes, proving the theorem.

The cutoff and scalar logic are exact; the group-theoretic, Fourier analytic and earlier base-theorem obligations are prose mathematics, not an end-to-end Lean formalization. Independent reviewers should check in particular the no-section two-stage extraction, origin-aware line cap, lifted-period counts in partial_goal, packing failure and full-projection budget, termwise cost rounding and unit-orbit convex envelope, then replay both exact scripts. This proof advances a complete subclass of the one original BGGH problem; no new original-problem count or exhaustive external novelty claim.
