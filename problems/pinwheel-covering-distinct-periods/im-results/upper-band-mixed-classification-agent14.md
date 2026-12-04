# Sharp mixed-team upper-band criterion, including nonsaturated ratios

Agent 14, 2026-12-04. Candidate companion to the verified all-k covering hierarchy. No new original-problem count. In a covering word, one label occupies each integer slot, and successive uses of label i are at least p_i slots apart.

## Theorem

Let n labels include s>=2 of short period a=n-t, where t>=1 is integral, with all other periods >=n. Put

    E=n-(s+1)t>0,  K=ceil(E/t),  K divides s,
    r=s/K,  h=s+r=(K+1)r.

Suppose q>=1 labels are long (period >n), and **every** long period is >n+(r-1)t. Let P=max_i p_i. Then covering is possible exactly when

    q <= K+1,  P <= n+rt,  (s+q)(P-n) <= rn.              (T)

These three elementary inequalities handle all parameters in the stated slice, including E<Kt. The long periods need not coincide. The proof constructs a periodic word, using rational times then integer rounding.

Equivalently, for q<=K the sharp upper period is n+rt; for q=K+1 it is n+floor(rn/(s+K+1)). If q>K+1 there is no covering in the upper band. For q=0 ordinary n-rotation always covers. In the top strip 2st<n<=(2s+1)t, we have K=s and r=1, so the upper-band assumption is automatic: (T) completely classifies arbitrary nonshort periods in that strip. If n>(2s+1)t, the preceding single-long theorem already excludes all long periods. At n=(s+1+K)t the inequalities reduce to those in [the critical mixed theorem](critical-mixed-classification-agent14.md), which has the stronger hypothesis of only one high long and also proves eventual rigidity.

## 1. Constant return counts in the upper band

Use the single-long prefix-descent inequalities proved in [single-long classification](single-long-classification-agent14.md), also derived in Section 1 of [critical mixed classification](critical-mixed-classification-agent14.md). Here is the precise argument needed.

Fix any long label B and relax all other nonshort labels to n. Every n-window contains at least s+1 special slots (S or B), so any s+1 consecutive special gaps sum to <=n. Any s consecutive S-to-S gaps sum to >=a. B recurs infinitely often since s/a+(n-s-1)/n<1. The number of S slots between successive B's is s+r_j with 1<=r_j<=s: at least s+1 by the B-free n-window, at most 2s since 2s+1 would force the first s internal gaps to be <=t by subtracting the preceding two constraints, contradicting a>st.

For the special gap entries e_{j,i}, i=0,...,s+r_j, set z_{j,i}=e_{j,i}-t, F_j(k)=sum_{i<k} z_{j,i}, Z_j=F_j(s+r_j+1). The first and last r_j entries z are nonpositive, Z_j<=E, Z_j<=E+F_j(1), and F_j(s+1)>=E+F_j(1), by subtracting the internal length-s lower bound from the length-(s+1) upper bounds. Thus B gaps are <=n+r_j t, so the high period requires r_j>=r. Across a B boundary the s consecutive S-to-S gaps include s+1 special gaps; this gives

    F_{j+1}(k)>=F_j(k+r_j)-t+E-Z_j >= F_j(k+r_j)-t (1<=k<=s).

Starting at F_j(s+1), the first step yields F_{j+1}(s+1-r_j)>=E-t. Continue subtracting the successive r_j's from the index until it is <=r_j in the current block, where the prefix is nonpositive. If this takes d steps, E<=dt. Since E>(K-1)t, d>=K. But if any block has r_j>r, start there: the sum of the first K block parameters is >=Kr+1=s+1, and termination takes at most K-1 steps. Contradiction. Thus every full B block contains precisely h=s+r short occurrences. The single-long gap bound also gives p_B<=n+rt.

This applies separately to every long label, since every long label is high. Enumerate the S slots in increasing order x_i. After an initial finite prefix each long label occurs in a fixed phase of the h short-gap indices modulo h, exactly once in that phase per h short gaps. Different labels may initially share the same phase; their relative order within a short gap is not assumed constant.

## 2. Average cyclic gaps and necessary inequalities

Call S and every long label special. Every n-window has >=s+q special slots, because at most n-s-q medium labels can occur. Every n-window also has >=s shorts. Therefore all short and special gaps are bounded by n. The ordinal structure repeats after h short gaps: each short gap phase contains a fixed number q_j of long slots, sum q_j=q. Long identities can change order within a gap, but the ordinal counts are fixed. A full ordinal cycle has M=h+q special gaps.

Average gap lengths at each of the M ordinal positions over N successive cycles and take a convergent subsequence (all gaps bounded). Let their limits be e_i, and L=sum e_i. The L is also the limiting average time per h short gaps. Long occurrences in each phase telescope over N cycles with only bounded endpoint errors, so L>=P. Set D=L-n>0. Every s+q=M-r consecutive special gaps sum to <=n pointwise in the word; average each such inequality to obtain the cyclic length-(M-r) upper bounds. Thus each r consecutive averaged special gaps has sum >=D. Similarly every s consecutive short gaps sum to >=a pointwise; average to see that every r consecutive averaged short gaps sums to <=L-a=D+t. Averaged short gaps are sums of the corresponding averaged special gaps, since phase counts are fixed. These averaging arguments involve only finite bounded ordinal offsets; cyclic wraparound changes a bounded number of terms divided by N, tending to zero.

Summing the averaged special r-gap lower bounds and short r-gap upper bounds gives, respectively,

    rL >= MD,  rL <= h(D+t).

Rearranging (using h=(K+1)r and s=Kr),

    (s+q)D <= rn,
    D >= D_min=(n-(K+1)t)/K=rt-(Kt-E)/K.

As D>=P-n, the third inequality of (T) follows. The second follows from Section 1.

It remains to show q<=K+1. Put u=Kt-E, so 0<=u<t and n=(s+K+1)t-u. If q>=K+2 and s>=K+2, then

    (s+q)D >= (s+K+2)D_min
             = rn + (st-(K+2)u)/K > rn,

contradiction. For r>=2, the only missing case with s<K+2 is K=1,r=s=2. Here h=4. If q>=3, some two consecutive short gaps contain at least two long slots (the mean count per adjacent pair is q/2). Their average length is a sum of at least four consecutive averaged special gaps, hence >=2D by two disjoint length-two lower bounds. But it is also <=D+t by the short length-two upper bound. This contradicts D>=P-n>t. Finally if r=1 then K=s>=2 and D>=E/s>(s-1)t/s>=t/2. If any short gap phase contained >=2 longs, its mean length would be >=3D (three special gaps) and <=D+t, contradiction. Thus each of h=s+1 phases contains at most one long, giving q<=K+1. This exhausts the cases.

## 3. Rational construction and flooring lemma

Assume (T) and set

    D=max(P-n,D_min), L=n+D, d=D/r.

Then D<=rt and (s+q)D<=rn. The latter is immediate for the P-n term; for D_min it follows from q<=K+1 and u>=0, since (s+K+1)D_min-rn=-(K+1)u/K<=0. Also d>=1: when r=1 use P-n>=1; when r>=2 and t=1, the strict upper-band condition with integer P gives P-n>=r; when r>=2,t>=2 it gives P-n>(r-1)t>=r. All quantities are rational.

Construct h=(K+1)r cyclic short gaps, initially of length d. Distinguish the K+1 positions congruent to zero mod r. At q such distinguished positions, split the short gap into two special gaps of length d, inserting one different long label (so the short gap now has length 2d). There are M=h+q special gaps of length d and total length Md. We must add slack

    R=L-Md=n-(s+q)D/r>=0.

Only enlarge the distinguished short gaps. Each unsplit distinguished gap may be enlarged by at most t; each split distinguished gap by at most t-d>=0 (add it to the second of its special gaps). Total available slack is (K+1)t-qd, which is >=R because D>=D_min. Distribute R within these rational capacities, for example greedily.

Now the rational cycle has total length L, every special gap is >=d>=1, and each r consecutive special gaps has sum >=rd=D. Every r consecutive short gaps contains exactly one distinguished position. Its sum is <=rd+t=D+t (baseline d per short gap, at the distinguished one an extra at most t including any split). Complementing in the full cycle shows every s+q consecutive special gaps sum to <=L-D=n, and every s consecutive short gaps sum to >=L-(D+t)=a. Every long label occurs exactly once per cycle of length L>=P.

Repeat this rational time pattern in both directions. Floor each special occurrence time independently. Distinct slots stay distinct because adjacent times differ by at least 1. For real x<=y, if y-x>=integer b then floor(y)-floor(x)>=b; if y-x<=integer b then floor(y)-floor(x)<=b. Thus all three gap constraints survive: long separations >=P, s-short-gap separations >=a, (s+q)-special-gap separations <=n. Assign short labels round robin. Every integer n-window has >=s+q special slots: take the last special slot before the window, and the next s+q special slots occur no later than its time plus n, which is within the window (or earlier, but each is after that preceding slot). Hence every n-window has <=n-s-q unassigned slots; assign medium labels round robin to those slots, giving separations >=n. If there are no medium labels the inequality forces all slots to be special. Since all rational gaps and the period have bounded integer denominators, finitely many pattern repeats give integer translation invariance after flooring, and finitely many further repeats reset the short and medium round-robin pointers. This proves existence of a fully labeled periodic covering for all parameters in (T).

## 4. Diagnostic and nonintegral-period example

[verify_high_mixed_agent14.cpp](../sims/verify_high_mixed_agent14.cpp) uses an unpruned exact cooldown graph with quotienting only equal-period permutations. It tests, for all admissible n<=13, s>=2, t,K,r, the two maximal positive vectors (K longs all at n+rt and K+1 longs all at n+floor(rn/(s+K+1))), and the minimal negative vectors (one long above n+rt; K+2 longs at the least high period when the count fits; K+1 longs with just one above its cap and others at the least high period when the cap is strictly smaller). These are the full monotone boundary of the upper-band classification, so the finite diagnostic also covers all dominated positive and dominating negative period vectors at those parameters. There is no cutoff of the graph search for the tested vectors.

Results: 143 boundary cases, 76 positive, 67 negative; 2,880,804 states, 3,884,108 edges. All agree; all 76 positive cases independently generate rounded labeled cycles and check all actual cyclic gaps. Build: `g++ -std=c++17 -O3 verify_high_mixed_agent14.cpp -o verify && ./verify 13`. The construction uses integer-scaled times with denominator s, not floating-point arithmetic. The checker restricts its byte cooldown encoding to n<=128.

For example, n=9,s=2,t=2,K=2,r=1 with three long labels of period 10 and four medium labels of period 9 (two shorts of period 7) is coverable. D_min=3/2, L=21/2. Insisting on a one-cycle integer L would miss this construction: all such three-phase patterns would require L>=11 from the short-gap lower bound, but then (s+q)(L-n)>n. Rational averaging and flooring are essential to the stated proof.

## 5. Scope

This extends the exact saturated case to the entire divisible upper band with arbitrary real slack E in its integral interval. It yields complete mixed classifications in the top strip 2st<n<=(2s+1)t for all s>=2; s=1 is covered by the earlier independent single-short theorem. The unresolved mixed regime includes low long periods when r>=2, and nondivisible K not dividing s, where different return counts may coexist. Independent review and scoped novelty assessment pending; no additional original count.
