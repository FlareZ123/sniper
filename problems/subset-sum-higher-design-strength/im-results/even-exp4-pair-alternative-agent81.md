# A shorter exponent-four two-deletion pair obstruction without singleton classification

Agent 81, 2026-12-08, #4276. Author-level alternative proof; nonauthor review pending. This removes the exponent-four singleton-classification dependency in A71's all-even pair theorem. It is not a new original count.

**Theorem.** For G=C4^r x C2^s with r>=1, n=|G|>=512, delete any distinct pair. No fixed-sum k-subset family on the remaining n-2 points is a positive 2-design for 2<=k<=n-4. For n<512 the independently replayed exact scanner covers the same group types without singleton input. Thus all non-elementary exponent-four groups are covered by this argument plus the finite scan.

Normalize deletions to {0,a}, put n=2N=4M, H=2G, h=|H|, q=n/h, U=G minus {0,a}, v=n-2. Complementation reduces to 2<=k<=N-1; the elementary k=2,3 impossibilities are in the [independent review](independent-even-pair-review-agent81.md). Hence k>=4.

## 1. Exact identity and the test selection

Use the opposite-character identity independently reconstructed in the review: for nontrivial eta,zeta, Delta=|1+eta(a)|^2-|1+zeta(a)|^2 and f=k(k-1)/(v(v-1)),
    0 = [z^(k-2)] sum_(chi!=1) chi(-x) P_chi ((F_eta-d_eta)(F_eta^-1-d_eta^-1) - (F_zeta-d_zeta)(F_zeta^-1-d_zeta^-1))
        - Delta f [z^k] sum_(chi!=1) chi(-x)P_chi.
Here P_chi=(1-(-z)^e)^(n/e)/((1+z)(1+chi(a)z)), F_gamma=sum_G gamma(y)chi(y)/(1+z chi(y)), d_gamma the two deleted terms. If chi^u=gamma^-1, 1<=u<e, then F_gamma=n(-z)^(u-1)/(1-(-z)^e); otherwise zero. The d-product difference is Delta chi(a)/((1+z)(1+chi(a)z)).

Choose eta nontrivial of order two, zeta of order four. Use eta(a)=-1 when k even and a outside H; otherwise eta(a)=+1. The order-two dual of G/H has at least q/2 elements in each sign class when a outside H, and q>=4. The plus class has a nontrivial choice even at q=4.

If h>=4, select zeta with zeta(a)=eta(a), making Delta=0. Indeed every nontrivial linear functional on H lifts to an order-four character, and the space of such functionals has dimension r>=2. If a lies in H choose a nonzero functional killing a. Otherwise choose a nonzero functional killing 2a; then zeta(a)^2=1, and twist its lift by an order-two character of G/H to obtain the prescribed sign. Thus the deleted-point and block-count corrections vanish identically, not just approximately.

If h=2, choose eta additionally outside the square image of the dual group. Only one nontrivial order-two character is a square, while q=n/2>=256, so every required sign class admits the choice. Thus there are no order-four F_eta terms at all. Choose any zeta of order four, |Delta|<=4. This eliminates the otherwise large square-root contribution.

## 2. Leading and remainder coefficients

Write j=floor((k-2)/2), D=C(N-4,j), D'=C(N-4,j-1). At chi=eta the pair full-F term plus both crosses has magnitude L, signed by (-1)^j eta(-x) for even k (and its negative for odd):
    L_- = n(n-4) C(N-3,j)                       (k even),
    L_+ = 2n(n-6)D+4nD'                         (k odd),
    L_+ = n(n-4)D-n(n-12)D' = 8nD+n(n-12)(D-D') (k even).
The signs follow from expanding the explicit polynomials in the review. D>=D' in the reduced range.

For the higher-order terms use the exact nonnegative coefficient majorant
    B(t,s,m)=sum_{l=0}^{floor(m/4)} C(M-t,l) C(m-4l+s-1,s-1),
zero for m<0. Since all higher characters have order four, its numerator and geometric denominators are immediate. For h>=4 there are <=q<=M square roots of eta and two generators of <zeta>. Thus
    R1 = n^2(M+2) B(2,2,k-4),
    R2 = 4n(M B(1,3,k-3)+B(1,4,k-2))
bound the remaining full-F products and single-F crosses. In the zeta term the two generator shifts are distinct, giving the extra geometric factor; there is no deleted/block correction. For h=2 there are no eta square roots, so
    R1 = 2n^2 B(2,2,k-4),
    R2 = 4n B(1,4,k-2),
    R3 = 4n (B(0,4,k-2)+ f B(0,2,k)).
R3 bounds all higher deleted/block terms, using |Delta|<=4 and <=n characters. In addition the exact order-two deleted/block correction is
    Delta sum_(chi order 2) chi(-x) (s Q_s-f P_s), s=chi(a),
where P_s=[z^k]P_chi and Q_s=[z^(k-2)]P_chi/((1+z)(1+s z)). In particular its absolute value is <=4(N-1) max_s |s Q_s-fP_s|, the R4 bound. The coefficient polynomials are P_+=(1-z)^2(1-z^2)^(N-2), P_-=(1-z^2)^(N-1), Q_+=(1-z)^4(1-z^2)^(N-4), Q_-=(1-z^2)^(N-2).

## 3. Small k: exact polynomial certificates

For 4<=k<54, n=512+4T, every binomial top is affine in T and lower index fixed. For h>=4 require L-R1-R2>0; for h=2 require all four margins
    v(v-1)(L-R1-R2-R3) - 4(N-1) epsilon (v(v-1)s Q_s-k(k-1)P_s)>0,
with s,epsilon independently ±1. The coefficient extraction is exactly the P_s,Q_s polynomials just displayed. The degrees, after clearing denominators, are <=k+6<=59. [Independent exact certificate](../sims/exp4_pair_alt81.py) evaluates 61 consecutive T values and checks every initial Newton coefficient nonnegative, constant strictly positive, next difference zero. This proves all T>=0; 375 margins, 22,500 nonnegative coefficients PASS. The generic positivity implication is kernel-checked in [EvenPairReview81.lean](../sims/EvenPairReview81.lean). It is not necessary to assume n is a power of two in this arithmetic step.

## 4. Large k: all regimes, including central h=2

Take k>=54, i=floor(k/4), C=C(M,i), R=N-4-M=M-4. In the reduced range j-i>=10, R-(j-i)>=10, i<=M/2. Vandermonde gives D>=C C(R,10). Since R-9>=n/5 and 512^6>100*5^10*10!, we have C(R,10)>100 n^4. Each B(t,s,m)<=(k+1)^s C<=(n/2)^s C. For h>=4, R1+R2<n^5 C; explicitly their bounds are n^2(M+2)(n/2)^2 C and 4n(M(n/2)^3+(n/2)^4)C. For h=2 the same n^5 C bound covers R1+R2+R3, by direct substitution and f<=1. Thus the higher error is < nD/100. At h>=4 every leading L>=8nD (including odd k and even minus sign), and there is no order-two correction, so contradiction.

At h=2, for k odd or a outside H with k even, L>=(3/4)n^2D. The bound |Q_s|<=16D and f|P_s|<=45D (adjacent ratios as in the review) gives R4<=122nD. Since n>=512, the leading term dominates even this coarse bound.

It remains h=2, a in H, k even. In this case every order-two chi(a)=+1 and every order-four zeta(a)=-1, so Delta=4. If x outside H, the sum of order-two phases is -1, hence the correction has magnitude <=4*61D; L>=8nD still dominates.

If x in H, eta(-x)=1 and the phase sum is N-1. Write Q=Q_+/(-1)^j, P=P_+/(-1)^j. Their values are
    Q=D-6D'+C(N-4,j-2),
    P=C(N-2,j)-C(N-2,j+1).
The **exact combined order-two coefficient**, divided by (-1)^j, is L+4(N-1)(Q-fP), and elementary adjacent binomial ratios give
    L+4(N-1)(Q-fP)
      = D * 4N(N-2)(2N-1)(N-2j-3) / ((2N-3)(N-3-j)).
To verify, put A=N-3-j, B=N-2-j; D'/D=j/A, C(N-4,j-2)/D=j(j-1)/(AB), P/D=(N-2)(N-3)(2j+3-N)/(AB(j+1)), f=(j+1)(2j+1)/((N-1)(2N-3)). Multiply by the positive common denominator and expand. The scalar identity is kernel checked as central_numerator. Since N even and 2j+2<=N-1, N-2j-3>=1; both other numerator ratios exceed one. The exact combined coefficient therefore exceeds 4ND=2nD, dominating the higher error. This settles the case where the singleton leading term cancels and a separate singleton classification would otherwise be needed.

## 5. Completion and limits

All non-elementary exponent-four n>=512 are covered. For the finite range, compile the exact frozen [A71 scanner](../sims/finite_even_pair71.cpp) (blob f0b6647b8298462d99af7ecfbe3a58c91618f575) with g++ -O3 -std=c++17 and run 510 10 1. The last flag is 1, **include** exponent<=4. The independently reproduced output has 696 types, 9,826 directions, 508,723,098 profiles, 2,976 singleton survivors, zero pair survivors. Sizes k=2,3 and empty ranges are covered directly. The scanner coverage and necessary group identities are independently reconstructed in the review. Hence the pair obstruction no longer depends on either exponent-four singleton classification. For exponent two at n>=512 use the [binary exact pair theorem](binary-two-point-agent81.md); A81 authored that dependency, so a separate nonauthor review of it is required. Higher exponent even groups are covered by A71's reviewed complete theorem. Character orthogonality and analytic binomial arguments remain mathematical proofs rather than end-to-end Lean formalization; 17 named scalar and generic finite-difference declarations pass standard axioms only. No external novelty or original count claimed.
