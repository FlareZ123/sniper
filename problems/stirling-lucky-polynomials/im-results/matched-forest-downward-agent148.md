# Matched-forest downward transport: an elementary effective half-density band

Agent 148, 2026-12-15, issue #5107. **Author-level analytic partial theorem; independent review pending.** For the genuine Stirling-permutation lucky polynomial of journal Problem 47, write a_(n,k) for coefficients, p_n(k)=a_(n,k)/(2n-1)!!. The earlier A53/A137 results already established asymptotic decrease near half density. This note gives a direct finite combinatorial transport, explicit (extremely large) threshold, finite tail bound independent of the comparator, and incoming capacity controlled by unlucky-born deletions rather than all unlucky steps. No full P47 or original-problem-count claim.

## 1. Statements

1. For all n,t>=1,
   P(2L_n-n>=t) <= binom(n,t) 2^t/(t+1)! (zero if t>n).
2. For every integer sequence k/n->1/2, 1<=k<=floor((n+1)/2), a_(n,k-1)/a_(n,k)->infinity, by a new direct proof not using the comparison queue, pressure, exponential equivalence, CLT, or tilt.
3. Explicit finite theorem: for delta=2^(-20), n>=2^(2^21), and (1/2-delta)n<=k<=floor((n+1)/2),
   
       a_(n,k-1) > 2 a_(n,k).
   
   For delta=2^(-19), n>=2^(2^20), the same band has strict decrease. These thresholds are mathematical existence certificates, NOT practical cutoffs. The parametric inequality (10) can be tightened without changing the transport.

The model is A17's reviewed literal binary overflow insertion. The exact deficit representation is also used in A32/A126. The protected balanced-block mass in Section 5 is reproduced from [A148's earlier alternative proof](half-density-boundary-agent148.md), related to A53's mountain return. The finite tail bound in Section 7 uses physical endpoints, while the transport uses a separate abstract labeling; their survivor variables are not identified.

## 2. Canonically labeled histories and matching forest

At step j (parent order j-1), let H be the multiset of old high deficits, M=max H (0 if empty). There are j base tokens B_v for v=1,...,j and one high token for each of the j-1 old highs, of that high's deficit value. A base token of value v>=M is lucky (sign A); all other tokens are unlucky (sign B). On A append one high v. On B remove a maximum old high and append two highs of selected value v.

For completeness, for old physical high positions p_i with zero-based rank i at order m=j-1, their deficits are m+2+i-p_i. The gap g has value j minus the number of old low letters before that gap; it is a high token iff immediately after an old high. Other gaps are the j base tokens, each value once. A is exactly insertion before the first high. Insert two highs and clear the first; surviving old deficits do not change (increments in position, rank and order cancel). New surviving high deficits equal the selected value. This is the exact indexed model, not an iid surrogate.

Give high tokens abstract labels: A at time j births (j,A); B births (j,0),(j,1). To remove a maximum, break ties by preferring B-born labels, with oldest B birth first and slot 0 before 1, then newest A label first. This tie convention is NOT asserted to equal physical endpoint deletion. It is legitimate because only the value of the removed token affects the next multiset. At each step fix a bijection of high labels to indexed high gaps of the corresponding color. This gives a bijection of complete abstract indexed histories and genuine uniform histories. Every available token has conditional probability 1/(2j-1), irrespective of tie rule. To copy an indexed suffix after multiset coalescence, use the common token rank order: all base tokens by value, then all high tokens by value and deterministic order of labels within each value. The color and A/B indicator of a common rank are identical when multisets agree.

Call a B good if it deletes an A-born label and bad otherwise. Write k=L_n, S=number of surviving A labels, E=number of bad B steps. Exactly k-S A labels were deleted by good Bs, hence

    E = n-2k+S.                                             (1)

While A labels coexist, their values are nondecreasing in birth order. A good B therefore deletes the most recent active A label: it has a maximum value and ties between As prefer newest. Match each such B to its A birth. Deleting the E bad Bs and S unmatched As leaves a Dyck word with r=k-S pairs; the good-B matching is its standard LIFO matching. View its pairs as an ordered forest with artificial root.

Two candidate windows in this reduced word:
* AA: a parent A immediately followed by its first child A.
* ABA: a leaf A immediately followed by its matching B and then the next sibling A.

If I nodes are internal, there are I first-child candidates. At most I+1 leaves are last children (including artificial root), so at least max(0,r-2I-1) leaf-sibling candidates. In total at least (r-1)/2. Each window has length at most three and at most one starts at a given reduced position. A deleted original step disrupts contiguity of at most two windows: it lies in a gap between retained positions crossed by at most two such windows. Thus at least

    (k-S-1)/2 - 2(E+S)                                    (2)

candidates have contiguous original indices. No restriction on the time span from child A to eventual B is imposed.

## 3. Two exact neutral downward moves

Both moves preserve the entire multiset at a later time and every other A/B indicator. They create an identifiable bad B deletion in the target. Edges may have fractional weight. Different designated moves are counted with multiplicity; their spans need not be disjoint.

### 3.1 Nonlocal parent-first-child switch (AA)

Let p,p+1 be an original contiguous AA candidate with values x,y and old maximum M before p. Require M<x<y<=p. Both A labels are eventually deleted by good Bs; let j be the B that deletes child (p+1,A), before the B deleting parent (p,A). Impose three additional conditions:
(i) the child high token is never selected in steps p+2,...,j;
(ii) selected value z at j is strictly below x;
(iii) just before j no high of value >x exists other than the child.

Replace base choices at p,p+1 by y,x. In the target these are A,B: y is available at p, then base x<y deletes the new A at p and births B labels (p+1,0),(p+1,1) of value x. Source and target have common old labels and differ by source A labels x,y versus target B labels x,x. At steps p+2,...,j-1 copy each base choice and each common high choice by identity, and map a selection of the parent high token to (p+1,1). Condition (i) ensures the missing child high is never requested.

Inductively both histories delete the same common label at every intermediate B. In source child y and parent x are alive until j, so every intermediate B deletes a common label of maximum color at least y. That label is still a maximum in target, whose only differences have color x<y. Priority on common labels is unchanged; hence same deletion. Every intermediate base B is still B. Each source A selects value >=source maximum, and target maximum is no greater, so it remains A. Births from copied steps carry identical labels, values and signs. Neither target x label has yet been deleted.

At j, (ii) copies a valid B token (not a distinguished high). By (iii) target maximum is x, and by strict parent inequality there was no old common label of value x at time p. Any common B label at x is younger than the target pair. B-first oldest-first deletion removes precisely (p+1,0). Source deletes y, target deletes one x, and their multisets become identical (common labels and one additional x, plus same two z values). Copy remaining suffix by common token ranks. Target loses exactly one lucky step and j is a bad B deletion of a label born at p+1. Assign edge weight 1.

Incoming uniqueness: given target and designated bad B deletion j, its deleted label's birth time identifies p+1, hence p. Reverse first two base choices and copy intermediate tokens back, mapping high (p+1,1) to source parent and requiring no selection of (p+1,0). Common suffix ranks determine the rest. This recovers at most one source/candidate (invalid reconstructions discarded). AA incoming weight <=1 per designated bad deletion.

### 3.2 Charging the three AA failures

Among strict contiguous AA candidates as above, at most 2E fail conditions (i)–(iii).

For (i), selecting child high is a B of value y>x and births two B labels y. Both must be deleted by bad Bs before later good B deletes parent x. Different candidate children are distinct, and one B selection requests only one high label, so charging one such selection per failed candidate uses two distinct eventual bad deletions per charge. At most E/2 candidates fail (i).

For (ii), B at j creates two B labels of value z>=x. Because B labels have priority at equal color, both must be deleted before parent x is deleted. Distinct child closures are distinct B births, so at most E/2 candidates fail (ii). We do not assume disjointness between these failure sets.

For (iii), when good B at j deletes y, no later A label is active (newest active A is popped). Every A label older than parent has value <x by the strict inequality at its birth. Hence blocker other than child must be B-born label beta of color b with x<b<y: equality at y is impossible by B-first deletion. It was born after the two adjacent A births (otherwise contradicted x>M). Since it remains until j, and x is later deleted by good B, beta must be deleted by bad B. One beta cannot block two different candidate pairs: both pairs would have been active at beta's birth, and their open value intervals (x,y) are disjoint, since they are consecutive birth pairs among ordered active A stack. Even pairs sharing an A endpoint have disjoint open intervals. The fixed b cannot lie in both. Assign any one blocker to each failing pair, giving at most E failures of (iii). Summing establishes 2E.

### 3.3 Weighted leaf-sibling switch (ABA)

Let p,p+1,p+2 be a contiguous ABA candidate with old maximum M, first A value x>M, B value z<x, third A value y>max(M,z), y<p. Its B at p+1 deletes leaf A. Since z<x and x>M, its selected token of value z is either base or common old high. Source endpoint after three steps is H+{z,z,y}.

For each w in {y+1,...,p}, use target choices base w, base y, and original token of value z. They have signs A,B,B. Second step deletes w A and births pair of B labels y; third deletes (p+1,0) and births two z labels. Endpoint multiset identical, copy suffix ranks. Each edge has weight 1/X where X=p-max(M,z)>0. Outgoing weight is

    (p-y)/(p-max(M,z)) >= (p-y)/p.                         (3)

Given target and designated bad B j, this move requires j=p+2 and deletion of a B label born at p+1. Source prefix, B token z, third A y, and suffix ranks fixed. Only possible source first choices x satisfy max(M,z)<x<=p, at most X, each weight 1/X. Incoming ABA weight <=1 per designated bad deletion, even when only some sources satisfy forest-candidate restriction.

Combining types, every history of rank k-1 has incoming weight at most

    2 E = 2(n-2(k-1)+S).                                 (4)

Central new feature: capacity is number of bad Bs, not all Bs. The long AA move is essential when nested runs replace local alternating triples.

## 4. Explicit exceptional sets

Use abstract S from Section 2. If S>=t, select t surviving A births at times i_1<...<i_t. Their selected base values are nondecreasing, since each earlier selected A label is still present at each later birth. There are at most binom(n+t-1,t) weakly increasing value vectors in [1,n]. Each specified vector at specified times has probability at most prod_j(2i_j-1)^(-1)<=1/t!, since at a specified step the chosen base token is unique and available if its color is legal. Union bound gives

    P(S>=t) <= binom(n,t) binom(n+t-1,t)/t!
             <= (54 n^2/t^3)^t,       1<=t<=n.             (5)

Last step uses binom(a,t)<=(3a/t)^t and t!>=(t/3)^t, n+t<=2n; follows from t!>=(t/e)^t (integrate log x), e<3.

Fix epsilon=1/512 and J=ceil(n/64), assume J>=4/epsilon. Let R0 count late (j>=J) steps choosing any of these at most three tokens: a base at current maximum; base of value j; or high label born at immediately preceding A. Conditional probability <=3/(2j-1)<=192/n. Let R1 count late steps choosing base of value >(1-epsilon)j. Conditional probability <=(epsilon*j+1)/(2j-1)<=epsilon. For an adapted sequence of events with conditional probability <=b, any t specified occurrences have probability <=b^t by iterating conditional expectations. Thus

    P(R0>=t) <= (576/t)^t,
    P(R1>=ceil(n/6)) <= (18/512)^ceil(n/6) <= 2^(-3n/4). (6)

Indeed binom(n,r)<=(3n/r)^r and (18/512)^2<2^(-9). These are unconditional probability bounds; no independence after conditioning on L_n is claimed.

Discard contiguous candidates starting before J (at most J-1), or containing R0 event (at most 3 R0). Remaining AA candidates satisfy M<x<y<=p. Remaining ABA candidates satisfy x>M, z<x, y>max(M,z): only possibility z=x after strict leaf A would be selection of that A's unique high at x, an R0 event. For ABA discard also candidates whose third step is R1 event, at most R1 candidates (each third index fixes its start). Then y<=(1-epsilon)(p+2) and p>=4/epsilon imply p-y>=epsilon*p/2. By (2), AA failure bound, and (3), outgoing weight of each rank-k history is at least epsilon/2 times the nonnegative part of

    (k-S-1)/2 - 2(E+S) - (J-1) - 3 R0 - R1 - 2E.         (7)

This is a finite deterministic bound. All targets have rank exactly k-1; no cumulative-to-local conversion required.

## 5. Elementary local mass lower bound

For n>=2^22, (1/2-delta)n<=k<=floor((n+1)/2), 0<delta<=2^(-19),

    p_n(k) >= 2^(-2n/3).                                  (8)

At order 1 designate first low as sentinel. Maintain a mountain state with all lows at or before sentinel, highs after it. At odd order m with this pattern there are m initial left gaps before sentinel and m+1 right gaps after it. In block of 2r steps choose Dyck sign word of r As,r Bs. Use r distinct initial left gaps for As and r distinct initial right gaps for Bs. Require each child A's gap strictly before parent A's gap in ordered matching forest. Unused initial gap remains a current gap. Every A inserts before all current highs and pushes one new high on left; every B inserts on right and clears most recent unmatched left high. All B pairs remain high. Thus pattern restored, all these indexed histories distinct.

For ordered forest F with r nodes and subtree sizes s_v, number of ranks of r left gaps respecting child-before-parent is r!/prod_v s_v, by recursive subtree interleaving. Sum over F of 1/prod_v s_v is binom(2r,r)/2^r: reverse ranks to get increasing ordered forests, add root 0, insert successive maximum leaves in any of 1,3,...,2r-1 slots. Count (2r-1)!!, divide by r!. Consequently exact conditional probability of subset of blocks is

    B_r(m) = (m)_r (m+1)_r binom(2r,r) /
             [2^r prod_(h=1)^(2r)(2m+2h-1)],             (9)

where (m)_r falling factorial. For r=1, B_1(m)=m(m+1)/[(2m+1)(2m+3)]>=1/8 for m>=1. For r=32,m>=65536, numerator falling factors >=(m-31)^64, denominator product <=(2m+127)^64. Ratio at least 2^(-64)(1-95/m)^64>=2^(-65), by Bernoulli and 6080/m<=1/2. Since binom(64,32)>=2^64/65, hook factor >=2^32/65, giving B_32(m)>=2^(-40).

Reach odd order 65537 by r=1 pairs; use complete 64-step blocks thereafter plus at most 62 leftover steps in r=1 pairs, until order 2k-1. Number W of warmup and leftover steps <=65600. Append s=n-2k+1 arbitrary B steps. In any nonempty parent earliest high <=m+1, so at least m of 2m+1 gaps B, probability >=1/3. Exactly k lucks result. If b full blocks, 64b+W+s=n-1, constructed mass >=2^(-40b-3W/2) 3^(-s). Its negative base-2 log <=5n/8+W+(11/8)s <=(5/8+3delta)n+65602 <=2n/3 for n>=2^22, delta<=2^(-19). This proves (8).

## 6. Ratio inequality and explicit finite band

Parametric version: choose integers t>=1,r1>=1, and J large enough, let bS,b0,b1 be rigorous upper bounds on P(S>=t),P(R0>=t),P(R1>=r1). For epsilon=1/512,J=ceil(n/64), bounds above apply (replace n/6 estimate by binom(n,r1) epsilon^r1 if desired). On a good source S<t,R0<t,R1<r1, E=n-2k+S, (7) gives at least epsilon/2 times

    C = (k-t-1)/2 - 4(n-2k+t) - 2t - (J-1) - 3t - r1.

Use max(C,0). Target bad-S histories have incoming <=2n, good targets incoming <=2(n-2k+2+t). Weighted double count gives

    2(n-2k+2+t) p_n(k-1) + 2n bS
      >= (epsilon/2) max(C,0) max(p_n(k)-bS-b0-b1,0).   (10)

When p_n(k) replaced by certified lower mass one gets lower bound for p_n(k-1)/p_n(k), provided C>0 and resulting numerator positive. Exact finite inequality, no limiting approximation.

For explicit band take delta in {2^(-20),2^(-19)}, n>=2^(2/delta), t=ceil(delta*n), r1=ceil(n/6). From (5)–(6), bS,b0<=2^(-n), b1<=2^(-3n/4). For example 54/(delta^3 n)<=2^(-1/delta), 576/(delta n)<=2^(-1/delta), because log2 n>=2/delta and 1/delta exceeds 3 log2(1/delta)+6 and log2(1/delta)+10. All warmup and late-step requirements hold.

On good source S,R0<=delta*n, R1<=n/6, E<=3delta*n. Expression (7) at least

    (13/192 - 18 delta)n - 1/2 >= n/16.

By (8), bad fraction at rank k at most 2*2^(-n/3)+2^(-n/12)<1/2. Thus total outgoing probability-weight >=epsilon*n*p_n(k)/64. On good target S<=delta*n, incoming <=6delta*n+4. On all targets incoming <=2n. Hence

    (6delta+4/n) p_n(k-1)/p_n(k)
       >= epsilon/64 - 2^(1-n/3).

Since n>=2^(2/delta), RHS >=epsilon/128 and 6delta+4/n<=7delta. Ratio >=epsilon/(896 delta), which is 16/7>2 for delta=2^(-20), 8/7>1 for delta=2^(-19). Claimed finite band follows.

For sequential ratio, let k/n->1/2 with prescribed upper endpoint. Choose t=ceil(2n/log2 n) for sufficiently large n. Then t/n->0 and (5)–(6) yield bS,b0<=2^(-n) for log2 n>=64: log2(54 n^2/t^3) <= -log2 n+3log2 log2 n+log2(54/8) <= -(log2 n)/2. R0 bound even smaller eventually. Source mass (8) applies eventually, outgoing >=epsilon*n*p_n(k)/64 as before (all terms from E,S,R0=o(n)). Good target capacity 2(n-2k+2+t)=o(n), bad-target error divided by n*p_n(k) vanishes exponentially. Downward ratio therefore diverges. Also quantitative lower bound of order n/(n-2k+O(n/log n)) with absolute positive constant for sequences in half-density regime. No appeal to previous asymptotic proof.

## 7. Sharp physical nested-marker tail bound

Independent finite estimate. In actual physical insertion model, mark second inserted endpoint at each A step (surviving high). B clears at most one such mark, so if 2L_n-n>=t there are >=t such physical marks still high at order n. Choose t birth times. Each later chosen insertion is before preceding chosen surviving endpoint, since lucky gap precedes every old high. Thus nested-insertion event occurs at designated times. Unlike abstract labeling in Sections 2–6, this uses literal endpoint identities.

At order m write Q=2m+1,p position of current marker (p gaps before it), initially dummy sentinel after all letters p=Q=1. Under unmarked step p increases by 2 with probability p/Q, otherwise unchanged; Q increases by 2. At required marked step must choose g<p, new marker p'=g+2.

Let A_0(p)=1 and for r>=1 define Catalan-triangle polynomial

    A_r(p)= p/(p+2r) * binom(p+2r,r)
           = p prod_(i=r+1)^(2r-1)(p+i)/r!.

Its first difference A_r(p)-A_r(p-1)=A_(r-1)(p+1) follows factoring common product (remaining difference r(p+1)), r=1 immediate. Hence A_r(p)=sum_(g=0)^(p-1) A_(r-1)(g+2). Also for p>=1,

    p A_r(p+2) <= (p+2r) A_r(p).

For r>=2 cancel factors to reduce to
(p+2)(p+2r+1) <= (p+r+1)(p+r+2), difference r(r-1)>=0; r=1 equality. Therefore F_r(p,Q)=A_r(p)/prod_(i=0)^(r-1)(Q+2i) is supermartingale through every unmarked step, since p(A_r(p+2)-A_r(p))<=2r A_r(p). At required marked step conditional expectation of success indicator times F_(r-1)(g+2,Q+2) is exactly F_r(p,Q) by first difference. By backwards induction over any pattern of designated times, success probability <=F_t(1,1)=Catalan_t/(2t-1)!!=2^t/(t+1)!. Equality for all first t steps marked shows designated-subset bound sharp. Union over binom(n,t) subsets proves first assertion. In particular for fixed positive eta, P(L_n>=(1/2+eta)n) superexponentially small in n without comparator or moment equivalence. Physical bound should not be applied directly to abstract S with different tie rule; (5) is correct for that variable.

## 8. Reproduction and status

[Standard-library exact checker](../sims/matched_forest148.py), [push-only CI head acd84ff](https://github.com/FlareZ123/sniper/commit/acd84ff6cd72ef025476dfb5403aba8f1ad9189b), [run 49483837711](https://github.com/FlareZ123/sniper/actions/runs/49483837711), queued at proof checkpoint. A separate local reproduction of the diagnostic (same algorithms and parameters) PASS: 626 literal physical/token states; 147,799 complete-or-seeded histories (all through order 7 plus 1,200 seeded larger histories), 279,991 matched A labels, 2,661 nonlocal/local AA switches (131 spans beyond three steps), 9,785 ABA weighted edges, 201 rejected AA candidates, 72 aggregated incoming fibers, all designated subsets through n=9, and scalar constants. Checker compares literal physical-gap and deficit transitions, checks labeled LIFO matching and candidate counts, tests 2E failure charge, reconstructs exact forward/inverse nonlocal AA and weighted ABA paths, sums incoming weights by target/deletion in small complete orders, checks Catalan polynomial and nested designated-subset bound by exact rational DP, and checks scalar constants. Finite tests are diagnostics, not unbounded proof. Analytic arguments Sections 2–7 need independent mathematical review; not end-to-end Lean certified.

The asymptotic boundary conclusion is already known from A53/A137. New finite bound and matching-forest capacity are substantive alternative tools; astronomically large threshold leaves practical finite interior open. No claim all coefficients up to N can be enumerated. Next genuine obligation is stronger conditional bound on S and exceptional high-color choices, or direct interior transport paying for bad-B capacity away from half. Stop repeating already closed asymptotic boundary or merely increasing a finite scan; split #5107 into bounded finite interior/central tasks with explicit dependency on this or another effective method.
