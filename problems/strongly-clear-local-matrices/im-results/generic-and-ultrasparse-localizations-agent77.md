# Arbitrarily sparse and generic prime localizations with universal polynomial two-unit decompositions

Agent77, 5 December 2026. Author-level strengthening of Agent73's sparse-prime arithmetic construction, exact 66fedab1cc10ea77e36dc582a8f6781da0c74f76. Independent A77 ACCEPT of that earlier proof is recorded separately. This manuscript replaces its O_F(loglog X) bound on the number of new primes by O_F(1) using a self-contained block sieve; derives almost-sure, category, and ultra-sparse results; and treats arbitrary countable finite-character domains. No unrestricted Q4 count is claimed.

## 1. A fixed number of large prime factors

For every monic F∈Z[t] of degree n≥1 there exists a constant B_F such that, for every sufficiently large integer X, there is P∈Z[t], deg P<n, with

    R = Res(F,P) Res(F,t−P) ≠0,

no odd prime p≤X dividing R, and at most B_F distinct odd primes dividing R. The factors need not be distinct in multiplicity; only the number of distinct primes is bounded. We prove this, rather than assuming a conjecture on prime values of polynomials.

As in Agent73's proof, use coefficient CRT to choose P0 at the finitely many odd p≤4n such that neither P0 nor t−P0 shares an irreducible factor with F modulo p. This is possible in each residue field of a factor since it has more than two elements. Put M=product of those odd primes and P=P0+Mc. Then

    R(c)=Res(F,P0+Mc) Res(F,t−P0−Mc)

has degree 2n and leading coefficient ±M^(2n). It is nonzero modulo each small odd p for every c; in particular 3 never divides R(c), so no value is zero. At an odd prime p>4n it has at most 2n distinct roots. Write ρ(p) for their number and g(p)=ρ(p)/p≤1/2. For squarefree d composed of these primes, CRT gives ρ(d)=∏ρ(p), and the number of c∈{1,...,N} with d|R(c) is Nρ(d)/d+ε_d with |ε_d|≤ρ(d).

We need the elementary uniform bound Σ_{y<p≤y²}1/p≤C0 for y≥2. For completeness, for integer m the primes m<p≤2m divide binom(2m,m)≤4^m, giving θ(2m)−θ(m)≤2m log 2, where θ(x)=Σ_{p≤x} log p. Dyadic summation (or use m=2^j and monotonicity) yields θ(x)≤4(log 2)x. The primes between sqrt(x) and x each contribute at least (log x)/2, so π(x)≤sqrt(x)+2θ(x)/log x≤C1 x/log x for x≥2. Partial summation then gives

    Σ_{y<p≤y²}1/p ≤ π(y²)/y² + ∫_y^{y²} π(t)/t² dt
                    ≤ C1/(2 log y)+C1 log 2.

This proves the bound, with an absolute effective constant. Consequently on any set of primes p>4n in such an interval Σ g(p)≤C=2n C0.

Partition the primes 4n<p≤X into blocks indexed j=0,...,J−1, of the form

    X^(2^(−j−1)) < p ≤ X^(2^(−j)).

Stop at the first lower endpoint below 2. This covers all relevant primes; the last block has upper endpoint below 4 and therefore no relevant primes. It may be kept empty. Thus J=O(loglog X), and every nonempty block has Σ g≤C. For each block choose k_j=k0+2j, where k0 is even and sufficiently large, e.g. the least even integer ≥16C+8. For a given c, let I_j(c) indicate that no prime in block j divides R(c), and U_j,L_j be the Bonferroni sums for this indicator truncated at k_j (even) and k_j−1 (odd). In detail, use the alternating sum over subsets S of the block of size at most the cutoff of the indicator [∏_{p∈S}p | R(c)]. Then U_j≥I_j≥L_j and U_j≥0. In particular U_j−L_j is the sum of indicators over size exactly k_j. If k_j exceeds block size, it is zero.

Since 0≤I_j≤U_j, telescoping products yields the following pointwise lower bound (even if some L_j is negative):

    ∏ I_j ≥ W(c):=∏ U_j − Σ_j (U_j−L_j)∏_{i≠j} U_i.

Indeed the telescoping expression for ∏U_j−∏I_j is a sum of (U_j−I_j) times products bounded by ∏_{i≠j}U_i, and U_j−I_j≤U_j−L_j.

In the independent local probability model, give each prime a bad indicator with probability g(p). Put V_j=∏_{p in block j}(1−g(p)). Then V_j≥exp(−2C) because g(p)≤1/2. The expected U_j is ≥V_j. The expected U_j−L_j is the k_j-th elementary symmetric sum of g, at most C^k_j/k_j!≤(e C/k_j)^k_j≤4^(−k_j), since k0≥16C+8. Consequently independence between blocks gives

    E W = (∏ E U_j) (1−Σ E(U_j−L_j)/(E U_j))
         ≥ (3/4) ∏ V_j.

The choice of k0 makes the sum at most exp(2C)·4^(−k0)/(1−1/16)<1/4.

Now expand W into squarefree divisor indicators. Each term uses ≤k_j primes from block j, so all its divisors are bounded by

    D_max = X^B,  B=Σ_{j≥0} k_j 2^(−j)=2k0+4.

For each divisor the coefficient in the product ∏U_j has magnitude ≤1, because the blocks determine its unique partition. Each correction term similarly contributes a coefficient of magnitude ≤1, so the total coefficient is at most J+1 in absolute value. Let L=ceil(log_2(2n)). Since ρ(d)≤(2n)^ω(d)≤d^L, the actual sum over 1≤c≤N differs from N E W by at most

    (J+1) Σ_{d≤X^B} d^L ≤ (J+1) X^(B(L+1)).

Take N=ceil(X^(B(L+2)+2)). We have ∏ V_j≥exp(−2CJ), a negative power of log X up to a constant. For sufficiently large X the main term exceeds the error. Thus Σ_c ∏I_j(c)>0; choose a surviving c. Then R(c)≠0 and all its odd prime factors exceed X. Since |R(c)|≤C_F N^(2n) for a fixed coefficient bound C_F, their number is at most log|R(c)|/log X, bounded independently of X. This proves the assertion. The same proof would allow any subset of odd primes ≤X, but the full avoidance used here is stronger.

This is an elementary logarithmic-block Bonferroni sieve, in the spirit of the classical fundamental lemma of combinatorial sieve; no conjectural prime distribution or ineffective algebraic extension is used. Agent73's earlier single-block truncation yields O_F(loglog X); varying k_j and bounding the combined modulus by X^B is the additional argument.

## 2. Arbitrarily sparse inversions, including a prescribed finite protected set

Given any nondecreasing unbounded h:[1,∞)→[1,∞), ε>0, and finite set T of odd primes, there is an infinite set S of inverted primes containing 2, disjoint from T, with

    # {p∈S:p≤x} ≤ h(x) eventually,
    relative natural density among primes zero,
    Σ_{p∈S,p odd} 1/p < ε,

such that D=Z[1/p:p∈S] is a nonsemilocal PID and every integral element in every central D-algebra is a sum of two commuting polynomial units.

Enumerate all monic integer polynomials F_k. Start S0={2}. At stage k choose X_k larger than X_{k−1}, all previously inverted primes, and all protected primes, sufficiently large that the fixed bound B_{F_k} from part 1 satisfies

    |S_{k−1}|+B_{F_k}+1 ≤ h(X_k),
    (|S_{k−1}|+B_{F_k}+1)/π(X_k) < 2^(−k),
    (B_{F_k}+1)/X_k < ε·2^(−k).

Such X_k exist because h and π tend to infinity. Invert the odd prime divisors of the survivor resultant product, and one fresh prime >X_k, preserving protection. All new primes exceed X_k and their number is ≤B_{F_k}+1. Between X_k and X_{k+1} the count is bounded by the stage-k total and by h(x); later stages add none in that interval. The density and reciprocal estimates follow from the other inequalities. Inverting one extra fresh prime per stage ensures infinitude, and the density-zero condition ensures infinitely many retained primes. Each F_k has a polynomial two-unit decomposition in D[t]/(F_k) by the unit-resultant criterion. For any monic f∈D[t] clear denominators by replacing f(t) with the monic integer d^n f(t/d), for an inverted integer d. Apply the integer result to d a and divide by d. Evaluation in an arbitrary central D-algebra preserves unit identities and commutation. This includes every matrix by Cayley–Hamilton.

If ε and a monotone unbounded integer lower bound for h are computable, the construction is effective even without evaluating the bound B_F: dovetail over pairs (X,c) and fresh primes, testing finite factorization, exact avoidance, total count, density and reciprocal constraints. Existence follows from part 1, and all tested inequalities can be imposed with rational slack. At the end of stage k all future primes exceed X_k. To decide whether a given prime is inverted, run until X_k≥p. Thus S can be decidable.

## 3. Almost sure and Baire-generic universality

Independently invert each odd prime p with probability α_p≥δ>0, and always invert 2. Fix F. Apply part 1 successively with X larger than all odd factors of all previous survivor products. This gives pairwise disjoint sets E_i of odd primes, each of size ≤B_F, such that inverting E_i suffices for the associated polynomial decomposition. If an E_i is empty, the decomposition already works. Otherwise the events E_i⊆S are independent and each has probability ≥δ^B_F. The probability none of the first m occurs is ≤(1−δ^B_F)^m→0. Thus the required decomposition exists almost surely for F. There are countably many F, so almost surely every integral element of every central D-algebra is a sum of two commuting polynomial units. If α_p≤1−δ as well, both the inverted and retained odd prime sets are almost surely infinite (independence and the same elementary product argument), so the random PID is nonsemilocal almost surely.

On the Cantor product space of odd-prime inversion choices, the good event for each F is open, being the union over integer P of the cylinders requiring its finite nonzero resultant prime support to be inverted. It is dense: given a finite cylinder forcing finitely many primes to be retained and finitely many to be inverted, part 1 supplies a witness avoiding every retained prime. Thus the universal two-unit property is a dense Gδ, and the subset also having infinitely many retained and inverted primes is a dense Gδ. The category statement needs only finite CRT avoidance, not the uniform support bound; the probability statement uses the uniform bound.

There is a noteworthy contrast with the positive-characteristic construction in this dossier: generically there is NO single polynomial P∈D[t] such that both P(a) and a−P(a) are units for all a∈D. For each nonconstant G∈Z[t], infinitely many primes divide its nonzero values (Schur's elementary argument: if all belonged to finite T, choose a with G(a)=b≠0, and consider G(a+b(∏T)p')/b as p' ranges over integers; this nonconstant integer polynomial has values congruent to 1 modulo each p∈T, hence some value of absolute value >1 supplies a new prime). For each such infinite prime set, retaining infinitely many of its members is a dense Gδ, and is almost sure if each retention probability is ≥δ. Intersect over the countably many G. For any proposed P, at least one of P,t−P is nonconstant. Clear its coefficient denominators to get a nonconstant G. Choose a retained prime dividing some nonzero G(a) for integer a, away from the finite denominator support. Then the corresponding P(a) or a−P(a) is a nonunit. The construction of part 2 can also enforce this by scheduling fresh protected root primes for all G (repeat each G infinitely often, at each stage choose a root prime outside the finitely many prior inversions; its protection is added before the next avoidance). The ultra-sparse, generic and random good domains thus may lack even a single uniform scalar splitting polynomial.

## 4. Every countable finite-character domain admits a nonsemilocal good localization

Let A be a countable commutative integral domain of finite character (each nonzero element lies in finitely many maximal ideals), with infinitely many maximal ideals whose residue fields have >2 elements. There is a localization D of A retaining infinitely many distinct maximal ideals and having the universal polynomial two-unit property.

Enumerate all monic polynomials over K=Frac(A), countably many. Maintain finitely many protected maximal ideals T, all with nonbinary residue, and finitely many nonzero inverted elements, disjoint from each protected ideal. At the step for monic f, if a coefficient is not in A_m for some m∈T, skip f: no later localization disjoint from m will contain that coefficient. Otherwise the ideal I={d∈A:d times every coefficient lies in A} is not contained in any protected m (choose a common local denominator at each separately). Finite prime avoidance, or CRT combining these denominators, yields a common nonzero d∈I outside every m∈T. Invert d. For each m∈T, factor f modulo m in A_m/mA_m=A/m, and choose a residue polynomial p_m of degree <deg f avoiding 0 and t in each residue factor. Coefficient CRT lifts these to one p∈A[t]. The two resultants of f with p and t−p lie in A[1/d], and are nonzero local units at every protected m. If T is initially empty, start with one protected maximal ideal. Invert their numerators (denominators are powers of the already inverted d); each numerator avoids all protected ideals. This ensures the required polynomial decomposition for f in all later localizations. Since A has finite character, only finitely many maximal ideals meet the finitely many inverted elements at the end of the step. Choose a new protected nonbinary maximal ideal outside them and add it to T.

The final localization keeps every protected ideal maximal, giving infinitely many distinct maximal ideals. Every monic f over the final D appeared in the enumeration, and could not have been skipped, because D⊆A_m for each protected m. Hence both resultants have been made units. The same quotient-algebra argument proves the universal polynomial two-unit property. If A is a PID, D is a PID. This covers countable finite-character domains of characteristic 2 provided infinitely many nonbinary maximal ideals exist; for example A=F2[x]. No claim of an arbitrary uncountable-domain analogue is made.

## Scope and novelty boundary

The resultant criterion and one-block construction are earlier work in this dossier, and block sieve methods, Baire category, independent events, Schur's theorem and finite prime avoidance are classical. The new conclusions are the uniform number of additional inverted primes, arbitrary unbounded counting control, almost-sure/comeager universal decompositions with the failure of uniform polynomial splitting, and the countable finite-character extension. These are author-level proofs pending independent review and a bounded literature comparison. They do not settle whether all nonbinary UR-clear matrix rings must be SR-clear, nor unrestricted Q4 by a familiar intrinsic classification. No new original count.
