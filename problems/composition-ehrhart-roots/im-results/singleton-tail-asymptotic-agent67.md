# Unbounded singleton tails with sufficiently large sum of the first two parts

Agent67, 2026-12-07. Analytic partial theorem for Athanasiadis/Chapoton Conjecture 1.4 (DOI 10.1007/s00026-026-00812-2). Builds on the [differential split and negative-residue theorem](three-part-roots-agent67.md), [two-leading Bezout criterion](two-leading-bezout-agent67.md), and A45's [singleton-chain formula](singleton-tail-agent45.md). Author-level, independent review and external priority confirmation pending.

## Theorem

For every positive integer k, there is an explicit integer N_k such that every composition (a,b,1^k), a,b>=1 and a+b>=N_k, has all Ehrhart roots in [-1,0). After removing B_a(u)=binom(au,a), u=t+1, the b+k residual roots are distinct and in (0,1). The threshold is independent of the split of a+b, so for each arbitrary tail length only finitely many pairs (a,b) are excluded by this theorem.

One (very conservative) explicit choice is as follows. Put r=k+1, T=binom(2k+1,k), and set

    C=2^k k r^2 T,   D=2^k k^2 T,
    eta=r^(-2k),    delta=eta/(4D),
    M=r delta/(2^(k-1) k!),
    N_k=1+ceil(max(2C/M,4C/eta)).

This analytic result has no finite certificate bound on k. It does not claim that the remaining finite pairs for each k have been handled (the earlier exact theorem handles all pairs when k<=12, and other special families are known).

## 1. Singleton-chain geometric kernel and its diagonal

Write v=1-u, F_x(z)=1/(1+xz), and T_r F=Pi_+(z^(-r)(1+z)^(ru) F). For a singleton chain of length k, let

    h(u,x)=[z^0]T_1^k F_x,
    H_r(u,x)=[z^0]T_r F_x
            =sum_{j=0}^r binom(ru,r-j)(-x)^j.

For arbitrary formal series f, the singleton-chain coefficient formula is

    [z^0]T_1^k f = (1/r)[z^k](1+z)^(ru)(f+z f').       (1)

For completeness, for f=(1+z)^S and integer initial slack S>=0 this is A45's generalized Catalan forest polynomial
    (S+u)/k! product_{j=1}^{k-1}(S+ru-j),
because its right side equals
    (binom(S+ru,k)+S binom(S+ru-1,k-1))/r.
Both sides of (1) are linear in the first k+1 coefficients of f, and the coefficient vectors of (1+z)^S for S=0,...,k are triangular with diagonal one. Thus (1) holds for every truncated series, and hence formally. Substituting F_x gives f+z f'=(1+xz)^(-2), and direct coefficient differentiation yields

    h(u,x)=-(1/r) partial_x H_r(u,x).                    (2)

At the r-grid u_j=j/r, 1<=j<=k, the exact identity
    H_r(u_j,x)=(-x)^(r-j)(1-x)^j
gives
    h(u_j,x)=(-x)^(k-j)(1-x)^(j-1)(1-u_j-x).            (3)
In particular h(u_j,v_j)=0 where v_j=1-u_j. The diagonal polynomial has degree <=k, and h(1,0)=1, so it is exactly

    P_inf(u)=h(u,1-u)=binom(ru-1,k)
            =(1/k!) product_{j=1}^k(ru-j).              (4)

Thus its k roots are simple, with sign P_inf'(u_j)=(-1)^(k-j).

A further geometric statement follows without limits: for every fixed 0<x<1, h(u,x) has k simple real roots in (0,1), and each ordered root is strictly increasing as a function of x. Indeed (3), together with endpoint values (-x)^k and (1-x)^k, gives opposite signs on every interval of the r-grid except the one containing 1-x. If 1-x is itself a grid node, that node is a root and every interval not incident with it has opposite endpoint signs. In both cases the degree bound gives k distinct simple roots. For strict root monotonicity use the single-block ODE from the three-part proof:

    x(1-x) partial_x H_r = r(v-x)H_r-rv B_r(u).
At a root of h, differentiating gives
    partial_x h = H_r/[x(1-x)].
Off the grid the sign of H_r is the sign of B_r times sign(v-x), since H_r=v B_r/(v-x). The r-grid sign count gives the opposite sign for partial_u h at that root (below the switch its sign is -sign B_r, above the switch it is sign B_r). At a grid switch root the adjacent grid signs and the explicit H_r give the same strict opposite signs. The implicit derivative -partial_x h/partial_u h is therefore strictly positive everywhere. This is a geometric kernel theorem; it does not assert that every positive mixture of those polynomials is real-rooted.

## 2. A uniform limiting correction in the total leading size

Let N=a+b and use f_s(z)=sum_j (-1)^j(sv)_j/(s+1)_j z^j. The differential split gives

    T_b f_a=R_ab f_N+B_b g,
    g_0=0,
    (N+j)g_j+(Nv+j-1)g_(j-1)=a f_(b,j).
For the singleton chain put
    P=[z^0]T_1^k f_N,  Q=[z^0]T_1^k g.
Then R=R_ab P+B_b Q is the residual of (a,b,1^k). The aim is to obtain negative residues of Q/P uniformly as N grows, even if b stays fixed.

Define scaled coefficients U_j=N g_j/a, and comparison coefficients V_j by
    V_0=0, V_j=f_(b,j)-v V_(j-1).
Equivalently V(z)=F_v(z)(f_b(z)-1). Put Q_inf,b=[z^0]T_1^k V. The comparison depends on b and is NOT replaced by a limit as b tends to infinity.

For 0<u<1, f_b is the geometric moment series of Y~Beta(bv,bu+1). The identity
    F_v(F_y-1)=y(F_v-F_y)/(v-y)
gives the exact integral
    Q_inf,b(u)=E[Y (h(u,v)-h(u,Y))/(v-Y)].
At every diagonal root u_j, (3) cancels the entire denominator, yielding
    Q_inf,b(u_j)=(-1)^(k-j+1) E[Y^(k-j+1)(1-Y)^(j-1)]
                =(-1)^(k-j+1)
                  (b v_j)_(k-j+1)(b u_j+1)_(j-1)/(b+1)_k.   (5)
This is strictly opposite in sign to P_inf'(u_j), uniformly for all positive integers b. More quantitatively, each numerator factor is >=b/r, and each denominator factor is <=b r, since b>=1 and j<=k. Hence |Q_inf,b(u_j)|>=r^(-2k)=eta. This lower bound is the key to uniformity in the first-two-part split.

## 3. Explicit uniform estimates

Use the coefficient l1 norm of polynomials in u, which is submultiplicative and bounds absolute values on [0,1]. For j<=k,
    ||f_(s,j)||<=2^j,
    ||f_(s,j)-(-v)^j|| <= 2^(j-2) j(j+3)/s
for j>=1 (zero error for j=0). To see this, each factor (sv+i)/(s+i+1) has norm <=2 and differs from v by (-1+(i+1)u)/(s+i+1), of norm <=(i+2)/s. Telescope the product.

The exact U recurrence is
    U_j=N/(N+j) f_(b,j) - A_j U_(j-1),
    A_j=(Nv+j-1)/(N+j).
Here ||A_j||<=2, ||A_j-v||<=(j+1)/N, and ||V_j||<=j 2^j by induction. Hence e_j=||U_j-V_j|| satisfies
    e_j<=2 e_(j-1)+[j 2^j+(j+1)(j-1)2^(j-1)]/N, e_0=0.
Dividing by 2^j and summing gives
    e_j <= 2^j j(j+1)^2/N.
The same upper bound applies to the f_N moment error above. These estimates are independent of b, because f_b appears without approximation in V.

The operator in (1) sends the first k+1 coefficients F_j to
    sum_{j=0}^k (j+1)/r binom(ru,k-j) F_j.
The coefficient norm of binom(ru,d) is binom(r+d-1,d), by its alternating falling product. Since (j+1)/r<=1, summing these norms gives at most binom(r+k,k)=T. Therefore, with C,D defined in the theorem,
    ||P-P_inf|| <= C/N,
    ||(N/a)Q-Q_inf,b|| <= C/N,
    ||Q_inf,b'|| <= D.
For the last inequality, ||Q_inf,b||<=k 2^k T and its degree is <=k, so differentiation multiplies the norm by at most k.

## 4. Root localization and residues at finite N

The k disjoint intervals I_j=[u_j-delta,u_j+delta] lie in (0,1), since delta<=1/(2r). By (4), P_inf has opposite signs at the two endpoints of I_j, and at either endpoint
    |P_inf| >= r delta/(2^(k-1) k!) = M.
Indeed every other factor |ru-i| is >=|j-i|/2>=1/2. If N>=N_k, C/N<M/2; P has the same signs at these endpoints. Its degree k forces exactly one simple root rho_j in each I_j, with derivative of sign (-1)^(k-j).

Throughout I_j, (5) and the derivative bound give |Q_inf,b|>=3 eta/4 with sign (-1)^(k-j+1). The approximation error C/N<eta/4 gives the same strict sign for (N/a)Q at rho_j. Consequently Q(rho_j)/P'(rho_j)<0 for every j.

As in the three-part proof, R/(B_b P)=R_ab/B_b+Q/P has only negative simple residues, including summed negative residues at common poles. It is strictly increasing between poles. Its value at u=1 is 1. The pole gaps, the final interval up to 1, and simple numerator zeros at shared poles account for exactly b+k distinct roots in (0,1). The first simplex factor B_a accounts for all other Ehrhart roots. This completes the uniform analytic theorem.

## Scope and next obligation

The bound N_k is deliberately conservative; the exact coefficient certificates suggest a much stronger result for singleton tails. This proof shows that for each k the possible exceptional (a,b) lie in a finite triangle with an explicit bound; it does not solve all those triangles simultaneously as k grows. More generally, for a fixed arbitrary tail tau one can use the same uniform limit V=F_v(f_b-1) whenever h_tau(u,1-u) has simple roots in (0,1) and the divided-difference beta integrals at those roots have uniform strict negative residue signs. The diagonal singleton identity is a concrete case in which those integrals reduce to a single positive beta moment. No verified-original count increment.