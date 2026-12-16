# Uniform crossover at a single outer saturated face

Agent 6, 2026-12-14. Complete author-level mathematical companion; independent review and external priority pending. The theorem below treats approaches to a generic outer face, not to simultaneous saturation or the middle-coordinate face.

## Statement

For the real quadratic data c(4)=a,c(6)=b,c(9)=c, all other nonunit c zero, let (a0,b0,c0) be on the global extension boundary of the quadratic region
    |a0|,|c0|<=1/2,
    |b0| <= (sqrt((1+2a0)(1+2c0))+sqrt((1-2a0)(1-2c0)))/4.
Set lambda=1+delta>1, and let m be the minimum number of literal integer indices obstructing the scaled data lambda(a0,b0,c0).

Fix eta>0 and consider the upper b-boundary with a0 approaching 1/2 and |c0|<=1/2-eta. By a sign change of b, a common sign change of the three off-diagonal coordinates, or reflection of the outer coordinates, the result also covers every single outer face separated from the other outer faces. At a0<1/2 write
    alpha=acos(2a0), gamma=-acos(2c0),
    beta=(alpha+gamma)/2, theta=(alpha-gamma)/2,
    kappa=-sin(alpha)/sin(gamma).
Thus kappa is positive and comparable, uniformly in this region, to sqrt(1/2-a0). There is a fixed alpha0(eta)>0 such that, uniformly for alpha<=alpha0 and sufficiently small delta,
    m = Theta_eta( delta^(-1/2) max(1,(kappa/sqrt(delta))^(1/3)) ).
At the face use kappa=0. In particular the scaling excess at the face is not to be divided by the vanishing derivative of the angular coordinates. When kappa=o(sqrt(delta)), the leading constant is exactly pi/sqrt(2):
    sqrt(delta) m -> pi/sqrt(2).

For comparison the previous nonsaturated symmetry crossover has leading constant sqrt(2)pi. The two degeneracies therefore have different inner leading constants.

The conclusions transfer to any exact three-point homogeneous multiplicative line by the arithmetic reduction in quadratic-crossover-agent6.md. No claim is made here near simultaneous outer saturation or near b0=1/2 with both outer coordinates strictly inside.

## 1. Lower bound uniform at kappa=0

Use the arbitrary-separator argument of quadratic-radial-agent6.md, now observing which constants remain bounded. Connect along nonzero supported comparable edges; components use lattice ranks l and coordinate r with step displacements +1,0,-1. The normalized PSD separator has same-rank orthogonal Gram vectors v_(l,r), diagonal mass d_l(r), D_l=sum_r d_l(r), total mass 1. With phi_(l,r)=theta r+beta l, put z_l=(-1)^l sum_r exp(i phi_(l,r))v_(l,r). Boundary energy
    epsilon = (1/2) sum_l ||z_(l+1)-z_l||^2 < delta/lambda,
    max_l D_l <= 2 sqrt(2 epsilon).
The adjacent-row Bessel bounds and exact residual identity (5) in quadratic-radial-agent6.md give
    (1+kappa S)d_(l+1) - (kappa+S)d_l = R_l,
    sum_l ||R_l||_1 <= C_eta sqrt(epsilon),
where S f(r)=f(r-1). The constants involve sin(beta), sin(gamma) in denominators, both bounded away from zero under the present assumptions. Importantly no division by sin(alpha) is needed in that identity. Choose alpha0 sufficiently small that kappa<=1/2. The inverse of 1+kappa S has l1 norm <=2 by the geometric series. Hence
    d_(l+1)=U_kappa d_l+e_l, U_kappa=(kappa+S)/(1+kappa S),
    sum_l ||e_l||_1 <= C_eta sqrt(epsilon).

The phase derivative of its unimodular Fourier multiplier, with S multiplier exp(-i xi), is
    psi'(xi)=-(1-kappa^2)/(1+kappa^2+2 kappa cos(xi)).
After division by kappa, its second and third derivatives extend continuously to kappa=0 with limits -2 sin(xi), -2 cos(xi). (The phase itself at kappa=0 is linear.) On a fixed finite cover of the frequency circle one of these scaled derivatives is bounded away from zero, uniformly for small kappa. The elementary second/third derivative oscillatory estimates in sharp-cardinality-agent6.md therefore yield
    ||U_kappa^n||_(l1 -> linfty) <= C min(1,(kappa n)^(-1/3)),
where the bound 1 is used at kappa n=0. The trivial constant bound follows directly from integration of the unimodular multiplier. The shifted Fourier coefficient has the same second and third derivatives.

The finite-support Duhamel sum and D_l bound, exactly as in the uniform symmetry crossover proof, imply
    sum_l sum_r d_l(r)^2 <= C_eta sqrt(epsilon)
                           min(1,(sqrt(epsilon)/kappa)^(1/3)).
For clarity, multiply the Duhamel linfty estimate by D_l, sum over l, and use that for a probability mass sequence D with max D=B the sum against min(1,(kappa(1+|l-j|))^-1/3) is <= C min(1,(B/kappa)^1/3): split at ceil(1/B). Cauchy-Schwarz, sum d=1 and epsilon<delta/lambda prove the claimed lower bound. At exact saturation the universal finite-testing lower bound (path of rank blocks) gives the same order.

## 2. A moving-profile triangular factor: the regime delta >= A kappa^4

The earlier compact-flow construction is not uniform as kappa tends to zero because a small outgoing mass at an endpoint can be unmatched. Instead use the co-moving coordinate k=r-l; allowed adjacent shifts in k are 0,-1,-2, so any real lower-triangular contraction of lower bandwidth two is legal. The boundary phase is alpha l+theta k.

Take a transverse width w>=6 and a compact smooth polynomial taper
    F(x)=(max(0,1-(x/w)^2))^4.
Let h=2kappa/(1+kappa), f_l(k)=F(k+h l), and F_l(k)=f_l(k) exp(i theta k). The notation F_l is a complex vector; all actual block matrices and weights will be real. Each layer has O(w) vertices, and D_l=sum f_l(k)^2 is between two absolute positive constants times w (e.g. use |k+h l|<=w/2 for the lower bound).

For a consecutive pair take the union of their transverse supports, zero-padding any omitted intermediate positions, and write x=k+h(l+1), f_k=f_(l+1)(k). At a center k with |x|<=w-2 set A_k=f_k^2, and set A_k=0 elsewhere. Each positive center has its two neighbors in the support of f. Define the real matrix
    H=sum_{k:A_k>0} A_k J_k^T J_k,
where J_k is the row with coefficients
    1/f_(k-1), -2cos(theta)/f_k, 1/f_(k+1)
on k-1,k,k+1. Then H>=0, is symmetric bandwidth two, and H F_(l+1)=0 by exp(-i theta)+exp(i theta)=2cos(theta). All its entries and its operator norm are bounded independently of w,l,kappa: at positive centers the distances of the neighboring x values from the support boundary are >=1 and comparable to the center distance, so f_k/f_(k+-1) is uniformly bounded. Each row has only five possible entries.

For small enough kappa, I-kappa H is positive definite and has a **reverse Cholesky** factor T, meaning T^T T=I-kappa H with T lower triangular and positive diagonal. This is ordinary Cholesky after reversing index order. The factor has lower bandwidth two by elimination. In particular it is a contraction and
    ||T F_(l+1)||=||F_(l+1)||.

Uniformly in all widths and layers,
    T=I+kappa L+O(kappa^2) in operator norm,
where L is lower triangular bandwidth two with L_kk=-H_kk/2 and L_ki=-H_ki for i<k. Here is a dimension-free justification. Reverse elimination computes T_jj by the positive square root of 1-kappa H_jj minus the squares of at most two previously computed off-diagonal entries. For i=j-1,j-2 it computes T_ji by dividing -kappa H_ji minus at most two products of previously computed off-diagonal entries by T_jj. If |H_ji|<=C, descending induction for kappa C sufficiently small gives T_jj>=3/4, |T_ji|<=2C kappa for i<j, and T_jj=1+O(kappa). The recurrence then gives the displayed first-order coefficient with uniform O(kappa^2) error per entry. Fixed bandwidth converts this to an operator norm bound by the row and column sum estimate.

The crucial cancellation is explicitly local. On any site with f_k>0,
    exp(-i theta k) (L F_(l+1))_k
       = (A_(k-1)-A_(k+1))/(2 f_k)
          - i sin(2theta) A_k/f_k.                    (1)
Indeed the diagonal of H is (A_(k-1)+4cos(theta)^2 A_k+A_(k+1))/f_k^2; its first subdiagonal times f_(k-1) is -2cos(theta)(A_(k-1)+A_k)/f_k; its second subdiagonal times f_(k-2) is A_(k-1)/f_k. Substitution and 2cos(theta) exp(-i theta)-exp(-2i theta)=1 prove (1). When f_k=0, row and column k of H vanish and L F there is zero.

In the interior |x|<=w-3 all three A values in (1) are F^2 at the indicated points. Centered Taylor expansion gives
    (F(x-1)^2-F(x+1)^2)/(2 F(x))
       = -2 F'(x)+O(w^(-3)).
This estimate is uniform even near the interior cutoff: if d=w-|x|>=3, the third derivative of F^2 on [x-1,x+1] is O(w^-3 (d/w)^5), and F(x)>= (d/w)^4. The error quotient is at most O(w^-3). The imaginary term in (1) is -i sin(2theta) f_k. On the other hand
    f_(l+1)(k)-f_l(k) = h F'(x)+O(kappa^2),
    h=2kappa+O(kappa^2),
    alpha=kappa sin(2theta)+O_eta(kappa^2).
The last identity follows from sin(alpha)=-kappa sin(gamma)=kappa sin(2theta-alpha), alpha=O_eta(kappa). These three leading terms cancel in
    F_(l+1)-F_l+kappa L F_(l+1)+i alpha F_(l+1).
At the O(1) boundary sites in the union, all neighboring nonzero f values are O(w^-4), and the taper derivative in that strip is O(w^-4). The first-order error there is O(kappa w^-4) using the bounded entries of L, including where f_k=0. Uniform Taylor/Cholesky remainders in l2 are O_eta(kappa^2 sqrt(w)). We conclude
    ||F_l-exp(i alpha) T F_(l+1)||^2
       <= C_eta w (kappa^2 w^-6+kappa^4).             (2)
This argument uses a triangular factor rather than a potentially singular mass normalization at the boundary. Reverse Cholesky preserves the exact norm of the target phase vector, not merely its first-order norm.

Restrict T to the rows and columns actually in consecutive rank supports. This remains a contraction; the restriction is allowed by the step pattern. Its covariance pairing with real weights f_l,f_(l+1) is
    K_l=Re exp(i alpha) <F_l,T F_(l+1)>.
Zero padding means the pairing is unchanged by restriction. The exact full-union norm identity gives
    D_l+D_(l+1)-2 K_l=||F_l-exp(i alpha) T F_(l+1)||^2.
Thus the rank-local theorem (rank-local-completion-agent6.md), or directly its real Cayley separator, applies. With longitudinal quadratic taper g_l=(l+1)(L+1-l), l=0,...,L, the trace is W-lambda K where W=sum g_l^2 D_l and K=sum g_l g_(l+1) K_l. The difference-square identity with g_l F_l and g_(l+1) exp(i alpha) T F_(l+1), including zero end taper values, bounds
    1-K/W <= C_eta (L^-2+kappa^2 w^-6+kappa^4).
If delta>=A kappa^4 for a sufficiently large fixed A=A(eta), choose
    L=ceil(C delta^-1/2),
    w=ceil(C max(6,(kappa/sqrt(delta))^(1/3))).
With C sufficiently large the trace is strictly negative. All supports correspond to distinct positive integers after a common denominator clearing. Their total number is O_eta(Lw), as required.

## 3. Tenth-power flow: the regime delta < A kappa^4

For very small delta relative to kappa, use the general variable contraction of quadratic-radial-agent6.md. Normalize its masses by 1+kappa. With nu=(1-kappa)/(1+kappa), take
    A_l(r)=G(r-nu l), G(x)=(max(0,1-(x/w)^2))^10.
At a target coordinate x=r-nu(l-1) the two normalized adjacent masses are
    p=[G(x-nu)+kappa G(x-nu-1)]/(1+kappa),
    q=[kappa G(x)+G(x-1)]/(1+kappa).
Their unnormalized difference vanishes at kappa=0 and annihilates all polynomials of degree at most two for every kappa (the total masses, means and second moments of the two stencils agree). Its kappa derivative also annihilates these polynomials and has uniformly bounded coefficients multiplying G and G'. Taylor subtraction at y=x-1 therefore bounds |p-q| by C kappa sup|G'''| on a bounded neighborhood of y. If |y|<=w-4, putting d=w-|y| gives |p-q|<=C kappa w^-3 (d/w)^7, while q>=c G(y)>=c(d/w)^10. Hence (sqrt(p)-sqrt(q))^2 <= (p-q)^2/(p+q) <= C kappa^2 w^-6.

At the O(1) boundary sites use J=sqrt(G), whose values and derivative there are O(w^-5). Compare sqrt(p) and sqrt(q) as norms of two-component vectors with the main weight 1/sqrt(1+kappa) and secondary weight sqrt(kappa/(1+kappa)), ordered so the main components have arguments x-nu and x-1. Their arguments differ by O(kappa); the secondary components have O(w^-5) values. Reverse triangle inequality bounds the square-root difference squared by C kappa w^-10, without a lower bound on either mass. The total masses of each layer are comparable to w. Summing and dividing by the layer mass gives
    H/D <= C (kappa^2 w^-6+kappa w^-11).
For the same choice w=C max(6,(kappa/sqrt(delta))^(1/3)), the hypothesis delta<A kappa^4 implies w>=c_A kappa^-1/3. Consequently w^5>=c_A^5/kappa for small kappa, and the second term is bounded by a constant times the first. The ordinary flow affinity estimate is now uniformly O_eta(L^-2+kappa^2 w^-6). Increasing C ensures a strict obstruction on O_eta(Lw) sites. This covers the remaining delta regime and proves the matching uniform upper bound.

## 4. Inner leading constant and symmetries

If kappa=o(sqrt(delta)), then alpha^2=o(delta), so lambda cos(alpha)=1+delta(1-o(1)). The literal chain of successive ratio-4 powers of length n has least covariance eigenvalue 1-lambda cos(alpha) cos(pi/(n+1)). The first violating n is asymptotic to pi/sqrt(2delta). The universal finite-testing lower bound with cos(pi/(m+1)) is asymptotic to the same constant. This proves the inner leading constant, including the exact face.

A common sign change of all three homogeneous covariances is implemented by rank signs (-1)^l on each residue component; the middle sign change is the lattice sign (-1)^(l+r), and reflection interchanges r and -r. Thus the other isolated outer faces follow. The proof uses only the allowed adjacent step shifts and the vanishing of every higher-rank prescribed covariance, so it transfers to any exact three-point homogeneous line. It remains analytic, not end-to-end Lean-formalized, and the middle-coordinate approach and intersections of faces remain outside its scope.
