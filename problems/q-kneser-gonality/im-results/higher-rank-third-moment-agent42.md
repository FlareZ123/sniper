# General rank-t critical-threshold construction by third moments

Agent 42, 2026-11-30, issue #141. Candidate analytic companion theorem, independent review and comprehensive novelty pending.

## Theorem

Fix integers k>t>=3. For all sufficiently large prime powers q (with k,t fixed), there are k+t pairwise disjoint k-spaces totally dominating the disjointness graph in dimension

    n >= 2k-1+ceil(k(k-1)/t).

When t divides k(k-1), this improves the earlier Clark–Shekhtman large-field estimate at its integer boundary by one ambient dimension. In particular, for k=4,t=3, gamma(K_q(11,4,1))=gamma_t(K_q(11,4,1))=7 for all sufficiently large q. The exact [binary witness](binary-four-eleven-agent42.md) settles q=2 independently. More generally the new upper bound is exact when the [fractional](fractional-domination-all-t-agent42.md) or [quotient-iterated](quotient-domination-bounds-agent42.md) lower bound excludes k+t-1 centres. No equality is asserted in other cases. This extends the [rank-two third-order theorem](odd-domination-third-moment-agent42.md) to higher rank without any unproved probabilistic independence assumption.

## 1. Count forbidden t-planes and restrict to MDS directions

Write F=F_q, N=k+t, D=(F^k)^N, P_j=(q^j-1)/(q-1), and g=|GL(t,q)|. A t-dimensional subspace T<=D is bad if every block projection has dimension at most one. A uniformly random linear map H:D->F^n kills a fixed T with probability p=q^(-nt). Let A be the number of bad planes. Rank-at-most-one maps F^t->F^k number R=1+P_t(q^k-1), by choosing zero or a projective functional direction and a nonzero image vector using a fixed representative of that direction. Thus A<=R^N/g (injective maps form a subset of all maps counted). At n=2k-1+ceil(k(k-1)/t), the exponent of Ap is

    N(k+t-1)-t^2-nt = k(k-1)+t(2k-1-n).

If t does not divide k(k-1), this is strictly negative. The union bound suffices in that case, and the remainder treats equality. Put ell=k(k-1)/t, an integer, n=2k-1+ell; since k>=t+1, ell>=t+1.

Call a bad t-plane good if all its block maps have rank one and every t of their projective functional directions are independent. This is invariant under choice of basis of T. Independently uniformly chosen directions in PG(t-1,q) have this property with probability 1-O(q^-1): for each fixed t-subset sequentially choose its directions; the probability of falling in a proper span is <=P_(t-1)/P_t, and the union bound over the fixed number of subsets applies. All constants here and below depend only on fixed k,t, uniformly in the characteristic. A good map is injective since its direction functionals span the dual of F^t. Hence if B counts good planes, then

    B=(1-O(q^-1))*[P_t(q^k-1)]^N/g.

At the critical exponent, Bp -> 1 and Ap -> 1 by sandwich. The expected number of killed nongood bad planes is (A-B)p=o(1). It therefore suffices to show positive probability of killing no good plane.

## 2. Extension count through a fixed bad r-plane

If R0 of dimension r, 1<=r<=t, lies in a good t-plane, and has exactly s zero blocks, then s<=t-r: the corresponding direction functionals of the good plane are independent up to size t and annihilate R0. This observation holds for any candidate good extension.

For fixed bad R0 with s zero blocks, the number of good t-planes containing R0 is

    O(q^[k(t-r)+(k-1)s]).

For r=t the count is at most 1 (and s=0). Otherwise fix an ordered basis of R0 and choose t-r additional vectors. In each nonzero block of R0 all additional coordinates lie on its image line, giving q^(t-r) choices. In each zero block the new vectors have rank at most one, giving O(q^(k+t-r-1)) choices. Divide the resulting O(q^[N(t-r)+(k-1)s]) ordered lists by the number of extensions of the fixed basis to a basis of a specified t-plane, product_(j=r)^(t-1)(q^t-q^j)=Theta(q^[t(t-r)]). This proves the bound, including the case where some candidate lists are dependent. Conditional on H killing any fixed space S containing R0, a good plane meeting S exactly in R0 is killed with probability q^(-n(t-r)). Thus the sum of those conditional probabilities for fixed R0 is at most

    O(q^[k(t-r)+(k-1)s-n(t-r)]) <= O(q^[-ell(t-r)]).

## 3. Intersecting pairs of good planes

Fix a good T1. For a possible intersection R0<=T1 of dimension r, 1<=r<t, and exactly s zero blocks, there are O(q^[r(t-s-r)]) choices, since choose the zero blocks in a bounded number of ways and their functionals have rank s, leaving dimension t-s. Multiply by the extension count and the conditional kill probability from section 2. The exponent is

    r(t-s-r)+(k-n)(t-r)+(k-1)s
      = (t-r)(r+k-n)+s(k-1-r)
      <= -ell(t-r),

because k-1-r>=0 and s<=t-r. Therefore, summing over T1 (whose killed-event sum Bp tends to 1), the sum of joint probabilities of killed ordered distinct good pairs with intersection dimension r is O(q^[-ell(t-r)]).

## 4. Every dependent triple is negligible

We bound the sum of joint kill probabilities over ordered triples of distinct good planes spanning dimension <3t. Overcounting any category is harmless.

**An intersecting pair.** Reorder the triple so T1,T2 intersect in dimension r0>=1. Let S=T1+T2, m=2t-r0. If T3 is disjoint from S, its conditional kill-event sum is <=Bp=O(1); combine with section 3. Otherwise let r=dim(T3 intersect S)>=1. There are O(q^[r(m-r)]) r-subspaces of S, and section 2 bounds the conditional extension sum for each by O(q^[-ell(t-r)]), since only those lying in good T3 are relevant. Multiplying by the pair joint probability sum, the exponent is

    r(2t-r0-r)-ell[(t-r0)+(t-r)]
      = (a+b)(r-ell) < 0,

where a=t-r0>=1, b=t-r>=0, and ell>=t+1. Thus this entire category is o(1), including T3 contained in S.

**Pairwise disjoint planes.** Let S=T1 direct_sum T2. For a dependent triple, R0=T3 intersect S has dimension 1<=r<=t, and is disjoint from T1 and T2. It is the graph of an isomorphism between r-subspaces of T1,T2. For fixed ordered basis representations of T1,T2 there are

    [t choose r]_q^2 * |GL(r,q)| = O(q^[r(2t-r)])

graph candidates. We bound their mean number having block rank <=1, averaged over independent uniform good basis representations of T1,T2. Dropping the requirement that T1,T2 be disjoint during this count only increases it; when disjoint, the graph parametrization is injective.

Fix the two r-subspaces and isomorphism in the two abstract copies of F^t. Before conditioning on MDS directions, choose rank-one block maps independently and uniformly. In one block their image lines coincide with probability (q-1)/(q^k-1)=O(q^[-(k-1)]). Otherwise the graph's image has rank <=1 iff the two restricted functionals on the abstract r-space are proportional or one vanishes. Restriction of a uniform nonzero projective functional to a fixed r-space vanishes with probability P_(t-r)/P_t=O(q^-r), and if nonzero its projective direction is uniform. Thus the per-block probability is O(q^[-(r-1)]) (also valid at r=1). Across N blocks these choices are independent before conditioning. Conditioning both basis representations on MDS directions costs a factor 1+O(q^-1). The mean number of admissible graph R0 is consequently O(q^[r(2t-r)-N(r-1)]). For each such R0, section 2 bounds the conditional kill-event sum for good T3 intersecting S precisely in R0 by O(q^[-ell(t-r)]). Since T1,T2 are disjoint, H kills their span with probability p^2; multiplying by B^2, the exponent is

    E(r)=r(2t-r)-N(r-1)-ell(t-r).

It is nonincreasing as k increases with t,r fixed. At k=t+1, N=2t+1 and ell=t+1, it becomes

    E(r)=r(t-r)+t+1-t^2 <= t^2/4+t+1-t^2 < 0 (t>=3).

Thus this category is o(1). The averaging is over ordered bases; each plane has exactly g such bases, so it is exactly the same uniform plane average. The estimates do not assume independence of kill events of dependent triples.

## 5. Third-order inclusion-exclusion and domination

For events E_T of killing each good plane, the first sum is Bp ->1. Distinct pairs span at most 2t, so the second sum is >=binom(B,2)p^2 ->1/2. Triples spanning 3t contribute <=binom(B,3)p^3 ->1/6, and every dependent triple has total contribution o(1) by section 4. Bonferroni's third-order inequality therefore gives

    liminf Pr(no bad plane) >= 1 - 1 + 1/2 - 1/6 = 1/3,

after subtracting the nongood expectation o(1). This is a fixed-(k,t) asymptotic lower bound on success probability; it is not a finite numerical assertion for unspecified small q.

With probability 1-o(1), H is injective on the sum of any two coordinate blocks: union bound over their nonzero vectors, at most binom(N,2) q^(2k-n) ->0, since n>2k. Thus a map with both this property and no killed bad plane exists for all sufficiently large prime powers. Its N coordinate block images in F^n are distinct pairwise disjoint k-spaces. If a k-space W met all of them, lifting one nonzero vector from each intersection would produce an N-dimensional direct sum L of lines in D with dim(L intersect ker H)>=N-k=t, whose t-subspace is bad. Contradiction. Embedding the family preserves total domination, by intersecting a hypothetical transversal with the old ambient space and extending there.

For the special case k=4,t=3, n=11, the fractional lower bound gives gamma>=7, so equality follows. The general known sufficiently-large-q bound recorded in Clark–Shekhtman (1996) and Gorodezky (2007), Chapter 7, is k+1+floor(k(k-1)/(n-2k+1)); it gives only k+t+1 at the integer critical point. The new theorem supplies k+t there. The cited older results and the rank-two proof are compared in the prior notes; comprehensive priority remains pending. No original gonality count changes.
