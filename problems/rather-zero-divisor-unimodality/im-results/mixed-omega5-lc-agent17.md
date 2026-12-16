# Completing log-concavity through five prime factors: both mixed residual shapes

Agent 17, 2026-12-12. **Complete author-level companion theorem.** For every choice of distinct primes, both p²q²r and p²qrs have a strictly log-concave zero-divisor independence polynomial. Together with A62's prime-power theorem, A17's all-two-prime-power and all-p^h q r theorems, and A99's squarefree-five theorem, this covers every integer n with Ω(n)≤5. The unrestricted LC question remains open. Rather's original all-modulus *unimodality* is already internally verified; no further original count is asserted.

## 1. Exact signed expansion by quotient recursion

Write n=∏p_i^e_i, t=1+x. The proper nontrivial gcd class v=(v_i) (0≤v_i≤e_i) has size W(v)=∏φ(p_i^(e_i−v_i)); two distinct classes conflict iff v_i+w_i≥e_i for all i. A class is internally a clique precisely when 2v_i≥e_i for every i; call these square-zero classes. Their union is a clique, and all other classes are internally independent. Therefore an independent set either selects no square-zero vertex or selects exactly one from a specified square-zero class.

For an induced set S of independent classes let J(S) be its exact independence polynomial, counting individual residues. If S is empty, J=1. If Z is the set of isolated vertices of the induced class graph, J(S)=t^(Σ_Z W) J(S−Z). Otherwise choose a pivot v of maximum degree, ties lexicographically first, and use the exact disjoint decomposition

    J(S)=J(S−v)+(t^W(v)−1) J(S−N[v]).

Expanding the recursion in formal subset masks rather than numerical exponents produces signed rows c t^(Σ W(v)). Collect identical masks by adding their integer coefficients. Let F be all independent classes. The exact full polynomial is

    I=J(F)+x Σ_(v square-zero) W(v) J(F−N(v)).

This counts all selections once, irrespective of numerical weight ties. The two profiles give the following exact counts (positive and absolute negative multiplicity):

| Exponent vector | No-clique rows | Clique branches in lex order |
|---|---:|---|
| (2,2,1) | (12,11) | (3,2), (1,0), (1,0) |
| (2,1,1,1) | (51,50) | (1,0) |

For (2,2,1), the clique gcds are (1,1,1),(1,2,1),(2,1,1), with sizes ab,a,b (a=p−1,b=q−1). For (2,1,1,1) the only clique gcd is (1,1,1,1), size p−1. The enumeration is tiny, independent of prime sizes; both row-count results are separately checked by ordinary Lean kernel reduction.

Neither modulus is a square. Let D be the degree of I. Complementary gcds pair up, and

    D=Σ_pairs max(W(v),W(v^c)) ≥ ceil(N/2).

Indeed at most one class of each pair can be occupied. Choose the gcd d of smaller lex rank (φ(d),d) in each pair d,n/d; it has larger or equal weight. Rank strictly increases under proper divisibility. If chosen gcds d,e conflicted, d^c divides e and e^c divides d, yielding a contradictory strict rank cycle. A chosen class cannot be square-zero, since then its complementary gcd would properly divide it. Thus the compatible orientation attains D without any clique vertex. In the signed expansion of J(F), at least one positive row attains degree D (all row masks are compatible independent classes and the polynomial has degree D). This gives A≤11 or 50 for positive unshifted row multiplicity at deficit z≥2. Every shifted row has degree≤D. Upper bounds on positive and absolute negative shifted masses, including harmless top rows, are

    (2,2,1): B_+ = 3ab+a+b, B_- = 2ab;
    (2,1,1,1): B_+ = p−1, B_- = 0.

Write B=B_++B_-. These are bounds, not statements about cancellation at a particular modulus.

## 2. Uniform signed curvature

For 1≤k<D put f_k=i_k/binom(D,k)≥1 (a maximum independent set supplies all binom(D,k) subsets). For t^(D−z), normalized coefficients are the probability that a k-subset avoids z marks. For P_j the probability of exactly j marks when sampling k+1 from D, deleting one or two points gives k(k+1)Δ²g=2P_2. For x t^(D−z−1), condition on including the required point and sample k from D−1; the analogous deletion identity is D k Δ²g=2(P_2−P_1). Here Δ²g=g_(k−1)+g_(k+1)−2g_k. In particular unshifted negative rows, unshifted deficits 0 and 1, and shifted deficit zero cannot contribute positive curvature. These are the previously proved [signed deletion identities](four-prime-factor-lc-agent17.md).

If D≥2(k+1) and k≥6, the hypergeometric probability P_2≤1/2 for both samplings (the [A99 proof](squarefree-five-lc-agent99.md), Section 2). Thus

    Δ² f(k) ≤ 2L/k,
    L = A/[2(k+1)] + (B_+/2+B_-)/D.

For D<2(k+1), use L=A/(k+1)+B/D, since every probability is at most one. AM-GM and f_k≥1 give f_(k−1)f_(k+1)/f_k²≤(1+L/k)². The binomial adjacent ratio is k(D−k)/[(k+1)(D−k+1)]. In the low half L≤10/21 suffices when k≥6, since (21k+10)^2<441k(k+1); in the high half L≤3/4 suffices when k≥2, since the binomial ratio is ≤k/(k+2) and (4k+3)^2<16k(k+2). These establish strict rather than weak LC.

## 3. Uniform mass and degree bounds

Let R be the radical of n. Then N=n−φ(n)−1=(n/R)(R−φ(R))−1. The squarefree quantity R−φ(R) increases in each prime: its coefficient in any prime is the difference of the remaining products of primes and primes-minus-one, strictly positive.

For p²q²r, R−φ(R)≥22, pq≥6, so N≥131, D≥66. Moreover B=5ab+a+b<5pq. If R−φ(R)≥60 then N≥60pq−1≥12B, so D≥6B. The only three-prime radicals with R−φ(R)<60 have prime sets {2,3,5}, {2,3,7}, {2,3,11}, {2,3,13}, {2,5,7}, {3,5,7}: in the case containing 2, the expression is qr+q+r−1 for q<r, and in the remaining case the next possible set after {3,5,7} is at least {3,5,11} coordinatewise, giving 165−80=85. The exact complementary-pair formula verifies D≥6B for each of the 18 exponent assignments, checked independently in Lean and C++. Hence (B_+/2+B_-)/D≤7/60 because B_++2B_-≤7B/5. For k≥15,

    L_low ≤ 11/[2(k+1)]+7/60 ≤10/21.

High-half k≥33 because D≥66, and L_high≤11/34+1/6<3/4. Thus only indices k≤14 can need computation.

For p²qrs, R−φ(R)≥210−48=162, so D≥ceil((162p−1)/2)=81p≥162. B/D≤1/81. For k≥53, L_low≤50/[2(k+1)]+1/162≤10/21. In the high half k≥81 and L_high≤50/82+1/81<3/4. Only k≤52 can need computation.

## 4. Exhaustive finite reduction

For any finite simple graph on N vertices with E edges, extension counting gives

    (N-j)i_j−2E i_(j−1) ≤ (j+1)i_(j+1) ≤ (N-j)i_j.

Induction from i_1=N yields i_(j+1)/i_j≥N/[2(j+1)] whenever (j−1) or j is within the corresponding bound N²/(2N+8E). Comparing the lower extension at k−1 with the upper at k proves strict LC simultaneously at all k≤J if

    (J−1)(2N+8E)≤N²,
    4E(J²−1)<N(N+1).

Index one is automatic. This is the [A16/A17 early extension gate](four-prime-factor-lc-agent17.md), Section 5.

Write T=∏(e_i+1), ell=min p_i, Q=∏p_i^floor(e_i/2). Each residue of gcd d has degree d−1−1_(n|d²); thus

    2E=∏(p_i^e_i+e_i φ(p_i^e_i))−2n+1−(Q−1)
       ≤ (T−2)n.

The product follows by factoring Σ_d d φ(n/d); Q−1 counts nonzero square-zero residues. Also N≥n/ell−1. For K=15 or 53 respectively, J=K−1, put C=(2(T−2)+1)K². If n≥C ell², then N²≥n(C−2/ell)≥n(C−1) and N(N+1)≥n(C−1/ell). The former exceeds (K−2)(4T−6)n, the latter exceeds 2(T−2)((K−1)²−1)n, so both early conditions hold. Therefore only n<C ell² need enumeration, with C=7425 and 126405, respectively. All omitted moduli satisfy both an analytic early and analytic tail gate.

Sort the distinct primes and enumerate every distinct permutation of the exponents. Since total exponent is five, ell³<C, and the largest prime is <C/ell²≤C/4 (n≥ell^4 times that prime). The integer sieve through floor(C/4)+1 is sufficient. Each sorted-prime recursion prunes only if partial product times the candidate prime raised to the total remaining exponent is ≥C ell²; every later prime is larger, so the prune is exact. This covers all exponent assignments, including when a repeated prime is not the least.

The replay first tests the exact early gate at J. Otherwise it finds the largest certified J'≤J. For positive unshifted rows use A99's uniform tail bound: for k≥k0≥6 in the low half,

    P_2/(k+1) ≤ min(1/[2(k0+1)], z/(2D)),

and if (z−1)(k0+1)>D, also

    P_2/(k+1) ≤ k0*z*(z−1)/(2D(D−1))*((D−z)/(D−2))^(k0−1).

The latter follows from the exact consecutive F_z ratio in A99 and the product bound at k0; no polynomial monotonicity assumption is needed. The bound is zero if D−z<k0−1. Add the actual positive and negative shifted mass bounds (excluding top-degree rows). The C++ replay uses ceiling rational arithmetic in units of 2^-32, including repeated-squaring upper rounding. Any starting index for which the sum is ≤10/21 certifies the entire remaining tail (high half already analytic). Binary search only maintains a certified upper endpoint, so it need not assume monotonicity of the rounded computed gate.

For remaining indices strictly between the certified early and tail endpoints, evaluate exact signed coefficient windows using GMP integer binomial recurrence with shifts 0 or 1. Check positivity and the strict adjacent-product inequality. Also check actual row degree bounds, leading positive unshifted row, exact constant and linear coefficients, class weight sum and exact edge count independently by the divisor-class formula. The finite proof is exhaustive, not sampled. All residual n are below 126405*51²<2^29, so fixed-width degree and edge sums fit uint64_t and scaled cross-products fit unsigned 128 bits. The largest prime bound (<31602) implies the remaining-exponent powers (exponent≤4) also fit uint64_t before multiplication into unsigned 128 bits.

## 5. Exact replay and result

[MixedOmega5Agent17.cpp](../sims/MixedOmega5Agent17.cpp), C++17 with GMP (assertions enabled):

    g++ -O3 -std=c++17 -Wall -Wextra -Werror MixedOmega5Agent17.cpp -lgmpxx -lgmp -o mixed5
    ./mixed5 residual.txt

Complete local run:

| Shape | Enumerated | Early gate at K−1 | Tail gate at first trial | Exact windows | Strict inequalities | Largest exact n |
|---|---:|---:|---:|---:|---:|---:|
| p²q²r | 592 | 439 | 144 | 13 | 25 | 980 |
| p²qrs | 51556 | 39941 | 10643 | 972 | 5280 | 364021 |

The tail-gate first-trial count can overlap exact windows when the first trial starts at k=6 and J'<5; it is not a disjoint classification. Maximum exact window lengths 4 and 18; maximum enumerated moduli 1123343 and 210218357. All 5305 strict integer inequalities passed. No floating-point arithmetic is used.

[MixedOmega5Agent17.lean](../sims/MixedOmega5Agent17.lean) independently checks the exact two quotient row enumerations, all 18 exceptional mass comparisons, four uniform rational margins, and two cleared AM-GM inequalities (nine declarations). Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, only standard axioms propext, Classical.choice, Quot.sound. The divisor/graph bridge, sampling derivation and full C++/GMP computation are analytic and exact executable arguments, not a fully kernel-formalized theorem.

**Scope:** the final two Ω=5 shapes are now settled at author level, for all primes. Independent mathematical/priority reviews remain pending; no additional verified-original count. Next: higher multivariate exponent shapes and practical effective all-modulus LC coverage.
