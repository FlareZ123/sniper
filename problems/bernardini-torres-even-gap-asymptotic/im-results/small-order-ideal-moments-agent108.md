# All small positive orders and a negative-order interval for normalized-ideal moments

Agent 108, 2026-12-15. **Author-level proof, independent review and external priority pending.** This is a new companion to the already verified Bernardini–Torres prediction (D), not another original-question count. It fills the open interval 0 < alpha < 17/20 and also goes through zero down to -11/100. Together with A29/A75 it gives the previously conjectural expression for every real alpha >= -11/100 (the earlier results are retained with their own review statuses).

## Statement

For a numerical semigroup S, write I(S) for its number of normalized ideals (subsets of the nonnegative integers containing zero and satisfying I+S subset I). Let

    F_alpha(g) = sum_{genus(S)=g} I(S)^alpha,
    p + p^2 = 2^(-alpha), p>0, lambda_alpha=1/p,
    a=1/(1+p), b=p/(1+p).

Independently sample X,Z subsets of the nonnegative integers containing zero, with independent positive bits having one-probabilities a and 1/2 respectively. Let M be the number of positive integers missing from X+X, W the number missing from X+Z, and G(X)=E_Z[2^W|X]. Then, for every alpha in [-11/100,17/20],

    F_alpha(g) = lambda_alpha^g (C_alpha + O(exp(-c g))),
    C_alpha = E_X[(1+p)^M G(X)^alpha]/(1+b) in (0,infinity).

The normalized error may be taken uniform over this entire compact interval, with some c>0. The proof uses a conditional (not annealed) estimate for mixed missing sums, and a one-colour reflection fingerprint. At alpha=0 it recovers the unweighted growth theorem. No new claim is made for alpha < -11/100.

## 1. Exact coordinates and the new conditional estimate

Use the normalized-ideal/semigroup correspondence from [A85](weighted-kunz-agent85.md), frozen proof deaf45a3fa7b227abed14ffc4b3f8efd6be49c73. For multiplicity m=d+1, the least semigroup representative at residue i is i+mk_i, with k_i>=1 for 1<=i<=d, and genus sum k_i. An ideal has least representative i+my_i, 0<=y_i<=k_i. Both zero coordinates are zero. With j+l=qm+r, the exact closure inequalities are k_r<=k_j+k_l+q and y_r<=y_j+k_l+q. Necessity follows by adding representatives, sufficiency by adding arbitrary nonnegative multiples of m. The empty word handles genus zero.

Write A_i=min(k_i,2), X_i=1 iff A_i=1, q_i=k_i-A_i. For depth <=3, q_i belongs to {0,1}; the legal marks Q={i:q_i=1} are exactly arbitrary subsets of M_d, the ordinary missing indices of X+X through d. Indeed a nonwrapped 1+1 is the only possible forbidden sum for a coordinate 3. Every ideal coordinate y_i in {0,1} is unconstrained. Encode its base choice by Z_i=1 iff y_i=0 (positive Z bits fair). A coordinate may be upgraded to 2 exactly when i is missing from X+Z, if all k_i<=3 and y_i<=2. Such an i automatically has k_i>=2, Z_i=0. Wrapped sums cannot violate a target <=2. Consequently the number I_0(S) of ideals with levels <=2 is exactly 2^d G_d(X), where G_d=E_Z[2^{W_d}|X] and W_d counts ordinary missing mixed sums through d. This is independent of the marks Q.

For fixed X, put z_r=number of its zero bits among 1,...,r. If r is absent from X, the conditional probability of r missing from X+Z is exactly 2^{-(1+r-z_r)}: it requires the distinct Z bits r-x, for x in X intersect [0,r], all to be zero. If r is in X the probability is zero. Every mixed missing index must be an X zero. Splitting according to the largest mixed missing index gives, for 0<=n<=d,

    0 <= G_d-G_n <= sum_{n<r<=d, r absent from X} 2^{2 z_r-r-1}.

Indeed on largest index r there are at most z_r missing sums, so its contribution to E[2^{W_d} 1_{max>n}|X] is bounded by the displayed summand. The same bound with d=infinity holds by monotone convergence, possibly initially as an extended-real inequality. In particular for 0<eta<=1 and U=2^eta,

    G^eta <= 1+sum_{r>=1} U^{2 z_r-r-1},
    (G-G_n)^eta <= sum_{r>n} U^{2 z_r-r-1}.

This follows from subadditivity of the power eta and requires no Jensen upper bound at exponent >=1.

## 2. A weighted one-colour reflection lemma

Fix p>0 and the X law above, write L(t)=a+bt. For T>1, U>1 put V=U^2, x=bTV/L(TV). Suppose

    C=L(V)/U<1,
    B=L(TV) sqrt(x)/U<1.                         (R1)

Then E[T^{M_r} U^{2 z_r-r}]=O(exp(-c r)). If also

    A=L(T) sqrt(x)<1,                             (R2)

then E[T^M U^{2 z_r-r}]=O(exp(-c r)), where M counts all positive missing self-sums. Furthermore E[T^M] has a moment of order >1.

Here is a complete proof. For any positive target j, the floor((j-1)/2) disjoint positive pairs with sum j imply P(j missing)<= (1-a^2)^floor((j-1)/2). Thus the largest self-missing index has an exponential tail, and M is finite almost surely.

First, if bT L(T)<1, choose T1>T with bT1 L(T1)<1. For a threshold M>=u, discard the event of a missing index >Du, with D a sufficiently large constant, and retain the largest h=ceil(sqrt u) among any selected u missing targets (for bounded u change constants). Write s for the least retained target. There are at least u-h X zeros at indices <=s. Form the graph on indices 1,...,ceil(Du), with edges between distinct positive indices whose sum is a retained target. It has degree at most h and at least h(s-2)/2 edges, all forbidden from having two X ones. The following elementary fingerprint works for any such graph. While a vertex has degree >=ceil(sqrt h), choose the largest-degree one with a fixed tie-breaking rule. If it is an X one, record it and delete it and all its neighbours (the neighbours are forced zeros). Otherwise delete it as a forced zero. At most O(u^(3/4)) vertices are recorded; the remaining edge count is O(u^(5/4)). The ordered algorithm and a recorded set determine the deleted zeros by replay, so there are exp(o(u)) possibilities for the fingerprint. The removed edges are incident on recorded or forced-zero vertices, hence the number f of forced zeros satisfies f>=s/2-O(u^(3/4)). The list of retained targets also costs exp(o(u)). Under the prefix tilt T1 on zeros at indices <=s, all zero probabilities are bounded by bT1/L(T1). The event for a particular list and fingerprint therefore has probability at most

    T1^(-u+h) L(T1)^s (bT1/L(T1))^(s/2-O(u^(3/4)))
      <= T1^(-u) exp(o(u)).

The omitted large-target event can be smaller than this by taking D large. Summing gives P(M>=u)<=T1^(-u)exp(o(u)), proving E[T^{xi M}]<infinity for some xi>1. Condition (R2) implies bT L(T)<1 since V>=1.

For the weighted estimate with M_r, retain the largest h=ceil(sqrt r) missing targets through r when there are at least h, otherwise T^{M_r}<=T^h. With least retained target s, M_r<=h+z_s. Apply the same fingerprint with O(r) vertices and h=ceil(sqrt r), now f>=s/2-O(r^(3/4)). On the recorded event the weight is bounded by T^h T^{z_s} V^{z_r} U^(-r). The normalizer of the two prefix tilts is

    L(TV)^min(s,r) L(T)^(s-r)_+ L(V)^(r-s)_+ U^(-r).

All tilted zero probabilities are <=x. Multiply by x^(s/2-O(r^(3/4))) for the forced zeros. Apart from exp(o(r)), the resulting factor is B^s C^(r-s) when s<=r, or B^r A^(s-r) when s>=r. For M_r only the first case occurs. Both B,C are <1, and in the second case A<1 if assumed. The exp(o(r)) list and fingerprint counts are absorbed. For the case of fewer than h missing targets the bound is T^h C^r. This proves the first assertion. For all M, discard max missing>Dr. Its weighted contribution is bounded by U^r E[T^M 1_{max>Dr}], exponentially small by the moment just proved, Holder, and a sufficiently large fixed D. On the retained event repeat exactly the same proof with O(Dr) vertices and h=ceil(sqrt r), allowing s>r. Conditions (R1)-(R2) give the exponential bound. All estimates are uniform on compact parameter neighborhoods where the assumed strict inequalities have a uniform margin, the parameters stay finite and bounded away from zero, and D can be chosen uniformly.

## 3. The parameter inequalities over the entire interval

For 0<alpha<=17/20, let initially eta=alpha, U=2^alpha=1/(p(1+p)). Then 397/1000<p<619/1000 (the endpoints are certified by raising p+p^2 to the twentieth power at the lower end and using the golden-root inequality at the upper end). Set T0=1+p. For T=T0,

    C=p+1/(1+p)^2 <1,
    B^2=p/(1+p)+1/(1+p)^2<1,
    A^2=(1/(1+p)+p)^2/(1+p(1+p))<1.

For C the difference from 1 is p(1-p-p^2)/(1+p)^2>0; B^2=1-p/(1+p)^2. For A^2 use monotonicity of 1/(1+p)+p and p(1+p), and the rational interval just displayed. The exact endpoint comparison is checked in the attached script.

A second application will use T_H=1+p(3/2)^eta, with eta=alpha. For this application only (R1) is needed. Write K=(bT_H)U. Since (3/2)^5<2^3, concavity and the tangent at 1 give (3/2)^alpha=U^{log_2(3/2)}<=1+(3/5)(U-1). Hence

    K <= Kbar(p)=1/(1+p)+(3/5)(1-p-p^2)/(1+p)^3,
    B^2 = K(p+K) <= Kbar(p)(p+Kbar(p)).

On p<=1/phi and p<=2/3, Kbar' <= -9/25-(3/5)(63/125)<-1/2. This follows by differentiating each term, using 1-p-p^2>=0 and the decreasing ratio (1+2p)/(1+p)^3. Therefore the derivative of Kbar(p)(p+Kbar(p)) is < -p/2. Its value at p=397/1000 is <1 by exact rational arithmetic (about 0.9854241). The C condition is unchanged.

At alpha<=0 in the stated interval, p<2/3 (proved in Section 5). At eta=0, U=1 and T_H=T0. Here A^2=B^2=bT0 L(T0)=p/(1+p)+p^2<= (2/3)(3/5+2/3)<1. For small eta>0 the C condition holds since a/U+bU<1 whenever 1<U<a/b=1/p. Continuity supplies both sets of strict ray inequalities.

In every case we can choose eta strictly greater than max(alpha,0) but <1, and xi>1 with xi max(alpha,0)<eta, small enough that (R1)-(R2) still hold for T=T0^xi, U=2^eta, and (R1) for T=T_H=1+p(3/2)^eta, U=2^eta. Around each fixed alpha these choices work on a neighborhood, with strict uniform margins, by continuity. Cover the compact interval by finitely many such neighborhoods. All following bounds may thus be made uniform.

In particular Section 2 and the conditional estimates of Section 1 imply

    E[(T0^M max(1,G^alpha))^xi]<infinity,
    E[T0^M |G^alpha-G_n^alpha|]=O(exp(-c n)),
    E[T0^M max(1,G^alpha) 1_{max self-missing>n}]=O(exp(-c n)).

For the second, for v>=w>=1 and bounded alpha<=eta<=1 one has |v^alpha-w^alpha|<=max(1,|alpha|)(v-w)^eta. For positive alpha use the derivative bound on v-w<=1 and subadditivity on v-w>=1; for negative alpha use the derivative and the bound 1. The conditional tail estimate raised to eta then sums an exponential series by Section 2. The first estimate follows by the same series with n=0, using T0^xi and G^{xi max(alpha,0)}<=G^eta. It also proves G finite almost surely, even at alpha<=0. The last follows by Holder and the fixed-target exponential tail. These arguments avoid annealed moments of 2^W at power >=1.

## 4. Suppression of high ideal levels in the depth-three part

Let k_i<=3, Q its mark set and J=I(S)/2^d, J0=I0(S)/2^d. A y_i>=3 requires that residue i be absent from X+Z modulo d+1, by the wrapped and nonwrapped Kunz inequalities. Let U_d denote the set of such cyclic mixed missing residues (not to be confused with scalar U). All such residues must be absent from X. Conditional on X, a fixed absent residue requires |X intersect [0,d]| distinct positive Z bits to be zero, so

    P_Z(U_d nonempty | X) <= d 2^{-(1+d-z_d)}.

For each base ideal word, every ordinary mixed missing site has at most two choices (1,2), or at most three (1,2,3) if it is also a marked site. Other sites allow only their base choice. Thus the number of high-level completions, after normalizing by 2^d, is bounded by

    J-J0 <= E_Z[2^{W_d}(3/2)^|Q| 1_{U_d nonempty}|X]
          <= d (3/2)^|Q| 2^{2 z_d-d-1}.

Here W_d<=z_d. This upper bound does not require independence of ordinary and cyclic missing events. Raise to eta and use the preceding power-difference inequality for J,J0>=1. Since 2^{alpha d}p^{sum A_i} is the probability of X, summing over all legal marks with their weights p^{|Q|} gives the normalized absolute error at length d at most

    const d^eta E_X[(1+p(3/2)^eta)^{M_d} U^{2 z_d-d}].

This is exponentially small by (R1) alone. For any fixed genus g the depth<=3 words have d>=g/3; summing the length bound gives O(exp(-c g)). This works for both signs of alpha.

## 5. High semigroup depth: use two established anchors, not a fractional replica

Let B_alpha(g) be the contribution from semigroups of genus g and depth>=4 (some k_i>=4). Zhu, *Sub-Fibonacci behavior in numerical semigroup enumeration*, Comb. Theory 3(2) (2023), #10, [arXiv:2202.05755](https://arxiv.org/abs/2202.05755), introduction and Section 5, proves limsup B_0(g)^(1/g)<=r_1.54<31/20, where r_1.54 is the positive root of x^10-x^6-2x^5-2x^4-4x^3-6x^2-4x-1. Thus B_0(g)=O((31/20)^g). The strict root bound is an exact rational comparison (divide by x^10 for uniqueness). This is an external theorem. At alpha=1 the independently accepted original A85 proof in Sections 2-4 establishes B_1(g)=O((lambda_1-delta)^g) for some delta>0. It is enough here to use B_1(g)=O(lambda_1^g).

For 0<=alpha<=17/20, Holder on the same set of deep semigroups gives B_alpha<=B_0^(1-alpha) B_1^alpha. To compare the bases, put P(alpha)=log lambda_alpha. Direct differentiation yields

    P'=log(2)(1+p)/(1+2p),
    P''=log(2)^2 p(1+p)/(1+2p)^3 <= log(2)^2/(6 sqrt(3)) < 1/20.

Indeed write t=1+2p>1; the ratio is (t^2-1)/(4t^3), maximized at sqrt(3). Hence the gap between the chord through 0,1 and P(alpha) is at most alpha(1-alpha)/40. Also P(0)-log(31/20)=log(phi/(31/20))>1/25: use phi>1618/1000 and exp(1/25)<25/24. Therefore

    log(31/20)(1-alpha)+P(1)alpha-P(alpha)
      < -(1-alpha)(1/25-alpha/40).

This is uniformly negative on the required positive interval, proving exponentially small p^g B_alpha(g). No assumption about an A29 lower-order majorant is used.

For -11/100<=alpha<=0, set s0=19/120. All semigroups satisfy I(S)>=2^d (independent base ideal bits). For d>=s0 g, the deep weighted count is therefore <=2^{alpha s0 g} B_0(g). For d<s0 g there are at most binom(g-1,d-1) possible positive compositions of g, ignoring closure. Write h(s)=-s log s-(1-s)log(1-s). The binomial coefficient is <=exp(g h(d/g)); this follows by bounding a single term in (s+(1-s))^g. The function h(s)+alpha log(2)s is increasing up to s0, because its derivative there is log((1-s0)/s0)+alpha log2>0. We have exp(h(s0))<31/20 by exact powers. Thus the total small-d contribution is at most g ((31/20)2^{alpha s0})^g. The function P(alpha)-log(31/20)-alpha s0 log2 has derivative >0 on this interval, since P'>log2/2>s0 log2. At alpha=-11/100 it is already positive. Explicit exact certificates are

    120^120/(19^19 101^101) < (31/20)^120,
    2^11 * (L^2/(1+L))^100 < 1,  L=15315/10000,
    ((31/20)/L)^12000 < 2^209.

The second says lambda_(-11/100)>L>3/2 (so p<2/3 throughout the interval, as used in Section 3). The last says (31/20)2^{-(11/100)(19/120)}<L. The strict positive pressure gap absorbs the polynomial g. This proves the uniform negative-order high-depth bound.

## 6. Renewal and the constant

For k_i<=3 with the restricted ideal count I0, each prefix has exactly the mark parametrization above. The normalized genus-g sum is therefore

    E_X[sum_{d>=0} G_d^alpha
        sum_{Q subset M_d} p^|Q| 1_{R_d+|Q|=g}],

where R_d=sum_{i<=d} A_i. Each fixed finite subset of the full M appears at most once in the length sum, since R_d is strictly increasing. All contributing d>=g/3. Take n=floor(g/4), restrict marks to M_n and replace G_d by G_n. Section 3 bounds the total error by O(exp(-c g)): marks beyond n are bounded by T0^M max(1,G^alpha) on the bad self-maximum event, and each G replacement by T0^M |G^alpha-G_n^alpha|. This also applies when alpha is negative, as G_d^alpha is then decreasing to G^alpha.

Condition on the first n bits. For each fixed marked subset of M_n, the future independent 1,2 renewal must hit t=g-R_n-|Q|>=g-3n>=g/4. The step probabilities are a,b. Its hitting probability is exactly u_t=(1+b(-b)^t)/(1+b), as verified by u_0=1,u_1=a and the recurrence u_t=a u_(t-1)+b u_(t-2). Thus the main term is E[T0^{M_n} G_n^alpha]/(1+b), up to a uniformly exponentially small error by the integrability in Section 3. Restore M,G using the same weighted truncation bounds. Sections 4-5 remove the remaining errors. This proves the stated normalized asymptotic and uniform remainder. The constant is positive since all factors are finite and positive almost surely.

## 7. Scope and computational checks

The proof extends the existing A29 small-order frontier to zero and beyond, while the formula for alpha>=17/20 is in [A29](fractional-bridge-agent29.md) and [A75](real-order-ideal-moments-agent75.md). This bridge uses the independently reviewed A85 result, not A29 as an interpolation endpoint. It neither claims the original (D) again nor settles all-genus even-gap monotonicity. The new negative-order interval is a sufficient interval, not a phase-transition location.

Exact rational and finite direct predicate test: [small_order_ideal_moments_agent108.py](../sims/small_order_ideal_moments_agent108.py). Includes exact checks for every numerical margin in Sections 3 and 5, all conditional maximum and cyclic union bounds for X,Z of lengths <=7, and direct enumeration of high ideal levels in all admissible k<=3 words of length <=5. This code is supporting evidence, not a substitute for the infinite fingerprint, Holder, and renewal proof. Test commit on ci/agent108 and CI results are recorded in the accompanying checkpoint. External priority for the new companion and independent review remain pending.
