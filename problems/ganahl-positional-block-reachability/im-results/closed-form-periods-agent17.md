# Closed-form reachability without quotient graphs when B has a coprime prime

Agent 17, 2026-12-06. WNT 024:15 #4095. **Author-level analytic companions, independent review and priority pending.** This completes a finite arithmetic formula for reaching 1 throughout the previously solved periodic regime B_0>1, replacing potentially large residue graph searches by one units orbit and gcd operations. It strengthens [A17's prime-power periods and sharper quotient](prime-power-periods-agent17.md) (Theorem 1 and section 2), and uses [stable residue connectivity and reversal](stable-modulus-reachability-agent17.md). Original Q1 review unchanged.

## 1. Coprime B,M: complete carry-gcd formula

Assume gcd(B,M)=1. Let H=(x_0,...,x_{h-1}) be the orbit of 1 under x→Mx mod B, with x_0=1 and digits in [0,B). Define

    D=(M−1) sum_i x_i,
    P=the B-supported part of D,
    E=(M−1)/(the B-supported part of M−1),
    C=P/B,
    f_0=0, f_i=sum_{j<i} floor(M x_j/B) mod C.

Use representatives f_i in [0,C). Since B divides D, C is a positive integer. The full carry sum is D/B, divisible by C. The sharper finite quotient proves that exact connectivity is captured by the P-component and residue mod E. In that quotient write a state as r=AB+x_i, where A is modulo C. Define normalized prefix a=A−f_i modulo C. Units multiplication transports between consecutive x_i, leaving a unchanged. The entire units orbit is available for each a.

**Arithmetic algorithm.** Start

    d = gcd(C, all (M−1) f_i),
    L = B.

While L divides d, perform

    d ← gcd(d, all (M−1)(f_i mod L)),
    L ← B L.

At the first L not dividing d, set

    d ← gcd(d, (M−1) gcd(d,L))

and stop. The loop terminates, since d never increases and L grows strictly.

**Theorem.** A positive n reaches 1 if and only if

    n=1 mod E,
    x=n mod B is some x_i in H,
    floor(n/B)=f_i mod d,

where d is the final gcd above. Equivalently, the reachable P-residues consist of one affine prefix coset per units value. The exact period bound is BdE. To obtain the least positive period, form the set R={B(f_i mod d)+x_i} modulo Bd, find its smallest cyclic period (test the positive divisors of Bd for stabilization), and multiply by E. All of these statements hold even when B is highly composite and the one-step carry-gcd criterion in the previous manuscript fails.

### Proof: generated prefix operations

Working in the finite graph modulo P, all edges are reversible. The entire prefix multiplication acts on normalized a as a→M a+(M−1)f_i. At i=0 this is simply a→M a; its inverse is available. Conjugate the operation at x_i by units transport and compose with the inverse at x_0. This gives uniform translations of a by (M−1)f_i (or that number times a unit M inverse; either generates the same cyclic subgroup). Thus every two normalized prefix residues with the same class modulo the starting d=gcd(C,all (M−1)f_i) are mutually reachable, uniformly over all residue classes. In particular (M−1)f_i=0 mod d for all i, and this remains true as d is reduced.

It suffices to generate prefix moves by multiplication of the lowest k digits of A, for every k>=1, at any x_i, and their inverses. Indeed, multiplying just digit k (positions numbered from 0 within A), then the lowest k digits, has exactly the effect of multiplying the lowest k+1 digits: descending digit order avoids interference from later carries. Since the graph is symmetric, a single digit edge can be reconstructed by that longer block and the reverse of the shorter block. Conversely these lowest-block moves are legal projected moves. An arbitrary original digit-block multiplication decomposes into descending single-digit multiplications. Units moves of the original integer merely transport x_i and preserve a. This exhausts the original graph; divisions reverse multiplication edges.

For the length-k prefix block write L=B^k. Its action is

    a → a+(M−1) W mod C,
    W=A mod L,   A=a+f_i mod C.

For any current known uniform modulus d, one may choose any representative A=a+f_i mod d within that reachable fiber. Hence W can be any digit-block value in [0,L) satisfying W=a+f_i mod gcd(d,L); this is exactly the CRT compatibility condition. A sufficiently large positive prefix realizes the chosen value, and Theorem 1 of the previous manuscript lets us enforce the same E invariant. We reason modulo P henceforth, since every edge lifts independently of E.

### Proof: inductive gcd reduction

Before processing L=B^k, maintain the following three properties.

1. d divides C and is divisible by B^(k−1). In the domain a=0 mod B^(k−1), every two normalized prefix residues of the same mod-d class are mutually reachable.
2. That domain is invariant in both directions under all graph edges (and contains the source a=0).
3. For every previously processed length j<k and all i, the constant Δ_{j,i}=(M−1)(f_i mod B^j) is divisible by d.

These are true for k=1 by the initial carry translations; the domain condition is vacuous and there are no previous lengths.

Suppose L divides d. The narrower domain a=0 mod L is invariant: for all length-j blocks with j>=k, a'≡M a mod L since W≡a+f_i mod L and (M−1)f_i≡0 mod d. As M is a unit modulo L, a'=0 mod L iff a=0 mod L. For j<k, if a is in the narrower domain, the increment is the constant Δ_{j,i}, divisible by d and hence L. Conversely, if a'=0 mod L, reduction mod B^j first implies a=0 mod B^j (same unit argument), so the increment was Δ_{j,i}; thus a=0 mod L. Units transport leaves a unchanged. These arguments prove invariance for forward and reverse edges.

Within this narrower domain, the length-k block W is always f_i mod L; its increment Δ_{k,i}=(M−1)(f_i mod L) is a constant multiple of L, since (M−1)f_i=0 mod d and L divides d. Therefore the move acts as an exact translation throughout this domain, and its inverse is available. Combined with translations by the old modulus d (which remain inside the domain, by invariance), these produce uniform connectivity modulo gcd(d,all Δ_{k,i}) throughout the domain. The updated d is still divisible by L. All three inductive properties follow at k+1.

Now suppose L does not divide d, so this is the terminal iteration. Put h=gcd(d,L)<L, a multiple of B^(k−1). For each i and every a in the current domain, choose W_0 to be the least residue of a+f_i mod h; W_1=W_0+h is another admissible block value since h is a proper divisor of L. On classes mod d, the first choice gives a permutation

    F(a)=a+(M−1)((a+f_i) mod h) mod d.

Indeed F(a)+f_i=M(a+f_i) mod h, so the input residue mod h can be uniquely recovered from the output, then the increment subtracted to recover the input mod d. This permutation preserves the domain a=0 mod B^(k−1) because h is a multiple of B^(k−1) and (M−1)f_i=0 mod d. Its inverse is available by finiteness (or reversal). The second block choice gives exactly F(a)+(M−1)h. Consequently from every class in that domain one can apply a uniform translation by (M−1)h: take an F-preimage, then the alternative W_1 edge. Combining with old uniform connectivity produces the final d'=gcd(d,(M−1)h), with d' divisible by B^(k−1), and uniform same-mod-d' connectivity within the domain.

The final condition a=0 mod d' is invariant. For earlier lengths j<k, all states in the current invariant domain receive the constant Δ_{j,i}, divisible by d'. For j>=k, d' divides (M−1)L and thus (M−1)B^j. Consequently a'=a+(M−1)W≡M a+(M−1)f_i=M a mod d', making the zero residue condition equivalent for both endpoints. Units transport preserves a. Therefore no state outside the final subgroup can be reached from zero. Conversely uniform connectivity modulo d' reaches every a=0 mod d' in the domain, and units transport gives the desired affine coset at every x_i. This proves necessity and sufficiency.

The least-period claim follows by CRT, because gcd(Bd,E)=1 and all reachable n have a fixed residue mod E; any period must be divisible by E and stabilize R mod Bd, and these two conditions suffice. This algorithm requires at most |H| carry computations and gcd reductions, repeated over at most 1+floor(log_B C) iterations; no search over an exponentially large graph of prefixes is required.

For example B=60,M=6751 has H=(1,31), C=3600, f=(0,112), starting d=3600. The L=60 deterministic round reduces d to 1800, the L=3600 terminal round leaves 1800. Thus the previous sufficient hypothesis fails for starting d but the exact reachable set is obtained by the full algorithm.

## 2. Mixed prime support: single orbit explicit formula

Assume B=B_s B_0 with B_s>1, B_0>1, all primes of B_s dividing M and gcd(B_0,M)=1. Let H=(x_0,...,x_{h-1}) be the orbit of 1 under M modulo B_0, x_0=1, and set

    D_*=(M−1) sum_i x_i,
    L=gcd(D_*,(M−1)B_0)=(M−1) gcd(sum_i x_i,B_0),
    R_i = 1+(M−1) sum_{j<i} x_j mod L.

**Theorem.** A positive n reaches 1 iff n mod L is one of the R_i. In particular this exact set and least period depend only on B_0 and M, not on the size or prime exponents of B_s. The least period is the smallest positive divisor of L stabilizing the h-element cyclic set {R_i}.

Proof. In the previous stable-residue notation, D=(M−1)sum O, with O the CRT cycle lifting H and zero modulo B_s. Since O reduces bijectively to H, D=D_* mod (M−1)B_0. Let P,E be the reduced factors from Theorem 1 of the preceding manuscript. Then gcd(B,P)=B_0, since P is B_0-supported and a multiple of B_0.

At any current r mod P, the actual units digit may be any digit x congruent to r mod B_0: choose the prefix A to solve A B+x=r mod P. In particular if x is the least such residue, both x and x+B_0 are legal since B_s>1. The first choice gives the map F(r)=r+(M−1)(r mod B_0), a permutation on P-residues in the invariant domain: reduce mod B_0 to recover r mod B_0 via M inverse, and then subtract the increment. The alternative choice gives F(r)+(M−1)B_0. By taking an F-preimage and then this alternative edge we get uniform translation modulo P by (M−1)B_0. Thus all residues congruent modulo P'=gcd(P,(M−1)B_0) are mutually reachable at each fixed E residue. All higher-place multiplications preserve P', because their increment is divisible by (M−1)B. Units digit multiplication acts precisely by F on P', independent of digit choice. Decomposing all block multiplications into descending digit moves, and using symmetry, shows that the component modulo P' is exactly the orbit of 1 under F.

Since P' divides D by definition and divides (M−1)B_0, it also divides D_*. Hence h iterations of F return to their starting value modulo P'. The residues encountered are exactly R_i mod P', all distinct modulo B_0. The non-base factor E is the part of M−1 coprime to B_0 (also coprime to B_s); it is exactly the non-base factor of gcd(D,(M−1)B_0). Thus P'E=gcd(D,(M−1)B_0)=gcd(D_*,(M−1)B_0)=L. All R_i are 1 mod E. CRT and equal-P'E-residue connectivity prove the asserted exact formula. The finite cyclic stabilizer gives the least period as stated.

## 3. Diagnostics and scope

[complete_coprime_positional_a17.py](../sims/complete_coprime_positional_a17.py) independently enumerates the projected finite graph using CRT block compatibility (coprime) and single-digit compatibility (mixed). On the deterministic grid and seeded random extension it passed 7,134 coprime cases (12,937 reachable normalized prefix states) and 3,640 mixed cases (45,510 reachable P-states), 53 multi-round coprime cases and 10 strict reductions beyond initial carry gcd. Two coprime and 31 mixed cases were skipped by explicit workload bounds; no result asserted for those computational runs. The analytic proofs do not depend on these tests.

This is an exact arithmetic formula for all B_0>1, not a resolution of the non-dominant noncommensurate prime-supported B_0=1 frontier. All prime-power bases already have candidate classifications from the preceding A17 and A70 results. No additional original-problem verified count; new companions require independent review.
