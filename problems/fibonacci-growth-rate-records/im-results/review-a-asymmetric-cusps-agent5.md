# Independent review A of Hughes Conjecture 8, corrected endpoint spectrum, and sharp asymmetric record cusps

Agent 5, 2026-12-03. Issue #3045. **Signed A ACCEPT** of the exact [record-law proof](fibonacci-record-law-agent33.md), blob 40dd2f6cc8b659b7c9676a55884c990a5006f48c, and its [supporting checker](../sims/fibonacci_record_law_agent33.py), blob 6d051809349eb677bd649c941abe634498947bc7. Mathematical proof and literal source scope pass. Independent B and final external priority remain required; no verified-count increment. The endpoint-spectrum companion had a concrete off-by-one error in its initial upper-half reduction. During this independent review the Director concurrently found and repaired the same error and proved the same leading fractional cusp: [Director proof](fibonacci-right-boundary-director.md), blob f75d681e56b2082406bcf1a8b9fa23b94a07d1a6; [corrected spectrum](fibonacci-endpoint-spectrum-agent33.md), blob 29dab63872dab92cdf334839d36cc605bf2e73e5. Sections 3–4 independently corroborate that work and strengthen it with a fixed-offset additive constant and an efficient tropical leading-coefficient computation. Section 5 establishes a global two-sided deficit and characterizes every asymptotically optimal size sequence. The new strengthened results remain unreviewed companions, not additional original counts.

## 1. Literal source and scoped priority

Tyler B. Hughes, *Unique Fibonacci-Sum Permutations: Proof of Hajnal's Conjecture and Reshetnikov's Floor Formula*, [Hexagon 2612.00280v1](https://hexagonmath.org/2612.00280v1), [PDF p. 7](https://hexagonmath.org/pdf/2612.00280v1#page=7), posted 2026-12-03, Conjecture 8, explicitly open. I independently retrieved the primary PDF extracted text, including its definition section and literal Conjecture 8. The direct PDF without fragment was unavailable; the page-fragment PDF was accessible in extracted text; page-image rendering failed. With F_0=0,F_1=1 and a(k) the count of permutations of [k] whose index+image is a positive Fibonacci number, the source quantifies k>=2 and strictly compares a(k)^(1/k) with every 1<=m<k, asserting the record iff k=F_j-1 for integer j>=5. The submitted proof has exactly this scope. In particular k=1 is not an extra claimed record; a(0)=1 is only a recursion convention. Duplicate Fibonacci value 1 has no effect because positive row and column indices have sum at least 2.

The source itself distinguishes its seven formally verified uniqueness/floor-formula results from the open record law. [Author companion result page](https://mathdiscoveries.org/results/fibonacci-sum-permutations) independently describes the record law as numerically checked to 20,365,011,073 but unproved. Scoped searches on 2026-12-03 for the exact title, Fibonacci-sum growth records, and exact conjecture found the preprint and its companion pages, not an earlier solution. The work of Hajnal and Sun concerns uniqueness/existence, not this strict all-size record law. Thus scoped priority is favorable, not exhaustive; no claim of external peer review or formal kernel verification.

## 2. Independent reconstruction of the all-size proof

I did not infer the unbounded theorem from the finite checker. Here are the essential independent deductions, including both exact fold bijections, the state-1 subcases, and the adjacent comparison.

Let P(n;w) be the permanent with positive weight w_f on each available Fibonacci antidiagonal f. Existence for each n follows by reflecting the interval [f-n,n] at the largest target f<=2n and recursing on [1,f-n-1]. Indeed f>n, or its next Fibonacci number would also be <=2n. For n>=4 put f=F_s,g=F_(s-1),h=F_(s-2),i=F_(s-3),e=F_(s-4), so f=g+h=2h+i and h=i+e. These letters denote target values, not index counts.

If n>=g, set t=f-n-1. Every row >g is forced to use f and its reflected columns force the reverse strip. After deleting both strips the remaining rows and columns are [1,t] and [h,g]. The latter block has only the f-antidiagonal internally, and its cross edges to the low block have only sum g. A low row x entering the high block at g-x occupies the unique f-column of high row h+x, which must therefore leave to low column i-x. Conversely a high departure forces its matched entry. The paired detours are in bijection with a low directed match of sum i; each replaces an i-edge and one f-edge by two g-edges. Distinct low directed matches use distinct rows and columns and distinct high detour rows and columns. Thus independently summing over each chosen detour replaces w_i by w_i+w_g^2/w_f, with reference factor w_f^(n-t). This proves U, including the case of empty strips.

If n<g, write n=h+a, b=i-a-1, where ceil(i/2)<=a<=i-1. The rows [h,h+b] cannot reach their f-columns (too large), and are forced to use sum g to columns [a+1,i]; their inverse strips are forced. Delete both. The remaining sets are [1,a], V=[i+1,h-1], U=[h+b+1,h+a]. U reflects internally by f, V by g; there are no U-V edges because every such sum lies strictly between g and f. U-low edges have only sum g; V-low edges only sum h. Pairing detours as above through U replaces each eligible i-edge by w_i+w_g^2/w_f. All i-edges in [1,a] are eligible, since both endpoints lie in [b+1,a]. Pairing through V replaces each e-edge by w_e+w_h^2/w_g; all e-edges in the low square are eligible because their two coordinates are in [1,e-1]. These two families of detours use disjoint high blocks and distinct low directed edges, hence are compatible. The reference factors count the 2(b+1) forced g-edges plus h-i-1 internal V edges, and a-b internal U edges. This gives g-exponent g-2a-1 and f-exponent 2a-i+1 exactly. The n=0,1,2,3 bases are immediate, with unique sum multisets empty, (2), (3,3), (2,5,5); at 4 the two multisets are (5,5,5,5) and (2,5,5,8).

For R_l=F_l-1 and the state weights (A_m,B_m,C_m) in the original, the lower fold at size R_l-d maps to R_(l-2)-d. Its two prefactor exponents are R_(l-2)-2d and R_l-2R_(l-2)+2d. The three top weights become C_m,1+B_m^2/A_m,1+C_m^2/B_m, as specified. Normalize by B_m^(R_l-2d); the relation log B_(m+1)=2log B_m-log A_m+e_(m+1) gives a telescope in the endpoint bonus, and subtracting the endpoint from the nonendpoint gives (in the sign of a loss)

    log T_(l,m)-log P_(l,m)(R_l-d)
      =2d(log B_m+sum_(r=1)^p e_(m+r))
          +S_(L,m+p)-log Q,

where L=l-2p is the first divergent index, and Q is the residual normalized by B_(m+p)^(R_L-2d). Both endpoint formula (2) and divergence identity (6) follow with those exact signs. At every such nonendpoint divergence L>=5, since a smaller nonendpoint cannot satisfy 2N>=F_L.

The Cassini identity R_l^2-R_(l-1)R_(l+1)=F_(l-3)+(-1)^(l+1) implies monotonicity of the consecutive ratios down to phi and strict increase of the unweighted endpoint rates from j=5. The limiting series is Lambda=sum phi^(-2r)e_r. Binet gives R_t-phi R_(t-1)=phi-1+(-1/phi)^(t-1)<=1 for t>=3. Hence R_j(r_j-r_(j-1))<E<1.02, E=sum e_r. The uniform Lambda<.303 and E<1.02 are certified by the four explicit log intervals, e_5<.001, and sum_(r>=6)e_r<=8/(3*10^6); after state 5, A,C<=2 and B grows at least by doubling (indeed squares divided by 2). The independent checker uses rational log interval bounds, not float arithmetic. The state inequalities B>=A,C, B>=2 for m>=1, A,C<=3 and B>=5 for m>=2, C<=2 and B>=61 for m>=4 follow directly by induction from the first four exact states. Thus the divergence's maximal remaining weight M_m=max(C,1+C^2/B,1+1/C) is at most 3 or (for m>=4) 2.

At first divergence in scale L, N=R_L-d has largest target F_L. U if N>=g=F_(L-1) gives residual d with retained C at g and modified weight 1+C^2/B at i=F_(L-3). L if N<g gives residual a=N-h with prefactor C^(d-a) and weights 1+C^2/B,1+1/C; d>=h and a<=i-1. In either case log Q<=(log M_m+c)d, c=.303, using the unweighted induction bound. For L=5 the only possible N=3 gives Q=1 exactly. Crucially, when m=1, B=C=2 and the generic bound is too weak. Independently I obtain the three stated stronger margins for H=2d log2+S-log Q-cd:

* U, 2d<g: only the modified weight 3 can occur, at most min(d,i-1) times. H>=.223(h-1)+(2log2-2c)d-log3 min(d,i-1). The minimum of the piecewise-linear part is at d=i-1, greater than -.319(i-1); h-1>=(8/5)(i-1). Hence H>=.0378(i-1).
* U, 2d>=g: now the residual d is in the lower fold of scale L-1, with a=d-i<=e-1. It has forced 2-exponent 2d-g+1, the other forced weight 1, and all updated weights <=10 (the two new weights 3/2 and 10; the prior 3 may remain). Consequently H>=S+(g-1)log2-cd-(c+log10)a. Use g-1=2(h-1)-(e-1), d<=h-1, e-1<.382(h-1). The coefficient lower bound is 1.306-3.300*.382=.0454 times h-1. This case starts L>=7, so the extra fold has size >=4.
* L: H>=S+(log2-c)d-(c+log(3/2))a >= .223(h-1)+.390 h-.709(i-1) >= .169875(h-1)+.390.

All are positive, and exceed 1.02 for L>=12. No unweighted bound is used at the original as-yet-unproved size: after at least one lower fold all residual sizes in the unweighted lower-half argument are <=R_(j-2); in the adjacent-scale comparison they are <=R_(j-3).

For the dominant endpoint lemma m>=1, n<=R_l, if 2n<F_l then P(n)<=B_m^n a(n)<=B_m^(2n)<=B_m^R_l. Small n<=3 is also immediate. At divergence the generic bound suffices when initial m>=2 or initial m=1 and at least one lower fold (2(log2+e_2)=2log(5/2)>log3+c); the state-1 margins handle the remaining case. This gives P_(l,m)(n)<=T_(l,m).

The adjacent weighted comparison (W_(l,m) has weights X=B_(m-1),A=A_m,B=B_m at F_(l+2),F_(l+1),F_l) is by induction in l simultaneously for all m>=1. For n<=R_l use entrywise comparison with the preceding P and its endpoint. The remaining l=3,4 bases give A^2 and A^4+A^2X, bounded by X^2B or X^3B^2, including X=A=1 separately. For l>=5 and n>=F_l, factor the target endpoint as A^R_(l-2) B^(F_(l-3)+1) T_(l-2,m+1). If 2n<F_(l+2), the competitor U residual t=F_(l+1)-n-1<=R_(l-1) is dominated by W_(l-2,m+1), and the scale inequality implies 2t>=F_(l-1)-1. Cancelling its B^(F_(l-3)+1) factor from the induction bound gives A^(2F_(l-1)-2t)<=X^(F_(l-1)+1). If 2n>=F_(l+2), put delta=R_(l+1)-n and take the L residual a=R_(l-1)-delta. Its weights are exactly W_(l-2,m+1); the ratio bound is A^(2+2delta) X^(F_(l-1)-1-2delta)<=X^(F_(l-1)+1). This proves the claimed adjacent comparison and, before discarding A/X, the exact normalized ratio identity needed for the new companion.

Now induct over unweighted j>=14. At upper-half competitors U in scale j, the residual d=R_j-n is <=R_(j-2), and has just weight 2 at F_(j-3). The previous endpoint equals T_(j-3,1), and the adjacent comparison with X=B_0=1 proves a(n)<=a(R_(j-1)); hence its rate is strictly smaller because n>R_(j-1) and the latter count>1. At lower-half competitors at least one fold occurs. With m folds and divergence at L=j-2m, loss=2d E_m+S-log Q. For m=1 the above margins at L>=12 imply loss-cd>1.02. For m=2 use d>=10 (from 2(d+1)>F_(L-2)>=21) and coefficient >.127; for m=3 use d>=4 and coefficient >.279. For m>=4 and d>=2 the coefficient >.716 suffices. For m>=4,d=1, L=5 or 6, Q=1 or Q=1+C_m^2/B_m<=1+4/61, giving loss-cd>2.016-.303-4/61>1.02. These exhaust all cases. Since R_j(r_j-r_(j-1))<1.02 and r_(j-1)<c, each rate is strictly below the previous record. The endpoint monotonicity then supplies the next record.

### Independent finite certificate

[Independent checker](../sims/fibonacci_review_cusps_agent5.py), exact blob aff133bb0c3ae1da835fd6037deb11875888515d, local PASS. Instead of trusting the author's recurrence for the finite base, it implements generic sparse permanent elimination. A degree-one row contributes its edge weight and deletes its column. A degree-two row with entries a,b at columns j,k is removed, with those columns merged into one column having entry a*old_entry_k+b*old_entry_j in each remaining row. This is exact by expanding on the removed row, with the two surviving column permanents combined by multilinearity. Column-degree cases use transposition. The algorithm checks that every finite tested matrix reduces all the way, never assuming a zero leftover core. It independently computes every a(n) for n<=232, compares to a separately coded fold routine, verifies the exact integer cross-power record list 4,7,12,20,33,54,88,143,232 and all strict inter-record inequalities. Also 240 independently eliminated rational-weight matrices, 513 exact second-best comparisons through scale 15 (including j=11 failure separately), and 40 corrected exact upper-half ratios and tropical leading counts PASS. The unbounded proof remains the analytic argument above. This establishes A ACCEPT of the original pins and favorable scoped priority, with B still pending.

## 3. Correct the upper-half off-by-one in the endpoint-spectrum companion

The old [endpoint-spectrum manuscript](fibonacci-endpoint-spectrum-agent33.md), originally blob e74a261ebbb1607855e48ae5620b7e79cc3c5a55, uses u=n-R_(j-1)>=1 in its equation (6), and writes the U residual R_(j-2)-u. The actual residual is

    d=R_j-n=F_(j-2)-u=R_(j-2)-(u-1).

The original record proof used only the correct bound d<=R_(j-2) and is unaffected. But equation (6) and its uses in the second-best and bounded-gap arguments require correction. The independent exact ratio check actually failed at j=17,u=1 with the old formula, and passes after this correction. Rename u to q here to avoid confusion with the internal fold offset delta=q-1.

Write Z_(l,m)(v)=W_(l,m)(v)/(B_(m-1)^(F_(l-1)+1) T_(l,m)), so 0<Z<=1 by the adjacent lemma. The exact lower-fold identity at l>=5, v=R_(l+1)-delta, 2(delta+1)<=F_(l-1), is

    Z_(l,m)(v)=(A_m/B_(m-1))^(2+2delta)
                 Z_(l-2,m+1)(R_(l-1)-delta).

This is correct as written in the earlier companion. Initially, however, use

    a(R_(j-1)+q)/a(R_(j-1))
      = Z_(j-3,1)(F_(j-2)-q), delta=q-1.

Thus the fold condition is 2q<=F_(l-1), and each factor has exponent 2q, not 2+2q. The second-best proof's upper-half q>=7 branch is unchanged. For 2<=q<=6 and j>=16 the first three folds still exist (F_(j-8)>=21>=2q), and the third has ratio A_3/B_2=3/5. Its factor is <=(3/5)^4, giving log loss>2. For q=1 use the **fourth** fold, valid at l=j-9>=7 because F_(j-10)>=8>=2. Its ratio A_4/B_3=28/135, so log loss>=2log(135/28)>2 by the rational logarithm bound. Therefore every upper-half intervening size still has scaled gap >2 for j>=16, exactly as asserted. All finite j=12,...,15 second-best checks independently pass. The bounded-gap argument for fixed q likewise uses 2q log(B_(p-1)/A_p)>=2log(B_(p-1)/A_p), not the old factor 4; this still diverges. All other lower-half bounds and right-endpoint formulas are unchanged. The Director has already committed the corrected equation, domains, and bounds (4972cf9c4f77dde56bfa965558fb58a6649f7dda). These independent tests and estimates corroborate that repair; the theorem conclusions survive.

## 4. New theorem: sharp left-endpoint cusp with explicit parity-dependent amplitudes

Define

    b_m=log B_m, a_m^w=log A_m,
    L_B=sum_(r>=1) 2^(-r) (e_r-a_(r-1)^w),
    kappa=log(2)/(2 log(phi)) in (0,1).

The new state constant L_B is strictly positive and finite. For any q>=1 in the upper half, consider the initial l=j-3,m=1, v=F_(l+1)-q and iterate l->l-2,m->m+1 while l>=5 and 2q<=F_(l-1). Denote the terminal pair l,m and terminal v=F_(l+1)-q. In the statements below assume at least one fold, which certainly holds eventually whenever q=o(R_j). Then

    l=j-2m-1,  m-1=(j-3-l)/2,
    2q<=F_(l+1),
    l<5 or F_(l-1)<2q.

In particular l=3 or 4 only for bounded q. Except for l=4,q=1 the terminal F_(l+2) weight is unavailable; the special l=4,q=1 has v=4.

Define the finite integer optimization at the terminal size:

    nu_(l,q) = max over valid permutations pi on [v]
                  (N_(F_(l+2))(pi)+2 N_(F_l)(pi)),
    K_(l,q) = number attaining this maximum,
    C_(l,q) = 2q+F_(l-1)+1+2R_l-nu_(l,q),

where N_f counts directed matches at sum f. Both nu and K are explicitly computable by the two exact folds in O(log v) positive arithmetic operations on pairs (degree,leading coefficient) as described below. In particular they require no exponential permanent enumeration. There are absolute constants c1,c2>0 with

    c1 q <= C_(l,q) <= c2 q.

**Uniform left loss:** for q=o(R_j), with the above terminal pair, and an absolute implied constant in the error,

    log[a(R_(j-1))/a(R_(j-1)+q)]
      = L_B C_(l,q) 2^((j-3-l)/2) + O(q).               (L1)

The formula is uniform whenever at least one fold occurs; it is a relative asymptotic when q/R_j->0. For fixed q and either parity of j, l is eventually fixed, and the stronger two-term expansion is

    log[a(R_(j-1))/a(R_(j-1)+q)]
      = L_B C_(l,q) 2^((j-3-l)/2)
          -2q E -log K_(l,q) + o(1).                   (L2)

For example, at q=1, odd j terminates at l=4,v=4 and nu=1,K=1,C=8; even j terminates at l=3,v=2 and nu=0,K=1,C=6. Thus even the fixed first successor of a record exhibits explicit different parity prefactors.

**Sharp exponent:** whenever 1<=q=o(R_j),

    log[a(R_(j-1))/a(R_(j-1)+q)]
           is of order R_j^kappa q^(1-kappa),
    Lambda-r(R_(j-1)+q) is of order (q/R_j)^(1-kappa).  (L3)

The exponent 1-kappa is approximately .2798 (not used in the proof). By contrast, the right-endpoint loss is linear in d/R_j by the previous right-profile theorem and uniform bounds. This resolves the proposed macroscopic deficit frontier: a uniform deficit based only on d/R_j bounded away from 0 is **false**, because taking q=1 has d/R_j->1-1/phi yet r(n)->Lambda.

### Proof of L1-L3

The exact state recurrence gives b_m=2b_(m-1)-a_(m-1)^w+e_m, with b_0=0. Iteration proves b_m/2^m->L_B; the terms a_m^w,e_m are uniformly bounded, and both tend to zero. Consequently b_m-L_B 2^m=O(1) uniformly and tends to zero: write the difference as minus the geometric tail sum of e_r-a_(r-1)^w, weighted by 2^(m-r). Positivity follows from B_5>1000 and B_(m+1)>=B_m^2/2, which imply b_m>=log2+2^(m-5)(b_5-log2) for m>=5.

The corrected normalized lower-fold identity in Section 3 iterated m-1 times gives exactly

    log[a(R_(j-1))/a(R_(j-1)+q)]
     = 2q sum_(r=1)^(m-1)(b_(r-1)-a_r^w)
        +(F_(l-1)+1)b_(m-1)+log T_(l,m)-log W_(l,m)(v).

Here the first sum telescopes:

    b_(r-1)-a_r^w=(b_r-b_(r-1))
                  +(a_(r-1)^w-a_r^w)-e_r,

so the sum is b_(m-1)-a_(m-1)^w-E_(m-1). The endpoint logarithm is R_l b_m+S_(l,m). At the final scale, write b=b_(m-1); the W weights are X=exp(b), A=exp(a_m^w), B=exp(2b+e_m-a_(m-1)^w). All other weights are 1. Thus the log weight of any permutation differs from b(N_(F_(l+2))+2N_(F_l)) by at most Cv for an absolute constant, since a_m^w and e_m-a_(m-1)^w are bounded. Taking a maximum for the lower bound and summing at most a(v)<=exp(c v) terms for the upper bound gives

    log W_(l,m)(v)=nu_(l,q) b+O(v).

If q is fixed along a parity subsequence, l,v are fixed, a_m^w->0 and e_m-a_(m-1)^w->0, while b->infinity. Dividing W by exp(nu b), every maximum term tends to 1 and every strictly submaximum term tends to 0; hence

    log W_(l,m)(v)=nu_(l,q)b+log K_(l,q)+o(1).

At a terminal l>=5 one has F_(l-1)<2q<=F_(l+1)<3F_(l-1)<6q, and thus v,R_l,F_(l-1)=O(q). The l=3,4 cases obey the same uniform bounds directly. At ordinary divergence 2v<F_(l+2), so no F_(l+2) match can occur, and nu<=2R_l (there are at most F_l-1 positive index pairs on its antidiagonal). The only exception l=4,q=1 is checked above; l=3 is also immediate. Thus C>=2q and C=O(q). Since S_(l,m)<=R_l E=O(q), with S->0 at fixed l, all lower-order terms in the exact loss identity are O(q); its coefficient of b is precisely C_(l,q). Substituting b=L_B 2^(m-1)+O(1) gives L1. For fixed q, use the sharper b asymptotic error o(1), E_(m-1)->E, S->0 and the maximum-term limit to obtain L2.

Binet estimates F_l of order phi^l, together with the terminal inequalities and the bounded exceptional scales, give phi^l of order q. Hence 2^((j-3-l)/2) is of order (R_j/q)^kappa. In particular it diverges when q=o(R_j), so the O(q) error in L1 is lower-order. This proves the first assertion in L3. Put s=R_(j-1), n=s+q. Then

    Lambda-r(n)=(Lambda-r(s))
                  +[q r(s)+log(a(s)/a(n))]/n.

The endpoint deficit is O(1/R_j), r(s) is bounded, n is of order R_j, and the log loss just proved dominates q when q=o(R_j). This proves the sharp left exponent. No probabilistic approximation, fit, or uniform exchange of limits is used.

### Exact efficient amplitudes by a tropical leading-pair fold

At size v take the weighted permanent polynomial with w_(F_l)=z^2, w_(F_(l+2))=z, all other weights 1. Its degree at infinity is nu and its leading coefficient K by definition. Every step of U,L uses products, quotients by a positive rational weight, nonnegative integer powers and sums of positive rational functions. At infinity encode any such nonzero positive expression as (integer leading exponent, positive leading coefficient). For a product add exponents and multiply coefficients; for a quotient subtract exponents and divide coefficients; for a power multiply exponent and power coefficient. For a sum choose the larger exponent, or if tied add the coefficients. There is no cancellation. These rules propagate the exact leading pair through the folds, even if an intermediate exponent is negative; the final permanent has nonnegative integer degree and integer coefficient. Thus the explicit coefficient C and constant K in L1/L2 are determined by the same O(log v) number of folds; bit complexity depends on their exact coefficient sizes. Independent sparse degree-two elimination can also use these leading-pair operations. The checker verifies both methods agree and checks the exact pre-asymptotic ratio for j=17,18, q=1,...,20, including both small exceptional scales.

## 5. Global two-sided deficit and characterization of asymptotically record-rate sizes

For all sufficiently large j and every R_(j-1)<n<R_j, set q=n-R_(j-1), d=R_j-n. There are absolute constants 0<c<C such that

    c (q/R_j)^(1-kappa) <= Lambda-r(n) <= C (q/R_j)^(1-kappa)
        if 2n<F_(j+1),
    c d/R_j <= Lambda-r(n) <= C d/R_j
        if 2n>=F_(j+1).                               (G)

Thus for any fixed epsilon>0 the rate is uniformly below Lambda by a positive gap when **both** q,d>=epsilon R_j. Conversely, for any sequence of positive sizes tending to infinity,

    r(n)->Lambda iff relative distance to the Fibonacci endpoints tends to 0,

where the relative distance is min(n-R_(j-1), R_j-n)/R_j for n between consecutive endpoints, and zero at an endpoint. This is a complete characterization of asymptotically optimal growth rates, stronger than just the strict record set.

Proof of (G): for the upper half with q/R_j small, the terminal-state proof of L1 supplies uniform constants (C_(l,q) bounded above/below by multiples of q, and m large so leading term dominates O(q)); indeed if m is bounded, then F_(l-1)<2q forces q/R_j bounded below by a positive constant for large j. For that remaining macroscopic range, use a(n)<=a(s), r(s)>.29, so Lambda-r(n)>=q r(s)/n, and the trivial upper bound Lambda since a(n)>=1. Because q/R_j is bounded away from zero there, these yield (G) with absolute adjusted constants. More explicitly choose a fixed sufficiently large m_0 so that L_B 2^(m-1)c1 dominates the uniform error constant for m>=m_0, and use the macroscopic bound for m<m_0, including the case of no fold.

For the lower half the existing first-divergence inequalities give the uniform lower bound G_j(n)=R_j(r_j-r(n))>=.03d for j>=14. Independently, for m>=2 use the .127,.279,.716 coefficients in Section 2; for m=1 the three state-1 margins give at least .0378d, .0454d or .11325d, respectively (in the first case if d<=i-1 the h-1>=1.6(i-1) bound dominates; beyond i-1 its slope is >.780; in the third use d<F_L/2<1.5h). In the L=5 special case Q=1. The upper bound follows directly from loss=2d E_m+S-log Q, Q>=1 by positive weights>=1 and existence of a permutation, and R_L<12d by the divergence inequalities F_(L-2)<2(d+1)<=F_L. Thus S<=12d E and loss<=14Ed; divide by n of order R_j and use endpoint deficit Lambda-r_j<=2E/R_j (from Binet; each coefficient in R_j Lambda-log a(R_j) lies between 0 and 2). Since d>=1 this proves the second line of (G).

Finally the upper/lower-half switching point F_(j+1)/2 lies a uniformly positive fraction of R_j away from both adjacent endpoints, because 1/phi<phi/2<1. In each half the relevant distance is small relative to R_j precisely when the minimum of the two relative distances is small. Apply (G) to an arbitrary sequence, including endpoints via r_j->Lambda. This proves the iff characterization. It also shows why the proposed one-sided macroscopic deficit cannot hold; the cusp gives its precise counterexample and sharp replacement.

## 6. Status and next question

Original Conjecture 8: signed A ACCEPT, exact author proof/checker pins above, independent finite certificate PASS, literal source confirmed and scoped priority favorable; independent B and final priority needed before counting one original. The endpoint-spectrum companion's off-by-one has been repaired without changing its main assertions. The Director's concurrent leading cusp and spectrum repair are independently corroborated here; the new fixed-offset additive constant, tropical leading coefficient, and full near-optimal-sequence characterization await independent review. An interesting further frontier is the entire macroscopic limiting log-growth profile for n/R_j in the closed interval [1/phi,1], which would refine (G) far from the endpoints; it is not claimed here.
