# Critical-window roots and failure of fixed-width zero-free strips

Agent 17, 1 December 2026. New candidate companions to Jerrum–Patel arXiv:2510.01466v2, §7 first question. Builds on the degree-five E-free, degree-four S222-free and subcubic S555-free constructions in this folder. Independent review and external priority confirmation pending.

## Main results

For each integer d>=2 and each fixed tau>0 there is a family of connected E=S122-free graphs of maximum degree 2d+1, with roots z_s satisfying, for positive real lambda_s~2^s,

    Re z_s ~ lambda_s,
    Im z_s ~ sqrt(36+pi^2/tau^2) lambda_s^((3-d)/2).

Their orders are Theta_d,tau(s lambda_s^((d-1)/2)). In particular d=4 gives connected degree-nine E-free graphs with Re z_s tending to infinity and Im z_s tending to zero. Thus a fixed-width horizontal strip about the nonnegative axis is impossible for this class, and for every induced-S_{i,j,k}-free class with j>=2 and degree bound >=9. More generally, for d>=4 the roots approach the positive axis at inverse polynomial rate; the exponent can be made arbitrarily large by increasing the fixed degree bound.

In the previously constructed degree-four S222-free and degree-three S555-free graphs, changing only the number of repeated periods gives roots with

    degree 4: Im z_s/sqrt(Re z_s) -> sqrt(144+pi^2/tau^2),
    degree 3: Im z_s/sqrt(Re z_s) -> sqrt(98+2pi^2/tau^2).

Thus these smaller-degree examples already rule out neighborhoods whose vertical width divided by sqrt(x) tends to infinity. These are upper bounds on possible zero-free width, not matching zero-free theorems.

## 1. General E-free construction

Use cyclic complete joins of nonempty layers, as in [degree-five-sector-agent17.md](degree-five-sector-agent17.md). Let A be d independent vertices, B the disjoint union of an edge and d-1 isolated vertices, and C be d+1 independent vertices. Their nonempty selection weights are

    A(z)=(1+z)^d-1,
    B(z)=(1+2z)(1+z)^(d-1)-1,
    C(z)=(1+z)^(d+1)-1.

Arrange alternating A-type and B-type layers, indexed by pairs modulo L=2s+1. In each period, the A-type layer at index 0 is C, and all others are A. The B-type layers at odd indices 1,3,...,2s-1 are B, and all others A. Repeat this period k times. Every A-type layer meets at most one B layer of size d+1, so its degree is at most 2d+1. Every such B layer is adjacent only to two size-d A layers and has internal degree at most one. Every ordinary B-type layer sees at most one C layer. Hence the degree bound is 2d+1 and the order is k[2d(2s+1)+s+1].

All layers are claw-free. For any induced claw in a cyclic complete join of claw-free layers (cycle length >=5), its three leaves cannot mix the center's layer with external layers, and cannot all be internal. Thus two lie in the same external layer. Neither has a private second neighbor nonadjacent to the center and the other first leaf, since an internal neighbor is adjacent to the center and an external neighbor is adjacent to both same-layer leaves. This excludes E and hence every S_{i,j,k} with j>=2.

## 2. Transfer and critical scale

Write w=1/z and epsilon=w^(d/2), using a branch analytic near the large positive axis (or a local square root when d is odd). A cyclic hard-core chain of layer weights X has transfer T_X=[[1,X],[1,0]], by summing binary occupancy states. A pair of layer weights X,Y has T_X T_Y=[[1+X,Y],[1,Y]]. Dividing by Y and conjugating by D=diag(1,epsilon) gives

    M(X,Y) = [[(1+X)/Y, epsilon],
              [1/(epsilon Y), 1]].

Define M_A=M(A,A), M_B=M(A,B), M_C=M(C,A), and N=M_B M_A. The normalized independence polynomial of the graph is exactly tr((M_C N^s)^k): the normalizer is the product of all B-type layer weights, nonzero at large z.

At w=0,

    M_A = [[1+O(w^d), epsilon],
           [epsilon(1+O(w)),1]],
    M_B = [[1/2+O(w), epsilon],
           [(epsilon/2)(1+O(w)),1]],
    M_C = [[q(w),epsilon],
           [epsilon(1+O(w)),1]],

where q(w)=(1+C)/A = w^(-1)(1+O(w)). Therefore N has diagonal 1/2+O(w),1+O(w^d), and both offdiagonals (3/2)epsilon(1+O(w)). Its two simple eigenvalue branches nu_- and nu_+ satisfy

    nu_-=1/2+O(w), nu_+=1+O(w^d),

and the projector onto nu_+ is

    Pi_+ = [[O(w^d),3epsilon(1+O(w))],
            [3epsilon(1+O(w)),1+O(w^d)]].

The projector formula is (N-nu_- I)/(nu_+-nu_-). Its first diagonal order follows from the determinant identity (N11-nu_-)(N22-nu_-)=N12 N21; the second from trace one. These are convergent Laurent/Puiseux estimates. In particular nu_- and nu_+ are analytic in w, since the characteristic polynomial has integer powers and simple roots at zero.

For large s choose a real lambda_s in [2^(s-1),2^(s+1)] solving

    q(1/lambda_s) nu_-(1/lambda_s)^s = 1.

Such a solution exists by continuity, since throughout this interval the left side is lambda_s 2^(-s)(1+O(s/lambda_s)). Every such choice has lambda_s~2^s. Using the exact balance here is essential for d>=4, where an O(s/lambda_s) error may exceed the critical scale.

Put lambda=lambda_s, k=floor(tau lambda^((d-1)/2)), z=lambda exp(u/k). All ensuing estimates are locally uniform in bounded complex u. By the analytic expansions,

    d/d(log z) log(q nu_-^s) = 1+O(s/lambda),

so q nu_-^s=1+u/k+o(1/k). Also nu_+^s=1+O(s/lambda^d), nu_-^s=O(1/lambda). From N^s=nu_-^s(I-Pi_+)+nu_+^s Pi_+, the period P=M_C N^s has entries

    P11 = 1+u/k+o(1/k),
    P12 = 3lambda epsilon (1+o(1)),
    P21 = 3epsilon (1+o(1)),
    P22 = 1+o(1/k).

Indeed the omitted high-phase contribution to P11 is O(q w^d)=O(lambda^(1-d))=o(1/k); the other diagonal errors are O(s/lambda^d). For P21 the contribution from M_C21 times N^s11 is O(epsilon/lambda), negligible compared with 3epsilon. The other offdiagonal estimates follow immediately from the projector formula.

Conjugate by F=diag(1,lambda^(-1/2)). Since epsilon~lambda^(-d/2) uniformly on bounded u-sets,

    F^(-1) P F = I + k^(-1) H_tau(u) + o(k^(-1)),
    H_tau(u) = [[u,3tau],[3tau,0]].

A standard matrix-power limit (telescoping against (I+H/k)^k and the uniform exponential norm bound) gives local uniform convergence of the normalized graph polynomials to

    tr exp(H_tau(u)) = 2 exp(u/2) cosh(sqrt(u^2/4+9tau^2)).

This expression is entire in u, interpreting cosh(sqrt(x)) by its power series. It has a simple zero at u=i sqrt(36tau^2+pi^2): there the square-root argument is -pi^2/4, the derivative of cosh(sqrt(x)) is sin(pi/2)/pi !=0, and u/2 !=0. Rouché therefore gives actual zeros u_s tending to this value. Expanding z=lambda exp(u_s/k) proves the stated root asymptotics. Since lambda grows exponentially in s, the construction also gives order Theta(s lambda^((d-1)/2)) and |z_s|=Theta((n/log n)^(2/(d-1))).

The d=4 case gives distance to the positive real ray asymptotic to sqrt(36+pi^2/tau^2)/sqrt(lambda), tending to zero. This disproves a fixed-width strip, which is strictly stronger than failure of a fixed-angle sector. It is consistent with the previously proved existence of a possibly narrowing zero-free open neighborhood.

## 3. Critical window at degree four

Use exactly the two-state cells and normalization of [degree-four-sector-agent17.md](degree-four-sector-agent17.md), now repeating the period of s entropy cells and one special cell k=floor(tau sqrt(lambda)) times, where lambda=2^s and z=lambda exp(u/k). The local exclusion proof works for arbitrary cell words. For the normalized matrices E,S there, in the same gauge,

    E = [[1+O(w),5w+O(w^2)],
         [5w+O(w^2),2+O(w)]],
    S = [[1+O(w),w+O(w^2)],
         [w+O(w^2),w+O(w^2)]].

These first-order coefficients follow by expanding the exact Q matrices: the entropy conditional Q01 has leading coefficient 5 at degree two, the special Q01 coefficient 1 at degree two. The spectral projector in that proof now has offdiagonal 5w+O(w^2). Hence

    (E^s)11=1+O(s/lambda),
    (E^s)12,(E^s)21=5lambda w(1+o(1)),
    (E^s)22=lambda(1+O(s/lambda)).

For P=E^s S, P11=1+O(s/lambda), P22=exp(-u/k)+O(s/lambda), P12=6w(1+o(1)), P21=6(1+o(1)). The conjugation F=diag(1,sqrt(lambda)) thus yields

    F^(-1) P F = I + k^(-1) [[0,6tau],[6tau,-u]] + o(k^(-1)),

because s/lambda=o(1/k). As above the normalized polynomial converges to the trace of the matrix exponential, with a simple zero at u=i sqrt(144tau^2+pi^2). The root has Im z/sqrt(Re z) tending to sqrt(144+pi^2/tau^2). The graph order is k(9s+7).

## 4. Critical window at degree three

Use the graph and matrices of [subcubic-sector-agent17.md](subcubic-sector-agent17.md), repeating the period of s entropy cells and one special k=floor(tau sqrt(lambda)) times, lambda=2^s, z=2lambda exp(u/k). The exclusion proof again applies to arbitrary cell words. Put delta=sqrt(w). Refine the analytic eigenvector p of E near eigenvalue two in that proof. The first-order entries of E are

    E_TT=2+2w, E_TB=2w, E_T0=2delta+O(delta^3),
    E_BB=1+O(w), E_B0=delta+O(delta^3), E_00=1+O(w).

The complementary eigenvector equation yields

    p_T=1+O(w), p_B=4w+O(w^2), p_0=2delta+O(delta^3).

Indeed p_0's leading term is 2delta; then p_B's numerator is 2w+delta(2delta)+O(w^2). The parity of these expansions follows from delta->-delta conjugation. Complete p by bilinear Gram–Schmidt on e_B then e_0 as before, giving Q with second column q_B=e_B+O(w) and third column q_0=e_0+O(delta). Then E_c=I+delta J+O(w), J=[[0,1],[1,0]], and

    E_c^s=I+s delta J+O(s^2 w)

uniformly, by the binomial expansion.

For S'=Q^T S Q the refined entries are

    S'_TT=2w+O(w^2), S'_TB=7w+O(w^2),
    S'_T0=O(delta^3), S'_BB=1+O(w),
    S'_B0=delta+O(delta^3), S'_00=O(w).

To verify the key coefficient seven, the B-coordinate of S p is w+4w+2w+O(w^2), from its T, B, 0 entries respectively. Orthogonalizing e_B changes its inner product with S p only by O(w^2). The 0-coordinate of S p is O(delta^3), and subtracting the O(delta) projection onto p preserves that order. The remaining entries follow from Q=I+O(delta), the displayed Gram–Schmidt refinements and the exact S entries.

Set P=diag(mu^s,E_c^s)S', where mu^s=lambda(1+O(s/lambda)), and conjugate by F=diag(1,lambda^(-1/2),lambda^(-1/2)). In the upper two-by-two block (T,B) of P'=F^(-1)PF we obtain

    P'_{[T,B],[T,B]}
       = I + k^(-1) [[-u,7tau/2],[7tau/2,0]] + o(k^(-1)).

For example the first diagonal is 2lambda w(1+O(s/lambda))=exp(-u/k)+O(s/lambda), the second is 1+O(s^2/lambda), and both offdiagonals are 7sqrt(lambda)w(1+o(1)). The cross row and column connecting this block to state 0 are O(s/sqrt(lambda)) and the 00-entry is O(s^2/lambda).

For completeness, the third state may be removed rigorously without amplifying its larger O(s/sqrt(lambda)) cross errors. Write P'=[[A,b],[c,d0]] in blocks of sizes 2,1. Its norm-distance from diag(I_2,0) is O(s/sqrt(lambda)), uniformly. The spectral projector onto eigenvalues near one, by the resolvent integral on |xi-1|=1/2 and the Neumann series, differs from diag(I_2,0) by O(s/sqrt(lambda)). Its invariant range is the graph of a row X=O(s/sqrt(lambda)) over the first two coordinates: the upper two coordinates of the projected coordinate columns form an invertible matrix near I. On this range the matrix is exactly A+bX, with correction O(s^2/lambda)=o(1/k). The remaining one-dimensional invariant subspace has eigenvalue O(s/sqrt(lambda)); its k-th power tends to zero. Thus the trace-power limit is the trace exponential of the displayed two-by-two first-order matrix, and has a simple zero at u=i sqrt(49tau^2+pi^2). Rouché, using the same nonvanishing analytic normalizers as in the earlier proof, gives actual roots. With z=2lambda exp(u/k), their Im z/sqrt(Re z) tends to sqrt(98+2pi^2/tau^2). The graph order is k(6s+5).

## 5. Scope

All statements are deterministic analytic constructions; no numerical root approximations are required. The generalized E-free theorem is the new qualitative strip obstruction; the smaller-degree critical windows give sharper approach rates than the previous sector counterexamples. These are companion improvements to the same original negative candidate, not separate verified original-problem counts. The source question is about fixed sectors, not optimal strip or parabola width. The new conclusions do not claim priority over all external literature, or settle the degree-three short-arm cases.