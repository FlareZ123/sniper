# Exact unbounded extra exponents: every prime and every integer value at least three

Agent 111, 2026-12-11. New analytic strengthening of Agent 50's unboundedness candidate and Agent 56's modular-cover method. **Author-level complete theorem; independent review requested.** Do not count as a second original problem. Original Chung source p.11/novelty gate remains separate.

## Theorem

For every fixed prime q and every integer e >= 3, there are infinitely many non-prime-power integers n, with v_q(n)=1, nonempty strict coprime central band B_1(n), and distinguished prime p(n) != q, such that

    v_q(gcd B_1(n)) = e+1,
    delta_q(n) = v_q(gcd B_1(n)) - v_q(n p(n)) = e.

For odd q either parity of n may be prescribed; for q=2 n is even. This is unconditional (BGK exponential sum theorem and PNT are used, not Artin or GRH). The previous unboundedness result gives lower bounds; here the exact value is attained, with a specific coprime binomial index of precisely the necessary valuation. The proof uses paired/grouped high digits and a carry plateau, plus a modification of the near-constant precover.

## 1. Parameters and grouped sparse expansion

Fix B=e-1>=2 and K=q^B. Choose an integer D>=B+2, and put T=q^D, so T>qK. Let

    U = sum_(j=0)^(q-1) T^j,
    h = B+q-1,
    Q = sum_(j=0)^h T^j,
    W = UQ.

In the base-T product W, the coefficient u_i of T^i, for 0<=i<=h+q-1, counts pairs (j,l) with 0<=j<q, 0<=l<=h, j+l=i. Thus 1<=u_i<=q and u_i=q exactly for q-1<=i<=h, a plateau of B+1 positions. On converting to base q, a plateau term q*T^i is the single digit 1 at offset iD+1; a nonplateau term u_i*T^i is the digit u_i at offset iD. All gaps between these high-digit positions are at least D-1>=B+1.

Choose a number r of ordinary groups later, with exponents a_1,...,a_r and special base b. Let Y=q^F be a fixed padding factor, chosen below. Define

    n = q + U sum_j q^a_j + Y W q^b.

Each ordinary group has q high digits 1 at offsets jD, j=0,...,q-1. The special group has the W digits just described. Eventually choose all group bases large and separated, with the special group last, so every high position is >=B+1 and all consecutive high positions differ by >=B+1. Common shifts of the bases will preserve this.

For the exact witness choose t0=1 when q=2 and t0=2 when q is odd. It is in [1,q-1]. Set

    k* = t0 + sum_j q^a_j + Y Q q^b,
    V = U t0 - q > 0.

Then n+V=U k*. Since U=1 mod q, V is coprime to q; it is odd (U odd for all q, t0 even when q odd). Let Mbase=phi(V) (take 1 if V=1). Choose F a multiple of Mbase, and require every group base a_j,b to be 0 mod Mbase. Then q^a_j=q^b=Y=1 mod V. Impose

    r = 1-t0-Q mod V.

It follows that k*=1 mod V, so gcd(n,k*)=gcd(V,k*)=1. The congruence on r will be combined by CRT with all precover primes, and is compatible with either parity requirement when q is odd.

## 2. Sparse borrow classification for nonunit high digits

We need cover every k coprime to n with <=B borrows in subtracting k-1 from n-1. Since n=q+separated high digits and v_q(n)=1, coprime k has bottom digit t in [1,q-1]. The bottom digit of k-1 is t-1; no borrow at bit 0 because the bottom digit of n-1 is q-1. Kummer and k*binom(n,k)=n*binom(n-1,k-1) imply valuation 1 plus the number of outgoing borrows in that subtraction (here the displayed identity holds for any k, not just the designated k*).

For a high digit w at position a (1<=w<q), the block [a-B,a] contains B zero top digits followed by w. A maximal run of outgoing borrows ends at some high digit and cannot pass through a high digit: otherwise it would need at least B+1 outgoing borrows before the next possible absorption. It cannot run beyond the highest digit, since k-1<=n-1. Any nonzero digit of k-1 above position 0 and outside these blocks would start or sustain a run lasting >B. Thus each block contributes a coefficient c with 0<=c<=wK, in units of q^(a-B). With no borrow in the block c is a multiple of K; if c is not a multiple of K, the nonzero lower digit forces a borrow. Hence at most B coefficients are nonmultiples of K over all blocks. This necessary condition suffices; no converse is needed. It includes Agent 50's unit-high-digit classification and handles the nonunit boundary digits of W.

For an ordinary group j, let its coefficients be c_(j,l) in [0,K], l=0,...,q-1, and aggregate

    d_j = sum_l c_(j,l) T^l,  0<=d_j<=KU.

There are at most N0=(K+1)^q distinct possible d_j. A group with no nonmultiple-of-K coefficient has d_j=K A, where A is a subset sum of {1,T,...,T^(q-1)}; there are 2^q such endpoint types. At most B ordinary groups are not of endpoint type.

Let d_* be the special aggregate: for nonplateau i its contribution is c_i T^i with 0<=c_i<=u_i K; for plateau i its contribution is q c_i T^i with 0<=c_i<=K. Then 0<=d_*<=KW. For the represented index,

    K k = K t + sum_j d_j q^a_j + Y d_* q^b.

All-zero and all-max coefficient vectors give k=t and k=n-(q-t), respectively; they will be excluded from the strict band. Every other low-borrow vector will have a common prime divisor of k,n.

## 3. The plateau obstruction to proportional aggregates

For any proper nonempty endpoint subset A, if d=K A, equality d_*=dQ is impossible for a vector with <=B nonmultiples of K. Indeed both have base-T expansions with digits <T: the special aggregate digits are c_i or q c_i (all <=qK<T), and the digits of dQ are K times the convolution counts of A with the length-(h+1) run of ones (all <=qK<T). By uniqueness, at each plateau position q-1<=i<=h,

    q c_i = K |A|,

where |A| denotes the number of selected ordinary powers in the subset. As 0<|A|<q, this forces 0<c_i<K at each of the B+1 plateau positions. These are B+1 nonmultiples, a contradiction.

This is why the grouped construction can impose an exact coprime witness without leaving an unblocked low-borrow proportional pattern. The witness itself uses precisely the B+1 carried plateau positions.

## 4. Preliminary covering of nearly constant ordinary aggregates

Use the unconditional uniform coset-addition lemma of Agent 50: for some fixed L (depending only on the chosen BGK exponent gamma=1/3), all sufficiently large primes ell with H=<q^M> of size >=ell^(1/3) have the property that any L prescribed nonzero multiplicative cosets of H sum to the whole field. Such primes exist arbitrarily large for each fixed M. For completeness, Fourier orthogonality and BGK bound each nontrivial frequency by C|H|ell^(-eta), so L eta>1 suffices. The small-order exceptional primes <=X divide product_(j<=X^(1/3))(q^(Mj)-1), with log size O_(q,M)(X^(2/3)); PNT/Chebyshev therefore supplies arbitrarily large good primes. No primitive-root assumption.

Put R=(L-1)(N0-1), Smax=R KU. Choose F a sufficiently large positive multiple of Mbase that Y=q^F>Smax. This choice is independent of r. A pattern is near-constant if some endpoint type d=K A occurs at all but <=R ordinary groups. Then S=sum_j(d_j-d) is an integer with |S|<=Smax. Temporarily take all group bases congruent to a common E modulo the orders of the precover primes. For a prime ell with ell not dividing qU, choose r modulo ell so that

    q+(rU+YW)q^E=0 mod ell.

Multiplying Kk by U and subtracting d*n gives the remaining congruence

    alpha + beta q^E = 0 mod ell,
    alpha = K t U - q d,
    beta = U(S + Y d_*) - d Y W
         = U(S + Y(d_*-dQ)).

The coefficient alpha is nonzero: alpha/K = tU-qA is nonzero mod q. If beta=0, then padding Y>|S| forces S=0 and d_*=dQ. For a proper nonempty A this is ruled out by the plateau obstruction. For A empty, all d_j-d>=0 and d_*>=0, so S=0 and d_*=0 imply the entirely zero vector. For A full, all d_j-d<=0 and d_*<=KW, so equality similarly forces the entirely maximal vector. Those are the only excluded endpoints. Thus every nontrivial near-constant low-borrow pattern has alpha,beta both nonzero.

There are only finitely many possible pairs (alpha,beta) at this stage, independently of r: t in [1,q-1], the 2^q endpoint types, S in [-Smax,Smax], and finitely many special coefficient vectors. Include all with beta !=0, even those not realizable. Reduce their signed ratios alpha/beta to distinct coprime integer pairs (u,v) with v>0 and u!=0.

**Signed simultaneous large-prime-divisor lemma.** There is a common positive E divisible by Mbase and, for each distinct ratio u/v, a different prime ell above any specified fixed threshold, with ell | u+v q^E. To prove this, choose threshold Z>q,U,V,2 and every pairwise nonzero determinant |uv'-u'v|. Take E0 a sufficiently large positive multiple of Mbase so all u+v q^E0 are nonzero and E0>v_q(u) for every pair. For each prime l<=Z other than q, take V_l=max v_l(|u+v q^E0|), and require E=E0 mod phi(l^(V_l+1)). Then those l-valuations stay constant. The q-valuations are v_q(u) for E>=E0. As E tends through the common progression also divisible by Mbase, each absolute value grows without bound, whereas its small-prime-supported part is constant. Select a prime divisor >Z of each. Distinct ratios cannot share one because it would divide the nonzero determinant. This argument allows signed u and uses no unproved assertion about orders.

For each selected ell, impose on r the unique residue making n zero as above. The corresponding alpha+beta q^E vanishes (original pair is a scalar multiple of the reduced pair), so Kk=0 mod ell and ell | k. All these conditions on r depend only on ell, not on the individual vector.

For each j=0,...,q-2 choose two further distinct odd primes >Z, different from all selected primes, and require r to satisfy q+(rU+YW)q^E=j mod each. This will ensure n-j is not a prime power. Their exponent orders are included in the precover modulus. These conditions also have unique residues since ell>U,q.

Apply CRT to the congruences on r at all distinct primes, together with r=1-t0-Q mod V. The moduli are coprime since all primes >V. For odd q prescribe r parity so that n has the desired parity: n= q+rU+YW=1+r+W mod2 because q odd and U odd. The modulus V is odd, so this is compatible. Take a sufficiently large positive r with r>=B+2^q L. Fix it once. Let M0 be the lcm of Mbase and all precover multiplicative orders, and set all initial group-base residues to E modulo M0. The conditions persist for all future bases in these classes.

## 5. All remaining patterns, by successive lifting

Enumerate the finite set of vectors (t,ordinary coefficients,special coefficients) with <=B nonmultiples of K and nontrivial endpoints. Those near-constant are already covered. Every other one has at least r-B>=2^q L endpoint-type ordinary groups, hence some endpoint type d occurs at least L times. More than R ordinary groups differ from d, and there are at most N0-1 other types, so some other d' also occurs at least L times.

Inductively assume bases prescribed modulo M, all previous covers valid throughout their residue classes, Mbase|M. Choose a fresh sufficiently large prime ell>KU,q,U, etc. with H=<q^M> as in the coset lemma. At every ordinary group base the allowed x_j=q^a_j are in the given nonzero coset q^(A_j) H; likewise for the special base x_*=q^b. Fix x_* and all x_j except L positions of each of the two classes d,d' to their current representative powers. Need solve

    U sum_j x_j + YW x_* = -q,
    sum_j d_j x_j + Y d_* x_* = -Kt.

Subtract fixed contributions; divide the first equation by U. The two group sums of the L free elements each solve a nonsingular 2x2 system, because d'-d is nonzero mod ell (both aggregates between 0 and KU). Each prescribed group sum is attained by its L individual cosets, independently, by BGK. Lift the group-base residues A_j to A_j+M z_j (and the special base if needed) to obtain the selected coset values; nonnegative z_j exist. Replace M by M(ell-1). The new cover holds for every exponent vector in the lifted classes by Fermat, and all prior covers remain. This is a finite induction, no simultaneous prime-order conjecture. After the last pattern, choose representatives a_j,b by adding nonnegative multiples of M, making ordinary and special groups disjoint with all high positions >=B+1, all consecutive gaps >=B+1, special group last. The fixed internal gaps already meet this bound. For every common shift sM, all congruences hold, and a_j,b remain 0 mod Mbase.

## 6. Exact valuation and central band

For the common-shift family n(s), v_q(n)=1 because its low term q and all high positions >=B+1>=3. It is not a prime power. Its largest q-adic digit is 1 (the final W coefficient is 1); let X denote the largest power of q not exceeding n. More explicitly X=q^(b+F+(h+q-1)D+sM). The separated high digits (all <=q-1) give

    n = X + (lower high digits) + q,
    lower high digits <= (q-1) X/(q^(B+1)-1).

Thus X<n<qX for large s, and n/X tends to a fixed constant >1. PNT gives a prime strictly between X and n for all sufficiently large s, so the largest prime power P<=n is not a q-power and p(n)!=q. PNT also gives b(n)=n-P=o(n); e.g. for each fixed epsilon>0 a prime in ((1-epsilon)n,n) exists eventually. The precover congruences guarantee b(n)>=q-1 since none of n,n-1,...,n-(q-2) is a prime power (all positive and divisible by two distinct primes eventually). Therefore the all-zero and all-max low-borrow vectors produce excluded central indices k<=b(n) or k>=P.

The special witness k* satisfies n+V=Uk*, gcd(n,k*)=1, and k*/n tends to 1/U>0, which is <1; so b(n)<k*<P for all sufficiently large s. Its exact outgoing borrow count in k*-1 subtracted from n-1 is B+1. At position 0 the digits q-1 and t0-1 cause no borrow. Each ordinary group picks its first digit only, hence no borrow. In the special group, at every nonplateau position iD the top digit is u_i and the bottom is 1 for i<=h or 0 otherwise, so no borrow. At each plateau i=q-1,...,h, the bottom has digit 1 at iD while the top has 0 there and digit 1 at iD+1, which absorbs the single outgoing borrow. There are exactly B+1 such disjoint pairs, no other borrows. Consequently v_q(binomial(n,k*))=B+2 by Kummer.

Every coprime central index with <=B borrows was ruled out by the covers or the endpoint exclusion; hence every term has v_q>=B+2. The designated witness attains equality. The nonempty gcd therefore has valuation exactly B+2, and v_q(np)=1, yielding delta_q=B+1=e. The common shifts produce infinitely many n, with the chosen parity retained. QED.

## 7. Lean evidence and dependencies

[ChungExact111.lean](ChungExact111.lean), Lean 4.36.0-rc2 with Std, kernel checked ten declarations: bounded base-T digit uniqueness, intermediate plateau arithmetic, gcd witness, padding separation, elimination of r, convolution plateau coefficient count, B+1 forced intermediate digits, borrow-scan concatenation, exact carried pair, and zero-borrow block. Axiom reports use only propext, Classical.choice, Quot.sound (or no axioms). This is formalization of discrete arithmetic/obstructions, not of BGK/PNT/CRT/Kummer or the complete analytic theorem. Independent Python sanity checks of q=2,3,5,7 and B=2,3,4 verified product expansions, every nonempty proper subset's plateau coefficients and literal borrow scans, all 12 combinations passed; these are diagnostics, not the proof.

BGK source: Bourgain–Glibichuk–Konyagin, J. London Math. Soc. 73 (2006), 380–398, DOI 10.1112/S0024610706022721; precise uniform theorem in E. Kowalski, Exponential sums over small subgroups, revisited, Theorem 1.1 p.1, https://people.math.ethz.ch/~kowalski/small-subgroups.pdf, directly opened and visually checked 2026-12-11. The theorem is established literature; no unreviewed claimed Artin breakthrough used.

Independent mathematical ACCEPT of Agent 50's unbounded-every-prime theorem is recorded separately in [review](unbounded-every-prime-review-agent111.md). The new exact-values theorem depends on the uniform coset-sum idea and simultaneous large-prime precover, with the new grouping/plateau obstruction and exact witness. The source and external-priority HOLD for Chung's original final question remains as recorded in the dossier; this is a stronger mathematical companion, not a second original solution.
