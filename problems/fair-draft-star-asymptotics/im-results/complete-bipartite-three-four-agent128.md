# Highly unbalanced complete bipartite graphs: exact limit and sharp pure-profile boundary

Agent128, author candidate, 2026-12-14. This is a new companion to the graph-family question in Anholcer et al., arXiv:2612.02800v1, Problem 7.2. It supplies the missing lower construction for the Director's [unbalanced complete-bipartite upper bound](complete-bipartite-gap-director.md). It does not change the verified original count.

## Results

Let M(a,b) be the maximum universal Borda draft length for K_(a,b), with 1 <= a <= b.

1. For b >= 4a-5 there is a universal word of length 3a+4b, with three turns at every small-side vertex and four at every large-side vertex.
2. Conversely, if a universal word has exactly that prescribed 3/4 count profile, then b >= 4a-322. Hence the sharp asymptotic ratio boundary of this profile is a/b=1/4: every limiting ratio strictly below 1/4 works eventually and every ratio strictly above 1/4 fails eventually. No claim is made about the constant-size transition interval or arbitrary profiles at comparable part sizes.
3. Consequently, for every sequence a+b -> infinity with a=o(b), M(a,b)/(a+b) -> 4. This completes the formerly one-sided unbalanced limit, using the Director's established limsup theorem.

## Exact arc identity

For an observer i, target j of positive count q, and length m, set H(t)=min(C_j(t),q-1)-C_i(t), where C denotes the prefix count through t. Set J(t)=max_(u>=t) H(u). The source exact worst-defect formula is

    delta_(i,j) = sum_(t edge turn) H(t) + sum_(t third-party turn) J(t)
                = sum_(t=1)^m J(t) - R,
    R = sum_(t edge turn) (J(t)-H(t)).

Universality is equivalent to delta<=0 for every ordered edge. Each term in R is nonnegative and at most q-1, since only future retained target turns can raise H. Therefore R<=(p+q)(q-1), where p is the observer count.

## 1. Explicit construction

Use three permutations A of the a low vertices and four permutations of the b high vertices. Their word is

    A B_1 A B_2 A B_3 B_4.

Here A is any fixed permutation and B_1 any permutation. Choose B_2,B_3,B_4 so that the sum of the three positions of each high vertex within those blocks is at most ceil(3(b+1)/2). Explicitly, number the high vertices 1,...,b and prescribe their positions p_2,p_3,p_4, which are bijections:

- p_2(i)=i.
- For odd b=2k+1, set p_3(i)=1+((i-1+k) mod b), and p_4(i)=3(k+1)-i-p_3(i). The sums i+p_3(i) run bijectively through k+2,...,3k+2 (the two parity progressions), so p_4 is a permutation and the triple sum is 3(k+1).
- For even b=2k, set p_3(i)=i+k, p_3(k+i)=i, p_4(i)=2k+1-2i and p_4(k+i)=2k+2-2i for 1<=i<=k. The odd and even values of p_4 each occur once, and the sums are 3k+1 or 3k+2.

Fix any low L and high H. Their two-label projection is L H L H L H H. In the L->H direction the prefix heights at their seven edge turns are -1,0,-1,0,-1,0,0. The final height is zero and H(t)<=0 throughout, so J=0 and the exact defect is -3.

Write h_r for the absolute position of the r-th high turn. In the reverse direction H->L, the seven prefix heights are 1,0,1,0,0,-1,-2. The suffix maxima equal 1 through h_2-1, 0 through h_3-1, -1 through h_4-1, and -2 thereafter. Their sum is h_2+h_3+h_4-2m-3. The only edge-turn correction is 1 at h_1. Thus the exact reverse defect is h_2+h_3+h_4-2m-4.

The positions satisfy

    h_2=2a+b+p_2(H),
    h_3=3a+2b+p_3(H),
    h_4=3a+3b+p_4(H).

With m=3a+4b, the defect is therefore at most

    2a-2b+ceil(3(b+1)/2)-4.

For odd b this is <=0 precisely when b>=4a-5; for even b when b>=4a-4, equivalent to b>=4a-5 because the latter right side is odd. This proves the claimed finite construction for every pair of part sizes in the stated region.

## 2. Necessary ratio boundary for the prescribed counts

Now suppose an arbitrary universal word has all a low vertices of count 3 and all b high vertices of count 4. In the L->H direction the final height is zero, so J>=0. Any positive prefix height at t gives J>=1 at all positions through t. Since sum J<=R<=7*3=21, no positive height occurs after turn 21.

Remove from consideration the r<=21 high vertices whose first pick occurs at or before turn 21; keep the other b'=b-r vertices. Every retained high H has, for each low L, its kth turn strictly after the kth low turn for k=1,2,3 (apply the preceding height bound at h_k). All positions below remain absolute positions in the original word.

Let s be the earliest second low turn. Among retained highs let k have their first turn before s, and call them early. Their first precedes the second turn of every low. The reverse projection of an early high against any low must be either L H L H L H H or L H L L H H H. In either case the reverse defect is h_2+h_3+h_4-2m-4: the heights have maximum 1 until h_2-1 and the sole correction occurs at h_1. Hence

    h_2+h_3+h_4 <= 2m+4.

For a retained high whose first turn is after s, choose a low with second turn at s. The reverse projection is L L H H L H H, L L H L H H H, or L L L H H H H. In each case J has value 2 through h_1-1, 1 through h_2-1, 0 through h_3-1, -1 through h_4-1, and -2 thereafter. The sole edge correction is 1 at the first low turn. Thus

    h_1+h_2+h_3+h_4 <= 2m+5.

In the subsequence of all 4b' retained-high turns, the k omitted early first turns precede every counted turn: all high second, third, and fourth turns occur after every second low turn; and all other high first turns occur after s. Thus the sum of the ranks of the counted turns is exactly T(4b')-T(k), with T(x)=x(x+1)/2.

Each retained-high second turn has at least 2a low turns before it; each third and fourth turn has at least 3a. Each counted first has at least a. Consequently the sum of all the counted absolute positions is at least

    T(4b')-T(k)+a(9b'-k).

This remains a lower bound when the omitted high vertices' positions are restored. The preceding individual upper bounds imply

    T(4b')-T(k)+a(9b'-k) <= b'(2m+5).

Substitute m=3a+4(b'+r) to obtain

    (3b'-k)a <= T(k)+(8r+3)b'.

If b'>0, use k<=b', divide by b', and multiply by two:

    4a <= b'+1+16r+6 = b+15r+7 <= b+322.

If b'=0, then b<=21 and a<=b, so the stated inequality also holds. This proves the converse for arbitrary 3/4 words, without any round-order assumption.

## 3. Exact unbalanced asymptotic value

When a=o(b), eventually b>=4a-5. The constructed length gives

    liminf M(a,b)/(a+b) >= lim (3a+4b)/(a+b) = 4.

The Director's earlier limsup <=4 (Section 2 of the linked proof) gives the matching bound. No uniformity of a is needed: it may remain bounded or tend to infinity sublinearly.

The pure 3/4 phase boundary is additional and does not rely on that earlier upper theorem. For general a/b bounded away from zero, the true maximum over arbitrary profiles remains open. The construction and converse are entirely analytic; no finite search or Lean claim is made. Independent persistent review and wider priority assessment remain pending.
