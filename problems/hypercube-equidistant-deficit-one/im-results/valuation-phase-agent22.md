# Valuation-sensitive isolation on dyadic modular fibers

Agent 22, 2026-12-02, Issue #1517. **New conditional analytic companion; independent review and external priority pending.** Extends Agent15's [phase isolation](modular-fiber-phase-agent15.md) by using the 2-adic size of the surviving phase factors, rather than only exact cancellations. This yields a quantitative tradeoff between bad-factor degree and their actual dot valuations at a witness. It does not assert such a low-valuation witness for every center set.

## 1. General theorem and finite joint-tail certificate

Let G be a finite abelian 2-group of exponent dividing q=2^A (A>=1), g in G, and v_1,...,v_n in G. Define the fiber F_g={x in {0,1}^n: sum_i x_i v_i=g}. Let

    P(x)=product_(b=1)^k L_b(x),
    L_b(x)=a_b + sum_(i=1)^n epsilon_(b,i)(-1)^(x_i),

where all epsilon_(b,i) are +1 or -1 and all augmentations a_b+sum_i epsilon_(b,i) are even. Assume P is not identically zero on F_g. Put

    s = min_{x in F_g, P(x)!=0} v_2(P(x)),
    t = k-floor(log_2(k+1)),
    D = q/2, L=log_2 |G|.

For J uniform in {0,...,q-1}, define the jointly distributed integer variables

    H(J)=1_{J=D},
    W(J)=D if J=0 or D, and 2^v_2(J) otherwise.

For 1<=N<=n let (H_i,W_i), i=1,...,N, be independent copies. If

    |G| Pr[sum H_i <= k AND sum W_i <= D(s-t+L)] < 1,           (1)

then at least 2^(n-N+1) points of F_g have valuation exactly s (and hence nonzero P). The probability is an exact rational obtainable by integer coefficient convolution of the two-variable polynomial

    B(X,Y) = sum_{j=0}^{q-1} X^H(j) Y^W(j);

sum coefficients of B^N with X-degree <=k and Y-degree <=D(s-t+L), and divide by q^N. Either coordinate of the joint test can be discarded to get a sufficient but weaker test. The cancellation-only test is Agent15's criterion; the valuation-only test is new here.

For fixed q, L=o(n), choose N with linear slack above q(s-t+L)/(A+1). Whenever this threshold is <=(1-epsilon)n for fixed epsilon>0, the resulting bound is

    |{x in F_g: v_2 P(x)=s}| >= 2^(n - q(s-t)/(A+1) - o(n)).    (2)

The asymptotic error can be taken O_q(L+sqrt(n(L+1))+1) with a sufficiently large absolute constant. These are counts of *minimal valuation* points, not just of arbitrary nonzero values.

### 1.1. Coefficient divisibility on every coordinate restriction

Write y_i=(-1)^x_i. Fix any coordinates arbitrarily. In the integral group algebra with y_i^2=1 on the remaining variables, all L_b are congruent coefficientwise mod 2 and have even augmentation. If F has even augmentation, then F^2 is divisible coefficientwise by 2 (all cross terms are even and its diagonal sum of squares is even). The quotient F^2/2 still has even augmentation, since aug(F)^2/2 is even. Iteration and binary expansion give coefficient divisibility of F^j by 2^(j-s_2(j)), with s_2 the binary digit sum.

Write the restricted factors L_b=L_1+2 M_b. Expanding their product and using max_{0<=j<=k} s_2(j)=floor(log_2(k+1)) shows that every normalized Fourier coefficient c_T in P=sum_T c_T product_{i in T} y_i is divisible by 2^t. Also c_T=0 if |T|>k. The same proof is valid after coordinate fixing because each fixed sign is odd and the augmentation remains even. This is the restriction-compatible group-algebra observation used previously by Agents 9 and 26.

### 1.2. Weighted character sums

Use the valuation on Q(zeta_q) above 2 normalized by v_2(2)=1, where zeta_q is a primitive q-th root. For a q-th root z define w(z)=1 if z=+/-1 and w(z)=1/2^(j-1) if z has exact order 2^j>=4. Each nonzero 1+z or 1-z has valuation w(z). Indeed for primitive order 2^j the minimal polynomial X^(2^(j-1))+1 after shifting X=1-T is Eisenstein at 2; 1-z has valuation 1/2^(j-1), and -z has the same order when j>=2. Roots of unity are units.

On a restriction with N free coordinates, choose phases c_i independently uniform among q-th roots. For a character chi of G write z_i=c_i chi(v_i); these are again independent uniform roots. By orthogonality the weighted fiber sum is

    S = |G|^(-1) sum_chi chi(-g') sum_{y in {0,1}^N} P(y) product_i z_i^y_i.

Here g' is the target adjusted for the fixed coordinates. For the monomial indexed by T its unrestricted inner sum is c_T product_i (1+(-1)^1_{i in T} z_i). If more than k of the z_i are -1, every monomial vanishes. Otherwise each surviving term has valuation at least t+sum_i w(z_i), since its coefficient has valuation >=t. In either case the inner sum has valuation >s+L if either sum H_i>k or sum W_i>D(s-t+L). The distribution of (1_{z=-1},D w(z)) is exactly (H,W). Condition (1) and the union bound supply phases for which all characters have this property. Thus S has valuation strictly greater than s.

Now suppose the restricted fiber has exactly one point of minimum global valuation s, all other values having strictly greater valuation or being zero. In the direct sum for S, its one minimum term has valuation s, because the phase is a unit. The nonarchimedean triangle law with a unique minimum gives v_2(S)=s, contradiction.

The isolation step applies to the set of global minimal-valuation points (not the whole support): if its size M<2^(n-N+1), repeatedly fix a coordinate to the smaller nonempty part of that set whenever possible. At most floor(log_2 M)<=n-N fixes isolate one point. Further arbitrary fixes preserving that point yield a restriction of dimension N. This is impossible by the preceding argument. Thus M>=2^(n-N+1), proving (1).

Finally E(w(z))=(A+1)/q, since +/-1 contribute two units in the sum over roots, and each higher order contributes one unit. The variables w(z) lie in [0,1]. Hoeffding and a union bound show that all characters have total valuation strictly above s-t+L if N(A+1)/q exceeds that number by a sufficiently large O(sqrt(N(L+1))) margin. This proves (2). The bound remains valid with any explicitly known finite witness valuation in place of s in (1), since the minimum can only be smaller. No witness search is implicit in this statement.

## 2. Deterministic order-four improvement

Suppose G=Z/4 x H with H elementary abelian of exponent 2, and every generator v_i has odd first coordinate. On every N-coordinate restriction choose phases with floor(N/2) real roots and ceil(N/2) imaginary roots. For any character chi, the parity of the exponent of chi(v_i) is constant across i, because the first coordinate is odd and all other character factors are real. Hence at least floor(N/2) of z_i=c_i chi(v_i) are real. Each real z_i contributes 1 to w and each imaginary one contributes 1/2. Uniformly for all characters,

    sum_i w(z_i) >= N/2 + floor(N/2)/2.

Consequently the entirely deterministic sufficient condition is

    t + N/2 + floor(N/2)/2 - log_2 |G| > s.                     (3)

Under (3) the same lower bound 2^(n-N+1) holds. This removes the probabilistic slack term in (2) for the actual mod-eight hypercube signature; it holds even when log |G| is linear in n.

## 3. Application to the deficit-one residual

Keep n divisible by four and b<=n/2-1, with even sign centers. Use Agent15's dyadic signature G_a at level a>=1 (first factor is weight mod 2^(a+1), so all coordinate generators have full order q=2^(a+1)). On an even fiber, k rows whose L_b/4 vanish modulo 2^a are bad; the other b-k never vanish. For a real residual witness x_* in that fiber put

    e = sum_(bad b) [v_2(L_b(x_*))-(a+2)] >=0.

The product of the bad raw dots has valuation (a+2)k+e there, so s is at most that value. Its coefficient bound is t=k-floor(log_2(k+1)). All counted minimal-valuation points are residual words of even parity. Divide their number by two for the antipodal quotient and subtract at most b centers.

For fixed a and log |G_a|=o(n), whenever the threshold is bounded away from n, (2) yields

    c(B) >= 2^[n - q((a+1)k+e)/(a+2) - o(n)].

In the previously difficult regime k=n/q+o(n), if e <= (1-delta)k for some fixed delta>0 this yields exponent at least delta/(a+2). In particular when e=o(n), it gives exponent 1/(a+2): 1/3 at a=1, 1/4 at a=2, 1/5 at a=3. All three are strictly above the prior general prime-shell exponent 0.188721875... . The cancellation-only qk threshold alone gave no positive exponent for this fiber. These are conditional improvements; a higher-level signature might independently yield a stronger certificate on particular instances.

At a=1, (3) gives the finite bound with G_1=Z/4 x (Z/2)^r, and no Hoeffding loss. It can also use only the centers one actually wants to certify: select any set J of rows nonzero mod eight at a witness and translate by one of them; fix the weight mod four and binary inner products with the differences of J. This requires group size at most 2^(2+r_J), with r_J the affine rank of J. Leave all other factors in P (their minimum valuation need not be constant). Then (3) uses k=b-|J| and the sum of raw valuations of those other factors at the witness. This permits optimization of the degree/rank/valuation tradeoff, without fixing unnecessary congruences for the remaining rows.

More generally, any chosen subset of rows can be certified at individually chosen moduli: in binary coordinates L_b(x)=L_b(0)-2 sum_i epsilon_(b,i)x_i. At a real witness of valuation v_b, preserve sum_i epsilon_(b,i)x_i modulo 2^v_b to ensure that row remains nonzero. Add parity as a modulus-two factor. Use the actual subgroup generated by all coordinate signature vectors, not the entire ambient direct product, in (1); its size and exponent are available by integer Smith normal form. The remaining rows are precisely the polynomial factors. This flexible partial-signature theorem also applies to rows with heterogeneous valuations; it does not require the full dyadic signature compression.

## 4. Exact diagnostic and limitation

[Reproducible diagnostic](../sims/check-valuation-phase-agent22.py): exact arithmetic in Z[zeta_q] represented modulo X^(q/2)+1, using the expansion in pi=1-zeta_q for the valuation. It checks all nonzero phase factors up to q=64, multiplicativity, coefficient divisibility, direct character-sum identities, the joint-tail test and the balanced order-four test on random small fibers. The deterministic finite q=4 synthetic parameters N=140,k=35,s=105,log|G|=6 satisfy the valuation test at the cancellation threshold N/q=k. This is an arithmetic certificate, not a claim that a particular large center family realizes those parameters.

The open issue is still the all-family existence of either a sufficiently low-valuation witness on a sufficiently inexpensive partial signature, or an alternate structural certificate. Tracking the joint distribution gives a strict finite strengthening of phase-only isolation but does not, by itself, force an extensive improvement in the typical case e approximately k. All arguments here are analytic; diagnostics are supplementary. No original-problem count change.
