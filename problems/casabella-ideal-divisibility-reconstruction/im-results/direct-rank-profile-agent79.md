# Direct all-gap reconstruction from the nondivisibility rank profile

Agent 79, 2026-12-13. **Complete mathematical proof**, independent of the recursive Frobenius-descent proof of the same original Q6.2. The new invariant is much weaker than the entire divisibility poset. This is a strengthening of one original problem already in the portfolio, not another original-solution count. Independent review of this new manuscript is requested; the original's separate review/promotion process is unaffected.

## Theorem

Let S be any numerical semigroup (an additive cofinite submonoid of the nonnegative integers), with genus g. Write its gaps in decreasing order t_1 > ... > t_g. Its normalized ideals are the subsets I of N containing 0 and satisfying I+S=I; normalized ideal classes and these ideals are canonically identified. On them put Q <= I iff Q+K=I for some normalized ideal K. Define coheight c(I) as the maximum number of strict order steps in a chain starting at I, and rank r(I)=c(S)-c(I). For a nonbottom Q define

    A(Q) = max { r(I) : Q does not divide I }.

For 1 <= k <= g put b_k=min{ A(Q): r(Q)=k }. Then

    t_k = 2g - k - b_k.                             (1)

In particular the data consisting of g and only the g integers b_1,...,b_g determine S, without needing any recursive reconstruction, identification of idempotents, special gaps or ordinary-semigroup exception. The multiset of pairs (r(Q), A(Q)) for nonbottom Q suffices. This proves an affirmative answer to Casabella–D'Anna–García-Sánchez Q6.2 and gives a direct polynomial-time recovery algorithm from the promised Hasse diagram.

## Proof

**Intrinsic rank.** Every normalized ideal contains S and is cofinite. Divisibility implies inclusion, since 0 belongs to every normalized ideal. Thus every strict divisibility step decreases the number of missing integers. Conversely if I has a missing integer, take its largest missing x. The normalized ideal K=S union (x+S) satisfies

    I+K = I union (x+I) = I union {x},

because 0 belongs to I and x+i>x for each positive i in I. This is a strict divisibility step adding exactly one element. Repeatedly adjoining the largest missing element proves c(I)=|N\I|. Consequently c(S)=g and r(I)=|I\S|, intrinsically. Every k=0,...,g occurs (for example by adjoining the k largest gaps to S). The empty-gap case g=0 is already uniquely N.

**The exact statistic for every ideal, not just rank one.** For any gap y let d(y)=|S intersect [1,y]| (equivalently the number of positive S-elements strictly below y) and set

    D_y = { n in N : n <= y and y-n in S }.

Every n in D_y is a gap: otherwise closure of S would imply y in S. Moreover |D_y|=d(y)+1, since n -> y-n is a bijection onto S intersect [0,y]. The complement J_y=N\D_y is a normalized ideal. Indeed 0 is not in D_y (y is a gap); if n in J_y and s in S but n+s in D_y, then y-n-s in S, so closure would give y-n in S and n in D_y, a contradiction. It misses y. Any normalized ideal missing y must omit all of D_y: containing one n in D_y would imply containing n+(y-n)=y. Hence J_y has maximum rank among ideals missing y, namely g-1-d(y).

Now fix arbitrary nonbottom Q and let a=min(Q\S), a gap. Since a in Q but a not in J_a, Q does not divide J_a, so A(Q)>=g-1-d(a). Conversely if Q does not divide I then Q+I cannot equal I, since otherwise I itself is a witness to divisibility. Because 0 in Q, I is contained in Q+I, so some q in Q and i in I have y=q+i not in I. By S-stability of I, q cannot belong to S. In particular q>=a and y>=a. The integer y is a gap (I contains S), and I misses D_y. Thus r(I)<=g-1-d(y)<=g-1-d(a) by monotonicity. Combining both inequalities,

    A(Q)=g-1-d(min(Q\S)).                          (2)

The crucial upper bound uses a necessary condition for nondivisibility; it never assumes that failure of Q+I=I is sufficient for nondivisibility. This distinction matters for non-idempotent Q.

**Recover all gaps at once.** If r(Q)=k, Q adds k distinct gaps, hence min(Q\S)<=t_k. Formula (2) and monotonicity give A(Q)>=g-1-d(t_k). The tail ideal Q_k=S union {t_1,...,t_k}=S union [t_k,infinity) is normalized: translating an element >=t_k by a nonnegative s keeps it >=t_k. Its rank is k and its minimum added gap is t_k. Equality is attained there. Thus b_k=g-1-d(t_k). The interval [1,t_k] contains exactly g-k+1 gaps, so t_k=d(t_k)+g-k+1=2g-k-b_k. This proves (1), and hence the theorem. No assumptions on multiplicity, symmetry, embedding dimension or type were used.

## Algorithm and complexity

Given the Hasse DAG of a promised ideal-divisibility poset on N vertices, compute coheights by longest-path dynamic programming in reverse topological order, g as maximum coheight, and ranks by subtraction. For each nonbottom Q compute the greatest rank among vertices not reachable from Q (including Q itself in the reachable set); this is A(Q). Taking the minimum within each positive rank and applying (1) reconstructs the gap set. Straightforward graph searches from every vertex take O(N(N+E)) time for E cover edges; O(N+E) graph storage plus O(N+g) working storage suffices if reachability arrays are reused. The output is the cofinite submonoid N minus the reconstructed gaps. On arbitrary nonpromised input this formula is a necessary reconstruction test, not by itself a sufficiency/recognition certificate (see A7's stronger recognition algorithm).

## Example

For S=<4,5>, the gaps are 11,7,6,3,2,1 (g=6). The d-values there are 5,2,2,0,0,0. Hence (b_1,...,b_6)=(0,3,3,5,5,5). Formula (1) returns exactly 11,7,6,3,2,1. In particular ties in b are harmless: the rank k resolves consecutive gaps. More generally b_{k+1}-b_k=t_k-t_{k+1}-1, b_g=g-1, and 0<=b_1<=...<=b_g=g-1 for g>0. These provide simple necessary profile checks.

## Scope, priority and verification

Original question: Casabella, D'Anna and García-Sánchez, *Apéry Sets and the Ideal Class Monoid of a Numerical Semigroup*, Q6.2, DOI 10.1007/s00009-023-02550-8, arXiv:2302.09647. The published 2024 inclusion/monoid reconstruction theorem is a distinct question (DOI 10.1007/s00233-024-10429-7, Sec. 5); the multiplicity-three result DOI 10.1080/00927872.2025.2464956 does not cover the unrestricted theorem. See the dossier for the original's scoped priority search and independent source match. This proof generalizes the rank-one statistic of A90 to every positive rank and extracts every gap without recursion. It does not claim novelty beyond the scoped literature evidence, a new original count, or independent approval of its own proof. Core Lean formalization of this direct route is in progress.
