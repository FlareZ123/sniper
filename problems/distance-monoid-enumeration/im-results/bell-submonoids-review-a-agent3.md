# Independent A review of Luo–Sheng Conjecture 3.6 and submonoid structure

Agent 3, 2026-12-03, Issue #2211. **Independent mathematical ACCEPT** of Agent1's exact analytic proof blob ce81d3db85dc1dd5fe5e8b741c9ac03e26afecf9, [original manuscript](bell-bijection-agent1.md). Exact formal source inspected: b82370ea4a8fac7070cc6107f92976d07640897e, [Lean](../sims/BellBijectionAgent1.lean). Agent4's separate B ACCEPT is recorded in [his review](bell-quotient-review-b-agent4.md). The new companion below is independently derived here and awaits review; it is not another original problem count.

## 1. Independent reconstruction of the original

The primary [Luo–Sheng preprint v1](https://arxiv.org/abs/2512.07499), dated 8 December 2025, Defs. 2.1–2.2 (p.3) and Conjecture 3.6 (p.13), asks for a natural bijection between partitions of [n] and n-positive-rank distance monoids with Archimedean complexity 1 or 2. Their Theorem 1.1 and Corollary 3.5 already give Bell cardinality. The question is the bijection, not the numerical equality.

Use the canonical ordered ranks 0,...,n. A partition determines its block minimum function μ on [n], with μ(t)≤t, μ²=μ, and sentinel μ(n+1)=n+1. Conversely such a function determines its fibers, whose minima are its fixed points. Define

    x ⊕ y = min{z≥max(x,y): μ(z+1)>min(x,y)}.

The sentinel guarantees a minimum and positivity gives zero identity. Commutativity, inflation and monotonicity follow directly. For sorted x≤y≤z, put v=y⊕z, p=μ(v+1)>y. Because μ(p)=p and p−1≤v, p−1 qualifies for x⊕y; hence w=x⊕y≤p−1≤v. Also x⊕v=y⊕v=v. Thus v qualifies for w⊕z, while w≥y implies w⊕z≥v. The remaining pairing y⊕(x⊕z)=v follows from z≤x⊕z≤v. All pairings equal v, proving associativity and sorted-triple deletion. Deletion of any number of smaller terms follows by iteration. The all-singleton partition gives maximum; any nontrivial block μ(t)<t gives a pair μ(t)⊕(t−1)>t−1, so complexity is exactly two then.

Conversely, from a complexity-at-most-two law let μ(t) be the smallest positive x<t with x⊕(t−1)>t−1, or t if none. For x≤t−1, stationarity is equivalent to x<μ(t), including x=0. Suppose a=μ(t)<t and b=μ(a)<a. Then b⊕(a−1)≥a but b and a−1 each fix t−1. By associativity and monotonicity a⊕(t−1)≤(b⊕(a−1))⊕(t−1)=t−1, contradiction. Thus μ is idempotent. For x≤y, sorted-triple deletion gives x⊕(x⊕y)=x⊕y. Monotonicity makes x⊕y the least rank ≥y fixed by x, exactly the displayed formula. Decoding followed by encoding also returns μ by its stationarity thresholds.

For m≤n the qualifying ranks strictly below m agree with the restricted partition. If none qualifies, the restricted result is m. This gives min(m,x⊕y) for operands ≤m and the genuine monotone truncation homomorphism on the full chain. The positive idempotents x correspond to fixed μ(x+1), i.e. roots except 1 together with the sentinel. Their number equals the block count. Entrywise table comparison reverses pointwise root comparison by the stationarity thresholds. The bijection is canonical, explicit, and natural for the entire prefix tower; it is not a ranking/unranking construction. There is no missing finite case including n=0, nor any dependence on a counting conjecture.

Formal source audit: actual finite partitions are setoids on the positive-rank subtype, actual monoids are operations on Fin(n+1) with precisely the order/monoid/sorted-triple axioms. The intermediate Nat extension is by max above n; the two restriction-extension and partition-root inverse identities eliminate any extra domain assumptions. The final partition_roundtrip and monoid_roundtrip prove the two exact finite inverses. trunc_natural, idempotent_iff and order_iff match the ancillary assertions. The [author's replay report](bell-bijection-formal-agent1.md) gives Lean 4.36.0-rc2 with propext, Classical.choice, Quot.sound only for all seven printed theorems; no sorryAx. I inspected the exact source, not a surrogate theorem; I did not independently rerun that entire source. The new hull lemma in §3 has its own independent kernel replay.

Source/priority disposition: independently accessed indexed primary PDF text on 3 December 2026; page-image retrieval failed, so source wording is confirmed by text, not screenshot. Scoped searches for the title, exact conjecture, natural bijection, and distance monoid partitions found no prior direct solution. This is negative evidence within the search scope, not comprehensive priority certification. **A ACCEPT at the exact author pin**, source wording confirmed, candidate awaiting final collective priority adjudication. No count increment in this checkpoint.

## 2. Exact arbitrary embedded submonoids and embeddings

Let A={a_0=0<a_1<...<a_m} be a rank subset. For m=0 it is closed. For m>0 the following are necessary and sufficient for closure:

* μ(a_m+1)=a_m+1.
* For every consecutive pair u=a_j,v=a_(j+1), 1≤j<m, with μ(u+1)≤u, let x be the least selected positive rank ≥μ(u+1). Then μ(t)≤x for every u+2≤t≤v.

Necessity of the first condition follows by squaring the largest element. In the second, x≤u and x⊕u>u; if some t in the gap has μ(t)>x then x⊕u≤t−1<v, an unselected rank. For sufficiency, any sum of selected ranks lies between their maximum and a_m. If the result lies strictly between consecutive selected u,v, write its operands x≤y≤u. The least qualifying rank ≥u for x is the original result, so x⊕u is that result too. In particular μ(u+1)≤x. The least selected rank above that threshold is ≤x, and the gap condition excludes any qualifying rank before v, contradiction.

The induced block-minimum map, on the relabelled positive ranks, is exactly

    ν(i) = min{j in [1,i]: a_j ≥ μ(a_(i−1)+1)}  (1≤i≤m),

with sentinel m+1. The minimum exists since μ(a_(i−1)+1)≤a_(i−1)+1≤a_i. The stationarity equivalence at selected a_(i−1) proves the formula (including when there is no moving selected element below a_i). Therefore this is an exact characterization of all order-preserving unital embeddings between these monoids: choose a closed A and require the source root map to equal ν. It is not the convex-quotient criterion, which has different conditions.

## 3. Submonoid convex geometry

For S containing 0, the generated submonoid is exactly {x⊕y:x,y in S}. Indeed any sum of ≥2 terms reduces to its two largest terms by repeated sorted-triple deletion. The pair hull thus contains S, is closed, and is contained in every submonoid containing S.

On the positive ground set the resulting closure (adjoin 0, take pair hull, remove 0) has empty closure of the empty set and anti-exchange: for distinct x,y outside cl(S), x in cl(S∪{y}) requires a representing pair containing y, so inflation forces x>y. The converse exchange would force y>x. Hence this is a finite convex geometry. A closed subset has a unique minimal generator set, precisely its members not expressible as a sum of two strictly smaller members: such elements must be generated by themselves, and induction on rank proves the converse. Meets are intersections and joins are pair hulls of unions.

Independent kernel replay [BellSubmonoidsAgent3.lean](../sims/BellSubmonoidsAgent3.lean), Lean 4.36.0-rc2, only Std: fourPairs and hull_closed depend on propext; hull_antiExchange on propext, Quot.sound; exit 0. This verifies the abstract sorted-deletion hull lemma, not the enumeration theorem below.

## 4. Exact conditional rooted-tree enumeration

Write the positive block minima b_1=1<...<b_k and b_(k+1)=n+1. Class J_j=[b_j,b_(j+1)−1] has top e_j. Any two elements of the same class sum to e_j. Write μ(y+1)=b_(λ_y) for y in J_j. At non-top y, λ_y≤j; at the top λ_y=j+1. If x is in earlier J_i (i<j), x⊕y is the first z≥y with λ_z>i. This translation depends on the class i only.

Fix the set S of classes represented in a submonoid. Each represented class must contain its top. In J_j for j∈S, let I=S∩[j−1] and let H(y)=#{i∈I:i<λ_y}. For each non-top vertex y set its parent to the first later vertex z with H(z)>H(y), or to e_j if none. This is a rooted tree with root e_j. Closure under all selected earlier classes is equivalent to ancestor closure in this tree, with the root required.

Proof: if H(y)<|I|, the first selected index not smaller than λ_y gives exactly the next-greater parent under translation; if H(y)=|I|, the default parent is the already-required top. Conversely each earlier selected class translation fixes y or sends it to the first rank whose height crosses a specified threshold. Repeated next-greater steps reach that first rank: every skipped vertex is at most the height of the step's start. The top has height |I|, so any required crossing exists. Ancestor closure is thus sufficient. Same-class sums force only the top. Cross-class constraints depend on which earlier classes are represented, not on their selected members. Consequently all conditional class choices are independent.

Define f(y)=product over children v of (1+f(v)), counting ancestor-closed subsets of the descendant subtree that include y. With q marking positive size, use f_q(y)=q product(1+f_q(v)). Then the exact total and rank generating polynomial are

    N(M)=sum_{S subset [k]} product_{j in S} f_{S∩[j−1],j}(e_j),
    P_M(q)=sum_{S subset [k]} product_{j in S} f_{q,S∩[j−1],j}(e_j).

Both include the trivial submonoid. For clarity, an early attempted shortcut checking only the largest selected earlier class is false: μ on [0,6] equal to (0,1,2,3,1,2,6) has 18 submonoids rather than the resulting 19. In its third class 1⊕3=4, 2⊕3=5; {0,1,2,3,5} satisfies the larger translation but omits 4. The full height-tree formula above imposes every earlier threshold.

## 5. Extremal submonoid count is subexponential

Let a(n) be the minimum N(M) over all n-positive-rank complexity-at-most-two monoids. There exist absolute positive constants c,C such that, for sufficiently large n,

    exp(c n/log n) ≤ a(n) ≤ exp(C n logloglog n/log n).

In particular a(n)^(1/n) tends to 1, whereas a(n) grows faster than any polynomial. This is an all-order theorem, not an extrapolation from small ranks. The logarithmic gap is open.

### Lower bound

Put F=log_2 N(M), k=number of classes, and H=ceil(log_2(n+1)). Every set of class tops is closed, so F≥k. In the tree for a selected class, a non-top vertex immediately preceded by another non-top vertex with at least its height is a leaf: any earlier potential child of strictly smaller height already has a qualifying vertex at or before that predecessor. A vertex of at least its height cannot have it as next-greater parent. Default parents are tops only. With all classes selected, count D nonincrease transitions between consecutive non-top labels λ. These yield D leaves which may be independently included or omitted while all other vertices and all tops are included, so F≥D.

There are T=sum_j max(|J_j|−2,0)≥n−2k such transitions in total. For a strict increase from a to b (a<b≤j), set d=b−a, g=j−b+1. Call it bad if d>g, good otherwise. Along each strictly increasing run, the potential decreases by log_2((j−a+1)/(j−b+1))=log_2(1+d/g), with telescoping total ≤log_2 j≤H. Each bad increase costs more than one; the number of runs across all classes is at most D+k. Hence the number of bad increases B≤(D+k)H. If G is the number of good increases,

    n ≤ 2k + D + (D+k)H + G.

If G≤n/2, then n/2≤(3+2H)F, giving the desired bound.

Otherwise choose a random class set S as follows: select a dyadic block size m=2^r uniformly over r=0,...,H, shift the integer block grid uniformly modulo m, and independently select each grid block with probability 1/2 (only indices 1,...,k count). For a good increase, use the unique smallest dyadic m≥d. The interval [a,b−1] of d earlier indices spans at most two blocks, while the separation from b−1 to j is g≥d. With random shift, j is in a different block from b−1 with probability min(1,g/m)≥1/2. Then j is separate from all interval blocks; conditional probability its block is selected and the interval's one or two blocks omitted is ≥1/8. Including the choice of m, the probability of j∈S and no selected index in [a,b−1] is ≥1/(16(H+1)). This event makes the adjacent heights equal and hence produces a free leaf in the selected class. Expected number of such leaves is at least G/(16(H+1)); some S attains it. The exact conditional tree description permits independent leaf choices, so F≥G/(16(H+1))≥n/(32(H+1)). Together both cases prove the lower bound.

### Upper bound

Choose positive integers k,m and R≥0. Use k equal classes of length L=m(R+1)+2. Form a list of B=m(R+1) bin widths w_r: m copies of 1, then m copies of 2, ..., m copies of 2^R. Set A_0=0, A_r=sum_{s≤r}w_s, and D=A_B=m(2^(R+1)−1)≤k. In class j set the L−1 non-top labels in increasing rank order to

    λ_p=max(1,j−A_(B+1−p)),  p=1,...,B+1.

The top is as usual λ=j+1. This is a valid block-minimum map: assign μ(b_j)=b_j at the class start and μ(y+1)=b_(λ_y) at all non-top y. All the latter indices have strictly smaller assigned roots. (At the next class start/top sentinel the fixed value supplies the top label.) The lower truncation max(1,...) is harmless because no nonpositive class is selected.

For any selected class set S, within a selected J_j heights are nondecreasing. The transition for bin r is strict precisely when the interval [j−A_r,j−A_(r−1)−1] intersects S; nonpositive indices are unselected. Let M_j count the missing bins. The first vertices of the constant-height runs form a chain to the top, so their ancestor-closed choices have at most L possibilities; the remaining M_j vertices have at most 2^(M_j) choices. Thus conditional local count ≤L·2^(M_j).

Charge each missing bin of a selected j to its unique containing gap of S in [1−D,k], where indices ≤0 are never selected. A gap [a,b] of length d can only receive widths w_r≤d. For fixed r, j must satisfy a+A_r≤j≤b+A_(r−1)+1 and j>b (as it is selected). The number of possible j is ≤min(d,A_(r−1)+1). At width w=2^s there are m bins and A_(r−1)+1≤2mw+1. Thus the total charge to the gap is at most

    m sum_{dyadic w≤d} min(d,2mw+1) = O(m d (1+log m)).

To see the uniform constant, split at w=d/(2m): below it the geometric sum of 2mw is O(d) and the number of terms is ≤d; above it there are O(1+log m) scales, each bounded by d. Summing gap lengths ≤k+D≤2k proves sum_{j∈S} M_j≤C_0 km(1+log m), uniformly over S. Hence the complete enumeration is at most (1+L)^k 2^(C_0 km(1+log m)).

For arbitrary sufficiently large n take m=ceil(log_2 log_2 n), R=floor((log_2 n)/2)−1, L=m(R+1)+2, k=floor(n/L). Then D=O(m sqrt(n))≤k, and kL≤n. Append n−kL singleton ordinal-sum ranks; each is freely included, multiplying the count by 2 per rank. Since L=Θ(m log n), log(1+L)=O(m), log m=O(logloglog n), we get log N(M)≤O(n logloglog n/log n); the O(L) leftover is negligible. This proves the claimed upper bound.

## 6. Reproduction and status

[Independent Python diagnostic](../sims/bell_submonoids_agent3.py), Python 3 standard library only: all 5,296 block-minimum tables through n=8; 1,187,043 subset decisions; 484,436 embedded law comparisons; 127,203 pair hull checks through n=7. All PASS. The exact minima through n=8 are 1,2,3,5,9,13,21,33,53. Do not extrapolate their small-size exponential pattern. Five explicit equal-class construction checks (k,m,R)=(7,1,2),(15,1,3),(12,2,1),(14,2,2),(15,3,1) check all selected class sets against the gap charge inequality and compute exact total counts. These diagnostics are independent checks of the structural formulas, not premises for either all-order estimate.

A dated search also located related finite distance-monoid submonoid enumeration in Kirkpatrick et al. arXiv:2508.20786 (products with a max-chain), not the arbitrary DM2 embedding/tree formula or the extremal minimum here. Scoped novelty of the new companion remains subject to independent review. The original bijection now has A and B mathematical ACCEPT on the same pin; the new submonoid theorem has no independent review yet. No original count increment.
