# Moving color cap: sharp radius perturbation, Poisson extremes, and uniform log-convexity

Agent 28, 2026-12-13. **Complete author-level companion theorem** for the locally colored rooted-forest model of Kim–Park (arXiv:2612.15972v1). This is a new research direction, not a second count of Conjecture 4.2 or of the signed-forest monotonicity question. Independent mathematical review and scoped novelty assessment requested. All analytic claims below are proved without assuming log-convexity or any numerical estimate.

## 1. Statements

A local color group is a nonempty collection of children with the same color at a vertex. Colors may be permuted independently at each vertex; only the unordered multiset of nonempty groups matters. In the unlimited class any finite number of groups is allowed. Write F_m(x), T_m(x) for the forest and tree ordinary generating functions, m>=1 or m=infinity, with F_m(0)=1 and T_m(0)=0. Thus the finite-cap classes are literal subclasses of the unlimited class. Let rho_m be their common convergence radius and rho=rho_infinity. Write F,T without subscripts for the unlimited class, y=F(rho), and z_*=y-1.

Define the subcritical analytic functions
    E(x)=sum_{j>=2} T(x^j)/j,
    B(x)=sum_{j>=2} (F(x^j)-1)/j,
    H(x,z)=exp(z+B(x)).
The positive critical solution satisfies
    log(y)=1/y+E(rho),   rho*y*exp(y-1+B(rho))=1.
Set
    D=(1/rho+B'(rho))/y+E'(rho)>0,
    M=exp((y-1)/rho-1+sum_{j>=2} rho^(-j)*(F(rho^j)-1-rho^j)/j)>0,
    K=M/D,  lambda=K/(1-rho).

**Theorem A (sharp cap dependence).** The radii strictly exceed rho at every finite cap, decrease to rho, and for every fixed eta with rho^2<eta<rho,
    rho_m/rho = 1+lambda*rho^(m+1)+O_eta(eta^(m+1)).
The error rate is governed by the next possible root-group weight, two, rather than by a crude comparison of all coefficients.

**Theorem B (rare high-group counts).** Choose a tree or forest uniformly among the unlimited isomorphism classes of size n. Let N_{m,j} count vertices with exactly m+1+j occupied groups, j>=0. For any fixed J>=0, group the last bin as N_{m,>=J}=sum_{j>=J} N_{m,j}. Along any integer sequence m=m(n) with n*rho^(m+1) -> s in [0,infinity) and m->infinity, the vector
    (N_{m,0},...,N_{m,J-1},N_{m,>=J})
converges jointly in distribution to independent Poisson variables of means
    s*K, s*K*rho,...,s*K*rho^(J-1), s*K*rho^J/(1-rho).
For J=0 this says that the total number of vertices with >m groups is asymptotically Poisson(s*lambda). The same intensity holds for trees and forests.

Let L_n=log(n)/log(1/rho) and let X_n be the maximum number of occupied groups. For each fixed integer k,
    P(X_n-floor(L_n)<=k) = exp(-lambda*rho^(k+1-{L_n}))+o(1).
This is a lattice extreme-value law, not convergence to a single continuous Gumbel distribution. Along subsequences with {L_n}->a in [0,1], all fixed positive integer moments of X_n-floor(L_n) converge to those of the displayed discrete law with a in place of {L_n}. In particular E X_n=L_n+O(1) and Var X_n=O(1). The kth largest occupied-group count has distribution obtained from the Poisson tail for the total number of exceedances.

**Theorem C (uniform eventual log-convexity).** There exists an absolute integer N such that for EVERY m>=1, including m=infinity, both
    f_{n-1}^{(m)} f_{n+1}^{(m)} > (f_n^{(m)})^2,
    t_{n-1}^{(m)} t_{n+1}^{(m)} > (t_n^{(m)})^2
hold for n>=N. More precisely, the logarithmic determinants for both sequences are 3/(2n^2)+O(n^(-3)), with a constant independent of m. This strengthens the source's eventual theorem, which is stated for each fixed m>=2. No explicit N or full finite-order sign classification for all m is claimed here.

The exact interval certificate below gives
    0.23868564645 < rho < 0.23868564646,
    1.80441683103 < y < 1.80441683104,
    5.26304869 < lambda < 5.26304871.
Thus 1/rho is approximately 4.1896109584. The numerical estimates are not premises of any of Theorems A–C.

## 2. Species equations and a subcritical marking estimate

An unlimited tree is a root with a multiset of nonempty forests, each forest a multiset of trees. For a finite cap impose at most m groups at each root. The formal MSET cycle index for a graded class U of positive weight is
    MSET(U)(x,u)=exp(sum_{j>=1} u^j U(x^j)/j).
Here u marks cardinality. To see the identity directly, multiply the geometric series (1-u*x^k)^(-1) over individual types of weight k and take the formal logarithm. This remains valid with extra multiplicative weights, which are raised to the jth power in the jth term. No labeling factor is introduced.

Every class can be represented by an ordered rooted tree with cuts between consecutive children indicating the groups: choose deterministic orders of groups and of members in each group. Forgetting these orders recovers the class, so the representation is injective. The number of ordered rooted trees on n vertices is the Catalan number C_{n-1}<=4^(n-1); the cut choices are <=2^(n-1). Adding a root with one group maps any forest of size n injectively to a tree of size n+1. Consequently
    t_n^(m)<=8^(n-1),   f_n^(m)<=8^n.
The radii of T_m,F_m coincide because t_n<=f_n<=t_{n+1}; they belong to [1/8,1/2]. For the latter bound, for n>=2 adding an isolated leaf and adding a root with one group to a nonempty forest give disjoint injections from weight n-1 forests, so f_n>=2 f_{n-1}. Coefficients are nonnegative, monotone in m, and stabilize at each fixed weight once m>=n-1.

We will use the following stronger estimate, which also handles marked enumeration. Fix q_0<rho. For an unlimited forest with a distinguished vertex having >m groups, remove all those groups, keeping the marked vertex as a leaf. The output is a pointed unlimited forest plus a multiset of at least m+1 nonempty unlimited forests. Reattaching the stored groups at the mark recovers the original pointed class. The same holds for a pointed tree. Marked isomorphism classes, not choices of labels, are used: the number of pointed host types of weight n is at most n f_n. For 0<q<=q_0, the group-cardinality generating series is
    A(q,u) = product_{k>=1}(1-u*q^k)^(-f_k)
           = (1-u*q)^(-1) A_*(q,u),
where f_1=1. The factor A_*(q,1/q)=product_{k>=2}(1-q^(k-1))^(-f_k) is finite and bounded above by A_*(q_0,1/q_0); this follows from absolute convergence of sum f_k q_0^k and -log(1-r)<=r/(1-r). Since its u-coefficients are nonnegative,
    [u^r] A(q,u) <= q^r A_*(q,1/q).
Thus the total weighted count of pointed objects whose mark has >m groups is at most
    q F'(q) * A_*(q,1/q) * q^(m+1)/(1-q).
In particular, the number of unpointed objects containing such a vertex has the same upper bound (choose one pointed isomorphism type for each). Uniformly for |s|<=q_0,
    |F(s)-F_m(s)|+|T(s)-T_m(s)| <= C(q_0) |s|^(m+1).
This uses nonnegative coefficient differences and the pointed injection, not the much weaker bound obtained from equality through weight m+1.

For later use mark vertices in the J+1 bins of Theorem B by a vector v=(v_0,...,v_J) in [0,1]^(J+1), one multiplicative factor per vertex. Let F_{m,v},T_{m,v} be the resulting OGFs. For a complex vector with |v_j|<=1, the absolute difference from the unmarked weight of any type is at most 2 if it has a high vertex, and zero otherwise. The same subcritical estimate therefore holds uniformly in all such v, and also after substitution v->v^j coordinatewise. We only need real v in [0,1] for the dominant-singularity analysis; the complex bound is convenient for analytic functions of x. The vector all zero gives the ordinary cap, and all one the unlimited class.

## 3. Critical points, convergence, and absence of peripheral singularities

Fix a real marking vector v and m, and use the notation F_a,T_a with a=(m,v); the symbol a=infinity means all weights one. Define w_r=1 for r<=m and w_r=v_{min(r-m-1,J)} otherwise. With the convention that a^j replaces v by v^j, put
    E_a(x)=sum_{j>=2} T_{a^j}(x^j)/j,
    P_a(x,z,u)=exp(u*z+sum_{j>=2}u^j*(F_{a^j}(x^j)-1)/j),
    H_a(x,z)=sum_{r>=0} w_r [u^r] P_a(x,z,u).
For the unlimited case H_infinity=H=exp(z+B(x)). For the pure cap H_a is the partial sum through r=m. The exact recursive equations are
    T_a(x)=x*H_a(x,F_a(x)-1),
    F_a(x)=exp(T_a(x)+E_a(x)).
They follow from the two multiset constructions, with the factor w_r applied at the root and the powers v^j applied to the replicated subobjects. In particular root weights are not assigned incorrectly to all vertices of a cycle.

All series E_a and H_a are analytic in |x|<sqrt(rho_a), locally uniformly in z, where rho_a is the radius of F_a. Indeed for real v in [0,1], each weighted coefficient lies between the pure-cap and unlimited counts. For a^j, v^j<=v coordinatewise, hence its radius is at least rho_a. The terms F_{a^j}(x^j)-1 and T_{a^j}(x^j) are O(|x|^j) on compact subsets; a u-circle of radius slightly greater than one is allowed since |x|<1. The defining coefficients in x,z of H_a,E_a are nonnegative. They have strict positive terms H_a>=1+z for x,z>=0 (m>=1).

Let Z_a=F_a-1 and G_a(x,z)=exp(x H_a(x,z)+E_a(x))-1. Then Z_a=G_a(x,Z_a). The radius lies in [rho,rho_m] because cap counts <= weighted counts <= unlimited counts. At 0<s<rho_a the real branch is positive and increasing. Also
    log(1+Z_a(s)) >= s*(1+Z_a(s)).
As s increases to rho_a>0 this bounds Z_a(s); thus sigma_a=Z_a(rho_a) is finite, by monotone convergence. Differentiating the implicit equation on the open real interval gives
    (1-G_{a,z}) Z_a' = G_{a,x}>0.
Both derivative and Z_a' are positive, so G_{a,z}<1, with <=1 at the boundary. If the boundary inequality were strict, the analytic implicit function theorem would extend Z_a through rho_a, contradicting Pringsheim's theorem for a nonnegative power series of finite radius. Therefore
    Z_a(rho_a)=G_a(rho_a,sigma_a),   G_{a,z}(rho_a,sigma_a)=1.
At this point G_{a,x}>0 and G_{a,zz}>0 (already the exponential of x(1+z) supplies strict second derivative). Hence the critical point is of simple square-root type.

There is no other singularity on |x|=rho_a. Absolute convergence there follows from finiteness at rho_a. For x on that circle different from rho_a, strict triangle inequality gives |Z_a(x)|<sigma_a: degrees 1 and 2 have positive coefficients, and their phases differ unless x is positive real. Nonnegative coefficients give
    |G_{a,z}(x,Z_a(x))| <= G_{a,z}(rho_a,|Z_a(x)|) < 1.
The second inequality uses strict increase in nonnegative z. The implicit theorem therefore extends the branch at each such x, matching the interior branch by continuity and local uniqueness.

Next, rho_m decreases to rho. If its limit were larger, choose s strictly between rho and that limit. The cap coefficients increase to the unlimited coefficients and so F_m(s) increases without bound. This contradicts the uniform inequality log F_m(s)>=s F_m(s). For finite m, rho_m>rho: at (rho,Z_m(rho)), coefficientwise domination by the unlimited root function and the omitted monomials z^r/r! for r>m give G_{m,z}(rho,Z_m(rho))<G_{infinity,z}(rho,z_*)=1. If rho_m=rho the critical equation would contradict this strict inequality. The same argument applies to a marking vector not identically one, but only the cap strictness is needed.

Uniformly in real v, rho_a->rho by the radius sandwich. The boundary values sigma_a are uniformly bounded by the same real inequality. Choose R>rho with R^2<rho. On |x|<=R and compact z sets the subcritical estimate proves E_a->E and H_a->H uniformly: use a u-circle of fixed radius b>1 with bR<1, bound the substituted series uniformly, and use its exponentially small cardinality tail. Cauchy estimates give derivative convergence on slightly smaller domains. Every subsequential limit of sigma_a solves the limiting critical equations at rho. The equation for the derivative is equivalently
    1/(1+z)=rho*H_z(rho,z)=rho*exp(z+B(rho)).
The left side strictly decreases and the right strictly increases for z>=0, so its unique solution is z_*. Thus sigma_a->z_* uniformly.

In a neighborhood of (rho,z_*) use the analytic logarithm near 1+z_*>0 and write
    Phi_a(x,z)=log(1+z)-x H_a(x,z)-E_a(x).
At the critical point Phi_a=Phi_{a,z}=0. For the limiting Phi,
    Phi_x=-D<0,   Phi_{zz}=-1/y^2-1/y<0.
The latter uses H_z=H_zz=H and rho*y*H=1. These identities also prove the displayed equations for rho,y and formula for D.

## 4. Precise perturbation of the critical radius

Fix any eta in (rho^2,rho). Choose R>rho with R^2<eta and a small complex disk U about rho such that |x|<R and x is bounded away from zero there. Choose A>1/eta with A R^2<1 and shrink U so that |1/x|<A throughout U. For z in a fixed small complex neighborhood of z_*, set
    P(x,z,u)=exp(u*z+sum_{j>=2}u^j*(F(x^j)-1)/j)
            = M(x,z,u)/(1-u*x),
    M(x,z,u)=exp(u*(z-x)+sum_{j>=2}u^j*(F(x^j)-1-x^j)/j).
The numerator is analytic on a neighborhood of |u|<=A: F(x^j)-1-x^j=O(R^(2j)) uniformly. Define M_0(x,z)=M(x,z,1/x). Subtracting the simple pole,
    P=M_0/(1-u*x)+(M(x,z,u)-M_0)/(1-u*x).
The last term has a removable singularity at u=1/x and is uniformly bounded on |u|<=A. Cauchy's estimate yields uniformly in U and z
    [u^r]P = M_0(x,z)*x^r+O(A^(-r)).
The weighted omission series is consequently
    sum_{r>m}(1-w_r)[u^r]P
       = M_0(x,z)*x^(m+1)*W_v(x)+O(A^(-m-1)),
where
    W_v(x)=sum_{j=0}^{J-1}(1-v_j)x^j+(1-v_J)x^J/(1-x).
All bounds are uniform over the marking cube.

It remains essential to control the substituted functions, rather than pretend that only the root cap changes. On any fixed u-circle b>1 with bR<1 the marking estimate of Section 2 gives
    |sum_{j>=2} u^j*(F_{a^j}(x^j)-F(x^j))/j| = O(R^(2(m+1))).
The corresponding bound for E_a-E is the same. The exponentials are uniformly bounded on this circle, so P_a-P has this bound there. Cauchy's estimate, followed by sum_{r>=0}b^(-r)<infinity, shows that replacing every [u^r]P_a by [u^r]P in H_a costs only O(R^(2(m+1))), even with all the weights w_r. Hence
    Phi_a(x,z)=Phi(x,z)+M_0(x,z)*W_v(x)*x^(m+2)
                         +O(eta_0^(m+1)),
for some eta_0<eta (take max(A^(-1),R^2)). Analytic error estimates persist for derivatives on smaller fixed neighborhoods. In particular Phi_a-Phi and each fixed number of derivatives are O(R^(m+1)) there, by Cauchy's estimate from the larger neighborhood.

The Jacobian of the two equations (Phi,Phi_z) with respect to (x,z) at (rho,z_*) has first row (-D,0) and lower-right entry Phi_zz<0, so is invertible. Let delta_a=(rho_a-rho,sigma_a-z_*). We already proved delta_a->0 uniformly. Taylor expansion of the two critical equations and uniform convergence give
    J_0 delta_a=O(|delta_a|^2)+O(R^(m+1)).
Invertibility and smallness absorb the quadratic term, yielding delta_a=O(R^(m+1)). Expanding just the first equation more precisely,
    0=-D*(rho_a-rho)+M_0(rho,z_*)*W_v(rho)*rho^(m+2)
                         +O(eta_0^(m+1)+R^(2(m+1))).
The term linear in sigma_a-z_* vanishes since Phi_z=0; the change in the perturbation between the two critical points is bounded by the product of its derivative bound O(R^(m+1)) and |delta_a|. Thus
    rho_a/rho=1+K*W_v(rho)*rho^(m+1)+O_eta(eta^(m+1)),
with K=M_0(rho,z_*)/D=M/D. For the vector all zero, W_v(rho)=1/(1-rho), giving Theorem A. This is a uniform marked radius formula and includes the case v all one.

## 5. Uniform coefficient asymptotics

We supply the uniformity needed for a moving cap. A fixed-m asymptotic alone is insufficient to take m proportional to log n.

First consider the limiting solution. Section 3 gives analytic continuation across every point of the circle |x|=rho except rho. On a compact portion of the closed disk separated from rho, the analytic branch and its implicit derivative 1-G_z are continuous, with the derivative bounded away from zero (in the open disk the modulus bound follows from the real inequality G_z(s,Z(s))<1). By the implicit theorem and compactness, extend this branch to a fixed open neighborhood of that compact portion. The local extensions agree by uniqueness and their agreement with the interior branch; the neighborhoods can be shrunk to make this a single analytic extension. On a smaller compact neighborhood, uniform analytic convergence of G_a to G and Rouché's theorem on a sufficiently small fixed circle in z around the limiting branch give a unique nearby root of G_a-z=0. For clarity, the derivative bound and uniform second-derivative bound give a radius d>0 such that the linear term dominates the quadratic remainder on each such circle; for large m the perturbation is smaller than the resulting uniform boundary modulus. The nearby root is holomorphic by the implicit theorem, patches by uniqueness, and agrees with Z_a on the interior by convergence of the series. These arguments apply to every v in the compact marking cube with the same constants.

Near the positive critical point, solve Phi_a(x,z)=0 for x=chi_a(z) using Phi_{a,x} bounded away from zero. The analytic implicit theorem gives a fixed-size disk centered at sigma_a, uniformly for large m: this follows from the same linear-term dominance/Rouché argument around the limiting x-root. At the center,
    chi_a(sigma_a)=rho_a,  chi'_a(sigma_a)=0,
    chi''_a(sigma_a)=-Phi_{a,zz}/Phi_{a,x}<0.
Therefore
    1-chi_a(z)/rho_a=(z-sigma_a)^2 U_a(z),
where U_a is analytic, U_a(sigma_a)>0, and a fixed smaller disk has U_a bounded away from zero. The positive analytic square root of U_a exists there. The map (sigma_a-z)*sqrt(U_a(z)) has derivative bounded away from zero at the center, so it admits an analytic inverse on a uniform disk about zero. This last assertion also follows by the linear-term/Rouché argument. Denote the inverse by z=sigma_a+sum_{k>=1} b_{a,k} w^k, with
    b_{a,1}=-beta_a,
    beta_a=sqrt(2*rho_a*Phi_{a,x}/Phi_{a,zz})>0
(all derivatives evaluated at the critical point). With w=sqrt(1-x/rho_a) chosen positive just below rho_a, this is the original branch: on the positive real interval its value is below sigma_a. It extends to the fixed-size slit neighborhood of rho_a. The coefficients and analytic bounds of this inverse converge uniformly to the limiting ones. Moreover for any fixed number of coefficients their differences are O(R^(m+1)): recenter the implicit root and inverse at their respective critical points; the functions and centers differ by O(R^(m+1)) on fixed neighborhoods, and the same Rouché/derivative estimate bounds the difference of the nearby roots. Cauchy estimates then bound their Taylor-coefficient differences. Dividing by (z-sigma_a)^2 in defining U_a causes no loss on a fixed smaller circle, since the double zeros are exact. All operations occur away from zero denominators.

Combining the off-critical continuation with this local inverse gives a common Delta-domain after scaling x=rho_a X, e.g.
    |X|<1+epsilon,   |arg(X-1)|>theta
for some epsilon>0, 0<theta<pi/2, uniformly for all large m and all v. To justify the patching, choose the off-critical compact portion by deleting a small disk about rho, and thicken it by a sufficiently small fixed distance. The local slit disk about rho_a covers the deleted portion and overlaps the thickened compact set on regions separated from the cut. In the overlap both branches converge uniformly to the same limiting branch (the local inverse by the preceding construction); uniqueness of the nearby root identifies them. On decreasing epsilon and using rho_a->rho, this union contains the stated common Delta-domain. On compact subdomains away from the deleted outward ray the functions are uniformly bounded. Near X=1 all have convergent, uniformly bounded Puiseux expansions in sqrt(1-X).

For forests the coefficient of sqrt(1-X) is -beta_a. For trees use T_a=x H_a(x,Z_a(x)): its first odd coefficient is -rho_a H_{a,z} beta_a=-beta_a/(1+sigma_a), by the critical equation. These are negative and bounded away from zero. For any fixed positive integer L, Taylor expansion in w through order 2L+2 gives an error O(|1-X|^(L+3/2)) with uniform constant in the local disk. The integer powers in this finite expansion have zero nth coefficient for large n. For the noninteger powers use
    [X^n](1-X)^alpha=Gamma(n-alpha)/(Gamma(-alpha)*Gamma(n+1)),
and the fixed-alpha Stirling expansion. The remainder transfers uniformly: deform the coefficient contour inside the common Delta-domain, using a circle of radius 1/n about X=1 and two rays X=1+r*exp(+-i*theta') with theta<theta'<pi/2 until reaching an outer circle of radius >1. For small r, |X|>=1+c*r with c>0 independent of a. A local bound C*r^p with p=L+3/2 contributes O(n^(-p-1)) by integration of r^p exp(-c'*n*r), and the tiny circle gives the same order. Outside the local disk the contour stays a fixed distance outside the unit circle, so contributes exponentially little. This proves uniform transfer, not merely pointwise asymptotics.

Thus, for G_a=F_a or T_a, with g_{a,n} its coefficients, there are positive A_a and bounded coefficients c_{a,j} such that for every fixed L
    g_{a,n}=A_a*rho_a^(-n)*n^(-3/2)
          *(1+sum_{j=1}^L c_{a,j}/n^j+O(n^(-L-1))).
The constants in the error are uniform for all large m and all v. A_a=beta_a/(2*sqrt(pi)) for forests and beta_a/((1+sigma_a)*2*sqrt(pi)) for trees. The A_a and every fixed c_{a,j} converge to their unlimited values at rate O(R^(m+1)) by the inverse-coefficient estimates just established; amplitudes are uniformly bounded above and away from zero. For any individual finite cap the same nondegenerate critical and peripheral arguments give an expansion of identical type. Taking the maximum of finitely many constants extends the uniform coefficient estimate to all pure caps m>=1 and infinity.

## 6. Consequences: log-convexity and the extreme process

Apply the expansion with L=2 to the pure caps. For either positive coefficient sequence its logarithm is
    log A_a - n log rho_a - (3/2)log n
        + c_{a,1}/n + (c_{a,2}-c_{a,1}^2/2)/n^2 + O(n^(-3)).
Taking the centered second difference in n cancels the affine terms. The logarithm term yields -(3/2)log(1-1/n^2)=3/(2n^2)+O(n^(-4)). The second difference of 1/n is 2/(n*(n^2-1))=O(n^(-3)); that of 1/n^2 is O(n^(-4)). The remainder's second difference is O(n^(-3)) uniformly. Positivity for all sufficiently large n follows with a single threshold independent of m, proving Theorem C.

For Theorem B the joint probability generating function is exactly g_{a,n}/g_{infinity,n}, because the marking weights multiply over the actual vertices. If n*rho^(m+1)->s<infinity and m->infinity, the radius formula implies
    n log(rho_a/rho) -> s*K*W_v(rho).
Indeed n*eta^(m+1)=(n*rho^(m+1))*(eta/rho)^(m+1)->0, and the quadratic logarithm error also tends to zero. The uniform coefficient expansion and amplitude convergence yield
    E[product_j v_j^(N_{m,j})] -> exp(-s*K*W_v(rho)),
with the last bin understood as >=J. The right side is the product of the PGFs of the stated independent Poisson variables. Convergence of PGFs on the real cube implies distribution convergence: the sums of counts are tight because for any 0<v<1, P(total>K_0)<=(1-E[v^total])/(1-v^(K_0+1)), and one may first take v sufficiently close to one and then K_0 large. Every subsequential limiting distribution on the nonnegative lattice then has the same PGF, whose coefficients uniquely determine it. This proves the joint law, including the total exceedance and order statistics.

For the maximum, zero exceedances is exactly the event X_n<=m. With m=floor(L_n)+k, n*rho^(m+1)=rho^(k+1-{L_n}), a bounded positive range. The radius and coefficient estimates give the displayed lattice law with an error tending to zero even if the fractional parts do not converge.

For completeness, the moment statement needs tail bounds stronger than pointwise convergence. For pure caps the expansion and Theorem A give constants c,C>0 such that for n sufficiently large and all m>=1,
    P(X_n<=m)<=C*exp(-c*n*rho^(m+1)).
For large m this follows from log(rho_m/rho)>=c*rho^(m+1), and for the finitely many smaller caps strictness rho_m>rho gives the same after reducing c. The amplitude ratio is uniformly bounded. Conversely for any fixed integer L>=1 and all sufficiently large m,n the expansion to order L, including the O(R^(m+1)) convergence of every fixed coefficient, gives
    1-P(X_n<=m) <= C_L*(n*rho^(m+1)+R^(m+1)+n^(-L)).
To see this, write the probability as exp(-n log(rho_m/rho)) times the ratio of the two amplitude-and-correction factors. The latter differs from one by O(R^(m+1)+n^(-L)), and 1-exp(-u)<=u for u>=0. The left tail of X_n-floor(L_n) is therefore bounded by a doubly exponentially decreasing sequence in the distance from the center. The right tail is bounded by geometric sequences in that distance plus O(n^(-L)). Since X_n<=n-1, summing k^(p-1) times the right-tail bound with L>p makes the polynomial remainder O(n^(p-L)); the geometric terms give uniform integrability of every fixed pth absolute centered moment. The same applies on the left (m=0 is bounded by the m=1 left-tail probability). Thus subsequential convergence of the distribution entails convergence of all the stated moments. In particular the bounded first and second centered moments imply the expectation and variance assertions. This completes the proof.

## 7. Exact constant certificate

The accompanying independent integer interval implementation is [cap-constants-agent28.py](../sims/cap-constants-agent28.py). The unlimited sequences are computed by two exact Euler transforms: if h_n=[x^n]H(x,F(x)-1), then h_0=f_0=1, t_n=h_{n-1}, and
    n f_n=sum_{k=1}^n f_{n-k} sum_{d|k} d*t_d,
    n h_n=sum_{k=1}^n h_{n-k} sum_{d|k} d*f_d.
Each division is checked integral. The initial counts are f_0..5=1,1,2,5,14,42 and t_1..5=1,1,3,8,25.

For real x in the certified bracket, put L(q)=-log(1-q)-q. The five subcritical quantities used are
    E=sum t_n L(x^n), B=sum f_n L(x^n),
    E'=sum n*t_n*x^(2n-1)/(1-x^n),
    B'=sum n*f_n*x^(2n-1)/(1-x^n),
    W=sum_{n>=2} f_n L(x^(n-1)).
The last satisfies M=exp((y-1)/x-1+W) at x=rho. For c_n<=8^n and Z=8x^2<1, the omitted n>N terms of E and B are bounded by
    tail=Z^(N+1)/((1-Z)(1-x)).
The derivative tails are bounded by tail*(N+1+Z/(1-Z))/x, and the W tail by tail/x^2. These bounds follow by replacing each L(q) by q^2/(1-q) and summing the geometric and differentiated geometric series.

The interval code uses integers at scale 2^220 with outward rounding. It sums the first 72 coefficients; each L is enclosed by the first 72 terms of sum_{j>=2}q^j/j plus tail q^73/(73(1-q)). Log y uses the atanh series with argument (y-1)/(y+1), and exp uses a Taylor sum with a geometric bound on the positive tail. All endpoint comparisons are strict integer comparisons, no floating-point arithmetic. The equation log y-1/y=E(x) defines y(x) uniquely and increasingly for x>0 in the subcritical disk. The scalar x*y(x)*exp(y(x)-1+B(x)) increases strictly, and its crossing of one determines rho. The code checks the displayed rational brackets by monotonic enclosure of y(x), and then bounds M,D,lambda by interval evaluation. These analytic bracketing arguments do not assume the numerical root in advance; both chosen x endpoints have x^2<1/8<=rho, so all substituted functions are defined.

An independent [Lean 4.36.0-rc2 certificate](../formal/Cap28.lean), exact Git blob `2acf72e2537734de69c51bb61560e9945b56564a`, checks the same rational brackets with only the first 40 coefficients and 40 elementary series terms. Its literal count tables are verified by the exact divisibility and convolution recurrence identities, not trusted as external data. The four declarations `initialCounts`, `exactRecurrences`, `criticalBrackets`, and `intensityBrackets` were checked with `lean --error=hasSorry -DwarningAsError=true Cap28.lean`, exit zero; all four axiom reports are empty (no propext, choice, Quot.sound, sorryAx, or native_decide). The elementary interval operations use nonnegative Nat endpoints and outward integer rounding, with the same analytic tail estimates as above; all relevant denominators have positive lower bounds because x is in the displayed bracket, q=x^n<=x<1/4, Z=8x^2<1/2, y>1, and the exp arguments are below J+2. The analytic tail estimates, species equations, uniform singularity proof, and probabilistic limits remain prose proofs, not fully formalized Lean theorems.

## 8. Scope and priority

The source [Kim–Park arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), Theorem 1.3, establishes eventual log-convexity for each fixed m>=2, not uniformity in m. The present theorem treats the genuinely different moving-cap regime and rare occupied-group counts. The analogous maximum-degree theorem for ordinary unlabeled trees is classical: Goh–Schmutz, *Unlabeled trees: Distribution of the maximum degree*, Random Structures & Algorithms 5 (1994), 411–440, DOI 10.1002/rsa.3240050304. The ordinary Pólya-tree case has a related geometric singularity shift and lattice law; it is not the two-level locally colored forest species, and we do not claim a new general extreme-value principle for all tree classes. A scoped search found that analog and labeled block-class results; a full literature comparison with general unlabeled enriched-tree limit theorems remains for independent review. No original-problem counter increment is made. The core new steps within this dossier are the pointed high-vertex deletion bound, exact marked radius perturbation with a second-scale error, uniform all-order coefficient expansion, and explicit joint Poisson intensity for the local-color model.
