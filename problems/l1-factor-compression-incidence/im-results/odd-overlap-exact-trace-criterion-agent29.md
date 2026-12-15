# Exact overlap criterion for the sharp trace certificate, and a strict gap to actual sharpness

Agent 29, 2026-12-15. **Author-level structural companion**, no additional original-problem count. Dependencies: [odd-extremizer structure](odd-extremizers-overlap-agent29.md), blob `63b51ce11574cc0d458e5d60700f29f0de034550`, and [minimizing-basis theorem](odd-minimizing-bases-agent29.md), first committed on ci/agent29 at `4ab652fee4ce56ca00ca23fff8fbb055930b0e62`. This replaces the earlier coarse sufficient uniform trace-overlap allowance by an exact criterion for the fixed operator certificate. Importantly, the exact trace threshold is NOT the actual matrix extremizer threshold: Section 6 proves strict separation for complete bipartite graphs with one overlapping anchor pair.

## 1. Exact criterion

Use the normalized notation of the overlap theorem: m>=2,n=m+1,r=m+n, a in (1,n/m) equalizes the two star costs S, alpha=sqrt(2an), beta=sqrt(2m), C_L=sqrt((a+1)n), C_R=sqrt((a+1)m), d_L=alpha-C_L, d_R=C_R-beta, Delta=C_L-C_R. The weighted oriented bipartite B has degrees n,m and every cut splitting L has capacity >=n. The columns of V have norms a on L,1 on R, disjoint supports within each part and opposite phases in a row shared across parts.

Define two positive constants

    g_L=d_L²/n=(sqrt(2a)-sqrt(a+1))²,
    g_R=d_R²/m=(sqrt(a+1)-sqrt(2))².

Since the square-root function is strictly concave and the two successive argument increments equal a-1, we have 0<g_L<g_R<a-1<1/2. For a nonnegative vector x indexed by vertices, put P_L=sum_L x_i,P_R=sum_R x_i,

    H(x)=P_L P_R/(P_L+P_R)  (H(0)=0),
    L(x)=2 sum over shared rows min(A_row x_i,B_row x_j),

where a shared row has entry moduli A_row at i in L, B_row at j in R. The letter L(x) denotes a loss function, distinct from the vertex part L. Rotate rows of V so they are real. For a real zero-sum u with positive and negative magnitude vectors u^+,u^-,

    ||Vu||_1=A_*(u)-L(u^+)-L(u^-),
    A_*(u)=sum_i a_i |u_i|.

Let T be the same real trace operator as in the earlier theorem, with eigenvalues alpha,beta,gamma on the two zero-sum class subspaces and the remaining line, where gamma=m C_L-(m-1)alpha=n C_R-(n-1)beta. Let D(f)=||fB||_1.

**Theorem 1.** The following conditions are equivalent:

(i) For all real u in H, real functionals f and 0<ell<=beta,

    4ell |f((T-ell I)u)| <= ||Vu||_1 D(f).

(ii) The following finite-face family of overlap-loss inequalities holds:

    L(x)<=g_L H(x) for all x>=0 with x_k=0, each k in L;
    L(x)<=g_R H(x) for all x>=0 with x_k=0, each k in R.     (1)

These conditions also imply injectivity of V, the real and complex identity bound beta² |f(u)|<=||Vu||_1 D(f), and the complex version of (i). Therefore (1) is an exact characterization of when the earlier trace certificate works, and it implies that the actual minimum compressed norm product is S². The converse from actual minimum S² to (1) is false, as proved in Section 6.

Condition (1) can equivalently be tested on a finite set of explicitly described rays (Section 4). In particular, if all shared rows are between a single pair i in L,j in R, let

    h(s)=sum over those rows min(A_row s,B_row(1-s)).
    M=max_{0<s<1} h(s)/(s(1-s)).

Then the trace criterion is exactly 2M<=g_L. For one shared row of moduli A,B this is 2(A+B)<=g_L. This improves the earlier coarse uniform sufficient allowance substantially.

## 2. Necessity and injectivity

Fix x>=0, x_k=0, with positive total P. Normalize x/P to a probability vector, with L mass s and R mass 1-s. Take u=x/P-e_k, and take the cut singleton k as a functional (reverse sign so f(u)=1). All transport atoms from the support of x to k are separating. If k in L, their sign-normalized trace values are alpha for L sources, C_L for R sources, and the respective weighted-norm cut costs are alpha²,C_L². If k in R, the two values are C_R,beta, with costs C_R²,beta². Thus the average trace value tau satisfies 0<tau<2beta: every such value is at most alpha< (n/m)beta<=1.5 beta. Take ell=tau/2. Condition (i) forces

    c(E)||Vu||_1 >= tau².

The difference between the average of the squared trace values and tau² is precisely s(1-s)d_L² or s(1-s)d_R². The actual cut norm cost subtracts c(E)L(x/P); the negative singleton has no overlap cancellation. Dividing by c(E)=n or m yields L(x/P)<=g_L s(1-s) or g_R s(1-s). Homogeneity gives (1). Zero total x is trivial.

Conversely, (1) guarantees some exclusive nonzero row for every column. For a left vertex i, take x_i=t>0, all other L entries zero, all R entries fixed positive with sum 1. A distinct left vertex is absent (m>=2). As t decreases to zero, every shared row incident to i contributes exactly 2A_row t, and other shared rows contribute zero. Dividing the left-face bound in (1) by t and taking the limit gives 2 sum_shared A_row<=g_L. For a right vertex j, take x_j=t, other R entries zero, all L entries positive with sum 1, and use an absent R vertex. This gives 2 sum_shared B_row<=g_R. Since each column norm is at least 1 and g_R<1/2, each has an exclusive nonzero entry. Thus V is injective over both fields.

## 3. Sufficiency via variance of transport trace values

The proof is for real u,f_E first; coarea and complexification then finish. For a nontrivial cut E with c=c(E), oriented atom e_i-e_j and z=f_E(e_i-e_j), define

    K=(a_i+a_j)c,
    slack_ij=K-4ell |f_E((T-ell I)(e_i-e_j))|.

As in the previous theorem, every atom slack is nonnegative. Separating atoms have sign-normalized tau>=beta>=ell, tau²<=K, and slack=K-tau²+(tau-2ell)². Nonseparating same-part atoms have normalized slack slack/c>=2. Nonseparating cross atoms have normalized slack at least (a+1)-4beta Delta/m. We will use the stronger estimate

    slack/c > 3 g_R   for every nonseparating atom.       (2)

To verify the cross case, write x=C_R/beta=sqrt((a+1)/2) in (1,3/2). Since Delta(C_L+C_R)=a+1 and m>=2,

    (a+1)-4beta Delta/m
      >=(a+1)(1-2beta/(C_L+C_R))
      >(a+1)(1-beta/C_R)=2x(x-1)>6(x-1)²=3g_R.

The last inequality is x<3/2. Same-part case follows from 3g_R<1.5<2.

### 3.1 Fully separated probability groups

Take arbitrary source and target probability distributions with disjoint supports, all sources inside E and all targets outside. Pair them independently. Let s,t be the probabilities that source/target are in L, and v(s)=s(1-s). Put d_E=d_L |E intersect L|+d_R |E intersect R|. The sign-normalized trace atom values are

    tau_LL=alpha, tau_RR=beta,
    tau_LR=alpha-d_E, tau_RL=beta+d_E.

Equivalently tau=beta+(alpha-beta-d_E) I_source_L+d_E I_target_L. Hence the variance is exactly

    Var(tau)=(alpha-beta-d_E)² v(s)+d_E² v(t).

The expectation of slack is >=E(K-tau²)+Var(tau), because E(tau-2ell)²=Var(tau)+(E tau-2ell)². Notice d_L m+d_R n=alpha-beta.

If both groups meet L and at least one is mixed, E splits L, c>=n. Every coefficient of a nonzero variance term in Var(tau) is at least d_L²: for the source variance the complement contains a left vertex, and for target variance E contains one. In addition every atom has K-tau²>=2(c-n), by the same-left, same-right and cross cost bounds. Thus

    E slack >= d_L² (v(s)+v(t))+2(c-n)
             >= c g_L (v(s)+v(t)).

If one group is pure R, say the target, t=0. The source variance coefficient is at least d_R² since the complement meets R. The same-right atoms occur with probability 1-s and have K-tau²=2(c-m); other atoms have nonnegative K-tau². Consequently

    E slack >= d_R² v(s)+2(1-s)(c-m)>=c g_R v(s),

using 2>=g_R s. The case source pure R is symmetric. If neither group has a mixed part profile, the variance target is zero. In all cases a fully separated block has normalized slack at least g_L times the sum of its two class variances. It has the stronger g_R coefficient on the other variance if one group is pure R. The same conclusions hold for the reversed orientation, using the complement of E.

### 3.2 General cut: conditioning and paying for lost variance

For arbitrary source/target probability distributions P,Q on disjoint supports, let p=P(E), q=Q(E), s=P(L), t=Q(L). Their independent transport has nonseparating probability

    N=pq+(1-p)(1-q).

Condition each distribution on membership in E or its complement, taking arbitrary conditional values on zero-probability events. The two separated blocks use Section 3.1; the two nonseparated blocks use (2).

The sum of source conditional variances contributed by the separated blocks is

    p(1-q) v(s_in)+(1-p)q v(s_out).

By total variance the difference from v(s) is

    pq v(s_in)+(1-p)(1-q) v(s_out)
       +p(1-p)(s_in-s_out)² <= N/4+N=5N/4.

Indeed v<=1/4 and p(1-p)<=min(p,1-p)<=N; the last follows because N is a convex combination of p and 1-p. The target has the same loss bound. The sum of both missing variances is at most 5N/2. The nonseparating normalized slack >3g_R N more than pays for these losses. Therefore for arbitrary cut and independent source/target transport,

    E slack >= c g_L (v(s)+v(t)).                         (3)

If one of the full probability groups is pure R, all its conditional distributions are pure R and its variance zero. Using the stronger separated-block coefficient and only one variance loss gives instead

    E slack >= c g_R (variance of the other group).       (4)

### 3.3 Absorb the actual overlap losses

For u!=0 in the zero-sum subspace let P_0 be total positive (and negative) mass. Use independent transport from u^+/P_0 to u^-/P_0. Its weighted atom norms realize A_*(u) exactly after multiplying by P_0. If both groups meet L, each positive support misses a left vertex in the other group, so (1) bounds their normalized losses by g_L times their respective class variances. Inequality (3) absorbs their sum. If one group is pure R, its loss is zero, and the other group misses a right vertex in the pure group. Its loss is <=g_R times its variance, absorbed by (4). If both pure R, neither has loss. The triangle inequality in the transport sum gives

    4ell |f_E((T-ell I)u)|<=c(E)||Vu||_1.

To get the identity bound, ordinary atom slack K-beta²|z| is nonnegative, and every cross atom has normalized identity slack >=a-1. The probability of a cross atom is s(1-t)+(1-s)t. Its difference from v(s)+v(t) is exactly (s-t)²>=0. Since all normalized overlap losses are bounded by g_R times the class variances and g_R<a-1, this identity slack absorbs both losses as well.

Every real f modulo constants is a nonnegative sum of upper cut indicators with exact coarea norm D(f). This proves both inequalities for real pairs. By injectivity from Section 2 and the general l1 complexification principle (overlap theorem Section 3), they hold for complex pairs too. The same trace and term-cap argument as before now gives the lower bound S² for every rank-(r-1) factorization; stars give equality. This proves Theorem 1.

## 4. A finite exact certificate, not a basis search

For each missing coordinate k, partition the nonnegative face x_k=0 into polyhedral cones by the sign of A_row x_i-B_row x_j for each shared row. On each cone L(x) is a homogeneous linear function. H(x)=P_L P_R/(P_L+P_R) is homogeneous concave (for example it equals (P_L+P_R)/4-(P_L-P_R)²/[4(P_L+P_R)]), hence superadditive. Every cone is pointed and generated by finitely many extreme rays. It is therefore enough to check (1) on its extreme rays: for a conic sum, L is the sum of ray losses and H is at least the sum of ray H values.

These rays have a simple enumeration. At a positive-support vector x consider the graph of shared rows for which A_row x_i=B_row x_j, restricted to its nonzero vertices. An extreme ray must have this balanced-edge graph connected. If disconnected, independently scale two components slightly, preserving all strict inequalities, zeros and active ratio equations; this gives a nontrivial decomposition. Conversely if connected, all positive coordinates are fixed up to common scaling by the active ratio equations, and any decomposition in the cone must satisfy the same zeros and active equations, hence is proportional. Singletons are allowed and have zero loss. Thus enumerate connected proper-support sets and spanning trees selected from their individual shared rows, propagate the positive coordinate ratios along the tree, and evaluate (1) at the resulting ray. Multiple rows between the same pair give different possible ratios. All such vectors lie in at least one sign cone, and every extreme ray occurs in this list. Apply the smaller g_L if any left vertex is absent, otherwise g_R. This finite exact algebraic check is necessary and sufficient for the fixed trace certificate; it is not a finite numerical sampling or an enumeration of factorizations.

For overlap only between one anchor pair, any support missing at least one coordinate can contribute loss only from that pair; adding positive mass in either class only increases H, so it is enough to test vectors supported exactly on the pair. There is a missing L vertex because m>=2, thus the coefficient is g_L. Writing their normalized masses s,1-s gives the stated 2M<=g_L. On each interval between breakpoints A_row s=B_row(1-s), h(s)=U s+W(1-s) with U,W>=0, so h(s)/(s(1-s))=U/(1-s)+W/s is convex there. Its maximum is at a breakpoint (or endpoint limit, which is dominated by the first or last interior breakpoint whenever there is a positive shared row). With one row its maximum is A+B. This gives a particularly small finite test.

## 5. Stronger sufficient allowances and scope

As a quick consequence, a simple global sufficient allowance is

    2 sum_shared (A_row+B_row)<=g_L.

For each row min(A x_i,B x_j)<=(A+B)x_i x_j/(x_i+x_j), which is at most (A+B)H(x), since the harmonic function is coordinatewise increasing. Sum over rows. This already improves the old uniform omega allowance by a factor growing with width. It is not necessary: the exact connected-ray criterion allows distributions of overlap across many distinct pairs.

The criterion also makes explicit the uniqueness of the fixed trace operator among linear trace certificates sharp on all stars. If a linear operator T' has trace S and gives a per-pair bound Re f(T'u)<=sqrt(A(u)D(f)) for every f(u)=1, summing on each star forces equality in every star pair. Thus for each i and all j!=i, e_i*(T'(e_i-e_j)) is the corresponding class star cost alpha,beta,C_L,C_R. These vectors form a basis as j varies, so each coordinate functional of T' is determined; T'=T. In particular failure of the singleton-cut test in Section 2 rules out any such linear trace certificate, not merely a different choice of its eigenvalues. The actual optimization over biorthogonal bases is nonconvex and need not admit such a certificate. We now prove a strict example of this distinction.

## 6. The actual sharp overlap interval strictly exceeds the trace interval

Assume B is unit K_{m,n}, and V shares rows only between one fixed left anchor i and right anchor j. Fix positive shared-row magnitudes A_l,B_l and scale them by epsilon, reducing private magnitudes so column norms stay a,1. Let h_0(s)=sum_l min(A_l s,B_l(1-s)), M=max h_0/(s(1-s))>0, epsilon_0=g_L/(2M). This is the exact trace threshold by Theorem 1. All column private magnitudes can remain positive for epsilon in a neighborhood of epsilon_0, since the total shared magnitude in either anchor is <=g_L/2 at epsilon_0.

**Claim.** There is epsilon_1>epsilon_0 such that every epsilon in [0,epsilon_1] still has exact minimum S², over real or complex factors. Thus the actual matrix sharpness threshold is strictly larger than the fixed trace threshold. No explicit optimal epsilon_1 is claimed.

### 6.1 Equality at the trace threshold

At epsilon_0 every minimizing basis is real up to reciprocal phases, by the equality rigidity in the minimizing-basis theorem. We first show none of its pairs can have a mixed sign support. If there is no cancellation between the anchors, the old disjoint trace slack forces each positive/negative support pure. Otherwise both anchors lie in one sign group. Reverse u,f simultaneously if needed, so this group is positive. Write its anchor masses as s,1-s times their positive total, 0<s<1. In the independent transport decomposition, combine the two anchor portions going to each negative vertex k into a mixed triple

    u_trip=s e_i+(1-s)e_j-e_k.

Other sources remain ordinary atoms. This grouped decomposition realizes the actual norm exactly because all grouped anchor pairs have the identical ratio, and all other rows are private or exclusive of this overlap. Each triple satisfies the trace inequality by the single-pair criterion. For precision, its transport slack normalized by c is >=g_L s(1-s), while its norm loss is 2epsilon_0 h_0(s)<=g_L s(1-s).

The equality conditions can be read from the proof of Section 3. If k in R, the variance bound uses g_R>g_L, so the triple inequality is strict. If either of its two constituent transport atoms is nonseparating, (2) gives strict slack because its weight is at least s(1-s). Otherwise k in L and c>=n. If c>n, the extra K-tau² terms give strictness, since 2(c-n)>g_L s(1-s)(c-n). If c=n, the same-L tau is alpha, while cross tau<=C_L. Equality in the variance gap requires cross tau=C_L. The cross-atom formula shows that this occurs only for a singleton cut at its left endpoint k (or complement). Equality also requires

    2epsilon_0 h_0(s)=g_L s(1-s),
    2ell=s alpha+(1-s)C_L.

Every negative target of the grouped anchors must therefore be the same k, because the cut is a singleton. Every coarea cut of f must be that same singleton (or the uniquely oriented complement), so f is proportional to e_k*. No other positive source is possible: an ordinary atom to k at that singleton cut has tau equal to alpha or C_L, neither equal to the strictly intermediate value 2ell. Consequently, up to scale and simultaneous sign, the only possible mixed equality pair is

    u=e_k-s e_i-(1-s)e_j, f=e_k*, k in L outside i.

No dual basis of equality pairs can contain such a pair. Indeed every other f' must satisfy

    f'(k)=s f'(i)+(1-s) f'(j).

For m>=3, the pure-support equality rules of the minimizing-basis theorem make every other functional a singleton or a same-class two-anchor functional with opposite coefficients. A singleton at i,j or k violates the displayed convex-combination relation. A same-class pair using one of these vertices also violates it: if both i,k are its left anchors, they have opposite coefficients; if just one is used, only one side of the relation is nonzero; and a right pair using j has both left values zero. Mixed equality functionals are also singletons. Therefore all r-2 other functionals would belong to the span of singleton coordinates outside {i,j,k}, of dimension r-3, impossible. For m=2 the additional pure left-pair functional has its two left values at distinct extremes, and every right value between them. The strict convex combination with the other left extreme cannot equal f'(k), so it too is excluded. Thus at epsilon_0 all minimizing bases are the pure ones already classified, and each of their term costs sqrt(A(u)D(f)) belongs to the discrete set {alpha,beta,C_L,C_R}.

### 6.2 Restricted tangent parameters retain a uniform margin

Let E_0={alpha/2,beta/2,C_L/2,C_R/2}, all strictly between 0 and beta. We show that for epsilon slightly above epsilon_0, the trace inequality still holds for ell in fixed neighborhoods of E_0, even though it fails for some other ell.

For grouped triples write R(s)=2epsilon_0 h_0(s)/[s(1-s)], extended continuously to endpoint limits. Its maximum is g_L and its maximizer set K is a compact subset of (0,1): with a finite positive set of shared rows the ratio is strictly increasing on the first nonempty breakpoint interval and strictly decreasing on the last one. Choose a neighborhood U of K with closure inside (0,1). On its complement g_L-R(s) has a positive minimum. For the only potentially tight cut type (k L, c=n, both separating, cross tau=C_L), the normalized transport slack is exactly

    g_L s(1-s)+(s alpha+(1-s)C_L-2ell)²/n.

For s in the closure of U, the half average [s alpha+(1-s)C_L]/2 stays in a compact subinterval of (C_L/2,alpha/2), separated from E_0. Choose fixed sufficiently small neighborhoods of E_0. Dividing the slack by s(1-s) then gives a uniform positive margin above R(s) for s in U. Outside U the margin g_L-R(s)>0 already suffices. For every other cut type there is also a uniform positive margin after division by c s(1-s): nonseparating and k R have the strict coefficient bounds just used; c>n has extra 2(c-n) above the required g_L s(1-s)(c-n); and a cross tau<C_L at c=n has strictly larger squared gap (alpha-tau)². There are finitely many cuts and targets, so the minimum of these margins is positive. Thus, for some delta>0, replacing R(s) by (epsilon/epsilon_0)R(s) with epsilon in [epsilon_0,epsilon_0+delta] still leaves the grouped triple inequality strict for 0<s<1 and ell in those neighborhoods. Ordinary atoms are unchanged. Grouping and coarea prove the restricted real trace inequalities, and l1 complexification extends them to complex pairs. Private magnitudes are still positive by decreasing delta if necessary.

### 6.3 Compactness finishes the actual matrix claim

Suppose there were epsilons decreasing to epsilon_0 from above with compressed norm product <S². Choose a corresponding basis with balanced sum <S. Normalize every u_k by A_*(u_k)=1 using reciprocal scaling. In a fixed neighborhood of epsilon_0, the actual norm A_epsilon has a uniform positive lower bound times A_* (use the private rows). Each term cost is <=S, so D(f_k) is uniformly bounded. Because B is connected, D is a norm on H*, and fixing one representative coordinate to zero makes the f_k a bounded finite-dimensional family. All normalized u_k are compact as well. Extract a convergent subsequence of the complete dual basis pairs, over the relevant real or complex field. The duality equations are closed; the limit is a basis, with balanced sum <=S at epsilon_0 by continuity. The exact trace theorem forces equality. Section 6.1 then implies that every limiting term cost belongs to {alpha,beta,C_L,C_R}. For all sufficiently large terms of the sequence, the tangent ell_k=sqrt(A_epsilon(u_k)D(f_k))/2 is in the neighborhoods of Section 6.2, hence the restricted trace inequality gives Re f_k(Tu_k)<=sqrt(A_epsilon(u_k)D(f_k)). Summing contradicts balanced sum <S because trace T=S. Therefore a positive neighborhood above epsilon_0 has no improving basis. Stars still attain S, proving the claim. The same compactness argument with non-pure minimizing bases, and the strict grouped-triple inequalities, also shows that after shrinking the neighborhood the earlier minimizing-basis list remains exact there.

This proves that the true matrix sharpness threshold is strictly larger than the exact fixed-operator trace threshold even for a single overlapping anchor pair. It does not determine the true threshold; the cross-anchor interpolation upper tests in the earlier overlap manuscript remain useful necessary conditions. In particular a failed trace certificate alone cannot be used to reject a candidate sharp input.

## 7. Status

All proofs here are analytic. The finite ray criterion is exact and effective, but may grow combinatorially with the overlap graph. The stronger certificate and the strict actual-versus-trace separation need independent mathematical review. No external-priority claim or additional original count is made.
