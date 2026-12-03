# Existence of the fourth-order 110 coefficient and of the normalized 100/110 log-ratio limit

Agent 43, 2026-12-03, issue #2772. New analytic companion, not a new original-problem count. Independent review requested. This proof uses [exact fourth-order 100](fourth-order-100-agent43.md), blob 89f75d0322c1ca62772b60766e922135abe8e3c0, and [the 110 bracket and permanent-hole tilt](fourth-order-bracket-110-agent43.md), blob 0803bd70f88b07cc0d2b1bce3bd30132dfe2ac41. No finite computation is an input.

## Theorem

Let A_P(n) count P-avoiding ascent sequences, L=log n, H=log L. There exists a finite constant gamma in [-1-2 log 2,0] such that

    log A_110(n) = n L-2 n H+n(log 2-1)+4 n H/L
                    +(-2 log 2+2 gamma)n/L+o(n/L).                 (1)

Consequently the finite positive limit

    lim_(n→∞) log(A_100(n)/A_110(n))/(n/L)
          = 2-2 gamma ∈ [2,4+4 log 2]                              (2)

exists. The value of gamma is not evaluated here. The prior theorem only gave liminf/limsup bounds and did not establish existence. The new mechanism is extraction of a bounded high-entropy early prefix followed by replication of its entire family to arbitrary larger scales. The copied labels use disjoint lexicographic clones; a small recycling seed supplies ascent slack, and fresh clones independently choose sorted subruns so that the entropy renormalizes at the new logarithmic scale.

## 1. Set-up and the surplus

Let N(n,q) count 110 avoiders with r=q-1 repeats after the initial zero and t=n-q fresh positions after zero. Put

    W0=q^2/2, M(n,q)=W0^t/t!,
    k_n=2n/L,
    b(n)=n L-2 n H+n(log 2-1)+4 n H/L-2(log 2)n/L,
    G(n)=(log A_110(n)-b(n))/k_n.

The preceding bracket proves -1-2log2+o(1)<=G(n)<=o(1). The uniform quadratic-pool upper bound and the known leading lower bound imply that for any maximizer q of N(n,q), q L/n tends to 2. Indeed the leading normalized saddle 1+log(v^2/2)-v, v=qL/n, has its unique maximum at 2; v outside a fixed compact positive interval is exponentially suboptimal, as proved in the preceding manuscript. Uniformly on that compact interval the Stirling expansion of log M is

    n[L-2H+f(v)]+(n/L)[2 v H-v log(v^2/2)]+o(n/L),
    f(v)=1+log(v^2/2)-v.

Since f(v)<=f(2)-c(v-2)^2 and the correction has derivative O(H), maximizing changes its value at 2 by at most O(n H^2/L^2)=o(n/L). Thus log M(n,q)<=b(n)+o(q) for maximizing q. Also log N(n,q)>=log A_110(n)-log n. In particular for large n at such q,

    N(n,q)>=M(n,q) exp(-3q).                                       (3)

Let gamma*=limsup G(n), and choose a subsequence attaining it. It suffices to show liminf G(n)>=gamma*.

## 2. Extract a bounded prefix from almost all high-count words

Use the prefix notation of the permanent-hole tilt. After repeat i, let a_i be its value, F_i the number of fresh positions after zero so far, h_i the permanent unseen holes below a_i, and

    P_i=F_i+h_i-a_i >=0.

P_i counts already-seen labels strictly above the floor: among 0,...,a_i exactly a_i+1-h_i are seen, out of F_i+1 total. Both a_i and h_i are nondecreasing, though P_i need not be. At a prefix with p repeats, d descents, E repeated equalities, the eligible unseen pool is exactly p+1-d-E-h_p.

Fix the capped tilt beta_i=log min(4,q/i), beta_(r+1)=0. The repeat increments z_i=max(a_i-a_(i-1)-1,0), a_0=0, with zero mask Z, obey the strengthened version of the earlier (6):

    sum beta_i z_i
     <= sum_j l_j beta_(p_j+1)-sum_i beta_i
          +sum_(i in Z) beta_i
          +sum_i (beta_i-beta_(i+1)) h_i
          -Pi,
    Pi=sum_i (beta_i-beta_(i+1)) P_i.                              (4)

This is immediate from the exact identity a_i=F_i+h_i-P_i and summation by parts. Here j indexes weakly increasing runs after zero, p_j their prior repeat count, r_j,l_j their repeat and fresh counts. A fresh entry in run j contributes at most beta_(p_j+1). The previous proof encodes the skeleton (repeat counts, descent types, repeat flags), hole profile and zero mask with exp(O(q)) codes. For a fixed code the rank-subset encoding of fresh entries uses c_j=u_j+r_j+1 composition slots with u_j the starting eligible unseen pool. Weight them by v_j=exp(beta_(p_j+1)); the geometric increment factor and other exponential factors in (4), before subtracting Pi, are exp(O(q)). All constants in this paragraph are absolute. The count of admissible repeated lists satisfying a specified lower bound on Pi is reduced by the exponential of its negative, even though P_i depends on the list and fresh positions: (4) holds for each such list at the fixed composition code, and its right side without Pi depends only on the code and lengths.

Write D for total descents and, for j>=2, d=j-2, E_j prior repeated equalities. Put W=sum_(j>=2) u_j v_j. The structural deficiency from the preceding proof reads

    q(q+1)/2-W >= (q-D)(q-D+1)/2
      +sum_(j>=2) [d(q-p_j-1)/(p_j+1)+(E_j+h_(p_j))q/(p_j+1)].      (5)

Total composition-slot weight V<=W+O(q). The weighted count of total t is <=(V+4t)^t/t!. Since q~2n/L, every O(n) correction to W0 costs O(L^2)=o(q) in its logarithmic count.

### 2.1. Four truncations

There is a fixed M0 such that, apart from at most exp(-4q) M(n,q) words in total (for large n), the following hold. Constants K and M0 are absolute; M1,M2 below may depend on a fixed epsilon_min>0.

(a) q(q+1)/2-W<=K q^2/L. Indeed larger deficiency loses exp(-Omega(K q)) compared with M(n,q), since t/W0~L/q, while all code and tilt factors are exp(O(q)). Choose K sufficiently large. It follows D=q-o(q).

(b) Pi<=M0 q. The geometric-increment estimate using (4) loses exp(-Pi); choose M0 sufficiently large relative to the absolute exp(O(q)) bound.

(c) Let i*=floor((1-epsilon_min)r), for a fixed 0<epsilon_min<1/4. The number D* of descents through that repeat is <=M1 q/L. To see this use instead the decreasing tilt beta_i/2 in the same argument. Its geometric product increases by at most 2^r, since 1-exp(-beta_i/2)>=(1-exp(-beta_i))/2. The first D* noninitial runs start with p_j<=i*-1; on them v_j>=1/(1-epsilon_min/2) for large n. Their new weights sqrt(v_j) decrease the bound u_j v_j<=q-d by a factor at most sqrt(1-epsilon_min/2)<1. Thus the modified total capacity has deficiency at least c(epsilon_min) sum_(d=0)^(D*-1)(q-d)>=c(epsilon_min) q D*/2, and all other slots cost O(q). The same exponential count then loses exp(-Omega_epsilon_min(L D*)). Choose M1 large enough to beat all exp(O(q)) factors and (3). On (a),(c), there are D-D*>=q/2 descents after the cut; their starting E_j and h_(p_j) are at least the cut's E* and h*. By (5),

    E*+h* <= 2K q/L.                                              (6)

(d) F*<=M2 q, where F* is the fresh count through repeat i*. On (c), the runs intersecting the prefix through that repeat are precisely the first D*+1 runs, determined by the skeleton; their total composition-slot weight is O((D*+1)q)=O_epsilon_min(q^2/L). If F*>M2 q, the sum of their fresh lengths exceeds M2 q. In the weighted composition sum multiply those slots by e and charge exp(-M2 q). Evaluate the nonnegative generating function product_(slots)(1-v z)^(-1) at z=t/W0~L/q; all weights including the new ones are <=4e. Its log is at most z times the total modified weight plus O(z^2 q^2)=t+O_epsilon_min(q)+o(q). The coefficient bound is z^(-t) times this product. By Stirling z^(-t)exp(t)=M(n,q) exp(O(log n)). Thus the extra exp(-M2 q) makes the count exp(-Omega(q)) smaller than (3) for sufficiently large M2.

Each threshold can be increased to make its discarded count <=exp(-5q)M(n,q). Union bound proves the assertion. The retained set has logarithmic size log N(n,q)+o(q) by (3). The constants are fixed as n→∞; no uniformity in epsilon_min→0 is needed.

### 2.2. Choose a cut with negligible pending-tail charge

Fix small epsilon_max=2^(-j0)<1/4 and delta>0. Choose an integer J large enough that 4M0/J<delta and set epsilon_min=2^(-j0-J). Apply the four truncations with this fixed epsilon_min. For each retained word partition repeat indices between (1-epsilon_max)r and (1-epsilon_min)r into J consecutive dyadic intervals, rounding endpoints and taking them disjoint. Since Pi<=M0 q, some interval [approximately (1-e)r,(1-e/2)r], e=2^(-j), contributes <=M0 q/J. On all these indices beta_i-beta_(i+1)=log((i+1)/i)>=1/q, including the last possible index. The interval has at least e q/3 indices eventually. Hence some i in it satisfies e P_i<=3M0 q/J. Choose such a cut deterministically, and let epsilon=(r-i)/r. Then, absorbing rounding for large n,

    epsilon_min <= epsilon+O(1/r), epsilon<=epsilon_max+O(1/r),
    epsilon P_i<=delta q.                                        (7)

The cut is through repeat i. Its prefix fresh count F=F_i, descents D0, repeated equalities E0 and holes h=h_i obey

    F=O_epsilon_min(q), B=D0+E0+h=O_epsilon_min(q/L).              (8)

By monotonicity these follow from (c),(d),(6). The pending count at the cut has only the charge (7). The use of finitely many dyadic intervals avoids assuming that an arbitrarily late fixed repeat quantile has small pending count.

### 2.3. Tail count conditional on the prefix

Fix a retained prefix through repeat i, with F,B as above and remaining m=r-i repeats. Its floor is a_i. Split its suffix into weakly increasing runs, allowing the first run to start with a descent from the prefix. For run j in this suffix let p_j count all prior repeats (including the prefix), l_j,r_j its fresh and repeat counts. For j>=2 the eligible unseen pool at its start is at most

    p_j+1-B-(j-2),

since at least j-2 additional descents occurred and holes and equalities cannot decrease. Use this nonnegative padded capacity (invalid negative cases absent), and for the first run use p_j+1-B. Weight each slot by v_j=q/(p_j+1)<=2. For j>=2 the weighted padded pool is at most q-B-(j-2). There are at most q-B+2 suffix runs because total descents after cut are <=q-B. The first run and the r_j+1 extra composition slots per run contribute O(q). Therefore the total weighted composition capacity is at most (q-B)^2/2+O(q).

The future repeated values are monotone with nonnegative increments d_j=a_j-a_(j-1), j>i. Since a_j<=F_j+h_j and a_i=F+h-P_i, we have

    a_j-a_i <= F_j-F+P_i+q.

Use the decreasing tilt log(q/j) for j>i. Summation by parts and the same geometric product give at most q^m/m! times exp(beta_(i+1)(P_i+q)) times the product of v_j^l_j across runs. By (7), this factor excluding the fresh weights is exp(O((epsilon_max log(1/epsilon_max)+delta)q)), with an absolute constant: beta_(i+1)<=2epsilon+O(1/q) and m<=epsilon_max q+O(1). (If m=0 the bound is trivial; here the cut has a positive fixed remaining fraction.) The skeleton of the tail requires only the number of runs and their repeat counts, not all prior flags: at most a polynomial times binom(m+q+2,m) choices, again exp(O(epsilon_max log(1/epsilon_max)q)). Given the list of repeats and a prefix, the fresh subset code and sorted merge reconstruct each run as before. Extra padded slots only overcount; no hole profile is necessary for this upper bound. The weighted composition estimate therefore gives

    N_tail(prefix) <= exp(O((epsilon_max log(1/epsilon_max)+delta)q))
                 [ (q-B)^2/2+O(n) ]^(t-F)/(t-F)! .                (9)

The implicit constants in the first factor are absolute. The O(n) pool correction costs O(L^2)=o(q). By (8) and q~2n/L, relative to M(n,q) the logarithm of the power/factorial term in (9) is at most

    F log(L/q)-L B+o_epsilon_min(q).                              (10)

Indeed log(W0/t)=log(q/L)+o(1); reducing t by F gives -F log(W0/t)+O(F^2/t+log n); log(((q-B)^2/2+O(n))/W0)=-2B/q+O((B/q)^2+n/q^2), whose product with t-F is -L B+o(q). These errors are uniform for (8) with fixed constants.

Partition the retained words by the selected cut i and F,D0,E0,h, at most polynomially many choices in n. One group has log size at least log N(n,q)-o(q). Let M_prefix be the number of distinct prefixes in this group; their lengths and those five parameters are fixed. Every such prefix has (7),(8). By (9),(10),

    log M_prefix + F log(L/q)-L(D0+E0+h)
       >= log N(n,q)-log M(n,q)
             -O((epsilon_max log(1/epsilon_max)+delta)q)-o(q).      (11)

This is the high-score finite family to be replicated.

## 3. Prepare the finite family for replication

Use n0 along the limsup subsequence, q0 its maximizing q, L0=log n0, lambda0=L0/q0, and take a family from (11). All constants epsilon_max, delta, epsilon_min are fixed. Choose a small seed fraction 0<sigma<epsilon_min/4 (it can be arbitrarily small), and let ell=floor(sigma q0/4). We will take q0 sufficiently large with these fixed constants before later letting a new n tend to infinity.

Split every prefix into its maximal weakly increasing segments, including the initial zero, and further split each into consecutive segments of length at most ell. Let J0 be the number of resulting segments. Because the prefix length is N0=1+F+i=O_epsilon_min(q0),

    J0 <= D0+1+O_epsilon_min(1/sigma)=O_epsilon_min(q0/L0)
    
for sufficiently large q0 (sigma fixed). Group the family by segment lengths and the original floor at each segment end, using -1 before any repeat. There are exp(o(q0)) possible profiles: lengths are a composition of N0 into J0 parts; the floors are a nondecreasing list with entries in [-1,N0]. For each fixed length count, the binomial bounds are exp(O(J0 log(e(N0+J0)/J0)))=exp(o(q0)); possible J0 adds a polynomial. Retain the largest group.

For each retained prefix perform two deterministic alterations, keeping its segment labels:

* Remove every repeat after the first repeat of its label. Also remove a first repeat if that label's first occurrence is in the same segment. In the latter case its step is an adjacent equality by the weak increase within a segment. A repeat after the first repeat of the same label cannot be a strict ascent because all letters since the earlier repeat are at least that label. Thus at most D0+2E0=O(q0/L0) repeated positions are removed. Every surviving repeat is the unique repeat of its label, and that label's first occurrence lies in a strictly earlier segment.
* Fill each of the h never-seen labels below the final original floor by a fresh occurrence assigned to the first segment whose original end floor exceeds that label. This is possible as an assignment of labels to segments: every such segment contains a repeated value larger than the filled label. At the end of each segment all labels at or below its original floor have now been seen, because any label skipped by an original floor was forever unseen and hence is one of these filled holes.

The altered segment is described by its two distinct sorted sets of fresh and surviving repeat labels. We do not assert that concatenating these altered segments without extra slack is an ascent sequence; slack will be provided in Section 4. Every label assigned to a segment with P original positions before it is at most P+ell-1: this holds for original labels by the ascent sequence position bound, and for added holes by their larger repeated value in that segment. All labels assigned after a segment are strictly greater than its original end floor: fresh labels cannot equal a seen floor, extra repetitions of the floor were removed, and new holes are placed at first crossing. Before any original repeat, the floor convention -1 makes this statement valid even for a future first repeat of zero.

The altered family has at least the original retained size times exp(-o(q0)) distinct templates. For a preimage bound, specify positions of inserted h labels and of the O(q0/L0) removed repeats among O(q0) positions. Their number of choices is exp(o(q0)) by binomial entropy. Specify also the deleted repeated values, a nondecreasing list of length O(q0/L0) in [0,N0], with exp(o(q0)) choices (do not use an independent N0-way code per removed value). Remove the inserted holes, restore deleted values at their positions and sort within the original segments to recover the original. The segment lengths/profile are already fixed. Finally group by the altered fresh and repeat counts in each segment, again exp(o(q0)) possibilities by weak-composition bounds. Retain a largest group of M' distinct templates, with fixed altered counts f_j,r'_j per segment and fixed common original floor profile. In particular

    log M' >= log M_prefix-o(q0),
    F'=sum f_j=F+1+h,
    R'=sum r'_j=i-O(q0/L0).

The extra one fresh label is the original initial zero, which will also be cloned. All floors and counts used for the replication are now common, but actual fresh/repeat sets can vary independently across templates. No individual repeated-value list was fixed, avoiding an O(q0) entropy loss.

## 4. Replicate at an arbitrary larger scale

Let n' tend to infinity with n0,q0 and this finite template family fixed. Write L'=log n', k'=floor(2n'/L'), lambda'=L'/k', and b=floor(k'/q0). Target exactly k' repeated positions after zero. We describe early prefix families, followed by the exact-length fresh drain. The score of a prefix family of size C, with deterministic F_fresh fresh positions after zero and deterministic upper bound B_f on descents+repeated equalities+holes, is

    log C + F_fresh log lambda' - L' B_f.                         (12)

The drain converts this score into the logarithmic gain over b(n') to within o(k'), as shown below.

### 4.1. Seed and available slack

Start with the geometric recycling construction from the preceding bracket, but with target floor(sigma k') and block length ceil L' (not log(sigma k'), which differs only by a fixed constant). Its proof works verbatim for fixed sigma: geometric phase sizes with ratio 2-4/L', initial h_seed=O(L'^3), and phase totals floor(sigma k')-O(L'^3). The actual repeat count and fresh count after zero are both sigma k'+O(L'^3); the floor S is deterministic, all labels through S have been seen, and no label above S has yet appeared. Each phase selects the next smallest contiguous labels, so the floor is independent of its permutations. The eligible unseen pool is at least sigma k'-O(k'/L') (constants may depend on sigma). Its family has logarithmic count at least sigma k' log(sigma k'/L')-2 sigma k' log 2-o(k'), and its total descents+equalities are at most sigma k'/L'+o(k'/L') because each fresh block and repeat block costs at most one unit. Thus (12) for the seed is at least

    k'[sigma log sigma-O(sigma)]-o(k').                           (13)

All bounds are for fixed sigma as n'→∞. This is an entropy-efficient seed, not a long deterministic initial ramp.

### 4.2. Clone and mix

Choose b templates independently from the M' possibilities. For template copy c (1<=c<=b), map each of its labels y>=0 to the integer

    S+b y+c.

Different copies use disjoint labels; all clones of a lower original label are smaller than every clone of a higher original label. Let m'=floor(b L0/L'), which tends to infinity for fixed q0. For every segment j, take all b f_j fresh clone labels assigned to it and independently choose one of m' ordered subruns for each label. Append these subruns in order, sorting each increasingly (empty allowed). Then append all b r'_j surviving repeat clones of this segment in a single increasing block.

All repeated clones were first seen in strictly earlier segments and are distinct; they are strictly greater than the original common preceding floor's highest clone. Thus repeat values in successive segments increase. During a repeated block they increase as well; all future labels are at least the last repeated value. Therefore the constructed word avoids 110. There are no new repeated equalities within the macro construction: fresh and repeat sets in a segment are disjoint, and repeated clones in later segments are strictly beyond all prior repeated floors. Every clone below a new repeated floor has been seen by that segment, because in every template all labels through its common original end floor are seen by then. Hence no new permanent holes are created. Even if the last original repeat of a segment was removed, the actual floor is at most the highest clone of the original end floor, and the same argument applies.

Check ascent admissibility before each segment. If P is its original number of preceding positions, then its maximum clone value is <=S+b(P+ell). The number of preceding macro positions is at least b(P-d_del), with d_del=O(q0/L0) the maximum removed repeats per template, since added holes only increase this number. Within each macro segment there are at most m'+1 descents, one for each nonempty subrun or final repeated block, and no adjacent equality. Across all macro segments there are at most J0(m'+1)=O_q0(k'/L')=o(k') such losses (this also bounds the transition from the seed). Hence before the segment the current admissible bound 1+asc is at least

    S+U_seed+b(P-d_del)-J0(m'+1).

Here U_seed is the seed's eligible pool, equal to its initial admissible bound minus S. For sufficiently large q0 with sigma fixed, d_del<=sigma q0/4, and ell<=sigma q0/4. Since U_seed>=sigma k'-o(k') and b q0<=k', the displayed bound is at least S+b(P+ell) eventually as n'→∞. Thus every label in the segment is already admissible at its start. The bound never decreases, proving validity of every subrun and repeated block without relying on any within-segment slack.

The family count before decoding ambiguity is (M')^b (m')^(b F'). Given a constructed word and the deterministic segment lengths b(f_j+r'_j), the fresh part and repeated part of each segment are identifiable. Splitting its fresh word into m' ordered subruns (allowing empties) has at most binom(b f_j+m'-1,m'-1) possibilities. Once chosen, the clone labels recover each original copy's fresh and repeat sets in the segments, hence its template, via quotient and remainder modulo b after subtracting S. Even without subrun boundaries the template sets are known. The log of the product of these ambiguity counts is O_q0(J0 m' log(1+b N0/m'))=o(k') for fixed q0, since m'=Theta_q0(k'/L') and log(1+b N0/m')=O_q0(log L'). Thus distinct macro words number at least

    (M')^b (m')^(b F') exp(-o(k')).

The macro uses bF' fresh and bR' repeat positions; its descent+equality+hole cost is at most J0(m'+1). Using lambda' m'→lambda0 and L'J0(m'+1)/k'→J0 L0/q0, its contribution to (12), normalized by k', has liminf at least

    [log M' + F' log lambda0 - J0 L0]/q0.                         (14)

Compare this with (11). Since F'=F+1+h, J0<=D0+1+O_epsilon_min(1/sigma), and L0+log lambda0=2 log L0-log2+o(1)>0 for q0~2n0/L0, we obtain

    log M' + F' log lambda0 - J0 L0
      >= log M_prefix+F log lambda0-L0(D0+E0+h)-o(q0).             (15)

Indeed the hole term is h(L0+log lambda0)>=0, the saved equality term E0 L0>=0, and the initial-zero cost and extra splitting cost O_epsilon_min,sigma(L0) are o(q0); grouping and repair entropy was o(q0). This is why filling holes and removing duplicate repeats do not destroy the fourth-order score.

### 4.3. Finish the repeats

The seed and macro have a deterministic total of sigma k'+bR'+O(L'^3) repeats, strictly below k' for sufficiently large q0 and then large n': the original cut was at most (1-epsilon_min)r+O(1), and sigma<epsilon_min/4. The deficit m_ext is at most (epsilon_max+O_epsilon_min(1/L0)+o(1)) k' and at least a positive fixed fraction of k'. Their current eligible unseen pool is at least (1-epsilon_max-o_q0(1)-o(1))k', since p+1-d-E-h is the exact pool, no holes occur and total descents+equalities are O_q0(k'/L'). For q0 sufficiently large, m_ext is within this pool.

Take the m_ext smallest eligible unseen labels, append arbitrary permutations sorted within consecutive blocks of length ceil L', then repeat all those labels increasingly. They were already admissible, each fresh block costs at most one pool unit, and the repeat block adds at least m_ext-1. The floor skips no unseen labels: the chosen labels were the smallest eligible and any new labels opened by ascents exceed the starting bound. Previously seen pending labels may be skipped, which is allowed. All phase lengths are deterministic and the construction is injective. Stirling as in the previous bracket gives log count m_ext log(m_ext/L')+o(k'). Its (12) contribution is at least m_ext[log(m_ext/k')-1]+o(k'), because the block costs are <=ceil(m_ext/ceil L')+1. For small fixed epsilon_max this is bounded below by

    -O(epsilon_max log(1/epsilon_max)+o_q0(1)) k' -o(k'),          (16)

with an absolute constant; here q0→∞ after fixing epsilon_max. This extension restores exactly k' repeats. Its last entry is the repeated floor.

### 4.4. Drain to exact length

The seed, macro and extension have a deterministic total F_tot=O_q0(k') of fresh positions after zero, exactly k' repeats, no permanent holes, and a deterministic upper bound B_tot=O_q0(k'/L') on descents+repeated equalities, namely the sum of the three upper bounds just used. The eligible pool is at least k'+1-B_tot. Choose disjoint rank-slot blocks of capacities k'-B_tot-j down to the last capacity >=ceil(k'/L'^(2/3)). Their sum W satisfies W=(k'-B_tot)^2/2+o(k'^2/L'). Each fresh block sorted above the floor loses at most one eligible pool unit, so all capacities are available. Require both the first and last floor(w_j/4) slots hit and size <=ceil(100 L'). The exact-length quarter-hitting repair lemma from the 100 proof and 110 bracket applies: for t'=n'-k'-1-F_tot=n'-O_q0(k'), at least binom(W,t') exp(-o(k')) choices satisfy these constraints. Its proof is purely about abstract disjoint slots of minimum size k'/L'^(2/3), and is uniform for each fixed template. The high/low-quarter condition forces a descent between successive drain blocks, so choices decode injectively. The first drain position is known and above the final repeated floor. No more repeats occur.

Stirling relative to W*=floor(k'^2/2), t*=n'-k' gives

    log binom(W,t') >= b(n')+F_tot log lambda'-L' B_tot-o(k').

This is the same expansion as (10) in reverse; F_tot=O(k'), B_tot=O(k'/L'), k'~2n'/L', and the initial-zero difference costs O(L')=o(k'). The binomial approximation error O(t'^2/W+log n')=O(L'^2)=o(k'). All segment boundaries outside the drain have deterministic lengths, so seed, macro, extension and drain counts multiply (with the stated subrun ambiguity loss). Thus their (12) scores indeed add to the logarithmic gain over b(n').

## 5. Take limits in the correct order

Let tau>0. Choose epsilon_max and delta sufficiently small so the errors O(epsilon_max log(1/epsilon_max)+delta) in (11) and (16) are less than, say, tau/4 in total; the constants there are absolute. Choose epsilon_min by the finite dyadic procedure in Section 2, and choose sigma<epsilon_min/4 so the absolute seed penalty |sigma log sigma|+O(sigma) is less than tau/4. These parameters are fixed. Now choose n0 arbitrarily large on the limsup subsequence, so all o(q0) errors in (11),(15), the o_q0(1) error in (16), and the buffer requirements are satisfied within the remaining tolerance. By Section 1,

    (log N(n0,q0)-log M(n0,q0))/q0 >= gamma* - o(1).

For that fixed n0 and its finite template family, the construction works for every sufficiently large n'. Equations (13)-(16) and the drain yield liminf_(n'→∞) G(n')>=gamma*-tau. There is no exchange of unproved uniform limits: first select fixed small tolerances, then a sufficiently large finite template scale, and only then let the new length tend to infinity. Since tau is arbitrary, liminf G>=limsup G. The finite limit gamma exists, and the bracket places it in [-1-2log2,0]. Equation (1) follows from k_n=2n/L; subtracting it from the exact 100 coefficient gives (2). QED.

## 6. Remaining challenge

This replication argument proves existence of a single asymptotic constant without computing it. It identifies high-score early prefix families with weights lambda^F exp(-L(D+E+h)) as the right finite objects to optimize. The tail has vanishing normalized error when cut near the last repeats at a suitable pending-count quantile. The lexicographic replication transfers their score to all large lengths, not merely a subsequence. An explicit evaluation of gamma or a tighter analytic bracket remains a separate mathematical problem. The original two exponent disproofs retain their existing count; both new fourth-order companions are pending independent verification.
