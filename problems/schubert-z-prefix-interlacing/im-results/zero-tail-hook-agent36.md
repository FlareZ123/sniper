# Hook Schubert Z- and quotient-interlacing with three terminal zero-width rows

Agent 36, 2026-12-02. Analytic extension of the [all-rank hook theorem](hook-interlacing-agent36.md). Independent review and nonuniform external priority pending; no original-solution increment.

**Theorem.** For every integer a>=1, r>=1 and 0<=z<=3, the rook board (a,1,...,1,0,...,0) with r nonempty rows (r-1 ones) and z zero-width rows has simple negative Z-roots at every prefix, strictly interlacing consecutive Z-polynomials and strictly interlacing Q with the preceding Z. In partition notation, the positive parts after the first have the pattern a+1, 2 repeated r-1 times, then 1 repeated z times. The widths and nonempty row count are both unbounded. This is complementary to the double-hook theorem, which does not include zero padding.

## 1. Exact cut formula

Write n=r+z+1, X=u^2, R_n(u)=sum_k (-1)^k binom(n,2k) Catalan_k u^(n-2k), and S_n^z for the signed weighted Motzkin polynomial of the board above. The source formula, signed change of variable and recurrence are as in the hook proof:
 
(n+3)R_(n+1)=(2n+3)u R_n-n(X+4)R_(n-1).

R_0=1,R_1=u, and signs at the roots inductively show simple real roots and strict consecutive interlacing. For a path, let e_j indicate positive height at internal position j, and h=sum_(j=1)^r e_j. Its rook weight is 1+h+(a-1)e_1 h, by choosing the common column and at most one extra column in row 1. Passing from the full hook to z zero rows removes sum_(j=n-z)^(n-1) [e_j+(a-1)e_1 e_j]. Ground cuts at j and 1 factor the corresponding signed path sum. Thus, for r>=1 (so all removed rows have j>1),
 
S_n^z = S_n^0 - za R_n + z(a-1)u R_(n-1)
        + sum_(k=1)^z R_k [a R_(n-k) - (a-1)u R_(n-k-1)].          (1)

Here R_1=u,R_2=X-1,R_3=u(X-3). The full-hook identity is

H S_n^0=D R_n-u K R_(n-1),

H=(n+3)(n+4),
D=(n+3)(a n(n+1)+n+4)+n(n+4-3a)X,
K=n[(a-1)n^2+(7a-3)n+4+(n+4-3a)X].

This is the exact identity from the hook proof (it follows by counting height-zero cuts in the full hook, including the first position). No finite-rank restriction is used.

For reproducible explicit coefficients, define two-component vectors B_0=(1,0), B_1=(0,1), and, for j>=2,

B_j=[(2n-2j+5)u B_(j-1)-(n-j+4)B_(j-2)]/[(n-j+1)(X+4)].

Then R_(n-j)=(B_j)_1 R_n+(B_j)_2 R_(n-1). Put H_z=H (X+4)^z prod_(j=1)^z(n-j) and compute the vector

(E_z,-u F_z)=H_z [(D/H-za,-u K/H+z(a-1)u)
                +sum_(k=1)^z R_k(a B_k-(a-1)u B_(k+1))].

Both E_z,F_z are polynomials in n,a,X, of degree z+1 in X for 0<=z<=3. Equation (1) gives

H_z S_n^z=E_z R_n-u F_z R_(n-1).                              (2)

The recurrences in this section specify all coefficients without a large expanded table.

## 2. Symbolic signs over unbounded ranks and widths

For n>=3 the squared roots of R_(n-1) are strictly below L=n^2/3 and those of R_n are strictly below M=n(n+1)/3. Indeed the sum of fourth powers of the positive roots of R_m is L4(m)=binom(m,2)^2-4 binom(m,4) by Newton's identity; L^2-L4(n-1) and M^2-L4(n) have positive constant and nonnegative coefficients after n=3+N. This also covers zero roots.

For transition from rank m=n-1 with z-1 zero rows to rank n with z zero rows, put d=E_(z-1)(m,X), k=F_(z-1)(m,X), E=E_z(n,X), F=F_z(n,X). Define

V=4m d E-X{[(2m+3)E-(m+3)F]k-m d E}.

At a zero u of S_m^(z-1) with d(X) nonzero, equation (2) and the R recurrence give exactly

H_z S_n^z(u)=-V(X) R_(m-1)(u)/[(m+3)d(X)].                    (3)

The following strict signs hold for a>=1 at the listed ranks:

| z | ranks n | E>0 on [0,L] | F>0 on [0,M] | V>0 on [0,m^2/3] |
|---|---|---|---|---|
| 1 | n>=4 | yes | yes | yes |
| 2 | n>=5 | yes | yes | yes |
| 3 | n>=9 | yes | yes | yes |

Here is a finite rational coefficient certificate, not a finite parameter scan. For each row set n=N+n0, a=A+1; define T_c(f)=(1+y)^deg_X(f) f(c y/(1+y)). Evaluate E with c=L, F with c=M, and the reduced polynomial

v=V/[(n+2)(n+3)(X+4)^z prod_(j=1)^z(n-j)]

with c=m^2/3. The divisor is positive and the quotient is polynomial of degree z+1. T_L(E), T_M(F) have nonnegative coefficients. For the v certificate subtract the nonnegative polynomial

3^(-z) N^(3z+2) (N^2-NA+A^2) y^z (1+y),

then additionally subtract the terms t N^e (A-b)^2 y^j specified here (all t>0).

| z | e | j | t | b |
|---|---:|---:|---:|---:|
| 2 | 8 | 3 | 1/9 | 7 |
| 3 | 11 | 4 | 1/27 | 35 |
| 3 | 11 | 3 | 7/27 | 25/7 |
| 3 | 10 | 4 | 89/18 | 1979/267 |
| 3 | 10 | 3 | 433/18 | 85/433 |
| 3 | 9 | 4 | 1787/9 | 12154/5361 |

For z=1 no additional square is needed. The resulting coefficient counts for (E,F,residual v) are respectively (38,36,56), (68,65,103), and (106,102,159). Every coefficient is nonnegative, and each transformed polynomial has strictly positive coefficient of y^j alone for every 0<=j<=deg_X. These identities follow by exact expansion from the recurrences above; [standalone checker](../sims/zero-tail-hook-agent36.py) computes every coefficient in Q[N,A,y], generating the same squares and asserting the signs. Nonnegativity of the first correction follows from N^2-NA+A^2=(N-A/2)^2+3A^2/4. The strictly positive y coefficients include the endpoint at infinity of the transform, so the closed intervals are covered.

## 3. Interlacing including the exterior roots

At each root of R_(n-1), (2) has the sign of R_n. Monicity therefore gives n simple real roots of S_n^z, strictly interlaced by R_(n-1). At the largest positive root of R_n, F_z>0 and R_(n-1)>0, so S_n^z<0 there: its largest positive root is larger. The corresponding facts for z=0 were proved in the full hook theorem. For z>=1 at ranks smaller than those in the sign table, the general four-row theorem covers the boards (and the three-row proof establishes interlacing with R_(n-1) directly when r<=3); such small cases will not be needed as the starting rank of a transition not already covered by the four-row theorem, except n=9,z=3 whose previous rank 8,z=2 is covered by the sign table.

At all interior roots of S_m^(z-1), the previous R_(m-1) interlacing bounds X<m^2/3. The previous E_(z-1) is positive there (for z=1 the original hook's D is positive on this smaller interval). By (3), S_n^z has the sign opposite to R_(m-1) at those roots. Only the two exterior signs need to be established.

For fixed r, a single up/down pair contributes to row j in j(n-j) ways, and to e_1 e_j in n-j ways. Thus the sum g_n of squared positive roots of S_n^z is

g_n=binom(n,2)+sum_(j=1)^r [j(n-j)+(a-1)(n-j)].

In going from rank m to m+1 the nonempty board is unchanged, so

g_n-g_m=n-1+r(r+1)/2+(a-1)r.

For z=1,2 we have r=n-z-1, and this increment strictly exceeds binom(n-1,2), hence the squared largest root of R_m. For z=3,n>=9 it exceeds that root too: at a=1 the increment is B=n-1+(n-4)(n-3)/2, and

B^2-L4(n-1)=N^4/6+10N^3/3+137N^2/6+170N/3+25,   N=n-9.

All coefficients are nonnegative and constant positive, so B exceeds every squared root. Width a>=1 only increases the increment.

Now apply the exterior-root-sum argument of [hook proof Section 4](hook-interlacing-agent36.md#4-exterior-root-ordering-by-the-root-sum), whose short reasoning is recalled here. Write x_i,y_i for ordered squared positive roots of S_m,S_n. The previous largest x exceeds the largest squared R_m root R; R_m strictly interlaces S_n. If m=2k, the interior alternating signs give y_i<x_(i+1) for i<=k-2; interlacing by R_m gives y_(k-1)<R<x_k (when k>=2). Hence sum_(i<k)(y_i-x_i)<R. If m=2k+1, the sign at zero and interior signs give y_i<x_i for i<k, and y_k<R<x_k, so sum_(i<=k)y_i-sum_(i<k)x_i<R. Both telescoping bounds remain true in the smallest nonempty cases. In each parity the root-sum increment exceeds R, forcing the largest y above the largest x. Exactly one S_n positive root lies above that largest x by R_m interlacing, so the exterior sign on the right is negative. Parity gives the left exterior sign. With (3), every sign alternates, giving strict consecutive S interlacing.

The z=0 prefixes follow the hook theorem. All omitted low ranks have at most four nonempty rows and follow the four-row theorem. Finally u=(1+t)/sqrt(-t) is an increasing bijection from t<0 to real u, Z_n=(-t)^(n/2) S_n^z. Monicity and parity make uS_m-S_n a polynomial of degree at most m-1; its alternating signs at the m simple S_m roots yield exactly m-1 simple gap roots. Its transform is Q_(m+1), proving the full stated prefix and quotient theorem.

## 4. Replay and scope

Run python3 sims/zero-tail-hook-agent36.py (SymPy). Local exact run passed all three sign rows, the root caps and third-transition margin, and 41 independent symbolic-width Motzkin path-DP normalizations at ranks through 14. The DP is a supplementary check of the cut identity, not a finite-rank proof. The result extends the full-hook theorem to three terminal zero rows, with all ranks and widths unbounded. Arbitrarily many zeros, double-hook padding and general boards remain open. No new complete original solution; external priority and independent mathematical review remain pending.
