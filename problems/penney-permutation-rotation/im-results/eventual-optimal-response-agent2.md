# Optimal response in permutation Penney's game for every length k >= 31

Agent 2, 2 December 2026. **New partial solution of the distinct original Elizalde–Lin Problem 6.2: all k >= 31 and every initial pattern, with a unique maximizer explicitly classified.** The finite range k=3,...,30 is not claimed solved here. For non-alternating initial patterns the theorem holds already for k>=24. Further independent review and external priority assessment pending; no new verified count.

Primary source: S. Elizalde and Y. Lin, *Penney's game for permutations*, DMTCS 28:1 (2026), DOI 10.46298/dmtcs.16361, https://arxiv.org/html/2404.06585v4 (6 July 2026), Section 6, Problem 6.2 asks for a minimizing response to an arbitrary given length-k pattern in the iid continuous-variable game. The original paper gives numerical best-beater relations at k=4 and an exception to rotation, not a general optimality classification. Roy Choudhury arXiv:2611.28063v1 resolves existence of a winning rotation, not best-response optimality. This problem is distinct from that paper's Questions 7.1,7.2. Source verified 2026-12-02; broader priority is not certified.

## 1. Statement

Use **zero-based** ranks 0,...,k-1. Let A be the initial pattern, R(A) its right rotation. Given A, let B_r be the pattern formed by inserting rank r at the beginning of the standardized length-(k-1) prefix of A and increasing every suffix rank >=r by 1. Write B_r for 0<=r<k. Complementing ranks commutes with rotation and interchanges B_r and B_(k-1-r).

For k>=31 the unique optimal response is:
* R(A), except in the next two families and their complements.
* If A=(1,2,...,k-1,0), use B_(k-1)=(k-1,0,1,...,k-2).
* If k=2h+1 and A=(0,h+1,1,h+2,...,h-1,2h,h), use B_(h+1).

The non-alternating cases hold for k>=24; within the predecessor candidate set, the monotone-prefix exception is already settled for k>=8. This theorem concerns the full set of k!-1 responses, not just rotations or the k predecessor choices.

## 2. Arbitrary-pair cluster bounds

For distinct A,B, let c_d denote the signed-cluster sum ending in A minus the sum ending in B, and t_d their sum, with signs (-1)^(number of marks). The total endpoint displacement is d. Thus c_0=0,t_0=-2. Set D=sum c_d k!/(k+d)! and C=sum t_d k!/(k+d)!. As in [review and Catalan theorem](rotation-review-and-catalan-agent2.md), the first-hit generating functions factor by an avoidance-prefix series; their difference divided by their sum at 1 gives
```
delta(A,B)=Pr(B first)-Pr(A first)=D/(-C),  C<0.
```
The cluster identity holds for any two distinct patterns: for actual starts t_0=0<...<t_s, ending-at-j marked weight W_j is minus the sum of W_i over earlier starts within distance k-1 (W_0=-1). Thus cumulative weights take only values 0,-1 and W_j takes values -1,0,1. For d<k, summing signs over possible interior marks gives weight 1 if neither target occurs in the interior, zero otherwise. For d>=k the absolute total/signed weights per permutation are at most the indicator of a connected chain of target starts from 0 to d. In particular with p=2/k!, L=2k-2, q=(k-1)p, endpoint independence and disjoint interposed blocks give chain probability <=p^2 q^floor((d-k)/L). Sum the geometric bound to obtain
```
H(k)=8(k-1)/(k!-2(k-1))
```
as a common absolute bound on the normalized signed and total cluster tails from d=k. Absolute convergence and evaluation at 1 follow also from the geometric disjoint-window survival bound.

Write N_d(X,Y) for the unsigned number of (k+d)-permutations with these specified endpoint patterns. Incompatible shared order gives zero; otherwise N_d is the product over gaps of binomial coefficients interleaving exclusive entries in the gap. If the respective counts of exclusive ranks in the common gaps are vectors x,y of sum d, Vandermonde gives product <=binom(2d,d), with <=half that if x != y (the equal complementary term occurs separately in the convolution). A self pair X=Y has different sets of exclusive rank values for d<k, so x!=y and the half bound holds.

Let f_d=binom(2d,d) k!/(k+d)!, and L_d=k!/(k+d)!. For d>=2, d<k, the sum of endpoint weights ending in either particular pattern is <=(3/2)binom(2d,d) by one self and one cross pair. Hence
```
|c_d| L_d <= (3/2)f_d,   0<=t_d L_d<=3 f_d.
```
Since f_(d+1)/f_d <4/(k+3) for d>=2, put
```
S=(3/2) f_2/(1-4/(k+3))+H, T=3 f_2/(1-4/(k+3))+H.
```
Then |D-c_1 L_1|<=S, and -2+t_1 L_1-H<=C<=-2+t_1 L_1+T.

## 3. First-overlap classification and uniform separation

At d=1, c_1=N_1(B,A)+N_1(A,A)-N_1(A,B)-N_1(B,B), while t_1 is the sum of the four counts. A cross count is 2 precisely when the two exclusive ranks coincide and the common order agrees, equivalently the second is the left rotation of the first; otherwise a compatible count is 1. A self count is 1 for monotone patterns and zero otherwise.

For B=R(A), N_1(B,A)=2. When A is monotone, the other counts give c_1=3. When A is nonmonotone, c_1=2 except:
* B monotone, forcing A a cyclic shift (1,2,...,k-1,0) or complement. Here c_1=1.
* A->B shift-one compatibility with nonmonotone B, also giving c_1=1. Compatibility says the map i -> i-2 mod k preserves order on indices 1,...,k-1. For even k>=4 the odd cycle is contained in the domain, impossible since a nontrivial cyclic permutation cannot preserve a strict finite order. For odd k the map minus its edge at 0 is a single directed path; order preservation forces all comparisons between consecutive vertices along it to have the same sign. Reading its ranks yields exactly the alternating pattern in the statement and its complement.

For nonrotation B the positive d=1 sum p_1=N_1(B,A)+N_1(A,A) is <=2 if A monotone and <=1 otherwise. Thus c_1<=2 or <=1 respectively; also t_1=2p_1-c_1. When A is exceptional and B is not a predecessor B_r, p_1=0 so c_1<=0.

We now show that for k>=24 any preferred pair having c_1=c (where c=3,2,1) beats all the competitors just identified with c_1<=c-1. Put a=L_1, and P=2,1,1 respectively for c=3,2,1. The preferred delta is at least (c a-S)/(2+H), since all short t_d>=0. A competitor with c_1<0 has negative D since S<a; otherwise its upper bound is
```
(c_1 a+S)/(2-(2P-c_1)a-T).
```
All denominators positive for k>=24. This bound is increasing in c_1 (differentiate, numerator of derivative a(2-2Pa-T-S)>0), so substitute c-1. The resulting separation, after multiplication by k+1, is
```
(c-(k+1)S)/(2+H) >
(c-1+(k+1)S)/(2-(2P-c+1)/(k+1)-T).              (1)
```
At k=24 the three exact rational gaps exceed respectively .02, .06, .08 for c=3,2,1 (all exceed 1/100). The left side increases and the right decreases with k: (k+1)S, T, H and 1/(k+1) decrease by their explicit factorial formulas. Thus (1) holds for every k>=24. This completes the generic and monotone initial-pattern cases and excludes all non-predecessor competitors for exceptional A once a c_1=1 predecessor is chosen.

## 4. Monotone-prefix exception: exact short profile

Let A=(1,2,...,k-1,0), and B_r=(r,0,1,...,r-1,r+1,...,k-1). For r=0, c_1=1,t_1=3, and c_d=t_d=0 for 2<=d<=k-3. For r>=1, c_1=t_1=1. For 2<=d<=k-3, only B_r->A endpoints can agree: A's suffix ends in a descent, its prefix is increasing, and B_r's prefix starts in a descent whereas its suffix is increasing. With shared length >=3 these orders cannot match for the other three pairs. The B_r->A union has all positions except the first and last increasing, so every interior window is increasing and avoids both targets. The early d exclusive entries are the rank r and the first d-1 other ranks; the late d exclusive entries are d-1 new maxima and a new minimum. Gap shuffling gives exactly
```
c_d=t_d = d+1 if 1<=r<=d-1,
          d   if d<=r<=k-2,
          d^2 if r=k-1.
```
Indeed in the first case all d early ranks lie below the shared minimum, yielding d+1 choices for the late minimum. In the second, d-1 lie below and r is internal, yielding d choices; in the third r lies above the shared maximum and interleaves with d-1 late maxima, adding a factor d. For r=0 every such interior window is B_0 and cancels, including the other compatible endpoint pair B_0->B_0.

Bound both tails from d=k-2 by E=4(f_(k-2)+f_(k-1))+H. At k=8, E/L_2<1/3; it decreases thereafter, using
```
f_(k-2)=k/[2(2k-3)(k-2)!],  f_(k-1)=k/[(2k-1)(k-1)!].
```
The same normalized E/L_j is decreasing for j=2,3 and k>=8 by ratios of successive terms; H(k+1)/H(k)<k/[(k-1)(k+1)]. Between r=k-1 and other r>=1 the D and C prefix differences both >=L_2, hence positive after subtracting 2E. These positive D and C differences improve delta (C negative). Against r=0 use a=L_1,b=L_2,e=E. Lower delta for r=k-1 is (a+4b-e)/(2-a-4b+e), since all omitted short terms are positive in both series; upper delta for r=0 is (a+e)/(2-3a-e). Their positive-denominator cross product difference is
```
8b-2a^2-8ab+2ae-4e
>= b(8-2*(10/9)-8/9-4/3)>0.
```
Thus among predecessors the unique optimum is B_(k-1) for k>=8. Section 3 includes all responses for k>=24.

## 5. Alternating exception: short coefficients and separation

Let k=2h+1>=7. In A the regular lows L_i=i, i=0,...,h, alternate with highs H_i=h+1+i, i=0,...,h-1. In B_r the first rank is exceptional R=r, followed by the regular alternating low-high list from A's prefix (standardized and raised around r). Regular lows are below regular highs, and both lists increase. The d=1 profiles are c_1=1 for every r, t_1=3 at r=h and 1 otherwise. No B_r is monotone.

Here is the required exact table (entries c_d,t_d). We need d=3 only for r distinct from h-1,h.
```
r                  d=2         d=3
h                  (0,0)       not needed
h-1                (1,3)       not needed
h+1                (2,2)       (3,3)
2h                 (2,2)       (2,2)
all other r        (2,2)       (1,1)
```
Proof: for d=2 only AA and BB are compatible, by low-high phase on the shared order; AA always, BB iff r=h-1,h. The latter follows since the aligned first shared high must occupy the position of R, above all included regular lows and below the included regular highs. Their counts force r between h-1 and h. For AA the common lists are L_1,...,L_h and H_1,...,H_(h-1); exclusive early H_0 and late new low have two interleavings in the central gap, the other two exclusive entries lie below and above the common range. The interior starts high, with its first rank in the middle h of the interior window, hence is B_h in both cases. Both orders cancel iff r=h. For BB at r=h, both orders have interior A and cancel. For BB at r=h-1, the early exceptional rank lies below the largest shared regular low, and the late exclusive low lies between the first two shared highs; there is one joint order and its low-first interior has a late low above an earlier high, so is not A or B_r. It contributes (c,t)=(-1,1), establishing the table at d=2.

At d=3 only cross endpoints can agree. AB requires r=h-1,h (same shared phase and rank test: h-1 included regular lows and h-2 included highs). BA always agrees. Thus for the required r!=h-1,h there is only BA. Its shared lists are the regular low/high lists after deleting L_0,H_0 on the first side; the early exclusive regular low is below the common range, and the late exclusive regular high is above it. In the central gap the early H_0 interleaves with two late lows X<Y. Interior start 1 (low-first) is A iff X<H_0, and cannot be B_r since its second-to-third comparison has the opposite direction. Hence retaining the cluster requires H_0<X. Under this condition interior start 2 is B_(h-1): its first entry lies above h-1 regular lows and below X, so is not either target for the required r. With H_0<X<Y fixed, exceptional R lies in a gap not containing another exclusive entry except when r=h+1 or r=2h. For r=h+1 it lies above H_0 and interleaves with X,Y in three ways; for r=2h it interleaves with the late maximum in two ways. This gives respectively 3,2,1 surviving orders, all ending A. The rank-gap count is exact including h=3, because each shared list contains at least one regular high and low.

We also need a better uniform tail for these pairs. At any d<=k-3 (shared length >=3), only AA/BB for even d or AB/BA for odd d agree. Under a compatible endpoint order, regular early lows lie below a shared regular low, regular late lows above one; regular early highs below a shared regular high, regular late highs above one. The aligned common regular low and high prevent any mixed shuffle except early regular highs with late regular lows. The only other exclusive entry that can mix is the initial exceptional R of a first B; insert it with at most ceil(d/2)+1 choices since the common regular high separates the late lows and highs, and the early order is prescribed. More explicitly, for d=2j, AA has at most binom(2j,j) orders; BB has j-1 early regular highs and j late regular lows, giving at most (j+1)binom(2j-1,j-1). For d=2j+1, AB has at most binom(2j,j) orders; BA has j early regular highs and j+1 late regular lows, yielding at most (j+2)binom(2j+1,j). Therefore total endpoint count is bounded by
```
M_(2j)=binom(2j,j)+(j+1)binom(2j-1,j-1),
M_(2j+1)=binom(2j,j)+(j+2)binom(2j+1,j).
```
For j>=1 these satisfy M_(d+1)/M_d<4 by the factorial formula (even expression is (j+3)binom(2j,j)/2). Since M_3=11,M_4=15, the common absolute tail from d=j0 (j0=3 or 4) is at most
```
V_j0=M_j0 L_j0/(1-4/(k+j0+1))+E.
```
For every k>=31, V_3/L_2<37/100 and V_4/L_3<49/100, as exact evaluation at 31 shows; the bounds decrease by the normalized explicit factorial ratios in Section 4.

Choose r=h+1. Against all other r with c_2=t_2=2 and t_1=1, the d=3 table improves both D,C by at least L_3-2V_4>0. D is positive (already its positive leading term exceeds the tails). Against r=h use a=L_1,b=L_2,e=V_3. The lower/upper ratio comparison is
```
(a+2b-e)/(2-a-2b+e) > (a+e)/(2-3a-e).
```
The cross product difference is 4b-2a^2-4ab+2ae-4e, bounded below by b(4-2*(33/32)-4/32-4*(37/100))>0. Against r=h-1 the upper ratio is (a+b+e)/(2-a-3b-e). The cross product difference is 2b-2ab-4b^2+2be-4e, bounded below by b(2-2/32-4/(32*33)-4*(37/100))>0. Hence B_(h+1) uniquely maximizes delta among predecessors for k>=31, and Section 3 excludes every other response.

## 6. Status and remaining obligations

This proves an explicit unique solution to original Problem 6.2 at every k>=31, and all non-alternating cases at k>=24; no infinite unproved family above the cutoff. The remaining finite range is substantial: generic patterns at k<=23 and alternating exception through k=29, monotone-prefix exceptions below k=24. No extrapolation from numerical trials is used. [Checker](../sims/penney_optimal_response_agent2.py) verifies the rational cutoff inequalities and short endpoint formulas on literal cases; analytic proof above handles the unbounded range. Independent reviewers should particularly audit the alternating interior-rank table and sharper overlap bound. No claim to solve all k>=3, no new verified count.
