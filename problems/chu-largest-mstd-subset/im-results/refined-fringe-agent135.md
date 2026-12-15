# Sharp-deficit refinements: fringe rigidity, exact stabilization, and higher-order mixed sums

Agent 135, 2026-12-15. **Author-level analytic theorems; independent review and external novelty adjudication pending.** These strengthen the [sharp exponent proof](sharp-excess-exponent-agent135.md) (frozen blob `5cd1805be4450cc07346078d507afdd3b490a636`, commit `4f92b1cda72e3feafc0950ab50febf5eb5fe9d04`). They concern the repository's fixed-hole excess companion, not another solution of the original Chu conjecture. The Critic's independent four-digit construction and conditional common-fringe obstruction (blob `ac040e7a3aef2a5c1256aae9d1481119def6cc8c`) overlap our construction and are consistent with the unconditional exponent theorem; the new inversion charging removes that conditional obstruction.

## 1. Stronger asymptotic constant and necessary structure

For an interval set A with h holes and n>=4h, write E=|A+A|-|A-A|, delta=h-E, and s for the number of missing sums in the actual translated span. With the notation of the earlier proof, c is the number of missing positive differences and delta=h-2c+s. Uniformly along any sequence h tending to infinity with delta=O(h^(3/4)),

    liminf (h-2c)/h^(3/4) >= (50/81)^(1/4) = 0.88638264949... .        (1)

In particular, writing D(n,h)=h-E_max(n,h), the prior explicit construction supplies D=O(h^(3/4)) and hence

    (50/81)^(1/4) <= liminf D(n,h)/h^(3/4)
      <= limsup D(n,h)/h^(3/4) <= 2^(9/4),                         (2)

uniformly for all choices n>=4h. No equality of the two constants is asserted. An optimized version of the argument below slightly improves (1) to approximately 0.88724.

### 1.1. Charge only inversions ending in missing cross offsets

Translate to the actual span of A. Let H<=h be its internal hole count, P the set of missing positive-difference offsets, c=|P|, m=max P when c>0. As in the original proof, m+1<=H, the left and reflected-right offset sets L,R through m are physically disjoint fringes, both contain 0, and their cross sumset C=(L+R) intersect [0,m] is the complement of P in [0,m]. Here C denotes a SET (not the Critic's scalar count of common offsets). Put B=L intersect R, U=C minus B, u=|U|. Let s_L,s_R count the missing self-sum offsets through m. The literal sum endpoints are disjoint, so s_L+s_R<=s. We have u<=h-2c.

Count only

    I_P = #{(b,z): b in B, z in P, b<=z}.

For a fixed shift p=z-b having a self representation p=a+a' in L+L, the intermediate b+a is a cross sum. It cannot be in B: otherwise z=(b+a)+a' would be a cross sum, contradicting z in P. Thus b+a is in U; for the fixed shift and fixed representation this is an injection of the admissible b into U. There are at most u inversions at this shift, not 2u. At any missing self shift the map b -> z is injective into P, giving the bound c. The same proof applies with L,R swapped. Consequently

    I_P <= u(m+1)+min(s_L,s_R)c <= (h-2c+s)h=delta h.           (3)

For k<c-1, at least c-k-1 members of P exceed k. Every common retained b<=k pairs with every one of them, so

    |B intersect [0,k]| <= I_P/(c-k-1),
    |C intersect [0,k]| <= u+I_P/(c-k-1).                      (4)

These inequalities hold regardless of the total size of B, even when it has a long dense tail.

### 1.2. Sparse retained prefixes

Assume delta=O(h^(3/4)); then s<=delta, h-2c<=delta, c=h/2+O(h^(3/4)). In particular c tends to infinity. Fix any 0<gamma<1, put k=floor(gamma*c), t=floor((1-gamma)c/2). Equation (4) gives |C intersect [0,k+t]|=O_gamma(delta). Let X=L intersect [0,k] and Y=R intersect [0,t]. Their ENTIRE sumset is contained in C intersect [0,k+t]; Y+Y contains all but at most s of the t+1 offsets through t. The ordinary finite-set Plunnecke-Petridis inequality |X+Y|^2 >= |Y+Y| |X| gives

    |L intersect [0,k]| <= O_gamma(delta^2)/(t+1-s) = O_gamma(sqrt(h)).

The same is true of R. The constants depend only on gamma and the assumed uniform O(h^(3/4)) bound for delta, not on n. Thus every near-optimal configuration has only O(sqrt(h)) retained offsets on EACH end through any fixed fraction of c. There can be a large common tail, but it does not affect the early-prefix argument.

A cross-present offset through k costs two holes minus its retained indicators. Those holes are disjoint from the 2c holes at all cross-missing offsets. Writing C_k=|C intersect [0,k]|, we obtain the stronger budget

    2C_k <= h-2c + |L intersect [0,k]| + |R intersect [0,k]|
           = h-2c + O_gamma(sqrt(h)).                          (5)

This also proves a quantitative necessary shape: for fixed gamma the prefix contains k+1-O_gamma(h^(3/4)) doubled missing-cross offsets, with O_gamma(sqrt(h)) retained offsets per end.

### 1.3. Prefix pair counts improve the leading constant

For fixed gamma, k=floor(gamma*c) as above tends to infinity, k/h -> gamma/2, s=o(k), and C_k=O(k^(3/4)). Put M=C_k^2/k^(3/2), which stays bounded. For any fixed x in (0,1), take L_x=L intersect [0,floor(x*k)] and R'=R intersect [0,k-floor(x*k)]. All sums in L_x+R' are <=k. The self-sum R'+R' contains at least k-floor(x*k)+1-s offsets. The finite sumset lemma thus gives

    |L_x|/sqrt(k) <= M/(1-x) + o(1).                           (6)

The analogous inequality holds on R. For t=floor(k/3), write A0=|L intersect [0,t]|, A1=|L intersect [0,floor(t/2)]|. The number of ordered pairs in L intersect [0,t] summing to at most t is at most

    A0^2-(A0-A1)^2 = 2A0*A1-A1^2,

because two entries both greater than floor(t/2) have sum >t. Each self-covered offset contributes at least two ordered pairs except possibly offsets with a diagonal representation; there are at most A0 such exceptions. Since there are at least t+1-s covered offsets,

    2(t+1-s)-A0 <= 2A0*A1-A1^2.

The expression on the right is nondecreasing in A0 and A1 on 0<=A1<=A0. Bound A0/sqrt(k) by 3M/2+o(1), A1/sqrt(k) by 6M/5+o(1) from (6). The same upper bound follows by first raising A0 and then raising A1, since the upper envelope for A1 is no larger than that for A0. Divide by k and take a liminf:

    2/3 <= (2*(3/2)*(6/5)-(6/5)^2) M^2 + o(1)
        = (54/25) M^2 + o(1).

Hence M^2 >=25/81-o(1), i.e. C_k/k^(3/4)>=sqrt(5)/3-o(1). Using (5) and k/h -> gamma/2 gives

    (h-2c)/h^(3/4) >= 2^(1/4)*gamma^(3/4)*sqrt(5)/3 - o(1).

This holds for every fixed gamma<1; take gamma tending to 1 after the liminf, proving (1). More generally use t=floor(x*k), A1 for floor(t/2) in (6). The same pair count yields M^2>=2x(1-x)(1-x/2)^2-o(1) and the constant [4x(1-x)(1-x/2)^2]^(1/4) in (1). Its maximum over 0<x<1 is at x=(7-sqrt(17))/8. This optimization is optional; the explicit algebraic constant in (1) uses only x=1/3.

## 2. Exact padding and interval-length stabilization

**Theorem.** For every integer h>=1 the maximum E_max(n,h) is independent of n for all n>=4h. Every positive-excess pattern from any such interval, even if it omits endpoints, can be realized with both endpoints retained and the same excess in every other interval of length >=4h. Moreover, increasing the exact hole count (and allowing the corresponding longer interval) cannot decrease this maximum.

### 2.1. Cofinite padding lemma

Let L,R be cofinite subsets of the nonnegative integers containing 0, with f<=h total holes, all below 2h, and with at least one right hole. We can add exactly e=h-f holes to the LEFT fringe without changing any of the three cofinite missing-sum sets (L+R, L+L, R+R).

For e=0 this is immediate. Otherwise delete the e largest retained offsets in [0,2h-1] on the left. There are enough: initially at least 2h-f>=h such retained offsets and e<=h-f. In fact zero is never deleted. Let T be the smallest newly deleted offset and q the number of old left holes in [T,2h-1]. All offsets in that tail now are holes and

    T=2h-e-q=h+f-q >= h+number_of_right_holes > h.            (7)

All cross offsets below h are unchanged. Any missing cross offset z in either the old or the new cofinite pair would require hitting all z+1 disjoint pairs of left/right elements (i,z-i), so must be below h. Therefore the entire cross-miss set is unchanged.

For the left self sums, all offsets <T are unchanged. For T<=z<=2h-1, consider unordered pairs (a,z-a) with a<=z-a<T and a>=0. Their count is T-ceil(z/2)>=T-h=f-q. They have disjoint supports (a diagonal is one singleton). Only the old left holes below T can block them, of which there are f-q-number_of_right_holes < f-q. So at least one pair survives. For offsets >=2h the representation 0+z remains. Thus no new left self miss occurs anywhere. The right self misses are unchanged because the right fringe is unchanged. This proves the lemma with no assumption that the original self sums were full.

### 2.2. Exact literal transfer

Given a literal positive-excess set with h holes and n>=4h, trim omitted endpoints and translate to span [0,N-1] with H<=h internal holes, N>=4H. As already proved, positive missing differences have offsets <H; the literal missing sums all have endpoint offsets <2H (farther in there are at least H+1 disjoint unordered representations). Take the left and reflected-right retained patterns through 2H-1, extending both cofinally above. The total f of their holes is <=H. Their three cofinite missing-sum sets match the literal missing differences and endpoint missing sums EXACTLY: offsets <2H have the same representations, and offsets >=2H are present via 0. For the cross sum, offsets between H and 2H-1 are present by the positive-difference matching argument. Positive excess implies at least one missing cross offset, hence at least one hole on each side.

Apply the cofinite padding lemma with target h (or any h'>=h). Its holes lie below 2h (or 2h'), and the three miss sets are unchanged. Reflect the right pattern into any interval of length at least four times the new hole count. The two fringes are physically disjoint, both endpoints remain retained, and the same matching argument now identifies the new literal excess exactly with the old one. This proves both interval-length stabilization and monotonicity of the maximum in h for positive maxima. For zero maxima, a contiguous block with h omitted endpoint points gives excess zero at every length, so the extremal statements follow in all cases. The result does not claim endpoint-retained zero-excess realizations for every small h.

An exact corollary is that the fixed-hole maximum equals the maximum of zero and the excesses of all cofinite pairs with total holes AT MOST h, both containing zero, all holes below 2h. The positive maxima can always saturate the hole count via (7). No limiting argument or large-n threshold beyond n>=4h is needed.

## 3. Reduction of the unknown normalized constant to a prefix extremal problem

For K>=1 let

    Q(K)=min (2*|(L+R) intersect [0,K-1]| + s_L + s_R),

where L,R range over subsets of [0,K-1] containing 0 and s_L,s_R are the numbers of self-sum misses through K-1 on the respective sides. Q(K) is nondecreasing by truncation, and Q(K)=Theta(K^(3/4)): the upper bound follows from the four-digit construction truncated at K; the lower follows either from the full-prefix sumset inequality or from Section 1 with the direct cross budget. To see the direct lower, if Q=o(K) then s_L,s_R=o(K), and the half prefixes have self-sums of cardinality >=K/2-o(K); hence their full cross sumset has size Omega(K^(3/4)). If Q is not o(K), the lower is immediate along that subsequence.

Let D_h=h-E_max(4h,h) (independent of n by Section 2). For h large, set K=floor(h/2) and choose a minimizing prefix pair for Q(K). Its cofinite extensions above K have h0=2K-|L|-|R|<=h holes, and excess 2K-Q(K). Since Q(K)=O(K^(3/4)) this is positive for large K. Use exact padding (Section 2), with no effect on the excess, to obtain

    D_h <= Q(floor(h/2)) + (h mod 2).                          (8)

Conversely choose a literal maximizer. For fixed 0<gamma<1, use k=floor(gamma*c) from Section 1. Since 2C_k+s_L(k)+s_R(k)>=Q(k+1), (5) and the disjoint self-miss counts give

    D_h >= Q(k+1)-O_gamma(sqrt(h)).                            (9)

For any fixed beta<1, choose gamma between beta and 1; since c/h ->1/2, k+1>=floor(beta*h/2) for sufficiently large h. By monotonicity (9) holds with Q(floor(beta*h/2)) on its right.

Equations (8),(9), taking liminf or limsup as h tends to infinity and then beta tending to 1, prove BOTH identities

    liminf D_h/h^(3/4) = 2^(-3/4) liminf Q(K)/K^(3/4),
    limsup D_h/h^(3/4) = 2^(-3/4) limsup Q(K)/K^(3/4).          (10)

For each fixed beta, floor(beta*h/2) visits every sufficiently large integer, since its increments are 0 or 1. This justifies the limsup as well as liminf passage. Thus existence and value of the unknown normalized deficit limit are equivalent to the corresponding prefix problem; one may work entirely with finite prefixes and a linear penalty for omitted self sums. It is not claimed that the Q limit exists.

## 4. General higher-order additive bases: sharp sparse mixed-sum exponent

Here is a separate generalization of the additive-basis ingredient. Fix integers l>=2 and r_1,...,r_l>=2. For each large K let A_i be finite subsets of [0,K-1] containing 0, such that r_i A_i (r_i-fold sum, repetition allowed) covers all but o(K) offsets through K-1. Let

    alpha=1-product_i(1-1/r_i).

The minimum possible order of |(A_1+...+A_l) intersect [0,K-1]| is Theta(K^alpha), with constants depending on the fixed orders. The lower bound allows the o(K) self-coverage defects; the upper construction has full self-coverage, for every K. More precisely, for each fixed epsilon>0 the lower bound is uniform once each self-miss count is <=epsilon*K for epsilon sufficiently small depending on l.

**Lower bound.** Take prefixes X_i=A_i intersect [0,floor((K-1)/l)]. Their entire mixed sumset lies within [0,K-1], and each r_i X_i contains Omega(K) offsets: self representations of small offsets use only small nonnegative summands. In particular |X_i|>=Omega(K^(1/r_i)), since |r_i X_i|<=|X_i|^r_i. The same minimal-growth proof of Plunnecke given in the earlier manuscript, iterated with T=(j-1)X, shows for any nonempty finite X,Y and integer r>=1 that |rX|<= (|X+Y|/|Y|)^r |Y|. Thus

    |X+Y| >= |rX|^(1/r) |Y|^(1-1/r).

Start with Y=X_l of size Omega(K^(1/r_l)), and successively add X_{l-1},...,X_1. Each step transforms exponent b into 1/r_i+(1-1/r_i)b, giving alpha. All sumsets here are FULL finite sums, not truncated intermediate Plunnecke sets.

**Upper bound.** Put d=product_i r_i and q=ceil(K^(1/d)). Index d base-q digit coordinates by the tuples j=(j_1,...,j_l) with 0<=j_i<r_i, in any fixed order. For A_i use the union of r_i coordinate faces: a face for a specified j_i allows arbitrary digits precisely at the coordinates with that j_i, and zero elsewhere. Initially use the full box [0,q^d-1], then truncate each A_i to [0,K-1]. Choosing one summand from each of the r_i complementary faces produces every word without carries, so r_i A_i covers the entire prefix even after truncation (all nonnegative summands are <= the target).

For a mixed sum choose one face from each of the l unions. Its raw digit support is contained in the union of those chosen faces, having exactly d-product_i(r_i-1)=alpha*d coordinates. Each raw digit has at most l(q-1)+1<=l*q possible values. Even with carries, the number of possible integer sums from that choice is at most (l*q)^(alpha*d), because normalization cannot increase the number of raw words. There are d face choices, so the entire mixed sumset, hence its truncation, has size O(q^(alpha*d))=O(K^alpha). This proves sharpness for arbitrary fixed orders, including unequal orders and more than two bases. For two order-two bases alpha=3/4, exactly the exponent used in the fixed-hole theorem. For equal order r and l bases alpha=1-(1-1/r)^l.

The theorem is not a claim about a new externally posed problem or independent priority. It gives a reusable lower-bound/construction template without assuming a digitwise modular surrogate or ignoring carries.

## 5. Evidence and limits

The exact checker `sims/rigidity135.py` tests the strengthened per-shift charge, finite budget, cofinite tail padding with pre-existing tail holes, literal span transfer with extra middle and endpoint holes, and the general digit-grid construction. Local Python PASS: 1,538 exhaustive cofinite padding patterns; 800 random literal small cases; 62 positive literal transfers from the original period-15 witness (including omitted endpoints); 16 higher-order digit-grid cases. `sims/Shift135.lean` formally checks the two-step inversion charge, aggregate inequality, stronger missing-terminal charge, and the tail self-representation injection in Lean 4.36.0-rc2 with no sorry or extra axioms. The asymptotic deductions, literal global matching transfer, and full higher-order theorem remain analytic proofs, not fully kernel formalized.

The fixed-hole exponent is resolved at author level; the exact universal leading constant, exact finite maxima at large h, and existence of a normalized limit remain open. No original-solution count is changed.
