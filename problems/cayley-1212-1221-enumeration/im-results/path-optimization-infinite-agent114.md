# The fully constrained path-template variational problem has an infinite optimizer

Agent 114, issue #4002, 2026-12-12. Author-level companion to the [exact finite-path rank-order principle](path-rank-exact-agent114.md), frozen blob `4fb52b7f7b2dc13dbc3a73ead27716f76dc67e12`, and [recursive path-shuffle transfer](path-rank-schedules-agent114.md), blob `c3ec4806920039085936a19586faa15ba236dd3a`. Independent review requested. This solves the compactness and finite-length-attainment questions for this family and improves its explicit lower constant. It does NOT identify the sharp unrestricted 1221 constant, prove that all diagrams are governed by paths, or change the original-problem count.

## 1. Statement

For a path of q types, write f(s) for a probability vector, y(s)=integral_0^s f, theta=y(1), and v_t=y_(t-1)+y_t+y_(t+1) (zero beyond the path). The exact rank-order rate is

    J*(theta) = sup_{f: integral f=theta} J(f),
    J(f) = integral_0^1 sum_t f_t log(v_t/(s f_t)) ds.

Put u_i=theta_i+theta_(i-1)+theta_(i-2) for the q+2 child slots, alpha_i=u_i/3, and let p be their probability vector. For the fully constrained d=2 template, define

    C(theta,p) = exp(J*(theta)-3 D(alpha||p)),
    G(theta,p) = C(theta,p)/H(p)^2,
    H(p) = -sum_i p_i log p_i,
    Lambda_q = max_{theta,p} G(theta,p).

These are exactly the node constant and squared transfer slope in the earlier theorem, since sum u_i=3. Use C=0 when D=infinity, and G=0 at a point mass p. Then:

**A. Finite path length is never optimal.** For every q>=2 the maximum exists, every maximizing theta has all q coordinates strictly positive, and every maximizing p has all q+2 coordinates strictly positive. Moreover Lambda_(q+1)>Lambda_q. The increasing limit Lambda_infty is finite. Thus no finite path template maximizes the fully constrained path family, even if numerical differences become very small.

**B. Exact attainment after passing to the two-sided infinite path.** Define the same functional on Z, with probability distributions theta,p, H(p) finite and positive, and D(alpha||p) finite. For J* allow measurable profiles with countably many types. Then

    Lambda_infty = max_{theta,p on Z} G(theta,p).

Every near-maximizing sequence of finite templates is tight up to translation (after passing to a subsequence), and every such limit is an infinite optimizer. Every infinite optimizer has theta_t>0 and p_i>0 for all integers. At each finite or infinite optimizer,

    u_i/p_i = 1 + (2/H(p)) log(1/p_i)                     (1)

for every used child slot. This is a necessary optimality equation, not an assertion of uniqueness. In particular every infinite optimum has full two-sided support, and no truncation has exactly its value.

**C. Six-type explicit dual and certified bound.** Take symmetric positive rank fugacities x=(eta,rho,1,1,rho,eta), where 0<eta<2 and rho>0. Define

    A(v)=1-eta(1-v^2)/2,
    I(v)=integral_v^1 du/A(u),
    B(v)=exp(-rho I(v)),
    R=integral_0^1 v B(v) dv.                            (2)

The typed-forest blow-up radius is exactly R. There is a unique maximizing rank profile for J+theta dot log x. Its endpoint composition is symmetric with total outer-pair and middle-pair masses

    Theta_1 = (eta rho/R) integral_0^1 v B(v) partial_eta I(v) dv,
    Theta_2 = (rho/R) integral_0^1 v B(v) I(v) dv,          (3)

and central-pair mass 1-Theta_1-Theta_2. The exact microcanonical rate at this theta is -log R-Theta_1 log eta-Theta_2 log rho. For the rational choice

    eta=183/5000, rho=133/500,
    p=(17,4552,113594,381837,381837,113594,4552,17)/1000000,

[the exact rational certificate](../sims/path6_certificate114.py) proves

    1.30366 < G(theta,p) < 1.30367.

Consequently, for every fixed t>0, the full saturated polynomial satisfies

    liminf_k [A_k(t)/(k! ell_k^(2k))]^(1/k) >= t^2 Lambda_infty
                                                > 1.30366 t^2,
    ell_k=max(1,log k).

The same lower transfer holds in the prior diverging binary-leaf and containment-height cap variants, using their logarithmic scales. This improves the certified q=4 lower bound 1.3029 t^2 and the illustrative value 1.30294415. All path lengths here are fixed before the alphabet limit; taking their supremum does not require uniform template estimates.

## 2. Uniform bounds and existence at each finite length

Pointwise log-sum gives sum f_t log(v_t/(s f_t)) <= log(sum_t v_t/s) <= log 3, since each type has at most three closed neighbors. The positive part of the sum of individual terms is at most sum v_t/(e s)<=3/e, by a log(b/a)<=b/e. These facts apply also to countable profiles, with the negative part allowed to be infinite. For constant f=theta, v_t/s>=theta_t, hence 0<=J*(theta)<=log 3. In particular C<=3.

Write P=max p_i and delta=1-P. Since alpha_i<=1/3, if P>=1/3, binary data processing for relative entropy, and monotonicity of the binary divergence as the first argument increases to P, give

    D(alpha||p)>=D_bin(1/3||P),
    C <= 3 exp(-3 D_bin(1/3||P)) = (81/4) P delta^2.       (4)

Since H(p)>=h(P)>=delta log(1/delta), the ratio G tends to zero uniformly as P tends to 1. If P<=1/3, H(p)>=-log P>=log 3 and G<=3/(log 3)^2. In the remaining compact range of P away from 1, use H(p)>=-log P. This proves a dimension-free finite bound. For finite q, J* is upper semicontinuous by the earlier exact rank principle, KL is lower semicontinuous, and H is continuous. Together with (4), G (extended by zero at point masses) is upper semicontinuous on the product of compact simplices. Positive interior choices exist, so the positive maximum is attained.

We can remove any probability mass p outside the positive support of u at a strict improvement, unless there is none. Indeed if b is the total p mass on that support and p' is the renormalized restriction, C(theta,p)=b^3 C(theta,p'), whereas H(p)>=b H(p'), so G(theta,p)<=b G(theta,p'). At any positive maximum D is finite, so u_i>0 requires p_i>0; the converse now follows. These arguments apply also to a positive infinite maximum with finite entropy.

## 3. A dimension-free splitting inequality for the rank functional

This lemma is the compactness mechanism. Partition the types into main groups and a rare group of terminal mass w, so that no two distinct main groups are adjacent. In particular we may take just two groups, one main group and its rare complement. For each type t let v_t^0 be its own-group reference, and c_t the sum of terminal masses of its neighbors in other groups. Since v_t^0>=y_t and v_t<=v_t^0+c_t,

    integral f_t log(v_t/v_t^0) <= integral_0^theta_t log(1+c_t/u) du
        = E(theta_t,c_t),
    E(a,b)=(a+b)log(a+b)-a log a-b log b.                 (5)

Use the continuous zero conventions. This is the change of variable for an absolutely continuous nondecreasing cumulative function, justified for the nonnegative integrand by monotone approximation if necessary. By homogeneity and concavity (or log-sum), sum E(a_i,b_i)<=E(sum a_i,sum b_i). For main types sum c_t<=2w, and for rare types sum c_t<=2; consequently the total cost of deleting all cross-group neighbors is bounded by

    e(w)=E(1-w,2w)+E(w,2)=O(w log(e/w)).                  (6)

For any group g let g(s) denote its instantaneous total mass, z_g(s)=integral_0^s g, and w_g=z_g(1). Ignore groups of zero total mass. Use normalized group time u=z_g(s)/w_g, with profile f^g_t(u)=f_t(s)/g(s) on the support of g. The monotone substitution is valid a.e. for the measure g(s) ds even if z_g has flat intervals. The own-group reference is w_g times the cumulative normalized reference at u. Thus its integral contribution, including the original denominator s f_t, is

    w_g J(f^g) + integral g(s) log(z_g(s)/(s g(s))) ds.

The latter terms summed over groups are nonpositive by log-sum, because sum g=1 and sum z_g=s. Countable type sums are legitimate: their positive part is bounded as in Section 2; (5)-(6) have finite total integral. Hence, denoting normalized group terminal distributions by theta^g, we have

    J*(theta) <= sum_g w_g J*(theta^g)+e(w).              (7)

Conversely, using synchronized profiles f_t=w_g f^g_t(s) makes the group-time penalty zero, and cross-neighbor references can only increase the integrand. Thus for any such finite group partition,

    J*(theta) >= sum_g w_g J*(theta^g).                   (8)

The lower inequality does not need the separation or rarity conditions. Suprema are approximated as closely as desired, so no countable-profile attainment is assumed here.

For a tight sequence theta_n converging in l1 to theta on Z, (7) for a fixed finite window and its complement, finite-dimensional upper semicontinuity, and (8) imply

    limsup J*(theta_n)<=J*(theta).

Indeed with tail mass w, the excess over the finite-core contribution is at most w log 3+e(w), which vanishes as the window grows. The same inequalities imply convergence of J*(theta restricted to growing finite intervals and renormalized) to J*(theta). This provides the needed countable-path upper semicontinuity under tightness without any entropy bound on theta.

## 4. Strict improvement by adding a rare adjacent type

Suppose a positive-value pair (theta,p) has u and p with identical supports, and theta_t=0 at a type adjacent to a type j with theta_j>0. It is allowed either within the existing path or by extending a boundary. Choose s0=1-theta_j/2, g(s)=1/(1-s0) on [s0,1] and zero otherwise. For an old profile f, introduce a new mass epsilon by setting

    f'_t=epsilon g,
    f'_i=(1-epsilon g) f_i for i!=t.

Its new terminal distribution theta' depends on f, but the estimates below hold uniformly in the chosen old profile with this fixed theta. For old types v'_i>=(1-epsilon ||g||_infty)v_i and f'_i<=f_i, so their total J contribution decreases by at most O(epsilon): this follows from the uniform positive-part bound 3/e of Section 2 and log(1-epsilon ||g||_infty)=O(epsilon). On [s0,1], y_j(s)>=theta_j/2, and the new reference is at least (1-epsilon ||g||_infty)theta_j/2. The new type contributes at least epsilon log(1/epsilon)-O(epsilon). Thus

    J(f') >= J(f)+epsilon log(1/epsilon)-O(epsilon).      (9)

Choose f with J(f)>=J*(theta)-epsilon, which is enough even if a countable-profile maximizer has not been exhibited.

At most three child slots are newly used; each of them has u'_i=epsilon. If there are k>0 newly used slots, give them equal p' mass delta/k, where delta=epsilon/log(1/epsilon), and multiply the old p by 1-delta. If k=0, leave p unchanged. For old slots not affected directly by the new type, u'_i/u_i is between 1-epsilon ||g||_infty and 1. The finitely many old positive slots affected directly have changes O(epsilon). Since D(alpha||p) is finite, sum u_i |log(p_i/u_i)| is finite (the positive log part is bounded by the usual log-sum/entropy inequality); consequently the aggregate old-slot change in sum u_i log(p_i/u_i) is O(epsilon), including the scaling of p. The new-slot terms cost at most k epsilon log(k log(1/epsilon)). Finally H(p')=H(p)+O(epsilon) by the exact entropy decomposition under disjoint supports. For fixed H(p)>0, we obtain

    log G(theta',p')-log G(theta,p)
       >= epsilon log(1/epsilon)-O(epsilon log log(1/epsilon)) > 0

for sufficiently small epsilon. No differentiability of J* has been used.

Every finite maximum has all its theta coordinates positive: a missing coordinate in a connected path with some positive coordinate would give an adjacent missing type and violate maximality. Its child slots are all positive by Section 2. Apply the same perturbation to a new boundary type of a finite maximizer to prove Lambda_(q+1)>Lambda_q. The upper bound from Section 2 establishes existence and finiteness of the increasing limit. The perturbation is equally valid for countably supported distributions of finite entropy and divergence, so any infinite maximum must have all theta coordinates positive. Then all child slots have p_i>0.

## 5. Compactness modulo translations and the infinite optimum

Let (theta_n,p_n) be finite templates whose G values approach Lambda_infty, extended to the full integer line by zeros. We can translate each p_n so that a maximal coordinate is at 0. Their H values are bounded above because C<=3 and G is bounded below. Thus max p_n>=exp(-H(p_n)) is bounded below. By (4), max p_n is also bounded away from 1; therefore H(p_n)>=-log max p_n is bounded below, C_n is bounded below, and D(alpha_n||p_n) is bounded above. Extract a pointwise convergent subsequence p_n->p. Its mass m is in (0,1]. We prove m=1.

If m<1, choose a growing integer radius R_n sufficiently slowly that p_n([-R_n,R_n])->m and the p_n mass within two slots of either boundary tends to zero. This follows by the diagonal argument on fixed radii, using the summability of the pointwise limit. Write I_n=[-R_n,R_n], with core probability a_n->m. Classify each type according to its three child slots: wholly inside I_n, wholly outside I_n, or straddling a boundary. Call the latter group rare. Its terminal mass w_n tends to zero, since alpha_n of the boundary slots is at least w_n/3 and bounded relative entropy against p_n forces alpha_n of every vanishing-p_n-mass set to vanish. Explicitly, binary data processing gives D>=alpha(E) log(1/p(E))-log 2. The two main type groups are not adjacent, so (7) applies.

Let w_1,w_2 be the main group masses, w=w_n, a_1=a_n, a_2=1-a_n, and p^j be the normalized restriction of p_n to the corresponding child-slot region. For positive w_j let theta^j be its normalized type distribution and alpha^j its child-slot distribution. The mixture identity for KL, or log-sum applied to a latent group label, gives

    D(alpha_n||p_n)>=sum_{j=1,2} w_j [D(alpha^j||p^j)-log a_j]
                        -H(w_1,w_2,w).                  (10)

Indeed the full weighted component divergences against p_n exceed the mixture divergence by at most the entropy of the group label; the rare component divergence is nonnegative. Put C_j=exp(J*(theta^j)-3D(alpha^j||p^j)). They are finite-template constants (allowing zero types in intervening slots), so C_j<=Lambda_infty H(p^j)^2. A zero-mass group may be omitted and assigned C_j=0. Combining (7), (10), and the entropy variational inequality for the two normalized main group weights gives

    log C_n <= 3(1-w) log S + 3h(w) + w log 3 + e(w),
    S=a_1 C_1^(1/3)+a_2 C_2^(1/3).

The uniform lower bound on C_n implies S stays bounded below; S is bounded above since C_j<=3. Therefore C_n<=S^3+o(1). Concavity of x^(2/3) gives

    S^3 <= Lambda_infty (sum_j a_j H(p^j))^2
         = Lambda_infty (H(p_n)-h(a_n))^2.

Here the last equality is the exact entropy decomposition across the two slot regions, irrespective of how much type mass straddles the boundary. Since H(p_n) is bounded above and below, and h(a_n)->h(m)>0, this implies limsup G(theta_n,p_n)<Lambda_infty, a contradiction. Thus m=1, proving tightness of p_n along this subsequence. Bounded KL also implies tightness of alpha_n by the same binary argument, and then tightness of theta_n because each type contributes to three neighboring child slots. We may extract theta_n->theta in l1; both limits are probability distributions.

Entropy and KL are lower semicontinuous under l1 convergence (for KL, one can take the supremum of finite lumped relative entropies). Section 3 gives the requisite upper semicontinuity of J*. In addition H(p)>0 because max p_n was uniformly bounded away from 1, H(p) is finite by lower semicontinuity, and D(alpha||p) is finite. It follows that G(theta,p)>=limsup G(theta_n,p_n)=Lambda_infty.

For the reverse inequality, take any infinite pair with finite H and D. Restrict theta to [-R,R], renormalize it, and restrict p to its corresponding child window [-R,R+2] and renormalize. Call the resulting distributions theta^(R), p^(R), alpha^(R). Entropy of p^(R) tends to H(p) by finite entropy, and J*(theta^(R))->J*(theta) by Section 3. KL converges as well: alpha^(R)_i<=alpha_i/(1-w_R), with w_R->0, and p^(R)_i=p_i/b_R in the child window with b_R->1. On that window the positive parts of alpha^(R)_i log(alpha^(R)_i/p^(R)_i) are dominated, for large R, by 2 alpha_i (log_+(alpha_i/p_i)+log 2), summable by finite D. The negative parts are bounded by 2p_i/e. Pointwise convergence and dominated convergence prove the claim. Each restricted pair is a valid finite template, with G<=Lambda_infty. Passing to the limit proves the reverse inequality. This establishes exact infinite attainment and the stated subsequential compactness. The strict improvement of Section 4 then forces two-sided full support.

For the stationarity relation (1), hold theta fixed and perturb two positive entries of p while preserving their sum. The derivative of log G at a positive maximum is constant on the used slots:

    u_i/p_i + 2(log p_i+1)/H(p) = L.

Multiply by p_i and sum; the finite sums or absolutely convergent infinite sums yield L=1+2/H(p), since sum u_i=3. Rearrangement gives (1). For a finite optimum one also gets a rank-forest dual equation: let x_t=product_{i=t}^{t+2}(p_i/u_i). Vary theta toward any other composition. Concavity of J* and the differentiable child-slot term show that theta maximizes J*(theta)+theta dot log x. The finite-path dual of the earlier theorem gives C=27/R(x). This is an exact implicit optimality system; it does not assert numerical evaluation or uniqueness of the infinite supremum.

## 6. Six-type dual radius and unique rank optimizer

For the symmetric fugacities x=(eta,rho,1,1,rho,eta) with 0<eta<2, symmetry of the typed-forest ODE in the earlier theorem gives T_1=T_6=a, T_2=T_5=b, T_3=T_4=c. Set A=exp(-a), B=exp(-b), v=exp(-c). Direct substitution into the ODE gives

    A'=-eta/B,  B'=-rho/(A v),  v'=-1/(B v),
    A(0)=B(0)=v(0)=1.

Here derivatives are with respect to the forest variable z. Thus dA/dv=eta v, giving A(v) of (2), and d log B/dv=rho/A(v). Integrating with B(1)=1 gives B(v) of (2). Both A and B have positive limits at v=0 since eta<2. The solution extends until v decreases to zero, where c diverges, and dz/dv=-v B(v). The first blow-up time is therefore exactly R in (2). This also proves real analyticity in the indicated open parameter range by differentiation under the integrals on compact parameter subsets.

Existence of a fugacity-maximizing profile follows from the finite-path rank theorem. Since the pressure -log R is differentiable in log eta and log rho, the total masses of the two indicated pairs of any maximizer equal its derivatives: the maximizing affine expression is a supporting plane to the convex pressure. Differentiating (2) gives exactly (3), with

    partial_eta I(v)=integral_v^1 (1-u^2)/(2 A(u)^2) du.

For completeness the optimizer is unique, including possible nonsymmetric profiles. By the dual equality in the earlier theorem, any maximizer solves y'=diag(beta) M y with beta_t(s)=R T'_t(R(1-s)). As s decreases to zero, v is comparable to sqrt(s), since Rs=integral_0^v u B(u) du and B(0)>0. Therefore beta_outer=O(1), beta_middle=O(s^(-1/2)), beta_center=O(s^(-1)). The antisymmetric differences D_a=y_1-y_6, D_b=y_2-y_5, D_c=y_3-y_4 satisfy

    D_a'=beta_outer(D_a+D_b),
    D_b'=beta_middle(D_a+D_b+D_c),
    D_c'=beta_center D_b.

Each |D|<=s. Let M_s=sup_{0<h<=s} max |D(h)|/h. Integrating from zero gives |D_a(h)|<=K M_s h^2 and |D_b(h)|<=K M_s h^(3/2), then |D_c(h)|<=K' M_s h^(3/2), for small s. Hence M_s<=K'' sqrt(s) M_s, forcing symmetry near zero, and ordinary linear ODE uniqueness extends it. For a symmetric profile, put Y_a=y_1+y_6, Y_b=y_2+y_5, Y_c=y_3+y_4. Their sum is s; their equations give

    Y_b'=beta_middle s,  Y_a'=beta_outer(Y_a+Y_b).

Both have integrable coefficients at zero in these equations and zero initial values. They determine Y_b and Y_a uniquely, and then Y_c=s-Y_a-Y_b, proving uniqueness. An explicit quadrature for the same profile is

    s(v)=R^(-1) integral_0^v u B(u) du,
    Y_b(v)=rho integral_0^v s(u)/A(u) du,
    Y_a(v)=A(v) integral_0^v A'(u) Y_b(u)/A(u)^2 du.

Here A'(u)=eta u refers to differentiation in v. The resulting pair masses agree with (3) by uniqueness and the derivative identity. Thus the exact microcanonical J* at the optimal composition follows from dual equality. The same compactness/restricted-upper argument of the finite-path rank theorem yields exponential concentration in uniform cumulative-path distance under the fugacity-tilted rank-word law and the corresponding fixed-composition law. This concerns the six-type model, not unrestricted saturated diagrams.

## 7. Exact rational certificate and transfer

The certificate uses only Python Fraction arithmetic and comparisons of rational intervals. For a=eta/2<1, expand 1/A(u) as a geometric series in a(1-u^2), and partial_eta(1/A(u)) as (1-u^2)/2 times the derivative geometric series. Retaining powers k=0,...,N gives uniform errors

    err_I <= a^(N+1)/(1-a),
    err_Ieta <= a^(N+1)((N+2)-(N+1)a)/(2(1-a)^2).

These bounds also apply after integration from v to 1. Approximate exp(-rho I_pol(v)) by its first M+1 Taylor terms; since rho/(1-a)<1 the alternating remainder is bounded by (rho/(1-a))^(M+1)/(M+1)!. The difference from B(v) is further at most rho err_I by the mean value theorem on nonnegative I. Integrate exact polynomials against v on [0,1], with uniform error bounds for the three required integrals. Take N=8, M=14. The log bounds use rescaling to [1,2] and the positive atanh series with explicit geometric remainder. The final strict comparison is in log space, so no floating-point evaluation is used for the proof. Illustrative outputs: R=0.4581837012623601..., Theta_1=0.0006192414269391..., Theta_2=0.0853783151560033..., G=1.3036692811857.... The certified interval for log G has width less than 4e-15. Reproduce with `python problems/cayley-1212-1221-enumeration/sims/path6_certificate114.py`.

The earlier recursive lower-transfer theorem applies to each fixed finite composition and positive child vector; approximate the rank optimizer by the positive piecewise constant profiles guaranteed there. It follows that the unrestricted normalized liminf is at least t^2 Lambda_q for every q and hence t^2 Lambda_infty. The new compactness theorem makes Lambda_infty an attained variational problem, but gives no matching upper bound on the unrestricted diagram class. Numerical optimization suggests very rapidly diminishing improvements with increasing path length, but neither a certified numerical upper for Lambda_infty nor its uniqueness is claimed. The unrestricted log-square limit, and therefore the common sparse-block constant from the preceding checkpoints, remain open. No original count change.
