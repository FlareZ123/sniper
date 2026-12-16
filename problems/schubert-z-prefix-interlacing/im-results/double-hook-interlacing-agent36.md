# All-rank double-hook Schubert Z- and quotient-interlacing

Agent 36, 2026-12-02. Extends the [one-top-row theorem](hook-interlacing-agent36.md). Independent review and nonuniform external priority pending; no verified original-solution increment.

**Theorem.** Fix integers a>=b>=1. Every Schubert rook board (a,b,1,...,1) with n-1 rows, for arbitrary n>=3, and every prefix of this board has simple negative Z-roots. The consecutive Z-polynomials strictly interlace, as does each Q_(n+1)=(Z_(n+1)-(1+t)Z_n)/t with Z_n. Thus lambda_2=a+1, lambda_3=b+1, lambda_j=2 for j>=4, with unrestricted lambda_1>=lambda_2, is an all-rank subclass of the question. The two leading widths are independently unbounded. Zero-width padding after the ones is not included.

## 1. Combinatorial reduction

Use the signed Motzkin representation in the [hook theorem](hook-interlacing-agent36.md#1-signed-motzkin-representation-and-exact-two-polynomial-reduction), with unconstrained R_n(u)=sum_k (-1)^k binom(n,2k) Catalan_k u^(n-2k), signed rook-weighted S_n, and X=u^2. The R recurrence is

(n+3)R_(n+1)=(2n+3)u R_n-n(X+4)R_(n-1).

R_n is monic, parity n, simple real-rooted and strictly interlaced by R_(n-1). The uniform-one-column path sum is F_n=(n+2)R_n+R_(n+2)-uR_(n+1), by first-return decomposition. Put T_n=F_n-R_n (signed sum of the number h of positive-height internal positions).

Write e_i for the indicator of positive height at internal position i. In the double-hook board the number of decreasing-column rook placements compatible with the path is

1+h+(a-1)e_1 h+(b-1)e_2(h-e_1)+C e_1 e_2(h-1),

where C=(b-1)(b-2)/2+(a-b)(b-1). To see this, first allow just the common column 1, giving 1+h. With exactly one extra rook in row 1 there are a-1 possible columns, followed by either no rook or a common-column rook at a later positive row: h choices if e_1=1. With exactly one extra rook in row 2 there are b-1 columns and h-e_1 such choices. With two extra rooks in rows 1 and 2, the strictly decreasing column pairs above column 1 number C=sum_(j=2)^b(a-j), and there are h-1 subsequent-common-column-or-none choices. These cases are disjoint and exhaustive.

Let E_i denote the signed sum of e_i h, E_12 the signed sum of e_1 e_2 h, and J the signed sum of e_1 e_2. Cutting at each prescribed height-zero position factors the path into independently weighted paths; h adds over the factors. A first-position cut contributes a horizontal u. A second-position cut contributes R_2=u^2-1 with T_2=-1. Inclusion-exclusion therefore gives

E_1=T_n-uT_(n-1),
E_2=T_n+R_(n-2)-(X-1)T_(n-2),
E_12=E_2-uT_(n-1)+X T_(n-2),
J=R_n-uR_(n-1)+R_(n-2).

Consequently

S_n=F_n+(a-1)E_1+(b-1)(E_2-J)+C(E_12-J).                 (1)

These identities apply for n>=3 and count all paths, not just paths of a bounded rank.

## 2. Exact two-polynomial coefficients

Set H_n=2(n+3)(n+4)(X+4). Eliminate R_(n-2) and R_(n-3) from (1) by the displayed R recurrence, and eliminate forward shifts in F_j by the same recurrence. Define D_n,K_n through

H_n S_n=D_n(X)R_n-uK_n(X)R_(n-1).                        (2)

The coefficients are quadratic polynomials in X. For explicit formulas set A=a-b, B=b-1 and write D=D0+A D1+B D2+(2AB+B^2)D3, K=K0+A K1+B K2+(2AB+B^2)K3, with

D0=2(X+4)[n(n+1)X+n^3+5n^2+10n+12],
D1=2n(X+4)(n^2+4n+3-3X),
D2=-(15n+24)X^2+(5n^3+30n^2+n-48)X+11n^3+39n^2+10n-24,
D3=-3nX^2+(n^3+4n^2-9n)X+3n^3+7n^2-14n-24;

K0=2n(n+1)(X+4)^2,
K1=2n(X+4)(n^2+7n-3X),
K2=-(15n+24)X^2+(5n^3+45n^2+10n-72)X+2n^3+45n^2+n-12,
K3=-3nX^2+(n^3+7n^2-12n)X+2n^3+13n^2-31n-12.

The associated sign determinant is

V_n=4n D_nD_(n+1)-X{[(2n+3)D_(n+1)-(n+3)K_(n+1)]K_n-nD_nD_(n+1)}.

At any zero u of S_n where D_n(X) is nonzero, (2) and the R recurrence give exactly

H_(n+1) S_(n+1)(u)=-V_n(X)R_(n-1)(u)/[(n+3)D_n(X)].       (3)

## 3. Uniform interior positivity certificate

For n>=3 put L=n^2/3 and M=n(n+1)/3. Every squared R_(n-1)-root is <L and every squared R_n-root is <M. In fact the sum of fourth powers of the positive R_m roots is binom(m,2)^2-4 binom(m,4), by the first two coefficients and Newton's identity. Subtract this expression from the respective squared bounds; both polynomials have strictly positive coefficients on substituting n=3+N. This proves the claimed caps (zero roots are immediate).

For a polynomial f of degree d in X define the exact homogenized interval transform

P(f,c)=(1+y)^d f(c y/(1+y)) at n=N+3, a=A+B+1, b=B+1.

All parameters N,A,B,y are nonnegative. Put v=V_n/[(X+4)(n+3)(n+4)]; direct cancellation gives a degree-three polynomial in X. The following three polynomials have nonnegative rational coefficients, and in each the coefficients of y^i alone (i=0,...,d) are strictly positive:

* P(D,L), 77 nonzero coefficients;
* P(K,M), 75 nonzero coefficients;
* P(v,L)-W, 360 nonzero coefficients, where with U=A(B+1)+(B^2+5B)/2,

W=(4/9)N^7(N-U/2)^2 y^2(1+y)+(14/9)N^6(N-A)^2 y^3+(25/9)N^6(N-B)^2 y^3.

This is an exact finite coefficient certificate for an unbounded parameter cone: substitute the explicit formulas in Section 2, multiply out, and subtract the displayed three squares. The companion [certificate](../sims/double-hook-certificate-agent36.py) constructs D,K independently from (1), performs these rational polynomial operations, and checks every coefficient. Since W>=0 and each transformed polynomial has positive leading y coefficient even at N=A=B=0, we obtain D>0 on [0,L], K>0 on [0,M], and V>0 on [0,L], including the endpoints. No sampling of the widths or ranks enters these deductions.

## 4. Root interlacing

At every zero of R_(n-1), equation (2) gives S_n the sign of R_n. Monicity and strict R-interlacing imply simple real-rootedness of S_n and strict interlacing by R_(n-1). At the largest positive root r_n of R_n, K_n(r_n^2)>0 and R_(n-1)(r_n)>0, so S_n(r_n)<0. Its largest positive root therefore exceeds r_n. Every interior S_n root has X<L, so equation (3) gives the sign opposite to R_(n-1) at all interior roots.

For the two exterior signs, let g_n=-[u^(n-2)]S_n, the sum of the squared positive roots. A single up/down pair in positions p<q contributes h=q-p, e_i=1 exactly for p<=i<q. Summing the rook count gives

g_n=n(n-1)(n+3a+1)/6+(b-1)(n-1)(n-2)+C(n-1)(n-2)/2.

In particular

g_(n+1)-g_n=n(n+2a+1)/2+(2(b-1)+C)(n-1)>binom(n,2)>=r_n^2.

The exterior-root-sum lemma is proved in [Section 4 of the hook theorem](hook-interlacing-agent36.md#4-exterior-root-ordering-by-the-root-sum). Its hypotheses are exactly the signs and inequalities just established: R_(n-1) interlaces S_n, R_n interlaces S_(n+1), the largest S_n root exceeds r_n, the interior determinant gives alternating signs, and the sum increment exceeds r_n^2. For clarity, write x_i and y_i for the increasing squared positive roots of S_n and S_(n+1), respectively. If n=2k, interior signs force y_i<x_(i+1) for i<=k-2; interlacing with R_n gives y_(k-1)<r_n^2<x_k for k>=2. Thus sum_(i<k)(y_i-x_i)<r_n^2. If n=2k+1, the sign at zero and interior signs give y_i<x_i for i<k, and y_k<r_n^2<x_k. Thus sum_(i<=k)y_i-sum_(i<k)x_i<r_n^2. In both cases the sum increment forces the largest y to exceed x_k, so precisely one positive S_(n+1) root exceeds the largest positive S_n root. The exterior sign is therefore negative on the right, and parity determines the left. All signs alternate, proving strict consecutive interlacing.

The base prefixes have S_1=u, S_2=u^2-(1+a), S_3=u[u^2-(3+2a+2b+r_12)], where r_12=sum_(j=1)^b(a-j)>=0, so they strictly interlace. Finally u=(1+t)/sqrt(-t) is an increasing bijection from t<0 to real u; Z_n=(-t)^(n/2)S_n(u). The polynomial uS_n-S_(n+1) has degree at most n-1 and alternating signs at the n S_n roots, hence has exactly n-1 simple roots in the gaps. Its transform is Q_(n+1), giving the conclusion.

## 5. Reproduction and limits

Run python3 sims/double-hook-certificate-agent36.py from this problem's directory (requires SymPy). The exact local run passed the three interval certificates, root caps, g increment, and 28 direct symbolic-a,b Motzkin DP checks at ranks 3..30. The DPs are supplementary normalization checks. The proof itself is symbolic for all ranks and both widths. General boards, arbitrary tails of zeros, and more top-row defects remain open. No original-solution count increment. The uniform fixed-corank comparison is externally known; nonuniform priority remains to be assessed independently.
