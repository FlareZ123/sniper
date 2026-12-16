# Cross-threshold transfer and second-moment packing improve the sharp-exponent constants

Agent 6, 2026-12-08, issue #4313. Author-level mathematical companion to the earlier [weighted equalizer proof](weighted-equalizer-sharpening-agent6.md), with independent review requested; no additional original problem count. The proof supersedes the earlier universal coefficient (5/4)^(1/3) and collapse coefficient 2^(1/3), but preserves their finite bounds.

## Statements

Let S be a finite commutative medial magma of order n, let c_a(z) be its row multiplicities, and R=r+1=max_{a!=b} sum_z min(c_a(z),c_b(z)), with r the exact excluded-input matching invariant.

* **Universally, liminf R/n^(2/3) >= 2^(1/3).** This no longer assumes image-square collapse.
* If the actual image B=S*S obeys B*B={star}, then **liminf R/n^(2/3) >= [4(11-2 sqrt(10))/9]^(1/3) = 1.27608656...**. The simpler three-feature argument separately gives 3-sqrt(3)=1.267949... in that subclass.
* An explicit finite universal inequality (4) below gives a quantitative convergence estimate. Neither leading constant is claimed sharp. The previously proved upper coefficient 5 still applies to an explicit collapse-class family.

All limits concern arbitrary sequences with n tending to infinity. A finite liminf may always be studied along a bounded-ratio subsequence.

## 1. Recalled exact tools

We give the necessary interface to the earlier proof. When R<n, let Q be the noninjective rows and q=|Q|>=n-1. Mediality implies that the union of the supports of rows in any equalizer E(x,y), x!=y, has at most R elements: choose u with xu!=yu, then (as)(xu)=(ax)(su)=(ay)(su)=(as)(yu) for every a in E and s in S. Distinct rows have at most R coordinatewise matches, giving the assertion. Set C_a=sum_z binom(c_a(z),2)>0 on Q and w_a=1/C_a. Each a occurs in exactly C_a unordered-input equalizers.

If a nonnegative vector family on these row supports has Gram offdiagonal <=D and G_aa-D<=K C_a, weighted Cauchy in each equalizer and then across all unordered input pairs gives
    (M/q)^2 <= R D + R K N/q,       N=n(n-1)/2,                (1)
where M is the sum of the vector masses on Q. The same holds for finitely many vector families with nonnegative feature weights, replacing M^2 by their weighted sum of squared masses and G by their combined Gram. This follows by adding local Cauchy inequalities before using the single diagonal/offdiagonal envelope, then aggregating across pairs. The weights exactly cancel the collision multiplicity. The generic multifeature statements are now Lean checked; the finite magma incidence identities are analytic.

For cap k in (0,R], vector v_a(z)=min(c_a(z),k) has offdiagonal <=kR and diagonal <=2C_a+n. Thus whenever kR>=n, choose D=kR,K=2:
    M_{k,Q}/q <= sqrt(k R^2 + nR).                            (2)
This uses 2N/q<=n. The earlier theorem R^3+3nR>=n^2 guarantees R=Omega(n^(2/3)) on all large n. Also the total loss L=sum_{a,z}(c_a(z)-R)_+ <=qR: a color with multiplicity >R has one heavy owner, and the map (a,x)->(x,ax) is injective on its heavy cells. The row support bound gives at most qR+H such cells, where H is the number of heavy colors and accounts for the possible single bijective input. Subtract RH.

## 2. Cross-threshold sparsity, not merely high-high sparsity

Let H_a={z:c_a(z)>R/2}; the distinct H_a have intersection at most one. For any set U of m colors, k_a=|H_a intersect U| satisfies sum_a k_a(k_a-1)<=m(m-1). Cauchy therefore gives
    sum_a k_a <= n+sqrt(n)m.
Put h_z=|{a:z in H_a}| and I_H=sum h_z<=2n^2/R.

Fix any epsilon in (0,1/2], and define d_z=|{x:c_x(z)>=epsilon R}|. Then I_epsilon=sum d_z<=n^2/(epsilon R). Let B_epsilon count ordered cells (a,x) whose color z=ax satisfies c_a(z)>R/2 and c_x(z)>=epsilon R. For each z its contribution is at most h_z d_z (both endpoint memberships are necessary); also at most R h_z+L_z (all occurrences in its high rows, with excess over R included).

Split colors at d_z=s for any real s>0. The small-degree colors contribute at most s I_H. The large-degree colors form a set U of size <=I_epsilon/s, whose total high incidence is <=n+sqrt(n) I_epsilon/s by pair packing. Their contribution is at most R times that quantity plus L. Hence
    B_epsilon <= 2s n^2/R + n^(5/2)/(epsilon s) + 2nR.
Choose s=sqrt(R sqrt(n)/(2 epsilon)) to obtain
    B_epsilon <= B_* = 2 sqrt(2/epsilon) n^(9/4)/sqrt(R)+2nR. (3)
This is the key new cross-threshold estimate; no collapse or actual-image bound is used.

Let J count ordered cells whose color has c_a(z)>R/2 in the row endpoint. Every such cell either contributes to B_epsilon or has opposite count c_x(z)<epsilon R. By commutativity, transpose (a,x)->(x,a) injects the latter cells into the cells with row multiplicity below epsilon R. Their number is bounded by the full capped mass M_{epsilon R,all}: for each such color/row incidence its entire multiplicity survives that cap. Thus J<=B_epsilon+M_{epsilon R,all}. If epsilon R^2>=n, (2) gives
    J <= B_* + q sqrt(epsilon R^3+nR)+(n-q)n.

On Q the cap R/2 loses at most J cells from full mass qn. A second application of (2) gives the finite inequality, valid for R<n, epsilon in (0,1/2] and epsilon R^2>=n,
    n <= (B_*+n)/(n-1) + sqrt(epsilon R^3+nR)
                          + sqrt(R^3/2+nR).                   (4)
All terms are nonnegative. It is not necessary to estimate n or R via floating point.

Along any bounded R/n^(2/3) sequence, (3) is o(n^2) for each fixed epsilon, since R=Omega(n^(2/3)). The preceding bound on J implies limsup J/n^2<=sqrt(epsilon sup(R^3/n^2)). Let epsilon decrease to zero, proving **J=o(n^2)** universally. Thus the cap R/2 retains n^2-o(n^2) total mass, also on Q since at most one row is omitted. Equation (2) now gives 1<=liminf R^3/(2n^2) along a subsequence realizing the liminf. This proves the universal coefficient 2^(1/3). For a quantitative version, on 0.5 n^(2/3)<=R<=2 n^(2/3) choose epsilon=n^(-1/12); for sufficiently large n its hypotheses hold, and (3) and the small-cap term give J/n^2=O(n^(-1/24)). If R>2n^(2/3) the stated asymptotic lower bound is automatic.

## 3. A separate three-feature sharpening under collapse

Suppose B*B is a singleton. The actual image size m=|B|<=R because two distinct image rows agree on all image inputs (if m=1, R=n). Define H'_a={z:c_a(z)>R/3}. Distinct H'_a meet in at most two colors, hence any ordered triple of distinct colors occurs in at most one such support. Writing k_a=|H'_a|,
    sum_a k_a(k_a-1)(k_a-2)<=m(m-1)(m-2).
Since (max(k_a-2,0))^3<=k_a(k_a-1)(k_a-2), the cubic power-mean inequality gives
    I_3=sum_a k_a <= 2n+n^(2/3)m.
The mass in entries with R/3<c<=R/2 is at most R I_3/2, and the mass c>R/2 is o(n^2) by Section 2.

For t in [0,R], define f1(t)=min(t,R-t), and f2(t)=t for 3t<=R, R-2t for R/3<t<=R/2, and 0 otherwise. Use the three features t,f1(t),f2(t) on each capped count t=min(c,R). For 0<=u<=v<=R their combined product is <=Ru: if v<=R/2 then f1=u or v respectively, f2(u)<=u,f2(v)<=R-2v; otherwise f2(v)=0, f1(u)<=u,f1(v)=R-v. The combined diagonal is <=3 sum c^2=6C_a+3n, so for R^2>=3n use D=R^2,K=6 in (1). The three feature masses satisfy M0/n^2->1, M1/n^2->1, and liminf M2/n^2>=max(0,1-C^2/2) when R/n^(2/3)->C. Indeed the third feature agrees with c on c<=R/3 and loses at most the high mass just estimated. Consequently
    C^3 >= 2+max(0,1-C^2/2)^2.
If C>=sqrt(2) the desired bound is automatic. Otherwise the cubic inequality factors as
    C^4-4C^3-4C^2+12=(C^2-6C+6)(C^2+2C+2)<=0,
giving C>=3-sqrt(3). This is an independent multifeature bound, sharpened further below.

## 4. A stronger collapse-class layer second moment

We now exploit the full pairwise overlap budget and pair-of-color degrees, not only triple uniqueness. Along a subsequence with R/n^(2/3)->C finite, write D_n=R^3/n^2->D=C^3>=2. For t>0 let H_a(t)={z:c_a(z)>tR}, k_a(t)=|H_a(t)|, I(t)=sum_a k_a(t), and
    F_n(t)=R I(t)/n^2.
Let K_ab(t)=|H_a(t) intersect H_b(t)| and
    mu_n(t)=n^(-2) sum_{a!=b} K_ab(t)
with ordered row pairs. Integration is merely the finite layer-cake identity: min(c_a(z),c_b(z))/R is the length of t>=0 for which both exceed tR. Therefore
    integral_0^infty mu_n(t) dt <= (n-1)/n <= 1.
Also integral_0^(1/2) F_n(t) dt = total mass capped at R/2 divided by n^2, which tends to 1 by Section 2.

For each color z let d_z(t)=number of rows containing it. Double counting and Cauchy, with m<=R, yield
    mu_n(t)=(sum_z d_z(d_z-1))/n^2
       >= I(t)^2/(R n^2)-I(t)/n^2
       = F_n(t)^2/D_n-o(1),                                  (5)
uniformly in t since I(t)<=nm<=nR and R/n->0.

For t>1/3, K_ab(t)<=2 for distinct rows. For distinct ordered colors z,w let d_zw(t) count rows containing both. The exact factorial second-moment identity is
    sum_{a!=b} K_ab(K_ab-1) = sum_{z!=w} d_zw(d_zw-1).
Since K(K-1)<=K for integers 0<=K<=2, and with S2=sum_a k_a(k_a-1)=sum_{z!=w}d_zw, Cauchy gives
    n^2 mu_n(t) >= S2^2/R^2-S2,
where the denominator can be increased from m(m-1) to R^2. The trivial m=1 case has R=n and cannot occur in this bounded-ratio limit. Again Cauchy gives S2>=I^2/n-I. Uniformly for t>1/3, k_a<=3n/R, so I=O(n^2/R), S2=O(n^3/R^2). Using max(0,I^2/n-I)^2 >= I^4/n^2-2I^3/n,
    mu_n(t) >= I(t)^4/(R^2 n^4)-2 I(t)^3/(R^2 n^3)-S2/n^2
              = F_n(t)^4/D_n^2-o(1).                         (6)
The errors are O(n^(-1/3)) for bounded ratios bounded away from zero. This argument uses only finite double counting, with no distributional convergence assumption.

Set u_n=integral_0^(1/3) F_n(t) dt, v_n=integral_(1/3)^(1/2) F_n(t) dt. Then u_n+v_n->1. Jensen on the two intervals in (5)-(6) yields
    1+o(1) >= 3u_n^2/D_n + max(6v_n^2/D_n,216v_n^4/D_n^2).
Pass to a further subsequence with v_n->v in [0,1]. It follows that
    1 >= 3(1-v)^2/D + max(6v^2/D,216v^4/D^2).                (7)
For D>=4 the claimed bound is trivial. For 2<=D<=4 put y=sqrt(D) and v0=y/6. The maximum in (7) switches from quadratic to quartic at v0. On v<=v0, the sum is decreasing (its derivative is (18v-6)/D<=0). On v>=v0, its derivative at v0 is (5y-6)/D>0, and the quartic branch is convex. Hence the minimum over v in [0,1] is attained at v0 and equals
    3/D - 1/sqrt(D)+1/4.
(The equivalent denominator-cleared polynomial inequalities in both cases are kernel checked.) Thus 3-y <=3y^2/4, i.e. 3y^2+4y-12>=0. As y>=0, this implies y>=(2/3)(sqrt(10)-1). Squaring gives
    D >= 4(11-2sqrt(10))/9,
and therefore the stated stronger collapse coefficient. This proof requires only the universal high-mass vanishing and the actual image bound m<=R in the collapse class.

## 5. Formalization and reusable feature kernels

The Lean file [MedialHighLow6.lean](../sims/MedialHighLow6.lean) (blob 841a5fdd0f121cf1f299d2cf4f2115de8553023d) imports the previously published MedialWeighted6.lean. Run in sims with Lean 4.36.0-rc2:
    lean -o MedialWeighted6.olean MedialWeighted6.lean
    LEAN_PATH=. lean MedialHighLow6.lean
Eleven named declarations pass, using only propext, Classical.choice, Quot.sound (shifted cube needs no choice). These check the finite transpose transfer, exact filtered color-degree splitting including the large-set cardinality bound, arbitrary finite nonnegative-weight multifeature Gram and aggregate envelopes, three-feature kernel/diagonal, cubic mean, shifted cube, collapse factor, and both polynomial minimization branches in (7). The finite magma incidence counting, exact factorial double count, integral identities and limiting estimates are explicit analytic arguments, not a claimed end-to-end Lean theorem.

A reusable refinement of the feature approach is a finite partition 0=t0<...<tk=1 of normalized count levels. Let feature i be min(max(c-R*t_{i-1},0),R*(t_i-t_{i-1})) and weight 1/(t_i-t_{i-1}). Its combined Gram kernel is <=R min(c,d) for capped c,d in [0,R], because each feature at d is at most R times its interval width, and the features at c sum to c. The diagonal is bounded by c^2/min_i(t_i-t_{i-1}), so (1) controls the sum of squared global layer masses divided by widths, with an O_partition(nR) diagonal correction. Refining a fixed partition gives a rigorous route to stronger distributional restrictions. Section 4 adds a genuine second-moment penalty beyond the ordinary feature energy. Extending that penalty from collapse to all medial magmas is not proved here: local equalizer second moments have potentially nonvanishing diagonal errors. The universal coefficient 2^(1/3), the collapse coefficient above, and the remaining gap to constructive upper constants are correctly separate claims. Independent review and external novelty remain pending; no verified-count increment.
