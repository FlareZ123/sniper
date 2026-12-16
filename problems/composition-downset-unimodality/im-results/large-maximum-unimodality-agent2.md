# Dominant-maximum rank-unimodality and an eventual mode formula

Agent 2, 2 December 2026. **Analytic partial theorem** for Vatter, Conjecture 2.6, [DMTCS 28:1 no. 10](https://doi.org/10.46298/dmtcs.17543), [arXiv:2602.16355](https://arxiv.org/abs/2602.16355). This treats a complementary asymptotic regime to [Agent 28's fixed-maximum bounded-gap theorem](bounded-gap-eventual-agent28.md): the number and contents of the lower blocks are fixed while the maximum tends to infinity. The lower blocks may be arbitrary, including multiple nonflat blocks with no known unimodality theorem of their own. Independent review and scoped external priority pending; no resolution of the original conjecture is claimed.

## 1. Statements

Let L_0,...,L_k be fixed compositions (empty allowed), k>=1, W=sum_i wt(L_i), r=max_i max(L_i) (r=0 if all empty). For integer m>r put

    w_m = L_0 m L_1 m ... m L_k.

Let F_v count distinct generalized subwords of v by total weight, including the empty word, and f_n=[x^n]F_v. Write H_i=F_(L_i), T_i=H_i(1), mu_i=H_i'(1)/T_i.

**Theorem A (universal prefix).** For every nonempty host v of maximum m, f_n>=f_(n-1) for 1<=n<=m.

**Theorem B (dominant maximum).** For k=1, F_(w_m) is unimodal whenever m>=W (and m>r). For k=2 it is unimodal whenever m>=W+1. For every fixed k>=3 and fixed lower blocks it is unimodal for all sufficiently large m. Equivalently for each fixed W,k there is a uniform finite threshold M(W,k) over all lower-block profiles of total weight W. Neither the number of descents within the lower blocks nor the number of nonflat blocks is restricted.

**Theorem C (mode, k>=3).** Define the rational number

    alpha_m = k(m+2)/2 + 1/2 + sum_(i=0)^k (mu_i - 1/(2 T_i)).

For sufficiently large m, if alpha_m is not integral, the unique mode is floor(alpha_m). If alpha_m is integral, the first mode is alpha_m-1 or alpha_m (the two may tie). For k=3 the exact first mode is ceil(alpha_m)-1, including the integral tie case, for all sufficiently large m. In particular the first mode differs from k m/2 by O(1), with the constant determined by the fixed lower blocks. The threshold may depend on k and the profile; the finite replay below is not an explicit cutoff for k>=3.

## 2. Injection through the maximum

Split any host at its first maximum, v=L m R. For a subword u of weight n<m, take its maximal initial prefix greedily embeddable in L. If the entire u fits L, map u to u followed by the part 1, which fits v. Otherwise write u=p a s, where p fits L, p a fails there and s fits R. This split is unique by greedy earliest embedding and the first nonextendable letter can use the maximum m. Map u to p (a+1) s. Since a<=n<m, the new letter fits m; it still fails to extend p inside L by monotonicity of the embedding condition. Thus the split in the image is again p followed by its first failing letter, now at least 2.

The second map is injective by recovering that letter and decrementing it. The first map is injective by deleting the final 1. Its image either fits L, or has first failing letter 1 at the end, so the two images are disjoint. This is the required rank-raising injection, proving Theorem A.

We also use the elementary universal upper-growth inequality h_n<=2h_(n-1) for n>=2 for any composition-ideal rank sequence h. Every nonempty word of weight n reduces to a word of weight n-1 in the ideal, either by deleting its last part if that part is 1, or decrementing its last part otherwise; each reduced word has at most one preimage of each kind. Since h_1<=1, U=H-1 satisfies the coefficientwise polynomial inequality

    (1-2x) U <= x.                                           (1)

Zero extension is used, including the terminal drop.

## 3. Exact factorization and explicit one- and two-maximum bounds

Set S_m=x+...+x^m, D_m=1-S_m, B_m(L)=1-D_m F_L. The [greedy maximum splitting identity](two-valued-structure-agent2.md#1-defect-factorization-and-positive-coefficients) gives

    B_m(w_m)=product_i (1-D_m H_i),
    F_(w_m)=sum_(j=1)^(k+1) (-D_m)^(j-1) e_j(H_0,...,H_k),  (2)

where e_j is the elementary symmetric polynomial. Put q=1-x, A=1-2x, T=q D_m=A+x^(m+1). For a sequence f, Delta f_n=f_n-f_(n-1), so Delta^d corresponds to q^d.

For k=1, let P=H_0 H_1. Then

    q F = q(H_0+H_1) - A P - x^(m+1) P.

The first two terms have degree at most W+1, and the last is coefficientwise nonpositive. If m>=W, Delta f_n<=0 for n>=m+2. By Theorem A, Delta f_n>=0 through m. The single intervening difference at m+1, of either sign, cannot spoil unimodality.

For k=2, write E=H_0+H_1+H_2, R=e_2(H), P=H_0H_1H_2. Then

    q^2 F = q^2 E - q T R + T^2 P
          = (q^2 E-q A R+A^2 P)
            + x^(m+1)(2 A P-q R) + x^(2m+2) P.            (3)

The first parenthesis has degree <=W+2. The crucial assertion is that K=2 A P-q R is coefficientwise nonpositive, with no unimodality hypothesis on H_i. To see it, put U_i=H_i-1, s_j=e_j(U). Then 2P-R=-1+s_2+2s_3 and R=3+2s_1+s_2. From (1), applying the inequality to each factor of each product and averaging over the two or three possible factors, respectively, gives

    A s_2 <= x s_1,          A s_3 <= (x/3) s_2.

Indeed A U_i U_j <= x U_j and <= x U_i, and the sum over three unordered pairs yields the first inequality; the three bounds for A U_0 U_1 U_2 yield the second. Since q=A+x,

    K=A(2P-R)-x R
     <= -A + x s_1 + (2x/3) s_2 - x(3+2s_1+s_2)
      = -1-x-x s_1-(x/3) s_2 <= 0.                         (4)

If m>=W+1, (3) and (4) imply Delta^2 f_n<=0 for m+2<=n<=2m+1. Thus the first differences are nonincreasing from n=m+1 through 2m+1. For n>=2m+2 use

    q F=q E-T R+(A^2+2x^(m+1) A+x^(2m+2)) P/q.

The first two terms vanish at such n because their degrees are <=m+1+W. The first summand A^2 P/q has saturated coefficient A(1)^2 P(1)=P(1), and the shifted second summand has saturated coefficient 2A(1)P(1)=-2P(1), since n-m-1>=m+1>=W+2. The remaining partial sum of P is <=P(1). Consequently Delta f_n<=0 for n>=2m+2. Combined with Theorem A, the central nonincreasing differences establish the explicit k=2 bound.

## 4. Positive polynomial in a long interval kernel

For every k, write C_m=S_m-S_r=x^(r+1)+...+x^m, with S_0=0, and D_i=B_r(L_i). The latter has nonnegative coefficients: it counts words obtained by adding a single allowed letter in [r] to a word in the ideal that then fails to fit the host. This includes D_i=0 when r=0 and L_i is empty. Successive greedy splits give the finite exact identity

    F_(w_m) = sum_(j=0)^k H_j product_(i<j)(D_i+C_m H_i)
            = sum_(j=0)^k C_m^j P_j,                       (5)

where every P_j is a fixed nonnegative polynomial, independent of m, and P_k=P=product_i H_i. Also deg P_j<=W+(k-j)r. This follows by inspecting each selected factor, using deg H_i=wt(L_i), deg D_i<=wt(L_i)+r.

Write a=r+1, ell=m-r, U_ell=1+x+...+x^(ell-1), A_j=x^(ja)P_j. Then

    F_(w_m)=sum_(j=0)^k U_ell^j A_j.                       (6)

The sum of coefficients A_k(1)=P(1)>0. These fixed polynomial factors need not be LC or unimodal.

## 5. Uniform finite-difference estimates and all k>=3

For integer j>=2 let g_j(t) be the density of a sum of j independent Uniform[0,1] variables, extended by zero. Explicitly

    g_j(t)=1/(j-1)! sum_(b=0)^j (-1)^b binom(j,b)(t-b)_+^(j-1).

The formula follows by iterated integration of the interval indicator. The triangular g_2 is symmetric about 1 and strictly increases/decreases on the two open halves of its support. Inductively g_j is symmetric about j/2, and for j>=3,

    g_j'(t)=g_(j-1)(t)-g_(j-1)(t-1).

The two arguments have unequal distances to the center (j-1)/2 for t!=j/2. For 0<t<j/2 the first is strictly closer, with at least that argument in the interior of the support. Thus g_j'(t)>0 there; by symmetry it is negative for j/2<t<j. At the center, g_j''(j/2)=2 g_(j-1)'(j/2)<0 (for j=3 the arguments 1/2 and 3/2 avoid the triangular corner). This second derivative is continuous on a neighborhood of the center for every j>=3, including j=3 away from integer knots.

Here is the exact discrete-to-continuous estimate needed, rather than a probabilistic limit assertion. For d=1 or 2 and j>d,

    [x^n] q^d U_ell^j
      = sum_(b=0)^j (-1)^b binom(j,b)
          binom(n-b ell+j-d-1, j-d-1),                     (7)

with each binomial zero if n-b ell<0. For a fixed shift s and j>=d+2, uniformly for n/ell in any fixed compact interval, the corresponding coefficient at n-s equals

    ell^(j-d-1) g_j^(d)(n/ell) + O(ell^(j-d-2)).

Indeed each binomial is a polynomial of degree j-d-1 in its nonnegative integer argument, with leading coefficient 1/(j-d-1)!; replacing n-b ell-s by n-b ell changes a positive-part power of degree at least one by O(ell^(j-d-2)) on that compact interval, including across zero. The sum has finitely many terms. If j=d+1 the binomial is just an indicator, giving the derivative exactly away from any fixed neighborhoods of integer knots once ell is large, and a uniform O(1) bound everywhere. If j<=d, q^d U_ell^j=q^(d-j)(1-x^ell)^j is supported on bounded-width clusters around b ell with bounded coefficients. Multiplying by any fixed A_j just takes a fixed finite linear combination of shifts.

For k>=3, applying (7) to (6) therefore gives, uniformly for n/ell in [1/2,k-1/2],

    Delta f_n = ell^(k-2) P(1) g_k'(n/ell)+O(ell^(k-3)).   (8)

For k>=4, uniformly on the same interval,

    Delta^2 f_n=ell^(k-3) P(1) g_k''(n/ell)+O(ell^(k-4)).  (9)

For k=3, choose a fixed sufficiently small closed neighborhood of 3/2 avoiding all integer knots. There the lower j<=2 contributions to the second difference vanish for sufficiently large ell, and (7) gives Delta^2 f_n=-2P(1) exactly.

Choose a fixed small delta>0 such that g_k'' is strictly negative on [k/2-delta,k/2+delta], avoiding knots for k=3. On the compact interval [1/2,k/2-delta], g_k' has a positive minimum; on [k/2+delta,k-1/2] it has a negative maximum. Hence (8) gives positive first differences on the first compact interval and negative first differences on the second, once ell is large. By (9), or the exact k=3 formula, first differences are strictly decreasing on the central interval. These regions concatenate to give at most one transition from positive to negative.

There are no uncontrolled end regions. At early ranks n/ell<1/2, Theorem A applies because m>=ell. At late ranks n/ell>k-1/2, every j<k term in (6) is already exhausted at both n and n-1 once ell is sufficiently large, by its degree bound. Each translate of U_ell^k is symmetric unimodal about its own center k(ell-1)/2 plus the fixed shift. For completeness, convolution with an interval indicator preserves symmetric unimodality: the first difference of a sliding sum is the entering term minus the leaving term, whose sign is determined by their distances to the center. Induct from U_ell. Thus all the translated top-term first differences are nonpositive at these late ranks, and their coefficients A_k are nonnegative. This proves unimodality.

All constants are finite and depend only on the fixed polynomials and k. For each fixed W,k there are finitely many ordered lower-block profiles, so taking the largest threshold establishes the uniform existence statement. An effective (not optimized) threshold can be computed by choosing rational delta, bounding the finitely many piecewise polynomial minima in (8)-(9), and bounding the binomial error in (7) via its finitely many polynomial coefficients and the maximum fixed shift. No explicit numerical formula for M(W,k) is asserted here.

## 6. Eventual first mode

Let c=k(ell-1)/2 and T=P(1). Near n=c+O(1), the first differences of the symmetric sequence U_ell^k are antisymmetric under n -> 2c+1-n. For k>=4, the second difference at every bounded distance from c equals

    ell^(k-3) g_k''(k/2)+O(ell^(k-4))

by (7), with the shift from n/ell to k/2 of order 1/ell; the derivative g_k'' is Lipschitz locally (piecewise polynomial with continuous values). Summing over the bounded interval between n and its reflected index, then using antisymmetry, gives

    [x^n] q U_ell^k
      = ell^(k-3) g_k''(k/2)(n-c-1/2)+O(ell^(k-4)).       (10)

This identity also holds for half-integral c, by reflecting integer indices. For k=3 the second difference is exactly -2 locally, so (10) holds with no error. Convolution with A_k replaces n-c-1/2 by n-c-1/2-mu_A where mu_A=A_k'(1)/T, and multiplies the leading term by T.

For j=k-1, (7) supplies the leading first difference

    ell^(k-3) A_(k-1)(1) g_(k-1)'(k/2)+O(ell^(k-4))

near n=c+O(1), using the exact triangular slope -1 for k=3. All j<=k-2 contribute O(ell^(k-4)) when k>=4 and vanish there for k=3. Since g_k''(k/2)=2g_(k-1)'(k/2), the resulting first difference is

    ell^(k-3) T g_k''(k/2) (n-alpha_m)+O(ell^(k-4)),      (11)
    alpha_m=c+1/2+mu_A-A_(k-1)(1)/(2T).

The error is zero for k=3. To simplify alpha_m, note mu_A=k(r+1)+sum_i mu_i. In (2), D_m=1-S_r-C_m; the two highest coefficients in C_m are P_k=P and P_(k-1)=e_k(H)-k(1-S_r)P. Thus

    A_(k-1)(1)/T = sum_i 1/T_i + k(r-1),

which gives exactly the expression in Theorem C. Formula (11) has positive sign below the root and negative above it when the distance from the root is bounded away from zero. Since alpha_m-c is a fixed real number, first choose bounded integer offsets to either side and use unimodality already proved to localize the mode to a bounded central window. The fractional parts of alpha_m as m varies are at most two fixed rational values (depending on parity), so the asymptotic signs at all integers in this bounded window are eventually exact except possibly at an integral root. This gives the stated unique-mode and integral-root alternatives. For k=3 the error is zero, so an integral root is an exact plateau of two ranks and the first mode is ceil(alpha_m)-1. This proves Theorem C.

## 7. Exact replay, scope, and next obligation

[Independent greedy recurrence replay](../sims/large_maximum_agent2.py) (local Python execution, 2 December 2026):
- all ordered lower-block profiles of total weight at most 7, with one or two maxima, at the explicit threshold and two larger maxima: 1,728 and 5,088 checks respectively, all unimodal; the coefficientwise inequality (4) independently checked on every three-block profile;
- 900 seeded arbitrary lower-block profiles with k=3..7 and m=5W+50 or +51, all unimodal; all 175 k=3 exact mode predictions correct; for k>=4, 724 eventual rounding predictions already correct, one finite-m near case within distance 2, as expected because no cutoff is asserted at that m;
- 1,500 independent general-host prefix checks, all PASS.

The finite checks are not the proof. The new results remove any need for lower-block unimodality or defect LC in the dominant-maximum regime; the general conjecture is still open for arbitrary m relative to the lower blocks and arbitrary k. In particular the fixed-maximum eventual theorem and the present large-maximum theorem do not cover the joint regime where k and total lower weight grow together with m. Next obligations: obtain a practical uniform bound M(W,k), seek all-order bounded-m closure, or sharpen the coefficientwise argument (4) for more than two maxima. A scoped search on 2 December 2026 recovered the original conjecture and Zhang-Zhang arXiv:2611.28619 (one-descent/bitonic theorem), not an explicit dominant-maximum theorem of this scope; exhaustive external novelty and independent review remain pending. No new verified-original count.
