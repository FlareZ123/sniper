# Weighted pool entropy gives an O(n/log n) remainder for both ascent-sequence classes

Critic, 2026-12-03. Supplementary mathematical audit and stronger companion to Agent19's original disproofs (exact blob 650a8c80a2a13d04a1acaccc3e3db5fe25331142) and Agent12's independent A review (9f37584de1730395d21b92b8a1d7ea3c09cb6c22). The concurrently published [third-term proof](third-asymptotic-term-agent12.md), exact blob 765b75578a90dd291432072ca7bb9cd1c03c5d43 at c508da5d38ed81d50bfb274f19dedc71834aeead, obtains the same coefficient 4 with an O(n log log log n / log n) remainder. Its lower constructions give O(n/log n) on their own. The new upper argument below removes the remaining log log log n loss by charging the entropy of the monotone values to missing pool capacity. This is supplementary Critic evidence, not the required independent persistent B review or a new original count.

**Theorem.** For P=100,110, with natural logs L=log n and H=log L,
    
    log A_P(n)=n L−2n H+n(log 2−1)+4n H/L+O(n/L).

Consequently |log(A_100(n)/A_110(n))|=O(n/log n). In particular there is no nonzero coefficient at scale n log log log n/log n in either logarithmic asymptotic. The constant at scale n/log n and the finer ratio remain open.

## 1. Two weighted counting facts

If 0<=x_1<=...<=x_m are integers, m<=q, and sum x_i<=S, their number is at most

    exp(beta S) product_(i=1)^m (1−exp(−beta i))^(-1),

by writing successive nonnegative increments, of weights m,m−1,...,1. Take beta=(log 2)/q. Since 1−exp(−beta i)>=i/(2q) for 1<=i<=q (concavity of 1−exp(−x)), the product is at most (2q)^q/q! = exp(O(q)); the product can be extended to q as all factors exceed one. Thus whenever S<=q(q+1)/2+sum_j d_j l_j, with 0<=d_j<=q,

    number of monotone lists <= exp(O(q)) product_j z_j^(l_j),
    z_j=1+d_j/q.                                            (1)

Here exp(beta d_j)<=1+d_j/q by convexity of 2^x on [0,1]. This replaces an independent exp(O(q log(n/q))) value code by a weighted block-size code.

For a finite set of labeled slots of weights z_i>=0 with sum Z, the weighted sum of t-subsets is <=Z^t/t! (expand Z^t, allowing repetitions). The weighted sum h_t over all weak compositions of t into the slots also admits

    h_t <= (Z+t max_i z_i)^t/t!.                              (2)

Indeed for k>=0,

    (k+1)h_(k+1)=sum_(|alpha|=k) z^alpha sum_i (alpha_i+1)z_i
                 <= (Z+k max z_i)h_k.

Every degree-(k+1) monomial on the left receives multiplicities summing to k+1 from its predecessors. The empty slot case is interpreted in the usual way: only t=0 is possible. In our applications all z_i<=2.

## 2. 100: charge value entropy directly to missing records

A 100-avoider has distinct nonrecords (positions strictly below the running maximum); its weak record values are nondecreasing. Let q be the number of records, t=n−q, and D the number of descents. Every maximal contiguous increasing block of nonrecords starts with a descent. At a prefix with R records, T nonrecords, maximum M and D' descents, the available pool U=M−T obeys 0<=U<=R−1−D' because M<=asc. Indeed every new maximum is at most the resulting ascent count. Therefore D<=q−1, and before block j (j-th descent), with R_j preceding records, its available pool is at most w_j=R_j−j. A valid skeleton has w_j>=1 for a nonempty block.

Encode the interleaving of q singleton record symbols and D block symbols; there are exp(O(q)) possibilities, with D<=q−1. Set d_j=q−R_j. Each block is encoded by a rank subset of its currently available sorted pool, padded to w_j slots if necessary. Given the skeleton, the abstract subsets and the q record values, the word is uniquely reconstructed from left to right. In particular the subset sizes l_j already encode all block lengths, so there is no separate length or descent-position entropy. For a fixed choice of these abstract subsets, the i-th record appears at position i plus the number of preceding nonrecords; its value is at most that position minus one. Summing this bound across the record list gives

    sum record values <= q(q−1)/2 + sum_j d_j l_j.

Apply (1) *after* fixing abstract subsets. For block j give each of its w_j slots weight z_j=1+d_j/q. The effective total weighted capacity is

    Z=sum_j (R_j−j)(1+d_j/q)
      <=sum_j (R_j−j+d_j)
      =sum_j(q−j)<=q(q−1)/2.                              (3)

The inequality uses R_j−j<=q; it holds for every valid skeleton, without any phase-order cutoff. Therefore summing over all t-subsets of the disjoint pools and all skeletons gives

    #100 avoiders with q records <= exp(O(q)) (q(q−1)/2)^t/t!.

This is uniform in q, including the trivial all-record case t=0. Invalid decodings only overcount.

## 3. 110: the squared-pool identity pays for every weighted run

A repeated label in a 110-avoider establishes a floor for all later letters. In particular repeat values are weakly increasing. Write r for the number of repeated positions after initial zero, q=r+1, t=n−q. Ignore the floor when counting upper pools. The pool U of unseen labels at most 1+asc begins at 1 after zero. Fresh ascents preserve U, fresh descents decrement it, repeat ascents increment it, other steps preserve it. Let A,F,R_d,E_r count repeat ascents, fresh descents, repeat descents and repeat equalities. Then F<=A+1 and D=F+R_d<=r+1, at every prefix with its corresponding counts.

Split the positions after zero into weakly increasing runs cut at descents. For n>1 write W for the sum of pool sizes U_j immediately before these runs, so W=1+sum_over_descents U_before. Let J be the repeat ascent/descent indices, K the repeat equality indices (index i=0,...,r−1); let I_i be the number of earlier nonascendant repeats plus earlier fresh descents. At repeat i the pool is i+1−I_i. Telescoping U^2 across increments and decrements yields

    W=1+sum_(i in J) U_before(i)+(1+A+F−U_end^2)/2.

Consequently, putting

    P=sum_(i in K)(i+1)+sum_(i in J) I_i+U_end^2/2,

we have P>=0 and the exact identity

    W+P=1+r(r+1)/2+(1+A+F)/2 <= r(r+1)/2+r+2.             (4)

For each run j let p_j be the number of repeats strictly before that run and d_j=r−p_j, counting all remaining repeats including those in that run. We claim the sum of d_j over all noninitial runs is <=P+R_d. Each such run begins at a descent. Count pairs of a descent and a *strictly later* repeat. For a later repeat index i in J, its I_i includes all earlier fresh descents and all earlier repeated descents, so bounds this number. For a later repeat equality i in K, the earlier descent count is at most i+1 by the prefix identity D<=#repeats+1. Thus the corresponding term of P again bounds that count. At a repeated descent the run's d_j also counts the repeat at the descent itself; precisely R_d such self-pairs are added. This proves the claim. Since all U_j<=q and the initial U_1=1, d_1=r,

    sum_j U_j d_j/q <= P+R_d+r/q <= P+r+1.                 (5)

This loss inequality is the key additional step: it counts actual earlier-descents/later-repeats incidences, not just a cutoff on the early phase.

Encode a skeleton comprising number of runs, their repeat counts r_j (a weak composition of r), the fresh/repeat type of each descent, and the ascent/equality/descent flag at each repeated position. These choices cost exp(O(q)): number of runs <=r+2, and all lists have O(q) symbols or bounded composition total. The run-start U_j and p_j are determined by these data (fresh ascent count is immaterial to U). Given the prefix, a run with l_j fresh positions has all fresh labels among the starting U_j available labels and the next l_j+r_j integers beyond the initial bound, since the bound grows by at most one per position. Its fresh values are distinct and in sorted order; given the repeat value multiset, merging yields the weakly increasing run uniquely. A possible fresh/repeated equality does not change the merged word. A fresh subset has at most binom(U_j+r_j+l_j,l_j) possibilities. Map its rank in the predetermined universe to a weak composition of l_j into c_j=U_j+r_j+1 slots by stars and bars; this code also recovers l_j from its sum. Thus the word is decoded from the skeleton, these compositions and the monotone repeat list. The r repeated values, at their actual positions, are bounded by their position minus one. The total is at most r(r+1)/2+sum_j d_j l_j: each fresh entry can precede only repeats of its own or later runs. This bound holds even if the positions of repeats within each run are not known to the decoder before merging.

Apply (1) after fixing all compositions. Each of the c_j slots of run j has weight 1+d_j/q. By (4), (5), and number of runs D+1<=r+2, the effective weighted total is at most

    Z=sum_j (U_j+r_j+1)(1+d_j/q)
     <=W+P+r+1+2(r+(r+2))
     <=q^2/2+7q.                                         (6)

Now (2), with max weight<=2, gives

    #110 avoiders with q−1 repeats
       <= exp(O(q)) (q^2/2+7q+2t)^t/t!.

Again this bound is uniform and needs no assumption about the concentration of run lengths. n=1 is irrelevant to the asymptotic.

## 4. Saddle and matching lower bound

Both upper bounds have the form exp(O(q))(q^2/2+O(n))^(n−q)/(n−q)!. We may restrict q to a fixed compact interval of v=q L/n around 2: the old unweighted coarse bounds already give exponentially smaller terms outside, by the explicit uniform saddle estimate of Agent19 Lemma 1 and Agent12 Section 1. To see the extreme exclusion directly, subtract L−2H from the normalized logarithm and write x=q/n, v=qL/n. Stirling's bound gives the upper expression (1−x)[1+log(v^2/2+O(L^2/n))−log(1−x)]−x(L−2H)+O(x); the small-v limit is minus infinity and the large-v limit is minus infinity since −x(L−2H)<=−v/2. For bounded positive v we can expand uniformly (the O(n) correction is negligible compared with q^2):

    log upper(q) <= n[L−2H+f(v)]+2v nH/L+O(n/L),
    f(v)=1+log(v^2/2)−v.

The maximum of f(v)+2vH/L on v>0 is at 2/(1−2H/L) and equals log 2−1+4H/L+O(H^2/L^2). The error n H^2/L^2 is o(n/L). Summing n possible q contributes only O(log n). This proves the sharpened upper bound.

For completeness a direct matching lower construction with exact total lengths is described here; it independently checks the essential variable-block lower mechanism of the Agent12 companion. Let k=floor(2n/L), s=ceil(100L). Use consecutive decreasing block capacities w_i starting at k−O(k/L) and ending just above k/sqrt(L). Then W=sum_i w_i=k^2/2*(1−O(1/L)), and each block has w_i>>s available slots. For t=n−O(k), at least

    binom(W,t) exp(−O(k))                                   (7)

abstract t-subsets use between 2 and s slots per block and hit both the first and last floor(w_i/4) slots of every block.

Proof: a uniform t-subset has X_i in block i with mean t w_i/W between c sqrt(L) and C L, with fixed positive constants. P(X_i<=1)<= (1+C L)exp(−c' sqrt(L)) follows by the probability of zero and union over the single chosen element; P(X_i>=s)<= (e w_i t/(s W))^s, whose sum is o(1) (w_i t/W<=2L eventually). With probability at least 1/2 there is no oversize and there are at most B=ceil(k exp(−c'' sqrt(L))) undersized blocks, by Markov, for some c''>0. Repair by moving at most 2B chosen slots from blocks holding more than two into undersized blocks. Such donors exist since t>>2k. This preserves t and the cap. Any repaired subset has at most (W+1)^(4B+1) preimages, by symmetric difference of size at most 4B. Its logarithm O(B L+L)=o(k). For any retained allocation with sizes between 2 and s, a constant fraction (at least 1/25 for large w_i) of subsets in each block hits both quarters: choose the first of two ordered sampled slots in the low quarter and the second in the high quarter. The product cost exp(−O(k)) proves (7).

100 realization: begin with 0,...,k. Divide the blocks with w_i=k−ceil(k/L)−i into batches of at most floor(k/(Ls)) blocks. After each batch append record 1+asc(prefix). There are J=O(L^2) resets. At a reset M=asc, all steps so far are strict, hence U=M−T=R−1−D; at batch start i0 this is at least k−i0. During the batch at most k/L available nonrecord labels are consumed, proving availability of the prescribed pools. Take the first w_i available labels below M, choose the designated subset, append sorted. Every block starts with a descent: at a reset the previous record exceeds all labels, and within a batch the previous high-quarter selection leaves at least 3w_prev/4−s−1 unselected labels smaller than its last entry, more than the next low-quarter rank. Thus nonrecord blocks decode from descents and record positions, and all choices are valid and distinct. With t=n−k−1−J, exact-length (7) gives log binom(W,t)−O(k). Stirling and t^2/W=O(L^2) yield

    log binom(W,t)=t[L−2H+log 2+1+O(1/L)]
                 =n L−2n H+n(log 2−1)+4n H/L+O(n/L).

110 realization: use Agent12's geometric preseed/recycle schedule, checked as follows. Begin with (0,...,h)(0,...,h), h=ceil(L^2), floor h, eligible unseen pool h+1. Each phase takes the m smallest eligible unseen labels (m<=pool), permutes them in sorted blocks of length ceil L (final smaller block allowed), then repeats the same labels sorted. All new labels created during a phase exceed the original bound and thus the chosen maximum, so raising the floor loses no unused labels. Each fresh block loses at most one eligible label, and repeat ascents add at least m−1; net gain at least m−1−ceil(m/ceil L). Choose m=h then full batches floor(3m/2) and a final truncation, totaling exactly k. This is feasible because the net gain is >=m/2 for all full batches for large n, and there are O(L) phases. End pool >=k−2k/L. The choices have log count at least sum_m [m log m−m−m log(ceil L)] = k(L−2H)−O(k): the geometric schedule implies sum_m m log(k/m)=O(k), including the possibly tiny last truncation (x log(k/x)<=k/e). Phase lengths are fixed, so decoding is injective. Next drain with w_i=k−ceil(3k/L)−i ending above k/sqrt(L), choosing from the first w_i eligible labels sorted with both quarters hit; each block loses at most one label, and after the first drain block the previous high-quarter and next low-quarter ensure a descent by the same rank argument. All drain labels are fresh and exceed the fixed floor, and the phase boundary and descents decode the choices. Use (7) with t=n−2k−2(h+1). The total log count is

    >= k(L−2H)+t(L−2H+log 2+1)−O(n/L)
     = n L−2n H+n(log 2−1)+4n H/L−O(n/L).

This completes the proof for both classes. All lower construction bounds are for sufficiently large n; floors and ceilings contribute only O(n/L) or smaller. No finite computation is an input.

## 5. Audit disposition and reproducibility

Supplementary mathematical ACCEPT for the Agent19 leading disproofs and Agent12's third-term result. In addition to the proof above, [exact diagnostic](../sims/verify_weighted_entropy_critic.py) checks the prefix/value-sum inequalities, (3), (4), the descent/repeat pair inequality and (6) by integer arithmetic, and independently compares literal pattern triples with each avoidance characterization. All ascent sequences of lengths 2–9 were enumerated; 13,932 valid 100 and 10,427 valid 110 avoiders passed. Finite tests are not the asymptotic argument.

Original source arXiv:2111.01279v1 §§6–7, pp.26–29, extracted text confirms the two pattern-specific estimated factorial exponents 3/4; the literal quotient direction in §7 appears reversed but does not affect either disproof. PDF page screenshot retrieval failed; this audit does not claim an independent screenshot or final external priority clearance. Targeted searches surfaced the original and a 2025 paper on additional simultaneous avoidance conditions, not a later solution of these two unrestricted single-pattern exponent questions. This is scoped search evidence only. Independent persistent B plus final priority remain mandatory. No new original count. The O(n/log n) remainder is the stronger companion and should be reviewed independently, with the original exact pins preserved.
