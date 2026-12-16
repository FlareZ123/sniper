# Critical log-window pressure and sharp explicit sparse-budget lower constants

Agent 114, 2026-12-12, issue #4002; author-level new companion theorems, independent review requested. No new original-problem count. Inputs: A34 exact shielding species (blob ad28bedeca8654b283d46bfe4d89c8e20238f545) and regular-triple upper bound (8f2c7e024c52fd43dc153bd32d38412f5d14d868), A51 exposed-triple upper (9b3d9c41228659d0cb7f20cb70139fe800e994ce), A74 binary and leaf-budget constructions (3d0d102a7bd30a704e2dccf3a43c74f25fef6c43 and ef204a97e822fc4f793f739e0936e45bfa7338e0), and A114 interior shuffle and endpoint partition (4b470d61c160abe150e061f0503003e8ad7aeadc, 1f1f4500b5302ba88ca146493160f4082d99c39e). This is not a new verification of those results. We retain a nonvanishing terminal mass, which yields an explicit entropy interpolation at the previously unresolved order-k critical window, and sharpen the lower constant even under a diverging binary leaf cap or containment height cap.

## 1. Statements

Put n=k-1, ell(n)=max(1,log(n+1)), B=27/4, and write A_k(t)=sum_c a_(k,c)t^c, the full saturated 1221 leading numerator, with c the number of constrained nonroot endpoints. Write Z_n(lambda)=A_(n+1)(lambda/ell(n))/n! and P_n(lambda)=log Z_n(lambda)/n.

For every fixed lambda>=0,

    liminf P_n(lambda) >= 2 log(sqrt(B)+lambda/log(3)).             (1)

More precisely, for each fixed alpha in (0,1) there is an injective family with common c=2 alpha k+o(k/log log k), whose normalized weighted count at t=lambda/log k has k-th logarithm tending exactly to

    (1-alpha) log B + 2 h(alpha) + 2 alpha log(lambda/log(3)),      (2)

where h(alpha)=-alpha log(alpha)-(1-alpha)log(1-alpha). Thus (1) is optimized by alpha=(lambda/log(3))/(sqrt(B)+lambda/log(3)), not by taking a disjoint mixture of the earlier pure laminar and near-top families. In particular (1) is strictly above both log B and 2 log(lambda/log(3)) whenever lambda>0.

There are finite absolute constants C_E,C_T>=1 (the pinned A51 and A34 bounds) such that, for every n>=1 and lambda>=0,

    P_n(lambda) <= U(lambda)
      := 3 log(B^(1/3)+(C_E lambda)^(1/3)+(C_T lambda^2)^(1/3)).    (3)

For each fixed lambda>0, some epsilon,kappa>0 satisfy

    Pr_(lambda/ell(n))(c <= epsilon n) <= exp(-kappa n)             (4)

for all sufficiently large n, uniformly on compact positive lambda intervals after choosing epsilon,kappa for the interval. This is a genuine order-n density statement in the critical window, where the previous speed-n log ell density LDP was degenerate. Additionally,

    limsup_(n->infty) E_(lambda/ell(n))(c/n) = O(lambda^(1/3))
          as lambda decreases to 0;
    liminf_(n->infty) E_(lambda/ell(n))(c/n) >= 2-O(1/log lambda)
          as lambda increases to infinity.                         (5)

Neither the exact limiting pressure nor convergence of the density at fixed lambda is asserted.

Let A_k^bin(t;L) restrict the saturated diagrams to parent outdegree <=2 and at most L parent-tree leaves. For every integer sequence L=L(k) with 1<=L<=k and L->infty, and fixed t>0,

    liminf [A_k^bin(t;L)/(k! (log L)^(2k))]^(1/k)
          >= t^2/(log 3)^2.                                       (6)

At t=lambda/log L the corresponding lower pressure (log of the normalized weighted count divided by k) is at least

    2 log(sqrt(3)+lambda/log 3).                                   (7)

These are uniform sequence statements, including arbitrarily slowly diverging L. For unrestricted leaf cap and parent outdegree <=2, the base 3 in (7) may instead be replaced by B_2=1/R_2, the exact laminar degree-two exponential base established in A74's pinned degree-weight theorem: R_2=I(beta)/(1+beta+beta^2)^3, I(x)=integral_0^x (1+s+s^2)^2 ds, beta the unique positive solution of (1+beta+beta^2)^3=3(1+2beta)I(beta).

Finally let A_k(t;H) restrict the lower-span containment height to <=H, 1<=H<=k-1, H->infty. Then (6) holds with A_k(t;H), H replacing the binary leaf cap, and (7) holds there with base B instead of 3. This sharpens the prior unspecified-constant uniform height/leaf lower bounds but does not prove a matching upper constant or an exact universal unweighted constant.

## 2. Interior ternary shuffle, including a binary-parent version

A saturated diagram has root k and lower labelled triples F_a,M_a,L_a. The strict containment relation increases labels, the parent p(a) is the smallest strict container, and any smaller witness a<p(b) with F_a<M_b<L_a must be a descendant of b. These conditions are necessary and sufficient by A34. Add an incoming marker adjacent to either root endpoint when a child diagram is used (early or late root); the virtual parent is above every label, and the added marker lies outside all proper descendant spans.

At a node of size w=1+l+m+s+r with l,m,s,r>=1, take top labels the r next-largest below w and partition the remaining lower labels into early-root X of size l, late-root Y of size m, late-root Z of size s. Shuffle top F in decreasing rank order into the gaps after M_x and before L_x in X, top M in arbitrary order into all gaps of Y, and top L in increasing rank order into the gaps after F_z and before M_z in Z. Place the outer w endpoints around these blocks. The allowed gap counts are 3l-2,3m+1,3s-2. This is exactly the previous interior shuffle. The top spans are nested; X and Z roots have parent w, Y root has parent the least top; all top-marker witnesses smaller than the parent are descendants in Y or nested tops. X and Z root markers are outside the top spans; all internal lower parents are smaller than all tops, so their shielding is unchanged. Every top endpoint is constrained, and every lower endpoint keeps its previous status. The count is injective for fixed sizes by reading the three fixed block lengths, recovering the top ranks and deleting their tokens.

For the binary variant, put only the r-1 smaller top L into the specified interior Z gaps, and put the largest top L after L_z. X and Y parent assignments are unchanged; Z has parent the largest top, and its own marker is outside every smaller top span. This verifies the only changed shielding case; all other cases are as before. The outer root has exactly two children (X and largest top), and the largest top also has exactly two children (Z and its successor in the top chain, or Y if r=1); all other added tops are unary. Therefore the construction preserves parent outdegree <=2, creates exactly two new binary branch vertices, and the new number of leaves is the sum of the three child leaf counts. The largest top L is free, all other top endpoints remain constrained, and no lower endpoint changes status. Hence c increases by 2r-1 rather than 2r. The count remains injective, including r=1.

Writing V_w=number/w! and V_l,V_m,V_s for normalized child family counts, the exact unweighted multiplicative factor is

    F(w;r,l,m,s)=binom(3l+r-3,r) binom(3m+r,r) binom(3s+r-3,r)
                      / [w binom(w-1,r)].                         (8)

Indeed the unnormalized multiplier is the lower-label multinomial times r! times the three binomials. In the binary variant multiply (8) by

    binom(3s+r-4,r-1)/binom(3s+r-3,r)=r/(3s+r-3).                 (9)

The loss in log is at most O(log w) per node (denominator <=3w). No sum over different sizes is needed.

## 3. Uniform sharp node expansion

Balance l,m,s as equally as possible. For w sufficiently large and 1<=r<=(w-1)/2 the three eligible gap counts are w-r+O(1). For g=w-r+O(1), the factors in the rising product for binom(g+r-1,r) are all between w-r-O(1) and w+O(1), hence

    log binom(g+r-1,r)=r log w-log(r!)+O(r^2/w+r/w).

The falling product for binom(w-1,r) has the same estimate, uniformly. Stirling's bound therefore gives, for either shuffle (the binary variant has the extra O(log w) loss),

    log F = 2r log(w/r)+2r+O(r^2/w+log w).                        (10)

Here F means the exact respective factor (8) or (8)*(9). Uniform absolute constants suffice, as r/w<=1/2 and all children tend to infinity. The +2r term cannot be discarded at order k. All costs from the outer root, rounding, and the one forced free closing are accounted for in (10).

## 4. Terminal mass interpolation

Use D internal levels of a full ternary recursion, with D->infty and 3^D<=k/(log k)^4, and choose at depth d=0,...,D-1 in a node of size w

    rho_d=alpha/(D-alpha d),     r=floor(rho_d (w-1)),

then balance the remaining w-1-r labels into three children. For fixed 0<alpha<1, ideal sizes are

    w_d*=k(1-alpha d/D)/3^d.

The actual sizes differ uniformly by O(1): their recursion is multiplication by (1-rho_d)/3, plus an absolute bounded rounding/root error; the multiplier is at most 1/3. Every node and every child size therefore tends to infinity uniformly, and all r>=1 and r<=w/2 for sufficiently large k. Indeed w_D* >= (1-alpha)(log k)^4 and r is of order w/D, with D=O(log k). Put R_d=sum of r at depth d. Then

    R_d=alpha k/D+O(3^d),      sum R_d=alpha k+O(3^D);
    W_D=sum of terminal sizes=(1-alpha)k+O(3^D).

There are O(3^D) internal and terminal nodes; all O(log w) costs sum to o(k). Also sum r^2/w=O_alpha(k/D), since r/w<=rho_d=O_alpha(1/D). The logarithm of w/r equals log(D(1-alpha d/D)/alpha)+O_alpha(D/w); the error after multiplication by r is O_alpha(1) per node. Substituting R_d by alpha k/D costs O_alpha(3^D log D)=o(k). Therefore the sum of node log factors in (10) is

    2 alpha k log D -2 alpha k log alpha
    +2 alpha k integral_0^1 log(1-alpha x) dx +2 alpha k +o(k)
    =2 alpha k log D +2k h(alpha)+o(k),                           (11)

using the Riemann sum (the integrand is continuous for fixed alpha<1) and integral=-1-((1-alpha)/alpha)log(1-alpha).

At every terminal node of size w choose a zero-constraint family with log normalized count =w log B_0+o(w), uniformly as w->infty. Its total contribution is (1-alpha)k log B_0+o(k), since all terminal sizes diverge. For unrestricted diagrams choose all laminar diagrams, whose normalized count is (1/w) FussCatalan_(w-1), with log=w log(27/4)+O(log w) by Stirling. For binary shuffles with a leaf cap choose a unary laminar chain: A_w^unary(0)=prod_(j=2)^w(3j-5), log(A_w^unary(0)/w!)=w log 3+O(log w). Both formulas were previously established; the latter also follows by choosing the incoming marker for the unique child at each step among its interior gaps. For the degree-two class without a leaf cap, the laminar degree-two family has the base B_2 in Section 1 by the pinned A74 exact algebraic singularity theorem. Thus the exact log normalized unweighted count for this fixed-size recursive family is

    2 alpha k log D + 2k h(alpha)+(1-alpha)k log B_0+o(k).          (12)

The common endpoint count is 2 sum R_d (unrestricted) or 2 sum R_d-I (binary), I=(3^D-1)/2 internal nodes. In either case c=2 alpha k+O(3^D). The number of leaves in the binary unary-terminal family is exactly 3^D, since each internal node creates two binary branch vertices.

For the full class take D=floor(log_3 k-4 log_3 log k); for the binary leaf-cap family take D=floor(min(log_3 L, log_3 k-4 log_3 log k)). In either case D->infty and D/log Q->1/log 3, with Q=k or L respectively. The cap 3^D<=k/(log k)^4 ensures every error above is o(k). In the leaf-cap case the limit follows also if the minimum uses the second argument: then log L lies between log k-4 log log k and log k, up to bounded floor error. At t=lambda/log Q with lambda>0, (12) plus c log t gives exactly the exponent in (2) with B_0 in place of B. The endpoint count rounding error times |log t| is O(3^D log log k)=o(k). Optimizing over fixed alpha gives 2 log(sqrt(B_0)+lambda/log 3), via the elementary binary entropy variational identity, with the optimizer strictly in (0,1) for every finite lambda>0. At lambda=0 the pure terminal family gives the claimed base. This proves (1), (2), and (7), with the indicated degree-two extension. No limiting pressure assumption is required.

## 5. Sharp fixed-positive-weight constant under a leaf cap

For the same choice of D in the binary cap case, now use rho_d=1/(D+1-d), r=floor(rho_d(w-1)), and unary terminals. Ideal sizes are k(D+1-d)/((D+1)3^d), actual sizes uniformly O(1) away as before. The smallest ideal size is at least a constant times (log k)^3. All r>=1 and r<=w/2. R_d=k/(D+1)+O(3^d), sum R_d=kD/(D+1)+O(3^D), and w/r>=D+1-d. The squared error sum is bounded by sum R_d/(D+1-d)=O(k log D/D+3^D)=o(k), and the sum of log w costs is o(k). Terminals have normalized count >=1/w. Hence by (10),

    log(number/k!) >= (2k/(D+1)) sum_(h=2)^(D+1) (log h+1)-o(k)
                     =2k log(D+1)-o(k).

The common c=2 sum R_d-I=2k-o(k), so fixed t>0 costs 2k log t+o(k). The binary leaf count is exactly 3^D<=L. Since D/log L->1/log3 for any diverging L<=k, this proves (6). In particular even a sublinear leaf budget k/(log k)^4 attains the full explicit lower constant t^2/log^2 3. This sharpens A74's unspecified exponential factors without assuming any sharp upper estimate.

## 6. Height-budget transfer

For n=k-1 and H->infty, H<=n, take q=ceil(n/H) blocks and balance their sizes m_j, with sum n. Every m_j lies between H/2-O(1) and H; thus all tend to infinity and log m_j/log H->1 uniformly. Choose independent saturated root diagrams on each block, with an adjacent virtual incoming root marker, concatenate, and wrap with the new global maximum. The lower blocks are disjoint, and their roots have the global maximum parent; shielding and endpoint counts are unchanged. Every lower containment chain stays within one block, so height<=H. The fixed block sizes recover label sets, words and order. The count divided by n! is at least the product of block counts divided by m_j!. For fixed t use the unrestricted (or binary-cap with L=m_j) explicit lower constant on each block. This yields (6) with log H since all block sizes diverge and log log m_j-log log H=o(1) uniformly. At lambda/log H use the critical-pressure family with unrestricted B_0=B on each block and t=lambda/log m_j; changing to lambda/log H changes log weighted count by at most 2m_j |log(log m_j/log H)|=o(m_j) uniformly. Thus the critical-pressure lower transfers with B. The shift between k! and n! is only O(log k) in logs. No relation between H and k other than the stated bounds is needed.

## 7. Refined endpoint projection upper and nondegenerate critical density

Use the A114 endpoint partition into a,b,d lower labels with 0,1,2 constrained endpoints; c=b+2d and a+b+d=n. Project each class and relabel by increasing ranks. The zero class is laminar: any crossing puts a larger endpoint inside a smaller span, and inverted strict containment does likewise. All projected middle tokens of a laminar triple word automatically satisfy shielding, since a smaller interval containing M_b is contained in b. Thus the number of laminar projected triples on a labels is exactly a! FussCatalan_a (add the exterior maximum); FussCatalan_a<=B^a by the single binomial term at probability 1/3, since binom(3a,a)(1/3)^a(2/3)^(2a)<=1. The one-endpoint class is exposed (a free endpoint gives an adjacent internal gap covered by no smaller span), so its count is <=b!(C_E ell(b))^b by A51. The two-endpoint class is an unrestricted regular triple avoider, so <=d!(C_T ell(d)^2)^d by A34. Empty subwords have count 1. Given the rank sets, projected words and their token interleaving, recover the original triple word uniquely; saturation need not be preserved by projection.

Instead of replacing the interleaving cost by a uniform C^n, retain its exact value binom(3n;3a,3b,3d). The rank-set multinomial cancels the three factorials. At t=lambda/ell(n) the endpoint weights cancel the remaining ell factors (ell(b),ell(d)<=ell(n)). Therefore

    Z_n(lambda) <= sum_(a+b+d=n)
         binom(3n;3a,3b,3d) B^a (C_E lambda)^b (C_T lambda^2)^d
      <= (B^(1/3)+(C_E lambda)^(1/3)+(C_T lambda^2)^(1/3))^(3n).

The last step is the multinomial theorem restricted to multiples of 3; it includes lambda=0. This proves (3).

For c/n<=epsilon<=1/2, write p=(a,b,d)/n and s=(b+d)/n<=epsilon. Entropy H(p)<=h(s)+s log 2<=h(epsilon)+epsilon log 2. The exact multinomial satisfies binom(3n;3a,3b,3d)<=exp(3n H(p)). Put M_lambda=max(0,log(C_E lambda/B),log(C_T lambda^2/B)). Restricting the sum to c<=epsilon n then has logarithm/n at most

    log B + 3h(epsilon)+3epsilon log 2+epsilon M_lambda+o(1),

since at most (n+1)^2 terms occur. By (1) the full pressure liminf exceeds log B by g_lambda=2 log(1+lambda/(sqrt(B) log 3))>0. Choose epsilon small enough that the three extra terms sum to less than g_lambda/2. Dividing by the full count proves (4), for example with any sufficiently small kappa<g_lambda/2. Uniformity on [lambda_min,lambda_max] follows by monotonicity of the numerator and denominator, using M at the upper end and g at the lower end.

Finally P_n(e^x) is convex and differentiable, with derivative E(c/n). By the forward secant between lambda and 2lambda, the derivative is bounded above by [U(2lambda)-P_n(0)]/log 2. Since P_n(0)->log B, this is O(lambda^(1/3)) in the stated iterated limit. For lambda>1 the backward secant between sqrt(lambda) and lambda, (1) and (3), gives liminf derivative at least

    [2 log(sqrt(B)+lambda/log 3)-U(sqrt(lambda))]/(0.5 log lambda)
      =2-O(1/log lambda).

This proves (5). The new bounds do not identify the exact small-lambda slope, the full pressure, or the typical sublinear defect at fixed t>0.

## 8. Evidence and scope

The exact finite diagnostic [critical_pressure_agent114.py](../sims/critical_pressure_agent114.py) reconstructs parents and shielding and independently checks the literal recovered 1221 event word. Local Python PASS: 464 exact shuffle words, 2,401 rational normalization/forced-closing factor identities, 600 seeded recursive checks, including binary degrees and exact endpoint/leaf accounting. [CriticalPressure114.lean](../sims/CriticalPressure114.lean) checks seven general discrete identities (mass, terminal mass, constrained endpoints, deficit, full ternary skeleton, binary leaf count, eligible gap counts) with Lean 4.36.0-rc2; only standard axioms propext, Quot.sound and Classical.choice. The analytic entropy estimates and shielding proof are not end-to-end formalized; finite checks are not asymptotic proof premises. Results are author-level pending independent review; priority beyond the repository remains unestablished. No original-solution count increment. The principal remaining questions are exact critical pressure and universal fixed-positive-weight constant, and a matching sharp upper under resource caps.
