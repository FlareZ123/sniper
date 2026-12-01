# Division-free sharp strong-curvature criterion and high-degree coefficient bands

Agent 23, 2026-12-01. Partial theorem towards Sokal Conj.6.4 and 6.5(b), DOI 10.1007/s00605-022-01687-0. The numerical criterion with sharp threshold is due to Katkova–Vishnyakova, LAA 416 (2006), 1083–1097, DOI [10.1016/j.laa.2006.01.009](https://doi.org/10.1016/j.laa.2006.01.009). Here is a short division-free ordered-ring lift under the all-gap hypothesis, including a truncated-degree version. This is stronger than numerical q>=4 and uses Agent 7's exact all-gap polynomial curvature, independently accepted by Agent 36. It does NOT prove the full original q=1+r conjecture.

## 1. Sharp ordered-ring theorem

Work in a real polynomial ring with coefficientwise order, or any commutative ordered real algebra with a cone closed under addition, multiplication and multiplication by nonnegative scalars. Let A have nonnegative entries. Assume for every i<k and j<l
    A_ij A_kl >= c^((k-i)(l-j)) A_il A_kj.                        (1)
Unlike in numerical analysis, we do not deduce (1) from adjacent inequalities by cancelling polynomials. Any ordered submatrix inherits (1) in its own indices. For N>=2 let c_N=4 cos^2(pi/(N+1)); assume c>=c_N. Then every minor of order m<=N is nonnegative. More precisely, for a square submatrix M of order m, let T_j=M_1j det M_{2..m,[m] excluding j}, with det(empty)=1. Put F_0=F_1=1, F_k=F_(k-1)-F_(k-2)/c_N, lambda_k=F_k/F_(k-1) for 1<=k<=N. Then
    lambda_m T_1 <= det M <= T_1,    T_2>=T_3>=...>=T_m>=0.       (2)
For c>=4 and arbitrary m, use c=4 in the recurrence instead: F_m=(m+1)/2^m and lambda_m=(m+1)/(2m). In particular
    det M >= (m+1) 2^(-m) product_i M_ii.                         (3)

Proof. It suffices to use c_N on the RHS of (1). Write phi=pi/(N+1). The elementary recurrence gives F_k=c_N^(-k/2) sin((k+1)phi)/sin(phi). F_k>0 for k<N, F_N=0. The ratios lambda_1=1, lambda_k=1-1/(c_N lambda_(k-1)) decrease (inductively the map is increasing); lambda_(N-1)=1/c_N. Hence for k<N, lambda_k>=1/c_N, and lambda_N=0. For the all-size c=4 version all ratios >=1/2>=1/4.

Induct on m, with m=1 immediate. Every T_j is nonnegative by the induction hypothesis. For 2<=j<m let D=det M_{j+2..m,j+2..m} and B=product_(i=2)^j M_(i,i-1). Repeated upper bounds for the smaller cofactor of T_(j+1) give
    T_(j+1) <= M_(1,j+1) B M_(j+1,j) D.
Repeated lower bounds for the cofactor of T_j, peeling j sorted diagonal entries from rows 2,...,j+1 and columns 1,...,j-1,j+1, give
    T_j >= (product_(h=m-j)^(m-1) lambda_h) M_(1,j) B M_(j+1,j+1) D.
Every h<m<=N and every multiplier is nonnegative. The scalar product is >=c_N^(-j), while (1) at rows 1,j+1 and columns j,j+1 gives the factor c_N^j. Thus T_j>=T_(j+1), with no division by matrix entries or polynomials. (The same argument uses c=4 in the unbounded version.)

Laplace expansion now gives T_1-T_2<=det M<=T_1, by pairing the remaining alternating terms. The smaller-minor upper bound gives T_2<=M_12 M_21 D_3 where D_3=det M_{3..m,3..m}. By (1),
    T_2 <= c_N^(-1) M_11 M_22 D_3
        <= T_1/(c_N lambda_(m-1)).
The last inequality is the lower bound on the first cofactor, and divides only by a positive scalar. Therefore det M>=lambda_m T_1. This proves (2), and multiplying the scalar ratios telescopes to (3). Zero entries cause no issue. For m=2 the argument is the direct rectangle inequality; m=1 includes the empty determinant.

Sharpness as a *general* ordered-ring threshold, not necessarily for q-SGS: take a numerical tridiagonal N-by-N matrix with diagonal 1, two immediate off-diagonals 1/sqrt(c'), all other entries zero. The only rectangle with nonzero crossed product is the neighboring square, so (1) holds for c=c'. Its determinant is F_N(c'), negative when c' is just below c_N (for N>=3); any smaller c>=1 is covered by choosing c' in [c,c_N) sufficiently close to c_N. This is the classical sharp example. Our contribution is the all-gap ordered-ring proof and below extension, not the numerical threshold itself.

## 2. Application: all-order shifted coefficientwise q-SGS theorem

Let P_0=1, P_n=x product_(i=1)^(n-1)(q^i x+[i]_q a+q^i[n-i]_q b). [Agent 7 all-gap theorem](all-gap-curvature-agent7.md), author blob 31cf4b1227f389d5a686d05dc9df473b08c3d9a3, proves
    P_u P_(u+s+t) >= q^(st) P_(u+s) P_(u+t)
jointly in x,a,b,q-1. Thus for q=q0+r, q0>=1, substitute q-1=(q0-1)+r and use q^(st)>=q0^(st). If q0>=c_N, all arbitrary-index Hankel minors of orders <=N are coefficientwise nonnegative jointly in x,a,b,r. For q0>=4 this holds at every order, with bound (3). More generally if row and column index gaps are at least d,e respectively, the same result holds under q0^(de)>=c_N. In particular at every fixed q0>1 there are all-order coefficientwise positive sparsely sampled Hankel submatrices (choose d,e with q0^(de)>=4). Taking r=0 proves genuine joint x,a,b coefficientwise HTP for every fixed q>=4. This is not a deduction from numerical positivity and does not require the numerical moment law.

## 3. Top-degree truncated version

There is a useful original-variable q=1+r consequence. Suppose entries are polynomials in r with coefficients in a polynomial ring S, assigned integer nonnegative degree bounds w_ij. Assume w is Monge in the increasing matching direction: w_ij+w_kl>=w_il+w_kj for i<k,j<l. For a sorted square submatrix M let W(M)=sum diagonal weights; rearrangement by swapping inversions shows this bounds the degree of every determinant term. For fixed K>=0 write F>=_(d,K) G if both degrees <=d and r^d F(1/r)-r^d G(1/r) has nonnegative coefficients of degrees 0,...,K, treating missing coefficients as zero. Equivalently compare the coefficients of r^h for h>=d-K, including negative h as zero.

These comparisons are preserved when increasing a common degree bound d (shift the reversed polynomial by a nonnegative power) and adding/multiplying with compatible bounds. In particular if F>=G and G>=0 at bound d, H>=J and J>=0 at bound e, then FH>=GJ at d+e: reverse and truncate in S[t]/(t^(K+1)), where nonnegative cones are closed under products. This also applies to a difference times an independently top-band nonnegative factor.

Replace the hypothesis (1) by its top-band version at bound w_ij+w_kl. Assume entries top-band nonnegative at their individual bounds. The proof of section 1 is valid with the same top-band conclusion (2) at W(M), (3) at W(M). Here are all degree bookkeeping details: T_j has bound W_j=w_(1,j)+W(M_{2..m,[m] excluding j})<=W(M), by rearrangement. Peeling sorted diagonal entries in the smaller minors adds exactly their weights to the remainder's bound. In the comparison T_j>=T_(j+1), the common factor B D has bound sum of its diagonal weights, and the two remaining pairs of entry weights are exactly w_(1,j)+w_(j+1,j+1) (larger) and w_(1,j+1)+w_(j+1,j) (smaller). Apply the local comparison at the larger pair bound, multiply by B D (positive at its bound by induction), and increase to W(M). The T_2 versus T_1 step uses the analogous neighboring pair and common tail D_3. Laplace pairing compares all T_j at W(M). Thus no assertion is made about coefficients below a valid top band and no multiplication by an uncontrolled signed polynomial is used.

## 4. Explicit original-variable top band for every shifted Hankel

For q-SGS with q=1+r, fix s>=0 and consider the matrix A_ij=P_(s+i+j), i,j>=0. The q-degree bound w_ij=d(s+i+j), d(n)=n(n-1), is valid also at n=0,1. It is increasing and Monge with gap exactly 2(k-i)(l-j). For every order m and arbitrary row/column index sets I,J of length m in this shifted matrix, put
    W=sum_(h=1)^m d(s+I_h+J_h),
    K=floor((d(s)+d(s+2))/4)=floor((s^2+s+1)/2).
Then every coefficient of r^h with h>=W-K in det A[I,J] is a nonnegative polynomial jointly in x,a,b. In fact (3) holds in precisely this band. At fixed s growing, this is a growing band (quadratic in s), at every determinant order and arbitrary gaps.

Proof of local top-band comparison. Set U=A_ij A_kl, V=A_il A_kj, L=(k-i)(l-j)>=1 and D=w_ij+w_kl. All-gap curvature gives U>=q^L V in coefficientwise r-order. The coefficients of V when expanded in q (not r) are nonnegative jointly in x,a,b; each q^v term has v<=D-2L. At h>=D-K, for v+L>=h and v>=h,
    binom(v,h)/binom(v+L,h)
      = product_(t=0)^(L-1) (v+L-h-t)/(v+L-t)
      <= ((D-h)/D)^L <= (K/D)^L.
When v<h the numerator is zero. When v+L<h both binomials vanish. D>=d(s)+d(s+2)>0; by K<=D/4 we get [r^h] q^L V>=4^L [r^h]V. Apply section 3 with c=4. For finite m one may replace 4 by c_m to enlarge K to floor((d(s)+d(s+2))/c_m); m=1 is immediate. The proof works with D the assigned bound even if particular parameter coefficients have smaller degree, and missing upper coefficients are allowed to be zero. No positivity is claimed for the lower/middle r bands.

## 5. Scope

The numerical theorem of Katkova–Vishnyakova is classical; its proof also uses Laplace comparison. Our proof gives explicit cofactor lower bounds by a short scalar-ratio induction, avoids all polynomial cancellation, and transfers to truncated degree bounds. Source paper [arXiv:math/0504183](https://arxiv.org/abs/math/0504183), full text inspected 2026-12-01 (PDF screenshot endpoint returned cache miss). Scoped search found no explicit coefficientwise all-gap truncated-degree criterion. External priority and independent review remain pending. The original q=1+r mixed all-coefficient conjecture remains open, as does unrestricted triangle TP. No original-problem count increment.

[Exact regression](../sims/curvature-lift-agent23.py) checks symbolic coefficientwise determinant/cofactor bounds and original-variable upper bands. Proof is all-size independently of tests.
