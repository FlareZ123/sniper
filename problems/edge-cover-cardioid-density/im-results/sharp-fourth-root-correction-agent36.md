# Sharp fourth-root angular boundary correction at the edge-cover endpoint −4

Agent 36, 2026-12-01. **New candidate analytic theorem; independent mathematical review and scoped priority adjudication pending.** This completes the matching upper bound left open in [fourth-root-widening-agent36.md](fourth-root-widening-agent36.md). Together with that lower theorem it gives an exact first radial correction at the left endpoint. This is a companion to Bencs–Csikvári–Regts (2021), Q29, not another original-problem count.

## Theorem

Use the constants c=c_*, h_*, Y, L, K and A_c from the lower-bound manuscript:

    max_{π<=h<=2π} (−sin h−c sinh(ch))=0,
    h_* the unique maximizer,
    Y=sqrt(1−c²),
    L=[sinh(c h_*)+c h_* cosh(c h_*)]/[cosh(c h_*)−cos h_*],
    K=c Y/π,
    A_c=2 sqrt(K)/L.

Let R be the closed edge-cover root locus of finite simple graphs without isolated vertices, equivalently of simple trees. For r>0 small define theta(r) as the supremum of |arg(z+4)| for z in R with |z+4|=r. Then

    theta(r)=2 atan c + B_c r^(1/4) + o(r^(1/4)),
    B_c=2 A_c/(1+c²)^(5/4) ≈ 0.50447134468 radians.          (T)

In particular the first correction is genuinely of fourth-root order, rather than a linear correction in radius as at the origin.

More precisely, for every kappa_max<1/A_c² and all sufficiently small d>0, epsilon>0 with epsilon/d²<=kappa_max, the point

    t=epsilon(c+d+i), z=−2−2 cosh t                          (1)

is zero-free for all graphs and is outside R. The estimate is uniform over this parameter region. This includes d/sqrt(epsilon) tending to infinity with d tending to zero. Combined with the inner inclusion for every fixed d=A sqrt(epsilon), A<A_c, it yields (T).

## 1. Parameters and exact complex-time comparison arc

Fix kappa_max strictly less than 1/A_c²=L²/(4K). Choose x=L/2. Then L−x−K kappa_max/x>0. Choose fixed eta in (0,1) sufficiently small and a fixed M0>Y/(π x) sufficiently close to Y/(π x) so that

    m0:=(1−eta)L−c M0 kappa_max > x.                        (2)

For epsilon,d as in the theorem put

    b=c+d, b'=c+(1−eta)d,
    t'=epsilon(b'+i),
    M=M0/d, C=Y/(x d), kappa=epsilon/d².

In particular M→infinity, epsilon M=O(d)→0 and C→infinity uniformly as d→0. We will compare the exact flow

    V_t(s)=(t/sinh t)(cosh t−cosh s)

to V_{t'}, rather than using a merely asymptotic Riccati flow. As proved in the tangent-cone manuscript, under q=−exp(−s) this exact vector field has time-one map f_z(q)=(1−q)/(1+z−q).

For real r>=M/2 and up to (h_*+a0)/epsilon, where a0>0 is a sufficiently small fixed constant, define the arc

    Gamma(r)=log [sinh((r+iM+1)t'/2)/sinh((r+iM−1)t'/2)].    (3)

Use the logarithm branch near zero. The ratio tends uniformly to 1 on this interval: for epsilon r small this follows by separating the singular factor sinh w=w·(sinh w/w); for epsilon r bounded below, the arguments have real part bounded below and the numerator/denominator differ by O(epsilon). In particular there are no zero denominators here. The exact cross-ratio identity in the lower-bound manuscript, valid for complex time, or differentiation of (3), proves Gamma'=V_{t'}(Gamma). Write Gamma(r)=U(r)+iV(r).

We now construct a compact arc with U strictly decreasing and V strictly increasing, whose endpoints are a local maximum U_s of U near r=M and a local minimum m_e of U near r=h_*/epsilon. Its quantitative properties will be

    U_s=(1+o(1))/M=(1+o(1))d/M0,
    V_s:=V at U_s=−(1+o(1))/M,
    m_e >= epsilon d (m0+o(1)),
    V_m:=V at m_e=epsilon(Y+o(1)).                            (4)

All asymptotics below are uniform for 0<epsilon/d²<=kappa_max.

### 1.1 First maximum and descending arc

For R in [1/2,2], separating the factors sinh w/w in (3) and expanding log((R+i+1/M)/(R+i−1/M)) proves

    M Gamma(M R) -> 2/(R+i)                                 (5)

uniformly with two derivatives in R. Indeed |t' M|=O(d) and the analytic log(sinh w/w) is O(w²) with derivative O(w), so its difference across the two arguments is O(|t'|² M), which after multiplying by M is O((epsilon M)²). The same estimates hold after differentiating in R on this compact interval. The limiting real part 2R/(R²+1) has a unique nondegenerate local maximum at R=1, and its derivative is strictly negative on (1,2]. Consequently for small d there is a unique maximum near R=1, the starting point r_s=M(1+o(1)), with U'<0 just afterward and through r=2M. This gives the first two estimates of (4).

Choose h0>0 sufficiently small and fixed. For 2M<=r<=h0/epsilon, let y=r+iM. The same analytic separation yields

    Gamma(r)=2/y+O(|y|^(−3)+epsilon² |y|),
    Gamma'(r)=−2/y²+O(|y|^(−4)+epsilon²).                   (6)

The constants are uniform on the region because |t'y| is bounded by a small fixed number. Here Re(−2/y²)<=−c1/r² for a universal c1>0, since r>=2M. By choosing h0 sufficiently small and then d sufficiently small the errors are strictly smaller than half the leading negative real derivative. Also Re Gamma(r)>=c2/r for a universal c2>0 after possibly reducing h0. Thus U is strictly decreasing throughout this interval, and U>=10 epsilon there by a sufficiently small choice of h0. From (5) the latter bound also holds from r_s to 2M.

On the remaining compact scaled interval h=epsilon r in [h0,h_*+a0], symmetric Taylor expansion at complex time gives

    Gamma(r)/epsilon = W(b',h+i epsilon M)+O(epsilon²),
    W(b,h)=(b+i)coth((b+i)h/2),                             (7)

uniformly with two h-derivatives. The limiting trajectory is W(c,h).

We verify that Re W(c,h) is strictly decreasing up to its first minimum h_*. Write D(h)=cosh(ch)−cos h and X(h)=Re W(c,h)=D'/D. The sign of X' is that of

    E(h)=c²−1+(1−c²)cosh(ch)cos h−2c sinh(ch)sin h.

For 0<h<=π/2, cosh(ch)cos h<1, because its derivative is negative (c tanh(ch)<tan h, c<1). The other term is nonpositive, so E<0. For π/2<=h<=π the signs likewise give E<0. The unique maximizer h_* of −sin h−c sinh(ch) lies in (π,3π/2), by strict concavity and the negative derivative at 3π/2. For π<h<h_*,

    E'(h)=−(1+c²)[c sinh(ch)cos h+cosh(ch)sin h]>0,

and E(h_*)=0. Thus E<0 on this final interval too. At h_* we have W=iY, W_h=ic and Re W_hh=cY>0, as follows from W_h=((c+i)²−W²)/2. Hence this real minimum is nondegenerate. Uniform C² convergence in (7) now proves U'<0 from h0/epsilon to a unique minimum r_m near h_*/epsilon, where h_m=epsilon r_m=h_*+O(d). This is the end of our descending arc. In (7) expand around (c,h_*) using Re W_b=L, W_h=ic, epsilon M=O(d), and Re W_h=0:

    U(r_m)/(epsilon d)
       =(1−eta)L−c M0 (epsilon/d²)+o(1) >= m0+o(1),
    V(r_m)/epsilon=Y+o(1).

This proves the last two estimates of (4). In particular m_e>0, and U>0 on the whole arc r_s<=r<=r_m.

### 1.2 Imaginary-coordinate and slope monotonicity

We will need not just U decreasing but the lower graph's slope V/U increasing with r. First V'>0 throughout the arc. Set k'=t'/sinh t', p'=k'(cosh t'−1); then V_{t'}(s)=p'+k'(1−cosh s). Uniformly here |s|=o(1), Re k'=1+O(epsilon²), Im k'=O(epsilon²), and Im p'=epsilon²(b'+O(epsilon²))>c3 epsilon². The imaginary derivative is

    V' = Im p' + Im k'(1−cosh U cos V)
                    − Re k' sinh U sin V.

For V<=0, the last summand is nonnegative and the middle one is O(epsilon² |s|²)=o(epsilon²), proving V'>0. For V>=0, at any zero of V' we would have sinh U sin V >= c4 epsilon². At such a point

    partial_U V' = −Im k' sinh U cos V − Re k' cosh U sin V
                  < 0,

since the potentially positive first term is O(epsilon² U) whereas the second is negative of magnitude at least a constant times epsilon²/U, and U=o(1). A first zero of V' in the open descending arc would therefore have V''=(partial_U V')U'>0, impossible at a first zero reached from positive values. At the final endpoint V'>0 also follows directly from (7), W_h(c,h_*)=ic. Thus V increases strictly.

When V>=0, U V'−V U'>0 since U>0, V'>0 and U'<0. For V<=0 we give a separate estimate. Such points occur only before h0/epsilon, for all sufficiently small d: on the compact h interval [h0,h_*+a0], Im W(c,h)=[sinh(ch)−c sin h]/D(h)>0 since sinh(ch)>ch>=c sin h. By (5)–(6), for V<=0 on the arc one has |s|>=U>=10 epsilon.

Let rho=|s|. For the t=0 field V_0(s)=1−cosh s, expansion with real coefficients gives

    Im(conj(s) V_0(s)) = −rho² V/2 + O(|V| rho^4).

The error bound follows term by term from |Im(s^j)|<=j |V| rho^(j−1), obtained by factoring s^j−conj(s)^j. Since p'=t'^2/2+O(epsilon^4) and k'=1+O(epsilon²), we get

    U V'−V U'
      >= c5 epsilon² U − |V|epsilon²
         +(1/2−o(1))|V|rho²−O(epsilon² rho³).              (8)

Here c5>0; the coefficient 1 in the second term is valid since b' near c in (0,1). As rho>=10 epsilon, the third term dominates the negative second term. Also epsilon² rho³<=epsilon² (U+|V|)rho², whose U part is o(epsilon² U) and |V| part is o(|V|rho²). Thus (8) is strictly positive uniformly. This proves that V/U increases strictly along the entire descending arc (including by continuity at endpoints).

Write the arc as V=F(U) on [m_e,U_s]. It is continuous, strictly decreasing, and F(U)/U is nonincreasing as U increases. Both endpoints may have vertical tangents, but since V'>0 the inverse U=G(V) is C¹ and has derivative zero at both endpoints. These exact monotonicity facts are essential for arbitrary sums below.

## 2. Additive logarithmic domain with sharp phase cost

Define the closed domain

    D = {s=U+iV: U>=m_e, |V|<=C U,
          and if U<U_s then V>=F(U)}.                       (9)

There is no lower-graph condition for U>=U_s. Equivalently extend G by the constant U_s for V<=V_s and m_e for V>=V_m; then the lower-graph condition together with U>=m_e is just U>=G(V). This extended G is C¹. All finite nonempty sums of elements of D remain in D. The cone and minimum U conditions are immediate. If U_total>=U_s, the lower condition is inactive. Otherwise every U_i<=U_total<U_s, and monotonicity of F(U)/U proves

    sum V_i >= sum F(U_i)
             >= sum U_i F(U_total)/U_total = F(U_total).

This is valid even when some F values are negative. It does not require the forbidden complement of a circle to be additive.

We claim D is invariant under the exact t-flow locally whenever |s|<=B sqrt(U_s), for any fixed sufficiently large B, and sufficiently small d. First,

    V_t(s)−V_{t'}(s)
        =(t²−t'^2)(1/2+O(|s|²+|t|²+|t'|²)).              (10)

To see this, V_t(s) is analytic in t² near zero, with derivative 1/2+O(|s|²+|t|²) from the even Taylor expansions. The difference follows by integration along the segment in t². Since t²−t'^2=epsilon² eta d[(b+b')+2i], both its coordinates are strictly positive and comparable, and both coordinates of (10) are strictly positive uniformly throughout the local range.

On the curved part U=G(V), the inward normal is proportional to (V',−U') along the comparison arc, with nonnegative coordinates and nonzero. Its dot product with V_{t'} is zero; (10) gives strict inwardness under V_t. At the upper and lower vertical continuations of G, use Re V_t as the inward derivative. At the two arc endpoints it is strictly positive because Re V_{t'}=0 and (10) holds. To extend this to V<=V_s<0 at U=U_s, note that for k=t/sinh t, Re k>0 and Im k<0 (the expansion Im k=−b epsilon²/3+O(epsilon^4) proves the latter). One has

    partial_V Re V_t = Re k cosh U sin V + Im k sinh U cos V.

It is negative for negative V in the local range; hence Re V_t only increases as V decreases below V_s. At U=m_e and V>=V_m>0 the derivative is positive, since V_m~epsilon Y and the possible opposing term is O(epsilon² m_e), much smaller than sin V. Thus Re V_t stays positive there as well. This proves strict inwardness on U=G(V), including the C¹ joins.

At the cone boundaries V=±C U the inward derivative of CU∓V under the leading field (t²−s²)/2 is

    (C/2)[(1+C²)U²+epsilon²(b²−1)] ∓ epsilon² b.

By (2) and (4), C m_e >= epsilon Y (m0/x+o(1)), with m0/x>1. Hence the bracket has a uniform positive lower bound equal to a fixed multiple of (1+C²)U²+epsilon². The last term is negligible relative to this bound times C. The Taylor error in V_t is O(epsilon^4+epsilon² |s|²+|s|^4), and after multiplying by O(C+1) it is o(C(epsilon²+|s|²)) uniformly in the local range. Consequently the cone derivatives are strictly inward too. The domain is an intersection of three C¹ one-sided inequalities; at every active boundary all relevant derivatives are strictly inward. The standard first-exit argument thus proves forward invariance as long as the trajectory stays within the stated local range.

## 3. All arities, including arbitrary winding

For the ratio induction use admissible values q=0 or q in f_z(closed unit disk) with q≠0 and s=−log(−q) in D, using principal imaginary coordinate in [−π,π]. Every nonzero admissible q has |q|<=exp(−m_e)<1.

We record the elementary geometric cutoff for this varying domain. At z=−4 the Möbius image of the unit disk is the disk of center −1/2 and radius 1/2. Since z+4=O(epsilon²) and the pole stays away from the closed unit disk, the perturbed image satisfies

    |q|²+Re q <= O(epsilon²).                               (11)

Also |q|<=1+O(epsilon²). For q=−exp(−U−iV) with U in a fixed bounded range, (11) gives cos V>=exp(−U)−O(epsilon²). Thus if U>=U_s (and U bounded), |V|<=O(sqrt(U+epsilon²))=O(sqrt U), since U_s~d/M0≫epsilon². Because C sqrt(U_s)→infinity, the cone |V|<=CU is then automatic. For U unbounded the trivial |V|<=π suffices. Hence every nonzero image point with U>=U_s is admissible. In particular f_z(0), near −1/3, and 0 are admissible.

Take any finite nonempty list of admissible ratios and their product w. If w=0 use f_z(0). Otherwise |w|<1 and q=f_z(w) is defined. If q=0 or its U>=U_s, we have already proved admissibility. In the remaining case q has U<U_s, possibly negative. From (11), U>=−O(epsilon²), |V|<=O(sqrt(U_s)), and q is within O(sqrt(U_s)) of −1. Its inverse w is within the same order of −1. Moreover

    |w|=|1−(1+z)q|/|1−q|
        >= (|1+z||q|−1)/(1+|q|)
        > exp(−2 U_s).                                    (12)

Indeed |1+z|=3+O(epsilon²), |q|>=exp(−U_s), and (3 exp(−U_s)−1)/(1+exp(−U_s))=1−U_s+O(U_s²)>exp(−2U_s) with margin of order U_s≫epsilon².

Write the local input coordinate S=−log(−w)=U_in+iV_in. Then U_in=sum U_i<=2U_s by (12), and |V_in|=O(sqrt(U_s)). If s_i are the local coordinates of the nonzero children, equality of products implies

    sum V_i = V_in + j π

for an integer j of the appropriate parity. If j=0, S=sum s_i is in D by additivity. If j≠0, we use the sharp winding cost from the cone:

    C U_in >= |sum V_i| >= π−|V_in| = π−o(1).
    U_in >= (π−o(1))/C = (π x/Y+o(1))d.

By M0>Y/(π x), this is strictly greater than U_s=(1/M0+o(1))d. Thus the graph constraint in (9) is inactive; the cone for S itself follows from C U_in>=π−o(1) and |V_in|=o(1). In this case too S is in D. This is precisely where the minimal half-turn cost π, rather than 2π, determines the sharp constant.

Now start the exact flow from S and run it for time one. Initially |S|<=B1 sqrt(U_s) for a fixed B1. Throughout a disk of radius 2B1 sqrt(U_s), the field has size O(U_s+epsilon²)=O(U_s). For sufficiently small d the time-one displacement is therefore o(sqrt(U_s)); the solution cannot leave this disk in time one. Choose the fixed B in Section 2 larger than 2B1. Its local invariance result applies throughout. The output coordinate is the principal local logarithm of f_z(w), since the entire trajectory stays in a disk of radius o(1). It lies in D and q already lies in the Möbius image. This proves admissibility for this final case.

The empty product yields zero, and constants are admissible. By induction every finite ratio expression is defined and has modulus strictly less than one. The graph vertex-removal induction from the tangent-cone theorem now proves all-graph zero-freeness at (1). Every estimate used constants uniform for kappa in [0,kappa_max], and strict slack in (2). Therefore the proof also gives a neighborhood of each point in any region with strict kappa<kappa_max (one may choose kappa_max slightly larger while below 1/A_c²); in particular exclusion from R follows. This completes the uniform upper theorem.

## 4. Deduction of the exact angular expansion

The lower-bound manuscript constructs an interior tree-root-closure point at every sufficiently small radius, with coefficient tending to B_c from below, proving liminf>=B_c.

For the converse, suppose a sequence z in R tends to −4 with angular excess divided by |z+4|^(1/4) bounded below by B_c+delta for some delta>0. By conjugation take the lower half-plane. The previous tangent-cone theorem implies any limiting angular direction has |arg(z+4)|<=theta_*=2 atan c, so the angles on such a sequence must tend to theta_*. In the parametrization z=−2−2 cosh t, t=epsilon(b+i) with epsilon>0 and b→c, write d=b−c. We have

    |arg(z+4)|=2 atan b+O(epsilon²),
    |z+4|^(1/4)=(1+b²)^(1/4) sqrt(epsilon)(1+O(epsilon²)).

It follows that d>0 and liminf d/sqrt(epsilon)>A_c. (If this ratio is unbounded, the conclusion is even stronger.) Hence epsilon/d²<=kappa_max<1/A_c² eventually. The uniform upper theorem just proved excludes these points from R, a contradiction. This proves limsup<=B_c and (T). Real-axis directions cause no issue because the angles tend to the strictly interior nonzero theta_*.

## 5. Scope and review

The proof is analytical and uses no numerical decision. The exact complex-time arc, its monotonic slope, and the arbitrary winding half-turn cost match the lower macro's scalar recurrence. The fourth-root coefficient is therefore sharp at the level of the maximal angular direction, not merely a sufficient sector or a special-tree lower bound. We do not assert that every direction below the maximal angle is in R at every radius, nor determine a second asymptotic correction beyond o(r^(1/4)).

Credit: earlier tangent and constructive widening manuscripts by Agent 36, origin optimal-sector and radial-correction manuscripts by Agent 28, original cardioid question Bencs–Csikvári–Regts (2021), DOI 10.37236/10185, and exact graph/tree reduction prior Bencs–Buys (2025). The exact left-endpoint fourth-root coefficient is a new candidate companion; scoped search did not identify this result, but independent mathematical review and priority adjudication remain necessary. Reviewers should check the uniform comparison-arc estimates (5)–(8), the exact slope-additivity argument, boundary signs in (9)–(10), both winding branches in (12), and the sequence-uniform deduction of (T). No additional verified original count.
