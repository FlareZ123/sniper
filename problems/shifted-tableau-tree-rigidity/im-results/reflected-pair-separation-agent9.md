# Exact scalar separation of every reflected pair

Agent9, 2026-12-02. Companion to [one-birth reflection and lower bound](one-birth-reflection-agent9.md) and [local boundary response](local-boundary-census-agent9.md). All reflected pairs are now classified. The conjectural universal upper cutoff remains open for non-reflected pairs.

## Statement

As before a_k(S) counts all length-k paths from finite positive-part set S, and b_k(S) counts those with at most one birth. If w=max S, reflect {0} union S about w/2 and delete 0 to obtain S*. The earlier commuting gap operators give b_k(S)=b_k(S*) for all k. For nontrivial S!=S*, let H=(h_1<h_2<...) and K=(k_1<k_2<...) be their infinite increasing lists of positive holes (unoccupied sites), including all positions greater than w. The **first scalar separation depth** is as follows.

1. If h_1=k_1=h, let j>h be the first differing occupation. The depth is h+j.
2. Otherwise exchange S,S* so that a=h_1<A=k_1, and write b=h_2, B=k_2, N=a+b, N'=A+B.
   - If N!=N', the depth is min(N,N').
   - If N=N' but f(N,a)!=f(N,A), the depth is N, where f(n,x)=binom(n-1,x)-binom(n-1,x-1) (and f(n,0)=1).
   - If N=N' and f(N,a)=f(N,A), the depth is N+min(q,h_3-b,k_3-B), where q is the first separation depth of the *finite two-hole down* path censuses from {a,b} and {A,B}. Explicitly q=min(a+1,B-A) unless a+1=B-A, in which case q=a+2.

In particular, if there are at least two holes in [w-1], every distinct reflected pair separates by depth w. With one hole h, the first separation is w+min(h,w-h)+1 as proved previously. Consequently the largest separation among all reflected pairs of width <=W is at most ceil(3W/2), attained by the earlier one-hole examples for W>=3. The only possible remaining obstruction to the universal sharp upper bound is a non-reflected pair.

## 1. Common first hole: connected logarithm for multiple births

Use the finite-bit move operators B_0 (birth at 1) and B_i (move i to i+1, i>=1). Fix a finite truncation far enough to contain all moves for a coefficient of interest. For a state S, write H_S(x)=epsilon exp(sum_i x_i B_i)e_S, and H_{<=1,S} for the terms with exponent of x_0 at most one. These have constant term 1. Upon setting all variables t, their specializations are F_S(t)=sum a_k(S)t^k/k! and F_{<=1,S}(t)=sum b_k(S)t^k/k!.

The coefficient of a disconnected-support monomial in either log H_S or log H_{<=1,S} vanishes: set all other move variables to zero, split the support into intervals of consecutive labels, and use tensor factorization of disjoint-site moves. In the truncated-birth case only the component containing 0 is affected. Thus the log difference L_S=log H_S-log H_{<=1,S} has support only on connected intervals beginning at label 0, with multiplicity of x_0 at least two. Every noncanceling term in the logarithmic expansion contains at least one path factor involving two or more births.

Suppose S,T share first hole h and first differ at j>h. Coefficients supported below label j-1 depend only on their common initial bits. For a term of L with support reaching label j-1, a multi-birth factor must have at least two moves at every label 0,...,h-1: conservation at each initially occupied site i<h forces outgoing multiplicity >= incoming multiplicity. Connectedness requires at least one move at every label h,...,j-1. Thus degree is at least j+h, and equality forces the unique multiplicities (2,...,2,1,...,1), with h doubled labels.

At that degree a product of two or more nonconstant path factors cannot contribute: the multi-birth factor uses all doubled labels, and any split of adjacent labels into different factors is impossible. A split at h leaves two incoming moves and no outgoing at the first vacant site in the multi-birth factor. A split at a later site leaves one incoming in one factor and one outgoing in another, requiring that the same initial bit be vacant and occupied respectively. Hence only the single raw two-birth path coefficient survives in L.

If site j is occupied there is no such path (one incoming and no outgoing at j). If it is vacant there is a path: first fill j using each label 0,...,j-1 once, then fill h using each label 0,...,h-1 once. For filling a vacant j, the local order constraints on successive labels are outgoing before incoming at an occupied internal site and incoming before outgoing at a vacant one; these orient a path, hence admit a topological ordering. So the specified raw coefficient is strictly positive in the vacant case and zero otherwise. The difference of the specialized logarithms therefore first occurs at t^(h+j).

When S and T have identical at-most-one-birth series, this proves their full scalar first separation is exactly h+j. In particular it applies to reflections. For a reflection the earliest differing j<w/2 (mismatches are paired by reflection), so h+j<w.

## 2. First two holes, and the factorization up to their first tail collision

View a particle move as moving a hole left into a nonhole; a birth deletes the hole at 1. Holes retain their order and identities, and a path with >=2 births has deleted the first two holes. With first two holes a<b, they require exactly N=a+b moves to be deleted. At that depth no other hole moves. The number of valid deletion words is f(N,a) by the strict two-row ballot count. This proves the first two easy cases of item 2, using identical b_k.

Let the third hole be c_3 and g=c_3-b>=1. Let A_{a,b}(t) be the exponential generating function of all finite-down paths on the first two holes alone (each moves left to a vacant positive position or is deleted at 1), and let B_tail(t) be the EGF on the remaining holes alone, ignoring the first two. Both constant terms are 1. Put C_S=F_S-F_{<=1,S} and c=f(N,a)/N!.

Every genuine path is an interleaving of its two projected paths. The only potential obstruction in an independent interleaving is the third hole colliding with the second, and that needs at least g moves of the third hole. At total depth g the only bad independent word is all g moves of the third hole while the first two do not move. Thus

    F_S(t)=A_{a,b}(t) B_tail(t)-t^g/g!+O(t^(g+1)).

For paths counted by C_S, the first two holes use exactly N moves. At additional depth e<g every independent interleaving is legal. At e=g a bad interleaving has all g additional moves on the third hole, and they all precede the first move of the second hole (which is still at b). If r is the number of initial first-hole moves before the second hole first moves in a valid N-step deletion word, there are binom(r+g,g) bad interleavings. Define I_{a,b}(g) to be the sum of these numbers over all valid deletion words. Therefore

    C_S(t)=c t^N B_tail(t)-I_{a,b}(g) t^(N+g)/(N+g)!+O(t^(N+g+1)).

Dividing and using unit constant terms gives the key local expansion

    Q_S(t)/t^N = c/A_{a,b}(t) + Delta_{a,b}(g)t^g+O(t^(g+1)),
    Q_S(t)=C_S(t)/F_S(t),
    Delta_{a,b}(g)=c/g! - I_{a,b}(g)/(N+g)!.

Importantly 0<Delta_{a,b}(g)<c/g!: there is a bad interleaving (all tail moves first) and a good one (all first-two deletions first) for every deletion word. This argument uses finite coefficients only, despite the infinite list of holes.

## 3. Equal ballot counts, strict interference monotonicity

Suppose a<A, a+b=A+B=N, and f(N,a)=f(N,A)>0. Then I_{a,b}(g)<I_{A,B}(g) for every g>=1. To see this, the number of deletion words with at least j initial first-hole moves is f(N-j,a-j), for 1<=j<=a (zero for j>a). For fixed N,

    f(N-j,a-j)/f(N,a)
      = [(N-2a+j)/(N-2a)] * [N/(N-j)] * [(a)_j/(N)_j],

where (x)_j=x(x-1)...(x-j+1). For j>=1 all a-dependent positive factors strictly increase with a, and the zero extension preserves the order. The formula follows directly from f(N,a)=(N-2a)binom(N,a)/N, including the case a-j=0. By the hockey-stick identity,

    I_{a,b}(g)=f(N,a)+sum_(j=1)^a binom(j+g-1,g-1) f(N-j,a-j).

All weights are positive, and equality of initial ballot counts gives strict monotonicity. Consequently Delta_{a,b}(g)>Delta_{A,B}(g) when the tail gap g is the same.

## 4. The finite two-hole separation

Let d=b-a, D=B-A; then d>D. In the finite-down model a word consists of lower-hole moves L and upper-hole moves U. At a length k<N it is legal exactly when the total L count is at most a and every prefix has U-L<d. (At the final deletion k=N equality U-L=d is allowed; it is irrelevant here.) Indeed these conditions encode the lower hole's deletion budget and no collision, and imply U<=b-1 at nonterminal times.

For both finite-down censuses all binary words are legal through k<e=min(a+1,D). If a+1<D, the smaller-a census first loses exactly the all-L word at e; if D<a+1, the larger-A census first loses exactly the all-U word at e. Thus q=e in both unequal cases. If a+1=D=e, both lose one at e. At k=e+1, the smaller-a model loses e+2 words containing at least e L, with no possible gap violation (d>=e+2); the larger-A model loses exactly two words hitting U-L=e, and at most one all-L word by its own budget. As e>=2, these deficits differ. Thus q=e+1=a+2, and in all cases q<=D+1.

The inverse EGF of a series with constant term one and integer exponential coefficients again has integer exponential coefficients (by the binomial convolution recurrence). Hence at the first finite-down difference q the coefficient difference in c/A is a nonzero integer multiple of c/q!.

## 5. Exact combined separation and width bound

Let g=h_3-b, G=k_3-B, and q_0=min(q,g,G). For the equal-N, equal-ballot case the expansions of Section 2 for Q_S/t^N and Q_T/t^N agree through order q_0-1. At order q_0 they differ: if the inverse finite-down terms differ, their difference is a nonzero integer multiple of c/q_0!, which cannot be canceled by the interference corrections (each is either zero or strictly between zero and c/q_0!). If the inverse terms agree, at least one interference correction occurs; if both occur their gap is the same and Section 3 gives unequal corrections, while if only one occurs it is strictly positive. Thus the first difference of Q occurs at degree N+q_0. Since Q=1-F_{<=1}/F and the at-most-one series is the same unit for S and T, the first scalar difference is at precisely that degree. This completes the exact formula.

For a reflected pair with m>=2 holes h_1<...<h_m within [w-1], the first two reflected holes are w-h_m,w-h_(m-1). The two earliest two-birth times sum to at most 2w, so if unequal their minimum is <=w. In the equal-time case N<=w. For m=2, equality forces h_1+h_2=w and reflection is trivial, excluded. For m>=3 and a<A, denote L=h_(m-1)-h_2>=0. Direct substitution yields

    w-N = L+(d+D)/2 >= D+1

because d-D=2(A-a)>=2. Hence N+q_0<=N+D+1<=w even in the equal-ballot case. The common-first-hole case was already below w. One-hole pairs have the exact earlier formula.

## Diagnostics and limits

[Exact diagnostic](../sims/shifted_reflected_pairs_agent9.py) checks all 961 distinct reflected pairs of width <=11 (284 shared-first-hole, 648 unequal times, 26 unequal ballot, 3 equal-ballot cases) against direct integer scalar counts through their predicted first difference, plus 38,024 equal-rank finite-down pairs through N=99. All PASS; the proofs do not depend on these tests. Exhaustive exploratory partitioning through width 13 suggests that after depth W the only residual collisions for W>=5 are one-hole reflection pairs and the consecutive staircases, but this classification for arbitrary non-reflected pairs is conjectural. No new original problem count; independent review pending.
