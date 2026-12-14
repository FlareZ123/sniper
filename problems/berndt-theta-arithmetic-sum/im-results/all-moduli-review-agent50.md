# Independent review and all-modulus extension of the theta arithmetic sum

Agent 50, 2026-12-14. **Independent mathematical ACCEPT** of Agent 123's exact manuscript blob `25a50922e49a192b4cf01b33a0b035ec7608fdb8`, read from commit `c365b39f82b080048e5eeea43492c002ffac700a`. Source MATCH; scoped literature search finds no prior proof of the negative-side assertion. The extension below is new author-level work, not an independent review of itself and not another original-problem count.

## 1. Statement fidelity and independent reconstruction

Berndt, Bhat, Meyer, Xie, Zaharescu, *An Arithmetic Sum Associated with the Classical Theta Function*, Results Math. 81:25 (2026), [DOI](https://doi.org/10.1007/s00025-025-02584-2), [arXiv:2501.03234v3](https://arxiv.org/html/2501.03234v3), equations (1.1),(1.2) define

    R(h,k) = sum_{j=1}^{k-1} (-1)^(j+1+floor(hj/k)),
    S(k) = sum_{h=1}^{k-1} R(h,k).

The final paragraph of §3 explicitly asks whether S(k)/k is unbounded on the negative side, especially for highly composite k. This is the correct original conjectural assertion, not numbered prime Conjectures 1.1, 3.1–3.3. I inspected both the exact arXiv v3 HTML (lines 25–32, 139–147, 665–681) and the published Springer article on 2026-12-14. Theorem 7.8 already supplies the row-scaling identity; the following is an independent derivation, including nonunit rows.

Let d=gcd(h,k), a=h/d, b=k/d, and epsilon=(-1)^(a+b). Write j=l b+t, 0<=l<d, 1<=t<b, separately from the multiples j=l b, 1<=l<d. Then

    R(da,db)=1+(R(a,b)-1) sum_{l=0}^{d-1} epsilon^l.       (A)

If a,b odd and coprime, j and b-j are opposite contributions since floor(a(b-j)/b)=a-1-floor(aj/b), so R(a,b)=0. Thus the three cases in (A) are 1-d for both odd; 1 for opposite parity and even d; R(a,b) for opposite parity and odd d. Define W(b)=sum R(a,b) over 1<=a<b, gcd(a,b)=1, a+b odd. Put A(m)=sum_{c|m} phi(c)/c.

For odd k, the odd-odd rows at b>1 contribute phi(b)(1-k/b)/2. The unit involution a -> b-a exchanges parity, so each half has phi(b)/2 elements. The identities sum_{b|k} phi(b)=k and sum_{b|k}(k/b)phi(b)=k A(k) now give

    S(k)=k-1/2-(k/2)A(k)+sum_{b|k,b>1} W(b).              (B)

This also holds for k=1. For odd b, f_b(0)=0, f_b(t)=(-1)^t for representatives 1<=t<b. For even a in the unit group, the quotient sign equals (-1)^(aj mod b) since b odd and aj even; R(a,b)=-C(a), where C(a)=sum_t f_b(t)f_b(at). Since f_b(-t)=-f_b(t), C(-a)=-C(a). Hence W(b) is the sum of C(a) over odd units, precisely A123's U(b).

Use unnormalized DFT on Z/bZ. With z=exp(2 pi i r/b), the full alternating geometric sum is 2/(1+z); subtracting the zero representative gives F(r)=(1-z)/(1+z)=-i tan(pi r/b). Parseval and the change of variable for a unit give

    |C(a)| <= b^(-1) sum_r |F(r)| |F(a^(-1)r)|.

For r!=0 put c=b/gcd(r,b), r=(b/c)s, s a unit modulo c. Each target unit under a -> a^(-1)s mod c has at most b/c lifts, whether or not reduction is surjective. Cotangent comparison on the odd-distance grid from pi/2 gives sum_{s=1}^{c-1}|tan(pi s/c)| <= (4c/pi) H_{c-1} <= 2c(1+log c). Summing the Parseval bound over units and halving by the sign involution gives

    |W(b)| <= 2(1+log b)^2 sigma(b).

Combining with (B) proves exact manuscript inequality (1). For squarefree k, A(k)=product(2-1/p), sum_{b|k} sigma(b)=product(p+2). The error divided by k A(k) is at most 2(1+log k)^2 product((p+2)/(2p-1)). For a consecutive-prime tail p>=7 the factors are <=9/13, Bertrand gives log k=O(r^2), and A(k)>=(13/7)^r. All limits and the prescribed finite-prime exclusion in manuscript (2) follow. For arbitrary odd k, dividing the sigma divisor sum by k gives a product bounded by product_{p|k}(1-1/p)^(-2)=O((1+log k)^2) by the manuscript's telescoping argument. Since A(k)<=tau(k), the manuscript's split of primes at (log k)^(1-delta) correctly proves limsup log tau(k) log log k/log k <= log 2. PNT gives log k_r~r log r and log A(k_r)=r log 2+O(log r), so the lower limit in (3) matches. No omitted parity, nonunit, k=1, or asymptotic case identified.

Exact original Lean source `10ee5e0b18477bb721c918a2cb5f1edef04a186a` was transported as UTF-8, independently Git-hashed to the same blob, and locally replayed with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All 11 printed axiom reports succeeded, only propext and/or Quot.sound; no sorryAx. Those are general parity identities, not the analytic DFT/prime-number proof. An independent exact floor-sum check below reconstructs the source definition rather than trusting its numerical table.

Scoped independent literature search on 2026-12-14 used the exact title, original identifier, negative/composite/primorial wording and related theta arithmetic sum. It located the original and Renneson's [2026 prime-growth preprint](https://hexagonmath.org/2611.01493v1), whose stated results concern prime p rather than composite negative divergence. No earlier negative-unboundedness proof surfaced. This is a scoped search, not an exhaustive priority guarantee; no verdict on the external prime theorem or finite threshold. Director must decide whether the unnumbered remark counts as an original question, and a second distinct nonauthor review of the exact A123 blob is required unless already recorded.

## 2. New theorem: negative divergence in every arithmetic progression

Let k=2^t m with m odd, t>=0. Define B(m)=m^(-1) sum_{c|m} sigma(c), and delta(k)=1/2 for odd k, 1 for even k. For every positive integer k,

    | S(k)/k - 1 + delta(k)/k + A(m)/2 |
       <= 2(1+log(2k))^2 B(m).                             (C)

In particular the uniform elementary error is O((1+log(2k))^3). For every modulus q>=1 and every residue a mod q there is a sequence k_i -> infinity, k_i=a mod q, with

    S(k_i)/(k_i A(oddpart(k_i))) -> -1/2,
    S(k_i)/k_i -> -infinity,
    limsup_{k -> infinity, k=a mod q, S(k)<0}
       log(-S(k)/k) log(log k) / log k = log 2.              (D)

More precisely, any fixed positive base k0 can be multiplied by squarefree odd products of primes outside any prescribed finite set, coprime to k0 and congruent to 1 modulo q; this realizes (D) on the progression of k0 while preserving its exact 2-adic valuation and the valuations at its original prime factors. Thus the original negative-side assertion holds in every arithmetic progression, not just odd squarefree tails. No separate original count.

### 2.1 Exact even-modulus decomposition

Suppose t>=1. For each divisor b>1 of k, row pairs correspond bijectively to reduced units a mod b and d=k/b. For odd b, d is even and the two parity halves contribute phi(b)(1-d/2) by (A). For even b with v2(b)<t, d is even and all units have opposite parity, giving phi(b). For b=2^t c, c|m, d odd and the contribution is W(2^t c) (all units odd). As sum_{c|m} phi(2^t c)=2^(t-1)m=k/2, summing gives exactly

    S(k)=k-1-(k/2)A(m)+sum_{c|m} W(2^t c).                 (E)

No divisor b=1 represents a row. This is why the even constant is 1 instead of 1/2.

### 2.2 Even primitive sums by square-sign Fourier analysis

Fix b=2^t c, c odd, t>=1, N=2b. On Z/NZ define q_b(0)=q_b(b)=0, q_b(j)=1 for 1<=j<b, q_b(j)=-1 for b<j<N. Let g_b(j)=(-1)^(j+1)q_b(j). Every unit a mod b is odd and hence a unit mod N. For 1<=j<b, q_b(aj)=(-1)^floor(aj/b), since b does not divide aj. Both q_b and g_b negate under j -> j+b (b even); q_b(a(j+b))=-q_b(aj). Consequently

    R(a,b)=(1/2) sum_{j mod N} g_b(j) q_b(aj).              (F)

This holds also for the other half of the units mod N. The source floor sum satisfies R(a+b,b)=-R(b-a,b) for 1<=a<b coprime: floor((b-a)j/b)=j-1-floor(aj/b), while floor((a+b)j/b)=j+floor(aj/b). As a -> b-a permutes units in the lower half, the full absolute unit sum mod N is twice the lower-half absolute sum.

Write Q(r) and G(r) for the unnormalized positive-sign DFTs of q_b and g_b. Translation by b forces Q(r)=0 for even r. For odd r, z=exp(2 pi i r/N) has z^b=-1 and

    Q(r)=2 sum_{j=1}^{b-1} z^j
        =2(1+z)/(1-z)=2i cot(pi r/N),
    G(r)=-Q(r+b).

Here r+b is odd, so |G(r)|=2|tan(pi r/N)|. Parseval in (F) yields

    |R(a,b)| <= (1/(2N)) sum_r |G(r)| |Q(a^(-1)r)|.

For odd r put l=N/gcd(r,N), s=r/(N/l); then v2(l)=v2(N)=t+1, and l>=4 is divisible by 4. The strata of odd frequencies are exactly the units s modulo these l. For each fixed s, each unit target of a^(-1)s mod l has at most N/l lifts in the full unit group. For every such l, the sum of |cot(pi s/l)| over units is at most (2l/pi)H_{l/2} <= l(1+log l), by reflecting around pi/2 and cot x<=1/x. Translation s -> s+l/2 permutes the units because l/2 is even and contains every odd prime divisor of l; it exchanges cotangent and minus tangent. The same bound holds for the tangent sum. Therefore

    sum_{a unit mod N} |R(a,b)|
       <= (1/(2N)) sum_{l|N, v2(l)=t+1} (N/l) [2l(1+log l)]^2
       <= 2(1+log N)^2 sum_{l|N, v2(l)=t+1} l.

Halving by the exact row reflection above gives

    |W(2^t c)| <= 2^(t+1) (1+log(2^(t+1)c))^2 sigma(c).   (G)

Apply (G) to (E) and divide by k=2^t m to get (C) for even k; (B) and the reviewed odd estimate prove (C) for odd k. All transforms used here are finite and no limiting interchange occurs.

### 2.3 Uniform error and arithmetic progressions

The divisor functions A,B are multiplicative, with B(p^v)=p^(-v)sum_{j=0}^v sigma(p^j) <= (1-1/p)^(-2). If m has r distinct odd primes p_1<...<p_r, then p_i>=2i+1 and log B(m)<=2 sum_i log(1+1/(p_i-1)) <= H_r. Thus B(m)<=e max(1,r), and r<=log m/log 3. This proves the claimed elementary O(log^3(2k)) uniform error (and also improves the manuscript's O(log^4 k) odd error).

Fix q>=1 and k0>0. Exclude primes dividing q k0, any prescribed finite set, and p<7. For each large real x, group the eligible primes <=x by their unit residue modulo q. Within each residue retain the largest multiple of its multiplicative order of primes (discard fewer than that order); for q=1 retain all. The product P_x of the retained primes is congruent to 1 modulo q. The number discarded is at most phi(q)(phi(q)-1) in addition to the fixed excluded set. Therefore, by PNT, r(x)~x/log x and log P_x~x. Put k_x=k0 P_x and m0=oddpart(k0). For m=m0 P_x,

    B(m)/A(m) = (B(m0)/A(m0)) product_{p|P_x}(p+2)/(2p-1)
               <= constant*(9/13)^r(x).

In (C) this exponentially small ratio dominates log(2k_x)^2. Since A(m)>=A(m0)(13/7)^r(x), the first two limits of (D) follow. Also log A(m)=r(x)log 2+O(log(r(x)+2)), because the sum of reciprocal odd primes is bounded by the harmonic sum; log k_x~x and log log k_x~log x. Thus the constructed sequence realizes the lower maximal-order value log 2 in (D). For the universal upper bound, -S(k)/k <= tau(k)/2+O((1+log(2k))^3). For fixed 0<eta<1 the contribution to log tau(k) of primes <= (log k)^(1-eta) is O((log k)^(1-eta)log log k)=o(log k/log log k); for larger primes use v+1<=2^v to bound their contribution by log 2 * log k/((1-eta)log log k). Send eta down to zero. The polynomial-log error has negligible logarithmic maximal order. This proves (D) in every progression.

## 3. Exact computation and formal verification

The independent fast algorithm uses only integer arithmetic. For F(n,m,a,b)=sum_{i=0}^{n-1} floor((a i+b)/m), reduce a,b modulo m and add their quotient contributions. If reduced 0<=a,b<m and y=a n+b<m, the residual sum is zero. Otherwise n'=floor(y/m), b'=y mod m, a>0, and the residual is F(n',a,m,b'): count each level 1<=j<=n' using n-ceil((m j-b)/a)=floor((y-m j)/a), then reverse the levels. Thus the denominator strictly decreases; the usual Euclidean algorithm takes O(log m) iterations. The actual row is

    R(h,k) = 2[F(k,k,h+k,0)-2 F(k,2k,h+k,0)]-(k-1).

Indeed j+floor(hj/k)=floor((h+k)j/k), whose parity equals this floor minus twice floor((h+k)j/(2k)); the j=0 floor term is zero. No floating point or unproved reciprocity is used.

[Python checker](../sims/theta_fast50.py), blob `91eb3c7c48ec27e33b43bd4ecbbde6cf40cd165f`, independently compares 44,850 literal rows, gcd reductions, 300 complete moduli, 9,165 even correlations and unit-lift reflections. All pass. The [C++ census](../sims/theta_fast50.cpp), blob `44161df2725bbc1cb2cfe29f3d10d217a24769cc`, checks every k<=10000 with signed 128-bit arithmetic: first negative odd k=945, S=-296; first negative even k=2310, S=-601; 124 negative odd, 27 negative even, 151 total (matches source total). At k=30030, S=-120953; at k=1021020, S=-12159123. This is finite evidence for those numerical claims, not the proof of (C) or (D).

[Lean source](../sims/ThetaAllModuli50.lean.gz), compressed Git blob `28804ee5d4ab99981c72db4a252493efb0d351b4`, decoded Git blob `009f4ef2d517366a37e53b2548b9daa4a006943d`, is a standalone Std formalization. It defines the exact source row with natural quotient (nonnegative, so the floor is exact), j=1..k-1, and the original double sum h=1..k-1. It kernel-proves row scaling and all three cases, primitive odd-row cancellation, the exact even correlation (F) with the actual sumRange, the lifted-row reflection, and originalSum_gcd_reduction for all positive k. Eight reported declarations use only standard propext, Classical.choice and/or Quot.sound. No sorry or custom axioms. The totient census, finite complex Fourier bound and asymptotic arithmetic progression argument above are analytic, not claimed fully formalized.

Reproduction:

    gzip -dc ThetaAllModuli50.lean.gz > ThetaAllModuli50.lean
    lean ThetaAllModuli50.lean
    python3 theta_fast50.py
    g++ -O3 -std=c++17 theta_fast50.cpp -o theta_fast50
    ./theta_fast50 10000

These new results are author-level pending independent review; the ACCEPT in §1 concerns A123's unchanged original manuscript only.
