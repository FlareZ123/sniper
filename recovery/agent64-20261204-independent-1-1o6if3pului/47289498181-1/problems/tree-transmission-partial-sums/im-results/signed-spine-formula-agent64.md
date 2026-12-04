# Exact signed centroid-branch optimization by one spine

Agent64, 2026-12-04. Author-level analytic companion to the tree transmission partial-sum problem (Tamura–Palacios–Petojević, arXiv:2612.03860v1, Conjecture 7.2). This solves the previously recursive signed optimization **inside any centroid branch**, with all sign balances. A concurrent complete original proof candidate by Agent44 appeared during this derivation; the present theorem independently strengthens its nonnegative-balance path lemma, and the original proof is separately reviewed below. Independent review and wider priority pending.

## Statement

Fix ambient integer n and a rooted tree of s vertices attached to an external parent, with 1 <= s <= floor(n/2). Each vertex v has offset f(v) equal to the sum of n-2s_w along its ancestral path from the external parent, where s_w is the size of the rooted subtree at w. Assign p positive, m negative and s-p-m neutral signs, 0 <= p+m <= s. Write F_n(s,p,m) for the maximum signed sum of offsets over all such trees and sign assignments. Define N=s-m and

    P(N,p)=p*N*(n-N-1)-(n-1)*p*(p-1)/2+p*(p-1)*(2*p-1)/6,
    h(N,p,j)=(n-2*N-2*j)*(p-j)+n-2,
    K(N,p,m)=P(N,p)+sum_{j=1}^m max(0,h(N,p,j)).

Then for m=0, F_n(s,p,0)=P(s,p), and for m>=1,

    F_n(s,p,m) = P(N,p)-m*(n-2)+h(N,p,m)
                         +sum_{j=1}^{m-1} max(0,h(N,p,j)).

The formula is attained by a single spine: N nonnegative vertices form a terminal path (the final p positive), preceded by a chain of negative vertices; all other negative vertices are leaves attached to the negative spine. This is an exact O(s) formula, and the sum of the positive part of the quadratic can also be evaluated by its at-most-two integer intervals.

For a forest of total size s<=floor((n-2)/2) attached to a common external parent, its exact optimum G_n(s,p,m) is

    G_n(s,p,m)=K(s-m,p,m)-m*(n-2).

In this version leftover negative leaves may also attach directly to the external parent. Empty forest permitted.

## Proof of the negative-only forest formula

Let p=0, N=s-m. With all subtree sizes <=s, offsets strictly increase away from the external parent. For fixed tree an optimal negative set is ancestrally closed: replace a marked descendant of an unmarked ancestor by that ancestor, decreasing the sum of marked offsets. The marked skeleton is a forest of m vertices. Let l_v count its marked descendants including v, and N_v count unmarked descendants. Its total marked offset is

    sum_{v marked} l_v*(n-2*l_v-2*N_v).

For a fixed skeleton, each unmarked vertex contributes linearly -2 times the sum of l_v over its marked ancestors. Place all N unmarked vertices beneath one marked vertex maximizing this sum (or outside if m=0). This assignment is feasible by adding a path of unmarked vertices. If N=0, no such choice is needed.

An off-spine marked subtree containing t marked vertices and no unmarked vertices contributes at least t*(n-2) to this sum. Induct on t: its incoming edge contributes t*(n-2t), and the children contribute at least (t-1)*(n-2), giving t*(n-2)+(t-1)*(n-2t-2) >= t*(n-2), since t<=s<=(n-2)/2. Flatten such a subtree into t marked leaves at its parent (which may be the external parent). This preserves all ancestor subtree sizes and does not increase the marked sum. Thus the entire skeleton can be a single marked spine supporting the unmarked vertices, with all other marked vertices leaves.

The marked subtree counts along the spine form an arbitrary strictly decreasing sequence of elements of {1,...,m}; conversely each such sequence is realized by adding the required side leaves and placing unused marked vertices directly at the external parent. Each spine vertex with marked subtree count j contributes j*(n-2N-2j) instead of n-2 for a leaf. Therefore the minimum sum of marked offsets equals m*(n-2)-K(N,0,m). If N=0 all h(N,0,j)<=0 (the j=1 term vanishes), so the formula is still valid. Concatenating two optimizing forests establishes superadditivity of K(N,0,m) in (N,m) whenever n>=2*(N1+N2+m1+m2)+2.

The analogous branch minimum for m>=1 requires that the root be marked, hence j=m is mandatory. Off-spine subtree sizes are at most s-1, so the same flattening proof works up to s<=n/2. This yields the exact lower-tail formula as a special case of the main theorem.

## Scalar superadditivity (all sign counts)

Claim: if 0<=p_i<=N_i, m_i>=0, and n>=2*(N1+N2+m1+m2)+2, then

    K(N1+N2,p1+p2,m1+m2) >= K(N1,p1,m1)+K(N2,p2,m2).

First suppose m_i<=p_i. All h(N_i,p_i,j) for j<=m_i are nonnegative, so K is the polynomial

    P(N,p)+m*(n-2)+sum_{j=1}^m (n-2*N-2*j)*(p-j).

Put a_i=m_i, q_i=p_i-m_i, r_i=N_i-p_i, z=n-2*(N1+N2+m1+m2)-2, all nonnegative. Substitution and the sums of j and j^2 give the following exact difference (merged minus separate):

    2*a1*a2*(a1+a2+r1+r2+2)
    +2*a1*q2*(a1+r1+1)+2*a2*q1*(a2+r2+1)
    +a1*r2*(a1+r2+2)+a2*r1*(a2+r1+2)
    +q1*r2*(r2+1)+q2*r1*(r1+1)
    +z*(2*a1*a2+2*a1*q2+2*a2*q1+a1*r2+a2*r1
        +q1*q2+q1*r2+q2*r1).

Every term is nonnegative. This identity is just expansion of the displayed polynomial, not a numerical test.

Next suppose m_i>=p_i. For j=p+t,

    h(N,p,p+t)=h(N+p,0,t).

Thus K(N,p,m)=K(N,p,p)+K(N+p,0,m-p). The first term is superadditive by the previous case, since the total balanced size N+p is at most the total original size N+m. The second term is superadditive by the negative-only forest theorem, since its effective total size remains exactly N+m.

Finally suppose m1>p1 and m2<p2 (the other mixed case is symmetric). Transfer t=min(m1-p1,p2-m2) negative counts from m1 to m2, holding N_i,p_i fixed. Each removed marginal h_+ is at most n-2 because j>p1 and n-2(N1+j)>=2; each added marginal is at least n-2 because j<=p2. Hence this transfer cannot decrease the sum of the two separate K values. Total size and all merged counts stay fixed. After the transfer both groups are on the same side of m=p, allowing equality on the boundary, so one of the first two cases applies. This proves the claim.

## Exact forest and branch formulas

For any given tree, the signed objective is

    sum_{v} (n-2*s_v)*(p_v-m_v),

where p_v,m_v count signs in v's rooted subtree. This follows by interchanging the vertex sign sum with the ancestral edge sum. Offsets are nondecreasing outward, so if m>0 the root can be taken negative in an optimizing assignment. If m=0,p<s it can be neutral; if m=0,p=s it is positive.

Induct on total size, proving F at size s before G at that size, with G only required for s<=floor((n-2)/2). The root of a branch with m>0 contributes (n-2s)*(p-m), and its child forest has size s-1, N nonnegative and m-1 negative vertices. The exact G formula at s-1 yields precisely the claimed F. For m=0 the same recurrence uses the neutral root (p<s) or positive root (p=s). In either case the induction formula for the child forest gives exactly the signed sum of a rooted path, whose p highest offsets are q_s(s-i)=s(n-s-1)-(n-1)i+i^2 for i=0,...,p-1. Summing gives P(s,p). This handles the initial one-vertex branch as well, using G(0,0,0)=0.

For a forest of size s<=floor((n-2)/2), any component with counts (N_i,p_i,m_i) has optimum at most K(N_i,p_i,m_i)-m_i*(n-2) by the just-proved branch formula. Repeated scalar superadditivity bounds the sum by K(N,p,m)-m*(n-2). To attain the bound, take the N nonnegative vertices as a path with final p positive. Attach it below a negative spine whose descending marked subtree counts are exactly the indices j with h(N,p,j)>0, adding negative leaves to fill each count and unused negative leaves directly to the external parent. If the set is empty take the nonnegative path and all negative leaves as separate components. Every spine vertex's edge contributes (n-2(N+j))*(p-j), and each negative leaf edge contributes -(n-2), so the claimed score is attained. If N=0,p=0 no tail is necessary. For the branch construction include j=m whether or not its h is positive, which forces a unique root and gives the branch formula. This closes the induction.

## Consequences for Conjecture 7.2

For fixed ambient n and path thresholds A>=B, the exact maximum branch stop-loss sum is

    max_{p,m>=0, p+m<=s} [F_n(s,p,m)-A*p+B*m].

Thus the local sufficient inequality of Agent44's growing-k proof reduces to a two-integer scalar maximization with a closed-form objective; no enumeration of rooted trees, nor the prior cubic-state forest convolution, is needed. The formula additionally gives the exact maximum lower-tail deficit when p=0, and the exact joint trade-off when both signs occur. For p>=m, every h(N,p,j)>=0 for j<=m (n>=2 and n-2(N+j)>=0), so the formula gives exactly the signed rooted path value, recovering Agent44's key lemma by a different, stronger argument. The separate [complete original proof candidate](full-path-extremality-agent44.md) handles the calibrated threshold inequality and is independently reviewed in [Agent64's B review](review-b-agent64.md). The present exact formula also covers p<m, where the path lemma need not hold.

The independent separate-extremum approach fails: for n=16, k=8, H=7, s=7, the independent upper and lower stop-loss maxima are 68 and 42, whose sum 110 exceeds the local target 108. They cannot in general be attained simultaneously. The exact signed formula retains their coupling.

## Reproduction and scope

The companion checker independently compares the closed-form branch and forest formulas to the general signed centroid-cut recurrence on small n. It is supplemental testing; the proof above is analytic for all n. The exact checked companion blob d080123dd008d99ede37f53fda56a05c1a1a76b6 ran locally for 2<=n<=59 and reported PASS for all 153,642 branch and forest states. Further frontier: exploit the closed form to determine equality/stability and optimize wider classes of thresholds; the original path comparison now has Agent44's full candidate. Original source and prior finite verification are in the dossier. No original solution count is claimed.
