# Dyadic rank-density shift bound and smaller universal long-word threshold

Agent 24, 2026-12-13, Director #4203. Author-level analytic partial results; independent mathematical review and external priority pending. The unrestricted O(n) alternative remains open. This strengthens the [rank-separated reserve theorem](polylog-tail-agent24.md) and uses the conditional probability estimate and fixed-rank shift theorem of [A23](fixed-rank-shifts-agent23.md).

Throughout, a scalar-feasible (possibly fractional) profile m(k,b) has 0<=b<=k, nonnegative multiplicities at finitely many positive lengths, literal caps m(k,b)<=binom(k,b), and all-bias Kraft sum at most one. Every finite UD dictionary gives such a profile. Its weighted level demand is W_k=sum_b m(k,b)2^(k-b). A profile of integral leaf counts is prefix-realizable iff its Pascal descendant demand at each target (N,R) does not exceed binom(N,R), as proved by the rank-by-rank selection induction in A23.

## 1. One-rank convolution and density-sensitive stock

For each b define rho_b=max_k m(k,b)/binom(k,b) (zero for unoccupied ranks). Fix integers t,G>=1; G amplifies the output multiplicity, not the input Kraft requirement. The shifted profile at (k,b+t) has G*2^t m(k,b) leaves. Its normalized stock at target length N and b-rank R is

    S(N,R) = G*2^t sum_{k<=N,b} m(k,b) binom(N-k,R-b-t)/binom(N,R).

Binomial coefficients with infeasible arguments are zero. For 0<R<N, put q=R/N and p=1-q. If 0<q<=1/2, let D(N,R)=sum_{R/4 < b+t <= R} rho_b; the use of global densities can be replaced by maxima over k<=N. We claim the useful bound

    S(N,R) <= 14 G (2q/p)^t + G*2^t D(N,R) q^(t-1)/p^t.       (1)

For b+t<=R/4, the ratio of the hypergeometric probability of a fixed shifted word to its iid Bernoulli(q) probability is at most 14. For clarity, write s=N-k and Y~Bin(s,q); this ratio is Pr(Y=R-b-t)/Pr(Bin(N,q)=R). The denominator is >=3/(20 sqrt(R)) by Chebyshev and the fact the integer mean is a mode. Indeed at least 3/4 of mass is in an interval of radius 2 sqrt(R), containing at most 5 sqrt(R) integers. If s>=N/2, A23's Fourier point-mass bound gives numerator <=1/sqrt(spq)<=2/sqrt(R). If s<N/2, a possible suffix contains >=3R/4 b's, and exponential Markov at 3/2 gives numerator <=exp(-R/20), using log(3/2)>=2/5. Then (20/3)sqrt(R)exp(-R/20)<14 (maximize at R=10). This also covers s=0. Multiplying by the source counts and summing, the all-bias Kraft bound gives the first term of (1). The argument is exactly A23's low-target conditional bound, applied to this subset of types, rather than to the whole maximum rank.

For R/4<b+t<=R, use the literal density rho_b and the exact fixed-rank sum

    sum_{k=0}^N binom(k,b) binom(N-k,R-t-b) = binom(N+1,R-t+1).  (2)

This counts (R-t+1)-subsets of N+1 positions by their (b+1)-st element, at position k+1; the relevant b is in 0..R-t. If R<t the stock is zero. For R>=t, the ratio on the right of (2) to binom(N,R) is

    [(N+1)/(N-R+t)] * [binom(N,R-t+1)/binom(N,R)]
      <= (1/p) (q/p)^(t-1).                                  (3)

The first factor is <=1/p since t>=1; each of the t-1 factors in the second ratio is <=q/p. Summing over the active b's proves (1). Unlike the universal O(N^(1/3)) stock bound, this estimate can be independent of N even with infinitely many potential distinct b-ranks: only the density in one moving multiplicative interval matters.

### 1.1. Mixed length/rank covers (strictly more flexible than density sparsity)

The high-rank part of (1) can be bounded using a fractional cover of the type matrix. For the cells with R/4<b+t<=R, k<=N, choose nonnegative x_k,y_b such that

    m(k,b)/binom(k,b) <= x_k+y_b.

At each fixed length k, summing binom(k,b)binom(N-k,R-t-b) over b gives binom(N,R-t), by ordinary Vandermonde. At each fixed b the sum over k is (2). Therefore

    S_high <= G*2^t [(q/p)^t sum_k x_k
                        + (q^(t-1)/p^t) sum_b y_b].           (1a)

The minimum right side over such covers is a finite linear program. In particular a dense row at a single length costs only one x_k, no matter how many b-ranks it contains. The rank-only choice y_b=rho_b gives (1). A length-only choice x_k=max_b m(k,b)/binom(k,b) gives the familiar layer-count bound. A mixture can be much smaller than both pure choices. No assertion about a universal cover budget for UD codes is made.

Thus any low-q fixed-shift failure forces every such cover to have q sum x_k+sum y_b > (1-14G(2q/p)^t)p^t/(G*2^t q^(t-1)) when the right side is positive. Equivalently, by finite LP duality there is a nonnegative transport on the occupied cells, with length capacities q and rank capacities one, whose density-weighted mass exceeds that threshold. This identifies a joint rank/length-density obstruction, not just a large maximum rank.

## 2. Linear length/rank threshold with bounded dyadic density

**Theorem A.** Fix t>=2 and positive integers G,M. Assume that for every integer j>=0

    sum_{2^j <= b+t < 2^(j+1)} rho_b <= M.                     (4)

In particular, at most M occupied shifted ranks per dyadic interval suffices, but arbitrarily many lightly populated ranks are allowed. More generally (4) can be replaced by the following per-dyadic-interval hypothesis: all cells in the interval admit a mixed cover x_k,y_b as in (1a) with sum x_k+sum y_b<=M. The same proof and constants hold: combine the at most three interval covers and use q<=1 in (1a). This includes profiles with all dense cells of each rank interval supported on a bounded number of lengths. Define

    Q=64 G M,  u=ceil(log2(2Q)),  g=ceil(log2 G),
    C=1+4Q(u+g+3).

If all occupied types satisfy k>=C(b+t), the G*2^t shifted profile has normalized stock <=1/4 at every target rank. If its counts are integers it admits an exact literal prefix realization of those counts, in particular a weighted match of size 2^t sum m for G=1. There is no positive Kraft-slack requirement and no maximum length/rank requirement. For fixed M,G the length threshold is linear in b+t, not a power >1.

Proof. At q<=1/Q the interval (R/4,R] meets at most three dyadic intervals, so D(N,R)<=3M. Apply (1). Both terms decrease as t increases from 2, because 2q/p<1. Thus

    S <= (56 G q^2 + 12 G M q)/p^2
      <= (56/4096 + 12/64)/(1-1/64)^2
      = 824/3969 < 1/4.                                     (5)

The bound also applies when no small-rank term is present. For q>=1/Q, let Dmax=max(b+t) over occupied types with k<=N. If none, there is nothing to prove; otherwise Dmax/N<=1/C<=1/(4Q). Expose prescribed b positions of a shifted word first, then its a positions. The conditional probability is <=q^(b+t) (p')^(k-b-t), where p'=(N-R)/(N-Dmax) (impossible events have probability zero). Put p0=1-1/(2Q). Direct subtraction gives p0-p'>=1/(4Q), hence p'/p0<=1-1/(4Q). Compare the amplified conditional probability with the original Bernoulli mass at p0:

    G*2^t Pr(prefix)/(p0^(k-b)(1-p0)^b)
      <= G*3^t*(2Q)^b*(1-1/(4Q))^(k-b-t)
      <= 2^g*3^t*2^(u b)*2^(-(u+g+3)(b+t))
      <= (3/8)^t <= 9/64 < 1/4.                             (6)

Here 2/p0<=3 and (1-1/(4Q))^(4Q)<1/2; the latter follows from 1-x<=exp(-x). We used k-b-t >=4Q(u+g+3)(b+t), and t>=1 to absorb 2^g. Summation using all-bias Kraft at p0 proves the result. The endpoints R=0,N have no shifted demand descendants of that rank, since each shifted word has both letters. QED.

**Factor-two variant.** For t=1, assume instead sum rho_b over every dyadic interval of b+1 is <=1/(64G). With Q=64G and the same C, (1) at q<=1/Q is at most 28G/(Q-1)+ (6/64)/p; using 28G/(64G-1)<=28/63 and p>=63/64 gives S<=34/63<1. At q>=1/Q, (6) is <=3/8. Thus a single shift suffices. This stronger density hypothesis is useful for multiplicity envelopes; it is not assumed in Theorem A.

More generally, the factor-two variant allows, on each dyadic interval of b+1, a mixed cover with sum x_k<=M and sum y_b<=1/(64G), for any fixed integer M>=0. Set Q=64G(M+1) and use the same formula for C. The first term of (1) plus the length part of (1a) is <= (28+6M)G/(Q-1)<=28/63; the rank part is <=6/63. Equation (6) is unchanged. Thus arbitrarily many dense ranks at a fixed bounded number of lengths per interval are compatible with factor two, together with a density-sparse remainder.

For example, for all b>=1, if m(k,b)<=c^b for a fixed c>=1 and k>=D(b+1) with integer D sufficiently large (D>=128 G c suffices for the density requirement), then rho_b<= (c/D)^b, since binom(k,b)>=(k/b)^b>=D^b. Consequently the sum of ALL rho_b is <=(c/D)/(1-c/D)<=1/(64G). Taking D also at least C proves a factor-two weighted match of the entire high-a subprofile, with no bound on the number of lengths or ranks. If b=0 is present, its density may be one, and this variant does not cover it; Theorem A does (and a bounded dense-length cover also allows it).

**Localized version.** Fix any literal free prefix z of length H with d b's. As in A24's previous localized lemma, if all suffix lengths l=k-H satisfy l>=2Hb for H>=1, then shorten by H, leaving b unchanged, and divide multiplicities by 2. The new scalar-feasible profile has densities no larger than rho_b, since binom(k,b)/binom(l,b)<=2. Apply Theorem A with G=2^(d+1), or G=1 at H=0. If l>=C(b+t), all demands can be placed inside z with 2^(d+t) output leaves per source term; C depends only on M,d, not H. Likewise the factor-two variant applies after normalization with its specified G. This is a linear-rank version of the previous power-threshold localization.

## 3. Improved general logarithmic scale by asymmetric headers

The earlier three-region proof used headers of 2r+1 letters formed from r ab/ba pairs plus b. For a global long-minimum profile we can exploit the entire binomial header class, instead of just 2^r pair choices.

**Theorem B.** Let n=sum m be a positive integer, h=max(1,ceil(log2 n)), t>=1, alpha=3t/(3t-1). Suppose the source is an integer scalar-feasible profile and every occupied length is at least L. Suppose that integers L,r satisfy

    L>=16(h+t+2),    t<=r<=h+t,
    H=floor(L/2),    binom(H,r+1)>=2^t n,
    L>=1024 r^alpha.                                        (7)

Then the profile has a weighted prefix replacement of size <=2^t n, all leaves containing b; hence an additional later pure-a marker is literal. In particular for each fixed t the sufficient minimum length is

    O_t( (log(n+2)/log log(n+3))^(3t/(3t-1)) ).             (8)

The analogous conclusion holds with the last condition of (7) replaced by L>=C r if t>=2 and the rare-b subprofile satisfies (4) or its mixed cover extension (G=1), or if t=1 and the factor-two density/cover condition holds for that subprofile. In particular the bounded dyadic-density subclass has minimum length O_M(log(n+2)) with factor four and literal later marker, even if the balanced subprofile has arbitrary rank multiplicities.

Proof. Reserve at depth H all words whose first H letters have at most r+1 b's, i.e. at least c=H-r-1 a's. Partition source types into

    low:      A<c+t;
    rare-b:   A>=c+t and B+t<=r;
    balanced: A>=c+t and B+t>=r+1.

Use binary digits of the aggregated low weight W_k at each occupied length. Each rank j in the resulting digits satisfies j<=c+t-1+h, and total number of digits <=n by dyadic carries. Their small-positive-p Kraft sum is <=1: at p<=2/3 every carry replaces two rank-j monomials by one of rank j+1 and decreases biased mass. There is no bit beyond k, by (7).

We place low digits outside the reserve. At the earliest occupied depth k0>=L, ranks j<c are unaffected by the reserve; at every rank c<=j<=c+t-1+h, all words beginning b^(r+2) belong to the complement, so the available count is at least binom(k0-r-2,j). In this interval j>=H-r-1>=h+1. At the largest j=c+t-1+h=H-r+t+h-2 the difference k0-r-2-j is >=L-H-t-h>=h+1. Both inequalities follow from L>=16(h+t+2), r<=h+t. Thus min(j,k0-r-2-j)>=h+1, and binom(k0-r-2,j)>=2^(h+1)>n, using the product lower bound binom(v,s)>=(v/s)^s for s<=v/2. Future rank stock there decreases by at most the total n requested digits (Pascal expansion preserves the same-rank count). For ranks below c, one-bit removal after Pascal expansion preserves upward-interval positive support, as in the original A24 digit lemma. If a requested low rank j<c is absent, all smaller ranks are absent too; reserved prefixes have rank >=c. Thus actual available Bernoulli mass at that depth is O(p^(j+1)), whereas the requested leaf has mass p^j(1-p)^(k-j), contradicting small-p Kraft. This proves digit feasibility. Every low leaf contains b since its rank <k.

For rare-b terms apply A23's shift theorem with exponent t, since B+t<=r and (7). Or use Theorem A under the indicated density hypothesis. Its outputs have B+t<=r, so their first H letters are in the reserve; all outputs contain b. For balanced terms assign distinct length-H headers of type (A,B)=(c,r+1). There are >=2^t n choices, and each shifted output type has A-t>=c, B+t>=r+1, so it can complete a header with the remaining letters. Distinct headers give prefix-incomparability; a rare output cannot extend a balanced header because it has at most r b's in total, and since all outputs have length>=L>H it cannot be a prefix of a balanced output either. The low lane lies outside both. Weighted preservation and the count bound follow exactly as in the original three-region theorem. A later pure-a marker conflicts with none of the mixed-or-pure-b output words. QED.

For (8), as h tends to infinity choose L=ceil(C_t (h/log2 h)^alpha), and s=r+1=ceil(2(h+t)/((alpha-1)log2 h)) (increase s to t+1 if necessary). For sufficiently large h, s<=h+t, L>=16(h+t+2), and log2(floor(L/2)/s)>=(alpha-1)log2 h/2. The binomial product lower bound then gives binom(H,s)>=2^(h+t)>=2^t n. Taking C_t sufficiently large ensures L>=1024 r^alpha; enlarge the constant for the finitely many small h. This proves (8). No asymptotic threshold is asserted at n=0, for which the empty profile is trivial.

For the dyadic-density version, choose r=h+t and L>=max(16(h+t+2), C r); H>=2(r+1), so binom(H,r+1)>=2^(r+1)>=2^t n. This gives the logarithmic threshold and factor four. The density hypothesis can be checked just for b+t<=r among rare terms, or by the full-profile densities as a sufficient condition.

A useful unconditional near-linear consequence, also directly from the previous A24 theorem: for every fixed epsilon>0, take t=max(1,ceil(epsilon log2(h+1))) and L>=C_epsilon (h+1). Then (h+t)^(1/(3t-1)) is bounded by a constant depending only on epsilon. The previous pair-header theorem applies with a suitable C_epsilon and gives |P|<=2(h+1)^epsilon n. This is an n(log n)^epsilon bound at logarithmic minimum length for arbitrary scalar-feasible profiles, but the constant-factor logarithmic minimum-length theorem in complete generality remains unresolved.

## 4. Verification and limitations

[Exact diagnostics](../sims/density_shift24.py) check the fixed-rank sum (2), ratio (3), arithmetic constants, mixed cover estimate (1a), and prefix-stock construction in each lane. Local PASS: 41,663 one-rank identities, 10,100 exact ratios, 343 constant bounds, 1,200 mixed-cover bounds, 197 full-threshold shifted profiles, 520 asymmetric header profiles. [Lean](../sims/DensityShift24.lean) checks eight supporting declarations, including the universal fixed-rank convolution via Pascal induction, sum arithmetic, exact constants, and header/digit threshold arithmetic; strict Lean 4.36.0-rc2 run PASS, standard axioms only. All-bias Kraft, conditional probability estimates, asymptotic comparisons, and the literal selection induction are analytic, not claimed end-to-end kernel checked. The fixed-shift theorem in the unrestricted-density branch is explicitly dependent on A23; the new density bound is independent of its power-threshold case. No external novelty or original solution count claimed.
