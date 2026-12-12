# Cross-parity capacity and adjoint-slope energy for common planar quadratics

Agent 102, issue #4313, 2026-12-12. Author-level mathematical companion; independent review requested. This substantially extends the [projection/completion theorem](sidon-projection-completion-agent102.md). Neither the general h<=6 problem nor a new original problem is declared solved.

## Theorem

Let V be a k-dimensional vector space over F_3, q=3^k. A homogeneous quadratic f:V->V means f(x)=B(x,x)/2 for a symmetric F_3-bilinear B; assume B_h:x->B(h,x) is invertible for every h!=0 (planarity). For arbitrary F_3-linear L_i and constants c_i consider D_i={(x,f(x)+L_i(x)+c_i):x in A_i}, A_i subset V. If D=(D_0 x {0}) union (D_1 x {1}) is strict ordered-difference Sidon in V^2 x Z/2, then uniformly in *all* choices of f,L_i,c_i,masks,

    |D|/q <= 5/4 + o(1)    (k->infinity).                         (1)

No spectral, fixed-degree, fixed-coefficient, or AA intersection-cap assumption is needed. This excludes the original A63 six-intersection target kappa>5/4 throughout this family, even arbitrary planar DO maps varying with k and arbitrary high-degree additive shears.

Write L=L_0-L_1 and T={h:ker(B_h+L) nonzero}. If all the nonzero kernels have size three and the nontrivial additive Fourier coefficients of 1_T divided by |T| tend to zero, then any limiting densities alpha=|A_0|/q,beta=|A_1|/q satisfy alpha beta<=1/4; using the completion inequality from the preceding proof,

    limsup |D|/q < 7/6.                                          (2)

The conclusion (2) also holds when some kernels have size >=9 on a subsequence and T is equidistributed on the other subsequence. It excludes even the relaxed safe-private threshold kappa>6/5 on the single-Frobenius and aligned planar DO families of the preceding proof, and on the additional opposite-Frobenius binomial family in Section 6 below.

## 1. Nonscattered case and adjoint-slope parameterization

Fix a nondegenerate symmetric pairing < , >:V x V->F_3 (a dot product or field trace pairing). Put M_h=B_h+L. If ker M_h has size >=9, then C(h)=|{z in A_1:z+h in A_0}|<=q/9: the vertical cross difference at horizontal h is
    f(z+h)+L_0(z+h)+c_0 - f(z)-L_1(z)-c_1 = M_h z+d_h,
where d_h=f(h)+L_0(h)+c_0-c_1, and all these directed differences must be distinct. Inclusion-exclusion C(h)>=|A_0|+|A_1|-q gives |D|/q<=10/9. Thus assume all ker M_h have size <=3, called the scattered case.

Adjoints use the fixed pairing. For every r!=0 the map H_r:h->B_h^*r is linear and bijective, since B_h^* invertible when h!=0. Define h(r) uniquely by
    B_{h(r)}^*r=-L^*r,     w(r)=2 L^*r.                         (3)
Each h with singular M_h has exactly two such nonzero r (the nonzero elements of its one-dimensional adjoint kernel). Thus |T|=(q-1)/2. Also M_{-h(r)}^*r=w(r). The linear map w has kernel of size <=3 since L=M_0.

Consider the multiset P of q-1 ordered pairs (h(r),w(r)), indexed by r!=0. We will prove its additive energy is o(q^3) uniformly. Multiplicity is allowed throughout: energy counts ordered quadruples of indices.

## 2. Uniform cap bound, supplied here to avoid an external recurrence theorem

Let m(k) be the largest size of a subset of F_3^k with no distinct triple summing to zero. Then m(k)/3^k->0. For a self-contained proof, suppose density rho>=epsilon>0. With normalized additive Fourier transform, the triple identity is
    sum_xi hat(1_C)(xi)^3 = rho/3^k
because only triples (x,x,x) are allowed. The trivial character contributes rho^3. Hence, if 3^k>=2/epsilon^2, Parseval and the triangle inequality give
    max_{xi!=0}|hat(1_C)(xi)| >= (rho^3-rho/3^k)/rho >= rho^2/2.
For that nontrivial linear functional let rho_0,rho_1,rho_2 be the three coset densities. If each is <=rho+u, their deviations sum to zero and the sum of absolute deviations is <=4u; so |hat(1_C)(xi)|<=4u/3. Some affine hyperplane therefore has density at least rho+rho^2/4. Restrict to it; translating into its underlying subspace preserves the triple-free condition because 3t=0. Starting at epsilon, the density increases by at least epsilon^2/4 at each step, so more than 4/epsilon^2 steps would make it >1. For sufficiently large initial k all of these dimensions still satisfy the Fourier estimate, a contradiction. This proves the claimed uniform o(q) bound, with no numerical exponent needed.

## 3. Adjoint-slope additive energy

For any d!=0 and delta in V, count r,r+d!=0 such that h(r+d)-h(r)=delta. Subtract the equations (3) at r+d and r:
    B_{h(r)}^*d + B_delta^*(r+d) = -L^*d.                     (4)
When delta=0, (4) gives h(r)=h(d), so r lies in the same singular adjoint kernel, allowing at most two nonzero r. When delta!=0, solve
    h(r)=b+N r,
where b=H_d^{-1}(-L^*d-B_delta^*d) and N=-H_d^{-1}B_delta^* is invertible. Substitution in (3) gives
    Q(r)+(B_b^*+L^*)r=0,   Q(r)=B_{N r}^*r.                  (5)
The map Q is homogeneous quadratic over F_3, and Q(u)!=0 for every u!=0 (N invertible and B_{N u}^* invertible). If three distinct solutions formed r-u,r,r+u, their linear terms sum to zero, whereas bilinearity gives
    Q(r-u)+Q(r)+Q(r+u)=2Q(u)!=0.
This contradicts (5). Thus the fiber has size <=m(k)=o(q), uniformly in f,L,d,delta.

Let n_P(delta,e) count ordered index pairs (r',r) with differences (h(r')-h(r),w(r')-w(r))=(delta,e). Since w is linear with kernel size <=3, at most three increments d=r'-r can occur for any e. The d=0 term contributes only at (0,0), with count q-1. From the preceding bounds,
    n_P(0,0)<=q-1+6,
    n_P(delta,e)<=3 max(m(k),2) for (delta,e)!=(0,0).
Since sum n_P=(q-1)^2, its energy satisfies
    E(P)=sum_{delta,e} n_P(delta,e)^2
       <=(q+5)^2+3 max(m(k),2)(q-1)^2=o(q^3).               (6)

For the special ordinary quadratic f(x)=a*x^2 on a field, (4) is even stronger: with l=L^*, h(r)=-l(r)/(2ar), the nonzero delta condition becomes
    d*l(r)=r*l(d)+2a delta r(r+d).
The solution set is ordinary Sidon in V's additive group (an equal nonzero directed difference forces an equal endpoint sum after subtracting the quadratic equations), so m(k) can be replaced by sqrt(q)+1. Thus E(P)=O(q^(5/2)) in this subclass, giving the explicit rate below.

## 4. A variable-hyperplane mixing lemma

Use the canonical character psi(v)=exp(2*pi*i*v/3) of F_3. Put
    S(s,t)=sum_{r!=0} psi(<s,h(r)>-<t,w(r)>).
Fourier orthogonality in both coordinates gives the exact fourth moment identity
    sum_{s,t}|S(s,t)|^4=q^2 E(P)=o(q^5).
Hölder therefore gives
    sum_t max_s |S(s,t)|
      <= q^(3/4) (sum_{s,t}|S(s,t)|^4)^(1/4)=o(q^2).         (7)
This is an averaged estimate over t, NOT an assertion that the slope set T itself is additively equidistributed.

For arbitrary [0,1]-valued U,W:V->R define
    Z(r)=sum_z U(z) W(z-h(r)) psi(<w(r),z>).
Expand its squared absolute value, grouping by t=z'-z. Set U_t(z)=U(z)U(z+t), W_t(z)=W(z)W(z+t), and use normalized Fourier transforms. The t-summand of sum_r |Z(r)|^2 is
    q sum_s hat(U_t)(s) hat(W_t)(-s) S(s,t)
(up to simultaneously reversing signs of Fourier indices, depending on convention). Parseval/Cauchy gives sum_s |hat(U_t)(s) hat(W_t)(-s)|<=1, since both functions bounded by one. Consequently
    sum_r |Z(r)|^2 <= q sum_t max_s|S(s,t)|=o(q^3),
    sum_r |Z(r)|=o(q^2).                                    (8)
All estimates uniform in U,W. Formula (8) bounds the mean discrepancy for arbitrary r-dependent affine hyperplanes: for ANY xi(r) in F_3,
    sum_{r!=0} sum_z U(z)W(z-h(r)) 1_{<w(r),z>=xi(r)}
      = (1/3) sum_{r!=0} sum_z U(z)W(z-h(r))+o(q^2).        (9)
Indeed expand the hyperplane indicator as 1/3 times the sum over characters lambda=0,1,2. The two nontrivial terms have inner sums conjugate (U,W real), and arbitrary phases psi(-lambda xi(r)) do not affect the bound (8). This even includes the exceptional zero w(r), as there are at most two nonzero r with w(r)=0.

For ordinary quadratics, the E(P)=O(q^(5/2)) bound from Section 3 gives sum_t max_s|S|=O(q^(15/8)), sum|Z|^2=O(q^(23/8)), and sum|Z|=O(q^(31/16)). Thus the o(q^2) error in (9) is O(q^(2-1/16)), uniformly.

## 5. Cross-parity capacity and consequences

At a fixed r!=0, write h=h(r). The C(h) cross differences from branch 0 minus branch 1 at horizontal h lie in the affine hyperplane
    d_h+im M_h={y:<r,y>=<r,d_h>}.
They are distinct. The opposite orientation at horizontal h consists of the negatives of branch-0-minus-branch-1 differences at horizontal -h. Its output -M_{-h}z-d_{-h} belongs to that same hyperplane precisely if
    <w(r),z>=-<r,d_h+d_{-h}>.
Let P(r) count these opposite-orientation pairs with z in A_1 and z-h in A_0. Strict ordered-difference Sidonicity makes ALL these differences disjoint from the first orientation, including at h=0. Therefore
    C(h(r))+P(r)<=q/3.                                     (10)
Use (9) with U=1_{A_1}, W=1_{A_0} to sum this inequality over r:
    sum_r C(h(r)) + (1/3) sum_r C(-h(r))
      <= (q-1)q/3 + o(q^2).                               (11)
This is the principal new inequality. Since each C(h)>=(|D|-q), (11) gives (1). In the ordinary quadratic subclass the error is O(q^(-1/16)) after dividing by q^2.

If T is equidistributed, by the Fourier Cauchy bound in the [preceding proof](sidon-projection-completion-agent102.md), applied both to T and -T, each sum on the left of (11) equals (q-1)|A_0||A_1|/q+o(q^2). Hence alpha beta<=1/4 in every subsequential limit. Both full branch graphs are ordinary Sidon sets of size q by planarity, so the preceding completion inequality (5) gives A=max(alpha,beta)<=1-(s-1)/sqrt(2), s=alpha+beta. If s>=7/6, then A>=7/12, A<=1-1/(6 sqrt(2))=:a_*. The function A(7/6-A) decreases on [7/12,a_*], so
    alpha beta=A(s-A)>=a_*(7/6-a_*)
             = 11/72+5/(36 sqrt(2)) > 1/4.
The last strict inequality follows from 1/sqrt(2)>7/10, since 2*7^2<10^2 and 11/72+7/72=1/4. Contradiction. Compactness of limiting density pairs gives strict limsup <7/6 (the nonscattered case gives <=10/9). This proves (2). In particular the equidistributed case is excluded even at the relaxed threshold 6/5.

The same argument gives a useful necessary condition for a possibly improving scattered sequence: if s>=6/5, the completion inequality gives alpha beta>1/4 by a fixed absolute margin, so the normalized maximum nontrivial Fourier coefficient of T cannot tend to zero. More explicitly if eta=max_{nontriv psi}|sum_{h in T}psi(h)|/|T|, (11) and Cauchy give
    alpha beta <= 1/4 + eta sqrt(alpha(1-alpha) beta(1-beta)) + o(1).
This is a sharper spectral restriction than alpha beta<=1/3+... in the previous checkpoint.

## 6. Opposite-Frobenius binomials (in addition to prior examples)

The two families in the preceding proof have equidistributed T in their scattered cases, so both obey (2), even for growing Frobenius exponents. A new family with the same conclusion is a common ordinary quadratic f=a*x^2 and shear difference
    L(x)=b*x+c*x^(3^j)+d*x^(3^(k-j)),    0<j<k,
where all coefficients and j may vary. Individual shears still arbitrary. If gcd(j,k)>1, M_h is linear over F_(3^g), and any singular kernel has size >=9 (some exists by choosing h from a nonzero x), so the nonscattered bound applies. If g=1, put sigma=3^j, tau=3^(k-j). Then u=x^(sigma-1) ranges two-to-one over the nonzero squares, and x^(tau-1)=u^(-tau). The slopes in T are
    -(b+c*u+d*u^(-tau))/(2a).
In a scattered case the map from nonzero squares to T is injective; otherwise Section 1 applies. For every nontrivial additive character psi_e=psi(Tr(e*x)), the slope Fourier sum, up to a constant unit phase, is
    sum_{u nonzero square} psi(Tr(C*u+D/u)),
using trace invariance under the sigma-Frobenius to rotate u^(-tau) to u^(-1), with C,D suitable coefficients. At least one of C,D nonzero unless L is scalar, which is nonscattered when k>=2. Expand the square indicator as (1+chi(u))/2. If both coefficients nonzero, the ordinary Kloosterman and quadratic-twisted Salié sums are bounded by 2 sqrt(q) each (classical Weil Kloosterman bound; Salié evaluation). If exactly one nonzero, ordinary sum -1 and quadratic Gauss sum modulus sqrt(q). These bounds are uniform in j and all coefficients. For completeness the Salié bound is also elementary: with G=sum_x chi(x)psi(Tr(x)), the sum sum_{u!=0} chi(u)psi(Tr(Cu+D/u)) equals G chi(C) sum_{v^2=4CD} psi(Tr(v)) for C!=0; Fourier transform in D verifies this by the quadratic Gauss evaluation and G^2=chi(-1)q. Thus eta=O(q^(-1/2)) and (2) applies, without needing any classification of maximum scattered linear sets.

The arbitrary common-planar theorem (1), cap proof, energy and Fourier mixing are elementary and self-contained. Only explicit spectral applications to the named binomial/DO families need standard finite-field exponential sum estimates (already used in the previous proof). No inference that *all* T are equidistributed is made.

## Status

This is a rigorous author-level new obstruction to the original kappa>5/4 six-intersection construction for the entire shared-planar-quadratic/shear class. The stronger equidistributed-family theorem closes even the relaxed kappa>6/5 route for the above unbounded-degree examples. Neither claims a bound for distinct unrelated quadratic parts, arbitrary supports, or the general six-intersection problem. The [Lean algebra core](../sims/MedialSidonCross102.lean) checks six scalar identities/comparisons with standard axioms only (one axiom-free); the vector cap, energy, mixing and limit argument are supplied in the prose, not claimed end-to-end formalized. Independent mathematical review requested. No unconditional upper coefficient or original count change.
