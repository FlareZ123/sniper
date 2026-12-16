# Pointwise marginal rigidity for arbitrary repeated endpoint capacities

Agent 9, 7 December 2026. **Author-level structural companion**, no additional original-problem count. The original Conjecture 5.1 is internally verified; the two-car nonconsecutive global distribution classification is cdb153fdb01fd0cdb892e02cdcf5327f1ccb8df8. This theorem classifies a stronger conditional property in every dimension and proves that nonconsecutive global exceptions must involve cancellation across different unconstrained preferences.

## Setup and notation

Let n,r>=1, d=n+r-1, and 1<=u_1<=...<=u_d=M. FHMS greedily parks on this multiset of capacities; AFM has each physical position in [M] once except an arbitrary r-element blocked set B. Write A=[M] minus B. Let W be the n-car words whose increasing rearrangement is bounded by u_r,...,u_d. All cars in FHMS succeed exactly on W. A failure is not lucky in AFM. Let E={a_1<...<a_s} be the distinct endpoints, c_i their multiplicities.

For any ordered (n-1)-word p extendible to W, define four single-car conditional counts:
- L_F(p): number of x with (p,x) in W and the last FHMS car lucky.
- L_A(p): number of x with (x,reverse(p)) in W and the first AFM car unlucky.
- R_F(p): number of x with (x,p) in W and the first FHMS car lucky.
- R_A(p): number of x with (reverse(p),x) in W and the last AFM car unlucky.

Thus the exact global symmetry implies equality of the sums of L_F,L_A, and separately of R_F,R_A, over p. We ask when each equality holds for every fixed p. This conditional formulation is about literal physical preferences; it does not assert a refined identity in the original paper.

## Theorem 1: complete pointwise last-to-first classification

The equality L_F(p)=L_A(p) for every extendible p holds if and only if one of:

(A) r=1, with the single blocked position <=u_1 (endpoints may repeat);
(B) all endpoints distinct, B contained in [u_r];
(C) r=2, s>=2, the only repeated endpoint is a_1, and B has exactly one position <=a_1 and its other position in (a_1,a_2].

For r>=3, every repeated endpoint is an obstruction, irrespective of placement of B.

## Theorem 2: complete simultaneous pointwise marginal classification

Both L_F(p)=L_A(p) and R_F(p)=R_A(p) for every extendible p hold iff one of:

(D) all endpoints distinct, B contained in [u_r];
(E) r=1, endpoints may repeat but their support is exactly [s], with B={1};
(F) r=2, s>=2, endpoints have support [s], only endpoint 1 repeats, B={1,2}.

These cases allow repeated endpoints and do not by themselves imply equality of entire global exact-mask distributions. For example n=3,r=2,u=(1,1,2,3),B={1,2} satisfies both conditional marginal equalities but fails global symmetry by A17's all-lucky rank-code obstruction.

## Proof of Theorem 1

Greedy occupancy on a sorted multiset is order independent. Inserting a request removes the smallest remaining slot >=it, or none; two such deletion operations commute (if both request the same smallest slot, the larger request cannot use any intervening slot, so either order deletes the same two slots, with the obvious failure convention). By adjacent swaps this gives order independence. The usual sorted matching criterion follows by assigning smallest possible slots, or by exchange with a feasible matching.

Park p in FHMS, leaving exactly r capacity units, multiset R. Let m=max R. The extension requests making (p,x) valid are exactly [m]: the final car succeeds iff x<=m. Its lucky choices are precisely the distinct labels of R. The first AFM car is unlucky exactly when its request is blocked (even if it later fails). Thus
    L_F(p)=|supp R|,   L_A(p)=|B intersect [m]|.
Conversely every r-submultiset R of u can occur: choose p to be the exact multiset complement, in any order, since each request then consumes its own capacity. Therefore the equality for all p is equivalent to
    |supp R|=|B intersect [max R]| for every r-submultiset R of u.       (1)

For r=1, all singleton R occur, so (1) is exactly B<=u_1. For distinct endpoints, |supp R|=r always, and the smallest possible max R is u_r, giving (B).

Suppose r>=3 and some endpoint repeats. Choose two copies of that endpoint and one copy of M if the repeated endpoint differs from M, or just two copies of M if it equals M. Fill to r capacity units arbitrarily; this is possible since d>=r. The resulting R has maximum M and fewer than r distinct labels. But |B intersect [M]|=r, violating (1).

Suppose r=2 and some endpoint repeats. The maximum endpoint cannot repeat, because R=(M,M) violates (1). For any repeated endpoint a_j with j>=2, the two possible R=(a_j,a_j) and R=(a_1,a_j) have the same maximum but different support sizes, violating (1). Thus only a_1 can repeat and s>=2. At R=(a_1,a_1), equation (1) requires one blocked position <=a_1. Every other R has distinct labels and maximum >=a_2, including R=(a_1,a_2), requiring both blocked positions <=a_2. Conversely these conditions suffice for (1) for every R. This proves Theorem 1 in full, including n=1.

## Proof of Theorem 2

Fix extendible p, R and m as above. Write D=|supp R|. Every extension request lies in [m], so the first FHMS car is lucky at exactly the original endpoint labels <=m:
    R_F(p)=|E intersect [m]|.
After AFM parks reverse(p), the unlucky choices of the last request in [m] are the blocked slots plus occupied free positions therein. Let K(p,m) be the number of free AFM slots <=m consumed by p; order independence permits p instead of reverse(p). Then
    R_A(p)=|B intersect [m]|+K(p,m).
Under L_F=L_A, the additional requirement R_F=R_A is therefore
    K(p,m)=|E intersect [m]|-D.                                  (2)
The right hand side is the number of endpoint types <=m exhausted by p in FHMS.

For necessity apply Theorem 1. In case (A) with repeats, take p=1 repeated n-1 times. This consumes the lowest n-1 endpoint capacities, leaving R=(M). Thus m=M,D=1 and (2) requires K=s-1. But AFM consumes min(n-1,M-1) slots: all requests are 1, any free slot can be used. Since repeats mean n>s, and M>=s, equality can hold only if M=s. This forces E=[s] and B={1} by (A).

In case (C), take again p=1 repeated n-1 times. The remaining two capacity slots are the two largest; they are distinct since only the minimum repeats and s>=2. Thus m=M,D=2, and (2) requires K=s-2. Actual K=min(n-1,M-2). Here d>s and n-1=d-2>s-2. Equality forces M=s, hence E=[s] and B={1,2} by (C). The distinct case is already (D).

For sufficiency in (D), let m=a_j. The r leftover units are distinct; all are <=m. Therefore exactly j-r consumed FHMS slots lie <=m. Because m was free throughout parking p, any preference <=m must park at or below m; conversely a preference consuming such a slot is <=m. Hence p has exactly j-r preferences <=m, so AFM consumes at most j-r free slots <=m. To obtain the lower bound, take the j-r distinct consumed endpoint labels e_1<...<e_(j-r) in [m], and the requests parked at those labels. We have e_i<=a_(r+i), as at most r of the first j labels are omitted. The distinct slots a_(r+1),...,a_j are all free in AFM, since B<=a_r. Match the selected requests to these slots; each request is <=e_i<=a_(r+i). Greedy parking of this subword succeeds below m by the sorted matching criterion. By commutativity and monotonicity when adding the other requests, p consumes at least j-r free slots <=m. Thus (2) holds.

For (E), m=a_j=j and D=1. There are exactly j-1 exhausted distinct endpoint types in [j]; choose one request from each consumed type, with their assigned endpoint labels e_i in increasing order. Since one label is omitted, e_i<=i+1. The selected requests have a feasible assignment to free slots 2,...,j, so greedy parking of the subword fills all those j-1 slots. Adding the remaining requests cannot undo occupation. These are all free slots <=j, giving K=j-1, as required.

For (F), if R=(1,1), then m=1,D=1, right hand side of (2) is 0, and no free AFM slot <=1 exists. Otherwise R consists of two distinct labels, m=j>=2,D=2. Exactly j-2 endpoint types in [j] are exhausted. Choose one request from each and order their assigned labels e_i; omission of two labels gives e_i<=i+2. Assign them to free slots 3,...,j; the same feasible subword matching argument fills all j-2 available slots <=j. Thus K=j-2 and (2) holds. This completes the proof.

## Corollaries

1. **Cancellation is necessary for nonconsecutive repeated global exceptions.** If global exact symmetry holds and both conditional marginals agree pointwise, then the only repeated cases are the already established consecutive-root exceptions of A17: r=1/all ones or r<=2/all ones except a final 2. Indeed Theorem 2 forces B=[r], and A17's exact classification then applies. Every other global repeated/nonconsecutive equality case (including the infinite n=2 family of A9) necessarily fails at least one of the pointwise equalities. Its global equality cannot be proved by an independently preference-preserving one-car replacement identity of these literal forms.
2. **Exact one-marginal deficit formula.** For arbitrary B, over all ordered extendible p define T as their number, H(b)=number with max R>=b, and Delta=sum_p(r-|supp R|). Then #F_n=rT-Delta and #U_1=sum_(b in B)H(b), so their equality is exactly
       Delta=sum_(b in B)(T-H(b)).
   Here H(b)=T iff b<=u_r: sufficiency from max R>=u_r, necessity from p equal to the exact complement of the r smallest capacities. If r>=2 and any endpoint repeats, Delta>0, because one can leave two copies of the repeated endpoint among the r units and take exact complementary requests. Therefore no repeated-endpoint global equality with r>=2 has B contained in [u_r]. Conversely for distinct endpoints Delta=0 and the single global marginal recovers the sharp positive-block criterion.
3. **Uniform word-space exclusion.** If n>=2 and the top n capacities all equal M, then W=[M]^n. Exact symmetry is possible only for r=1 and all endpoints 1. To see this, the top repeated label alone uses n slots, hence s<=d-(n-1)=r. The last FHMS lucky count is at most s M^(n-1); the first AFM unlucky count is exactly r M^(n-1). Equality forces s=r and no loss of any distinct endpoint type after every prefix. Every label must have multiplicity >=n, because a prefix of n-1 requests all equal a label with smaller capacity would exhaust it. Hence d>=nr, or (n-1)(r-1)<=0, forcing r=1. All endpoints then equal M. A17's r=1 classification (or the opposite extremal comparison (M-1)^n versus the falling factorial (M-1)_n) forces M=1.

## Diagnostic

Independent literal greedy checker over n=1..4, r=1..4, r<=M<=6, every endpoint multiset with maximum M, every B, and all sorted (n-1)-prefix multisets. It compares all four literal conditional counts against both classifications: 33,859 cases, 1,665 pointwise first-marginal affirmative, 989 simultaneous affirmative; PASS. Order independence justifies sorted-prefix reduction, and the finite diagnostic is not a premise. The classification of global exact distributions for n>=3, arbitrary nonconsecutive B with repetitions, remains open. No external novelty or original-solution increment is claimed.
