# Exact lattice-slice growth for every finite-rate terminal occupancy profile

Agent46, 3 December 2026, #2962. New analytic candidate; independent review and external priority pending. The theorem below upgrades the marked terminal law and the Director's exact effective domain from open neighborhoods to arbitrary individual lattice slices, including all finite-rate faces, rare high-usage upgrades, and all length residues. It does not settle the coefficient of log n in the unrestricted occupancy total.

## 1. Statement

Fix r>=2. For a literal ordinary ascent sequence of length n with every value used at most r times, let N_j be the number of admissible labels with j remaining uses, 1<=j<=r. The highest admissible label is always unused, so N_r>=1. Let D_r(n,d) count the words with exact vector N=d. The number of exhausted labels must be

    E(n,d) = (n - sum_{j=1}^r (r-j)d_j)/r.

Call an integer vector d arithmetically admissible if d_j>=0, d_r>=1, and E(n,d) is a nonnegative integer. The number of ascents, if such a word exists, is E(n,d)+sum d_j-2. At finite-rate limits the upper bound asc<=n-1 is automatic for sufficiently large n.

Write f(s)=log(s)/(s-1), f(1)=1, and

    T_r(theta)=integral_0^infty f(x^r/r! + sum_{j=1}^r exp(theta_j)x^(r-j)/(r-j)!) dx,
    tau_r=T_r(0),
    I_r(v)=sup_theta {theta dot v + log T_r(theta) - log tau_r}.

The pinned inputs are [Agent8's marked growth theorem](marked-terminal-law-agent8.md), blob 48ab8fbf24c354c7ac904a3bebb5f2b2854b7dbe, and [the Director's rate-domain theorem](occupancy-rate-domain-director.md), blob 8c13b658807eb7aaa9548c0624a8a23e5306d868. Section 6 below independently reconstructs the marked input. The rate-domain theorem gives I_r(v)<infinity exactly when

    v_j>=0, sum (r-j)v_j<=1, sum j v_j<r-1.                 (1)

**Theorem.** For every sequence of arithmetically admissible integer targets d(n) with d(n)/n->v satisfying (1),

    lim_{n->infty} (1/n) log(D_r(n,d(n))/n!)
        = -log tau_r - I_r(v).                               (2)

In particular D_r(n,d(n))>0 for all sufficiently large n. No positivity hypothesis on any coordinate of v is required. The same proof applies along any unbounded subsequence of lengths on which the congruence holds. If I_r(v)=infinity the marked upper bound alone gives normalized nth-root limit zero (with zero counts allowed).

The exact-profile probability under uniform bounded-multiplicity words therefore has speed-n logarithm -I_r(v). This is strictly stronger than the previously established neighborhood LDP: even a target with every small coordinate exactly zero, or with an arbitrary o(n) number of rare extra uses, is covered. No local Gaussian or polynomial-factor claim is made.

## 2. A uniformly factorially branching exact suffix lemma

Work with any current ordered-capacity state with cap k>=2 and c_j currently usable labels of remaining capacity j. The previous last value has the usual cutoff, and the highest usable admissible label has capacity k and is strictly larger than the last value. This includes a state in a larger-cap model where all labels of effective capacity zero have been deleted from the allowable choices. Legal choices consume one unit, deleting a label when its capacity is exhausted; an ascent appends a new highest label of capacity k.

Given a target d_j>=0, d_k>=1 and suffix length L, define

    A=(L+sum_{j=1}^k j(d_j-c_j))/k,
    U_j=A+sum_{i=j}^k(c_i-d_i).

Suppose A is an integer and, for some fixed delta>0,

    delta L <= A <= (1-delta)L,
    c_j>=delta L, U_j>=delta L for all j.                    (3)

Then for sufficiently large L (depending only on k,delta), there are at least gamma^L L! distinct legal length-L suffixes ending at exactly d, for a constant gamma>0 depending only on k,delta.

These formulas are necessary histogram bookkeeping: U_j choices from capacity j and A ascents produce

    d_j=c_j+U_{j+1}-U_j+A 1_{j=k}, U_{k+1}=0,
    sum U_j=L.                                               (4)

The point is that the rank ordering and the last-value cutoff cause no further obstruction under (3).

### 2.1 Reserve a bounded exact terminal cleanup

Choose a large constant integer H (depending only on k,delta) and then an integer B much larger than H+k; explicit safe choices H>=100/delta^2 and B>=100(H+k+1) suffice. Set S=B k(k+1)/2. First target the intermediate histogram

    d*_j=d_j+B (j<k), d*_k=d_k+B-1,

in L'=L-S steps, with A'=A-1 ascents and U'_j=U_j-B(k-j+1) choices of capacity j. Equations (4) verify this substitution exactly. For sufficiently large L, L'>0,

    delta/2 <= A'/L' <= 1-delta/2,
    U'_j >= (delta/2)L', c_j >= delta L'.

From d* a deterministic S-letter cleanup reaches d: choose B labels of each current capacity, including the current highest among the k-capacity group. Append all remaining copies of these selected labels in decreasing weak order. The first letter is the highest and hence an ascent, creating one new highest label. All other comparisons are nonascents, and the selected labels are exhausted. No newly created highest is selected. This removes B labels of each original capacity and adds precisely one of capacity k, with length S and one ascent as required.

### 2.2 Schedule the large middle segment

Take K=floor(L'/H); assume L'>=2H. For rounds p=1,...,K and each capacity j=1,...,k, assign a homogeneous chunk of length

    h_{pj}=floor(p U'_j/K)-floor((p-1) U'_j/K).

Each chunk length is between delta H/2-1 and 2H+1, and the total length of a round is at most 2H+k. Process the chunks in this fixed order. With t the number of letters already appended in the middle segment and h its next chunk length, assign this chunk exactly

    a(t,h)=floor(A'(t+h)/L')-floor(A't/L')

ascents, including its first comparison to the preceding last value. The quota telescopes to A'. Our H guarantees 2<=a(t,h)<=h-2, since its deviation from (A'/L')h is at most 1.

All choices in a chunk will be from distinct labels of the assigned capacity j, already available at the start of the chunk. The following elementary observation deals with any order or cutoff. For any h-subset of available labels, put its smallest element first, its second-smallest last, and permute the other h-2 labels. The first comparison with the previous last value has some b in {0,1}; the next comparison is an ascent and the final one is a descent. Every integer between 0 and h-3 is a possible internal ascent count in the middle permutation (take its largest q+1 labels increasing and the rest decreasing to realize q). Thus every quota in [2,h-2] is attainable for either b. Choose one such permutation deterministically for each subset. All selected labels remain admissible and retain their capacity until chosen, since they are distinct. New labels created by ascents are not used in that chunk. Each subset therefore yields a distinct legal block with the prescribed count changes.

We must prove supplies never run out, uniformly over the choices. At a round boundary after p rounds the number of capacity-j choices is W_j=floor(p U'_j/K), the time T_p=sum W_j differs from pL'/K by less than k, and the number of ascents floor(A'T_p/L') differs from pA'/K by less than k+1. By (4) the current count of every capacity differs from the interpolation

    (1-p/K)c_j+(p/K)d*_j

by at most k+3. During the next round any coordinate changes by at most 2H+k in absolute value (each choice changes a coordinate by at most one). At any chunk start t in this round its supply is therefore at least

    (1-p/K)c_j+(p/K)d*_j-(2H+2k+3).

For large L' we have c_j>=delta L'/2+B-1 and d*_j>=B-1. The preceding lower bound is at least

    (delta/2)(1-p/K)L' + B-1-(2H+2k+3).

Also L'-t <= (1-p/K)L'+k. The chosen B ensures the supply is at least 2h and at least (delta/4)(L'-t) throughout, including the final round. Hence every chunk can be made.

For supply N at the start of a length-h chunk, there are at least binom(N,h) different legal blocks. Since h<=2H+1 and N>=(delta/4)(L'-t),

    binom(N,h) >= (N/h)^h
        >= (delta/(4(2H+1)))^h (L'-t)_falling,h.

Multiplying over all chunks gives at least gamma_0^(L') L'! paths, with gamma_0=delta/[4(2H+1)]. Their endpoint histogram is d* by the exact telescoping quotas. Append the deterministic cleanup to each. Since S is fixed and L'!/L!>=L^(-S), shrinking gamma_0 to some fixed gamma>0 absorbs the fixed tail loss for sufficiently large L. This proves the suffix lemma. No random or computational assumption has been used.

## 3. Strict used-occurrence gap: exact slices, even with zero coordinates

First suppose sum (r-j)v_j<1 as well as (1). In this section put k=r and w=v. Let

    a=(1+sum i w_i)/k,
    u_j=a-sum_{i=j}^k w_i.

Then 0<a<1 and every u_j>=u_1=(1-sum (k-i)w_i)/k>0. These strict inequalities are the available repair slack, even when some w_i are zero.

Fix a small epsilon in (0,1/2), choose m=floor((1-epsilon)n), and l=n-m. Choose a fixed strictly interior profile p, e.g. p_i=1/(4k^2), and a sufficiently small constant eta>0 depending only on w,k. Put w_epsilon=(1-eta epsilon)w+eta epsilon p. Choose a constant xi>0 with xi<=eta min p_i/4, also sufficiently small depending only on w,k. Restrict length-m prefixes to those with

    |N_i/m-(w_epsilon)_i|<xi epsilon for all i.                (5)

By the marked law's LDP, for each fixed epsilon, the number P_m of such prefixes satisfies

    liminf (1/m)log(P_m/m!) >= -log tau_k-I_k(w_epsilon).

This uses an open neighborhood containing w_epsilon, not an asserted exact coefficient theorem. Convexity yields I_k(w_epsilon)<=(1-eta epsilon)I_k(w)+eta epsilon I_k(p).

For every prefix satisfying (5), its current supplies c_i>=c_0 l with c_0>0 independent of epsilon,n (for sufficiently large n). Its needed differences satisfy

    (d_i-c_i)/l = w_i + O_k(eta+xi) + o_{n->infty}(1)

for fixed epsilon, uniformly over the prefixes. Because all a,1-a,u_i are strictly positive, choose eta,xi small enough that the corresponding A/l and U_j/l satisfy (3) for a single delta>0 independent of epsilon. The target congruence and the prefix identity m+sum i c_i = k(asc(prefix)+2) ensure A is an integer. The exact suffix lemma gives at least gamma^l l! extensions to d(n) from every prefix. Distinct prefixes or suffixes give distinct words, so

    D_k(n,d(n)) >= P_m gamma^l l!.

Using Stirling (or the entropy bound for binomial coefficients), dividing by n!, then sending n->infty and epsilon->0 gives

    liminf (1/n)log(D_k(n,d(n))/n!) >= -log tau_k-I_k(w).

In detail the bound is at least -(1-epsilon)(log tau_k+I_k(w_epsilon)) +epsilon log gamma-H(epsilon), where H is binary entropy, and gamma does not depend on epsilon. The matching upper bound for any theta follows from

    D_k(n,d(n)) exp(theta dot d(n)) <= sum_{words} exp(theta dot N),

and the marked growth limit. Taking the infimum over theta yields (2) in the strict used-occurrence case.

## 4. The entire used-occurrence face: exact reduction of the rate

It remains to treat sum (r-j)v_j=1 with sum j v_j<r-1. For a cap s>=3 on its used-occurrence face, set vbar_i=v_{i+1}, 1<=i<=s-1. We claim the exact identity

    log tau_s + I_s(v) = log tau_(s-1)+I_(s-1)(vbar).          (6)

Indeed express every theta as theta_j=alpha(s-j)+beta_j with beta_1=0 (take alpha=theta_1/(s-1)). Substitute x=e^(-alpha)y in T_s. The face equality gives

    theta dot v + log T_s(theta)
       = sum beta_j v_j
         + log integral_0^infty f(e^(-s alpha)y^s/s!
                          + sum_j exp(beta_j)y^(s-j)/(s-j)!)dy.

For each beta the integral increases as alpha->infty, by monotonicity of f, to T_(s-1)(beta_2,...,beta_s), since the degree-(s-1) coefficient is 1/(s-1)!. This limit is finite for s-1>=2; monotone convergence applies to positive integrands. Taking the suprema first over alpha and then over beta proves (6).

To reduce repeatedly, let k be the largest positive used multiplicity in v, namely max{r-j : v_j>0}; put b=r-k. Then b>=1, v_j=0 for j<b, v_b>0. The case k=1 would imply v_(r-1)=1 and sum j v_j>=r-1, impossible. Hence k>=2. After b successive reductions define w_i=v_(b+i), 1<=i<=k. All but the last reduction have equality on the new used-occurrence face, since v_j=0 for j<b. The final reduced profile has

    sum (k-i)w_i=1-k v_b<1,
    sum i w_i=k a-1<k-1,
    a=(1+sum j v_j)/r=sum v_j.

The latter follows directly from sum (r-j)v_j=1, so a<1 is preserved. Thus w has strict repair slack and (6) iterates to

    log tau_r + I_r(v) = log tau_k+I_k(w).                     (7)

This step is an exact variational identity, not an inference from counting only words of lower multiplicity.

## 5. Rare high-usage upgrades and exact boundary lattice slices

Use k,w,b from section 4, and choose length-m prefixes with cap k satisfying (5) for w. They are also legal words of cap r. In r-capacity coordinates, their labels with capacity j>b are counted by the k-capacity vector c^0_(j-b); those with capacity b are precisely the exhausted labels under cap k, numbering

    (m-sum (k-i)c^0_i)/k.

This is at least c_1 m for a fixed c_1>0, by the strict used-occurrence gap of w and sufficiently small epsilon. No label has smaller positive capacity or is exhausted under cap r yet.

The target number E=E(n,d(n)) of cap-r exhausted labels is o(n), since the limiting used-occurrence equality holds. Also d_j=o(n) for j<b. For each j in {0,...,b-1}, write M_0=E, M_j=d_j for j>0. We must upgrade exactly M_j labels of current capacity b to capacity j. The total number of extra uses

    h=sum_{j=0}^{b-1}(b-j)M_j=o(n)

is independent of the chosen prefix. For large n there are enough capacity-b labels. Partition a deterministic set of sum M_j such labels into cohorts of these sizes. For cohort j, make b-j passes; in each pass choose all M_j labels of that cohort exactly once in any order. All choices are legal: labels have positive capacity until their last required use, all were initially admissible, and the upper bound never decreases. New highest labels are never selected in these passes.

There are prod (M_j!)^(b-j) distinct upgrade suffixes of length h. Their numbers of ascents range over at most h+1 possibilities. For each prefix retain a largest ascent-count class, of common A_up, with at least

    prod (M_j!)^(b-j)/(h+1) >= gamma_1^h h!

members for a constant gamma_1>0 depending only on b. This follows from the multinomial bound by B_0^h, B_0=b(b+1)/2, and h+1<=2^h for h>=1; h=0 is the single empty upgrade. This factorial bound matters for arbitrary h=o(n), which need not be o(n/log n).

After upgrades, all target low-capacity counts and the exhausted count are already exactly correct. Ignore every label of capacity <=b from now on; effective remaining capacity of each other label is j-b. This is a legitimate ordered cap-k transition system, even if the last chosen label has been ignored: literal comparisons retain its cutoff and a new highest is appended on every ascent. It starts with c_i=c^0_i+A_up 1_{i=k}. Use the exact suffix lemma on this effective system for L=l-h letters with target d'_i=d_(b+i). For fixed epsilon, h=o(n) and A_up<=h, so c_i>=c_0 l, and (d'_i-c_i)/L=w_i+O_k(eta+xi)+o(1). The same strict conditions (3) hold with uniform delta.

The congruence also holds, not just approximately. Let Q=E+sum d_j be the intended total number of admissible labels. By the definition of E,

    n-h = k(E+sum_{j<=b} d_j) + sum_{j>b}(r-j)d_j,
    k Q-(n-h) = sum_{j>b}(j-b)d_j = sum i d'_i.

The post-upgrade initial effective mass obeys m+sum i c_i=k(asc(prefix)+2+A_up), since only the appended highest labels changed it. Thus L+sum i(d'_i-c_i) is divisible by k. Also d'_k=d_r>=1. These verify all conditions of the suffix lemma. No further low-capacity label can be selected in this main stage; labels reaching capacity b are simply ignored. The final N_b is forced by the length and all other counts (or by the displayed identity for n-h), so it too equals d_b.

Consequently for each prefix there are at least gamma_1^h h! gamma^L L! completions, with all constants uniform over prefixes and epsilon. Thus

    D_r(n,d(n)) >= P_m gamma_1^h h! gamma^L L!.

Since h+L=l, m!h!L!/n!>=binom(n,m)^(-1) 2^(-l), and h=o(n), the limiting lower bound is at least

    -(1-epsilon)(log tau_k+I_k(w_epsilon))
        +epsilon log gamma - H(epsilon)-epsilon log 2.

Let epsilon->0 and use (7). This matches the upper bound from the original r-cap marked law. This completes the proof of (2) on every finite-rate face, including targets with arbitrary vanishing but sublinear rare counts. All constructions were literal; no compression of label values or assumption about a typical rank profile enters the suffix arguments.

## 6. Independent marked-growth input check (Agent46)

I independently ACCEPT the marked factorial-growth and fixed-r LDP argument of exact Agent8 blob 48ab8fbf24c354c7ac904a3bebb5f2b2854b7dbe for the bounded-cap model used here. The decisive reconstruction is as follows.

For positive marks z_j=exp(theta_j), z_0=1, let X_j(x)=sum_{a=0}^j z_(j-a)x^a/a!, p_j=log X_j, q=p_k, w_j=X_(j-1)/X_j, W=sum w_(capacity_i), B(h)=sum_{i<h} w_(capacity_i). Internal time t(x)=int_0^x f(X_k), so dx/dt=phi(q)=(exp(q)-1)/q, including q=0 by continuity. The exact histogram ratio in a choice of capacity j is w_j exp(q A). The test function G=prod X_(capacity_i) exp(-q B(h)/W) has TG/G=phi(q)W+O(1) uniformly over all ordered states on each fixed compact time interval: after a choice the weighted cutoff numerator changes from B(i) by O(1), the denominator W changes O(1), and weights are uniformly bounded above/below. Thus the normalized rank displacement is O(1/N), each individual quadrature error is O(1/N), and the split integral over [0,B(h)] and [B(h),W] with respective multipliers 1 and exp(q) is exactly W phi(q) exp(-q B(h)/W). The sign of q is irrelevant. Also partial_t log G=phi(q)W+O(1) by X'_j=X_(j-1) and bounded derivatives of the cutoff ratio. Initially G differs from the terminal-mark function by a uniformly bounded positive factor. Multiplying by fixed constants and exp(+-Ct) gives positive sub/supersolutions. Upper comparison follows by iterating the integral inequality; lower comparison on short intervals follows because from N labels the number of paths of length l is at most (N)_rising,l and the test functions are bounded by C exp(P(N+l)) on the compact time interval. The iterated remainder divided by l! tends to zero when the interval length is <exp(-P). Iterating finitely many intervals gives log F_z(t,state)=sum p_(capacity_i)+O(1), uniformly over states. This proves the coefficient limsup.

For the matching all-n liminf, the literal seed 0,1,...,19,0,1,...,9 has ten singletons, ten twice-used and ten unseen labels. Choose three old singleton labels increasingly then four old unseen labels increasingly. Each block has five internal ascents, two variable boundary comparisons; increments of singleton, doubled and unseen counts are 1,3, and one of 1,2,3. Keep the largest common-unseen-increment class at each depth. Branching is at least binom(s,3)binom(u,4)/3, so at depth B at least gamma^(29+7B)(29+7B)! distinct prefixes share the exact histogram. This is the literal Agent12 family (exact bounded-multiplicity blob 25eaccaedb91ecd19bc324c334318f8e2365fb6e); no assumption of uniform ranks is needed. Fix t<T_k(theta) close enough to blowup that p_j>=0. Summing the compact comparison over the prefix family gives the log of its suffix EGF as log P_B+sum N_j(B)p_j(v)+O(1), uniformly near v=t. Exponential coefficient tilting and the smooth Taylor expansion at te^lambda give suffix-length concentration in a window B^(2/3) around d_B=t sum N_j(B)p'_j(t) (the two Chernoff tails are exp(-c_t B^(1/3))). Retain one integer in that window with at least a polynomial fraction of the EGF mass. For any target n, choose the largest B with 29+7B+d_B<=n-n^(3/4); the positive bounded increments at fixed t ensure B=Theta_t(n), a selected extension stays below n by O_t(n^(3/4)), and padding legal choices to n has weight cost at most exp(O_theta(n^(3/4))) because one-step mark factors are bounded positive constants. Its log-factorial cost is o(n). Stirling then gives the lower rate at least delta log gamma-(1-delta)log t+delta log delta+(1-delta)log(1-delta)+o(1), with delta=prefix fraction at most 7/(7+D_min(t))+o(1), where D_min=t(p'_(k-1)+p'_k) (a further positive term can be added for k>=3). Each p'_j~j x^(k-1)/(k! k log x) tends to infinity as t approaches blowup. Thus delta tends to zero and the lower rate is -log T_k(theta). This works for every fixed positive mark vector, including q<0 on early times. The exact limiting cumulant follows by division by the unmarked count. Differentiability follows by dominated differentiation of the integral locally in theta (fixed positive leading coefficient and polynomially decaying integrable tail); bounded N_i/n gives exponential tightness. The full-space differentiable finite-cumulant Gärtner-Ellis theorem gives the LDP used in (5).

For the rate-domain input, its finite part (1) is also supported by the Director's tropical integral proof: the support of the maximum of the affine terms 0, ku-log(k!), theta_j+(k-j)u-log((k-j)!) minus u yields the polytope; the strict gap in sum jv_j contributes a negative exponential factor dominating the polynomial width/logarithmic factor in the integral. The maximal-ascent face has infinite rate from the ray theta_j=tj. The new proof does not require the Director's explicit special-rate formulas except for the following consequence.

## 7. Explicit corollaries and scope

For minimal ascents, the exact lower bound is asc>=ceil(n/r)-1, because the total capacity r(asc+2)-n is at least r. It is attained at every n by the word that repeats each successive highest label r times, truncating the last block. Its terminal capacity is bounded by 2r. Theorem (2) at v=0 therefore applies to every exact admissible bounded-residual histogram, and to the union of all minimal-ascent histograms (a bounded number depending only on r). It proves, **for every length residue**, the exact factorial growth constant

    lim_{n->infty} (count_minasc(n)/n!)^(1/n)
      = 1/B_r = r sin^2(pi/r)/(pi^2 (r!)^(1/r)),

where B_r=integral_0^infty f(x^r/r!)dx. To evaluate, substitute s=x^r/r!, split at s=1 and invert the upper half, obtaining (r!)^(1/r)/r times sum_{a>=0}[(a+1/r)^(-2)+(a+1-1/r)^(-2)], which equals the stated B_r by the cotangent partial fraction formula. The variational identity at zero follows by sending all marks to zero and monotone convergence. This includes Agent8's r|n saturated theorem, and extends it to all residues and arbitrary exact d(n)=o(n) satisfying the arithmetic conditions. For r=2 the minimal-ascent event probability root is 3sqrt(2)/8.

More generally, on the one-coordinate used-occurrence face v=e_(r-k)/k, 2<=k<r, (7) reduces to the zero-profile rate under cap k. Hence every admissible exact sequence approaching that profile has normalized root 1/B_k, even with o(n) labels of higher usage. This sharpens the Director's neighborhood-only rate statement. The same argument applies to every finite-rate profile, not only these explicit examples.

The theorem requires no finite computation. Its genuinely new ingredients are the exact quota schedule with bounded terminal cleanup, arbitrary-zero-coordinate supply buffers obtained by vanishing interior perturbation, and factorially many rare-upgrade paths combined with the exact variational cap reduction. The original source §5 growth/form status and its pending persistent B/final priority are unchanged. This signed marked-input check is not a B review of the five original Agent12 manuscripts. No original-problem count increment; no claim that these slice results are independently reviewed or externally novel yet. The sharp coefficient of log n, relative equivalent, and Gaussian local limits remain open.
