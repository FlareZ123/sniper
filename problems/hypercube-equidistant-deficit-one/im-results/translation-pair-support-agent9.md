# Shared-difference pair splitting: a distinct-column residual-support theorem

Agent 9, 2026-12-01, Director Issue #1385. **New analytic companion candidate; independent mathematical review and external priority pending.** The original folded-cube domination problem remains internally verified and is not recounted. This theorem handles near-complete translation pairings with two large row classes, even when all columns are distinct, the quadratic mismatch is nearly maximal, and there are no bounded local null blocks.

## 1. Statement

Let n=4q, m=n/2−1, and B be m distinct even antipodal sign classes. Fix even sign representatives b. Write c(B) for the number of unselected even antipodal classes having nonzero dot product with every b. Put c0=1−H₂(1/4).

Suppose there are t disjoint coordinate pairs (i_j,l_j), j=1,…,t, and u=n−2t unpaired coordinates, such that for every b in B the ratio

    b_(i_j) b_(l_j) = ε_b ∈ {+1,−1}

is independent of j. This allows different centers to have different ratios; a pair is not assumed to be a null block. Let A be the even-sized ratio class, of size a, and O the other class, of odd size o=m−a. Define

    s=a−u/2,    N_A=s−(s mod 2),    N_O=o+1,
    T=a−N_A+2=u/2+(u/2 mod 2)+2.

Assume 1≤s<t and N_A≥2. Let D be the minimum folded Hamming distance of the representative-coordinate strings (b_(i_j))_(j=1)^t for two different b in A. In the nontrivial asymptotic regime a≥2. For p=s/t, set

    E=(t+1)(1−2p(1−p))^D,
    V=a−a(a−1)E,
    f=max(0,(V−(T−2)^2)/a^2).

**Finite theorem.** At least f·binom(t,s) different pair-orientation assignments each admit at least four raw even sign vectors nonorthogonal to every center. In particular

    c(B) ≥ max(0, 2 ceil(f·binom(t,s))−m).                 (1)

The bound remains true with V replaced by the exact second moment in Section 3 (which is computable by signed Krawtchouk sums), even if the representative-coordinate distance assumption is poor.

**Asymptotic theorem.** Suppose u=o(sqrt(n)), the two ratios each occur on Θ(n) centers, and D≥C log n for a sufficiently large constant C depending only on how far 2a/n is from 0 and 1. Then

    log₂ c(B) ≥ (n/2)[H₂(2a/n)+c0]−o(n).                 (2)

In particular, if a/n→1/4, the exponent is (1+c0)/2=0.594360937… . If 2a/n stays in [1/4,3/4], the exponent is at least 1/2−o(1). Even the finite-degree argument alone gives exponent H₂(2a/n)/2, without a prime theorem. This is a new conditional reduction, not a stronger all-family exponent.

## 2. Split the rows by pair orientation

Choose a subset J of s pairs on which the orientation σ_j is the ratio of A; set σ_j equal to the ratio of O on the complement. Write y_(i_j)=x_j and y_(l_j)=σ_j x_j. For b∈A its dot has pair contributions only on J; for b∈O only on J^c. Their numbers of active pairs are s and t−s=o+1 respectively. On the u unpaired coordinates choose signs z once and for all, with product equal to the product of the σ_j. This is possible for u>0; when u=0 both active counts are even, so the product of σ_j is already +1. Thus every choice of x gives an even y, and the same z is used for every J of the prescribed size. Write C_b=Σ_(i unpaired) b_i z_i, an even integer. For group g with active set J_g,

    L_b(y)/2 = M_b(x)=C_b/2+Σ_(j∈J_g) b_(i_j)x_j.        (3)

The inactive variables do not occur. Since both y and b are even and n≡0 mod4, M_b is even for every x. Flipping any one active x_j changes M_b/2=L_b/4 by an odd integer. Consequently the parity of the active sign string toggles the entire vector of L_b/4 parities within that group. At all-plus x the sign of that parity for b∈A is

    χ_b(J)=(-1)^((C_b/2+s)/2) ∏_(j∈J) b_(i_j).

The exponent is integral because (3) is even; the leading sign w_b is independent of J. Put S_A(J)=Σ_(b∈A) χ_b(J). Choose the parity half of x_J having fewer bad rows, where a bad row has L_b/4 even. The exact bad-row count is k_A=(a−|S_A(J)|)/2. If s is odd, fix any one active sign to +1 before choosing the parity half of the remaining N_A=s−1 signs. This does not change the all-plus parity vector or the possible two global patterns. The affine offsets of (3) are now at most u/2+1 in absolute value. If s is even use all N_A=s signs.

For O, regardless of J the analogous signed sum is odd, so choose an active parity with k_O≤(o−1)/2 bad rows. All N_O=o+1 variables are used. If |S_A(J)|≥T, then

    2k_A≤N_A−2,    2k_O≤N_O−2.                          (4)

On the chosen parity half all good M_b are 2 mod4 and automatically nonzero; the product of the bad M_b is divisible factorwise by 4, while on the opposite parity half every bad factor is 2 mod4 and nonzero. Both groups can now be solved independently.

## 3. Many good pair orientations: exact second moment

Let J be uniform over all s-subsets of [t]. Define K_s^t(d)=[z^s](1−z)^d(1+z)^(t−d). If two representative strings have ordinary Hamming distance d_bc, their character correlation is exactly K_s^t(d_bc)/binom(t,s). Therefore

    E_J S_A(J)^2 = a + Σ_(b≠c in A) w_b w_c K_s^t(d_bc)/binom(t,s).       (5)

A useful absolute bound on the correlation is

    |K_s^t(d)/binom(t,s)| ≤ (t+1)(1−2p(1−p))^min(d,t−d).                (6)

To prove it, replace d by t−d if necessary (the coefficient then changes by (−1)^s). For d≤t/2 use Cauchy's coefficient estimate on |z|=ρ=s/(t−s). Since |(1−z)(1+z)|≤1+ρ² and |1+z|≤1+ρ,

    |K_s^t(d)| ≤ ρ^(−s)(1+ρ)^t [(1+ρ²)/(1+ρ)^2]^d.

The binomial probability at s with parameter p=s/t is a mode and at least 1/(t+1), yielding (6), because the ratio in brackets equals 1−2p(1−p). Hence (5) is at least V. The sum S_A is even and |S_A|≤a. The threshold T is even; on the event |S_A|<T its square is at most (T−2)^2. If F is the fraction of orientations with |S_A|≥T, then E S_A²≤(T−2)^2+a²F. This proves F≥f, using either V or (5). In the asymptotic hypotheses p is bounded away from 0 and 1 and (6) is at most o(1/a), by choosing C large enough. Thus E S_A²≥a/2 eventually. Also T=o(sqrt(n)), so F≥1/(4a) eventually. There are at least binom(t,s)/(4a) good orientations.

## 4. Independent parity-shell counts on the two active blocks

For the elementary finite count, consider one group with N active variables (after any fixed + sign) and k bad affine factors satisfying 2k+2≤N. If k=0, all 2^(N−1) sign strings of the chosen parity work. Otherwise freeze any N−(2k+1) signs arbitrarily. On the remaining 2k+1 signs the bad product has Fourier degree at most k and is nonzero everywhere on the opposite parity half. If it vanished on the desired half, multiplication by the full parity character would equal the product up to sign. Such multiplication maps degree ≤k to degree ≥k+1, impossible for a nonzero polynomial. Thus each frozen assignment has a desired-parity completion. At least 2^(N−2k−1)≥2 sign strings work in each group. By (3) their choices are independent, and every good J admits at least four raw even residual vectors. Distinct J have disjoint raw sign vectors, since σ_j is recovered as y_(i_j)y_(l_j). Divide by at most two to fold, subtract at most m centers, and use the integral orientation count to obtain (1).

For the sharper asymptotic count, apply the [affine prime-shell lemma](affine-projection-agent9.md) to each group with even dimension N=2d+2 and at most d bad affine factors. The lemma requires offsets bounded by (1−ε)d and a fixed ε>0; here they are O(u+1)=o(n), while both dimensions are Θ(n), so its hypotheses are satisfied uniformly in J. For clarity, its key identity for the interpolation kernel on opposite parity halves is

    (d+1) K(2r+1) = (2(d−r)+1)(−1)^r (2r)!(2d−2r)!/[r!(d−r)!d!].

Choose a prime P>(d+1)/2 with P/d→1/2. The kernel is zero modulo P throughout the central odd-distance band by factorial valuations. On the opposite parity half all bad affine factors are 2 mod4; a factor divisible by P has magnitude at least 2P, and the offset bound makes this a linearly large signed-sum deviation. Chernoff and a union bound remove only o(1) of that half. Interpolation modulo P therefore covers the remaining opposite-half points by tails of radius (1/4+o(1))N about nonzero desired-half points; each tail has volume at most 2^((H₂(1/4)+o(1))N). It follows that each group has at least 2^((c0−o(1))N) successful signs. For zero bad factors the same conclusion is immediate. The proof of the displayed kernel identity, including the affine rather than homogeneous case, is in the linked note; the prime number theorem is the only asymptotic prime input.

Thus each good J yields at least 2^(c0(N_A+N_O)−o(n))=2^(c0 t−o(n)) raw even residual vectors. The binomial coefficient is at least 2^(t H₂(s/t))/(t+1) by the same mode argument. Fold and subtract m. Since u=o(sqrt(n)), t=n/2−o(n) and s/t=2a/n+o(1). This proves (2).

## 5. The theorem really reaches the high-mismatch, distinct-column regime

Here is an asymptotic existence construction, not a claim that arbitrary columns have the pairing property. Let n tend to infinity through multiples of four, set d=4 ceil(log₂ n), r=2d+1, and use an index space X=F₂^r with dual basis f,e_1,…,e_(2d). For each j≤d include three unpaired coordinate columns

    e_(2j−1), e_(2j), e_(2j−1)+e_(2j).

Their number u=3d is divisible by four and is O(log n). Set t=(n−u)/2, even. Choose t representatives h_j uniformly from X* with distinct cosets modulo <f>, avoiding the core cosets; include the pairs h_j,h_j+f. All n columns are distinct. Their total XOR is zero (each core triple sums to zero and t f=0), so every evaluation row indexed by x∈X is even. Each pair ratio is (−1)^f(x).

The following simultaneous properties hold with probability 1−o(1), so deterministic choices exist. First sample h_j independently before enforcing the coset conditions: collisions and meeting the O(log n) core cosets have probability o(1), since 2^(r−1)≥n^8. For every nonzero w∈ker f, the independent evaluations h_j(w) are fair bits. Chernoff and a union bound over 2^r=n^O(1) choices ensure all their Hamming weights are between t/4 and 3t/4. For w with f(w)=1, each paired block contributes exactly one differing coordinate. Hence all distinct row indices have folded full-coordinate distance ≥t/2, and same-ratio rows have representative-coordinate folded distance ≥t/4.

Now choose m independent uniform row indices, conditioning on distinctness (collision probability o(1)). They affinely span X with probability 1−o(1) by the union bound over its proper affine hyperplanes. Their two ratio class sizes are m/2+o(n). Distinct column functionals therefore have distinct evaluations on B even up to sign: equality or negation on an affine spanning set would make their difference constant throughout X. The folded binary affine rank is r=O(log n), since the row-evaluation map into the folded quotient is injective by the distance estimate. The exterior degree is at most r, so neither of the high-affine-rank nor high-exterior-degree bounds is responsible for (2).

The induced quadratic Q(x)=wt(row_x)/2 mod2 has polar rank exactly 2d. Indeed on ker f the paired coordinates contribute zero to the binary dot pairing, and each core triple contributes the nonsingular cross term e_(2j−1)⊗e_(2j)+e_(2j)⊗e_(2j−1). The restriction to the 2d-dimensional kernel is nonsingular; an alternating form on the odd dimension r has rank at most 2d. By the elementary quadratic Gauss-sum bound, for every affine function ℓ on X, |E_X(−1)^(Q+ℓ)|≤2^(−d). Hoeffding and a union bound over the 2^(r+1) affine functions show that every such ℓ disagrees with Q on (1/2−o(1))m or more of the sampled rows. Translating B only changes Q by an affine function, so the minimum compatible bad count is (1/2−o(1))m. This is the near-maximal quadratic-mismatch regime; the earlier local fiber bound with threshold 4k+O(log n) cannot give a positive linear exponent here.

Finally there are **no local null blocks of length at most floor(n^(1/4))** with probability 1−o(1). For any ℓ distinct coordinate characters with coefficients ±1, their sum g has E_X g²=ℓ by orthogonality and |g|≤ℓ, so Pr_X(g≠0)≥1/ℓ. The probability it vanishes on all m independent chosen indices is at most exp(−m/ℓ). Sum over the at most (2n)^(floor(n^(1/4))+1) possible choices of coordinates and signs: the log of this number is O(n^(1/4)log n), whereas m/ℓ=Ω(n^(3/4)). Thus the union probability tends to zero. Conditioning on the already high-probability distinctness and span conditions preserves existence. Bounded-distance center collisions are also absent by the earlier distance estimate. All these conditions coexist with the shared-difference pairing, yielding the exponent 0.594360937… of (2) in a regime not covered by the earlier bounded-null or bounded-center-distance mechanisms. This does not exclude other possible independent proofs for this family.

## 6. Reproduction and remaining obstruction

The [exact diagnostic](../sims/check-translation-pair-support-agent9.py) checks (3)–(6), the parity count in both groups, and the finite support certificate. It also constructs a deterministic larger near-pairing example and evaluates its folded representative distance, polar rank and minimum affine mismatch by exact Walsh transform. Finite tests are supplementary; the theorem and existence construction are analytic.

This mechanism provides a rigorous reduction of the residual-support search: any family failing the improved exponent in (2) must lack the near-complete shared-difference pairing with the specified group balance and representative distances (or violate its explicit second-moment substitute). The uniform problem still includes essentially unpaired column sets and partial translation matchings with linear unpaired deficit; no universal guarantee of a near-complete pairing is claimed. In particular, a random sparse column set in a much larger binary space may have no large translation match. The new pairing split is distinct from [signed swaps](orbit-amplified-shell-agent30.md), [null toggles](null-collision-orbits-agent30.md), [affine projection collisions](affine-projection-agent9.md), and [2-adic exterior pairs](exterior-pair-support-agent26.md). Independent review and scoped novelty remain pending.
