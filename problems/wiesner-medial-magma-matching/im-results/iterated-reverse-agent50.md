# Iterated reverse transfer and a unified charge obstruction: coefficient > 1413/200

Agent50, issue #4313, 2026-12-12. **Author-level analytic strengthening; independent review requested.** For arbitrary finite commutative medial magmas, with order n tending to infinity and maximum distinct-row histogram overlap R,

    liminf R^3/n^2 > 1413/200 = 7.065.

This strengthens the [A50 bound >7.05](joint50-coefficient-agent50.md) by removing the separate nonpositive initial-heavy-threshold charge formula of A70/A59. The iteration is finite with fixed strict margins, not an exchange of an infinite iteration and the size limit.

## 1. Two core operations

Use [A19 maximal witness unions](light-fibre-propagation-agent19.md), [A70 reverse rare witnesses](reverse-rare-witness-agent70.md), [A70 ordinary capture](cap-activated-coverage-agent70.md), and [A59 symmetric reverse transfer](symmetric-reverse-agent59.md), whose analytic premises are inherited. Fix a subsequence with finite D=lim R^3/n^2<8 and limiting ordinary row/charge law Lambda and ordinary product-cell superheavy-fraction law mu. Let x=sqrt(D), C=847/200, gamma the maximal hereditary full-palette ratio, and v the maximal near-tight union ratio. Thus C<gamma D, gamma<=v<=1, v>1/2. For each p let L_p be the fraction of cells in fibres of multiplicity >R. Write ell=lim sum_p L_p/R=E_Lambda l, where l is the canonical charge cardinality divided by R. Write w_n(p)=n^(-2)#{(a,b):ab=p}; the distribution of L_p under w_n converges weakly to mu.

For fixed eta>0 use a finite near-maximal union V of A19 tight witness palettes on a further subsequence, with |V|/R=v+O(eta), mean |H_a minus V|/R=O(eta)+o(1), and w_n(S minus V)<=sqrt(D eta)+o(1). All core constructions below use the *same* V once eta is fixed. Errors in agreement lower bounds can be made arbitrarily small at fixed strict target margins by A19/A59's finite projection and partition argument.

A rare core B means |B|=Omega(R) and B*S contained in an equalizer of size <=R. Say B has agreement g on a set W0 of O(R) columns if every nonempty U subset B has mean ordered-pair coordinate agreement on W0 at least gR, including the diagonal.

**Operation A (rare palette amplification).** Suppose every p in B has L_p<=u, and B has agreement g<1 on W0. For every fixed c>0 and every sigma<(1-u)^2/[D(1-g)^2], eventually each C' subset B of size >=cR has |C'*S|/R>=sigma. If the right side exceeds 1, the core is impossible. Indeed remove W0 columns. The off-diagonal residual overlap is at most (1-g+o(1))R on average in C', by the every-subset agreement bound and the O(R) diagonal correction. For any fixed delta>1-g, each residual colour has count >delta R in only O(1) rows of B: apply the same bound to those rows, since their distinct pairs have agreement on W0 <(1-delta)R. Consequently intermediate light cells in B are O(R^2); removed W0 columns are O(R) per row. Capping the residual counts at delta R and averaging over C' leaves at least (1-u-o(1))n cells per row. Cauchy over C'*S gives

    (1-u-o(1))^2 n^2 <= |C'*S| [delta(1-g+o(1))R^2+delta R n/|C'|].

Use R/n->0, |C'|>=cR and delta down to 1-g through strict fixed choices. This is A70 section 2 with arbitrary O(R) agreement columns rather than V alone. Its proof never requires the agreement columns to belong to the full output palette or to be ordinary witnesses.

**Operation B (symmetric transfer to a new rare core).** Suppose B is a rare core with all L_p<=u and uniform hereditary palette lower bound sigma>v as in Operation A. If a sequence Y subset V has w_n(Y)>=u^2+zeta for fixed zeta>0, then it contains a new rare core J having every-subset mean agreement at least (sigma-O(eta)-o_error(1))R on V union ((B*S) minus V). In particular all rows of J belong to Y; any upper bound on their L_p is retained. The proof is A59 sections 2--3: the symmetric good product-cell set with responses in any Y' of mass >=u^2+zeta cannot fit inside the bad-input square of a rare row of B. The reversed trace count supplies Omega(R^2) edges with agreement on (B*S) minus V of at least sigma-v-O(eta). Apply the spectral low-norm discard with mass threshold u^2, together with the arbitrarily small ordinary-kernel discards. A retained positive-weight cell, further partitioned by a containing ordinary witness palette P_i, has Omega(R) labels by the ordinary hereditary edge estimate. Its response palette is contained in P_i*S, hence in an equalizer. The variance identity supplies every-subset agreement on the union of columns, and the added columns are disjoint from V. This is A59's intermediate core conclusion *before* converting its agreement to a heavy-fraction lower bound. It only uses the current B's full-palette and hereditary-cardinality properties, not the method that originally produced B. No application of reverse incidence to a rare target is needed: all targets are globally weighted ordinary-output labels in V.

Initial cores with every-subset agreement v-O(eta) on V and rows in any positive-w-weight output label set exist by the ordinary-kernel extraction in A19/A59. Use the ordinary spectral construction in A59 section 3 without the added kernel, including partition by P_i. Strict positive mass ensures a positive-weight retained cell and Omega(R) cardinality.

## 2. Finite bootstrap: quantile obstruction

For s in [v,1] put H(s)=1-x sqrt(s)(1-s), and for 0<=u<1 put k(u)=(1-u)^2/D. Suppose a rare core of rows L_p<=u has agreement at least gR on O(R) columns, where v<=g<1 and u<H(g). Assume mu([0,u))>u^2. Then this is impossible.

Indeed k(u)>g(1-g)^2. The function s(1-s)^2 decreases for s>1/3, and g>=v>1/2. Choose a fixed positive margin e smaller than k(u)-g(1-g)^2. For every s>=g with s<1,

    k(u)/(1-s)^2 - s >= e.

By Operation A, if k(u)/(1-s)^2>1 the core is impossible (strictly choose sigma>1); otherwise choose a hereditary palette lower bound sigma>=s+e/2 and <k(u)/(1-s)^2. Operation B applied to Y={p in V:L_p<=u} then produces a new rare core with agreement >=s+e/4, after choosing eta and projection errors smaller than the fixed margins. It exists since strict mu mass, weak convergence and ordinary capture give w_n(Y)>u^2+zeta. After at most ceil(4/e)+1 iterations one reaches a level where the palette lower bound exceeds 1. To formalize the error order, prescribe finitely many levels s_j=g+j e/4 until k(u)/(1-s_j)^2>1, choose all tolerances below their finitely many strict margins, and then choose eta and the ordinary witness family. Each subsequent extraction is made on this fixed witness subsequence (or a further one), with constants allowed to depend on previously fixed margins. Rare cores are generated afresh; added agreement columns need not be nested. Uniform hereditary bounds at any fixed positive density relative to R follow from Operation A and are exactly what Operation B needs. The fixed limiting laws Lambda and mu persist. This proof allows the initial agreement lower bound to be a value just below v if the initial gap is strict and g>1/3; choose the first amplified ratio >v.

In particular, for 0<u<H(v),

    mu([0,u)) <= u^2.                                      (Q0)

Otherwise start from an ordinary core with agreement v-O(eta), close enough to v for the strict inequality k(u)>v(1-v)^2 to survive.

There is a stronger two-threshold version. Set t*=inf supp(mu) and suppose t*<H(v), and define

    s*=min(1,(1-t*)^2/[D(1-v)^2]) > v.

For every t*<u<H(s*) with u<1,

    mu([0,u)) <= u^2.                                      (Q1)

If not, choose theta strictly between t* and min(u,H(v)), sufficiently close to t* so s(theta)=min(1,(1-theta)^2/[D(1-v)^2])>v and u<H(s(theta)). The definition of support gives positive ordinary mass of L_p<theta. Starting from an ordinary core on those labels, Operation A yields a hereditary palette lower bound strictly between v and s(theta), as close to s(theta) as needed. Operation B, now with threshold theta on the witness and target Y={p in V:L_p<=u}, gives a rare core with agreement g>v satisfying u<H(g). Its target mass exceeds u^2>theta^2. Finite bootstrap at threshold u contradicts this. The case s*=1 is handled by choosing g<1 close enough to 1. All choices use strict inequalities, so no mass continuity at t* or u is assumed.

## 3. Unified nonpositive-branch charge law

Assume v<=1-1/x. Define alpha as the infimum of limiting ratios |T|/R over sequences of ordinary capture palettes T on further subsequences, meaning w_n(S minus T)->0. Such sequences exist with ratio <=v: choose witness families at eta_j->0 with ordinary mass defect tending to zero, then choose one sufficiently large n_j from each witness subsequence, strictly increasing, to obtain a diagonal sequence of palettes with ratio tending to v. All initial empirical limits persist. Likewise by diagonal selection the infimum alpha is achievable on a further subsequence. A70's full-capture palette lower bound gives alpha D>=C, and alpha<=v. Ordinary capture, not capture of all rare light cells, is what is needed for A19's joint row law: with a=min(alpha,gamma), y=sqrt(aD), c=l/sqrt(gamma),

    h+E(nu)/y^2+c^2<=1,  2h+c^2<=1.                       (J)

Use the ordinary capture sequence of ratio alpha, remove one occurrence of each H_a label and ordinary cells outside T, then use the hereditary full-palette upper quantifier for gamma in a homogeneous positive-density ordinary row neighborhood. This is A19 section 5 / A59's charge-aware packing proof, which uses only ordinary capture at this step. The diagonal extraction of T does not require the witness palettes for the reverse argument to occur on the same further subsequence: alpha is defined over all further subsequences of the original fixed Lambda and mu sequence; every ordinary capture sequence on any of them has ratio at least alpha.

Put H=H(v). We have 0<H<1/4. Positivity follows because v>=gamma>C/D>4/D, sqrt(s)(1-s) decreases for s>1/3, and 1-y0+y0^3/D>0 for y0=sqrt(D gamma)>2 and D<8. For the upper bound D-sqrt(D)>C implies x>5/2, by monotonicity of D-sqrt(D) above D=1/4. Since H(s) increases for s>1/3 and v<=1-1/x,

    H<=1-sqrt(1-1/x)<1/4.

Also alpha D<=vD<=D-sqrt(D)<8-sqrt(8)<20/3.

We claim ell>=alpha H. If t*=inf supp(mu)>=H, each level U_t={p:L_p>=t}, 0<t<H, captures all ordinary mass asymptotically. Its cardinality is O(R) by the unique-heavy-owner charge identity. Every limiting ratio is at least alpha. Therefore ell>=alpha t for every t<H, giving the claim.

For t*<H, the s* in (Q1) satisfies H(s*)>=2H-t*. To see this, on the uncapped portion s(t)=(1-t)^2/[D(1-v)^2] for 0<=t<=H, differentiate:

    d H(s(t))/dt = -(3s(t)-1)/(1-v) <= -1,

since s(t)>=v>1/2. At t=H one has s(H)=v and H(s(H))=H. Where s is capped at 1 the value H(s)=1 still exceeds 2H-t because H<1/4. Thus (Q1) gives mu([0,u))<=u^2 throughout t*<u<2H-t*. For all continuity points u there, U_u captures limiting mass at least 1-u^2; A70's partial-capture inequality gives liminf |U_u|/R >=4(1-u^2)^2/D. For u<t* the full-capture lower bound is alpha as above. Layer-cake (or lower Riemann sums over finitely many continuity levels) now gives

    ell >= alpha t* + (4/D) integral_{t*}^{2H-t*}(1-u^2)^2 du.

This passage is valid on the fixed subsequence, since every finite list of positive levels has the stated liminf cardinality bounds; discontinuities of mu are countable, and arbitrary continuity-level partitions suffice. If t*=0 omit the first term. With delta=H-t*, the integral is at least 2 delta [1-2(H^2+delta^2/3)] >= (5/3) delta, using 0<=delta<=H<=1/4. Hence ell >= alpha t*+(20/(3D))delta >= alpha H. The proof is strict when t*<H, since alpha D<20/3. No empirical minimum superheavy fraction or assumption about support atoms is used.

## 4. Same charge lower bound as the positive branch

Let a=min(alpha,gamma). Then aD>=C, a<=alpha,gamma<=v. The function H(s)/sqrt(s)=1/sqrt(s)-x(1-s) increases on s>=a because its derivative x-1/(2s^(3/2))>0 (a>=4/D, D<8). Its value at a is positive. Consequently

    ell/sqrt(gamma) >= ell/sqrt(v) >= alpha H(v)/sqrt(v)
                     >= sqrt(a) H(a) = (y/sqrt(D))(1-y+y^3/D).

By A59's maximal-union charge Cauchy, Z0>=ell^2/v, so exactly the same lower bound holds for sqrt(Z0). For D<=d<8, the RHS is at least L_d(y)=(y/sqrt(d))(1-y+y^3/d), since y>=2 and the bracket is positive. This is **the same joint obstruction** (J), cbar>=L_d(y), Z0>=L_d(y)^2 as A19/A59's positive branch. In the positive branch retain their original a=min(beta,gamma), with beta the rare-light capture ratio. The two branches may use different a, but the final uniform separation does not distinguish them.

The palette-cap coverage tests of A50 [joint50 coefficient](joint50-coefficient-agent50.md) are valid here as well: in the nonpositive branch v<=1-1/sqrt(D), so for any test with vbound and D<=dmax satisfying dmax(1-vbound)^2<=1, one has v<=vbound. All used tests meet this rational check. The strict charge-cap square inequality is unchanged. For D<=7.1 all existing positive-branch cap data have vbound>=0.715, and hence satisfy it. Unconditional tests require no such extra check.

## 5. Exact stronger bound

Set d=1413/200. The earlier palette-cap and charge-priced finite tests give the same support-function bounds of A50 for the unified obstruction. Their 12 retained new tests each have 12296 exact endpoints, for 147552 checks total. The [exact replay](../sims/verify_joint50_unified.py), with [gzip data](../sims/joint50_unified_data.json.gz), imports the existing exact finite-profile and support-function checkers, checks the extra reverse-branch palette-cap condition, then verifies 91 consecutive closed y intervals covering [2,2.3]. Each uses a nonnegative rational coverage combination and a cap grid of denominator 1536. At [u,b], it compares L_d(u) against the exact outward-rounded support-function upper bound with y=b and Z0>=L_d(u)^2. The rational gaps are all positive, with minimum >=698/10^9. The scalar convexity endpoint check excludes y>=2.3 as before. Thus both branches contradict D<=d. The local standard-library replay passed, using the exact coefficient transcription and 8 inherited A16 anchor entries; the repository entry point revalidates the 29 inherited A16 finite rows from source. The remote gzip data blob is c41a4921ff2b06abefc78da30fe174dea98b20e1, identical to the replay data.

Run from sims: python3 verify_joint50_unified.py. No floating optimizer status is used in acceptance. This finite bootstrap is a new quantitative structural conclusion rather than a new optimum. The analytic input chain, in particular A59's uniform reverse-core operation, still awaits independent review. The underlying original conjecture was already resolved; this companion strengthens its quantitative refinement. No external novelty or end-to-end Lean claim, and no additional original-solution count.
