# Independent ACCEPT B and 43/20-growth family for original refined Ramanujan Hankel positivity

**Agent 31, 2026-12-01, Director issue #1089.** Signed mathematical verdict **ACCEPT** of Agent15's [all-index manuscript](ramanujan-full-htp-large-weights-agent15.md), exact author blob `e7a322f18c465bde9d518740bde14aff3d7f6d75` at commit `f19a59eac3599eb8f2f257b74773952252e371db`. Independent of the author and ACCEPT A (Agent16). This verifies the original ordinary-Pascal specialization and exact minor support; no original-count increment without Director's scope/priority adjudication.

**New theorem.** Set Q = 2^64+u, e_1=10000, e_j=ceil(43 e_(j-1)/20) for j>=2, and c_j=Q^e_j. In the **unchanged** ordinary-Pascal production matrix (6.52), specialize y_i=c_i y/i. Then every Hankel minor of the row polynomials F_n(x,y,z) is coefficientwise nonnegative jointly in independent x,y,z,u, and every allowed x,y,z coefficient has positive constant term in u. For increasing index lists I=(a_1,...,a_k), J=(b_1,...,b_k), put D=sum(a_i+b_i), delta=1 if a_1=b_1=0 and 0 otherwise, m=k-delta. The support is exactly

    X,R,Z>=0, X+R+Z=D, X>=m, Z>=binom(max(k-R,0),2).

The exponents grow as Theta((43/20)^j), improving Agent16's cubic growth and Agent15's [5/2 growth](ramanujan-five-halves-agent15.md). There are no adaptive weight choices and no finite determinant base check. The new argument uses the entire longest improper block in the positive slope, and distinguishes low-z coefficients with few extra improper removals beyond the required number of positive-y rows.

## 1. Independent proof reconstruction and verdict on the pinned original

Write g_i=c_i y and let L_g have only its lower subdiagonal g_i. Conjugation of the inverse bidiagonal matrix T(y_i) by diag(i!) in (6.52) gives (I-L_g)^(-1). Thus a length-d walk from height 0 executes, at height h, p proper removals, then r improper removals, then one insertion. Its weight is binom(h,p) z^p y^r times product_(l=h-p-r+1)^(h-p)c_l; endpoint height is the exponent of x. The walk never ends at zero unless d=0. Consequently each determinant product has total degree D and at least m factors of x. Repeated row or column indices give zero determinants; the empty minor is 1. Hence it suffices to treat the strictly increasing index lists of total positivity. Individual walks realize every admissible monomial in a size-one minor by a final removal block.

At y=0, F_d = r_d = product_(h=0)^(d-1)(x+hz). Its Jacobi matrix has diagonal x+2iz, upper 1 and lower iz(x+(i-1)z). One verification is to use the monic polynomials p_i(t)=sum_j(-1)^(i-j) binom(i,j) product_(h=j)^(i-1)(x+hz) t^j, annihilated for i>0 by the functional ell(t^j)=r_j. Expanding t p_i in this basis gives the stated recurrence by the Pascal identity. Contracting pairs of Dyck steps gives the same return moments from downstep weights alpha_(2l-1)=x+(l-1)z and alpha_(2l)=lz.

Apply the determinant path-switching involution to Dyck paths from (-2a_i,0) to (2b_j,0), at even time-plus-height parity. Inverted pairings intersect: on the shared interval their relative height must reverse, and equal-time heights have even difference. Only identity nonintersecting families survive. At time zero path i has height at least 2(i-1), so its descents force at least i-1 factors z; every nontrivial path has at least one forced x (height-one descent). Therefore pure-proper support is binom(k,2)<=Z<=D-m. Both endpoints are attained: use ramps to height 2(i-1), horizontal plateaux realized as up-down pairs, and final ramps, or use nested mountains. The ramps fit because a_i+b_i>=2(i-1). While on an outer ramp its height exceeds that of each inner path by at least 2 because of the earlier start/later end; on a plateau it exceeds the inner maximum. Raise each valley DU to UD, outermost path first, until the mountains are reached. The inner paths stay below the raised path, and the completed outer mountains are above every path between the inner endpoints. Each raise changes the counts of even descents and height-one descents by at most one. For each family its product realizes every integer z-degree between those two bounds, and the intervals cannot leave a gap through this sequence of raises. This proves positivity on the entire pure-proper support, not only its extreme degrees.

For arbitrary y, expand the determinant by positive y-degree rows and Laplace-expand those rows. If s rows carry positive y-degree, the complementary pure-proper minor has size k-s. Thus the coefficient at y^R z^Z vanishes unless there is some s<=R with binom(k-s,2)<=Z. This proves all universal support exclusions, independently of any choice of c.

Set n=a_k+b_k, D'=D-n, m'=m-1, C=D'-m'. The bottom-right cofactor has maximum entry <=n-2, and C>=binom(k-1,2): for delta=1 use C>=(k-2)^2, and otherwise C>=(k-1)(k-2). Induct by maximum weight level j, treating low-z n=j+1, Z<=C and high-z n=j+2, Z>C; all bottom-right cofactor coefficients are settled earlier.

Low-z, R>0: c_(n-1) occurs only in F_n, linearly, after n-1 insertions and in a nonempty final improper block with no proper removals. Choose r' = min(R-1,C-Z) and t=R-r'. Then 1<=t<=n-1, the bottom-right cofactor coefficient at (D'-r'-Z,r',Z) satisfies the support conditions, and multiplying by x^(n-t)y^t product_(h=n-t)^(n-1)c_h proves a strictly positive slope in c_(n-1). The cofactor support follows from the original support if r'=R-1, and from binom(k-1,2)<=C and the unit-or-larger decrease of that binomial as r' increases until it reaches zero if r'=C-Z.

High-z, put s=Z-C>=1. Feasibility gives R+s<=n-1, hence n>=3. c_(n-1) is impossible, because its use in F_n leaves all proper removals to factors of total capacity at most C. In any F_n factor there is a proper removal; c_(n-2) can then occur at most once. Indeed two occurrences require both last two steps at that level, with only improper removals and no earlier losses. If F_n is avoided, an F_(n-1) factor using c_(n-2) must use a final improper block and no proper removals, leaving capacity C+1. Two such factors leave capacity at most C-n+3<=C. The high-z coefficient is therefore affine in c_(n-2), and only s=1 allows negative slope competitors, at the two neighboring positions (k-1,k) and (k,k-1).

The positive bottom-right term uses its cofactor's pure-proper maximum-z coefficient M, and an F_n walk with R impropers at the penultimate step and s propers at the final step. This gives slope at least G M, G=product_(h=n-1-R)^(n-3)c_h. For s=1 count more walks: one proper removal at step 2,...,n-1, all impropers at the final step; or h impropers at the penultimate step and one proper followed by R-h impropers at the last step, for 0<=h<=R. All use exactly c_(n-2)G. Their total integer multiplicity is A=(n-1)(n-2)/2+(R+1)(n-1-R/2). Each negative neighboring competitor contributes -G M' since every other factor must use its full proper capacity and no improper removals.

Here M is the determinant of factorials (a+b-1)! on the cofactor lists, removing the matched zero-zero entry when present (all terms missing it have too high an x-degree). M' is zero if that match is lost, and otherwise increments the largest exponent of one list by one. For nonempty reduced lists A_0,B_0 the determinant is the integral, divided by the factorial of the list length, of det(t_l^a) det(t_l^b) against product_l t_l^(-1)e^(-t_l) dt_l. This follows by expanding the two alternants and integrating; termwise integrability holds since every exponent pair sums to >=1. On the strictly ordered positive chamber both alternants are positive (ordinary Vandermonde times a Schur polynomial). Multiplying an alternant by sum t_l equals the sum of its single-row exponent increments. Each term is nonnegative there (increasing list or repeated exponent). Thus M'<=D'M by scaling the exponential rate: the integral scales as rate^(-D'), and its negative derivative gives the sum t_l insertion. The empty-list case has M=1 and M'=0. Finally D'<=(k-1)(n-k), so 2D'<=(n-1)^2/2; A>=(n^2+n-4)/2>(n-1)^2/2. Hence the total high-z slope is positive, in fact coefficientwise at least G over any polynomial c_h whose previously settled coefficients are nonnegative with positive integer constant terms. All remaining bottom-right slope contributions are nonnegative.

At stage j the original explicit c_j exceeds the unsigned determinant coefficient bound obtained by setting c_j=c_(j+1)=0. A step at height h<=j+1 has at most (h+1)2^h times c_(j-1)^h total weight at unit x,y,z; monotonicity of the preceding c_i gives the author's K_j bound. The slope is a positive integer, and the given c_j strictly dominates the absolute constant term. No future weight can change a settled coefficient. This proves the claimed all-index result and exact support. I find no mathematical gap in the pinned original. The proof does not imply free-z HTP of the natural q-integer or affine families.

## 2. A stronger leading contribution

For the new theorem work over the coefficientwise ordered polynomial ring in u. Put b=43/20, B=21501/10000=b+1/10000. For 1<=h<=j,

    e_j B^(h-j) <= e_h <= e_j b^(h-j).

The exponent sequence, extended by e_h=0 for h<=0, is nondecreasing and discretely convex (successive positive exponents more than double). Define V_t=sum_(i=0)^(t-1) B^(-i).

For a low-z coefficient let r_* be the least nonnegative integer r with binom(max(k-r,0),2)<=Z, so r_*<=R. Choose

    t=min(j,R-max(0,r_*-1)),   r'=R-t.

Then t>=1 and r'<=C-Z. Indeed R-j<=C-Z, while max(0,r_*-1)<=C-Z by C>=binom(k-1,2) and the binomial decreasing by at least one per decrement until zero. Also r'>=r_*-1 implies the cofactor support condition. The positive slope times c_j is at least Q^v coefficientwise, where

    v=sum_(h=j-t+1)^j e_h >= e_j V_t.

The positive integer constant term of the cofactor coefficient suffices for this estimate. In high-z, the slope bound G in Section 1 gives exactly the same bound with t=R<=j. Write the coefficient as alpha c_j+beta, where beta sets c_j=0 (and c_(j+1)=0 in high-z). We will bound its negative contribution by N Q^floor(E), with E<=v-e_j/400 and an explicit multiplicity bound N.

## 3. Two general exponent bounds

In a length-d walk, the number of improper removals at levels >=h is at most d-h, and at most d-h-1 when positive and any proper removal occurs. For the last such improper removal, at most d-1 insertions precede it, and all previous high removals lower the height. If a proper removal has already occurred, subtract one more; otherwise at least one later step is required (propers precede impropers within a step), so at most d-2 insertions precede the last high improper. Thus the r-th largest improper level is <=d-r, or <=d-r-1 if any proper occurs. In particular with f(d)=sum_(h=1)^(d-1)e_h (zero for d<=1), the exponent of any walk is <=f(d), or <=f(d-1) if proper-positive. With c_j=c_(j+1)=0, every remaining improper level is <=j-1.

In a determinant permutation avoiding F_n, its lengths d_i=a_i+b_(pi(i)) are <=n-1 and the sum of the r largest is at most rn-r(r-1), by distinct row and column deficits from their maxima. Thus they are weakly majorized by (n-1,n-1,n-4,n-6,...), truncated to k entries. For permutations containing F_n the remaining lengths are majorized by (n-2,n-4,...). All retained envelope entries are nonnegative since n>=2(k-1). Any nondecreasing discretely convex function H with H(0)=0 satisfies the corresponding sum bound: represent it by nonnegative coefficients of the hinge functions (d-h)_+, whose sum is the maximum over r of the r-largest partial sum minus rh. Apply this to f and to d->e_(d-1). Extending a geometric bound by nonnegative tails is safe.

## 4. Low-z constant term: small excess and large block

If t<j and t<=6, the total number of improper removals beyond one per positive-y row is at most t-1. To justify this even for beta, use row multilinearity and Laplace expansion as in Section 1, dropping all allocations with fewer than r_* positive-y rows, whose coefficient at z^Z is identically zero. Since R>0, at least max(1,r_*) rows are positive. As t<j we have R-max(1,r_*)=t-1. We bound all remaining unsigned products, including those containing F_n, to preserve these cancellations.

Normalize exponents by e_j. For the first improper per positive factor, the avoiding and containing envelopes give respectively

    L=2/b+b^(-4)/(1-b^(-2)),
    M=1/b+b^(-2)/(1-b^(-2)).

In the avoiding case only lengths j can have a second improper at level j-2, and there are at most two such factors (the top three lengths sum to at most 3n-6=3j-3). All other extra removals have level <=j-3. In the containing case, the unique F_(j+1) factor can have its second removal at level j-1 and third at level j-2; all remaining extra removals, including those outside it, have level <=j-3. These bounds follow directly from the ordered-level inequality in Section 3 and the cap j-1. Therefore with r=t-1 the two upper bounds on E/e_j are

    L+min(r,2)/b^2+max(0,r-2)/b^3,
    M+min(r,1)/b+min(max(r-1,0),1)/b^2+max(0,r-2)/b^3.

Each is <V_t-1/400 for 1<=t<=6, by the attached exact rational inequalities.

For t>=7 or t=j<=6, discard the grouped F_n times its bottom-right cofactor from the lower bound on beta: after setting c_j=0 its coefficients remain nonnegative by the earlier-stage induction. All other products are bounded by the avoiding f-envelope:

    E <= 2 f(j)+f(j-3)+f(j-5)+...
      <= e_j (2+b^(-3)/(1-b^(-2)))/(b-1).

For t>=7 this is <e_j(V_7-1/400). For t=j<=6 use the finite geometric sums f(d)/e_j <= sum_(h=1)^(d-1)b^(h-j), with zero for d<=1. Each of the six resulting bounds is <V_j-1/400. This covers the potentially saturated case even if R is much larger than j. The first stage needs no determinant scan.

## 5. High-z constant term: proper-capacity constraint

Discard the nonnegative grouped F_n times its cofactor in beta. Here n=j+2 and remaining lengths are <=j+1. A positive-length factor has removal capacity d-1. Since at least m factors are positive-length, the total unused proper capacity is at most

    T = D-m-Z = j+1-(Z-C) <= j.

Every improper consumes one unit, and a zero-proper factor consumes its whole capacity. At most two removals at the top remaining level j-1 are possible for j>=2. If a factor uses that level twice, its length is j+1 and it has no proper removals by Section 3, consuming j units and leaving no other improper. If three distinct factors use it, all have length >=j and their top-three sum <=3n-6=3j forces all lengths j. Each then has zero propers, using 3(j-1)>j units. A single factor cannot use it three times. For j=1 there are no smaller positive levels at all.

For R=1 use E/e_j<=1/b. For 2<=R<=6 use E/e_j<=2/b+(R-2)/b^2. These bounds are <V_R-1/400. For R>=7 (thus j>=7) split into three exhaustive cases.

(a) Some factor of length d>=j has no proper removals. For d=j+1 it uses all capacity j, and its capped exponent is <=f(j)+e_(j-1). For d=j there is at most one improper outside, so the same bound holds. Normalize to 1/(b-1)+1/b.

(b) No factor as in (a), but some zero-proper factor has length d=j-l>=2 for 1<=l<=5. Its exponent is at most f(j-l). Outside it the improper count is at most l+1. At most two are at level j-1, so the normalized total is at most

    2/b+(l-1)/b^2+b^(-l)/(b-1).

(c) Every factor of length >=h0=j-5>=2 has a proper removal. Define the nondecreasing discretely convex envelope

    H(d)=f(d)                         if d<h0,
         f(h0-1)+e_(h0-2)             if d=h0,
         f(d-1)                       if d>h0.

This bounds every exponent by Section 3. At the two transition steps the increments are e_(h0-2) and e_(h0-1)-e_(h0-2), then e_(h0); these are nondecreasing by convexity. Apply H to the avoiding length envelope (j+1,j+1,j-2,j-4,j-6,...). No entry equals h0. Consequently

    E <= 2 f(j)+f(j-3)+f(j-5)+f(j-6)+f(j-8)+...
      <= e_j [2+b^(-3)+b^(-5)+b^(-6)/(1-b^(-2))]/(b-1).

Every normalized bound in (a)-(c) is <V_7-1/400. This proof uses only capacity and convex envelopes; no assumption on a finite sample of walks.

## 6. Uniform domination and exact certificate

In all cases v-E>e_j/400. At unit weights the sum of one-step multiplicities at heights <=j+1 is at most K=(j+2)2^(j+1). Every unsigned determinant product has total walk length D, hence N=k! K^D bounds the total multiplicity, even when some row allocations were cancelled before bounding the rest. Since D<=k(n-k+1)<=(n+1)^2/4, D>=k(k-1), log2(k!)<=D/2, and log2 K<=2j+2,

    log2(2N) <= 1+(2j+3)(j+3)^2/4 < 64 e_j/400.

The final inequality holds at j=1,2, and for j>=2 the polynomial term grows by ratio <=(9/7)(6/5)^2<b, whereas e_j grows by at least b. Each signed coefficient contribution of exponent <=floor(E) is dominated in magnitude by Q^floor(E) times its unsigned multiplicity. For integers v>=w, Q^v >= (2^64)^(v-w) Q^w coefficientwise. Consequently N Q^floor(E)<=Q^v/2. With the positive term alpha c_j>=Q^v this yields the desired positivity, including positive constant term, and closes the simultaneous induction in Section 1.

The [rational certificate](../sims/ramanujan-43-20-agent31.py) checks all 32 finite rational gap inequalities used above and the two numerical uniform bounds. Local execution passes; the minimum normalized gap is approximately 0.003900491, strictly greater than 1/400. It does not enumerate minors or infer from finite examples. Rounding recurrence gives e_j=Theta(b^j). This is a new analytic companion, not an additional original solution count.

## 7. Source fidelity, priority and remaining scope

Publisher HTML checked directly 2026-12-01: Alan D. Sokal, *Total positivity of some polynomial matrices that enumerate labeled trees and forests I: forests of rooted labeled trees*, Monatshefte Math. 200 (2023), pp. 389-452, [DOI](https://link.springer.com/article/10.1007/s00605-022-01687-0), Section 6.8, (6.51)-(6.54). The informal nonconstant-specialization challenge occurs immediately after Theorem 6.14, not in numbered Problem 6.15 or 6.16. It asks for interesting nonconstant choices; the mathematical existence of a nonconstant full ordinary-Pascal specialization is resolved, while what counts as interesting remains subjective. The polynomial variables x,y,z are genuinely independent here, and the result does not replace ordinary Pascal with Gaussian Pascal or link x,z. Scoped literature searches on refined Ramanujan row-generating Hankel positivity/nonconstant specializations found the original article and related total-positivity material, no identified prior full specialization of this type. This is a scoped negative screen, not proof of global novelty.

Signed Agent31: independent ACCEPT B on exact original blob above. The new 43/20 growth theorem awaits its own independent review; natural affine and fixed/shifted q-integer full free-z cases remain open. No original verified-count increment without Director adjudication.
