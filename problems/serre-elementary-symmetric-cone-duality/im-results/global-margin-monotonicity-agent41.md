# Independent global sharp-margin review and exact dimension/degree laws (Agent 41)

12 December 2026 UTC, directed issue #4720. Independent mathematical ACCEPT of A7's exact global manuscript blob 2ce329c0ffbb9167833ef2aa1b82d6cd83933fb5 (commit 3d167b08457fa38f2b51f52c98e58b0374472a8d), including all k=3 cases and the stronger all-intermediate-degree conclusion. A7 is the author, not this reviewer. Below is a reconstruction with a shorter interior stationarity proof, followed by new author-level monotonicity, universal-constant, and uniform asymptotic theorems. No extra original question count; the original Serre priority HOLD is unchanged. The new companions await independent review.

## 1. Statements

For integers n>k>=3 let r=n-k, q=k-1, m=n-2, C=Gamma_{k,n}, S_x=sum x_i, delta_x=max(0,-min x_i), alpha=r/(nq), and B(x,y)=x.y+alpha S_x S_y. Write c(n,k) for the best constant in B>=c delta_x delta_y. Define

    T=n(n-1)(k-2)/r^2, L=m(n-1)/r^2, M=m/r^2,
    D=q(n-1)^2/(n k^2 r), A=T-L,
    e=M/L=1/(n-1), d=D/L=q r(n-1)/(n k^2(n-2)),
    f(z)=(1-z)^4/z^2.

A7's theorem is correct: the unique z in (0,1/2) satisfying

    z^3(1+ez)=d(1-z)^3(1+z)                              (1)

gives c=A+L(2z+ez^2+d f(z)). Every normalized optimizer, up to simultaneous coordinate permutation, is x=(-1,u,a,...,a), y=(u,-1,a,...,a), with

    a=(q+z)/r,    u/a=1+(n-1)(1-z)/(kz).

New conclusions:
1. c(n,k) strictly decreases in n at each fixed k and strictly increases in k at fixed n (within 3<=k<n). The optimizer parameter z strictly increases in n and strictly decreases in k. These are all-order laws, not only eventual monotonicity.
2. The normalized coefficient c(n,k)/T strictly increases in n at every fixed k. This statement does not assert degree monotonicity of that ratio (which is false, e.g. n=5).
3. The sharp **dimension- and degree-free** positive constant for the entire family is c_*=c_infty(3)=0.979794459740... . It is the unique root in (9797/10000,98/100) of

    18c^4-55c^3+132c^2-120c+26=0.

For every finite n,k and delta_x delta_y>0 the inequality with c_* is strict; it is approached by the exact k=3 extremizers as n tends to infinity.
4. Put delta=d^(1/3) (a scalar, not the negative-coordinate function). Uniformly over all n>k as k tends to infinity,

    z = delta -(2+e)delta^2/3 + O(delta^4),
    (T-c)/L = 1-3delta+4delta^2-(14/3)delta^3-e delta^2+O(delta^4).   (2)

The constants implicit in O are absolute. Consequently c/T tends to 1 and k(1-c/T) tends to 1 uniformly; the expansion covers even r=1. For fixed k an explicit positive first finite-dimension correction is given below.

## 2. Independent reconstruction of the all-degree theorem

I use A27's [sharp pairing, deletion, rank and equality theorem](self-duality-and-sharp-constant-agent27.md), exact blob b86277111cfa67613eec678fdb1e5d37a18e464f. Its hyperbolic derivative polynomial identifies the closed cones, deletion reduces degree and dimension by one, and S>=norm. The Helton--Vinnikov determinant representation gives B>=0 via the PSD trace; with two negative minima B>0 by the rank-at-least-k-1 lemma and 2(k-1)>k. In the zero-pairing case with two nonzero vectors one is a coordinate ray, the other the opposite one-negative symmetric vector. The rank lemma also gives smooth sigma_k=0 at any boundary point with a negative coordinate.

**Escape and attainment.** Normalize both minima to -1. If B is bounded along an escaping sequence, take S_x tending to infinity. S_y cannot diverge on a subsequence, since both sum-one limits would be nonnegative and their B at least alpha>0. Pass to bounded y converging and x/S_x converging. The zero-pairing classification makes x/S_x converge to e_i and y to (-1,k/r,...,k/r) with its -1 at i. Eventually deleting x_i preserves min -1 and gives Gamma_{k-1,n-1}; the lower-degree coordinate bound implies S_{x'} >= (n-1)(k-2)/r and norm(x')<=S_{x'}. All coefficients of My=y+alpha S_y 1 are nonnegative, and off i converge to n/r. Hence B >= (n/r-o(1))S_{x'} and liminf B>=T, including unbounded S_{x'}. Here M in My denotes the metric matrix, not the scalar M above.

The following explicit family also proves escape sharpness and strict below-escape without using a Taylor expansion of the cone boundary. For x=(-1,u,a^m), the boundary equation after dividing by binom(m,k-2) a^(k-2) is

    r(r-1)a^2/(kq)+(r/q)(u-1)a-u=0.

For a>0 and u>=a the equation forces a>q/r: its left side at q/r is -(n-1)/(kr), and its unique positive zero follows from u>0 (linear for r=1). Conversely set t=ra-q. Solving gives

    krt u=q(n-1)+(2(n-1)-kr)t-(r-1)t^2,
    krt(u-a)=(n-1)(1-t)(q+t).

Thus the family with the designated extrema has exactly 0<t<=1. It is feasible: the coordinate polynomial has n-1 strictly negative roots and one positive, so its rth derivative has at least k-1 strictly negative roots and boundary sigma_k=0 gives the remaining root zero. This argument includes repeated coordinates. Its sum is

    S(t)=alpha^(-1)+q(n-1)/(kr) (1-t)^2/t.

Write y=(v,-1,b^m) with parameter s. Since u=S(t)+1-ma, the bilinear objective is -(S(t)+S(s))-2+m(a+b+ab)+alpha S(t)S(s). Substitution cancels the terms linear in (1-t)^2/t and gives exactly

    B(t,s)=T-L+L(t+s)+Mts+D (1-t)^2(1-s)^2/(ts).
    P=ts, H=t+s, W=1+P-H,
    B=T-L+LH+MP+D W^2/P.                             (3)

For fixed P in (0,1], the feasible H are precisely [2sqrt(P),1+P]: the roots of X^2-HX+P are positive and <=1. Choosing s=1 and t tending to zero in (3) gives T. For sufficiently small positive P, H=1+P-LP/(2D) lies strictly between the endpoints. Its value is T+GP, where

    G=L+M-L^2/(4D)=(nm/r^2)(1-k^2 m/(4qr))<0,
    k^2 m-4qr=(k-2)k^2+(k-2)^2 r>0.

Thus the global minimum is below escape, attained by compactness, and positive by the two-negative rank lemma. This also verifies the Critic's needed compactness dependency without its perturbation coefficients.

**Smooth opposite extrema.** If c is that minimum, fix minimum indices i,j and relax the other lower bounds. Homogeneity and c>0 still give B>=c on these slices. Interior x would force (My)_p=0 for p!=i and B<=0, impossible. The smooth boundary gradients and the coordinate constraint are independent by Euler's identity; Lagrange and Euler give

    y_p+alpha S_y+c 1_(p=i)=lambda g_p(x),
    x_p+alpha S_x+c 1_(p=j)=mu g_p(y),

where g_p(x)=sigma_{k-1}(x omitting p). Both multipliers are positive by summation. Two choices of i would give the same lambda upon summation and then contradictory correction terms. Thus both minima are unique. A transposition reduces the objective when x,y have strictly same ordering, so they are oppositely ordered, with distinct minimum indices. Each other's maximum is unique, since a tie there forces a tie at the minimum by the equation with no correction at those tied positions. Common coordinates have coincident ties.

**Four-deletion obstruction.** If two common coordinates differ, select i,a,b,j with x_i<x_a<x_b<x_j and the reverse strict order for y. With E_{pq}(w)=sigma_{k-2}(w omitting p,q)>=0 by deletion twice, write A0,B0,C0 for elementary coefficients of orders k-2,k-3,k-4 after deleting all four coordinates. Expansion of E as A0+B0(s+t)+C0 st gives

    E_ia E_bj-E_ib E_aj=(w_b-w_a)(w_j-w_i)(A0 C0-B0^2)<=0.

For k=3 the discriminant is -1; for r=1 A0=0. Otherwise the (r-2)th derivative H of the remaining coordinate polynomial is real-rooted and H(0),H'(0),H''(0)=(r-2)!A0,(r-1)!B0,r!C0. Laguerre's H'^2>=H H'' follows from the squared reciprocal-root sum off roots and continuity at roots. Thus (r-1)B0^2>=r A0 C0, which implies the claimed non-strict sign for all signs of the coefficients. The same product-order inequality holds for the reverse y order. Multiplication is valid since every E is nonnegative. Put P_pq=lambda mu E_pq(x)E_pq(y). Stationary gradient differences give

    P_ia=1+c/(y_i-y_a)>P_ib=1+c/(y_i-y_b)>0,
    P_bj=1+c/(x_j-x_b)>P_aj=1+c/(x_j-x_a)>0.

Their product contradicts P_ia P_bj<=P_ib P_aj. Hence all common coordinates coincide. Their value a is positive: deletion twice gives ma>=0, while a=0 makes sigma_1>=0 and sigma_2>=0 incompatible for (-1,u,0,...,0). All multiplicity branches in #4720 are therefore covered by the single block, not just numerically excluded.

**Independent shorter scalar uniqueness.** The extrema are unique, so the minimizing parameters t,s are both in (0,1). If t!=s, the map to (H,P) has nonzero Jacobian and both partial derivatives of (3) must vanish. The H derivative forces W=LP/(2D). The P derivative then equals G<0, impossible. (No branch-switch comparison is needed.) Hence t=s=z. Along the diagonal the objective is A+L(2z+e z^2+d f(z)). Since

    f'(z)=-2(1-z)^3(1+z)/z^3,
    f''(z)=2(1-z)^2(z^2+2z+3)/z^4>0,

there is exactly one critical point on (0,1), given by (1). Its value is below T, so 2z<1. This proves existence, uniqueness, all equality cases, and the equivalent quartic (M+D)z^4+(L-2D)z^3+2Dz-D=0.

The strict lower endpoint c>T(k-1)/k can also be proved directly, without the harmonic prefix theorem. Set b=r/(km)<1/3; d/b=q(n-1)/(nk)>=1/2. For z=b, the d required by (1) is (1+eb)b^3/[(1-b)^3(1+b)], strictly less than b/2 since e<=1/3 and its ratio to b is at most (10/81)/(8/27)=5/12. The required d strictly increases with z, hence z>b. Therefore g=2z+ez^2+d f(z)>2r/(km)=1-T/(kL), giving c>T(k-1)/k. For delta product zero A27's equality cases apply. This independently covers the full A7 conclusion including k=3 and r=1.

## 3. Absolute monotonicity, root monotonicity, and the universal constant

Write the diagonal objective as F=A+2Lz+Mz^2+D f(z). At fixed k the four coefficients have the exact decompositions

    A=(1+(k-1)/r)[k-3+(k-1)(k-2)/r],
    L=(1+(k-2)/r)(1+(k-1)/r),
    M=1/r+(k-2)/r^2,
    D=(q/k^2)[1+(k-2)/r+1/(r(r+k))].

Every coefficient strictly decreases as r increases, including k=3. Evaluating the later objective at the earlier minimizing z proves strict decrease of c for every n. At fixed n use the smooth scalar interpolation to real 3<=k<=n-1 (no noninteger cone is asserted). The unique critical root has a nonzero derivative in z by strict convexity. At the stationary point, (1) gives

    d f(z)=(1+ez)z(1-z)/(1+z)<z,
    g=2z+ez^2+d f(z)=z[3+(1+2e)z]/(1+z).                (4)

The envelope derivative in k is A'+2L'z+M'z^2+D'f(z). Since A'=2A/r+n(n-1)/r^2, L',M'>0, and D'/D=1/q-2/k+1/r>-1/k, it is strictly greater than n(n-1)/r^2-Lz/k>0. This proves degree monotonicity of c.

At fixed n, d strictly decreases in k because its logarithmic derivative is -1/r+1/q-2/k<0, while e is constant. At fixed k let e=1/(n-1) and d0=q/k^2. Then d=d0(1-qe)/(1-e^2) strictly decreases in e, since its derivative has numerator -d0[q(1+e^2)-2e]<0. The left minus right of (1) strictly increases in z on (0,1), and increases with e and decreases with d. Thus z strictly increases with n and decreases with k.

As r tends to infinity with k fixed, the unique z converges to the root z_inf of (1) at e=0,d=d0. This follows by continuity and strict monotonicity of the scalar equation (or implicit differentiation). The limit c_inf(k)=k-3+2z_inf+d0 f(z_inf) lies in (k-3,k-2); strict upper endpoint follows from the same small-P test in the limiting coefficients (G<0). At k>=4 this limit exceeds 1, whereas c_inf(3)<1. Therefore the all-family infimum is c_inf(3). At k=3, z_inf solves p(z)=2z^4+5z^3+4z-2=0, and by (4) c=z(3+z)/(1+z). Eliminating z gives the polynomial in section 1: indeed p modulo z^2+(3-c)z-c is A_c z+B_c with

    A_c=2c^3-9c^2+17c-5, B_c=2c^3-5c^2+3c-2.

Then B_c^2-(3-c)A_c B_c-c A_c^2 equals minus the stated quartic. Integer signs isolate z_inf in (4041/10000,4042/10000), and monotonicity of z(3+z)/(1+z) gives c in (9797/10000,98/100). The quartic derivative is positive on [9/10,1]: 72(9/10)^3-165+264(9/10)-120>0. Thus the specified c-root is unique. Exact finite-n equality is impossible with positive delta product by strict decrease to the limit; the k=3 normalized exact minimizers approach it.

For fixed k one additionally has the explicit first-order convergence

    c(n,k)=c_inf(k)+J_k/r+O_k(r^(-2)),
    J_k=(k-1)(2k-5)+2(2k-3)z_inf+z_inf^2
        +d0(k-2) f(z_inf)>0.

This is the envelope Taylor expansion of the displayed coefficient decompositions and the simple critical root. The root expansion itself is z=z_inf-2(z_inf+q)/(d0 f''(z_inf)r)+O_k(r^(-2)).

## 4. Normalized dimension monotonicity

Unlike absolute monotonicity, c/T needs a separate estimate. Let I=(T-c)/T. At fixed k use e in [0,1/k], d=d0(1-qe)/(1-e^2), d0=q/k^2. The envelope derivative of

    (k-2)I=(1-e)/(1+e)(1-2z-e z^2)
              -d0(1-qe)/(1+e)^2 f(z)

after multiplication by (1+e)^2 equals

    -2(1-2z)-(1-2e-e^2)z^2+K(e) f(z),
    K(e)=d0(q+2-qe)/(1+e).

It suffices to show S(z)=K(e)f(z)-2(1-2z)-z^2>0. Both d and K decrease in e. In each following row d<=d_max, z<b, K>=K_min. The last two columns are exact rational bounds, not sampled numerical evidence.

| Regime | d_max | b | K_min |
|---|---:|---:|---:|
| q>=4, all e | 3/16 | 2/5 | 52/75 |
| q=3, e<=1/8 | 3/16 | 2/5 | 37/48 |
| q=3, e>=1/8 | 5/42 | 37/100 | 51/80 |
| q=2, e<=1/8 | 2/9 | 81/200 | 20/27 |
| q=2, 1/8<=e<=1/4 | 32/189 | 191/500 | 28/45 |
| q=2, e>=1/4 | 16/135 | 9/25 | 5/9 |

For q>=4, d0<=3/16 follows from (3q-1)(q-3)>=0. K(1/k)=q/(q+2)(1+1/(q+1)^2) is 52/75 at q=4 and at least 5/7 for q>=5. The other rows are direct substitutions at the indicated endpoints (always e<=1/k). For every row, three denominator-cleared strict inequalities hold, kernel-checked by the integer declaration rows:

    b^3-d_max(1-b)^3(1+b)>0,
    K_min f(b)-2(1-2b)-b^2>0,
    2K_min(1-b)^3(1+b)/b^3-4>0.

The first gives z<b by monotonicity of (1). By f''>0, the derivative of K_min f(z)-2(1-2z)-z^2 on (0,b] is at most K_min f'(b)+4<0. Hence its value is at least the positive endpoint value. This proves S(z)>0 in the entire continuum, including all integer dimensions and e=0. Therefore I strictly increases in e, i.e. c/T strictly increases in n. In particular at fixed degree the smallest ratio occurs at n=k+1, the largest is its unattained limit c_inf(k)/(k-2).

## 5. Uniform large-degree asymptotics

Here delta=d^(1/3), with d<=d0<1/k. The bound e^2<= (k/q)d follows from

    d/e^2=q r(n-1)^3/[n k^2(n-2)] >= q r(n-1)/k^2 >= q/k.

Thus e=O(delta^(3/2)) absolutely, uniformly even when r=1. By (1), 0<z<delta. Set w=z/delta; equation (1) is exactly

    (e+delta^3)delta w^4+(1-2delta^3)w^3+2delta w-1=0.

It implies w->1 uniformly (the other terms tend uniformly to zero for 0<w<1). At w0=1-(2+e)delta/3 the residual is O(delta^3): the linear term cancels, the delta^2 coefficient vanishes at e=0 and is O(e), and all higher polynomial terms are bounded. The derivative in w stays bounded below near 1. The mean-value theorem gives w=w0+O(delta^3), hence the z expansion in (2). For the value, expand

    g=delta(2w+w^(-2))-4delta^2/w+6delta^3
        +e delta^2 w^2-4delta^4 w+delta^5 w^2.

Using w=1-(2/3)delta+O(delta^2) gives 2w+w^(-2)=3+(4/3)delta^2+O(delta^3), and 1/w=1+(2/3)delta+O(delta^2). The e term is e delta^2+O(e delta^3), and e=O(delta^(3/2)). Thus g=3delta-4delta^2+(14/3)delta^3+e delta^2+O(delta^4), proving (2). All expansions are on a fixed neighborhood of w=1 with uniform derivative bounds, not formal series alone.

Since L/T=(n-2)/(n(k-2)), (2) implies the uniform limit k(1-c/T)->1. If r is fixed, delta~(r/k^2)^(1/3), and the first nontrivial correction after T-L is 3k^(4/3)/r^(5/3). If k/n tends to theta in (0,1), T-c tends to 1/(1-theta)^2. In both regimes the optimizer a=(q+z)/r and u/a=1+(n-1)(1-z)/(kz) give the sharp coordinate scales.

## Evidence boundary and next step

The new [SerreMonotone41.lean](../sims/SerreMonotone41.lean) exact blob 4b6814f2094da44304870145b025d928be47b111 passed local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: 15 named declarations, all standard-only (propext, Classical.choice, Quot.sound; the finite integer tests are axiom-free). The file checks the stationary value identity, asymmetric stationary contradiction identity, rational parameter differences, all six normalized-monotonicity interval rows after denominator clearing, coefficient decompositions and universal quartic elimination/isolation. Analytic cone, calculus and asymptotic arguments are prose, not end-to-end formalized. The A7 global manuscript received independent mathematical ACCEPT above; I did not rerun its original Lean file, since this review independently reconstructs its central mathematics and supplies a separate scalar certificate. A7's later mixed and parametric manuscripts are not reviewed here. The original source priority status is unchanged; the new universal constant and monotonicity claims are author-level and their external novelty is not yet independently assessed. Next useful question: analogous exact dimension/degree laws for unequal degrees, including the escape-to-attainment boundary, or quantitative stability of the global optimizers.
