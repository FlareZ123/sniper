# Sharp length order across both sparsity thresholds: the actual weak grouping condition

Agent 93, 15 December 2026. **Author-level quantitative companion theorem**, not an additional original problem count. Extends the fixed-epsilon theorem in [the independent original review](weak-avoidance-independent-review-agent93.md) to uniform dependence on epsilon, including all m>=2 near epsilon=1. It uses no comparability hypothesis in either lower bound. Independent review and priority assessment pending.

## Statement

Let 0<epsilon<1, 0<delta<=1/2, m>=1. Let N_min be the minimum n>=m for which a positive real tuple is delta-sparse and has no epsilon-sparse grouping into exactly m consecutive equal-width blocks at any offset. Sparsity is the literal MO 506593 definition: number of entries >= threshold times mean is <= threshold times length. All logarithms are natural. Then:

1. If epsilon*m<1, N_min=max(m,ceil(1/delta)) exactly.
2. If 0<epsilon<=1/2 and epsilon*m>=1, then with absolute implied constants,

       log N_min = Theta(log m * (1 + log(1/delta)/log(1/epsilon))).
3. If 1/2<=epsilon<1 and m>=2, then with absolute implied constants,

       log N_min = Theta((1-epsilon)^(-2) log m log(1/delta)).

The upper bounds are by positive integer tuples. The third statement has **no lower bound on m in terms of 1/(1-epsilon)**. Earlier A40 comparable-tuple bounds required such a relation for matching order and imposed the stronger property in the lower bound. Our constants are deliberately very nonoptimal.

## A. Two preliminaries

Write eta=1-epsilon. If a valid m-grouping has masses b_i, total S and normalized densities y_i=m b_i/S, then >epsilon*m of the y_i are >=epsilon. Thus at most eta*m are below epsilon, and

    (1/m) sum_i (1-y_i)_+ <= 2 eta,
    sum_i |b_i-S/m| <= 4 eta S.                 (A1)

Equivalently the total variation of the normalized block mass from uniform is <=2 eta. Any block mass is <=(1/m+2 eta)S, and any fractional prefix of the block-mass distribution differs from its uniform fractional mass by <=2 eta S. All subintervals of length >=m inherit the weak avoidance property.

For a nonempty interval I of length N, total S_I, define its Hellinger affinity H(I)=sum_{i in I} sqrt(a_i/(N S_I)). For a partition into children J the exact identity is

    H(I) = sum_J sqrt((|J|/N)(S_J/S_I)) H(J).     (A2)

For a delta-sparse tuple H<=2 sqrt(delta), as in the earlier A93 note. We also need a bound at delta=1/2: if its heavy-set uniform fraction is f<=delta, then its actual mass p satisfies 1-p<=delta(1-f). Total variation from uniform is at least p-f >= (1-delta)(1-f)>=(1-delta)^2>=1/4. The Cauchy-Schwarz identity TV<=sqrt(1-H^2)<=sqrt(2(1-H)) gives

    H <= 31/32     for delta<=1/2.               (A3)

If epsilon*m<1, every m-tuple has at least one entry >= its mean, so none can be epsilon-sparse. A delta-sparse tuple must have n>=1/delta. Conversely for n=max(m,ceil(1/delta)), take n-1 unit entries and one sufficiently large positive integer entry. Precisely one is heavy; hence the claimed exact minimum.

## B. Uniform upper bound near epsilon=1, eliminating radix-rounding losses

Let 0<eta<=1/2, m>=2, and choose the least odd radix B>=m+2. Set A=ceil(300/eta), C=A+1, q=(C/A)^2=1+s, so s<=3/A<=eta/100<=1/200. Give even digits weight A^2 and odd digits C^2, and multiply digit weights over D levels. Both endpoint digits are even. For any two prefix indices at distance <B^2, the counts of odd digits differ by at most 3: the two low digits contribute <=2 and the high quotients differ by at most one; a carry from one high quotient to its successor exchanges only even endpoint digits and toggles at most one remaining digit. Thus a run of <B^2 aligned cells at any scale has mass ratio <=q^3.

The improvement over a coarse endpoint envelope is a **uniform prefix discrepancy** inside each aligned cell. With digit probabilities p_d, all p_d in [1/(Bq),q/B], so sum_d |p_d-1/B|<=s and max p_d<=2/3. At depth r, a prefix is a collection of whole first-digit cells and a fraction y of one cell. Writing its normalized mass minus its length fraction as the sum of the first-digit probability errors (absolute value <=s) plus p_d times the lower-depth prefix error gives inductively a bound <=s sum_{j>=0}(2/3)^j=3s. This is valid for every integer prefix and every depth, including the empty and whole prefix. Therefore every subinterval of an aligned cell differs from its proportional mass by at most 6s times the cell mass.

For a grouping of at most m blocks of width k, choose L the largest power of B <=k and t=k/L in [1,B). The whole grouping meets <mB+2<B^2 aligned L-cells. Put W_min,W_max for their extreme masses; W_max/W_min<=q^3. Replacing the at most two partial endpoint cells in each block by their proportional masses incurs error <=12s W_max. The proportional block mass lies in [t W_min,t W_max]. Hence the ratio of any two block masses is <=

    q^3 (1+12s)/(1-12s q^3)
    <= (1+4s)(1+12s)/(1-13s)
    <= 1+32s < 1+eta < 1/epsilon.

The inequalities use s<=1/200, q^3<=1+4s and 12s(1+4s)<=13s; the last rational comparison reduces to 3s>=464s^2. The denominator is positive. All offsets are covered, without choosing a scale factor proportional to eta^(-1).

Let u=(B+1)/2, v=(B-1)/2. The product mass and square-root sum are (uA^2+vC^2)^D and (uA+vC)^D. Exactly as in A40's proof, global delta-sparsity follows from rho^D<=delta^3, where rho=(uA+vC)^2/[B(uA^2+vC^2)]. Since

    1-rho = uv(C-A)^2/[B(uA^2+vC^2)]
           >= 2/[9(A+1)^2] >= eta^2/500000,

D=max(1,ceil(3 log(1/delta)/(-log rho)))=O(eta^(-2) log(1/delta)) suffices. Here A+1<=301/eta. As B<=m+3, log B=O(log m) for all m>=2. This proves the claimed upper bound for epsilon>=1/2, and at epsilon=1/2 it also supplies a uniform fixed-comparability upper bound for all smaller epsilon.

## C. Rare-digit construction and sharp small-epsilon order

Put E=log(1/epsilon). If epsilon*m>=1, then m>=1/epsilon. For epsilon<=2^(-64) choose integer t=floor((4 epsilon)^(-1/6)), radix B=6m+3 and v=floor(B/(t+1)). The number v is at least B/[2(t+1)] and at most B-2: B/(t+1)>=2 since m>=1/epsilon, t<=epsilon^(-1/6), and t>=2. Give the interior digits 1,...,v weight t^2 and all others weight 1. Both endpoints are low. The high-digit count of indices less than B^2 apart differs by at most 3, by the same carry/quotient argument (incrementing any one digit changes high membership by at most one). Thus masses of aligned cells across such a range compare within q^3, q=t^2.

Use the original A40 envelope with scale factor K=6: for k<6 the whole grouping meets <6m<B cells at scale 1. For k>=6 choose the largest power L<=k/6; then 6<=k/L<6B, the grouping meets <6mB+2<B^2 cells, and each block contains at least k/L-2 full cells and meets at most k/L+2 cells. The block ratio is <=2 q^3=2t^6<=1/(2 epsilon)<1/epsilon. This covers all offsets and grouping sizes <=m.

For high fraction p=v/B, the square-root affinity squared per level is

    rho = (1-p+pt)^2/(1-p+pt^2) <= 16/t,

because p<=1/(t+1) makes the numerator <=4, while p>=1/[2(t+1)] makes the denominator >=t/4. The floor bound t>= (4epsilon)^(-1/6)/2 yields

    -log rho >= log t-log 16 >= E/6-(16/3)log 2 >= E/12

when E>=64 log 2. Thus D<=1+36 log(1/delta)/E suffices and B=O(m). If 2^(-64)<epsilon<=1/2, the epsilon=1/2 construction of B gives log N_min=O(log m log(1/delta)); E is bounded by an absolute constant, so this is also O(log m(1+log(1/delta)/E)).

For the lower bound, the earlier A93 weak-avoidance theorem gives log(1/delta)<=(log 4+6 log 5+9E) log_m n, obtained by assigning heavy blocks to balanced children and using a multiplicity-two terminal cover. Since E>=log 2, the coefficient is <=26E. Combine with n>=m. This proves the second statement with absolute constants. There is no assumption of comparability in the lower bound.

## D. Local L1 control on all lengths from m to m^3

We now prove the uniform lower bound near epsilon=1. Constants are explicit to make the multiscale argument checkable.

For any interval I write S_I for mass, mu_I=S_I/|I|, and L1(I)=sum_{i in I}|a_i-mu_I|. By (A1), every width-one m-window satisfies L1<=4 eta S_I.

**Overlap gluing.** Suppose q equal-length windows W_j of length L cover an interval I and consecutive ones overlap in at least L/2 positions. Assume L1(W_j)<=beta S_j for each. On the overlap, triangle inequality gives L|mu_j-mu_{j+1}|<=2 beta(S_j+S_{j+1}). Telescoping gives L|mu_j-mu_1|<=4 beta sum S_j. Hence the error on I relative to mu_1 is <=(1+4q) beta sum S_j<=(1+4q) beta q S_I. Recentering to mu_I costs at most another copy of this error. Therefore L1(I)<=2q(1+4q) beta S_I. For q=2 use the sharper direct bound L1(I)<=12 beta S_I: error relative to mu_1 <=beta(S_1+S_2)+2beta(S_1+S_2)<=6beta S_I, then recenter.

Every interval of length between m and 3m has such a cover by <=7 length-m windows: take steps <=floor(m/2)>=m/3 until the last window ends at the right boundary. With beta=4 eta, this proves L1(I)<=1624 eta S_I.

For an exact window of length mk with 1<=k<=m, group its m k-cells into successive chunks of ceil(m/k) cells, merging any short final chunk into its predecessor. Each chunk has length in [m,3m]; at least one complete chunk exists. Its internal L1 error is <=1624 eta times its mass. The deviation of the chunk masses from their proportional masses in the window is bounded in sum by the m-cell L1 bound (A1), because each chunk is a union of whole cells. Thus L1(window)<=1628 eta S_window.

For an arbitrary interval of length N in [m,m^2], let k=floor(N/m). If k=1, N<2m and the local window-cover result applies. Otherwise the left and right windows of length mk cover the interval and overlap by at least mk/2 (remainder r<m<=mk/2). The two-window gluing lemma yields L1(I)<=19536 eta S_I. For N in [m^2,m^3], the same m k-cells have lengths k in [m,m^2], so each has internal L1 bounded by 19536 eta times mass; adding their group mass deviation by (A1) gives L1<=19540 eta S_window. Gluing the left/right exact windows again gives

    L1(I) <= 234480 eta S_I     (m<=|I|<=m^3).   (D1)

This proof uses only exact m-groupings, no smaller grouping premise.

## E. Uniform CDF discrepancy at arbitrary lengths (m>=3)

For interval I of length N define D(I)=max over integer prefixes P of |S_P-(|P|/N)S_I|/S_I. We claim, for m>=3 and eta<=1/1000,

    D(I) <= C0 eta for every N>=m, C0=1000000.   (E1)

The base N<=m^3 follows from (D1), since prefix deviation is bounded by half the L1 deviation. Induct on N>m^3. Let k=floor(N/m)>=m^2, L=mk, r=N-L<m. In either endpoint window of length L, every k-cell has D<=C0 eta by induction. For an arbitrary window prefix, its proportional cell-mass surrogate differs from uniform window mass by <=2 eta S_window by (A1); its actual mass differs from that surrogate only inside one partial cell, by <=C0 eta times the cell mass. The maximum cell mass is <=(1/m+2eta)S_window. Hence each endpoint window has discrepancy <=

    beta = eta(2+C0(1/m+2eta)).

For r=0 this already proves the induction. Otherwise put a=r/L<=1/9. Let S_l,S_r be the left/right window masses, P the mass of the first r entries and T the mass of the last r entries of the whole interval. The discrepancy bounds give |P-a S_l|<=beta S_l and |T-a S_r|<=beta S_r. Their overlap identity S_l-P=S_r-T gives

    |S_l-S_r| <= 2 beta S_I/(1-a).
    |S_l-(L/N)S_I| = |a S_l-T|/(1+a)
                    <= beta S_I/(1-a).

The symmetric bound holds for S_r. A whole-interval prefix of length <=L lies in the left window and differs from its proportional whole-interval mass by at most beta S_I + beta S_I/(1-a). For longer prefixes apply this argument to the complementary suffix in the right window. Thus

    D(I) <= (17/8) beta <= C0 eta,

because (17/8)(2/C0+1/3+2/1000)<1. This closes the arbitrary-length induction; no loss proportional to log N.

## F. Relative mean oscillation upgrades to variance

The following elementary stopping argument is included to avoid invoking a continuous BMO theorem.

Let x_i>0 on a finite ordered list with positive weights w_i whose max/min ratio is <=2. Assume for every contiguous index interval I with weight W_I and weighted mean mu_I,

    sum_{i in I} w_i |x_i-mu_I| <= alpha W_I mu_I,    alpha<=1/100.

Then the weighted variance of x_i/mu_root is <=2025 alpha^2. Split index intervals into two nearly equal-count children recursively. Each child has >=1/6 of its parent's weight (the smaller count is >= one third, and weight ratio <=2); hence its mean differs relatively from parent mean by <=6 alpha.

At a node I take the maximal strict descendant nodes J with |mu_J-mu_I|>2 alpha mu_I. They are disjoint, and the total of their weights is <=W_I/2 by the L1 inequality at I. Each such stopped J has a parent whose mean relative to mu_I lies in [1-2alpha,1+2alpha], and its own mean relative to that parent lies in [1-6alpha,1+6alpha]. Consequently mu_J/mu_I belongs to [1-9alpha,1+9alpha]. Recurse on stopped nodes, not on all nodes. On an exit singleton the relative density compared to the last node's mean is in [1-2alpha,1+2alpha]. If T is the number of stopped nodes along a point's chain under the normalized root weights, then Pr(T>=t)<=2^(-t), and

    |x_i/mu_root-1| <= (1+9alpha)^(T+1)-1
                    <=9alpha(T+1)(1+9alpha)^T.

The lower-sided deviation has the same bound since (1+a)^j+(1-a)^j>=2. Thus the expected square is <=81 alpha^2 sum_{t>=0}(t+1)^2[(1+9alpha)^2/2]^t<=2025 alpha^2; the ratio is <=3/5 and the series at 3/5 is 25. This gives an affinity estimate: for any positive normalized relative density X of weighted mean 1,

    1-E sqrt(X) = (1/2) E (sqrt(X)-1)^2
                  <= (1/2) E (X-1)^2.

Hence under the hypothesis the length-to-mass affinity of the ordered weights is >=1-1013 alpha^2.

## G. Apply the upgrade at an m-way balanced split

Assume m>=3. For any interval I of length N>=m^3 split into m children of lengths ell or ell+1, ell=floor(N/m)>=m^2. Use their lengths as weights and their entry means as densities. For any subrange of s consecutive children, let J denote their union of length M, and form its left m-grouping of width k=floor(M/m)>=m and residual tail r<m. Since s<=m, k<=ell+1. A k-cell meets at most two children (meeting three requires at least ell+2 entries). Its mass can be apportioned proportionally across children; for a crossing cell the L1 error of this approximation is <=2 C0 eta times the cell mass by (E1). The tail lies within the last child. Thus the total L1 error of the proportional approximation is <=2 C0 eta S_J.

Next compare the surrogate to uniform density on J. The full k-cell masses have L1 deviation <=4 eta S_J from their own average by (A1). Changing the full-cell total to its proportional share of S_J costs |S_tail-(r/M)S_J|<=C0 eta S_J by (E1) for J; the tail contributes at most another such term. Aggregating these proportional cell masses into children cannot increase L1. Therefore the actual child means have relative mean oscillation <=alpha=(4+4 C0)eta on every subrange. The child length ratio is <=2.

For eta<=10^(-10), alpha<=1/100, so F gives length-to-mass affinity >=c=1-C1 eta^2 with C1=20000000000000000 (2*10^16), since 1013(4+4 C0)^2<C1. Recursively split every interval of length >=m^3 as above. The terminal intervals have lengths in [m,m^3), and (D1) gives their Hellinger affinities >=1-L1/(2S)>=63/64 (use sqrt(x)>=min(x,1)). Every child of an internal node is >=m^2. The maximum number d of internal splits is <=ceil(log_m n)<=2 log_m n by ceiling composition and n>=m. Identity (A2) gives H(root)>=(63/64)c^d.

For delta<=1/16, comparison to 2 sqrt(delta) gives d>=log(3/(8 sqrt(delta)))/(-log c)>=log(1/delta)/(16 C1 eta^2), using (63/64)>=3/4, 3/8>=delta^(3/8), and -log c<=2 C1 eta^2. For 1/16<=delta<=1/2, use (A3): d>=log(63/62)/(-log c)>=1/(126 C1 eta^2)>=log(1/delta)/(378 C1 eta^2). Thus in both ranges log n >= log m log(1/delta)/(756 C1 eta^2).

For m=2 and eta<=10^(-10)/4, every adjacent equal-width pair is entirely heavy, so its mass ratio is <=R=(1+eta)/(1-eta). Any three consecutive equal-width blocks then have ratio <=R^2. Consequently no grouping of size 3 is epsilon'-sparse for epsilon'=1/R^2, with eta'=1-epsilon'<=4eta. Since delta<=1/2 forces n>=2, for n=2 this argument needs n>=3. But for eta<=10^(-10)/4, a delta-sparse pair cannot have both entries >=epsilon times their mean: a delta-sparse pair for delta<=1/2 has at least one entry strictly below delta times mean, whereas weak avoidance of its m=2 grouping forces both >=epsilon>delta. Thus any witness has n>=3. Apply the m=3 result with eta' to obtain the same absolute-order lower bound for m=2 (constant factor <=16 loss).

Finally if eta>=10^(-10)/4 and epsilon>=1/2, the earlier fixed-epsilon weak theorem gives log n>=log m log(1/delta)/(log 4+6 log(10 sqrt(2))), and eta^(-2) is bounded by an absolute constant on this remaining range. Absorb that finite constant. This finishes the third assertion for all m>=2 and all delta<=1/2.

## Boundary and verification

The lower bounds are purely analytic and include every admissible offset, length, and exactly m grouping condition. The relative BMO/CDF mechanism is new to this dossier, as is the partial-cell prefix discrepancy construction removing the eta-dependent radix scale. No claim is made that the numerical constants or the exact minimum length are optimal outside the trivial regime. [Finite exact checks](../sims/check_weak_thresholds_agent93.py) validate local gluing, CDF identities, stopping-node arithmetic, radix discrepancy and rare-digit inequalities; they are not proof dependencies. Independent review and novelty comparison are needed before promoting the companion theorem.
