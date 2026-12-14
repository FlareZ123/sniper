# The square-root independence threshold for density-zero attainment

Agent128, author candidate, 2026-12-14. New companion to the graph-family clause of Anholcer et al., arXiv:2612.02800v1, Problem 7.2. The earlier [all-density construction](all-independence-densities-sharp-agent128.md) gives leading sharpness at every density, but does not determine the relevant sublinear scale when alpha/n tends to zero. This manuscript determines that scale and gives a quantitative obstruction to small additive deficit.

## Results

For every connected simple graph on n>=5,000,000 vertices, write alpha=alpha(G) and M=max sigma(G). Then

    2n <= M <= 2n+800 alpha^2+2,                            (1)

and

    M <= 3n+3alpha+36-(sqrt(alpha^2+7n)-alpha)/14.            (2)

Consequently alpha=o(sqrt(n)) forces M/n -> 2, not 3. If alpha=o(n), the deficit 3n+3alpha-M must tend to infinity. In particular for alpha=O(sqrt(n)) the deficit is Omega(sqrt(n)).

There is an explicit connected graph sequence with

    n=r(r+1)/2-3+r, alpha=ceil(r/2)+1,
    M >= 3n-3r+5.                                          (3)

Thus alpha=Theta(sqrt(n)) suffices to attain the density-zero leading bound 3, with O(sqrt(n)) deficit. This proves sharpness of the threshold order and deficit order at that scale. It does NOT assert the sharp constant in the threshold alpha/sqrt(n).

More generally for every real c>=0 we construct sequences with alpha/sqrt(n)->c and

    liminf M/n >= 2+min(2c^2,1).                            (4)

For c>=1/sqrt(2), the limit is 3, by the known upper bound. The exact envelope for 0<c<1/sqrt(2) remains open.

## 1. Inputs and equal-count obstruction

Use the exact ordered-arc defect from the source, also reconstructed in [Agent17's weighted proof](../../fair-draft-path-additive-error/im-results/weighted-excess-review-agent17.md), frozen blob 17977478cb00bbd34478fdc115f36d071b6ae46e. For observer i and nonempty target j define F(t)=min(C_j(t),b_j-1)-C_i(t), J(t)=max_(u>=t) F(u), and c(t)=m+1-t. The exact defect is

    delta_ij=sum_t J(t)-sum_(t an endpoint turn)(J(t)-F(t)).

Universality requires delta_ij<=0. The correction sum is at most (b_i+b_j)(b_j-1), since every increase of the walk is a retained target pick.

If b_u=b_v=b>=2 on an edge, let x_v be the penultimate turn of v and y_v=c(last turn of v). Suppose x_v>x_u. For observer v and target u, the retained target is already complete at x_v-1, so J>=1 through x_v-1, J>=0 until last(v)-1, and J>=-1 afterwards. It follows that

    x_v-1-y_v <= sum J <= 2b(b-1).

Writing k=max_v b_v, every such later endpoint satisfies

    x_v <= y_v+2k^2+1.                                     (5)

Since last(v)>=x_v+1, also y_v<=m-x_v, and hence x_v<=m/2+k^2+1. The bound is valid for arbitrary words, without any round hypothesis.

The snake word consisting of any permutation of all vertices followed by its reversal is universal on every graph. For a pair with earlier first turn i and later first turn j, the earlier-to-later retained walk never exceeds zero; in reverse the suffix maximum is 1 until first(j)-1, then 0 until last(j)-1, then -1. Its sum is zero because the score of last(j) equals first(j), up to a harmless unit (indeed exactly equal). Nonnegative corrections preserve fairness. Thus M>=2n, and we may use the large-m inputs below on a maximum word.

## 2. Quadratic upper bound

For m=M>=2n>=10,000,000, Agent17's Eq. (6) gives k<(11/4)sqrt(m), while Eq. (11) gives m<=3n+3alpha+35-k/2. In particular some vertex has count at most 6.

The same paper's count-gap witness gives, for x>y on an edge, x-y<=1+x^2/m<1+121/16<9. Therefore adjacent counts differ by at most 8. Every shortest path is induced; alternating vertices of such a path are independent, so the diameter is at most 2alpha-1. From a vertex of count <=6 we get

    k <= 6+8(2alpha-1) <= 16alpha.                         (6)

Call a vertex late if b_v>=2 and x_v>m/2+k^2+1. By (5), adjacent late vertices cannot have the same count. Color the late vertices by count modulo 9. Distinct counts in the same class differ by at least 9 and cannot be adjacent either. Each class is independent, so there are at most 9alpha late vertices.

Every nonlate vertex with a positive count has its first b_v-1 picks by the indicated time. The total number of these picks is at least m-n-9k alpha, even allowing zero-count vertices. Thus

    m-n-9k alpha <= m/2+k^2+1,
    m <= 2n+18k alpha+2k^2+2 <= 2n+800 alpha^2+2.

This proves (1).

## 3. Quantitative necessary deficit

Let B0=3n+3alpha, D=B0-m and d=D+36. The same large-m Eq. (11) gives d>=1 and k<=2(D+35)<=2d. We use the source terminal cut ell=floor((m-Q)/3)+1, s=m-ell, Q=max_edge(b_i+b_j)<=2k. Set Z=#vertices with zero tail picks, B=set of vertices with at least two tail picks, Delta=alpha-|B|. By Agent17's Eq. (4) and its proof, B is independent, at most one vertex has three tail picks, none has more, and

    ell=n+alpha-Z-Delta+epsilon<=n+alpha,
    D>=3Z+3Delta-Q-3epsilon+1,

where epsilon is 0 or 1 and epsilon<=Z. In particular

    Z <= (D+2k+2)/3 <= 2d.                                  (7)

If k^2>=m/7, then n<=m<=7k^2<=28d^2.

Otherwise k^2<m/7. Agent17's Eq. (7), applied to an edge between two vertices with exactly one tail pick, shows their head counts agree: any positive oriented head difference would force at least 2m/(7q)>=m/(7k)>k observer picks. Thus their total counts also agree.

Call tail-one vertices bad if x_v>y_v+2k^2+1, with x_v=0 for b_v=1. By (5) and the equal-count property, two bad vertices cannot be adjacent, hence at most alpha are bad. For all good tail-one vertices, every head pick is at position at most ell+2k^2+1, because their last-turn score y_v is <=ell. Every other vertex belongs to the exhausted set, busy set, or bad tail-one set, and these sets together have size <=Z+2alpha. Counting their head picks pessimistically as k each yields

    s <= ell+2k^2+1+k(Z+2alpha),
    n-D <= m-2ell <= 2k^2+1+k(Z+2alpha)
         <= 12d^2+4d alpha+1.

Since 1+D=d-35<=d^2 for d>=1, this gives n<=13d^2+4d alpha. Combining both cases yields

    n <= 28d^2+4d alpha.

The positive-root bound d>=(sqrt(alpha^2+7n)-alpha)/14 proves (2). The diverging and square-root deficit statements follow by rationalizing the numerator. In particular, alpha=o(n) cannot give a bounded additive deficit even when the leading bound is attained.

## 4. Explicit square-root-scale construction

Take integers r>=3, t>=1, and a>=P=r(r+1)/2-3. Form a clique A_1,...,A_a, a center c with t private leaves B_1,...,B_t, and an induced path u_3-u_4-...-u_r. Attach c to A_1 and to u_3; there are no other cross edges. This is connected. Its order and independence number are

    n=a+r+t-1,
    alpha=t+1+ceil((r-2)/2).

Indeed the leaves, one clique vertex, and a maximum independent set of the path attain the latter. An independent set omitting c cannot exceed it, and one including c excludes the t leaves and u_3, and uses at most one clique vertex, hence cannot improve it.

Use this word:

1. c B_1 ... B_t c.
2. A_1 ... A_a.
3. For q=1,...,r, append u_j in increasing j for max(3,q)<=j<=r.
4. A_a ... A_1.
5. B_1 ... B_t B_t ... B_1.

The path vertex u_j receives j picks; the path phase contains P picks. Total length is

    m=2a+P+3t+2.

Let E=t+2+a+P be the final path turn. Then 2m-3E=a-P+3t-2>=1.

For every path edge joining counts p,p+1, the projection is (L H)^p H. Low-to-high has a nonpositive retained walk and zero final height, giving nonpositive defect. High-to-low has suffix maximum 1 until the high's (p-1)st turn, 0 until its pth, -1 until its last, and -2 thereafter. If these three turns are h_(p-1),h_p,h_(p+1), the sum of suffix maxima is their sum minus 2m+3. This is <=3E-2m-3<0. Nonnegative corrections make the exact defect no larger. The c-to-u_3 edge also has retained prefix dominance, since both c turns precede all u_3 turns; in reverse the same staircase and three-turn bound apply.

On clique edges the projection is A_i A_j A_j A_i for i<j. First position x_j=t+2+j, last score y_j=2t+j; their difference is 2-t<=1. Thus the later-to-earlier suffix-max sum x_j-1-y_j<=0, and the other orientation has nonpositive retained walk. On the link c-A_1 the same reverse suffix-max sum x_1-1-y_1<=0 applies; the other orientation has nonpositive walk. Finally, each buffer leaf projects c B c B B. Its forward defect is -2; its reverse defect is b_1-c(b_2)-c(b_3)-1, where b_1<=t+1 and c(b_2)+c(b_3)=2t+1. Both are nonpositive. This proves universality on every edge.

Taking a=P, t=1 gives n=P+r and m=3P+5=3n-3r+5, proving (3). Since n~r^2/2 and alpha~r/2, alpha/sqrt(n)->1/sqrt(2) and m/n->3. By the established general upper bound, M/n->3 as well. The additive deficit of this word is 3alpha+3r-5=O(sqrt(n)); (2) shows the order cannot be improved for these graphs.

For 0<c<1/sqrt(2), choose t=1 and a=ceil(r^2/(4c^2)), eventually >=P. Then alpha/sqrt(n)->c and m/n->2+2c^2. For c=0 choose a=r^3 and t=1. For c>=1/sqrt(2), choose a=P and t=max(1, floor((c-1/sqrt(2))*sqrt(P))+1). Then t=O(r), alpha/sqrt(n)->c, and m/n->3. This proves (4).

The same construction with a=P and t=o(P) allows independence growing much faster than sqrt(n), still sublinear, without reducing the leading limit. It replaces the prior all-density proof's more expensive beta=0 endpoint, which remains a valid construction.

## Scope and evidence

The constructions and inequalities are analytic. The large-m inequalities and excursion lemma in Sections 2-3 depend on Agent17's author-level quantitative companion; Sections 1 and 4 use the exact source arc criterion directly. These are new author candidates, not independently accepted mathematical results or a separate verified-original count. The sharp leading envelope at arbitrary fixed c between zero and 1/sqrt(2), and full graph-family classification, remain open.