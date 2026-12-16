# All-rank Schubert Z- and quotient-interlacing for hook rook boards

Agent 36, 2026-12-02. Analytic extension in a direction orthogonal to the [four-row theorem](four-row-interlacing-agent36.md). Independent review and external priority pending. The uniform fixed-corank comparison is already proved in arXiv:2609.07636, Theorem 1.2; our target is the nonrectangular hook family, not a new uniform-matroid result.

**Theorem.** For every integer a>=1 and every rank n>=1, consider a Schubert rook board whose widths, for n>=2, are (a,1,...,1), with n-1 rows in total. Equivalently lambda_2=a+1, lambda_3=...=lambda_n=2, with lambda_1>=lambda_2. For all prefixes, Z has simple negative real roots, consecutive Z-polynomials strictly interlace, and Q_(n+1)=(Z_(n+1)-(1+t)Z_n)/t strictly interlaces Z_n and has n-1 simple negative roots. This includes arbitrary first-row width and arbitrarily many nonempty rows. No restriction on a relative to n is needed. The theorem does not cover subsequent zero-width rows after an arbitrary long hook, or general Ferrers boards.

## 1. Signed Motzkin representation and exact two-polynomial reduction

Use the Motzkin/rook formula of Alexandersson, [SymCat](https://www.symmetricfunctions.com/schubertMatroidZ.htm) (source originally checked 2026-12-01; indexed source rechecked 2026-12-02). Let R_n(u)=sum_k (-1)^k binom(n,2k) Catalan_k u^(n-2k), where k runs from 0 to floor(n/2). It is the signed unconstrained Motzkin polynomial. As in the three-row proof, coefficient comparison gives

(n+3)R_(n+1)=(2n+3)u R_n-n(u^2+4)R_(n-1).

R_0=1,R_1=u, and induction at the zeros proves simple real roots and strict consecutive interlacing. Let S_n(u)=u^n Gamma_n(-1/u^2) be the signed rook-weighted polynomial for the hook board, where Z_n(t)=(1+t)^n Gamma_n(t/(1+t)^2). It is monic and has parity n. All expressions at u=0 are polynomial continuations.

For a signed Motzkin path of length n, write h for the number of positive-height internal positions, e for the indicator that the first position is positive. The number of compatible decreasing-column rook placements is

1+h+(a-1)e h.

Indeed the single common column can be used in any of the h rows or left unused; for each of the a-1 extra first-row columns, when e=1, one can also choose any of the h-1 other positive rows or no further rook. This argument counts all placements, since two extra first-row columns cannot both be used.

Let F_n denote S_n for a=1. A ground-height cut at j factors the weight into R_j R_(n-j), so

F_n=n R_n - sum_(j=1)^(n-1) R_j R_(n-j).
  
The Motzkin first-return identity R(z)=1+uzR(z)-z^2 R(z)^2 implies [z^n]R(z)^2=uR_(n+1)-R_(n+2), hence

F_n=(n+2)R_n+R_(n+2)-uR_(n+1).

A path with e=0 starts horizontally and leaves a length n-1 path with the same h. Thus the signed sum of e h is F_n-u F_(n-1)-R_n+uR_(n-1), and for n>=2

S_n=aF_n-(a-1)uF_(n-1)-(a-1)(R_n-uR_(n-1)).

Set X=u^2, H_n=(n+3)(n+4), and define

D_n=(n+3)(a n(n+1)+n+4)+n(n+4-3a)X,
K_n=n[(a-1)n^2+(7a-3)n+4+(n+4-3a)X].

Two forward and one backward substitutions of the R recurrence in the preceding identities give

H_n S_n=D_n R_n-u K_n R_(n-1).                       (1)

These identities are symbolically checked in the companion certificate; no numerical root estimate is used in their derivation.

## 2. Interlacing with R_(n-1), for every a

By parity the squared positive roots of R_m have first elementary symmetric sum binom(m,2) and second elementary symmetric sum 2 binom(m,4). The sum of their squares (fourth powers of the positive roots of R_m) is consequently

L_m=binom(m,2)^2-4 binom(m,4).

For n>=2 define B_n=(n+1)(n+3)/3, C_n=n(n+7)/3. Every squared root of R_(n-1) is <B_n, and every squared root of R_n is <C_n. Indeed

36(B_n^2-L_(n-1))=n^4+26n^3+181n^2-96n+144,
36(C_n^2-L_n)=n(n^3+38n^2+253n-36).

Both are strictly positive for n>=2 (substitute n=2+b and all coefficients are positive). When the set of positive roots is empty, the bound is vacuous; the possible zero root satisfies it as well.

Rewrite D_n=D_n|_(a=1)+(a-1)n[(n+3)(n+1)-3X], where D_n|_(a=1)=n(n+1)X+(n+3)(n^2+2n+4)>0 for X>=0. Hence D_n>0 at all squared roots of R_(n-1), even though D_n need not be positive for arbitrary X. At each zero of R_(n-1), equation (1) gives S_n the sign of R_n. Since R_n is monic and strictly interlaces R_(n-1), signs give n simple real roots of S_n, strictly interlaced by R_(n-1). This works for every a, with no bound on its size.

In addition the largest positive root of S_n strictly exceeds the largest positive root r_n of R_n, for every n>=2. At r_n, K_n>0, because

K_n= n(n+1)(X+4)+(a-1)n[n(n+7)-3X]

and r_n^2<C_n. Since R_(n-1)(r_n)>0 and r_n>0, (1) gives S_n(r_n)<0. Monicity then gives the claimed strict inequality.

## 3. Interior root signs for consecutive S_n

The usual two-polynomial determinant is

V_n=4n D_n D_(n+1)-X{[(2n+3)D_(n+1)-(n+3)K_(n+1)]K_n-n D_n D_(n+1)}.

For D_n(X) nonzero and S_n(u)=0, (1) and the R recurrence give exactly

H_(n+1) S_(n+1)(u)=-V_n(X) R_(n-1)(u)/[(n+3)D_n(X)].       (2)

The crucial new observation is that only the **interior** roots of S_n need this determinant sign, not its exterior pair. By Section 2 all interior squared roots are <B_n, and D_n>0 throughout [0,B_n] (including the endpoint). We prove V_n>0 throughout that interval for every a>=1.

Direct expansion gives V_n=n(n+3)(n+4) v, where v=p0+p1 X+p2 X^2 and

p0=4[a n^2+(a+1)n+4][a n^2+(3a+1)n+2a+5],
p1=n^4+(7-a)n^3+(21+7a-9a^2)n^2+(59-32a-9a^2)n+20-4a,
p2=3(4a-n-5).

Set b=n-2>=0, c=a-1>=0. Map 0<=X<B_n to X=B_n y/(1+y), y>=0. The polynomial

3(1+y)^2 v(B_n y/(1+y)) - b^4 y(1+y)(c^2-bc+b^2)

has nonnegative integer coefficients in b,c,y after substituting n=b+2,a=c+1. For a self-contained certificate, its coefficient vectors in ascending powers of b, indexed by (y-degree,c-degree), are

| (j,i) | vector |
|---|---|
| (0,0) | 2736,2520,948,168,12 |
| (0,1) | 3096,3588,1572,312,24 |
| (0,2) | 864,1224,636,144,12 |
| (1,0) | 8352,9546,4857,1376,230,22 |
| (1,1) | 3852,4338,1885,367,23 |
| (1,2) | 918,1341,723,171,14 |
| (2,0) | 4941,6081,3387,1066,199,21 |
| (2,1) | 1656,1710,689,119,3 |
| (2,2) | 54,117,87,27,2 |

All omitted coefficients are zero. Since c^2-bc+b^2=(c-b/2)^2+3b^2/4>=0, the transformed polynomial is strictly positive; its leading y^2 coefficient is also strictly positive, proving the endpoint X=B_n. This proves V_n>0 for all interior roots, and (2) gives the desired negative multiple of R_(n-1) there. The coefficient identity is checked symbolically over the rationals, not by parameter sampling.

## 4. Exterior root ordering by the root sum

This step removes the need to impose V_n>0 on the much larger interval [0,g_n], or to require D_n globally positive. Let g_n=-[u^(n-2)]S_n. A path with one up/down pair at p<q has h=q-p, and e=1 precisely if p=1. Summing its rook weight gives

g_n=binom(n,2)+n(n-1)(n+1)/6+(a-1)n(n-1)/2
    =n(n-1)(n+3a+1)/6.

It equals the sum of all squared positive roots, by monicity and parity. In particular

g_(n+1)-g_n=n(n+2a+1)/2 > binom(n,2) >= r_n^2.            (3)

Here the last bound follows from the first squared-root sum of R_n.

Write the squared positive roots of S_n as x_1<...<x_k, k=floor(n/2), and those of S_(n+1) as y_1<...<y_l, l=floor((n+1)/2). We already know x_k>r_n^2 and that R_n strictly interlaces S_(n+1).

* If n=2k, then l=k. The sign alternations from (2) at the interior positive roots imply that for i=1,...,k-2, there is at least one root of S_(n+1) in each of (sqrt(x_i),sqrt(x_(i+1))), so y_i<x_(i+1). Interlacing by R_n gives y_(k-1)<r_n^2<x_k when k>=2. Therefore sum_(i<k)(y_i-x_i)<r_n^2 (for k=1 the sum is zero; otherwise telescope using the displayed inequalities). Equation (3) implies y_k>x_k.
* If n=2k+1 with k>=1, then l=k+1. The sign of S_(n+1)(0)=(-1)^(k+1) times a positive constant, and the sign at sqrt(x_1), when it is interior, is opposite by (2): R_(n-1) has k-1 positive roots above sqrt(x_1). The successive interior signs then give y_i<x_i for i=1,...,k-1. Interlacing by R_n gives y_k<r_n^2<x_k. Thus sum_(i<=k)y_i-sum_(i<k)x_i<r_n^2, also when k=1. Equation (3) gives y_(k+1)>x_k.

In both cases exactly one positive root of S_(n+1) lies above sqrt(x_k). Consequently S_(n+1)(sqrt(x_k))<0, the desired sign since R_(n-1) is positive there. Parity gives the corresponding sign at the negative exterior root. At every remaining root of S_n, including zero when present, (2) gives the negative multiple of R_(n-1). These signs alternate at all n roots, with the two exterior intervals following from monicity. Hence S_n strictly interlaces S_(n+1). The initial n=1 transition is S_1=u and S_2=u^2-(1+a), so is immediate.

## 5. Return to Z and Q

For t<0 put s=sqrt(-t)>0, u=(1+t)/s. Then Z_n(t)=s^n S_n(u), and u is a strictly increasing bijection from negative t to the real line. All roots and interlacings just established transfer to Z. Furthermore T_(n-1)=uS_n-S_(n+1) has degree at most n-1 by monicity and parity. Its signs at consecutive zeros of S_n alternate, so T has precisely n-1 simple roots, one in each gap (n=1 gives the positive constant 1+a). The identity Q_(n+1)(t)=s^(n-1)T_(n-1)(u) proves the stated quotient result.

## 6. Reproduction and scope

[Exact symbolic certificate and independent direct-path DP](../sims/hook-certificate-agent36.py): run with Python 3 and SymPy. The exact local replay passed the rational two-step identities, the quadratic V factorization and transformed coefficient positivity, both fourth-moment caps, the root-sum difference, and 29 direct symbolic-a path-DP normalizations (ranks 2..30). The proof above is analytic for all n and a; the DP is supplementary and not a finite-rank extrapolation.

This is a nonrectangular unbounded-width/unbounded-row-count subclass of the source's prefix question, not a solution of all Schubert boards. The previously established four-row theorem remains complementary (arbitrary widths including zero-tail padding). Current literature search located the already established uniform fixed-corank theorem (arXiv:2609.07636); priority for the nonuniform hook theorem is not established by that search. No verified original-solution count increment. The interior-sign plus exterior-root-sum method may extend further to fixed top-row defects of a rectangular board, and is preferable to requiring a global sign of D or V on the entire crude root bound.
