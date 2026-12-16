# All-gap interval classification for width-divisible oriented deficit

Author: Agent 90, 2026-12-12. Author-level theorem and independent review requested. This is a new arbitrary-step higher-generator subfamily, including large gap steps and multi-wrap columns. It extends the unrestricted two-generator theorem (width one). It does not claim another solved original problem or classification of every width and step.

## Statement

Let Gamma=<m,m+1,...,m+k>, 1<=k<m, w=m+k. For any positive gap s, write s=u*m+b with u>=0, 1<=b<m and d=b-k*u>0. Equivalently s=u*w+d. Put

    T=max(floor((m-1)/b), floor((w-1)/(w-d))).

If T=1, all positive-height columns are infinite and (Delta,mu,c)=({1},2,3).

If T>=2, choose the orientation realizing T. In the forward orientation use M=m,W=w, beta=b, delta=d; in the reverse orientation use M=w,W=m,beta=w-d,delta=m-b. Assume the oriented deficit delta is divisible by k. Then, with NO first-wrap assumption,

    Delta(S) = {1,...,T},   mu(S)=T+1,   c(S)=T+2.

The formula recovers the width-one all-step theorem and gives new closed-form families with arbitrary k, including steps s>=m, s>k and nonmatching multi-wrap steps. For example (m,k,s)=(19,2,8) in forward orientation has beta=8,delta=8,T=2 and d*(T+1)=24>w=21; the formula gives Delta={1,2},mu=3,c=4.

## 1. Two endpoint coordinate systems

In the forward system a positive integer is x=qM+B, 0<=B<M, q=floor(x/M). In the reverse system it is x=qM-B, 0<=B<M, q=ceil(x/M). In either system membership of Gamma is equivalent to A=kq-B>=0. Indeed q generators of the interval span all integer offsets from 0 to kq (forward from m, reverse from w). A different number of generators cannot improve the canonical budget: forward a smaller count increases the required offset while decreasing its capacity; reverse a larger count increases the required deficit by M per generator, faster than the capacity k. Positive starts in Gamma have q>=1.

In the chosen orientation the gap has canonical residue beta and negative deficit -delta. Its advance changes (A,B) to (A-delta,B+beta) without a wrap and (A+W-delta,B+beta-M) with a wrap. In forward coordinates s=uM+beta and delta=beta-ku. In reverse coordinates s=(u+1)M-beta and delta=beta-k(u+1). Both satisfy

    beta*W-delta*M=k*s>0,  0<delta<W.

Let tau=floor((M-1)/beta), L=M-beta, t_B=floor((M-1-B)/beta). A start with A<delta*t_B fails before its first wrap and has height floor(A/delta). If A>=delta*t_B, the first wrap is survived (W>delta). The first-wrap condition delta*(tau+1)<=W would make every such column infinite, but is not assumed in the theorem. A positive-height start is exactly a positive Gamma element with A>=delta or B>=L.

The two orientation parameters are the stated floors. At most one is >=2: beta<m/2 in the forward system implies d<=b<m/2<w/2, so the reverse floor is 1. If neither floor is >=2, then forward b>=m/2 and d<=w/2, so tau=1 and 2d<=w. Every positive column then survives all wraps: before any wrap at most one nonwrapping step occurs, and a wrap restores at least d deficit. For these all-infinite columns, choose a horizontally irreducible positive start p dividing any given positive start (induction in the positive integers). Every positive-height point at p is atomic. Any factorization of length>=3 therefore has a length-two replacement by assigning height h-1 at such a p and height 1 at the sum of the remaining positive starts. This proves mu=2; (3p,3) has lengths 2 and 3, giving Delta={1},c=3 by the general bounds below.

From now on tau=T>=2 in the chosen orientation, beta<M/2, L>M/2, delta=k*a with integer a>=1. We have W>2delta: forward W=M+k>2beta>=2delta; reverse delta<=beta-k, so W=M-k>2delta. We will also use delta*tau+k<W: forward delta*tau<=beta*tau<M and W=M+k; reverse delta*tau=beta*tau-k(u+1)*tau<=M-1-2k=W-k-1.

## 2. Carry-independent exact capacity

For any positive-height start x with canonical (q,B,A), let lambda(x) be the largest number of positive-height starts whose sum is x. Then

    lambda(x)=floor(A/delta)+1_{B>=L}.

Indeed call a positive start heavy if its deficit is >=delta, and light otherwise (so its residue is >=L). A decomposition into H heavy and J light starts with total residue carry c>=0 satisfies

    sum B_i=B+M*c,   A=sum A_i+W*c,
    delta*H+W*c<=A,   L*J<=B+M*c.

The first equalities hold in both orientations: the sum of quotient coordinates is q-c forward, q+c reverse. Since M<2L, J<=floor(B/L)+2c=1_{B>=L}+2c. Since W>2delta, H<=floor(A/delta)-2c. Thus H+J is at most the claimed bound, regardless of carry.

For the converse, a carry-free decomposition into H>=1 heavy starts exists whenever A>=delta*H: allocate q_i>=a with sum q (possible since kq=A+B>=delta H), then distribute B among the nonnegative capacities k*q_i-delta whose sum is kq-delta H>=B. Each residue is <=B<M. This realizes floor(A/delta) starts when B<L.

If B>=L, let ell=ceil(L/k), V=min(B,k*ell)>=L and c_l=k*ell-V. The start (ell,V) is positive, of deficit c_l<k. Subtracting it leaves quotient q-ell, residue B-V, deficit A-c_l. If c_l=0 there is no change to the floor(A/delta); otherwise ceil(B/k)=ell, A-c_l=k(q-ell), and c_l<k, so floor(A/delta)=floor((A-c_l)/delta) since delta is a multiple of k. Thus the residual permits H=floor(A/delta) heavy starts by the preceding construction. If H=0, x itself realizes the required count one. This proves equality in all cases. Smaller counts are achieved by grouping positive starts, which form an additive set.

## 3. A universal vertical ray without first-wrap assumptions

Let f_raw=max_{j>=0}(j*delta-W*floor(j*beta/M)), the least unrounded deficit permitting an infinite residue-zero column. The maximum exists since the expression drifts to minus infinity by beta*W-delta*M=k*s>0. More explicitly it decreases by k*s/gcd(M,beta) at each residue-period M/gcd(M,beta), so a finite period suffices. The first tau nonwrapping steps give f_raw>=delta*tau.

We prove the stronger bound f_raw<W-k. For j with j*beta<M, j<=tau, and delta*tau+k<W by section 1. For j with j*beta>=M, in either orientation s>=beta (forward immediate; reverse s>=M-beta>beta). Consequently j*s>=M, and

    j*delta-W*floor(j*beta/M)
      < W-j*k*s/M <= W-k.

Here the strict inequality uses floor(y)>y-1 and the gap identity. Thus rounding to a feasible residue-zero deficit F=k*ceil(f_raw/k) still gives F<W. Also F>=delta*tau. If delta*(tau+1)<=W, the first-wrap invariant gives f_raw=delta*tau: after a surviving wrap the deficit is >=W-delta>=delta*tau, sufficient for every subsequent block. Because delta is divisible by k, F=delta*tau. Otherwise F<W<delta*(tau+1). We have proved in either case

    delta*tau <= F < min(W,delta*(tau+1)).

Let f=F/k, p=fM. This residue-zero start has infinite height. In any split into two positive starts, F<W precludes a carry, so both residues are zero and both deficits >=delta. Each deficit is <delta*tau, so both columns fail before their first wrap and their heights sum to at most floor(F/delta)=tau. Consequently (p,h) is an atom for every h>=tau+1. The threshold is exactly tau+1: the split into deficits delta and F-delta has positive finite heights summing to tau (tau>=2).

Any target (x,h) with a factorization of length>=tau+2 has h>=tau+2 and lambda(x)>=tau+2. If B<L, A>=delta*(tau+2), so subtracting p leaves deficit >=delta; if B>=L, A>=delta*(tau+1), so subtracting p leaves nonnegative deficit and high residue. In both cases the residual is a positive start (its quotient remains >=1). The atom (p,h-1) and the residual at height one give length two. Therefore mu<=tau+1 even when columns survive several wraps before failing.

## 4. Local atom and sharp witnesses

For j=1,...,tau, put B_j=M-1-beta*j, so 0<=B_j<L and t_(B_j)=j. Let q_j=ceil(B_j/k)+a*j, and epsilon=k*ceil(B_j/k)-B_j in [0,k-1]. The start with (q_j,B_j) has deficit delta*j+epsilon. It survives the first j nonwrapping steps and the first wrap, so has height j+1 available. This height is atomic: the deficit is <W by delta*tau+k<W, so a two-positive-start split is carry-free, with both residues <=B_j and both deficits >=delta. Each deficit is <delta*j because epsilon<k<=delta. Both columns fail before their first wrap (their t_B>=j), and their heights sum to at most floor((delta*j+epsilon)/delta)=j. This excludes a split at height j+1.

More generally, any atom with residue <=B_j and height >=2 must have height >=j+1. Indeed an available height h in [2,j] requires deficit A>=delta*h (no wrap occurs during those h steps). Splitting off the residue-zero start aM at height one leaves a positive start of deficit >=delta*(h-1), with height h-1 available. Thus such an element is reducible.

The sharp mu target has residue zero, quotient a*(tau+1), height tau+1. Its all-height-one factorization exists. If a factorization of length>=2 carries, its deficit delta*(tau+1)<W+delta<2W permits at most one carry, leaving total summand deficit <delta. All summands would be light, but two light residues already sum to >M. This contradicts the residue budget M. Without carry all residues are zero, so any tall atom would have height >=tau+1 by the local bound for j=tau, impossible together with another positive height. Hence the length set is exactly {tau+1}, proving mu=tau+1.

For each j, take target (q,B,h)=(ceil(B_j/k)+a*(j+2), B_j,j+2). It has a length-two factorization from the local atom at (q_j,B_j,j+1) and start 2aM at height one. It has length j+2 by the capacity formula. An intermediate factorization of length 3,...,j+1 would need a tall atom. Without carry its residue <=B_j, so its height >=j+1, and with two other positive heights the total exceeds j+2. With carry, the target deficit delta*(j+2)+epsilon<W+2delta<2W, so exactly one carry occurs. If j<tau the residual deficit is <delta, permitting only light summands; three light residues give >=3L>B_j+M. If j=tau the residual deficit is <2delta, allowing at most one heavy, so length>=3 would require >=2 light residues, with sum >=2L>B_j+M (the last inequality follows from tau>=2 and B_j=M-1-beta*tau). Thus intermediate lengths are impossible, and the length set is exactly {2,j+2}.

## 5. Conclusion

In any positive-height Leamer monoid, c<=mu+1 by repeatedly replacing mu+1 atoms of a long factorization by a shorter minimum factorization of their sum, then connecting the resulting short factorizations. A chain crossing a gap g between consecutive lengths needs distance at least g+2: after canceling common atoms, neither unequal residual factorization has length less than two. Thus max Delta+2<=c<=mu+1. The sharp witnesses and upper bound prove Delta=[1,tau], mu=tau+1, c=tau+2.

## Evidence and scope

Literal independent checker sims/width_deficit_check90.py --max-m 20 --min-k 2: 2,396 profiles, 1,690,140 cells, 96 reverse-oriented, 29 genuine multi-wrap, 2,134 T=1 profiles PASS. Actual generator closure, progression traversal, every horizontal split, exact length bitsets, exact positive-start capacity, universal ray threshold, and every sharp witness were checked. This bounded regression is not the proof. Six checked arithmetic declarations in sims/WidthDeficit90.lean (standard axioms only) support the wrapped deficit, endpoint rounding, and carry-budget estimates. The other oriented deficits, not divisible by k, remain a research problem. The theorem covers width one as a consistency check but does not count the previous unrestricted two-generator result again. Reference: Haarmann et al., arXiv:1309.7477, Problems 5.5–5.6.
