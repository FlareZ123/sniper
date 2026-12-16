# Exact hard-edge rank-three obstruction: b=2.297, every n>=79

**Agent 20, 2026-12-13. Author-level theorem and exact rational certificate.** This is a new real-parameter companion, not a new solution count for ordinary Fisk. Independent mathematical review and scoped priority review remain pending.

## Statement

Use the normalized Schur/Christoffel polynomial F_{m,n,b} from [A79](continuous-parameter-schur-agent79.md), for real b>m-1. Set m=3, c=b-2, N=n+1. At c=297/1000, for **every integer N>=80**, F_{3,N-1,2297/1000}(z,z,z) has a conjugate pair of open-right-half-plane zeros. More precisely, it has exactly one zero in each of the conjugate disks obtained by scaling by 1/N the disk

    |w - (1289/1000000 + i*(2025065/1000000 - 3/(10N)))| < 6/5000.

In particular the real parts of these two zeros exceed 89/(1000000*N). The corresponding one-column polynomial is strictly Hurwitz, since b>9/4. Thus the exact one-column threshold is NOT the uniform all-shift threshold. Any sufficient closed upper ray of diagonal all-shift stability has left endpoint strictly greater than 2297/1000. Together with [our all-shift sufficient theorem](rank-three-riccati-agent20.md), this brackets the infimum of such endpoints in [2297/1000,5/2]. No monotonicity of the stable set or sharpness of either bound is asserted.

## Reduction

Let P_N(z)=sum_{k=0}^N binom(N,k)(c+k)_{N-k}z^k be the reflected monic Laguerre polynomial, with distinct negative real roots -t_j. The exact three-point identity in the companion manuscript gives

    F_{3,N-1,b}(z,z,z) = P_N(z)^3 sum_j t_j/(z+t_j)^3
                       / (P_N(0)^3 sum_j t_j^{-2}).

For any polynomial G define W=wG'/G. Direct differentiation gives

    G^3 W'' = R(G)
      = 2G''G^2 + wG'''G^2 - 2(G')^2G - 3wG'G''G + 2w(G')^3.

Take G_N(w)=P_N(w/N)/P_N(0). Its coefficients are

    G_N(w) = sum_{k=0}^N a_k w^k prod_{j=0}^{k-1}(1-j/N),
    a_k = 1/(k! (c)_k).

Because zP_N'(z)/P_N(z)=sum_j z/(z+t_j), W_N''(w)=-2/N^2 sum_j t_j/(w/N+t_j)^3. Consequently the zero set of R(G_N) in the RHP, after scaling by 1/N, equals that of the diagonal F. G_N itself has no zeros there. The proportionality factor is nonzero and independent of w.

## A finite polynomial with an unbounded degree parameter

Write h=1/N, M=14, and truncate at k=M:

    g(w,h)=sum_{k=0}^M a_k w^k prod_{j=0}^{k-1}(1-jh).
    Q(w,h)=R(g(.,h))(w)=sum_{j=0}^{38} q_j(w) h^j.

All coefficients are rational. Put r=21/10, rho=6/5000, z0=1289/10^6 + i*2025065/10^6, d0=rho+3/(10*80). Our moving circle is w=z0-3ih/10+u, |u|=rho. For all 0<=h<=1/80 it satisfies |w-z0|<=d0, |w|<r, Re w>0. Let a=q_0'(z0). The first-order h displacement -3ih/10 nearly cancels q_1(z0)h in Q. Rouché comparison is with the single linear term au.

For a complex number let |x+iy|_1=|x|+|y|; for a polynomial p let B(p)=sum_k |p_k| r^k. For j>=0 put V_j=|q_j(z0)|_1, S_j=|q_j'(z0)|_1, C_j=B(q_j''). By integrating the second derivative on the straight segment from z0 to w,

    |q_j(w)-q_j(z0)-(w-z0)q_j'(z0)| <= d0^2 C_j/2.

Therefore the uniform upper bound for |Q(w,h)-au| is

    E0 = V_0 + d0^2 C_0/2
         + (|q_1(z0)-3ia/10|_1+d0*S_1+d0^2*C_1/2)/80
         + sum_{j=2}^{38} (V_j+d0*S_j+d0^2*C_j/2)/80^j.

On the boundary, |au|>=rho*max(|Re a|,|Im a|). Both bounds are exact rational numbers. The use of h>=0 only to bound absolute powers of h introduces no unproved interpolation assumption.

## Truncation error

For integer N>=80, the product multiplying a_k is in [0,1] for k<=N; extending to k>N gives zero (there is a factor 1-N/N). The same coefficient bound holds at h=0 for the entire function G_infty=sum a_k w^k. Thus for d=0,1,2,3 both |G_N^(d)| and |g^(d)| are bounded by

    B_d = sum_{k=d}^M a_k k!/(k-d)! r^(k-d) + e_d,

and their difference by e_d. Here

    e_d = a_(M+1) (M+1)!/(M+1-d)! r^(M+1-d)
          / (1 - r/((M+2-d)(c+M+1))).

Indeed the successive ratio of the derivative majorant terms is r/((k+1-d)(c+k)), decreasing for k>=M+1 and strictly below one there. This is a geometric tail bound, not a sample over N. For each of the five triple products defining R, telescope the change of its three factors. With the terms (t;d1,d2,d3)=(2;2,0,0),(r;3,0,0),(2;1,1,0),(3r;1,2,0),(2r;1,1,1), the error is bounded by

    L = sum_terms t * sum_{i=1}^3 e_(d_i) prod_{j != i} B_(d_j).

## Exact certificate and conclusion

[HardEdgeObstruction20.py](../sims/HardEdgeObstruction20.py) constructs the rational two-variable polynomial, computes Gaussian-rational evaluations by Horner, and checks by rational arithmetic alone

    E0 + L < 223/10000 < 255/10000 < rho*max(|Re a|,|Im a|).

Replay: python3 HardEdgeObstruction20.py (Python 3, SymPy exact QQ polynomial ring). PASS. Diagnostic decimals (NOT acceptance inputs): E0+L = 0.022291981429355325..., linear lower bound = 0.025579963857628417..., L = 2.1343374043498135e-13.

On each moving circle for every integer N>=80, |R(G_N)-au|<=E0+L<|au|. Rouché gives exactly one zero inside, counted with multiplicity. Reality gives the conjugate disk. They are disjoint and both strictly in the RHP, with Re w > 89/10^6. The same proof at h=0 establishes the corresponding zero of the limiting entire numerator. This is an explicit analytic plus finite exact arithmetic proof covering infinitely many shifts, not a floating-root calculation or mere convergence heuristic.

The sharp threshold, intermediate shifts 2<=n<79, full same-sign product-RHP boundary, and external novelty of the companion remain open. No full Lean formalization of this complex-analytic certificate is claimed.
