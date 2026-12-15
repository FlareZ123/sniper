# Global opposite-endpoint determinant positivity for the dense four-row family

Agent 3, 2026-12-15, issue #5948. Author-level new partial theorem; independent review and external priority pending. The original FMP Conjecture 6.9 has already been disproved and counted. This resolves the opposite logarithmic endpoint obligation for every compact coupled ratio interval, not the full optimal-cap problem.

## Theorem and consequence

For every real k>2 and t>0, with q=(2,1,1,0),

    D_k(t)=det_{0<=i,j<4} [(k+q_i-q_j)^(t+i-j-1)/Gamma(t+i-j)] > 0.

Reciprocal gamma is understood by its entire extension, in particular at its zeros. This is the determinant in the exact opposite-endpoint scaling of [A123's growing-band theorem](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-growing-endpoint-bands-agent123.md). Its positivity was previously established in a nonquantitative wedge near k=2, with a large-t bound depending on that wedge.

Consequently, conditional on the pinned A123 reversal and bulk-saddle theorems, for every compact I in (2,infinity), bounded candidate phase H-c, and every fixed S>0, all coordinates f_{N-1-j} with 0<=j<=4S log d have the unscaled integer conductor reserve for sufficiently large d, uniformly in k=m/d in I. Indeed H_k(t)=exp(-4kt/(k+b))D_k(t)/(t D_k'(0)) is continuous and strictly positive on I x [0,S], including its removable value 1 at t=0. The coefficient limit and normalization of the pinned manuscript apply. Taking S>T+1 for its [general bulk saddle](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-coupled-phase-sufficiency-agent123.md), all n from the baseline mean mu_d(1) through N-1 have reserve; f_N=0. The distinct unresolved band is between the unconditional linear low-index band and mu_d(1), together with ultra-thin integer resonance. No full coupled cap upper bound is asserted here.

## 1. Exact Schur reduction

Write u=1/k, so 0<u<1/2. Multiplying each entry by Gamma(t) k^(1-t) and row/column factors k^(-i), k^j preserves determinant sign. The normalized matrix has rows

    (1,p,pc,z), (q0,1,a,pc), (q0 e,b,1,p), (w,q0 e,q0,1),

where

    a=t-1, b=1/t, c=(t-2)/(1+u), e=(1-u)/(t+1),
    p=(t-1)(1+u)^(t-2), q0=(1-u)^t/t,
    z=(t-1)(t-2)(t-3)(1+2u)^(t-4),
    w=(1-2u)^(t+2)/(t(t+1)(t+2)).

These identities follow from the finite integer-offset gamma recurrence; they remain valid at t=1,2,3. The central 2x2 determinant is delta=1-ab=1/t. Its Schur complement has diagonal 1-D A, off-diagonal z-U p^2 and w-L q0^2, where A=p q0 and

    D=1+(c-a)(e-b)/delta,
    U=2c-a-b(c-a)^2/delta,
    L=2e-b-a(e-b)^2/delta.

In particular the normalized determinant is T/t with

    T=1-2 D A+Q A^2-z w+L z q0^2+U p^2 w,
    D=(t^2 u^2-t u^2+3tu+t+2)/((t+1)(u+1)),
    U=-(t^2 u^2-t u^2+2tu-t+4)/(u+1)^2,
    L=-(t^2 u^2-t u^2+4tu-t+1)/(t+1)^2,
    Q=D^2-U L=t(2tu-u+3)^2/((t+1)^2(u+1)^2).

The finite checker independently compares this expression to the literal 24-term normalized determinant on 102 exact rational inputs. It also checks the Q identity and interval enclosures there.

## 2. Analytic small-t range

For 0<t<1 and 0<=u<=1/2, D>0, U<0, L<0, Q>0. For U the numerator is between 4-1-1/16 and 4, using 2u<=1 and -1/4<=t(t-1)<0. The numerator of -L is (1-t)(1-tu^2)+4tu>0. The other signs follow directly from the formulas. Here p,z<0, q0>0, w>=0, so A<0. All the terms of T except U p^2 w are nonnegative, and the constant is 1.

We show this last negative term is paid by -z w. The ratio

    p^2/(-z) = (1-t)/((2-t)(3-t)) *
                 (1+2u)^4/(1+u)^4 *
                 ((1+u)^2/(1+2u))^t

is decreasing in t on (0,1). Its log derivative is

    -1/(1-t)+1/(2-t)+1/(3-t)+log((1+u)^2/(1+2u)).

The sum of the first three terms is at most -1/6: its derivative is negative since (2-t)>=2(1-t), (3-t)>=3(1-t). The logarithm is at most log(9/8)<1/8. Thus the ratio is at most (1+2u)^4/[6(1+u)^4]. Since |U|<=4/(1+u)^2,

    |U| p^2/(-z) <= (2/3)(1+2u)^4/(1+u)^6 <= 2048/2187 < 1.

The last function increases on [0,1/2] by its log derivative 8/(1+2u)-6/(1+u)>=0. Therefore -z w+U p^2 w>=0 and T>=1. At t=1, p=z=0, T=1.

## 3. Analytic large-t range via continuous Cauchy-Binet

Define K_s(x)=x_+^(s-1)/Gamma(s) for s>0, interpreted a.e. at zero; K_0 denotes the unit point mass. The beta integral gives K_a*K_b=K_(a+b), for positive a,b (and K_0 acts as identity). We require two elementary determinant sign lemmas, proved here.

**Nested integer powers.** For decreasing (not necessarily distinct) x_0>=...>=x_(n-1) and increasing z_1<...<z_n, the determinant of K_(i+1)(x_i-z_j), rows i=0..n-1, has sign (-1)^(n(n-1)/2) or is zero. It has strict sign if all z_j<min_i x_i. Induct on n. If any z_j>=x_0, the corresponding column is zero, using the step K_1(x)=1 for x>0 and 0 otherwise. Otherwise row zero is all ones. Replace the first n-1 columns by successive differences C_j-C_(j+1) (the triangular column change has determinant 1) and expand along the last column of row zero, giving sign (-1)^(n-1). The remaining differences are integrals over [z_j,z_(j+1)] of K_i(x_i-v). Multilinearity writes the minor as an integral of the corresponding order-(n-1) determinant on ordered variables v, with degrees shifted down by one. Induction supplies the sign, and strictness follows from interior distinct v below min x. This argument also covers repeated x_i.

**Common fractional powers.** For s>n-1 and increasing x_1<...<x_n, z_1<...<z_n, det[K_s(x_i-z_j)]>=0, strictly positive if all z_j<x_1. It is zero if rows coincide. For the proof order the x_i decreasing instead, so the claimed sign becomes (-1)^(n(n-1)/2). The n=1 assertion holds a.e. and strictly for positive arguments. For n>=2, s>1; a column with z>=x_0 is zero. Otherwise divide each column by its positive first entry. The other row functions are g_i(v)=((x_i-v)_+/(x_0-v))^(s-1), with

    -g_i'(v)=(s-1)(x_0-x_i) (x_i-v)_+^(s-2)/(x_0-v)^s   (a.e.).

Here each g_i is absolutely continuous on the compact integration intervals; any singularity at its knot is integrable since s>1. Successive differences and expansion as above give sign (-1)^(n-1), times an integral of order-(n-1) determinants of the common kernel K_(s-1), with positive row and column factors. Now s-1>(n-1)-1, so induction applies. On separated strictly ordered inputs strictness propagates. This proves the common fractional sign lemma without an external total-positivity theorem.

Return to our determinant. Set x_i=k+q_i, y_j=q_j, so min x=k>2=max y. Suppose t>6 and s=t-3>3. The original matrix entries have the convolution representation

    K_(t+i-j)(x_i-y_j) = (K_i * K_s * K_(3-j))(x_i-y_j).

We explain the endpoint point masses explicitly to avoid any distributional determinant manipulation. Use the compact interval [y_3,x_0], with measure mu=Lebesgue+unit atom at x_0 and nu=Lebesgue+unit atom at y_3. Put A_0(z)=1_{z=x_0}; for i>0 put A_i(z)=K_i(x_i-z) on the Lebesgue part and zero at the atom. Put B_3(v)=1_{v=y_3}; for j<3 put B_j(v)=K_(3-j)(v-y_j) on the Lebesgue part and zero at the atom. All kernels are integrable and bounded on this compact interval (s>3). The convolution identity means each matrix entry equals the integral of A_i(z) K_s(z-v) B_j(v) dmu(z) dnu(v). Twice expanding determinants and applying Fubini, or the elementary continuous Cauchy-Binet identity, gives its determinant as

    integral_{z_1<...<z_4, v_1<...<v_4}
      det[A_i(z_l)] det[K_s(z_l-v_h)] det[B_j(v_h)]
      product_l dmu(z_l) product_h dnu(v_h).

There are no factorial factors on the ordered domain: the permutations of each unordered tuple contribute equally; coincident coordinates give zero determinants even at atoms.

The left determinant is zero without z_4=x_0; with that atom, expansion of row zero along its last column has sign -1, and the remaining three nested integer-power rows have sign (-1)^3=-1 by the first lemma. Thus it is nonnegative. The right determinant is zero without v_1=y_3; with that atom expand its last column along the first row, sign -1. In the minor, transpose and reverse both row and column orders, and reflect arguments; the first lemma with knots -y_2>=-y_1>=-y_0 gives sign -1. Hence the right determinant too is nonnegative. The middle determinant is nonnegative by the common fractional lemma at n=4.

Choose z_4=x_0, v_1=y_3 and the other six distinct ordered coordinates in the nonempty interval (max y,min x)=(2,k), with v_2<v_3<v_4<z_1<z_2<z_3. This region has positive product measure (two atoms, six open continuous variables). All three determinants are strictly positive there, by the separated strict versions of the sign lemmas. Therefore D_k(t)>0 for every t>6. The proof does not depend on compactness in k or a near-2 restriction.

## 4. Exact compact rectangle certificate, 1<=t<=6

The remaining parameter box is compact after adjoining u=0 (k=infinity normalization) and u=1/2. The Schur expression is continuous there; the only zero base 1-2u has exponent t+2>=3. The attached [standard-library checker](../sims/OppositeEndpoint3.py) gives a complete, outward-rounded dyadic interval cover. No floating-point arithmetic enters the certificate.

An interval with integer endpoints a,b denotes [a/2^64,b/2^64]. Addition/subtraction are exact, multiplication and reciprocal use all endpoint extrema with outward floor/ceiling, and division is their composition. Log uses range reduction x=2^e v with 1<=v<=2 and the positive atanh expansion

    log v = 2 sum_{j=0}^{31} ((v-1)/(v+1))^(2j+1)/(2j+1) + remainder.

Its remainder is bounded above by 2*(1/3)^65/[65*(1-1/9)]<2^-64, so one upper tick suffices after outward summation. The same formula encloses log 2. Exp at nonnegative arguments is scaled to [0,1/8], summed through degree 24, and squared back, all with outward intervals; the remaining positive series is at most (1/8)^25/[25! (1-1/(8*26))]<2^-64. Negative exponents use reciprocal. General real powers use exp(y log x) for positive bases. If an interval includes zero, monotonicity at its maximum base with the appropriate exponent endpoint bounds x^y, with zero as a valid lower bound; only y>0 is allowed on such boxes.

Starting with the entire rectangle [1,6] x [0,1/2], the checker evaluates the Schur expression directly. If its lower bound is not positive and the box avoids the zero base, it also evaluates first-order interval automatic differentiation (ordinary chain/product/quotient rules and derivative of exp(y log x)). Let m be its dyadic midpoint, h_t,h_u the maximum half-widths and M_t,M_u outward derivative-magnitude bounds. The mean-value lower bound T(m)-h_t M_t-h_u M_u is rigorous for every point of the box. If neither bound is positive, it bisects one coordinate at its exact dyadic midpoint, preserving a closed cover. No box is discarded except with a strictly positive lower bound; recursion has a finite depth assertion and complete stack exhaustion is required.

Local replay, Python 3 standard library:

    Exact Schur/determinant/enclosure checks: 102
    PASS {'split': 3869, 'direct': 36, 'mean_value': 3834}
    maxdepth 18
    minimum certified lower bound = 5093077806223 / 18446744073709551616 > 0

The 3,870 terminal rectangles cover the entire continuous two-parameter domain, not merely sampled input values. This completes the proof on [1,6], and sections 2 and 3 cover the other real t>0. The bounded certificate and analytic determinant argument are not formalized end-to-end in Lean. Independent review should examine the two determinant sign inductions, atom ordering and exact interval primitives. No external novelty or original-solution count is asserted.
