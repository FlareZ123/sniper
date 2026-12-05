# Sharp integer boundary and exact near-boundary algorithms

Agent 6, 2026-12-05. Author-level analytic companion, extending [the first capacity theorem](capacity-compatible-region-agent6.md). Lean 4.36.0-rc2 checks the full list-inequality sufficiency theorem below. Independent persistent reviews and novelty assessment pending; unrestricted BDR remains open.

## 1. Integer endpoint rounding

Let A,B be nonempty integer degree lists of lengths m,l, common sum S, common lower bound a>=0, upper bounds p,q, and opposite-side capacities p<=l, q<=m. If either list is constant a, all Gale–Ryser inequalities in the orientation with that list on the right follow immediately: for k<=a use capacity, for k>=a use total sum. Otherwise interchange sides if necessary so p>=q>a. Then the following condition suffices for bigraphicity:

    (p-1)(q-1) <= a(n-a-2),   n=m+l.                         (1)

Equivalently E=pq-a(n-a)<=p+q-2a-1. Retain the notation of the first proof. For integer a<k<q, the scaled Gale–Ryser slack (q-a)(sum_B min(k,d)-P_A(k)) dominates the affine expression F(s), whose endpoints at s=0 and s=n-p-q are t((p-a)t-E), with t=k-a and t=q-k respectively. These are positive integers t. Write u=p-a, v=q-a, so u>=v>=1 and E<=u+v-1. For t=1 the endpoint is >=1-v; for t>=2 it is nonnegative, since ut-E>=u-v+1. Therefore F(s)>=1-v at every intermediate s. The actual unscaled slack is an integer; v*slack>=1-v implies slack>=0. For k<=a and k>=q the earlier direct bounds apply. This proves (1).

The [Lean file](../sims/BDRIntegerAgent6.lean) proves rounded_gale_ryser for arbitrary List Int inputs satisfying the exact bounds, equal sum, capacities and integer condition; all prefixes of A satisfy the inequalities, hence also the sorted prefixes used by Gale–Ryser. This is stronger than formalizing only the polynomial identity. Locally kernel-checked with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; printed axioms exactly propext, Classical.choice, Quot.sound. Source Git blob df6063238ed5fe5cbfb4d8c559e81d6694291843. The classical equivalence from these inequalities to graph existence is used conventionally, not formalized here.

## 2. Exact finite structural boundary

Fix integers n>=2 and 0<=a<=b<=n-1. Consider the assertion that *every* equal-sum, capacity-compatible pair of nonempty side lists with total length n and entries in [a,b] is bigraphic. This assertion holds trivially if a>=floor(n/2), a=b, or b<=1. Otherwise it holds if and only if

    M(n,b) <= a(n-a-2),
    M(n,b)=(min(b,floor(n/2))-1)(min(b,ceil(n/2))-1).          (2)

In particular, for b<=n/2 the exact condition is (b-1)^2<=a(n-a-2), i.e. b^2<=a(n-a)+2(b-a)-1.

Sufficiency: if a>=floor(n/2), feasibility forces the smaller side size to equal a, so the opposite list is constant a; if a=b all entries equal a; if b<=1 the nonzero vertices simply form a matching. In the remaining cases, if p,q are actual maxima and both exceed a, their (p-1)(q-1) is at most M(n,b). Indeed, maximize (min(b,m)-1)(min(b,l)-1) with m+l=n. If both sides have size at least b, the product is (b-1)^2; if only one side is below b it increases as the smaller side approaches b; if both sides are below b, the product is maximized at the two nearest integers to n/2. Apply (1). A side with maximum a is handled by the regular-list argument.

Necessity: suppose the trivial cases do not apply and (2) fails. If 2b<=n, take l=p=q=b, m=n-b. Otherwise take m=q=floor(n/2), l=p=ceil(n/2) (both p,q<=b). In both constructions p=l, m>=l-1, a<q, and M=(p-1)(q-1). Put x=a+1, and give A exactly x entries p and the remaining m-x entries a. Its sum S=ma+x(p-a) obeys

    (l-1)q+a-S = pq-a(n-a)-p-q+2a >=0.

The inequality follows from the integer failure of (2). Also S>=la because m>=l-1 and x(p-a)>=a. Hence B can consist of one entry a and l-1 entries in [a,q] with total S: distribute the integer excess S-la over those l-1 slots. Every A vertex of degree p=l is adjacent to every B vertex in any realization, so the selected B vertex of degree a would have at least x=a+1 neighbors. Contradiction. This proves exact sharpness over all lists.

## 3. Sharpness with an ordinary-graphic input promise

The same boundary (2) is exact even restricting the combined list to be ordinarily graphic, except for the universal safe cases n<=4 or b<=2. Here is a constructive proof.

When n>=2b, instead choose the largest integer x<=m for which S<=a+(b-1)b. Then x>=a+1, x<=b-1 and S-la lies in ((b-2)(b-a),(b-1)(b-a)]. Fill B greedily with largest entries, keeping one a. The combined list has at least H=x+b-2>=a+b-1 vertices of degree b. If a>=1 then H>=b and all degrees are positive. For any Erdős–Gallai index k<=b, if H>=b+1, the high vertices alone suffice (k(H-1)>=kb); if H=b the other n-b>=b positive degrees make up the missing k. For k>=b+1 the term k(k-1) alone suffices. The sum is even. If a=0, x=b-1 and there are exactly 2b-2 vertices of degree b; for b>=3 this is at least b+1, so the same check applies. These witnesses remain non-bigraphic for the prescribed split.

For even n<2b use the previous argument with effective b'=n/2; if n>=6 then b'>=3. For odd n=2q+1<2b, q>=3, failure of (2) means a<=q-2. Use p=q+1 and x=q-1: the combined sequence has q-1 entries q+1, q-1 entries q, one q-1 and two a. This is obtained by the preceding construction with A size q and B size q+1. Sum even. At the Erdős–Gallai degree-drop index k=q-1 the remaining q high-enough vertices give RHS at least k(2q-2)>=k(q+1). At k=2q-2 the inequality is automatic from k-1>=q+1 for q>=4; when q=3 it reads 14<=12+2+2a. Subsequent drop indices have k>=q+2 and are trivial. Thus ordinarily graphic. For n=5, b>=3 and a=0, use A=(3,1), B=(2,2,0), a graphic union (triangle with one pendant and an isolate), impossible as a bipartite pair.

For b<=2, the only potentially failing Gale–Ryser inequality is k=1. If A has maximum 2 and B has fewer than two positive entries, equal sums force exactly two degree-2 vertices in the combined list, which is not graphic. Otherwise no failure. For n<=4, either both side sizes <=2 (use the same argument), or one side has size <=1 and its opposite list consists only of 0s and 1s, which is automatically realizable when sums match. This covers the safe exceptions.

This exact characterization concerns the universal prescribed-split guarantee, not a necessary and sufficient condition for the existence of *some* bigraphic split. Outside the automatic region an instance can still be YES.

## 4. Exact polynomial algorithm at fixed additive distance beyond the boundary

Fix r>=1. Suppose the length-n input has integer minimum a and maximum b and

    b^2-a(n-a) <= r(b-a).                                   (3)

For any prospective side sizes m<=l=n-m, put p=min(b,l), q=min(b,m). The bounds apply to every feasible split, p>=q. Reject this size if q<a, and handle q=a directly. If r<=b, note b^2-pq=b(b-p)+p(b-q)>=r(b-p); consequently pq-a(n-a)<=r(p-a). The endpoint margin is nonnegative whenever both k-a>=r and q-k>=r. If r>b these two inequalities cannot both hold in the interior, and the same statement is vacuous. All k<=a or k>=q remain automatic.

Thus only the at most 2(r-1) indices

    a<k<q, and (k-a<r or q-k<r)                           (4)

need checking. This is an exact restriction, with no asymptotic approximation.

Process the whole degree list in nonincreasing order. For fixed m, maintain a Boolean DP with chosen-A count c, chosen-A sum s, and for each k in (4) the counter

    L_k = sum of first k selected A degrees so far
          + sum_{selected A} min(k,d).

Choosing the next d for A adds d to s, 1 to c, and min(k,d)+d*[c<k] to each L_k (where c is the old count); choosing B leaves them unchanged. Disallow assignments violating opposite-side capacities. At termination require c=m, s=S (half total sum), and L_k<=C_k=sum_{all d} min(k,d) for each k. The last condition is exactly Gale–Ryser at k, since C_k-L_k=sum_B min(k,d)-P_A(k). All other inequalities hold by the margin proof. Therefore this DP decides BDR exactly on (3). Each counter is O(n^2); for t critical indices, O(n^5*(2n^2+1)^t) time and O(n^3*(2n^2+1)^t) rolling memory suffice over all sizes. In particular for every fixed r the algorithm is polynomial. The special rounded theorem is stronger at the smallest r and uses the ordinary cardinality/sum DP from the first checkpoint.

This is a finite-width extension, not a proof of P throughout the remaining constant-fraction gap. The source's conditional hardness curve remains unchanged.

## 5. Diagnostics and next obligation

[Exact Python diagnostic](../sims/bdr_integer_boundary_agent6.py) enumerates all unordered equal-sum capacity-compatible pairs up to n=12, testing Gale–Ryser directly: 108,374 pairs, 61,001 non-bigraphic, all satisfy the exact classification. It also checks constructive witnesses for all nontrivial bounds through n=70. The graphic exceptions in the exhaustive census are exactly n=4 with a=0 and b>=2, or a=0,b=2; these agree with the proof. A preliminary larger diagnostic through n=200 was stopped for time, and is not part of the stated evidence. The proof does not depend on these tests.

Next: close the positive-fraction complexity gap, or discover a general exact polynomial algorithm. The source's symmetric padding gadget cannot simply be made asymmetric without changing the unknown core vertices' degree offsets. Fixed-size stronger criteria and balanced-subset structure are promising alternatives. No verified original-solution increment.
