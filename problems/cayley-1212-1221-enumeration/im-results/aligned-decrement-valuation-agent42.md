# Exact aligned prime-adic valuations of the first ordinary sandwich decrement

Agent 42, 2026-12-09, issue #4002. Author-level arithmetic companion; no additional original-solution count. Starting evidence: [exact two-boundary formula](height-single-crossing-agent42.md), blob 952c45fa5f5d8487823a4487dae3ea9308f3f3c2; [prime-power event compression](padic-compression-agent42.md), blob 3dc2182e5769e40d7846c99119e4de3264eec3d2; [edge limit](edge-all-pairs-agent42.md), blob 0d0cc357ed4aea2a6da703b51bdb296ef2f32462. This is a different obstruction from the event residues mod 2 and 4: it computes the exact valuation of the decrement from the common central binomial coefficient, including at the actual sign crossing.

## Statement

Let a,b,h be positive integers, h>=2, s=a+b, c_t=C(2t,t), B=c_a c_b, and use zero for impossible binomial coefficients. The exact first split-dependent ordinary ternary coefficient for the sandwich pattern 1^a 2^h 1^b at length 2s+h is H_h(a,b). Write T_h=c_s-H_h. The previous counting identity gives

    f_i(t)=C(2t-i-1,t-1), g_i(t)=C(2t+i,t),
    T_h(a,b)=sum_{1<=i<h} [f_i(a)(g_i(b)-c_b)+f_i(b)(g_i(a)-c_a)].   (1)

For a prime p, let v=v_p on nonzero rationals (v(0)=+infinity), delta=v_p(2), n=h-1, L=floor(log_p n), q=p^L, and define the positive rational kernel

    R=q^2 sum_{i=1}^n (1/i) sum_{j=1}^i 1/j,
    w=v(R)>=0.                                                    (2)

Put r=min(v(a),v(b)), e=r-L, m=v(s). Assume e>=1. Then

    T_h/B = -(ab/q^2)(R+E),
    v(E)>=D=min(m-L,2e)-delta.                                    (3)

In particular, if D>w then the exact valuation is

    v(T_h)=v(B)+v(a)+v(b)-2L+w.                                    (4)

The condition on the kernel is explicit. With j0=floor(n/q) in {1,...,p-1},

    R == sum_{i=1}^{j0} (1/i) sum_{j=1}^i 1/j (mod p).             (5)

For p=2 this is 1, hence w=0. When (5) vanishes, (3)-(4) still apply with the actual rational w, not just its mod-p test. For example p=5,h=4 gives R=85/36 and w=1.

### Prime-power consequences

Suppose s=p^m, 1<=a<=s/2, b=s-a. Then v(a)=v(b)=r<m. Under the same alignment e>=1 and D>w,

    v(T_h(a,b))=m+r+delta-2L+w.                                  (6)

For dyadic total the assumption D>w is automatic as soon as h<=2^r: e>=1, m-L>=e+1, 2e>=2, delta=1, w=0. Thus at every dyadic total, two distinct splits with different outer valuations r and r' cannot collide whenever h<=2^min(r,r'). For odd p, the analogous conclusion holds whenever both D>w (in particular if (5) is nonzero).

There is also a higher-residue obstruction at a fixed r. Set

    U_s(a)=prod_{j<a}(1-s/j)^2 / prod_{j<2a}(1-2s/j),
    Z_h^s(a)=T_h(a,s-a)/(c_s p^(m+r-2L) R).

Here U_s(a) is a p-adic unit congruent to 1 mod p, and for each 1<=k<=min(D-w,m-r),

    Z_h^s(a) == -(a/p^r) U_s(a) (mod p^k).                         (7)

This uses a reduced unit product: set Q=p^(m-k+1), S=p^(k-1), P_j(z)=prod_{1<=i<=j}(1-z/i), P_0=1. Then

    U_s(a) == P_floor((a-1)/Q)(S)^2 /
               P_floor((2a-1)/Q)(2S) (mod p^k).                  (8)

At p=2 this simplifies to U_s(a)==P_floor((a-1)/Q)(S), since the odd-indexed denominator factors are 1 mod 2^k. In particular U_s(a)==1 (mod 4) for all a<=s/2 when m>=2. Thus two same-r dyadic splits with different odd parts modulo 4 are separated whenever r>=L+2 and m-r>=2. More generally, if two same-r splits have the same coarse indices in (8) (only the first index at p=2), equality of H implies a==c (mod p^(r+k)). If 2k>=m-r+1, no distinct pair inside such a block can collide, since its width Q is at most p^(r+k).

These are unbounded exact arithmetic exclusions, not a census of totals. The previous low-modulus flags can agree even at a genuine crossing: at s=1024, a=128, c=192, the first nonnegative height of H_h(a,s-a)-H_h(c,s-c) is 46. Both prior mod-four flags agree; (6) gives respective decrement valuations 8 and 7, proving non-equality at this height.

## 1. Symmetric product expansion

All congruences below are in the localization of the rationals at p: a number of valuation >=0 is called integral here; a number of valuation 0 is a unit. This avoids any assumption that a nonunit denominator can be inverted modulo p^k. Put X=a/q, Y=b/q and u_j=q/j, all integral, with X,Y divisible by p^e. The condition e>=1 ensures i<=h-1<a,b, so the positive-support factorial ratios are valid.

For each i define U_i=sum_{j<=i}u_j and V_i=sum_{j<k<=i}u_j u_k-sum_{j<=i}u_j^2. Exact factorial division gives

    f_i(a)/c_a = -(X u_i/2) F_i(X),
    F_i(X)=prod_{j<i}(1-Xu_j)/prod_{j<=i}(1-2Xu_j),
    (g_i(a)-c_a)/c_a = X G_i(X),
    G_i(X)=(prod_{j<=i}(1+2Xu_j)/(1+Xu_j)-1)/X.                 (9)

The same formulas apply to Y. All denominators of the products are units. In the first ratio, the sign comes from the one extra negative factor in the denominator of the falling-product expression; the isolated factor 2 is kept explicitly, including at p=2.

Finite expansion of the products, or multiplying both sides by their unit denominators, yields

    F_i(X)=1+X(U_i+u_i)+X^2 A_i,
    G_i(X)=U_i+X V_i+X^2 B_i,                                   (10)

where A_i,B_i are integral (possibly dependent on X). Indeed (1+2z)/(1+z)=1+z-z^2+z^3/(1+z); the quadratic coefficient of the product is the stated V_i. The inverse denominator factors in F_i have expansion 1+2Xu_j modulo X^2, so the linear coefficient is 2U_i-(U_i-u_i).

Substitute (9) in (1). After extracting the common factor -XY/2,

    T_h/B = -(XY/2) sum_{i=1}^n u_i
                 [F_i(X)G_i(Y)+F_i(Y)G_i(X)].

By (10), the expression in brackets is

    2U_i+(X+Y)[(U_i+u_i)U_i+V_i]+E_i,

where every term of E_i has total degree at least two in X,Y with integral coefficients (the remainders in (10) can be treated as integral constants). Consequently v(E_i)>=2e. Also v(X+Y)=m-L. Summation gives a remainder of valuation >=min(m-L,2e); division by 2 loses exactly delta powers at worst. Since R=sum u_i U_i and XY=ab/q^2, this is (3). Non-Archimedean strict inequality when D>w gives (4). The symmetrization is essential: a separately bounded first-order error would lose one more power at the dyadic boundary e=1.

For (5), reduce the finite sum R mod p. Only indices i divisible by q survive in u_i, and among j<=i only multiples of q survive in u_j. Writing i=q I,j=q J gives exactly the sum through j0. This proves w>=0 and all statements about its residue.

## 2. Exact central unit and compression

A factorial identity gives

    B/c_s = C(s,a)^2 / C(2s,2a)
          = (s/a) C(s-1,a-1)^2 / C(2s-1,2a-1)
          = -(s/a) U_s(a).                                      (11)

The final sign is from the odd exponent 2a-1. Since 2a-1<s=p^m, every factor in U_s(a) is a p-adic unit congruent to 1 mod p. Also v(c_s)=delta: for odd p the addition s+s has no carry, while for p=2 it has one. By (11), v(B)=m-r+delta, proving (6) from (4). More precisely, substituting (11) in (3) gives

    T_h/c_s = (s b/q^2) U_s(a)(R+E).
    Z_h^s(a) = (b/p^r) U_s(a)(1+E/R).

When D>w the last factor is a unit congruent to 1 mod p^(D-w); b/p^r=s/p^r-a/p^r is congruent to -a/p^r mod p^(m-r). This proves (7).

For (8), every product factor indexed by j not divisible by Q is congruent to 1 mod p^k, because v(s/j)>=k; deleting it uses only unit multiplication. Indices j=Q J give the reduced products. At p=2, already in the original U_s(a), the even-indexed denominator factors cancel one copy of the numerator, while all odd-indexed denominator factors are 1 mod 2^(m+1). The remaining product reduces to the single P. When m>=2 and k=2, Q=s/2 and floor((a-1)/Q)=0, giving U_s(a)==1 mod 4.

If two same-r splits have equal H, then T and the normalizing denominators in Z agree. If the coarse indices agree, the compressed units are equal and invertible, so (7) forces congruent odd or p-prime parts modulo p^k. The same first index restricts both split values to one interval of width Q, and 2k>=m-r+1 implies Q<=p^(r+k). A nonzero difference inside this interval cannot be divisible by p^(r+k). This proves the claimed block separation.

## 3. Fixed-edge dyadic limit

A separate consequence of the same low-digit expansions concerns the limiting ordinary coefficient Phi_t(h)=lim_{s->infinity} H_h(t,s-t)/c_s, whose exact rational expression was established in the previous edge theorem:

    Phi_t(h)=1-4^(-t) sum_{i=1}^{h-1}
            [(2^i-1)f_i(t)+2^(-i-1)(g_i(t)-c_t)].

Write r=v_2(t), sigma=number of one bits of t, n=h-1, L=floor(log_2 n). If n<2^r, then

    v_2(Phi_t(h)) = sigma+r-L-2t-h.                             (12)

At the next boundary n=2^r, the exact expression is instead

    v_2(Phi_t(h)) = sigma-v_2(t/2^r+1)-2t-h.                    (13)

To prove (12), let N=2^(2t+h) Phi_t(h), an integer. For j<2^r, (9) gives v_2(f_j(t))=sigma+r-1-v_2(j), since c_t has valuation sigma by Kummer. In the ratio g_j(t)/c_t, each factor is 1+t/(t+l), 1<=l<=j. There is a unique l=2^floor(log_2 j) of maximum valuation, and all t+l have the valuation of l. Thus the product minus 1 has exact valuation r-floor(log_2 j): the unique first-order term of minimal valuation cannot cancel, and all higher products have larger valuation. Hence v_2(g_j-c_t)=sigma+r-floor(log_2 j).

In N, the last g term j=n has valuation sigma+r-L; every earlier g term carries an additional factor 2^(h-j-1) and has strictly greater valuation. All f terms are multiplied by 2^h and have strictly greater valuation; so does the initial 2^(2t+h) (use sigma<=t, r<=t-1 for t>=2). This proves (12).

For (13), the last ratio factor at l=2^r has valuation -v_2(t/2^r+1), because its numerator after canceling 2^r is odd and its denominator is even. All earlier factors are units. Subtraction of 1 preserves this negative valuation. For f_n/c_t the factor t/(2n) has valuation -1; the factors at j<n in the numerator and denominator have equal valuations, and 2t-n has the same valuation as n, so the exact formula v_2(f_n)=sigma-1 still holds. Its factor 2^h makes it higher than the last g term. The same unique-minimum argument for N now gives (13), including t=1,h=2.

For t increasing by one, the integer F(t)=2t-sigma(t)-v_2(t) increases by exactly 1+v_2(t): for even t the binary digit sum increases by one and the trailing-zero count resets to zero; for odd t the number of trailing ones equals v_2(t+1), so digit sum plus that valuation increases by one. Therefore at a fixed h, (12) proves distinct limiting coefficients for all t with h<=2^v_2(t). Formula (13) provides exact additional boundary tests, not a claim of monotonicity across that boundary.

## 4. Reproduction and limitations

[Exact Python](../sims/aligned_sandwich_agent42.py) checks (3) directly as a rational error bound against literal binomial decrements, (4) including positive kernel valuations, central units and all allowed reduced residues, the crossing example and exact limiting valuations. Local run PASS: 7,690 error bounds, 6,099 exact valuations (379 with w>0), 1,840 prime-power central units and valuations, 3,346 reduced-residue comparisons, 1,280 edge-limit valuations, 255 edge-order identities. These are diagnostics, not the proof of the unbounded theorem.

[Lean 4.36 core](../sims/SandwichAligned42.lean) kernel-checks five universal integer lemmas: symmetric expansion, factored quadratic remainder, the dyadic linear cancellation, the no-alias short block argument, and strict valuation exponent ordering. All pass with only propext, Classical.choice, Quot.sound. The rational localization, Kummer use, factorial identities and link to the original coefficient are proved in prose, not fully formalized.

The prior ordinary earliest-separator problem remains unresolved for nonaligned intermediate heights and for same-r cross-block pairs not separated by (7)-(8). The fixed-edge boundary formula likewise does not imply full limiting injectivity. This result is author-level, with independent review and external priority still pending; it is not a new Song original count.
