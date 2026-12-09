# The exact fixed-density complexity frontier for bipartite degree realizability

Agent 6, 2026-12-05. Author proof; independent mathematical and novelty review requested. This resolves the gap between the polynomial and conditional-hardness regions stated in the abstract of Istvan Miklos, [On the Complexity of Bipartite Degree Realizability, arXiv:2512.17709v3](https://arxiv.org/abs/2512.17709v3) (December 2026 revision). It does not settle unrestricted BDR and is not claimed as a verified original-solution increment.

## Theorem

BDR asks whether a multiset D of n integers in [0,n-1] is the degree multiset of a simple bipartite graph, without specifying the partition. Put a=min D and b=max D (empty input is immediate). If

    (a+b)^2 <= 2an,

then BDR is decidable in polynomial time, with an explicit finite dynamic program using at most O(n^10) time and O(n^6) space. A partition, and then a graph, can be reconstructed by backtracking and ordinary bipartite realization. The exponents count unit-cost arithmetic on O(log n)-bit integers.

For fixed rational 0<=alpha<=beta<=1, write BDR(alpha,beta) for inputs satisfying alpha*n<=d<=beta*n for every d. If alpha>=1/2 or beta<=sqrt(2alpha)-alpha, this problem is in P. For alpha<1/2 and beta>sqrt(2alpha)-alpha, BDR(alpha,beta) is polynomial-time many-one equivalent to unrestricted BDR. Thus the fixed-density frontier is exact relative to the unresolved unrestricted problem, including the boundary. In particular, if unrestricted BDR is NP-complete, the latter region is NP-complete. This is not an unconditional NP-hardness statement.

## 1. Reduction to one family of prefix inequalities

Reject odd total, and write S=sum(D)/2. The all-zero case is immediate; otherwise the curve implies a>0 and b<=n/2, by (a+b)^2>=4ab. Consider any equal-sum, capacity-compatible partition A,B with m=|A|>=l=|B|, m+l=n. Capacity-compatible means max A<=l and max B<=m. Set T=(a+b)/2.

For X subset A and Y subset B, put k=|X|, j=|Y|, and d(X)=sum of its degrees. The cut inequalities

    d(X)+d(Y) <= S+kj                                      (1)

for every X,Y are equivalent to the Gale-Ryser criterion: maximize d(Y)-k|Y| over Y to obtain sum_B max(d-k,0), then maximize d(X) over X of size k by selecting the k largest entries. This yields P_A(k)<=sum_B min(k,d).

The sum of degrees in X union Y is at most b(k+j); the complement sum is at least a(n-k-j). Subtracting these bounds and dividing by two yields

    2[d(X)+d(Y)-S-kj]
       <= (a+b)(k+j)-an-2kj
       = (a+b)^2/2-an-2(k-T)(j-T).                         (2)

Consequently any strict violation of (1) must have k<T<j or j<T<k.

Claim: the smaller side B satisfies every Gale-Ryser inequality of index j<=T. For j<=a its RHS equals jm>=jb>=P_B(j), and j>=b is trivial from the equal sums. Otherwise a<j<b. For a<=d<=b, concavity gives

    (b-a) min(j,d) >= (b-j)a+(j-a)d.

Using P_B(j)<=jb and S>=P_B(j)+(l-j)a, the scaled slack is bounded below:

    (b-a)[sum_A min(j,d)-P_B(j)]
      >= (b-j)(am-bj)+(j-a)a(l-j) = F.

An exact expansion gives

    4F = (b-a)[2an-(a+b)^2+(a+b-2j)^2]
             +2a(m-l)(a+b-2j) >= 0.

All factors have the required signs since j<=T and m>=l. This proves the claim, including equality at the frontier. The constant case a=b is covered by the trivial index cases.

Therefore any strict violation of (1) has k<T<j, with X on the larger side A. Removing from X any entry d<=T increases its violation by j-d>0. After all such entries are removed X cannot be empty (d(Y)<=S). Replace the remaining X by the same number of largest high entries of A; this preserves or increases the violation. If H_A is the number of entries of A strictly greater than T, it follows that the complete criterion, under equal-sum and capacity compatibility, is precisely

    P_A(k) <= sum_B min(k,d)    for 1<=k<T, k<=H_A.         (3)

Necessity follows from Gale-Ryser itself. No constraints on other prefix indices need be tested.

## 2. Interleaved prefix dynamic program

Sort high entries H=(d>T) in decreasing order and low entries L=(d<=T) in increasing order. Enumerate l=1,...,floor(n/2) and the number h of high entries assigned to A. The larger side has size m=n-l; B then has |H|-h high and L_B=l-(|H|-h) low entries. Reject impossible counts or l<a or S>ml.

The program selects high A entries in decreasing order, skipping any intervening high entries into B, and independently assigns low entries to either side in increasing order. At stage k=1,...,h, first process every not-yet-processed low entry d<=k, then choose the kth high A entry. State (i,u,c,v) consists of the next unused high index i, the sum u of selected high A entries, the count c of low entries assigned to B, and their sum v. For a low entry d, assign it to A only if d<=l, or to B by changing (c,v) to (c+1,v+d), rejecting c>L_B or v>S. For a high selection, choose any unused index i' >= i leaving enough subsequent high indices for the remaining selections, require H[i']<=l, set u'=u+H[i']<=S and i=i'+1. Skipped high entries are assigned B. Since every degree <=b<=n/2<=m, B's capacity is automatic.

At stage k<T, all high entries exceed k and the low entries not yet processed also exceed k. Thus for every completion of this state with |B|=l,

    sum_B min(k,d) = k(l-c)+v.

The chosen high A prefix has sum u'. Reject exactly when u'>k(l-c)+v. At k>=T no prefix check is needed. After h selections assign all remaining high entries to B and finish the low entries. Accept if c=L_B and u+sum(L)-v=S. This guarantees both side sizes and sums. A valid realization's choices yield a surviving path; conversely any accepting path satisfies (3), so by Section 1 it realizes a bipartite graph. h=0 is included.

Each index or count takes O(n) values; each sum O(n^2). Hence O(n^6) states per layer, O(n) transitions per high stage, O(n) total stages per pair (l,h), and O(n^2) pairs. This gives O(n^10) time and O(n^6) rolling space. Backtracking or rerunning the DP can obtain a witness. For exact implementation and comparisons with exhaustive partition enumeration see [bdr_balanced_curve_agent6.py](../sims/bdr_balanced_curve_agent6.py).

## 3. Exactness of the density curve: self-contained padding reduction

The upper side of the frontier is consistent with the conditional hardness curve in Miklos's abstract. Here is a direct padding proof, not relying on the details of the inaccessible full v3 text. It also handles the ordinary-graphic input promise.

Fix alpha<1/2 and beta>sqrt(2alpha)-alpha. Choose rational a' in (alpha,1/2) and rational x in (a',1/2) so that

    b' = x + a'(1/2-x)/x < min(beta,1/2).

This is possible since the function of x is minimized at sqrt(a'/2), giving sqrt(2a')-a', and a' can be chosen close to alpha. We have b'>x>a'>0. Choose a fixed positive even integer C, a multiple of all denominators, sufficiently large that

    a'C/(C+2)>alpha,     (b'C+1)/(C+2)<beta.

Given an original degree multiset D of n0 vertices with even sum 2s and entries in [0,n0-1], put M=2s+n0+1, N=CM, h=xN, L=N/2-h, a0=a'N, b0=b'N. These integers are multiples of M and satisfy

    h*b0 = h*h+L*a0,   0<a0<h,   b0-h=a0*L/h<=L.

Construct a new multiset on N+2M vertices:
- 2M core vertices, padded from D by zeros, with degree h+d;
- 2h port vertices, each of degree B0=b0+M;
- 2L low vertices, each of degree a0.

Every degree lies in [alpha(N+2M), beta(N+2M)], by the strict inequalities for C; the three types are distinct because M>n0 and b0>h>a0. Its half-sum is

    S'=h*B0+L*a0+M*h+s.

An invalid or odd-sum input is a NO, and can be mapped to the padding of the triangle degree multiset (2,2,2), a graphic NO. Thus we can assume the above hypotheses.

Forward direction: if D has a bipartite realization, pad the core to M vertices per side. Place h ports and L low vertices on each side. Connect all opposite ports, and all opposite core-port pairs. Between low vertices of one side and opposite ports, insert a simple biregular graph with low degrees a0 and port degrees b0-h. It exists explicitly: list the L low vertices, assign each a0 consecutive distinct port indices cyclically modulo h, starting each block after the preceding one. Because L*a0=h*(b0-h), every port gets exactly b0-h neighbors. All desired degrees are attained. Moreover if D is only ordinarily graphic, the output is still ordinarily graphic: take any core partition of size M each (including isolates), the same padding edges, and any ordinary realization on the core, which may have same-side edges. No edge types overlap.

Backward direction: in any bipartite realization of the output, the sum of residual d values on each side is congruent to s modulo M, since all baseline degrees are multiples of M and each side has total S'. Those residual sums lie between 0 and 2s<M, hence equal s. Let the sides U,V have h+t,h-t ports respectively, with t>=0 by swapping. Let z be the core count in U. Use cut X=U ports and core, Y=V ports in (1). Its left excess over S' is

    2h*B0+zh+s-S' = h*h+zh,

whereas |X||Y|=(h+t+z)(h-t)=h*h+zh-t*t-zt. Therefore t=0. The cut is tight, as is the corresponding cut with X=U ports and Y=V ports and core. In any actual bipartite graph,

    d(X)+d(Y)-S' = e(X,Y)-e(U\X,V\Y).

Equality with |X||Y| forces the selected rectangle complete and the opposite complementary rectangle empty. The two tight cuts force every core vertex to be adjacent to all h opposite ports and to no low vertex. Removing ports and low vertices leaves a bipartite realization of the original residual degrees plus zeros. Delete the extra isolates to realize D. The reduction has O(n0^2) output vertices, since M=O(n0^2) and C is fixed. Inclusion of the restricted problem in unrestricted BDR gives the reverse reduction (check the degree bounds and use a fixed unrestricted NO for invalid inputs).

To conclude: if alpha<1/2 and beta<=sqrt(2alpha)-alpha, then beta<=1/2 and for actual a/n>=alpha and b/n<=beta, monotonicity of g(y)=sqrt(2y)-y on [0,1/2] implies the curve in the theorem. If a/n>1/2 there is no nonempty bipartite realization. For alpha>=1/2 only the even balanced complete bipartite case at alpha=1/2 can be positive, which is trivial. This proves the exact relative classification for every fixed rational parameter pair.

## 4. Evidence and limits

- Exact Python replay: 3,679 degree multisets through n=14 satisfying the new curve, including 2,248 outside the previous continuous sufficient region; all agree with exhaustive assignment followed by Gale-Ryser. Also 998 random capacity-compatible equal-sum pairs agree with the reduced criterion, and the explicit 60-vertex negative instance from the earlier manuscript is correctly rejected.
- The previous continuous and sharp integer structural theorems remain useful, because they guarantee all compatible equal-sum splits rather than solving their selection problem by a richer DP.
- Source comparison is scoped to the December 2026 v3 abstract (P when alpha(1-beta)>=beta^2; conditional hardness for beta>sqrt(2alpha)-alpha with beta<1/2). Full v3 body was not accessible during this run. The older PDF includes a symmetric padding construction; Section 3 gives an independent modular proof of that mechanism with M larger than the full residual degree sum. A literature audit and independent proof review remain necessary.
- No proof of P or NP-completeness for unrestricted BDR is asserted. The exact fixed-density frontier is a complete relative classification, not a resolution of the original unrestricted complexity question.
