# Third total-degree band: universal all-gap coefficientwise positivity

Agent 7, 2026-12-01. Partial theorem towards Sokal, Monatshefte Math. 200 (2023), §6.3, Conjecture 6.5(b). This is an all-order theorem at the original shift q=1+r, with an exact finite symbolic certificate (not a finite index cutoff). Independent review and external priority pending.

Use P_n, I, J, S, c=binom(m,2), V and C=1+A+B from [the first two bands](local-origin-bands-agent7.md). Thus y=0, x=1, a=rA, b=rB. Let G(r)=det(P_(i+j)) under this substitution.

**Theorem.** For every order m and every pair of increasing nonnegative integer index lists I,J, [r^(c+2)]G(r) is a polynomial with nonnegative coefficients in A,B. Equivalently, every coefficient of total degree c+2 in (r,a,b), with its uniquely determined x-degree, of the original determinant is nonnegative. Together with the preceding result this proves the first THREE total-degree bands, including arbitrary mixed degree and arbitrary index gaps. Neither the higher bands nor the original joint HTP conjecture is claimed.

**Replay:** run `python3 sims/third-origin-band-agent7.py` from the problem directory with SymPy installed. The script constructs all formulas from rational polynomial operations; no stored fit, floating-point arithmetic, untrusted symbolic oracle, or empirically inferred degree bound is needed. It verifies the complete finite coefficient certificate below. The direct original-factor signed-permutation implementation in check-local-origin-bands-agent7.py is used only for 50 supplemental exact evaluations.

## 1. Uniform determinant reduction

Write L(n)=log P_n (after x=1,a=rA,b=rB,q=1+r). As in the preceding manuscript, L_j(n)=[r^j]L(n) has degree at most j+1 in n and zero constant term. The factor before taking logs is exactly
    (1+A-B)(1+r)^i + B(1+r)^n - A,   i=1,...,n-1.
This permits direct computation of every needed L_j using a five-term log recurrence and the elementary Faulhaber power-sum identity. Explicitly, let f_j(i,n)=(1+A-B)binom(i,j)+B binom(n,j) for j>=1 and f_0=1. The factor's log coefficient is
    l_j=f_j-sum_(k=1)^(j-1)(k/j) l_k f_(j-k).
Then L_j(n)=sum_(i=1)^(n-1) l_j(i,n), using polynomial power sums, with sum i^0=n-1. The formula agrees also at n=0: every term with i^0 contains a positive power of n, and all positive-power Faulhaber sums vanish at n=0. Denote ell_(j,k)=[n^k]L_j(n).

Remove row and column factors P_i P_j. The cross-log kernel exp(L(z+w)-L(z)-L(w)) has coefficient matrix h_uv(r), with val_r h_uv >= max(u,v), by the degree bound in the earlier manuscript. Set r=t^2 and scale z,w by 1/t. Its scaled cross-log is
    C zw + sum_(d>=1) t^d K_d(z,w),
    K_d=sum_(2j-k=d) ell_(j,k) sum_(a=1)^(k-1) binom(k,a) z^a w^(k-a).
Only d<=4 matter below, so j<=5 by k<=j+1. Define G_0(z,w)=1 and
    G_d=(1/d) sum_(j=1)^d j K_j G_(d-j)    (1<=d<=4).
This is precisely the coefficient of t^d in exp(sum t^j K_j). In particular all monomials z^a w^b in G_d satisfy |a-b|<=d, a+b congruent to d mod 2, and a+b<=3d. These follow for each K_j from 2j-k=d and k<=j+1, and persist under products.

After scaling, h_uv(t^2)=t^(u+v) times the coefficient of z^u w^v in exp(C zw) sum_d t^d G_d. Divide this coefficient by C^u/u! in the fraction field Q(A,B). The normalized matrix H=I+sum_(d>=1)t^d H_d has coefficients
    (H_d)_(u,v)=sum_(b-a=v-u) [z^a w^b]G_d (u)_a C^(-a),          (1)
where (u)_a=u(u-1)...(u-a+1). For integer u>=0 this also handles absent exponential coefficients since (u)_a=0 for a>u.

Double Cauchy–Binet expresses the cross-kernel determinant as sum over increasing degree lists U,W of size m. The valuation bound implies that only lists with sums <=c+2 can affect the requested band. The only possible lists are
    U0=(0,1,...,m-1),
    U1=(0,1,...,m-2,m),
    U2=(0,1,...,m-2,m+1),
    U11=(0,1,...,m-3,m-1,m).
The respective excesses e_lambda=sum U_lambda-c are 0,1,2,2. For m>=2 these are distinct valid sets (the initial ranges may be empty). Their alternants divided by the ordinary Vandermonde are 1, u, (u^2+p2)/2, (u^2-p2)/2, where u=sum I and p2=sum i^2; similarly v,q2 for J. These elementary Schur identities also follow by the degree-one and degree-two Pieri rules.

In the finite (m+2)-square matrix H indexed 0,...,m+1, the complements of the four degree lists are
    (m,m+1), (m-1,m+1), (m-1,m), (m-2,m+1).
Jacobi's complementary-minor identity gives
    det H[U_lambda,U_mu] = (-1)^(e_lambda+e_mu) det H * det H^(-1)[U_mu^c,U_lambda^c].
To extract the band, use its coefficient of t^(4-e_lambda-e_mu); call it B_(lambda,mu). The sign follows from the sums of the deleted index lists. The ratio of row factorial factors to those for U0 is respectively 1,1/m,1/(m(m+1)),1/(m(m-1)). Consequently the relative third-band coefficient for the cross-kernel alone (after division by V C^c) is
    A2=sum_(lambda,mu) s_lambda(I) s_mu(J) C^e_lambda f_lambda B_(lambda,mu),       (2)
where f_lambda are the four displayed factorial ratios and s_lambda are the four alternant ratios. This formula requires only inverse entries near the upper border and trace coefficients of order at most four, irrespective of m.

## 2. Exact symbolic trace and border evaluation

Use (1) with abstract symbols ell_(j,k) and X=1/C before substitution. For the finite matrix, the formal identity log det H=tr log H gives
    [t^d]log det H = sum_(l=1)^d ((-1)^(l+1)/l)
                      sum_(d1+...+dl=d, d_i>=1) tr(H_d1 ... H_dl).
Each trace is a sum over closed walks of integer offsets o_i with |o_i|<=d_i, sum o_i=0. Put partial sums s_0=0, s_j=sum_(i<=j)o_i. A starting row k lies in the exact range -min s_j <= k <= m+1-max s_j. Every walk weight from (1) is a polynomial in k,m,X,ell. Sum monomials k^p using
    sum_(k=L)^U k^p = (Bernoulli_(p+1)(U+1)-Bernoulli_(p+1)(L))/(p+1).
For d<=4 the span of a closed walk is at most 2, so the range is valid for every m>=2. Odd trace coefficients vanish by offset parity. Thus if L2,L4 denote the two computed trace coefficients, det H=1+t^2 L2+t^4(L4+L2^2/2)+O(t^5).

For H^(-1), use the Neumann expansion of (I+T)^(-1). At coefficient t^d, enumerate all ordered compositions of d and all permitted offsets between the two prescribed border endpoints. Retain walks staying <=m+1. Lower-bound restrictions can be omitted from this *polynomial expression*: for every actual m>=2, a walk leaving 0,... through a negative index has a first factor with row u>=0, column v<0; every summand of that factor in (1) has a>u and hence vanishes. This explains why the resulting inverse border formula, despite symbolic m, is valid down to m=2. The trace computation has three walks at d=2 and 26 at d=4, and no truncation of relevant walks.

The script computes the two-by-two complementary determinants by ordinary coefficient convolution and multiplies by det H and the sign. Substitution of the exact L_j polynomials from §1, followed by (2), therefore gives an identity for arbitrary m, not a fit to sample orders.

## 3. Restoring row factors and the universal polynomial

Put R=(p2+q2-u-v)/2, p3=sum i^3, q3=sum j^3, and define D,E,F,T as in [the first two bands](local-origin-bands-agent7.md). The relative cross-kernel second-band coefficient is
    A1=c(D-C/2)/C + T F/C^2 - T E^2/C^3 + (m-1)(u+v)E/C + Cuv/m.
The product of removed row and column factors is exp(sum_(n in I union J, with multiplicity)L(n)), so the exact relative correction is
    [r^(c+2)]G/(V C^c)=A2+C R A1+C^2 R^2/2+sum_(n in I,J)L_2(n).       (3)
Set
    Q=m(m^2-1) C^6 (A2+C R A1+C^2 R^2/2+sum L_2(n)).
The calculation is performed in the rational polynomial ring in A,B,m,u,v,p2,p3,q2,q3. Clearing denominators is legitimate: each factorial ratio divides m(m^2-1), and in each degree-list determinant contribution at scaled order d=4-e_lambda-e_mu, any product of G_j monomials has total degree <=3d and exponent imbalance fixed by the row and column sums. Hence the sum of exponents a that contribute X powers is <=(3d+e_lambda-e_mu)/2<=6. Multiplication by C^(6+e_lambda) therefore clears them, and (3)'s remaining terms have smaller denominators.

The exact polynomial Q has 4017 nonzero terms, degree list (8,8,9,2,2,2,1,2,1). Its weighted degree in u,v,p2,p3,q2,q3 with weights (1,1,2,3,2,3) is <=4. This bound also follows from (2) (each s_lambda has degree e_lambda), and (3). It is invariant under exchanging I and J (the script also checks exact symbolic symmetry). For m>=4, c>=6, and the original band equals
    V C^(c-6) Q/[m(m^2-1)].
It suffices to show Q coefficientwise nonnegative for all integer index lists. For m=3 the same identity holds, but we instead prove nonnegativity of Q/C^3 by exact polynomial division.

## 4. Infinite gap domain reduced to a complete finite coefficient certificate

Write i_j=j+sum_(p<=j) d_p with d_p>=0 for j=0,...,m-1; similarly J with gaps e_p. Let delta-u, delta-p2, delta-p3 be the differences of row power sums from the consecutive baseline (m(m-1)/2, m(m-1)(2m-1)/6, m^2(m-1)^2/4), and analogously for column power sums. Substitute these increments into Q. By weighted degree <=4, its polynomial in gap variables has total degree <=4. Thus a gap monomial selects at most four distinct variables, even when the list length is arbitrarily large.

For a nonzero selected gap monomial supported at ranks p on one side, with exponents alpha_p and total d<=k, its coefficient in the increment of the kth power sum is exactly
    (k! / ((k-d)! product_p alpha_p!)) sum_(j=p_max)^(m-1) j^(k-d).
It is zero if d>k or the monomial uses variables of both sides. The increment has zero constant coefficient. This formula is ordinary multinomial expansion of (j+sum_(p<=j)d_p)^k.

A selected monomial across both sides has t<=4 distinct rank positions p_0<...<p_(t-1). At each rank one can select the I gap only, the J gap only, or both. Together with the positive exponent vector of sum <=4 these define finitely many patterns. Transposition symmetry permits retaining the lexicographically smaller of a word and its I/J exchange, with corresponding exponent exchange if the word is fixed. There are exactly 59 patterns. The constant gap monomial is treated separately.

Parametrize all ranks and order by nonnegative integer intervals z_0=p_0, z_j=p_j-p_(j-1)-1 for 1<=j<t, z_t=m-1-p_(t-1). Then m=t+sum z_j. For rank p_r and tail length h=m-p_r, the sums of j^0,j^1,j^2 on that tail are
    h, h(2p_r+h-1)/2, h(6p_r^2+6p_r(h-1)+(h-1)(2h-1))/6.
These are polynomials in the intervals; no enumeration of unbounded indices is required. Multiplying the power-sum increments by 1,2,6 for degrees 1,2,3 and clearing a common positive denominator (288 for Q after this scaling), the script obtains the exact selected gap coefficient in A,B,z variables by sparse integer convolution truncated at the chosen exponent vector. This is simply coefficient extraction in the 24 grouped power-sum monomials of Q.

For m>=4, cover the whole nonnegative integer interval domain by shifts z_j=w_j+b_j, w_j>=0, where b ranges over every weak composition of max(0,4-t) into t+1 parts. Every z with sum z>=4-t dominates at least one such b, so the cover is exact. Each resulting polynomial is checked coefficientwise in A,B and the w variables. All coefficients are nonnegative in every one of the 254 pattern/shift pairs (851220 nonzero coefficients). For the constant gap monomial, substituting m=4+w gives 450 nonnegative nonzero coefficients. These finitely many symbolic identities prove positivity for unbounded m and every admissible gap vector. No interpolation or sampling is used for this conclusion.

For m=3, t<=3 and the intervals are the finitely many weak compositions of 3-t; use the same gap coefficient formula with fixed intervals. For each of the 109 nonconstant cases and the constant case, the exact A,B polynomial divides by C^3 with zero remainder and the quotient has only nonnegative coefficients (2304 nonzero coefficients in total). This proves the exceptional m=3 case without assuming that division by a positive polynomial preserves coefficientwise positivity. The order-two case follows from the independently accepted all-gap curvature theorem, which establishes every coefficient at that order; m=1 is immediate from the product. This completes the theorem.

The earlier direct-check script is independent of the cross-log and gap derivation. Its exact permutation expansion for 50 seeded arbitrary-gap cases (m=2,...,6, auxiliary A,B including negative integers, C nonzero) agrees with (3), testing algebraic transcription. This is supplemental, not the proof.

## 5. Scope and remaining question

The first two bands had a compact analytic formula. The third is a uniform finite symbolic proof whose complexity depends on degree deficit, not on the order or gaps. The same method suggests higher fixed-deficit bands: use degree lists indexed by partitions of size <=d, a finite matrix of size m+d, a d-by-d complementary inverse border, and enumerate gap monomial supports of total degree <=2d. The positivity certificate for each deficit is a separate mathematical obligation; it is not automatically true from this reduction. Full middle-degree positivity at q=1+r and the unrestricted original conjecture remain open. No original-problem count increment. Independent review and external priority pending.
