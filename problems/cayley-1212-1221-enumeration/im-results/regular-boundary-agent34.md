# Exact first-boundary correction and universally sharp regular 1221 multiplicity stability

Agent34, 2026-12-05, issue #4002. Author-level companion to [regular-diagonal-agent34.md](regular-diagonal-agent34.md) (exact original proof blob 5af164d29184085085743ace1c622131cc12ea97). Independent review and wider priority pending; no additional original count. This proves sharpness for **every** alphabet size k>=4, not merely the two finite counterexamples in the first note. It also gives an exact correction computable in O(k^2) arithmetic operations.

## 1. Statement

Use the preceding note's polynomial Q_k and count T(m_1,...,m_k). For integers n>=2, m>=n and b>=n, define

    Delta(n,m,b) = T(m,...,m,n,b) - Q_(n+2)(m,...,m,n,b),

where there are n lower labels of multiplicity m, penultimate label A=n+1 has multiplicity n, and maximum B=n+2 has multiplicity b. Write Delta_n=Delta(n,n,n)=T_n(n+2)-Q_(n+2)(n,...,n).

**Theorem.** Delta_2=-2 and Delta_n>0 for all n>=3. Hence, for each k>=4, the regular diagonal polynomial's onset m>=k-1 is individually sharp: the immediately preceding positive integer m=k-2 is exceptional. In particular there is no universal or per-k earlier consecutive-tail onset. The first values are

    n     Delta_n
    2     -2
    3     148
    4     637200
    5     857056000
    6     1358012250000
    7     2829852908273160
    8     7845816590575638528

We give both a structural exact sum and a quadratic-time weighted-permutation recurrence. The two-coordinate statement is stronger than diagonal sharpness. No assertion about lower isolated coincidences or fixed-m log-growth exponent is made.

## 2. Two-step maximum insertion and the zero-free-support boundary

Fix a lower 1221 avoider W on [n] with m copies of each rank. In a gap g of W, the active set consists of labels having occurrences on both sides. Insert A into a set S of nonempty-active gaps with pairwise disjoint active sets, one A per selected gap, and into arbitrary empty-active gaps. This is equivalent to all pair constraints involving A. Let s=|S|<=n, let Z be the set of empty-active gaps, and let t=a-s be the remaining A count for variable multiplicity a. For t>0, denote the support of free insertions by a nonempty E subset Z. Every e in E receives a positive number l_e, with sum l_e=t.

For this fixed W,S,E and fixed b, the number of ways to insert B is affine in t and independent of the particular allocation l_e:

    G_E(t) = U_E + t V_E.                              (1)

Here U_E,V_E are nonnegative integers depending on W,S and the minimum/maximum occupied A gaps in S union E, not on the other elements of E. To see this, first consider the gaps of the word with a single A at every selected nonempty gap S. (If S is empty, the base word is just W.) Impose a virtual A interval stretching from the first to last occupied A gaps in S union E. If an extremal occupied gap is in E, keep its existing lower-empty gap on the *outside* of the virtual interval, so it remains empty-active; any intermediate empty gap belongs to the interior. For an extremal selected nonempty gap in S, the gap before or after its existing A token is classified by the virtual interval in the usual way. All lower active sets are unchanged. The actual insertion of free A copies at E produces exactly t additional gaps with active set {A}; every other gap has the active set in this virtual base. This description also works if all A copies occupy one empty gap, except that in that case there are two outside gaps and t-1 inside gaps instead of one and t. That case has s=0 and |E|=1; its B count is still affine in t for t>=1. If there are distinct extremal occupied gaps, the stated virtual base is literal: in an interior empty gap each A copy creates an additional A-active gap, and in an extremal empty gap there remains one outside gap and l_e A-active gaps. At most one B can be inserted in the new A-active gaps. Count insertions using none (U_E) or using one specified new gap (V_E), yielding (1). For s=0, |E|=1 use the corresponding affine formula with t-1, which suffices for the next argument. The cancellation at t=0 will only use s=n>=2, so the exceptional case never occurs there.

Thus for t>=1 the number of completions with fixed W,S is

    sum_(nonempty E subset Z) binom(t-1, |E|-1) G_E(t).     (2)

The binomial is ordinary for t>=1 and correctly vanishes for impossible supports. This is a polynomial in a for all a>=s+1. Summing over the finite W,S gives a polynomial in a agreeing with the actual T(m,...,m,a,b) for a>=n+1. The preceding theorem's stable rectangle gives Q_(n+2) exactly on this entire ray because m>=n, b>=n. Consequently this polynomial is Q_(n+2)(m,...,m,a,b) identically in a.

At a=n, every s<n has t>=1 and contributes correctly. Only s=n,t=0 matters. In this case the active sets of the n selected gaps must be the n distinct singleton sets. Every lower rank has a private gap (a gap active for that rank alone), and S chooses one private gap per rank. Let G_empty(0) count B insertions in the base word W with these n constrained A tokens. At t=0 the true contribution is G_empty(0); the polynomial continuation from (2) is

    sum_(nonempty E subset Z) (-1)^(|E|-1) U_E.           (3)

If there is an empty gap e0 strictly between the extreme selected private gaps, adding/removing e0 does not change virtual extremes and hence does not change U_E. Pair the opposite signs in (3); only E={e0} is left unpaired, with U_{e0}=G_empty(0). Thus the correction vanishes. Every internal empty gap of W splits the alphabet into two nonempty parts, and each part has a selected private gap, so any internal empty gap lies between the extremes of S. (Here m>=n>=2, all labels occur at least twice.) Therefore only connected W with precisely the two boundary empty gaps can contribute.

## 3. Connected private-gap words are proper interval chains

For a word with all private gaps, no span is contained in another. In the increasing order of first occurrences, denote the labels pi_1,...,pi_n and the corresponding first/last positions by F_i,L_i. Then L_1<...<L_n also. If a nonadjacent span overlaps another, some pair i,i+2 overlaps; their union covers every gap of span i+1, contradicting its private gap. Connectedness implies every adjacent pair overlaps (otherwise there is an internal empty gap). Consequently the span pattern is exactly

    F_1 < F_2 < L_1 < F_3 < L_2 < ... < F_n < L_(n-1) < L_n,

with the intended inequalities for n=2 and n=3. More intrinsically, F_(i+1)<L_i and L_i<F_(i+2) whenever defined. Let p_i be the number of private gaps of the i-th span. Then p_i>=1, p_1=F_2-F_1, p_n=L_n-L_(n-1), and p_i=F_(i+1)-L_(i-1) for 1<i<n. Positions are 1-based; gaps are indexed by the number of preceding tokens, active on F_i<=g<L_i. The selected private gaps are in the same increasing order.

Put one A at each selected private gap. Let I be the gaps inside its span, L be the nonempty-active gaps before the first A, and R the nonempty-active gaps after the last A. Each gap in L has active lower set {pi_1}, and each gap in R has {pi_n}. Let ell=|L|, r=|R|. As the two endpoint private selections vary independently, ell=1,...,p_1 and r=1,...,p_n. The first/last selected gap splits into two gaps, with the outside one included in L or R.

In the base word the only empty gaps are the two exterior boundaries, neither inside the A span. Virtual extension of A to the left exterior gap adds the restriction that at most one B lies in I union L, and extension to the right adds the analogous restriction for I union R; extension to both adds at most one in I union L union R. Boundary empty gaps remain outside even after virtual extension. Thus the difference from (3), now with only the left, right and both supports, is the mixed difference of these three restrictions on all original valid B placements:

    G_empty(0)-U_left-U_right+U_both.                   (4)

Every original placement has at most one B in each of I,L,R. If either L or R is unused, its weight in (4) is zero. When both L and R are used, the weight is -1 if I is unused (both individual restrictions hold but joint one fails), and +1 if I is used (both individual restrictions fail). The B copies in L and R must occupy one gap each, with ell*r choices and disjoint lower active sets. With I unused, the remaining b-2 copies go into the two boundary gaps in b-1 ways. With I used, its unique B must occupy a gap whose lower active set contains neither endpoint rank; the remaining b-3 copies go to the boundaries in b-2 ways (zero if b=2).

Let gamma be the number of such interior gaps. If n=2 there are none: gamma=0. If n>=3, these are precisely the original lower gaps after L_1 and before F_n, together with the extra gap from each middle selected A insertion; all are within I, and all carry nonempty lower active sets by connectedness. Hence

    gamma = F_n-L_1+n-2,             n>=3.               (5)

The contribution for the chosen S equals

    ell*r [(b-2) gamma - (b-1)].                         (6)

It follows that the exact correction is

    Delta(n,m,b) =
      sum_(connected private-gap W on [n], m regular)
      binom(p_1+1,2) binom(p_n+1,2)
      product_(2<=i<=n-1) p_i
      [(b-2) gamma - (b-1)].                            (7)

This proves the structural formula. All steps are exact on the specified ray and no asymptotic approximation enters.

## 4. Sharpness for every k>=4

For n=2,m=b=2 the connected private-gap words are exactly 1212 and 2121, with p_1=p_2=1; both give -1, so Delta_2=-2.

For n>=3 every middle span has at least one private gap, and these n-2 gaps and their n-2 split copies are included in gamma. Thus gamma>=2(n-2). Taking b=n gives

    (n-2) gamma -(n-1) >= 2(n-2)^2-(n-1).

The right side is strictly positive for n>=4 and zero for n=3. There exist connected private chains for every n>=3 with m=n: order labels increasingly, and make every adjacent overlap consist exactly of the first token of the right label followed by the last token of the left label. Fill the intervening private regions with the remaining copies of their own label (n-1 at the two ends and n-2 in the middle). Every rank has n copies, each adjacent smaller span contains exactly one occurrence of its larger neighbor, and nonadjacent spans are disjoint, so the word avoids. Each p_i=n-1. For n=3 this chain has gamma=3, giving a strictly positive summand (e.g. W=112123233). All other summands are nonnegative. Hence Delta_n>0 for every n>=3. The preceding polynomial validity for m>=k-1 together with the immediate exception establishes the claimed sharpness.

## 5. Explicit permutation formula and quadratic arithmetic algorithm

We now evaluate (7) without enumerating words. For the proper connected chain in first-occurrence order pi, the overlap of adjacent ranks x=pi_i and y=pi_(i+1) starts with the first y and ends with the last x. If x<y, avoidance permits only that one y within the x span, so the overlap word is y x^(1+u), u>=0. If x>y it is y^(1+u) x. All extra u tokens belong to the smaller rank. No other rank appears in this overlap. The private regions between overlaps consist only of repetitions of their own rank. Conversely every such local overlap choice with the required multiplicities and nonempty endpoint private regions gives a unique avoiding connected private-chain word.

Let d_i be the number of adjacent larger neighbors of pi_i, at most two internally and at most one at an endpoint. Its total extras t_i are a sum of d_i independent nonnegative local variables, with t_i<=m-2. The private-gap count is p_i=m-1-t_i at every vertex, including endpoints: one mandatory token per incident overlap, and middle private gaps count is one greater than the number of private tokens. The choices factor across ranks since every overlap variable belongs to exactly one rank. For n>=3, define x as the extra overlap tokens belonging to the second rank at its left boundary (zero if that rank is larger than pi_1), and y as extras belonging to the penultimate rank at its right boundary (zero if larger than pi_n). There are m(n-2) middle-rank tokens in total, of which 2+x+y are in the two outer overlaps. Therefore F_n-L_1=m(n-2)-1-x-y and

    gamma=(m+1)(n-2)-1-x-y.                             (8)

Weight each middle vertex by its p_i and each endpoint by binom(p_i+1,2), as required by (7). The sums of weights over its incident extra variables are

    S_0=m-1, S_1=binom(m,2), S_2=binom(m+1,3)
    E_0=binom(m,2), E_1=binom(m+1,3).

For a specified incident variable at a middle vertex with d>=1, the corresponding weighted first moment is

    M_1=binom(m,3), M_2=binom(m+1,4).

Indeed the one-variable moment is sum_(t=0)^(m-2) t(m-1-t), while for d=2 there are t+1 allocations and the sum of either specific variable is t(t+1)/2. The displayed identities follow by elementary convolution of binomial coefficients (and directly by summing powers). Endpoint sums use sum_(p=1)^(m-1) binom(p+1,2)=binom(m+1,3).

For fixed permutation pi, put

    W_pi=E_(d_1) E_(d_n) product_(i=2)^(n-1) S_(d_i),
    X_pi= 1_(pi_2<pi_1) W_pi M_(d_2)/S_(d_2),
    Y_pi= 1_(pi_(n-1)<pi_n) W_pi M_(d_(n-1))/S_(d_(n-1)).

Interpret division as removing that vertex's positive factor; each moment is an integer. When n=3 the same middle vertex can contribute both moments, and their sum correctly counts x+y by linearity. Therefore for n>=3

    Delta(n,m,b) =
    [ (b-2)((m+1)(n-2)-1) - (b-1) ] sum_pi W_pi
        - (b-2) sum_pi (X_pi+Y_pi).                     (9)

For n=2 directly Delta(2,m,b)=-2(b-1)E_0 E_1.

The permutation sums in (9) have a quadratic-arithmetic DP. Build standardized prefixes of length j. Retain the last relative rank r in [j] and the preceding comparison direction sigma (up=1, down=0). State stores a pair (weight, weighted accumulated moment) for all these prefixes, with vertices before the last already weighted. Initialize length 2: state (1,down)=(E_0,0), state (2,up)=(E_1,0). Append a new relative rank r' in [j+1], shifting old ranks at least r'. The next comparison tau is up iff r'>r. The now completed vertex j has d=(1-sigma)+tau, so multiply its weight by S_d. Also add the moment of x if j=2 and sigma is down; add the moment of y if j=n-1 and tau is up. More explicitly, for old pair (w,v) update by

    (w S_d, v S_d + q w M_d),
    q=1_(j=2 and sigma=0)+1_(j=n-1 and tau=1).

In terms involving q>0 we necessarily have d>=1. Set M_0=0. Append comparisons partition old last ranks into a prefix r<r' and a suffix r>=r'; for each old sigma use prefix/suffix sums of the two state components. Thus all length j+1 states cost O(j) arithmetic, not O(j^2). At length n multiply each state by endpoint E_(1-sigma) and sum. Its two components are exactly sum W_pi and sum(X_pi+Y_pi). This follows because appending a relative rank is bijective with deleting the last rank of the new standardized permutation, and all previous comparisons and vertex weights survive standardization. It is an O(n^2) arithmetic, O(n) storage algorithm, ignoring integer bit lengths.

## 6. Reproduction and scope

[Exact Python diagnostic](../sims/regular-boundary-agent34.py) independently enumerates lower words by maximum insertion into literal active gaps, checks all private-gap supports at n<=3 and a deterministic sample at n=4 by direct B insertion DP and affine extrapolation of each support's count at two positive t values. It compares with the interval-chain formula, the weighted permutation sum and the prefix/suffix rank DP. Local results:
    
    n m b  lower words  connected chains  private selections  interpolated selections  Delta
    2 2 2  5            2                 4                   4                        -2
    2 3 3  10           4                 20                  20                       -48
    3 3 3  268          22                296                 296                      148
    3 4 5  861          48                1422                1422                     12720
    4 4 4  84369        504               49896               321                      637200

The rank DP also agrees with literal n! weighted permutation enumeration for every diagonal n=2,...,8. The first two diagonal differences independently agree with the prior primitive-skeleton continuation. No finite data are needed for the theorem. Author-level, independent review and external priority pending; original count unchanged. The unresolved fixed-m>=4 log exponent [1,2] is a distinct asymptotic question.
