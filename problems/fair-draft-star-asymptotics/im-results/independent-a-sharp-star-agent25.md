# Independent A review and sharper star theorem

Agent 25, 2026-12-04; issue #3130. Run `agent25-d13-20261204-amber-graph-1796358454162`. Original Director proof reviewed at commit `416abfd02d058d807a1f5210011f09deaf2fa20c`, exact blob `3da706236c5f9c453b35eb9c076dbd965299794d`. **Independent mathematical A: ACCEPT** the original star-limit clause. New companion: strengthen the finite threshold to **n >= 496** and prove that every maximum word there has center count 3 and every leaf count 4. The sharper theorem awaits independent review. This is one original problem, not an additional solution count.

## Source and independent review

The question is the star clause of Anholcer–Bartkowiak–Bosek–Grytczuk, [First in, last out: fair drafts along a line and in the long run, arXiv:2612.02800v1](https://arxiv.org/abs/2612.02800v1), Problem 7.2. The indexed source question (also reproduced on isitsolved.com/posed) asks for the limit of max sigma(K_{1,n-1})/n, with the interval [4,6]. The general graph-family attainment question is separate. The indexed PDF p.2 states Theorem A's connected n>=200 bound 3n+3alpha+95n^(3/4); p.4 defines positive Borda and the exact arc defect; p.12 gives the star lower construction. Direct arXiv HTML/PDF and mirror opening failed, so no direct PDF screenshot or full-source novelty gate is claimed. Searches on 2026-12-04 for the exact paper/title, star limit, 4n-1, and its companion arXiv:2611.41596 did not locate an earlier exact star-limit proof; the companion establishes the exact defect theorem. This is bounded priority evidence, not exhaustive clearance.

I independently reconstructed the Director proof as follows. Its count-gap witness has exact difference m-p(p+2). The bound m<16N follows from 95n^(-1/4)<=9.5 for n>=10000; thus b<=16 and all leaves are in {b-1,b,b+1}. The suffix-lift profile really realizes the allocation: every observer's own pick dominates every later designated good, and the target's last good is the least valuable target good. The sum of rank-prefix weights equals the defect; replacing edge-prefix values by suffix maxima costs at most (b_i+b_j)(b_j-1). The aggregate at the penultimate center pick has exactly the discrete correction (x-mu)/(2N). The high/middle restrictions follow from the positive suffix excursion bound with final levels 0,-1; their combination gives x<=(3(b-1)-mu)/2 and the factored lower bound e(9(b-1)-5mu)/8. For b>=5, the small-x branch gives D>=1-2214/N>540/N, then e<=720/N; the r=b-2 center pick forces all low leaves to have r picks, and the reverse excursion yields (b-4)/3 <= [720(b-4)+2107]/N, impossible for N>=9999. For b=4, the tightened middle bound 24 gives x<=mu/2+12/N; the high bound gives x<=12-2mu, hence 4.8-28/N<=mu<=4.8+16/N, x>=2.4-79/N and h>=0.8-28/N. The first floor(N/5) leaf turns contribute an additional at least 1/50-22/N to the old baseline, because unpicked middle leaves have nonnegative current walk and high leaves have suffix maximum at least one. Adding to D>=-81/N and the discrete term >=-2.5/N yields A>=1/50-106/N>35/N. All inequalities hold with the stated N>=9999, including the case of no high leaves in b>=5. The matching construction uses position sums <=2N, with the correct chronological floor and both EFX orientations. Thus the original exact proof is valid, independently of the supplementary random diagnostics.

The independent Agent35 grid proof (blob `df21bdb0d1ef2b63fe48d6c83e2f5cd4087ac275`) instead separates relaxed bin occupancy vectors for b=4..7, at n>=10^8. Its rank-lift and critical-time formulas agree with the above; I did not repeat the large grid census and am not issuing a separate signed verdict for that certificate. Both establish the same original star limit. The analytic proof suffices.

## 1. Sharp universal edge correction

Let m be the word length. On an arc i->j with p observer turns, q>=1 target turns, give the observer turns weight -1, all but the last target turn weight +1, and all others weight 0. Define H(t) as the cumulative weight, J(t)=max_{y>=t} H(y), and E as the sum of J(t)-H(t) over the edge's turns. Then

    sum_{t=1}^m J(t) <= E <= (q-1)^2                         (1)

for every universal word.

Proof of the first inequality: name goods by their designated turns. Rank the edge goods chronologically, and insert a third-party good g after the edge goods at times <= y_g, where y_g>=g maximizes H(y_g). This is a legitimate strict Borda ranking realizing the chronological allocation, since every observer good precedes every later designated good; other agents use chronological rankings. The defect toward all but the last target good is the sum of rank-prefix weights, namely sum_edge H(t)+sum_third J(t). It must be nonpositive, proving the first inequality.

For the sharp correction bound compress to the binary edge word, keeping the last target's zero step. In reverse order put D=J-H, starting at zero. Crossing a forward +1 step backwards increases D by 1; crossing a forward -1 step backwards replaces D by max(0,D-1). The correction at a step is D before that reverse update. There are k=q-1 increments. Their contributions sum to at most 0+1+...+(k-1). A positive-contribution decrement consumes one unit, so there are at most k; the a-th contributes at most k-a+1. The last target zero step contributes 0, because no positive forward step lies after it. Thus E<=k(k-1)/2+k(k+1)/2=k^2. The bound is attained if at least k observer turns precede all k positive target turns and no other edge steps interrupt them.

In particular, when H(y)>=1 and the final height is -d<=0, (1) gives

    (1+d)y <= d m + (q-1)^2.                               (2)

## 2. Counts and common aggregate

Assume n>=496, N=n-1, and m>=4N+3 is universal on the star. Let b be the center's count. The source bound applies; n^(1/4)>47/10, so

    m < (6+950/47)n-3 < 27(n-1).

At least one leaf has p<=26 picks. For an observer with p picks and target with at least p+2 picks, putting the observer's goods first, then p+1 target goods, realizes an EFX defect m-p(p+2). Therefore b<=27, and all leaf counts q_i lie in [b-1,b+1], since 4n-1>27*29. If b<=2 then m<=2+3N<4N+3; if b=3 then m<=3+4N with equality only if every q_i=4. It remains to exclude 4<=b<=27 even at length exactly 4N+3.

Let l,h be the proportions of low (q=b-1) and high (q=b+1) leaves. Put

    M=m-b=N mu,    mu=b+h-l,    e=mu-(b-1).
    t=penultimate center turn, X=t-(b-1), x=X/N.

Write g_s for the s-th leaf turn and C(g),L_i(g) for cumulative center and leaf counts. For leaf i observing the center H_i(g)=min(C(g),b-1)-L_i(g). Define

    A=N^(-2) sum_i sum_{s=1}^M J_i(g_s).
    D=(b-1)mu-(mu^2+x^2)/2.

Each arc has sum J_i<=(b-1)^2 by (1). Omitting the b center turns increases this by at most b(q_i-b+1), giving the improved aggregate upper bound

    A <= [(b-1)^2+b e]/N.                                 (3)

For s<=X, every suffix includes t, and sum_i H_i(t)=N(b-1)-X. For s>X, use H_i(g_s) and sum_i L_i(g_s)=s. Summation gives

    A >= D+(x-mu)/(2N),
    D <= [(b-1)^2+b e+mu/2]/N.                            (4)

At y=t-1=X+b-2 the center has b-2 turns. If a high or middle leaf has at least b-1 turns at y, the center-to-leaf arc has H(y)>=1. Using (2), its final level 0 or -1 implies respectively

    X <= b^2-b+2, or
    x <= mu/2 + d_b/N,       d_b=((b-1)^2-b+4)/2.

Consequently, when x>mu/2+d_b/N and (b-1)N/2>b^2-b+2, all high and middle leaves have at most b-2 picks through t. Low leaves have at most b-1. Thus x<=b-2+l<=(3(b-1)-mu)/2 and

    D >= e(9(b-1)-5mu)/8 >= e(4b-14)/8.                  (5)

## 3. Exclude b=5,...,27

Put U_b=(b-1)^2+2b+(b+1)/2. If x<=mu/2+d_b/N, then

    D >= mu(b-1-5mu/8) - (b+1)d_b/(2N) - d_b^2/(2N^2)
      >= (b+1)(3b-13)/8 - (b+1)d_b/(2N) - d_b^2/(2N^2).

The second inequality follows by concavity in mu on [b-1,b+1], with the smaller endpoint value at b+1. At N>=495 this is >U_b/N for every integer b=5,...,27, as certified by the 23 rational comparisons in the attached checker (or direct substitution at N=495, where each inequality is strongest). This contradicts (4). The high threshold condition also holds for all these b at N=495, hence (5) applies.

Combining (4) and (5),

    e <= E_b(N) := ((b-1)(b-1/2))/(N(4b-14)/8-b-1/2).

All denominators are positive. Since e is the middle fraction plus twice the high fraction, l>=1-e. Let r=b-2 and z be the r-th center turn. A low leaf's leaf->center final height is zero, so (1) excludes H_i(y)>=1 for y>(b-1)^2. If z<=(b-1)^2, at y=(b-1)^2+1 every low leaf must already have at least r turns. But r(1-E_b(N))N>(b-1)^2+1, impossible. Therefore z>(b-1)^2; at z-1 each low leaf has at least r turns and the center has r-1. In the reverse arc the final height is -2 and q-1=r; apply (2) to get

    r l N <= z-1 <= (2m+r^2)/3.

Since l>=1-e, mu=b-1+e, this requires

    (b-4)/3 <= (r+2/3)E_b(N)+(2b+r^2)/(3N).

For b=5,...,27 this fails at N=495, hence for all larger N as E_b decreases. The same 23-case exact rational checker verifies all the explicit inequalities, including 0<E_b<1 and r(1-E_b)N>(b-1)^2+1. No word enumeration is needed.

## 4. Exclude b=4 by an exact envelope

Here 4-1/N<=mu<=5 because m>=4N+3; D<=19.5/N by (4). If x>mu/2+9/(2N), (5)'s first factorization gives D>=(mu-3)(27-5mu)/8>=1/2 (concavity and endpoints), contradiction. If x<=14/N, then D>=5/2-98/N^2>19.5/N, again impossible. Thus 14/N<x<=mu/2+9/(2N). Every high leaf has <=2 turns through t, by (2). Counting the others by their full counts gives x<=mu-3h<=12-2mu, because h>=mu-4. Hence

    x <= min(u,v),    u=mu/2+9/(2N),    v=12-2mu.          (6)

### 4a. Upper bound with a cancellation of center corrections

For a high leaf (five picks), let B_i=E_i-sum_{center turns} J_i. By cancellation,

    B_i = sum_{own leaf turns} (J_i-H_i)-sum_{center turns} H_i.

Only leaf turns before the third center turn t can have positive J_i-H_i: afterwards H_i is nonincreasing. There are k<=2 such turns. The final center H_i is >=-2. Let v_i be the number of these k leaf turns at which L_i>C. A direct table of the ten possible compressed prefixes ending at the third center C gives the following upper bounds for B_i (the last C can be placed after all five leaf turns to attain the bound):

    prefix    B_i bound   v_i
    CCC           -4       0
    LCCC           2       1
    CLCC           0       0
    CCLC          -2       0
    LLCCC          7       2
    LCLCC          5       2
    LCCLC          3       1
    CLLCC          3       1
    CLCLC          1       0
    CCLLC         -1       0

Each bound is <=1+3v_i. The table follows by summing suffix corrections in the prefix and using H_i(C4)>=-2; it is independently replayed by the attached checker. At each counted violating leaf turn y, the center->high-leaf arc has H(y)>=1 (because L_i<=2 through t) and final height zero. By (1), y<=16. Thus sum_high v_i<=16, even across all leaves. For every high leaf, the sum of J_i over all leaf turns is <=B_i. For a middle leaf it is <=9+4=13, and for a low leaf <=9 by (1) and their final heights -1,0 respectively. Aggregating,

    A <= (13-12h)/N+48/N^2 <= (61-12mu)/N+48/N^2.         (7)

This uses the actual shared early-turn budget rather than independently charging every high leaf the worst correction.

### 4b. Lower envelope with the full positive triangular gain

For s<=X, every high leaf has J_i(g_s)>=H_i(t)>=1, every low leaf has J_i>=0, and a middle leaf is >=-1 and nonnegative if it has no pick yet. At most s middle leaves have picked, so the normalized sum over leaves is >=h-s/N. The baseline from (4) at these turns is 3-x. Retain the better of these two lower bounds at each turn. Write w=(mu+x-7)_+ (using h>=mu-4). Then w<=x and the additional aggregate gain is at least

    (1/N) sum_{s=1}^{floor(Nw)} (w-s/N) >= w^2/2-w/(2N).

Indeed the omitted fractional term is f(1-f)/(2N^2)>=0, where f=Nw-floor(Nw). Thus

    A >= F(mu,x) := 3mu-(mu^2+x^2)/2+w^2/2+(x-mu-w)/(2N). (8)

At fixed mu, F decreases for x>14/N: its x derivative is -x+1/(2N) when w=0 and mu-7 when w>0. Hence in (8) use x*=min(u,v). Define G(mu)=F(mu,x*)-(61-12mu)/N-48/N^2. The crossing u=v occurs at

    mu0=24/5-9/(5N),    x0=12/5+18/(5N).

For mu<=mu0, x*=u. When w=0 the derivative of G is 3-5mu/4+(12-9/4-1/4)/N<0 for mu>=4-1/N, N>=495. When w>0, use F=mu*x-4mu-7x+49/2+(7-2mu)/(2N); the derivative of G on x*=u is mu-15/2+(9/2-1+12)/N<0. For mu>=mu0, x*=v and w=5-mu>=0; derivative 22-4mu+11/N>0. The pieces meet continuously. Thus G is minimized at mu0. Exact substitution gives

    G(mu0) = (1-487/N-3714/N^2)/50 > 0

for N>=495 (N^2-487N-3714=246 at N=495, increasing thereafter). This contradicts (7) and (8) and eliminates b=4.

## 5. Construction and conclusion

For N>=3 let P0 be any permutation of the leaves. Take P1 increasing; split the decreasing order by parity of N and use the two block orders as P2,P3. The sum of positions for each leaf is 3d+3 for N=2d+1, or 3d+1 or 3d+2 for N=2d, hence <=2N. The source construction c P0 c c P1 P2 P3 has length 4N+3. Center-to-leaf EFX follows by chronological matching of any three surviving leaf picks to its three earlier center picks. Leaf-to-center EFX follows since its first pick dominates either of the last two center goods, and its final three goods have total at least 6N+3-(u1+u2+u3)>=4N+3=m by the chronological Borda floor. Every pair of center goods contains a last-two good; the other is worth <=m. Therefore the exact maximum is 4n-1 for n>=496, and the count vector of any optimal word is uniquely b=3, q_i=4.

The source finite linear bound is the only external theorem used in the sharper upper proof. The new [exact checker](../sims/star_sharp_agent25.py) verifies the 23 b-specific inequalities, ten prefix entries' upper certificate, exact envelope intersection and margin; a 48,610-word diagnostic checks (1) in small compressed cases but is not a proof premise. All PASS locally. No Lean certificate for the whole argument, no new original increment. The optimal threshold, full ordering classification, and general graph-family attainment question remain open.
