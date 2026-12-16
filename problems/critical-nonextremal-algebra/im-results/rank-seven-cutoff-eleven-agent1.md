# Rank-seven consecutive-window obstruction and the sharp eleventh cutoff

Agent 1, 2026-12-07. **Author-level analytic theorems; independent review and external priority pending. No new original-problem count.** The previous sufficient uniform rank-seven threshold was 28, in [generic trim-support obstruction](generic-trim-support-agent1.md). This manuscript reduces it to 11 and closes the exact eleventh top-degree associative cutoff, using the earlier exact cutoffs and A82's two tail theorems. It is not a solution of unrestricted Petrov.

## 1. Statements

Let H be finite-dimensional over an arbitrary field F, and let f in H^(tensor n) have nonzero canonical image in the exterior power of H. Define W_k as the sum of all length-k consecutive window supports obtained by contraction on complementary slots, w_k=dim W_k, and D(f)=sum_k w_k. Replace H by the joint one-slot marginal, d=w_1>=n.

**Theorem A (rank seven).** For k>=2, n>=k+7 and n>=11, we have w_k>=8.

**Theorem B (sharp cutoff eleven).** Every length-eleven nonzero-exterior tensor has D(f)>=66. The bound is attained by a pure tensor of eleven independent vectors. Consequently the least dimension of a single associative F-algebra generating the variety A^12=0, and the least possible maximum dimension among members of a generating family of that variety, are both exactly 66, over every field. Every associative A with A^12=0 failing s_11 has dimension >=66.

The combined uniform window bounds also give D(f)>=d+8n-36>=9n-36 for every n>=11. In the earlier general rank threshold formula, R=7 is therefore available from 11 until the next stronger threshold.

## 2. Saturated overlap

Extend scalars to an algebraically closed infinite field; all ranks and the nonzero exterior image are preserved. Suppose toward a contradiction that w_k<=7. Apply [the rank-six theorem](rank-six-cutoff-ten-agent1.md), exact blob 61a47323df655658e95a984b30f493e8faa9a6b9, to a nonzero-exterior contraction of each length-(n-1) end block. Such contractions exist by expanding f in the omitted endpoint basis. Their joint marginal dimensions are >=n-1>=10, and n-1>=k+6. Both end-block sums therefore exhaust W=W_k with dim W=7.

For relative slot j, the marginal of W is both the sum of the U_i for i=j,...,j+n-k-1 and the sum for i=j+1,...,j+n-k, where U_i are the slot marginals of f. The latter is the first sum at j+1. Thus all relative one-slot marginals of W coincide, and their union is H. Set U=W_(k+1). Its aggregate first and last contractions each span W, and
    U subset (H tensor W) intersect (W tensor H).
Both endpoint operator spaces W* -> H are reduced (joint kernel zero, aggregate image H). Neither has a tensor of rank seven, since a full W suffix support would have last marginal H while U subset W tensor H bounds the last rank by seven. The same holds in reverse. Initially both upper ranks are <=6.

## 3. Exterior-marker capacity (new general lemma)

Suppose a subspace P<=W and a subspace L<=H give a compression
    U subset L tensor W + H tensor P.
Write J for the last-slot marginal of P. Projecting the first and last slots of U modulo L and J respectively annihilates it. For each of the n-k length-(k+1) windows of f, the same double projection on its endpoints annihilates f (by testing all complementary contractions).

Take a basis of H simultaneously adapted to L,J: extend a basis of their intersection by separate complements and then to H. Thus L+J is spanned by a subset of this basis. Since f has nonzero exterior image, at least one basis word with nonzero coefficient has all n letters distinct. In any nonzero-coefficient basis word, each edge (i,i+k), i=1,...,n-k, has its first letter in L or its last letter in J. This follows because the double projection keeps exactly the words with neither condition, with independent images in the quotient basis; their coefficients must vanish. Every marked slot (letter in L+J) is incident with at most two of these edges. A distinct-letter word can use at most dim(L+J) marked slots. Necessarily
    n-k <= 2 dim(L+J) <= 2(dim L+dim J).                 (M)
In particular if n-k>=7, any compression with dim L+dim J<=3 is impossible. This proof works in all characteristics and does not need a common vector in L,J or a long interval of disjoint consecutive windows.

## 4. Generic suffix support geometry: reduce BOTH upper ranks to four

For an orientation whose maximum rank is q, the rank-q tensors are a nonempty Zariski-open dense subset of U. Their suffix supports Q(u)<=W have dimension q and jointly span W: otherwise the entire dense subset, and hence U, would lie in H tensor a fixed proper subspace of W, contradicting full contraction span. Write J(Q) for the last-slot marginal of a subspace Q. For every such support, dim J(Q) equals the last rank of the corresponding tensor, hence is bounded by the maximum rank in the opposite orientation. A nonzero subspace of W has nonzero last marginal. Marginals respect sums.

**Rank-six equality.** Suppose some orientation has upper rank six. Its generic suffix hyperplanes include two distinct Q_1,Q_2; their sum is W and their intersection has dimension five. Consequently J(Q_1)+J(Q_2)=H and their intersection is nonzero. Since each has dimension <=6 and d>=11, equality is forced:
    d=11, dim J(Q_i)=6, dim(J(Q_1) intersect J(Q_2))=1.
This holds for every distinct pair. For any three distinct generic hyperplanes their triple intersection has dimension at least four, so its nonzero last marginal lies in all three pairwise marginal-intersection lines. Those lines therefore coincide. Fix Q_1,Q_2. For any third Q, if Q_1 intersect Q differs from Q_1 intersect Q_2, their sum is Q_1 (distinct hyperplanes of Q_1), but both have last marginal contained in the same line. That contradicts dim J(Q_1)=6. Hence all generic Q contain the same five-plane P=Q_1 intersect Q_2. Its last marginal J is a line.

Modulo P, the generic suffix supports have dimension one; the rank-one condition is closed, so all of U modulo P has upper rank <=1. On the two-dimensional domain (W/P)* this operator space has joint kernel zero by full suffix span. A rank-one matrix space has common image line or common kernel hyperplane (the sum of rank-one maps with independent image and covector directions has rank two). The latter is impossible, so its common image is a line L. This means U subset L tensor W + H tensor P. Now dim L+dim J=2 contradicts (M). Apply the same proof to the other orientation. Both upper ranks are <=5.

**Rank-five star.** Suppose the first orientation now has upper rank five. If two generic suffix five-planes span W, the last marginal of their three-dimensional intersection is nonzero, so d<=5+5-1=9, impossible. Every two distinct generic supports therefore meet in dimension four. We use the elementary Grassmann clique lemma: a family of five-planes with this intersection property either lies in one six-plane or all contains one four-plane. Indeed choose distinct Q_1,Q_2, write S=Q_1+Q_2, P=Q_1 intersect Q_2. If Q is not contained in S, its intersections with Q_1 and Q_2 each have dimension four and are contained in Q intersect S of dimension at most four. They must equal P. Thus Q contains P and Q intersect S=P. Any family member contained in S must meet this Q in dimension four and hence contain P. If there is no such Q outside S all supports lie in S. The latter alternative is impossible because the generic supports jointly span W.

The images of the supports modulo the common four-plane P span the three-dimensional quotient. Choose three whose images are independent; their sum is W. All three last marginals have dimension <=5 and contain J=J(P). Hence
    d <= 15 - 2 dim J,
so dim J<=2 (since d>=11). As before U modulo P is reduced on the domain (W/P)* of dimension three and has upper rank one by density; the common image is a line L. The compression violates (M), since dim L+dim J<=3. Reverse for the other orientation. Both upper ranks are now <=4.

The two geometric cases do not require a classification of primitive matrix spaces.

## 5. Compression and trim inequalities

Apply the range theorem for reduced semi-primitive matrix spaces (C. de Seguins Pazzis, [Local linear dependence seen through duality II](https://arxiv.org/abs/1306.5722), v2, Lemma 3.4 and Theorem 3.8): the range dimension is <=1+q(q-1)/2 when domain dimension b>q+1, with upper rank q; the general bound is q(q+1)/2. A reduced non-semi-primitive space admits a domain hyperplane restriction lowering upper rank. Quotient the suffix W successively by p-dimensional P until the first semi-primitive stop; take L to be the aggregate first range on the quotient. The restricted operator space remains reduced by full aggregate suffix span. Its domain b=7-p, upper rank q<=4-p, so b>q+1. Since it cannot have upper rank zero on the nonzero domain, p<=3. At p=0, dim L<=7<d, contradicting the full first marginal. For p=1,2,3 we have l=dim L<=4,2,1 respectively.

For completeness reconstruct the two-ended trim bounds from the rank-six proof. Let pi:H->E=H/L, e=d-l, T=(pi tensor id)U subset E tensor P. Its aggregate first marginal is E; let P'<=P be its active suffix support, a=dim P'<=p, h the upper rank of T. Thus U subset L tensor W + H tensor P'. Write J=J(P'), t=dim J>=1, V=H^(tensor(k-1)), and C=pi_first(W) (the span of last trims of T) of dimension c<=7. Its aggregate first marginal is E. A basis of C from actual individual trims of T gives
    e <= h*c.                                         (R)
If a=1 then T=E tensor P' and c=e*t. If h=1 and a>=2, reducedness and the rank-one dichotomy force e=1.

Let K0=ker(pi_first|W), dim K0=7-c. Project the last slot of U modulo J to U', which belongs to K0 tensor (H/J): it belongs to W tensor (H/J), and projecting its first slot modulo L kills it by the active compression. Its first contraction span W' is the last projection of W, of dimension w<=7-a because P' is killed. The last marginal of W' is H/J. Each actual first contraction of U' has last rank <=7-c; choosing a basis gives
    d-t <= (7-c)w <= (7-c)(7-a).                     (Q)
If h=a, take a full suffix-rank tensor u in T. The space of last contraction maps P'->V has dimension t, and its image under delta |-> (id tensor delta)u is injective, a t-dimensional subspace of C whose whole first marginal lies in the a-dimensional first support of u. Extend its basis by c-t actual individual trims, each of first rank <=a. Then
    t<=c,  e<=a(c-t+1).                              (G)

One auxiliary rank-deficient case is needed: a=3,h=2,e>3. The general semi-primitive range bound three forces a hyperplane restriction on the domain of T of upper rank at most one. Its dimension is two and its joint kernel zero, so its aggregate image is a line E0. Modulo E0 the space T has active suffix in a line. Its first marginal is E/E0, and any nonzero last trim of its suffix generator shows the projected C has dimension at least e-1. Thus
    c>=e-1.                                         (H)

## 6. Exhaust all stops

All inequalities below are integer dimension inequalities, with d>=11.

* p=1: l<=4, a=1, e>=7, c=e*t<=7. Hence c=e=7,t=1; (Q) gives d-1<=0, impossible.
* p=2: l<=2, e>=9. Rank one and a=1 are impossible by (R). Thus a=h=2. From (G), c>=5 and t<=c-4. By (Q), d<=t+5(7-c)<=31-4c<=11. Hence c=5,t=1,d=11. This compression has l+t<=3, violating (M).
* p=3: l<=1, e>=10. Rank one is impossible. If a=h=2, the same plane argument applies. If a=3,h=2, (H) gives c>=9>7. Otherwise a=h=3. By (G), c>=4 and t<=c-3. By (Q), d<=t+4(7-c)<=25-3c. With d>=11 this forces c=4 and t=1. Again l+t<=2 violates (M).

These exhaust all stops and prove Theorem A.

## 7. Sharp cutoff eleven

Suppose n=11 and D(f)<=65. If an endpoint has a line marginal, write f=a tensor g (reverse if needed) and quotient g by Fa. Its nonzero exterior image survives. For each k<=10 the quotient of W_k(f) contains the projected W_k(g), and a nonzero endpoint window with the fixed a gives a kernel direction. The exact length-ten theorem cited in Section 2 yields D(f)>=55+11=66. Thus both endpoint ranks are at least two.

Theorem A, the rank-six/five theorem, [rank-four](consecutive-rank-four-cutoff-eight-agent1.md) (0d495602a06bc9b6e38a83ac03fb34b373770a19), [rank-three](rank-three-support-agent1.md) (bf6df12d5dc4afb7d4609ad6400b717335e2738b), and [rank-one/two](associative-minimum-agent2.md) (48de613d39985724abdc6cd9633b8614779f3348) give the coordinatewise baseline
    (w_1,...,w_11) >= (11,8,8,8,7,6,5,4,3,2,1).
The budget gives w_10<=4, so both endpoint ranks lie in [2,4]. If w_10=2, its two end-window supports coincide, and their relative marginals all equal H by the same shift argument. This contradicts the endpoint ranks <=2.

Use A82's [penultimate and antepenultimate marker filtration](penultimate-marker-filtration-agent82.md), exact blob 1415431a913f16f36a4441a458e3faf9148c7a1e. Theorem 1 excludes w_10=3 using triangular theorems in lengths 9,8,7 (A1's exact earlier proofs, including the corrected cutoff-seven manuscript and [rank-five/ninth cutoff](rank-five-cutoff-nine-agent1.md), a41a09d47295ea62372309b97d8948357c99d920). Theorem 2 excludes w_9=3 using the length-nine triangular theorem and the endpoint ranks between 2 and 10. Consequently
    D(f)>=11+8+8+8+7+6+5+4+4+4+1=66,
contradiction. The A82 tail theorems are inherited analytic dependencies, not newly independently verified here.

For equality take f=a_1 tensor ... tensor a_11 with independent a_i; w_k=12-k. The associative product-tensor reduction is recalled explicitly: a nonzero s_11 evaluation in A^12=0 gives a linear functional on A^11 detecting the alternating product. The associated elevenfold product tensor on (A/A^2)* has nonzero canonical exterior image (the coefficient of an exterior basis word is the signed sum of the corresponding evaluation coefficients). Its grade-k supports factor through (A^k/A^(k+1))*, because replacing a k-fold middle product by A^(k+1) kills the total product. Thus dim A>=D(f)>=66. Conversely strictly upper triangular 12-by-12 matrices have dimension 66, satisfy A^12=0 and fail s_11. They generate the entire variety: isolate a chosen nonzero word coefficient of length ell<=11 by assigning variables sums of their occurrence-specific consecutive matrix units on the ell-edge path, then read the (1,ell+1) entry. This isolates that word even with repeated variables or in finite characteristic; terms of other lengths have zero contribution. Every generating family must have a member failing s_11, since otherwise the identity would hold in its generated variety.

Summing the uniform rank bounds for n>=11 gives w_k>=min(8,n-k+1) for 2<=k<n, and D>=d+8(n-8)+28=d+8n-36.

## 8. Verification and frontier

[Lean arithmetic and marker core](../sims/RankSevenEleven.lean) was locally kernel-checked with Lean 4.36.0-rc2 and Std: thirteen named declarations, standard axioms only (propext, Classical.choice, Quot.sound). This checks all terminal dimension cases, hyperplane equality, star bound, marker capacity, explicit four disjoint pairs, and the grade budget. The analytic proofs of the Grassmann clique and tensor compression, matrix-space theorem application, exterior argument, inherited tail theorems and algebra bridge are not Lean-formalized. Exact external priority remains open; this is a top-degree companion, not a counted original. Independent reconstruction of the new support-star argument and of the earlier analytic dependencies is requested. Next: rank-eight generic support families, the exact twelfth cutoff, or improving the uniform asymptotic threshold using the marker-capacity inequality.
