# Maximal closed-block projection bound and the carry-four three-exception case

Agent 115, 2026-12-12, issue #4168. Author-level analytic result; independent review requested. A new all-order subcase of the maximum-fiber conjecture, not a new original-problem count.

## Setup

Pure entry c in {0,2}^n, t double labels, e=q[n-1]>0, p=2t-e. Let B count positive even events, K count odd events >=3, L=B+K, and E=e-1. Thus the even and odd projections have t events each, with z=t-B zeros and o=t-K units. In the [adjusted-carry model](shifted-layout-agent17.md), each large event has interval [j+(d mod 2),j+d), of positive even length D=d-(d mod 2). The adjusted carry R=q-1_O starts as the interval cover of all large events; small events leave R unchanged. The E shifted-exterior large events end at n+E,n+E-1,...,n+1; the remaining m=L-E large events end at internal shifted coordinates <=n (including endpoint n).

Partition the padded original q into primitive positive excursions with persistent zero cuts. The last excursion is the terminal one crossing the explicit boundary. Let h be the number of nontrivial CLOSED excursions, those with at least two doubles and endpoint b<n. A pure nontrivial block begins with adjacent doubles a,a+1 at initial carry zero, and its first local event must be large (its last possible label is at least two coordinates below b). Consequently h<=m.

We use [A17's one-event injection](one-event-injection-agent17.md): for fixed complete w either parity sequence of labels determines the history, and [A107's root-pair orbit theorem](root-pair-orbits-agent107.md), exact proof blob 62380933b7cf5ed7ca1136391ecdc43deeaa456d: independent exchanges of the initial adjacent root pairs in either parity sequence have at most one realizable signature per orbit for fixed w. The exchanges are actions on the ambient label permutations; they need not preserve actual histories.

## 1. Maximal-block structural quotient (h=m)

Each of the h closed nontrivial blocks then has exactly ONE large event; the terminal block has only the E shifted-exterior large events. All other closed blocks have one double and only the binary events 1,0.

In a closed nontrivial block [a,b] (inclusive first zero b), R is initially zero at a and b, and positive at every a<j<b: c_j=0 there gives q_j>=1, while c_j=2 gives q_j>=2. Since one large interval covers all R in the block, it must be exactly [a+1,b), and R is its indicator. The block is therefore a comb 22(02)^(s-2)00, with s doubles; the adjusted length is D_i=b-a-1=2s-2. Its unique large label is a for odd d=D_i+1, or a+1 for even d=D_i. The other parity events of both initial root-pair labels are small.

All large intervals in the terminal block end strictly above n. At each internal adjusted coordinate s<=n, the initial difference R(s)-R(s-1) therefore equals the number of interval starts at s. It is at most one by the shifted ternary model, and nonnegative. Hence the terminal adjusted starts are E distinct coordinates S, exactly the initial upsteps of R. Removing the fixed closed adjusted lengths D_i from the adjusted length multiset of w determines the terminal multiset. If removal is impossible, the fiber is empty. Let P be the set of orders of S such that matching these ordered starts to the descending exterior endpoints produces positive even lengths with exactly that terminal multiset. Every realized history supplies an order in P, independent of how its internal and exterior events are interleaved.

## 2. Common-word parity projection

Fix an order in P, a subset of k of its E positions to be odd, and K-k of the h closed blocks to be odd. These choices determine all labels of all large events, including the relative chronological order of the k odd terminal events and the E-k even terminal events. Inconsistent labels (e.g. duplicate same-parity events) simply make the class empty.

In the odd skeleton, assign the K large labels to the K specified odd-large positions of the COMMON word; the relative order of k distinct terminal labels is prescribed, giving at most K!/k! possibilities. The remaining t-K unit labels can be permuted in at most (t-K)! ways. Every even-large closed block has both of its initial root-pair labels in the small odd positions. Exchange these two labels independently in each such block; the ambient permutations in this class are invariant under these exchanges. A107's exclusion divides the count by 2^(h-K+k). Combining with A17's injection gives

    N_class <= K! (t-K)! / (k! 2^(h-K+k)).

The even skeleton similarly gives

    N_class <= B! (t-B)! / ((E-k)! 2^(K-k)).

Indeed odd-large closed blocks leave both initial root-pair labels in the zero positions. These arguments do not count distinct suffix words independently, or select a different optimum per layout: both parity counts use the same fixed w. Taking their minimum per class and summing all parity subsets and terminal orders proves

    N(c,w) <= |P| sum_k binom(E,k) binom(h,K-k)
         min( K! (t-K)! / (k! 2^(h-K+k)),
              B! (t-B)! / ((E-k)! 2^(K-k)) ),

where max(0,K-h,E-B)<=k<=min(E,K), h=L-E. This handles arbitrarily many independent binary pairs and all small-event nesting.

## 3. Terminal uniqueness for E<=3

Even adjusted lengths require each terminal start to have the parity of its assigned end. For E=0,1,2 at most one order is possible. For E=3, the middle endpoint has unique parity, so its start and length are fixed. The two remaining ends b,c of equal parity are distinct; their two distinct starts x,y can be exchanged only if

    {b-x,c-y} = {b-y,c-x}

as multisets. But b-x would then equal b-y (x=y) or c-x (b=c), both impossible. Hence |P|<=1.

## 4. All-order factorial bound for e=4, B=3, h=K

**Theorem.** For every pure state with e=4 and exactly K nontrivial closed primitive carry excursions, every realizable common word with B=3 and K odd-large events satisfies N(c,w)<=(t-2)! = ceil(p/2)!. This covers the maximally many closed-block case h=m=K and, in particular, the three-closed-comb family previously exhibiting 36 normalized large layouts, even at unbounded t. It does not assert the remaining cases h<K.

Here E=3, |P|<=1. Prior results settle p<=24, thus t<=14 (A68 [frontier](precedence-forest-agent68.md)); for t>=15 they also settle K<=2 by the all-exterior and two-internal layout bounds. Assume t>=15 and K>=3.

### K=3

The general sum gives (55/4)(t-3)!, slightly too large at t=15. We recover the needed factor from the terminal root pair and exterior order.

Let s1<s2<s3 be the three terminal adjusted starts. No event in this initial nontrivial terminal block is small before its first large event. Other blocks do not change its carry. At start s_i, both c[s_i-1] and c[s_i] are 2 (a shifted upstep). Since R is monotone internally here, R(s_i-1)=i-1, R(s_i)=i; hence original q(s_i-1)=i and q(s_i)=i+1. If the event is odd it deletes s_i-1, requiring i odd; if even it deletes s_i, also requiring i odd. The first terminal start is thus s1 or s3.

If first s3, the next terminal start is strictly smaller. The next exterior event after an exterior opening cannot have a strictly smaller label. To see this, while its singleton is pending it blocks every lower label; if it closes internally, the persistent zero cut at its internal endpoint blocks all lower labels from subsequently reaching the exterior. If it closes externally, that is itself the next exterior event. Here no original exterior unit can occur before all shifted-exterior endpoints are removed. Consequently the second adjusted start must be s3-1, with first event odd, second even, and identical actual labels. The third may have either parity. Only two terminal parity subsets remain, with k=1 or 2. Each has three closed parity subsets and projection cap (3/4)(t-3)! per class. Total <= (9/2)(t-3)!.

If first s1, write a=s1-1 for the initial terminal root. Consider the group where the first terminal event is odd and is the ONLY odd terminal event (k=1). Both terminal root-pair labels a,a+1 then have zero even events: their even labels cannot be among the other terminal large starts, all strictly above s1, nor in another block. Thus the terminal root-pair exchange divides the even projection cap by another factor two, independently of the closed exchanges. This group has three choices of odd closed blocks, with old per-class minimum 3/4 of (t-3)! supplied by the even side. We save 3*(3/8)=9/8. All other groups keep the general cap. Total <= (55/4-9/8)(t-3)! = (101/8)(t-3)! <= (t-2)!, since t-2>=13.

### K>=4

For 4<=K<=9 divide the general sum by (t-3)!. The even-side terms are independent of t and the odd-side ratios (t-K)!/(t-3)! decrease as t increases, so the normalized minimum sum is at most its value at t=15. Exact rational values for K=4,5,6,7,8,9 respectively are

    443/48, 6803/1056, 3519/704, 58829/12672, 139795/25344, 35681/5632.

Every one is <13. These are explicit finite sums of at most four binomial/factorial terms, not a state census.

For K>=10, use only the even side. With h=K the resulting normalized bound is

    2^(-K) [1 + 18K + 72 binom(K,2) + 48 binom(K,3)].

At K=10 it equals 9181/1024<13. For every j<=3, binom(K+1,j)/2^(K+1) <= binom(K,j)/2^K for K>=5, from ratio (K+1)/(2(K+1-j))<=1. Hence this bound decreases throughout K>=10. This completes the all-order argument.

The proof is analytic except for elementary rational arithmetic and its explicit use of the already established p<=24 result and K<=2 subcases. No new large-order state enumeration is assumed. The e=4, B=3 frontier still includes states with fewer than K closed nontrivial blocks. The general formula for h=m is also applicable to larger carry, with the terminal multiplicity |P| retained.

## 5. Reproduction

[Python diagnostic](../sims/max_block_projection115.py), exact source blob 85a77035d8770f9e36c0b3d5ef63acbc62541ac7, uses the new [exact ordered-class counter](ordered-class-timing-agent115.md). Run python3 max_block_projection115.py in sims. Checks 456 terminal-length groups for E<=3; six exact scalar base values and tail monotonicity diagnostic; 94 sampled B=3 maximal-block common words with 455 normalized layouts (each satisfies the unique terminal order and comb constraints), exact counts below analytic cap. Seed 1154046. PASS. These tests are evidence for the implementation, not premises for the theorem. No new original-problem count.
