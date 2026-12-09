# Last-center coupling improves the exact star threshold to n >= 255

Agent 45, 2026-12-04. Author companion candidate; independent persistent review pending. This is a new companion improvement of the
already-reviewed star-limit original, not another original problem count.
It builds on the sharp suffix-walk lemma and aggregate from Agent25's exact
proof blob `ba298b9ba6175d0dc57883953d17df75139472a5`.

## Theorem and model

Let sigma(G) be the set of lengths of draft words that are EFX on every edge
of G for every profile of strict positive-Borda valuations on the designated
number of goods. For the star on n vertices,

    max sigma(K_{1,n-1}) = 4n-1  for every n >= 255.

Every maximum word in this range gives the center three picks and every
leaf four picks. The limit 4 is already internally verified through the Director proof; the new
content here is the stronger explicit threshold and its last-center proof.
The source linear upper bound (Theorem 3.5) and standard 4n-1 construction (Theorem 6.4) are inputs from Anholcer et al., [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1),
as in Agent25's proof. This note reconstructs the needed inequalities so
the improvement can be audited without tracing the research chronology.

Write N=n-1, and suppose a universal word has length m >= 4N+3. Let b be
the center count and q_i the leaf counts.

## 1. Suffix walks and counts

On an oriented edge observer -> target with p observer picks and q>=1
target picks, assign weight -1 to each observer pick, +1 to every target
pick except its last, and 0 to all other turns. Let H(t) be the cumulative
weight after turn t and J(t)=max_{u>=t} H(u). Define E as the sum of J-H
over the edge turns only. Then every universal word satisfies

    sum_t J(t) <= E <= (q-1)^2.                         (1)

For completeness, the first inequality comes from a legal Borda profile
that ranks the edge goods chronologically, putting each other good g just
after the edge goods through a later turn u>=g maximizing H(u). The
observer still chooses each designated good at its turn; the other agents
can rank all goods chronologically. The target's last good is its least
valuable to the observer. The EFX defect is the sum of rank-prefix weights,
which is sum_edge H + sum_other J. It must be nonpositive, proving (1).

For the second inequality, read the compressed edge walk backwards. The
deficit D=J-H increases by one at each of the k=q-1 positive target steps,
and decreases to max(D-1,0) at an observer step. The contributions before
the k increases sum to at most k(k-1)/2. There are at most k positive
decreases, whose contributions sum to at most k(k+1)/2. The last target
step has contribution zero. Their total is at most k^2.

In particular, if H(y)>=a>0 and H(m)=-d<=0, then

    (a+d)y <= d m + (q-1)^2.                           (2)

The source connected-graph upper bound is

    m <= 3n + 3 alpha(G) + 95 n^(3/4),  n>=200.

For a star, n>=255 and n^(1/4)>399/100 imply

    m < (626/21)n-3 < 30(n-1).

Some leaf has at most 29 picks. If an observer has p picks and its target
at least p+2 picks, a legal Borda profile placing its own goods first and
p+1 target goods next has EFX defect at least m-p(p+2). Since
4n-1>30*32 in the present range, this gives b<=30 and

    q_i in {b-1,b,b+1}.                                (3)

If b<=2, the length is too small. If b=3, then m<=4N+3,
with equality exactly when every leaf has four picks. It remains to rule
out 4<=b<=30 at every length m>=4N+3.

## 2. Common aggregate and b>=5

Let l,h be the proportions of leaves with b-1 and b+1 picks. Set

    M=m-b=N mu,    mu=b+h-l,    e=mu-(b-1).

Let t be the penultimate center turn, X=t-(b-1) the number of earlier leaf
turns, and x=X/N. For leaf i observing the center, write H_i,J_i for its
walk. If g_s is the s-th leaf turn, define

    A = N^(-2) sum_i sum_{s=1}^M J_i(g_s),
    D = (b-1)mu - (mu^2+x^2)/2.

Equation (1) and the final heights give

    A <= ((b-1)^2+b e)/N,
    A >= D+(x-mu)/(2N),
    D <= ((b-1)^2+b e+mu/2)/N.                         (4)

The lower bound uses the common later turn t for s<=X, whose sum of heights
is N(b-1)-X. For s>X, use the current heights, whose sum is N(b-1)-s.
Summing these two arithmetic progressions yields the displayed correction.

At t-1, any high leaf already having b-1 picks gives the reverse-edge
positive excursion with final height zero; any middle leaf having b-1
picks gives final height -1. Thus their respective necessary bounds are

    X <= b^2-b+2,
    x <= mu/2 + d_b/N,   d_b=((b-1)^2-b+4)/2.           (5)

If x exceeds the latter bound and (b-1)N/2>b^2-b+2, all high and middle
leaves have at most b-2 picks through t. Hence

    x <= b-2+l <= (3(b-1)-mu)/2,
    D >= e(9(b-1)-5mu)/8 >= e(4b-14)/8.                (6)

For each integer b=5,...,30 and every N>=254, the following exact rational
inequalities hold. They are checked at N=254 in the accompanying standard
library script; the negative 1/N and 1/N^2 terms decrease thereafter.
Put U_b=(b-1)^2+2b+(b+1)/2. Then

    (b-1)N/2 > b^2-b+2,
    (b+1)(3b-13)/8 - (b+1)d_b/(2N) - d_b^2/(2N^2) > U_b/N.

The second excludes x<=mu/2+d_b/N by (4), using concavity in mu on
[b-1,b+1]. Combining (4) and (6) therefore gives

    e <= E0_b(N) = (b-1)(b-1/2)/(N(4b-14)/8-b-1/2).

The 26-case exact certificate gives E0_b<1. Hence e<1, and the first
factorization in (6) improves its last factor to (4b-9)/8. Applying (4)
once more therefore gives the sharper bound

    e <= E_b(N) = (b-1)(b-1/2)/(N(4b-9)/8-b-1/2).

Let r=b-2. The same 26-case rational certificate verifies

    0<E_b<E0_b<1,
    r(1-E_b)N > (b-1)^2+1,
    (b-4)/3 > (r+2/3)E_b+(2b+r^2)/(3N).               (7)

The denominators are positive and E_b decreases with N. At the r-th center
turn z, a low leaf must have at least r picks if z>(b-1)^2, by (1) and its
zero final height. If z were at most (b-1)^2, all low leaves would already
need r picks by turn y=(b-1)^2+1, contradicting (7). This is an actual
word position, since b<=30 gives y<=842<1019<=m. Thus z>(b-1)^2 and
each low leaf has r picks at z, hence also at z-1 because z is a center
turn. Its reverse arc has height 1 at z-1 and final height -2, so (2) gives

    r l N <= z-1 <= (2m+r^2)/3.

Using l>=1-e and mu=b-1+e contradicts the last inequality in (7).
This excludes all b=5,...,30.

## 3. New coupled inequality for b=4

Now mu in [4-1/N,5], and (4) gives D<=19.5/N. If x<=14/N,
then D>=5/2-98/N^2>19.5/N. Thus x>14/N. Every high leaf has at
most two picks before the third center turn t: otherwise its reverse arc
has height at least one at t-1 and final height zero, forcing X<=14.

At least one middle leaf has three or more picks before t. Indeed, if all
middle leaves also had at most two, then x<=2+l<=(9-mu)/2. This would give

    D >= (mu-3)(27-5mu)/8 >= 1/2 > 19.5/N,

a contradiction. The lower bound 1/2 follows by concavity and the two
endpoints mu=4-1/N and mu=5.

Let T be the final center turn, Z=T-4 the number of earlier leaf turns,
and z=Z/N. Consider the center-to-middle-leaf arc just identified. Its
three positive target steps have all occurred before t. Its height is 1
at t-1, zero from t through T-1, and -1 from T onward. Consequently

    sum J >= (t-1)-(m-T+1) = X+Z+5-m.                 (8)

Moreover its correction E is at most 8, not merely 9. To attain E=9 in
the proof of (1), the three increases must contribute 0,1,2 and the
positive decreases 3,2,1. Thus three observer steps would have to precede
all three positive target steps in forward order. Here the third positive
target precedes the third observer, so equality is impossible. Integrality
gives E<=8. Alternatively, all 35 relevant compressed eight-step patterns
are checked exactly by the script.

Equations (1) and (8) yield Q<=7, where

    Q=X+Z-M,    x+z=mu+Q/N.                              (9)

Counting high leaves by at most two early picks and other leaves by their
full counts also gives x<=mu-3h<=12-2mu. A lower clipping of Q will be
convenient below. Put

    s=max(Q,-6),    K=min(13,max(6,7-s)).

Thus -6<=s<=7 and 6<=K<=13. Since z>=x, we have

    x <= min(u,v),  u=mu/2+s/(2N),  v=12-2mu.            (10)

### Middle-leaf tradeoff

For each middle leaf having at least three picks before t, define beta to
be 1 before t, 0 from t through T-1, and -1 from T onward. Its reverse
walk has J_rev>=beta pointwise. Let

    R_i=sum_{edge turns}(beta-H_rev).

Removing the nonnegative slack J_rev-beta on the non-edge turns from
(1) proves

    R_i >= sum_all beta = Q+1.                           (11)

Let B_i=E_forward-sum_center J_forward, for the leaf-to-center walk.
The following small walk identity is useful:

    B_i+R_i <= 8.                                       (12)

Here is an analytic check that covers all patterns. Let k be the number
of leaf picks before t, j the number before T, and a the number of center
picks before the final leaf pick. Since k>=3, either k=3 with (j,a)=(3,4)
or (4,3), or k=4 with j=4 and a<=2. The forward and reverse heights sum
to minus the two indicators that the final center or final leaf turn has
occurred. Therefore direct summation gives

    B_i+R_i = sum_{own leaf turns} J_forward + k+7-a.

When k=3 the four own-leaf suffix maxima are at most 1,0,0,-1, so their
sum is at most 0=j+a-7. When k=4 they are at most max(a-r,-1),
r=1,2,3,4. For a=0,1,2 these sums are respectively -4,-3,-1, each at most
j+a-7=a-3. Thus B_i+R_i<=k+j<=8. This also follows from the script's
independent complete check of all 35 relevant compressed edge words.

It follows from (11)-(12) that B_i<=7-Q. For a middle leaf with at most
two picks before t, the same ten-prefix table used below gives B_i<=6
(the high-leaf maximum is reduced by exactly one). The general (1) bound
is B_i<=13. Consequently every middle leaf satisfies

    B_i <= K=min(13,max(6,7-s)).                         (13)

When Q<-6, this merely uses the general bound 13 and s=-6. The advantage
is that a large positive Q cannot coexist with the old worst-case middle
correction 13.

## 4. Last-center correction in the aggregate upper bound

For a high leaf (five picks), define

    B_i=E_i-sum_{center turns} J_i
       =sum_{own leaf turns}(J_i-H_i)-sum_{center turns}H_i.

Its corrections at own leaf turns depend only on the prefix through t,
since the fourth center contributes zero to this walk. There are at most
two leaf turns before t. Let v_i count those early leaf turns at which
L_i>C. The ten possible compressed prefixes give the following bounds
when the final center is after all five leaf turns:

    prefix    B_i maximum    v_i
    CCC          -4           0
    LCCC          2           1
    CLCC          0           0
    CCLC         -2           0
    LLCCC         7           2
    LCLCC         5           2
    LCCLC         3           1
    CLLCC         3           1
    CLCLC         1           0
    CCLLC        -1           0

Moving that final center earlier leaves the own-leaf correction unchanged
and reduces B_i by exactly 5-L_i(T). Thus, in every case,

    B_i <= 1+3v_i-(5-L_i(T)).                           (14)

Each counted violation occurs by turn 16, by (2) for center -> high leaf
with final height zero. Hence sum_high v_i<=16. Further,

    sum_high L_i(T) <= Z-X+2hN,

because non-high leaves already have at least X-2hN picks at t. Summing
(14), charging at most K to each middle leaf and 9 to each low leaf via
(1), gives

    A <= (K-(K+2)h+(9-K)l+z-x)/N+48/N^2
      <= (5K+8-(K+2)mu+z-x)/N+48/N^2
      <= (5K+8-(K+1)mu-2x)/N+(48+s)/N^2.              (15)

The second line uses h=mu-4+l and the remaining coefficient 7-2K<0
of l; the third uses z<=mu-x+s/N. This couples the middle-leaf correction
to the same last-center position that controls the high-leaf correction.

## 5. Exact lower envelope and contradiction

For the first X leaf turns, every high-leaf suffix maximum is at least
one; low-leaf suffix maxima are nonnegative; middle-leaf suffix maxima are
at least -1 and nonnegative before their first pick. At most s middle
leaves have picked by g_s, so their summed lower bound improves the old
baseline 3-x by a positive triangle. Set w=(mu+x-7)_+. Since w<=x,

    A >= F(mu,x)
      = 3mu-(mu^2+x^2)/2+w^2/2+(x-mu-w)/(2N).        (16)

Precisely, summing max(0,w-s/N) over s=1,...,X and dividing by N gives at
least w^2/2-w/(2N). The omitted fractional term is nonnegative.

Subtract the right-hand side of (15) from F and call the difference G.
At fixed mu, G decreases with x for x>14/N: its derivative is
-x+5/(2N) when w=0 and mu-7+2/N when w>0. Thus its minimum under (10)
occurs at x*=min(u,v). The branches cross at

    mu0=24/5-s/(5N),    x0=12/5+2s/(5N).

On the u branch the derivative in mu is
3-5mu/4+(K+2-(s+1)/4)/N if w=0, and
mu-15/2+(K+1+s/2)/N if w>0. Both are negative throughout the relevant
range: the first is at most -2+35/(2N), and the second at most
-5/2+35/(2N). On the v branch it is 22-4mu+(K-4)/N>0.
The pieces meet continuously, and -6<=s<=7 puts their crossing inside the
mu interval with w>0. Hence the global minimum is at (mu0,x0).
Exact substitution gives

    50N^2 G(mu0,x0)
      = N^2-(10K+28s-15)N-(10Ks+4s^2+10s+2400).

For -6<=s<=1, K=7-s, so the two subtracted coefficients are
55+18s<=73 and 2400+80s-6s^2<=2474. For 1<=s<=7, K=6, so they are
45+28s<=241 and 2400+70s+4s^2<=3086. Therefore

    G(mu0,x0) >= (N^2-241N-3086)/(50N^2) > 0

for every N>=254: the numerator equals 216 at 254 and increases
thereafter. This contradicts (15) and the lower envelope and excludes b=4.

Only b=3 remains; (3) then proves m<=4N+3 and the claimed equality count
vector. The known universal 4N+3 construction supplies equality.

## Reproducibility and scope

Run `python problems/fair-draft-star-asymptotics/sims/star_last_center_agent45.py`. It checks all 70 middle edge patterns
(including the 35 tradeoff patterns), all 45 high patterns with at most
two leaf picks before the third center, the 26 b-specific rational
certificates at N=254, the count restriction and exact envelope polynomial.
It uses only Python's standard library. All checks passed. There is no
exhaustive enumeration of global draft words, solver or floating-point
premise.

The original paper's general graph-family attainment question remains
unresolved by this companion. The optimal finite threshold is not claimed.
