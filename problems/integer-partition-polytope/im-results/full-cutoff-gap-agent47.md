# Full-cutoff small-defect classification and the sqrt(160/47) gap

Agent47, 2026-12-04, issue #3078. This sharpens the [defect-three rigidity and sqrt(3) theorem](defect-three-gap-agent47.md), exact blob f4b9dfcf1383e6365bbf21d7199d84f7b5fd9c39 at f2a2e3d70930c38cf8be336ef6109edb5c595b95. It is an author-proven partial result awaiting independent review, not a counted complete original solution.

**Theorem.** For k>=8,

    N_k >= 2^k + ceil(sqrt((160/47) 2^k)) - 251.

Consequently liminf (N_k-2^k)/2^(k/2)>=sqrt(160/47)=1.845062... . The previous finite-error estimates remain preferable for some k. The proof is analytic; [diagnostic](../sims/shlyk_full_cutoff_agent47.py) checks 237,652 defect-three unit paths (124 low), 98,362 defect-one cyclic paths (352 low), 78 uniform prefix certificates, 46,758 core configurations and 980 tail budgets.

## 1. Set-up

Use the adaptive reduction, Fourier cutoff 47/10, small-defect cyclic rigidity, mean-preserving binary compression and positive-relation arguments of the exact preceding theorem and its predecessors. Thus H=N+1-2^k, P=2^K, h0=S0-P+1, X=2^r, E=H-h0, and tail weights are 2^j T+e_j, where g_j=e_j-sum_(i<j)e_i and E=sum 2^(r-1-j)g_j. The adaptive base satisfies

    (47/20)(h0+1)<=P<(47/10)(h0+1).

It suffices to show TX<=(47/160)(H+250)^2. In the nondyadic case T=P, every g_j>=2, and an allowed defect d means that the base subset sums A are distinct modulo P+d, equivalently h0-d-1 is absent from A+A. A necessary condition for full index is that t'=h0-g_(r-1)-1 be nonnegative and representable by arbitrary nonnegative counts of the base denominations but absent from A+A. Also every proper subpartition of the center (one of each of the k denominations) must be a vertex, since a shorter positive relation on a proper subpartition lifts to a shorter relation on the center. All small-P estimates below are handled at the end; until then assume P>=2048.

## 2. Defect-three folded paths over the full cutoff

Let Q=P+3. If 3 is allowed, the cyclic rigidity theorem gives the base weights as signed powers of a unit step d modulo Q. Take 0<d<Q/2 and fold b_i=|2^i d|_Q, i=0,...,K, where |.|_Q denotes least nonnegative absolute residue. The folded sum S=sum_(i<K)b_i is less than (67/47)P. The predecessor's formula is

    S=b_K-d+sum_fold (4 b_i-Q),        b_K=|3d|_Q.       (1)

We strengthen its low-sum classification to this entire cutoff. Let t count folds, v_j be the fold values, l_0 ordinary initial steps, l_1,...,l_(t-1) intervening ordinary steps, and l_t ordinary terminal steps. For each fold v_j>Q/4, and with alpha_j=2^(-l_j), 2v_j+alpha_j v_(j+1)=Q (last v_(t+1)=b_K). Summing fold equations as in the predecessor gives tQ<=3S+b_K-d, improved to tQ<=3S+b_K-3d if l_0>0. Hence t>=5 is impossible: in the latter case S>=5Q/3, and in the former b_K-d<Q/4 gives S>(5-1/4)Q/3.

For t=4, the exact identity from these equations and (1) is

    S=4Q/3+(4/3)v_1-d+(1-(4/3)alpha_4)b_K
                +(4/3)sum_(j=1)^3 (1-alpha_j)v_(j+1).  (2)

If l_4>=1 the endpoint term is nonnegative. For l_0>=1 the initial term exceeds 5Q/24, and for l_0=0 it exceeds Q/12. If any intervening gap is positive its contribution exceeds Q/6. The only remaining case is four consecutive folds beginning at i=0, for which the endpoint equation gives d=5P/16+1 and S=3P/2+3. If l_4=0, the endpoint term is -b_K/3. For l_0>=2, using b_K<=3d, the initial plus endpoint terms exceed 5Q/24. For l_0=1 those terms exceed Q/12 and at least one internal gap is positive. For l_0=0 the initial plus endpoint term exceeds -Q/12, while the total internal gap length is K-4>=7, so sum(1-alpha_j)>=15/16 (combine nonnegative lengths using 1-xy<= (1-x)+(1-y)). The last term of (2) exceeds 5Q/16. All these estimates give S>(67/47)P, excluding four folds.

For one or two folds the predecessor's equations classify the possible d: one fold gives a power of two d<=P/8 or d=P/2+1; two folds give d=P/4+1 or a sum at least min(3P/2-3,7P/4-7). For three folds at i<j<l put a=P/2^(i+1), b=P/2^(j+1), c=P/2^(l+1), m=a/b, n=b/c. The first of the predecessor's cases has d=a-b+c<=Q/6 and

    S=P(3-2/m-2/n+2/(mn))+(2c-6)(mn-n+1)+6m-3.

If c>=4, S>=3P/2. If c=2, the m=n=2 case gives S=3P/2+3; otherwise the leading coefficient is >=7/4 and the negative term has magnitude <=Q/6. If c=1, i=0 is impossible; i=1 forces m=2,n=P/8, giving S=3P/2-3. For i>=2, mn<=P/8. If m,n>=4 the coefficient is >=17/8, and the negative term has magnitude at most P/2. If m=n=2, S=3P/2-3. If m=2,n>=4 then S=(2-1/n)P-4n+5, concave on [4,P/16] with both endpoint values 7P/4-11. If n=2,m>=4, S=(2-1/m)P-2m+1, concave on [4,P/16] with endpoints 7P/4-7 and 15P/8-15. All exceed the cutoff. The other three-fold case has d=a-b+c+1>=Q/3, i=0, and

    S=P(3-3/m-2/n+3/(mn))+2m+6n-2mn-6.

The predecessor showed that if m>=4 then S>=3P/2-6 (c=1) or S>=(13/8)P-6 (c>=2). If m=2 then n=2, giving d=3P/8+1 and S=5P/4+2. Thus the complete low-sum list is

    d=2^j<=P/8, P/2+1, P/4+1, or 3P/8+1.        (3)

For the first three families the predecessor's frozen-residual argument applies at the entire cutoff: only the largest denomination can be sign-flipped, since the next largest flip costs at least P/2+1 and the total flip budget is <(20/47)P. The first family comprises the two binary chains d,2d,...,P/2 and 3,6,...,3d/2, with h0=2d-2 or 2d+1. For t'<h0, at most two d's and a multiple of three of size <=2d can occur; the doubled lower chain covers it (d=1 directly). The other two families have small binary weights and h0<=3. So all representable t'<h0 lie in A+A.

In the last family of (3), put B=P/8. The folded set consists of 1,2,...,B/2 and 2B+1,3B+1,4B+1. This follows by performing the first three folds and then doubling. Its hole count is 2B+3. The sign budget is less than (20/47-1/4)P; the next-largest flip costs P/4+1. Thus only the largest can flip, at cost one. If unflipped, 2 is allowed (the base is the signed binary defect-two family of the least-stabilizer theorem). If 2 is not allowed, the sole remaining base is

    1,2,...,B/2, a=2B+1, b=3B+1, c=4B+2,
    Q=8B+3=P+3, h0=2B+4.                         (4)

## 3. A pure-tail shortening lemma

We record a general form of the predecessor's compression. Suppose d is a lower bound for all defects, Q=P+d, the first defect equals d, and normalize the core using a finite list of identities replacing m copies of a core denomination by a binary subset of other core denominations and/or Q, containing a strictly larger denomination. Apply these replacements to each row of a positive mean-one relation until none is possible. The process terminates, since each step increases the count vector lexicographically in decreasing denomination order at fixed total. For a replacement y->y', the difference y-y' equals m e_i-sum_(j in J)e_j; adding this difference to the center gives a feasible elementary row. Thus each original difference is a sum of the reduced difference and elementary differences. Summing with the original positive coefficients and normalizing their total gives another mean-one relation. Let C be the core mass in a reduced row, and suppose C<=S0+B_c.

If all defects equal d, the tail weights are Q,2Q,...,2^(r-1)Q. They may be shortened to L' pure weights whenever 1<=L'<r and B_c<=(2^L'-1)Q. Indeed the new pure residual S0+(2^L'-1)Q-C is nonnegative, divisible by Q, and has the correct mean. Expand it by greedy binary counts with the top count unrestricted, then split top units downward randomly to make each expected count one (exact finite distribution, as in the predecessor). Elementary rows are feasible at the new scale since Q is still present. The relation is nontrivial: if all core projections are constant, the original mean-one pure counts with fixed total must be the center by successive parity, unless some elementary rows were present; such rows vary a core count. Lift the shorter relation by restoring omitted denominations with count one. Caratheodory now contradicts full index. Thus r<=L' for any such feasible compression length.

If later defects exceed d, let L>=1 be the initial run of d, V=2^L Q, X'=2^(r-L), R0=S0-Q and E'=E-d(X-1). The high weights are 2^j V+f_j with nonnegative extra defects, sum f_j=E', and total N=X'V+R0+E'. If R0+E'<V, every high count quotient q=sum 2^j b_j<=X', so D=X'-q is nonnegative with mean one. The recurrence implies f.b<=2E'. Shorten to U=2^L' Q, 1<=L'<L, provided U>=Q+B_c+E'. The new pure residual

    D U+R0+E'-C-f.b

is congruent to zero mod Q. If D=0 it is unchanged and nonnegative. Otherwise it is >=U-Q-B_c-E'>=0. Its mean is U-Q, exactly the sum of the shortened pure middle. Fill this block by the same binary mean-preserving rule. Elementary rows remain feasible. Nontriviality follows from a varying core or high projection; if neither varies and no elementary rows occur, the original pure counts freeze by parity. Lift by inserting the next pure denomination U with count D while doubling the high leading scale, preserving mean one and increasing each row's mass by X'U. Repeat until scale V. Full index again forbids such shortening, so L<=L'. This proves the lemma.

## 4. Finish the defect-three-only branch

Assume 2 is not allowed but 3 is. By (4), h0=2B+4, and all allowed defects below h0 are 3 or 4: the doubled low binary chain covers [0,2B-2], and a fills the remainder from 2B+1 up to h0-1. If g0>=4 then E>=7X/2-3, giving PX<=(2/7)(H+3)^2 since P<=4h0. If any defect is >=h0, the extra charge E'=E-3(X-1)>=h0-3 gives H+6>=2h0+3X, hence PX<=(H+6)^2/6. Thus assume g0=3 and all defects are 3 or 4.

Normalize using the ordinary low binary doubling identities (except at the highest low weight), and

    5(B/2)=a+(B/2-1),  2a=c,
    5b=Q+c+a+(B-1),    2c=Q+1,

where the quantities B/2-1 and B-1 are the indicated binary subsets. This gives B_c=21B/2+3. For a pure run the lemma gives r<=2, since B_c<=3Q. For a mixed run with E'<=Q, R0=2B so R0+E'<2Q<=V, and U=4Q>=Q+B_c+E'. Thus L<=2. If E'>Q then H+3>h0+3X+Q>=4h0+3X, yielding PX<=(H+3)^2/12.

In the mixed short-run case, two proper-prefix obstructions suffice. In each table, the high count rows and positive integer coefficients have coordinatewise weighted mean one, and their displayed residuals have mean B-1; the low binary block therefore fills them by the mean-preserving rule of Section 3.

For initial defects (3,4), high weights are (a,b,c,P+3,2P+7):

| high counts | coefficient | residual |
|---|---:|---:|
| (0,0,0,0,2) | 12 | 2B-1 |
| (1,0,0,4,0) | 9 | 0 |
| (1,1,3,0,1) | 10 | B-2 |
| (1,8,2,0,0) | 3 | 0 |
| (7,1,0,0,1) | 2 | B-2 |

For initial defects (3,3,4), high weights are (a,b,c,P+3,2P+6,4P+13):

| high counts | coefficient | residual |
|---|---:|---:|
| (0,0,0,0,0,2) | 90 | 2B-1 |
| (1,0,0,0,4,0) | 87 | 0 |
| (1,1,1,3,0,1) | 128 | B-1 |
| (1,1,7,0,0,1) | 37 | B-4 |
| (1,5,0,0,1,1) | 39 | B |
| (1,8,0,1,0,1) | 3 | 0 |
| (31,1,0,0,0,0) | 3 | B-7 |

Both projected relations are nonconstant, so these prefixes cannot be proper. Therefore r<=3 and PX<=8P<=32H. This handles every case with 3 allowed and 2 not allowed.

## 5. Full-cutoff defect-two classification

If 2 is allowed, apply the cyclic dichotomy at P+2=2m, m=P/2+1, from the earlier proof. The one-odd case freezes since the divided even sum is <=(67/94)P-3/2<3P/4-3. Otherwise m is present and the K-1 other weights give a cyclic defect-one packing modulo m, whose actual sum is S_B=m+h0-3<(87/47)m. The folded orbit has odd fold count t. The predecessor's five-fold and higher-fold bound excludes t>=5.

For t=3 use the exact formula S_fold/m=(24-4F-3p)/(8+p), F=2 sum alpha_i-sum_(i<j)alpha_i alpha_j, p=8/(m-1), alpha_i=2^(-l_i), sum l_i=K-4. If every l_i>=1, F<=9/4 by coordinatewise monotonicity on [0,1/2]^3, giving S_fold>=(15m-39)/8>(87/47)m. If one l_i=0 and the other two >=2, their alphas have product p and lie in [4p,1/4], so their sum is <=1/4+4p by convexity of x+p/x. Consequently F<=9/4+3p and S_fold>=(15m-135)/8>(87/47)m, using m>=1025. Thus the only three-fold patterns are, cyclically, (0,0,K-4), (0,1,K-5) or (0,K-5,1).

The first yields the familiar chain 3,6,...,3P/16 with exceptions P/8+1 and P/4-1. For the other two patterns, solving 2v_i+alpha_i v_(i+1)=m gives respectively

    5,10,...,5P/32;  a=P/8-1, b=3P/16+1, c=P/4-2,
    7,14,...,7P/32;  a=P/16+1, b=P/8+2, c=P/4-3.

These follow by substitution into the fold recurrence, with the long gap containing exactly K-5 ordinary doublings. Both latter folded sums are 7P/8-7, so h0>=3P/8-5. The remaining flip budget is <(20/47-3/8)P+5<P/16+1. Thus only the exception c can flip, at cost 5 or 7 respectively (the smallest chain flip cost is >=P/16+1). Adding a modulus costs too much.

For the chain of sevens, b=2a and c=4a-7 or 4a. Every representable t'<h0<=3P/8+2<6a has at most one c. Keeping that c if present, the a,b part has coefficient sum <=5 in units of a, and the doubled a,b subset sums cover all such coefficients. The remaining multiple of seven is at most t' and is covered by the doubled low chain. Hence the necessary residual obstruction fails. For the unflipped chain of fives, c=2a, h0=3P/8-5<3a, and at most one b can occur. The a,c part has coefficient <=2 in units of a, and the doubled low chain covers the remaining multiple of five. Again frozen. For the flipped chain of fives, c=P/4+3. The base is already nonvertex: take high weights (a,b,c,m), the four equally weighted rows

    (0,0,1,1), (0,3,0,1), (1,1,3,0), (3,0,0,2),

with residuals 5P/8-5,5P/16-5,5P/16-10,0. These are nonnegative multiples of five with mean equal to the sum 5P/16-5 of the low binary chain. The scaled mean-preserving binary fill proves the claim.

For t=1 the folded orbit is binary 1,2,...,P/4. The flip budget permits at most the three largest individual flips; flipping the third-largest (cost 3P/8+1) precludes the second-largest flip, while the largest may or may not flip. If the third-largest does not flip, the earlier signed-binary analysis (least-stabilizer theorem, Sections 3.1-3.2) applies, giving PX<=16H or PX<=(H+4)^2/4 or PX<=(H+10)^2/8, or freezing. If the third-largest flips, the low binary block ends at P/32, with high weights

    (P/8,P/4+eps,7P/16+1,m), eps=0 or 1.

Both bases are nonvertices. For eps=0 use the equally weighted rows (0,0,3,0),(0,1,0,2),(1,3,0,1),(3,0,1,1), residuals P/16-2,P/8-1,0,P/16-1. For eps=1 use (0,0,3,0),(0,3,0,1),(3,0,0,2), residuals P/16-1,P/8-2,0. Mean residual P/16-1 and mean-one high counts prove the claims by binary fill.

It remains the three-fold pattern with two zero gaps. The chain of threes and two exceptions has h_min=P/4-1. The flip budget <(20/47-1/4)P+1 permits flipping only the largest chain weight (cost P/8+1) and the exception P/4-1 (cost 3). If the chain is unflipped, the predecessor's residue argument works throughout the cutoff (doubled low chain covers multiples of three through 3P/4-6). Otherwise write B=P/16 and the base becomes

    3,6,...,3B/2; a=2B+1,b=4B-1+3eps,c=5B+1,m=8B+1,
    h0=6B+3eps, eps=0 or 1.

If eps=0 it is nonvertex: take the equally weighted high rows (0,0,0,2),(0,1,3,0),(1,3,0,1),(3,0,1,1) with residuals 6B-3,3B-3,0,3B-6, all multiples of three with mean 3B-3, the low binary sum. Thus eps=1 is the only remaining base.

## 6. Finish the remaining scaled-binary defect-two base

Here b=2a, h0=6B+3, Q=P+2=16B+2. Since the chain step 3 is a unit modulo m=8B+1, B=2 mod 3. In the interval [4B,6B+2], every integer except possibly 6B-3 and 6B belongs to A+A: the doubled low chain covers multiples of three through 6B-6, and the residue-one and residue-two classes in the interval are covered by adding b and a respectively. Thus every allowed g<=2B+2 is 2 or 5. If any defect is >=2B+3, E'=E-2(X-1)>=2B+1 gives H>=8B+2X, hence PX=16BX<=H^2/4. Otherwise, if g0>=5, E>=7X/2-2 gives PX<=(4/21)(H+2)^2. So assume g0=2 and all defects are 2 or 5.

Use the low binary doubling identities, except at the largest low weight, and

    5(3B/2)=a+b+(3B/2-3),
    2a=b,  2b=m+3,  2c=m+a,  2m=Q,

where the parenthesized residual is the lower binary subset. Then B_c=9B/2. Pure tails shorten to r<=1 by Section 3. In the mixed case, if E'<=Q/2 then R0=6B, R0+E'<2Q<=V, and U=2Q>=Q+B_c+E', so the initial run length is L<=1. The prefix of defects (2,5) is nonvertex by the following projected certificate, high weights (a,b,c,m,P+2,2P+7):

| high counts | coefficient | residual |
|---|---:|---:|
| (0,0,0,0,0,2) | 9 | 6B-3 |
| (1,1,0,0,4,0) | 4 | 0 |
| (1,1,0,6,1,0) | 5 | 0 |
| (1,7,1,0,0,1) | 3 | 3B-12 |
| (2,0,3,0,1,1) | 9 | 3B-3 |

The residuals are nonnegative multiples of three and have weighted mean 3B-3, so binary fill gives the nontrivial mean-one relation. This prefix cannot be proper; hence r<=2 and PX<=4P<=32H. If E'>Q/2 instead, H>=14B+2X, giving PX<=H^2/7. This completes the defect-two analysis. If neither 2 nor 3 is allowed, all defects >=4 and the original cutoff gives

    PX < (47/40)(h0+1)(E+4) <= (47/160)(H+5)^2.   (5)

## 7. Dyadic core multiplier improvement

Use the preceding theorem's notation s=min{positive g_j}, g=g0>=s>=4, p=gX/2, Delta=E-p, H=h0+p+Delta, core c_i=2^i a_i, P0=2^a, Lc=sum(m_i-1)c_i. Retain the same admissible multipliers chosen by the smallest child and the conductor estimate, with the last equal to 2. The preceding theorem's entry-count bound, for M=2 floor(s/(2b))>=2, is

    Lc-h0 <= (M+b-3)h0+(2-M/2)P0-(M-1).          (6)

We now show for s>=5 that

    (4/s)(Lc-h0) <= (7/6)h0+10.                   (7)

For s=5 use the exact core shapes a string of 5's, possibly followed by 3 or by 1,3. Write B=2^(length of initial string). All multipliers equal two except possibly the penultimate 1, whose multiplier is <=4. In the three cases respectively h0=4P0-4,3P0-4,2P0-4, and Lc-h0<=P0-1+2B (the extra 2B occurs only in the third case). These give (7). For s=6,7 use b=2,M=2 in (6) and P0<=(h0+6)/2 (predecessor). For s=8 use the predecessor's Lc-h0<=5h0/3+11.

For s=9 the initial singleton {9} loops on 9. A first strict split at input 1,3,5,7 yields respectively {5,4},{6,3},{7,2},{8,1}. Let B=2^(length of initial string). If there is no split, all multipliers are two. Splits on 3 or 7 use multiplier two, as do all later anomaly-compatible inputs (after an entry 1 no further anomalies are possible). Split on 5 has multiplier <=4, followed by at most one anomaly (the even entry 2 splits into ones). If there is that subsequent anomaly, h0>=16B-8 and Lc-h0<=14B-1; otherwise the last multiplier equals two. Split on 1 has multiplier <=8. Its next input is 1,3 or 5. Input 3 creates a 1 and must terminate the core. If input 5 terminates, h0 is even larger. For either termination Lc-h0<=10B-1 and h0>=12B-8. Input 1 produces {3,2,2,2}, and may only be followed by a terminal 3; here Lc-h0<=18B-1 and h0=16B-8. Input 5 produces {5,2,2}; if continued, the next input 3 or 5 terminates, with Lc-h0<=34B-1 and h0>=24B-8. These bounds follow by charging (m_i-2)c_i above baseline P0-1. Each gives Lc-h0<=(9/4)h0, stronger than (7).

For s=10 the first input is arbitrary odd, splitting to {5,5}; thereafter the s=5 shapes apply. The only possible excesses above multiplier two are the first (cost <=h0 by the conductor bound) and a penultimate 1 (cost <=P0/2). Thus Lc-h0<=h0+3P0/2-1<=5h0/2. For s=11 use b=2,M=4 in (6). For s=12 the first two steps split even entries, leaving {3,3,3,3}, after which every remaining input is 3 until the last anomaly (otherwise an entry 1 appears). There are at most two excesses, each <=h0. If a>=3, h0>=2P0-8, so Lc-h0<=5h0/2+3; if a=2 then Lc-h0<=h0+3. For s=13, if more than one multiplier exceeds four, the first strict split must be input 1, giving {7,6}: any other split gives a minimum <=5 and all later even multipliers <=4. In this exceptional case the next step splits 6 into 3,3, and every later multiplier is <=2. The preceding singleton loops use multiplier two. Thus Lc-h0<=P0-1+2h0<=3h0. In the at-most-one-exception case use the same estimate as (6) with M=4 and one exception to get <=3h0. For s=14,...,17 take b=3,M=4 in (6); for s=18,...,23 take b=4,M=4; for s>=24 take b=4, M<=s/4. Their bounds are respectively 4h0,5h0,(s/4+1)h0, which after multiplying by 4/s are <=(7/6)h0. This proves (7).

## 8. Round the compression thresholds separately

If T<h0+Delta the earlier quotient bound already gives TX<=H^2/8. Otherwise the previous exact-tail compression gives T<= the least dyadic integer >=Z, where Z is the max of 2P0, max_i m_i c_i+1, and Lc-h0+max(p-Delta,Delta)+1, or for g1=0,r>=2 the last term is replaced by Lc-h0+Delta+g/2+1 and g+1 is included. The least dyadic ceiling of a maximum equals the maximum of the dyadic ceilings of its terms. Use this fact before rounding all terms by factor two.

The 2P0 term is already dyadic, hence its contribution to TX is <=(4p/g)P0<=H^2/g. For nonlast products the previous conductor bound gives m_i c_i<=2h0, so their dyadic ceilings are <4h0+2. The last product is a_last P0 with a_last>=3 odd; the dyadic ceiling of a_last P0+1 is P0 times the least power of two >=a_last+1, which is <=2(a_last-1)P0<=4h0. Thus for s>=7 the max-product contribution is <=(8/g)p h0+4p/g<= (2/7)H^2+H.

For s=5 the shapes in Section 7 give a rounded maximum <=2h0+8: in the all-five case the last ceiling is 8P0, in the two suffix cases it is 4P0, and all other products are no larger. Hence the contribution is <=H^2/5+4H. For s=6 the first input b is odd arbitrary, with every later input 3 until the last anomaly, so h0=b+2P0-5. The first product is <=2b+2P0-4=h0+b+1 by the conductor estimate; the rounded threshold is <2(h0+b+2). All other multipliers are two, with last ceiling 4P0<=2h0+8. The first denomination b is the sole odd core weight. Some odd defect must occur (otherwise all other denominations are even and the odd count freezes by parity); any positive odd stabilizer lies in the core module and is >=b. If g is even, Delta>=b, hence the first threshold costs <=(4p/g)(h0+Delta+2)<=H^2/g+2H. If g is odd, b<=g and that threshold costs <=H^2/g+6H. This finishes the rounded product terms. The optional g+1 term costs <=5H.

For the residual term, use factor-two rounding, t=s/g<=1, A=7/6, B=4/s<=4/5. By (7) the core charge is <=t A p h0+10p. If Delta>=p/2 or first-pair normalization is used, the leading term is

    t A p h0+t B p Delta <= A H^2/4=7H^2/24.

If r=1, p=g and the p charge is linear. Otherwise g1>0, Delta<p/2 gives Delta>=tp/2. Substitution of x=p/H yields the leading quadratic

    t[A x-(A-B+t(A+B)/2)x^2].

Its maximum is t A^2/[4(A-B+t(A+B)/2)], increasing in t, and at t=1 is <=(7/6)^2/[4(7/4-2/5)] = 245/972 <47/160. All additive terms cost <=15H. For s=4 the preceding theorem's exact-tail and odd-defect bounds already give leading coefficient <=1/4 with additive <=17H (the 2P0 and g+1 terms are linear). Therefore every dyadic profile satisfies TX<=(47/160)H^2+20H.

## 9. Conclusion

In the nondyadic case with P>=2048, Sections 4-6 yield either (5), one of the explicit smaller quadratic budgets or PX<=32H. If P<2048, P<=1024 and H+250>10P/47+2X+247; AM-GM gives

    (47/160)(H+250)^2 > (47/20)X(10P/47+247) >= PX.

All other bounds, including the dyadic one, are dominated by (47/160)(H+250)^2. As in the preceding theorem the immediate-descent case 2^k<(47/10)(H+1) and the outside-squarefree case H>=2^(k-1) satisfy this bound for k>=8. Rearrangement and integer rounding prove the theorem.

The principal advances are the entire-cutoff classification of cyclic defect-three packings (only four folded families), the corresponding classification of defect-two packings (only binary and three explicit small scaled-binary families), uniform nonvertex prefix certificates, reusable pure-tail shortening, and exact dyadic rounding of the independent thresholds. No matching upper construction or exact general N_k is established. The remaining bottleneck is the adaptive nondyadic base with all defects at least four, whose present coefficient is 47/160, closely followed by the rounded core residual coefficient 7/24.