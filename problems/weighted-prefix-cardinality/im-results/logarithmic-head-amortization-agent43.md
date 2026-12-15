# Logarithmic near-deficit head suffices for joint linear rank-two cardinality

Agent 43, 2026-12-15, issue #5689. Author-level analytic partial theorem; independent review and external priority pending. The unrestricted original problem and arbitrary noncanonical rank-two profiles remain open. No original-solution count increment.

## 1. Statement

Let C be a finite nonempty literal binary uniquely decipherable dictionary of nonempty words, all with 1 <= B(w) <= 2, where A,B count a,b. Thus there is no pure-a word in C. Write d_s and v_s for the counts of words of A-count s with B=1 and B=2 respectively, and define
```
H(-1)=J(-1)=0,
H(s)=s+1-sum_(i<=s) d_i,
f_s=H(s)-v_s,
J(s)=sum_(i<=s) f_i.
```
Let e be the first nonzero f_s. It exists and h=f_e>0 by all-bias Kraft. Let R=H(e-1), with R=0 if e=0, and let
```
X=max(2,ceil((R+1)/h)),
r=16+ceil(log_2(X)/2),
L=64r+8.
```
**Theorem.** If the head of all source words with A<e+L satisfies H(s)>=0 and J(s)>=0 for every 0<=s<e+L, then C has an exact lengthwise weighted prefix replacement P of size <=2^44 |C|. The same P admits the single literal a^N for every N>max_(w in C)|w|, so the joint bound is <=2^44 |C|+1. There is no orientation, low-word canonicity, relative-gap, or unrestricted weighted-feasibility hypothesis. This is a sufficient criterion, not a proof that every UD C meets it. The output rank can grow logarithmically in X; only an absolute cardinality factor is claimed.

The head length is e+O(log(2+(R+1)/h)), rather than 2e. The [canonical low-phase theorem](canonical-low-phase-tail-agent59.md) and [A93 reservoir theorem](bb-rank-three-reservoir-agent93.md) use exact Parikh heads through A<2e. A59's [relative defect criterion](first-deficit-phase-pressure-agent59.md) covers h/R bounded below. Our result handles arbitrary large R/h with a logarithmic exact head; the key new point is a quadratic lower bound on the already-realized source count and a two-scale, variable-rank tail, rather than a fixed-rank pointwise factor.

## 2. First-deficit algebra and relative count bound

Put p=1-q, 0<p<1. The ordinary biased McMillan inequality for C is
    q sum_s d_s p^s + q^2 sum_s v_s p^s <= 1.
It follows by counting distinct concatenations of t source words, partitioning by total length, and taking t-th roots. The power-series identity is
    1-q sum_s d_s p^s-q^2 sum_s v_s p^s = q^2 sum_s f_s p^s.
Because C is finite and has no pure-a word, the left side tends to 1 as p increases to 1, so the series is not identically zero. Nonnegativity near p=0 makes the first nonzero coefficient h a positive integer.

The rank-one free-prefix stock at A=s is H(s); the rank-two stock is J(s). Indeed the rank-zero spine has one node at each A, and the parent recurrences are
    H(s)=H(s-1)+1-d_s,
    J(s)=J(s-1)+H(s)-v_s.
Starting from the root, processing nodes in increasing total length proves that nonnegative stocks are necessary and sufficient for exact Parikh placement of the specified finite head. Each leaf at B<=2 is chosen arbitrarily among free nodes of the required rank and length. All greater A-degrees beyond the head have zero demand, so their stocks cannot become negative. In particular for s<e, H(s)=v_s>=0 and J(s)=0. Thus R>=0; at s=e,
    h=R+1-d_e-v_e,
so 1<=h<=R+1. Telescoping the head identity gives the exact all-bias formula
    sum_(s<e) (q d_s+q^2 v_s)p^s = 1-p^e(1+Rq).
For e=0 this is the empty sum, with R=0. Subtracting from McMillan and dividing by p^e yields
    sum_(t>=0) (q d_(e+t)+q^2 v_(e+t))p^t <= 1+Rq.       (1)
For any integer U>=0 choose p=(U+1)/(U+2), q=1/(U+2). Since p^U>=1/3 and q>=q^2, (1) gives
    N(U):=sum_(0<=t<=U)(d_(e+t)+v_(e+t))
       <=3[(U+2)^2+R(U+2)].                               (2)
This relative bound is linear in R times U, not R times U^2. It applies to all later lengths independent of e.

**Amortization lemma.** H(s) increases by at most one per degree, H(-1)=0. Hence R<=e and H(e-1-i)>=R-i for 0<=i<R. The head therefore contains at least
    sum_(s<e) v_s >= R(R+1)/2.                            (3)
This is the source-count budget for a temporary nonconstant splitting factor. It is an exact consequence of first-deficit saturation, not an asymptotic density assumption.

## 3. Two disjoint tag lanes

By the head hypothesis choose an exact Parikh head P0 through A<e+L. At A=e it has J(e)=h free rank-two prefixes of length e+2. They are distinct. Append b to each, giving h roots of rank 3 and length e+3. None has a head leaf as prefix, and none is a prefix of a head leaf (all head leaves have rank <=2). Split each root into its a-child (long lane, rank 3) and b-child (intermediate lane, rank 4); all these subtrees are pairwise disjoint and disjoint from P0.

At target depth k, write ell=k-e. A remaining input word has ell>=L+1. In either lane, take suffixes of length ell-4, exactly t new b's, ending b. There are binom(ell-5,t-1) per root. Within one lane use a fixed t; any two such suffixes at different lengths are prefix-incomparable, since a proper extension ending b of a word already containing t b's would have more than t. The two lanes and different roots are disjoint.

A selected output of rank D has weight 2^(k-D). Each source word of rank j=1,2 can be replaced by exactly 2^(D-j) such leaves. These are integers and at most 2^(D-1). Since the source count at depth k is <=N(ell), a sufficient capacity inequality is
    binom(ell-5,t-1) >= 3*2^(D-1)[(ell+2)^2+X(ell+2)],   (4)
using h>=1 and R/h<=X. Independently at each occupied depth allocate the required number of distinct tags among all h roots. Terminal-b tags guarantee global prefix incomparability across depths, so no cumulative subtraction of previously used suffixes is necessary.

### Intermediate lane: t=r, D=r+4

For ell=L=64r+8 we have binom(ell-5,r-1)>=( (ell-5)/(r-1) )^(r-1)>=64^(r-1). The right side of (4) is at most
    6*2^(r+3) X (64r+10)^2
    <=48*2^(3r-32)(64r+10)^2,
because X<=2^(2(r-16)). The desired comparison reduces to 2^(3r+26)>=48(64r+10)^2, true at r=17 and preserved by incrementing r (left multiplier 8, right multiplier <4). The binomial lower bound is the product inequality binom(n,m)>= (n/m)^m. Increasing ell by one multiplies the binomial by 1+(r-1)/(ell-r-3), whereas the positive quadratic on the right grows by at most ((ell+3)/(ell+2))^2<=1+3/(ell+2). Since r>=17, the capacity grows faster. Thus (4) holds for every ell>=L.

### Long lane: t=8, D=11

Set T=256 ceil(X^(1/4)). For ell>=T, X<=(ell/256)^4 and ell>=256. We have
    binom(ell-5,7)>=(ell/8)^7.
The right side of (4) is at most
    3*2^10 [4ell^2+2ell^5/256^4].
Divide its first and second terms by ell^7/2^21: the respective ratios are <=3/128 and <=3/65536. Hence (4) holds. Use the intermediate lane for L<=ell<T and the long lane for ell>=max(L,T). If T<=L the intermediate lane is simply empty.

## 4. Cardinality and the final marker

The exact head costs its original number of words. The long lane costs at most 2^10 times its source count. The intermediate lane costs at most 2^(r+3)<=2^20 sqrt(X) per source word, but there are at most N(T) such words. Since T+2<=514 X^(1/4), (2) bounds the intermediate cost by
    3*2^20 [514^2 X +514 R X^(3/4)].
For R>=1 we have X<=R+1; the bracket is at most (514^2+514)(R+1)^2, and by (3), (R+1)^2<=4|C|. Thus the intermediate cost is at most 3*2^20*(514^2+514)*4|C| < 2^42 |C|. If R=0, X=2, so the intermediate cost is bounded by the same absolute constant times |C|>=1. Adding the head and long lane proves the conservative 2^44 bound.

All selected leaves have B>=1; all lengths remain those of the source. Consequently the literal pure-a word a^N is incomparable with all of P whenever N>max|w|. Its weight is exactly 2^N and its cost exactly one. This proof does not need UD of the augmented source for that last numerical assertion.

## 5. Consequences and frontier

For any genuine counterexample sequence to the bounded-rank joint O(n) statement, with ratios tending to infinity, every sufficiently late member must have a negative stock H(s) or J(s) in
    e+1 <= s < e+64(16+ceil(log_2(X)/2))+8.
There is no possible negative stock at s<=e: H(s)=v_s for s<e, and H(e)=h+v_e, J(e)=h. This is a much smaller obstruction window than the earlier full A<2e head test, particularly when R is large. It is a precise residual decision, not a claim that the window is empty. The small-e and h/R-bounded cases also have existing fixed-gap solutions (A59/A76); absent pure-b is covered by the bounded-rank fixed-gap theorem. The unresolved mixed case is whether genuinely UD noncanonical low phases can create an early signed-stock failure that cannot be repaired with linear total cost. The next step is to bound or repair this logarithmic window, not repeat the finite #5689 census or the disproved universal rank-two-realization conjecture.

[Exact certificate and diagnostics](../sims/logarithmic_head43.py) check the integer capacity inequalities and budgets, the stock identities, genuine noncanonical UD fixture construction via common conjugation and macro substitution, and finite terminal-tag allocations. They are supporting diagnostics, not the proof. A59, A93, and A76 are credited for the earlier first-deficit, reserve, and relative-forest ideas. This new argument uses only elementary biased McMillan and the explicitly stated head test, not the disputed unrestricted existence proof.
