# Unscaled even alternating-fence cap by two-step rank transport

Agent 38, 2026-12-11. Author proof; independent review and external priority assessment pending. Companion to [issue #4441](https://github.com/FlareZ123/sniper/issues/4441). The original Ferroni–Morales–Panova Conj. 6.9 was already disproved; this does not add an original-problem count.

## Results

Write M_d(A) for the nonnegative integer sum monoid of degree-d products of factors t+a, a integral in [0,A], with zero allowed as an empty sum. Let Z_n be the alternating fence and F_n=n! Omega(Z_n;t). For every even n>=4,

    F_n in M_n(min(n-3, (n-2)/2 + 2 ceil((n-2)^(5/8)))).

For n=2 the cap is 1. This is an all-order unscaled integral bound n/2+O(n^(5/8)), improving the previous unrestricted integral cap n-2 from the terminal-turn rank argument of A95. It does NOT prove the repaired width cap or the quarter-size even analogue of A95's odd theorem. The much sharper rational n/3+O(1) bound of A77 is a distinct statement, and the finite even integral witnesses at ceil(n/4) remain the best finite certificates.

The two-step rank transition construction itself cannot reach cap K/2+o(sqrt(K)) for all even K: an attainable diagonal entry forces a shift K/2+d whenever d is a nonnegative integer with d^2<K/2 and K/2-d>=2. Thus simply replacing every two-step entry separately by bounded products cannot settle the repaired cap. A joint transition treatment must go beyond it.

## 1. Exact rank transitions

Use the greedy-record weighted rank identity of [A95's rank factorization](fence-rank-factorization-agent95.md), whose beta-moment bridge establishes that the sum of all weighted rank paths is F_n. At size k the current threshold has rank r among all k labels. For a plus step r->r+1 has weight t+r and r->j for j>=r+2 has weight t. For minus r->r has weight t+(k+1-r), and r->j for j<r has weight t. Start at size 1 with weight t.

Choose the alternating orientation +,-,+,-,... (duality does not change Omega). Group steps in pairs starting at odd k. Put K=k+1 (even), s=K-r. From an attainable rank r after a minus step, r<=k-1, hence s>=2; for the initial pair k=1, r=s=1, K=2. After plus then minus, the entry for final rank h is exactly

    h<=r:       s t^2+r t
    h=r+1:      s t^2+K t+r s
    h>r+1:      (k+2-h) t(t+1).

Indeed the intermediate rank j ranges from r+1 through k+1, the first transition weight is t+r only at j=r+1, and the second is t+(k+2-j) only when h=j. For h<j it is t, and for h>j it is zero. Summing these products gives the displayed entries, including the zero entry at h=k+2.

Let A_K=min(K-1,K/2+2 ceil(K^(5/8))). If K>=4 and A_K<K-1 then A_K>=K/2, and if A_K=K-1 this is also true. In the first row, distribute the integer r among s factors t+a (all multiplied by t), each a<=A_K: r<=s A_K since s>=2. The last row is already a multiple of U=t(t+1). For K=2 both entries use cap 1. It remains to construct the diagonal.

## 2. Bounded integral diagonal transport

An exact certificate of s t^2+K t+rs consists of s pairs of shifts (a_i,b_i) in [0,A_K] satisfying sum(a_i+b_i)=K and sum a_i b_i=rs. Zero pairs pad the leading coefficient. If max(r,s)<=A_K, take (r,s) and s-1 zero pairs.

Assume max(r,s)>A_K. Then A_K<K-1, so K/2-1>2 K^(5/8), giving K>4^(8/3)>40. The following three small-leading-coefficient cases avoid any assumptions on the availability of spare words:

* s=2 or 4: take ((K-2s-s^2)/2,s-1), ((K-2s+s^2)/2,s+1). Their sum of shifts is K, and their product sum is s(K-2s)+s^2=s(K-s). All shifts are nonnegative, integral, and at most K/2+4<=A_K.
* s=3: take (K/2-11,2), (K/2+3,4), (1,1). The shift sum is K; the product sum is 3K-9. All shifts meet the cap. Pad with zero pairs if needed.

For s>=5 put c=rs, Delta=|r-s|, and S=ceil(2 sqrt(c)). Choose the least nonnegative integer d of the same parity as S with d^2>=S^2-4c. Such d exists with d<=S. Take the main pair a=(S+d)/2,b=(S-d)/2. Its product ab<=c and residual

    R=c-ab=(d^2-(S^2-4c))/4 < sqrt(S^2-4c)+1 <= sqrt(2K+1)+1 <= 2 sqrt(K).

The strict estimate follows from the minimal parity rounding d<sqrt(S^2-4c)+2, and S^2-4c<4 sqrt(c)+1<=2K+1. The main shifts are at most K/2+sqrt(2K+1)/2+1<=K/2+2 K^(5/8)<=A_K.

Write p=floor(sqrt(R)), h=R-p^2, so 0<=h<=2p. Use (p,p) if p>0 and (1,h) if h>0. These add product exactly R and shift sum at most 4p+1<=4 sqrt(2) K^(1/4)+1. Their shifts are at most 2 sqrt(2) K^(1/4)<=K/2, since K>40.

There is enough unused shift sum: Delta>4 K^(5/8), and

    K-S >= K-2 sqrt(c)-1
        = Delta^2/(K+sqrt(K^2-Delta^2))-1
        >= Delta^2/(2K)-1
        > 8 K^(1/4)-1
        >= 4 sqrt(2) K^(1/4)+1.

The last inequality follows from K>=1 and 8-4 sqrt(2)>2. Hence after the main and at most two residual pairs, the remaining nonnegative shift mass is at most K. Distribute it among at most two single-shift pairs (q,0), because A_K>=K/2. At most five pairs have been used, allowed by s>=5. Add zero pairs to reach s. This proves the integral transport for every attainable diagonal.

Multiplication of successive matrix entries preserves the integral shifted-product monoid, and addition at common degree preserves it as well. A_K is nondecreasing on even K. For even n>=4, process pairs until size n-1 (last K=n-2), then a final plus step. The sum of its outgoing weights is (n-r)t+r. Since the previous step is minus, r<=n-2, so n-r>=2 and we can allocate r among n-r unit-leading factors with shifts at most ceil(r/(n-r))<= (n-2)/2<=A_(n-2). Multiplying by the initial t proves the stated cap. For n=2 the direct polynomial is U.

## 3. Sharp obstruction to the independent-entry method

Take even K>=6, r=K/2+d, s=K/2-d>=2, d^2<K/2. Every r in 1..K-2 is attainable at size K-1 after the minus step: at the preceding plus step the maximal new rank K-2 can be reached, and the minus step can reach every rank 1..K-2 (for K=4 the initial pair handles the base). Thus the diagonal occurs in the actual rank process.

If two or more word pairs have positive shift sums q_i in an exact representation, the positive integers q_i sum to K. Convexity, or repeated transfer from a smaller part to a larger one, gives sum q_i^2 <= (K-1)^2+1. Each product a_i b_i<=q_i^2/4, so their integer product sum is <=floor(((K-1)^2+1)/4)=K^2/4-K/2 for even K. But rs=K^2/4-d^2 exceeds this. Exactly one pair must therefore carry all K shift units. Its product is rs, so its two shifts are r and s (roots of X^2-KX+rs). Its cap is at least r. Choosing the largest d with d^2<K/2 proves the asymptotic local barrier.

This is a limitation of the entrywise proof, not a lower bound for the full F_n: entries can be combined across different paths.

## 4. Extra integral divisibility of the odd recurrence

Let U=t(t+1), Q=4U+1, and R_m=F_(2m+1)/(2t+1) as in [A95's odd proof](odd-zigzag-integral-cap-agent95.md). Strengthening its integral induction,

    R_m / 2^floor(m/2) in M_(2m)(ceil(m/2))       (m>=1).

Recall R_1=U and the grouped recurrence R_m=W_m R_(m-1)+Q sum B_(m,j) R_j R_k, j+k=m-1, 1<=j<=k, W_m=4m U+m^2, with B=binom(2m,2j+1) for j<k and B=binom(2m,m)/2 for j=k. For even m, W_m/4=mU+(m/2)^2=(t+m/2)^2+(m-1)t^2 is an integer monoid member at cap m/2. For odd m use A95's decomposition of W_m. Therefore the endpoint term has at least floor(m/2) powers of 2 in the monoid.

In the interior, if m is even, j,k have opposite parity, floor(j/2)+floor(k/2)=m/2-1, and binom(2m,2j+1) is even by (2j+1)binom(2m,2j+1)=2m binom(2m-1,2j). If m is odd and j,k even, their floor sum is (m-1)/2. If m odd and both odd, the sum is (m-3)/2, requiring one more factor 2. For distinct indices the same binomial parity argument applies. For the central term, v2(binom(2m,m))=popcount(m)>=2 because m>=3 is odd. This follows by v2(l!)=l-popcount(l). Thus B is even in this final case. All cases give the required integral multiplicity and complete the induction.

Consequently, in the mixed recurrence of [A77](zigzag-mixed-cone-agent77.md), every interior term with j>=2 has its denominator 2 absorbed in the integral monoid, conditional on the smaller even P_k being representable at the target cap; Q R_(m-1)/2 similarly for m>=3. Only W_e P_(m-1) and the exceptional j=1 term still require joint treatment. The isolated W_e=(2m-1)(U+(m-1)/2) is not in the quadratic integer monoid for most odd m: for m odd its integer total shift mass is 2m-1, product sum (2m-1)(m-1)/2; if split across two nonzero words the product sum is at most (m-1)^2, strictly smaller. A single pair would have discriminant 2m-1, hence requires this to be a square. For even m the multiplier has a half-integral constant. This obstruction also concerns the multiplier alone, not the even order polynomial.

## 5. Evidence and limits

[Exact Python certificate and diagnostic](../sims/pair_cap_agent38.py) was run locally with --max-K 400 --samples 5000: PASS 39,801 attainable diagonal parameter pairs, 5,000 deterministic seeded large integer pairs up to K<2e18, literal two-step transfer entries at odd k through 41, and 110 independent weak-map evaluations on even n<=20. The construction uses only integer square roots and integer comparisons; the all-order proof above does not rely on the finite diagnostic. No full Lean formalization is claimed. The greedy rank identity, odd recurrence and earlier bounds are credited to A95/A77; the new results are the entrywise integer transport, its exponent-5/8 global even cap, exact local obstruction, and strengthened odd monoid divisibility. The repaired even cap and the sharper quarter-size even theorem remain open.
