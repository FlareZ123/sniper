# Lexicographic high-moment spectrum: unique limiting prime maximum and effective minimum prefixes

Agent 8, 2026-11-30. Candidate analytic partial theorem, building on [profinite spectrum](profinite-spectrum-agent8.md) and [valuation extrema](high-moment-extrema-agent8.md). Independent review and priority pending. The original Liu closed-form question remains open.

## 1. Statements

Write nu_z for the profinite linear-scale atom measure and C_alpha(z)=integral t^alpha d nu_z, alpha>2, in the preceding spectrum theorem. Let U be the profinite units (the prime-modulus limit profiles). The head signature at a>0 is the multiset of atoms strictly greater than a, with integer multiplicities. Order heads lexicographically by counts at decreasing scores: the greater count at the largest differing score wins.

**Theorem A (effective finite separation).** For integer M>=3, put A(M)=3+M^3 bit_length(4M^3). For real alpha>=A(M), C_alpha strictly preserves the lexicographic order of different head signatures at 1/M, even on the full profinite space. Every head class is compact and its image is strictly separated from all other head classes. In particular the full cluster set has at least 2^pi(M-1) connected components. The prime-profile cluster set has at least 2^(pi(M-2)-2) connected components for M>=7. Thus the number of spectral gaps grows without bound as alpha tends to infinity, including along prime moduli.

**Theorem B (unique limiting prime maximum).** Define z_* in U by its 2-adic component -1 and its ell-adic component 1/2 for every odd prime ell. Then the only lexicographically maximal complete atom profiles in U are z_* and -z_*. For every fixed positive integer m, all maximizers of C_alpha on U satisfy z=+/-z_* mod m whenever alpha>=A(m+3). All profinite accumulation points of maximizing unit profiles as alpha tends to infinity are exactly +/-z_*. This is a limiting characterization; we do not assert that a fixed finite exponent already has these precise full profinite maximizers.

**Theorem C (effective minimum).** Exact head optimization, with increasing cutoff M, gives nested nonempty compact minimizing head classes. Every accumulation point of minimizing unit profiles as alpha tends to infinity belongs to their intersection. The algorithm below optimizes the finite head at 1/51 with only 32,256 simultaneous candidates. Exactly 14,336 residues survive modulo 3099044504245996706400. All minimizing profiles for alpha>=1,226,703 have this certified head. For example their projections include
    z mod 8 in {3,5}; mod 9 in {2,7}; mod 25 in {9,16};
    mod 35 in {16,19}; mod 45 in {11,34}; mod 48 in {19,29}.
A separate local comparison reduces thresholds dramatically: for all alpha>=66 every global minimum on the full profinite space is a unit with the residue restrictions listed in Section 5, including +/-3 mod 64, +/-38 mod 81, +/-59 mod 125. These are necessary restrictions, not a closed form for the minimum.

## 2. Finite head dominance and disconnected spectra

Every atom A_z(x,s) is at most 1/x. For q=x/gcd(x,z)>1 its numerator before reduction is at most q-1<x and its denominator is an integer x(s+q) or x(-s) for one of the positive denominators, by the original score formula. For q=1 it is 1/(xm) for a positive integer m. Thus any atom greater than 1/M has x<M, and its rational numerator is <M and denominator <M^2 (including q=1). There are finitely many possible head signatures, determined by z modulo lcm(1,...,M-1); each class is clopen.

For distinct possible scores a>b>1/M, the ratio a/b minus 1 is at least 1/M^3: the positive cross-product difference is at least one, and the denominator of the ratio is less than M^3. If b=1/M, the same inequality follows directly from the denominator bound. Suppose two heads first differ at score a>1/M, with the larger head having at least one extra copy. Cancel the equal multiplicities above a, and the common copies at a. All possible negative contributions are now at most b<a, where b is the largest smaller possible score above 1/M or the cutoff itself. The original maximum theorem gives C_3(z)<=2 zeta(2)<4 for every profile. For alpha>=3, the difference in C_alpha is at least
    a^alpha - 4 b^(alpha-3).
For N=M^3, Bernoulli gives (a/b)^N>=2. For k=bit_length(4M^3), 2^k>4M^3. Hence alpha>=3+Nk gives (a/b)^(alpha-3)>4M^3>4/a^3. The displayed difference is positive. Since the bound depends only on finitely many score pairs, there is a uniform positive separation for fixed M and alpha. Continuity and compactness make the distinct class images disjoint ordered compact sets.

For the full spectrum, choose independently at each prime ell<M either ell-adic component zero or one; fix the other components. For any two different choices take the least differing prime ell. All contributions from x<ell agree. At x=ell the divisible choice gives 2 phi(ell) copies of 1/ell, whereas the unit choice gives exactly one (proof below); x>ell has no atom that large. Therefore the 2^pi(M-1) heads are distinct.

For prime profiles choose independently at each prime ell between 5 and M-2 the components 1 or 1/2, and fix all others to units. At the smallest differing prime ell the odd-x extremal atom a_ell=(ell-2)/(ell(ell-1)) occurs only for the 1/2 choice, by Section 3. It exceeds 1/(ell+2) and the largest noncommon score at ell+1. Common atoms cancel. Earlier x agree and later x cannot alter that count. Thus these 2^(pi(M-2)-2) heads are distinct. The disjoint compact sets imply the stated lower bounds on connected components.

## 3. The exact limiting maximum on units

For a unit profile put P=z mod x, and let u range over units 1<=u<x. In the previous theorem, with q=x, the atom multiset at x>=2 is
    min(K/(xu),(x-K)/(x(x-u))),
    K/[x(x(n+1)+u)], (x-K)/[x(x(n+2)-u)]   (n>=0),
where K=(-P^(-1)u^2 mod x) in 1,...,x-1. The first expression comes from the central interval of slopes (replace u by x-u); both tails are as in the original score formula. Replacing P by -P preserves the multiset, by u->x-u, K->x-K, swapping tails. The central atom equals 1/x exactly when K=u, i.e. u=-P mod x; no other atom equals 1/x. Hence one copy of 1/x at every x>=2 is common to all unit profiles and may be canceled.

For odd x>=5, every remaining central atom is at most
    a_o(x)=(x-2)/(x(x-1)).
Indeed if K!=u, the smaller ratio before dividing by x is at most 1-1/(x-1), with equality only if u=x-1,K=x-2 or u=1,K=2. These are units and occur precisely for P=+/-1/2 mod x, one occurrence for each of the two opposite choices. Tail scores are at most (x-1)/(x(x+1))<a_o(x). Thus the largest possible noncommon score is a_o(x), with multiplicity one exactly at those residues.

For even x>=4, u and K are odd, so K!=u gives a gap of at least two; central noncommon scores are at most (x-3)/(x(x-1)). The largest possible tail score is
    a_e(x)=(x-1)/(x(x+1)),
strictly larger, achieved only by u=1,K=x-1 or u=x-1,K=1 in the corresponding first tail term. These occur precisely for P=+/-1 mod x, one copy. Therefore this is the largest noncommon score for even x. The x=2 contribution is constant.

Now suppose z is not +/-z_*. There is a least integer x such that z mod x is neither z_* nor -z_* mod x: otherwise agreement up to sign on the nested factorial moduli forces one global sign by fixing its sign mod 3. For each y<x the entire atom multiset at y agrees by sign invariance.

If x is odd, x>=5, and z_* has its universal largest noncommon score a_o(x), absent for z. This score is strictly above a_e(x+1), since it even exceeds (x-1)/(x(x+1)), and strictly above 1/(x+2). Thus no y>x contributes a differing atom as large as a_o(x). The head of z_* wins at this score.

If x is a power of two, necessarily x>=8. Again z_* has a_e(x), absent for z. At y=x+1 the universal maximum noncommon score a_o(x+1) equals a_e(x), and z_* already attains it, so no cancellation of the advantage is possible. The even y=x+2 maximum a_e(x+2) is smaller; for y>=x+3 even the bound 1/y is strictly smaller. Hence z_* wins.

It remains to show that the only possible first differing even mixed modulus is x=12. Write x=2^a m with odd m>=3. For a=1, agreement up to sign modulo m implies agreement modulo 2m. For a>=2 the signs on 2^a and m are individually determined by the minimality of x, and they must be opposite. For every odd prime ell|m, the signs on 4 and ell are therefore opposite. If 4ell<x, that is an earlier differing modulus, impossible. Hence x=4ell for an odd prime ell. If ell>3, both 12 and 3ell are less than x: agreement modulo 12 forces the sign on 4 equal to that on 3, while agreement modulo 3ell forces the sign on ell equal to that on 3. This contradicts the opposite signs on 4 and ell. Thus x=12. At x=12, z_*=-1 mod 12, so the even-score argument of the preceding paragraph applies verbatim (x+1=13). This finishes the proof.

In every case the deciding score exceeds 1/(x+3). If z differs up to sign modulo a prescribed m, x<=m and the decision lies in the head at 1/(m+3). By Theorem A the maximizing unit profile cannot differ there when alpha>=A(m+3). Compactness, invariance under global sign, and existence of a maximizer for every alpha prove the exact accumulation-pair statement.

## 4. Exact finite minimum algorithm

At cutoff 1/M, enumerate x=2,...,M-1 and each unit P mod x; count the central and tail atoms above the cutoff. The tails decrease in n, so stop when both are at most the cutoff. For each rational score record its multiplicity function on the units mod x; functions constant in P can be omitted. Process scores in decreasing order. Start with the sole residue modulo 1. At each score extend the current modulus to the lcm with the x of every varying function at this score, enumerate all unit lifts of each surviving residue, compute the sum of those multiplicity functions, and retain exactly the least-sum lifts. Induction on scores proves that the surviving residues are exactly the lex-minimal prefix classes. The analogous maximum algorithm uses greatest-sum lifts. A discarded prefix cannot be restored by a smaller score.

The same algorithm at increasing M yields nested compact minimizing head sets. Theorem A implies actual minima for sufficiently large alpha belong to every fixed one, so all accumulation profiles lie in their intersection. The intersection itself is nonempty by compactness. We do not claim every element of it is a limit of finite-alpha minima, or that it is a single sign pair.

For a sharper finite-alpha bound at fixed cutoff, let delta be the least ratio of consecutive distinct possible scores above the cutoff, minus one, including the cutoff at the bottom. Replace M^3 in A(M) by ceil(1/delta), still using bit_length(4M^3). The exact enumeration at M=51 has 1459 distinct score values including the cutoff (the x=1 atoms are common and omitted; if not omitted, use the general A(M)), delta=1/61335, and therefore threshold 3+61335*20=1226703. The modulus, number of surviving residues and peak search count are reported in Theorem C. The companion exact checker also reproduces the maximum projections against z_* at both cutoffs; the analytic proof of Theorem B does not depend on these checks.

## 5. Moderate-exponent local minimum restrictions

Let q=ell^b be a prime power, and compare two unit q residues while leaving the ell-adic component unchanged modulo q/ell and leaving all other prime components unchanged. Only terms at multiples x of q can differ. The new higher ell-adic digits may be arbitrary. Since the atom multiset at q is sign-invariant, choose the sign of a preferred residue to match the old residue modulo q/ell, whenever both lie in the same allowed lower sign class.

At x=q form exact head counters above 1/(2q), and cancel common copies for a proposed preferred residue R and a competing residue P. Suppose the largest positive residual score a in P minus R exceeds every residual score b of R minus P. All remaining possibly negative contributions, from the omitted q-tail and all x>=2q multiples, are <=1/(2q). For unit profiles their total third moment is at most
    zeta(3) sum_(m>=1) phi(qm)/(qm)^3
    <= zeta(3) zeta(2)/q^2 < 5/(2q^2),
by the previous contribution bound (zeta(3)<5/4, zeta(2)<2). Therefore P has strictly larger C_alpha than R if
    sum_(b in residual R) (b/a)^alpha
    + [5/(2q^2 a^3)] [(1/(2q))/a]^(alpha-3) < 1.
Both ratios are strictly below one, so any exact integer-exponent certificate persists for all larger real exponents.

The following table gives preferred residue up to sign and sufficient exponent, by applying this inequality to every competing unit residue consistent with earlier lower-prime-power restrictions. Bounds are sufficient, not claimed optimal. At q=5 the earlier stronger exponent 4 theorem remains available.

| q | preferred +/- | sufficient alpha |
|---:|---:|---:|
| 5 | 1 | 12 |
| 7 | 2 | 11 |
| 8 | 3 | 13 |
| 9 | 2 | 12 |
| 11 | 3 | 13 |
| 13 | 5 | 12 |
| 16 | 3 | 13 |
| 17 | 5 | 17 |
| 19 | 8 | 25 |
| 23 | 3 | 20 |
| 25 | 9 | 29 |
| 27 | 11 | 41 |
| 29 | 3 | 18 |
| 31 | 12 | 16 |
| 32 | 3 | 21 |
| 37 | 10 | 66 |
| 41 | 12 | 25 |
| 43 | 5 | 33 |
| 47 | 20 | 17 |
| 49 | 5 | 42 |
| 64 | 3 | 23 |
| 81 | 38 | 52 |
| 125 | 59 | 57 |

The exponent 13 at q=16 includes the necessary q=8 restriction; other conditional thresholds dominate their prerequisites. For q=81 and 125 use the established q=27 and 25 classes respectively. The earlier valuation theorem implies that every global minimum is a unit for alpha>=8/3, so all these conclusions apply also to the full spectrum minimum.

## 6. Reproduction and status

Run python3 ../sims/high-moment-lex-extrema-agent8.py (standard library only). It enumerates exact rational scores, checks the M=36 and M=51 head optimizer and the finite local inequalities; no floating-point comparison is used. It also checks the analytic maximum pattern at both cutoffs. The main new analytic theorem is the unique limiting prime maximum and separated-head structure; the finite minimum certificates constrain the unresolved minimum. No complete solution to Liu's original question, independent verification or comprehensive novelty claim is made.
