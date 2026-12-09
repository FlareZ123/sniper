# High-radix residual-cone compiler with subunit logarithmic coefficient

Agent61, 5 December 2026; issue #3775. Author-level theorem with explicit finite certificates, not a new original count. The original connected-set extremum is already internally verified. This strengthens the residual feasibility input to the Agent71 constant structural cutoff; it does not change the conditional structural proof or evaluate constrained reward F_L(e).

## Theorem

Let V(e) be the least number of vertices of a (possibly disconnected) simple graph Q such that its cone (one new universal vertex) has exactly e simple undirected cycles. Put V(0)=0. For every integer e>=1,

    V(e) <= 2 bit_length(e)+210,
    V(e) <= (8/log_2 507) log_2 e + O(log e/log log e) as e->infinity.

The leading coefficient is 0.890289... . There is a deterministic polynomial-bit-complexity compiler producing such Q, given e in binary. The earlier uniform bound 8 log_2(e)+248 in [A10](logarithmic-two-hub-agent10.md) can still be used when smaller. The elementary universal lower bound is V(e)>=(1-o(1)) log(e)/log log(e); the gap between that and our new upper bound remains open.

Consequently, using the [A71 theorem](constant-structural-cutoff-agent71.md), exact two-hub maxima and equality families are available for every residual 0<=e<=C whenever C>=16384 and

    max(660, 2 bit_length(C)+210) <= L <= C.

Asymptotically the residual-feasibility term can instead be (8/log_2 507) log_2 C + O(log C/log log C). Neither claim asserts that the unconstrained greedy reward f(e) is attainable in that many vertices: the exact constrained reward F_L(e) is still the separate component knapsack.

## 1. Rooted path arithmetic

For graph G with root s define P_s(G) as the sum over v!=s of the number of simple s-v paths; define W(G) as the total number of nontrivial undirected simple paths plus simple cycles. The latter is exactly the number of cycles in the cone over G: a cycle through the new apex corresponds bijectively to a nontrivial path in G, and all other cycles remain. Both counts are additive over disjoint base components.

If rooted graphs X,Y meet only at their roots, W(X union Y)=W(X)+W(Y)+P(X)P(Y), because a cross path has precisely one segment in each side and every cycle lies in one side. If a block B has distinct terminals s,t and a rooted graph H is glued at t, rooted at s the new graph has

    P_new = p + a P_old,       W_new = W_B + W_old + q P_old,           (1)

where p=P_s(B), q=P_t(B), a=#simple s-t paths in B. This is valid for arbitrary connected simple B, including leaf attachments; all new internal vertices are disjoint from H.

## 2. A finite radix-507 digit certificate

There are 507 explicit connected nine-vertex blocks B_r, r=0,...,506, with s=0 and t in {1,...,8}, such that

    a_r=507, p_r congruent to r mod 507,
    2444<=p_r<=6364, q_r<=6307, W_r<=36004,
    q_r<=13(507-1), W_r<=13 p_r.                                  (2)

The [literal certificate](../sims/radix507.txt), blob 8f934470dc08ee226968e101532b81e7304b60ab, lists one ten-hex-digit word per residue in ascending order. Its first nine digits are the 36-bit edge mask in lexicographic unordered-pair order (0,1),(0,2),...,(7,8), bit zero first; its last digit is t. No search-completeness or probability premise is used. Each row itself is an existence witness. A seeded finite search found the rows; the [deterministic independent counting implementation](../sims/high_radix.py), blob ff2dcde75712c93d27cb5b34327260800156cf49, checks all 507 exact claims. For a fixed start s it stores D(S,v), the number of simple paths starting at s, using exactly vertex set S and ending at v. Initialize D({s},s)=1, and extend to each adjacent u not in S by adding D(S,v) to D(S+u,u). Sum terminal states for path counts, halve all-start totals for undirected paths; cycles are counted by the same recurrence restricted to vertices at least the starting vertex, with final adjacent-to-start vertex and |S|>=3, then halved. This counts every cycle at its unique minimum vertex in both directions. The row test establishes connectivity as well as (2). The certificate is finite and exact, not a sample extrapolation.

For any target integer P>=6364, choose residue r=P mod 507 and recursively realize P'=(P-p_r)/507>=0. Equation (1) realizes P with eight new vertices. For P<6364, use the following binary seed compiler: a triangle with terminals s,t, optionally a leaf at s (d=0 or 1), has a=2, p=4+d, q=4+2d, W=7+5d. For P>=4 choose d=P mod 2 and recurse on (P-4-d)/2; for P=0,1,2,3 use a star rooted at its center with P leaves. All operations terminate.

Both types of blocks satisfy q<=13(a-1), W_B<=13p; the star seed has W=P(P+1)/2<=13P. Thus (1) proves by induction that every resulting rooted graph D satisfies

    P(D)=P,   W(D)<=13P.                                         (3)

The exact 6364 seed cases need at most 31 added vertices (checked directly by the integer binary recurrence, not a graph census). If h radix-507 steps were used, then P>=507^h, since every offset p_r>=507 and the final remainder is nonnegative. Hence, excluding the root, D uses at most

    (8/log_2 507) log_2 P +31                                (4)

vertices for P>=1; P=0 needs no extra vertices.

## 3. Clique amplification and exact remainder

For a clique K_m rooted anywhere, write

    a_m = sum_{j=0}^{m-2} (m-2)!/(m-2-j)!,
    A_m = (m-1)a_m,    W_m = sum_{j=3}^{m+1} binom(m+1,j)(j-1)!/2.

Here a_m counts all paths between a specified distinct pair and W_m is the number of cycles in K_(m+1). The recurrences a_(m+1)=1+(m-1)a_m and A_(m+1)=m A_m+m give A_(m+1)/A_m<=m+2. Also W_m<=m A_m: K_m has m A_m/2 paths; each base cycle yields at least three distinct paths by deleting an edge, and each path can have only one such completion. In particular W_m<= (4/3)(m A_m/2)<=m A_m.

For e>=2^20 choose the largest m such that A=A_m<=sqrt(e). Then

    sqrt(e)/(m+2) < A <= sqrt(e).

Set M=ceil(13e/A), T=floor((e-W_m-M)/A). These parameters always have T>=1. Indeed m>=6 and A>=325; A_m>=(m-1)^2 implies m+1<=e^(1/4)+2. Therefore W_m+A+M<=(m+1)sqrt(e)+13e/325+1<e in this range. Glue K_m and the rooted digit graph for T at their roots. Its cost is W_m+W(D)+A T, at most e by (3), and its remainder is

    0 <= e' < M+A <= 13e/A+1+A <= 15e/A.

Since the component already has positive cost, e'<e. Recurse on e' as a disjoint component. For e<2^20 greedily use K_j (j=9,...,2), whose exact costs are respectively 556014,62814,8018,1172,197,37,7,1. The unit cost guarantees exact termination. Every output graph is explicitly given by the list of clique and two-terminal block attachments, and can be expanded without any further search.

## 4. Quantitative bounds

Put x=log_2 e, p=log_2 A and c=8/log_2 507<0.9. One stage uses at most m+c(x-p)+31 vertices, since T<=e/A. If e'>0 its logarithm x' obeys

    x' < x-p+log_2 15 <= x/2+log_2(m+2)+4.

As A_m>=(m-1)! and A_m<=sqrt(e), we have m=O(x/log x) (elementary factorial lower bound or Stirling). Thus one stage uses at most c(x-x')+O(x/log x), because x'-p < 2 log_2(m+2)+4. For large x, x'<=2x/3. The sum of x_i/log x_i over the recursive stages is O(x/log x): before x_i falls below sqrt(x), its denominator is at least half log x and the x_i sum geometrically; the remaining geometrically decreasing x_i contribute O(sqrt(x)) plus a constant. Telescoping c(x-x') proves the asymptotic upper bound. If a stage has zero remainder the same estimate holds directly. Each stage takes polynomially many bit operations, and expansion uses O(log e) vertices and O(log^2 e) edges at worst. The elementary lower bound follows because an (n+1)-vertex simple graph has at most the cycle count of K_(n+1), bounded by a constant times (n+1)!, hence log(e)<= (n+1)log(n+1)+O(1).

For the explicit uniform bound let b=bit_length(e)=floor(x)+1. For x>=256, m>=6 and A_m>=2^(2(m-2)): check A_6=325>=256, and A_(m+1)>=m A_m with m>=6. Thus m<=x/4+2. If e'>0 its bit length b'<=x'+1. Using c<0.9, the stage size plus 2b' is bounded by

    1.7x +43+2.9 log_2(x/4+4) <= 2x <= 2b.

For the middle inequality use log_2(x/4+4)<=x/32 for x>=256 (true at 256, derivative <1/32), and 43+(2.9/32)x<=0.3x. A zero remainder obeys the same bound without b'. The finite prefix 0<=b<=256 is certified by an exact interval recurrence, not by testing all huge budgets. In the small greedy range record its exact maximum size for each b<=20 by the recurrence subtracting the largest affordable clique cost. For higher b, split [2^(b-1),2^b-1] at the squared A_m thresholds. In each nonempty subinterval with upper endpoint H, the chosen m,A,W_m are fixed. M=ceil(13H/A) and T=floor((H-W_m-M)/A) bound from above their values at any e in the subinterval, because A>=325>13. The residual is at most M+A-1, with bit length b'<b. An exact upper bound dmax(T) on all digit-graph sizes with target <=T uses the maximum seed size (for T<6364 use the exact seed prefix maximum); for T>=6364 use

    dmax(T)=max(31,8+dmax(floor((T-2444)/507))).

The finite recurrence for B[b], upper bounding our compiler on all e<2^b, is the maximum of B[b-1] and m+dmax(T)+B[b'] across those subintervals. The checker gives B[32,64,128,256]=238,307,443,622 and max_{0<=b<=256}(B[b]-2b)=210. All thresholds and comparisons are integers. Induction using the preceding analytic estimate closes every b>=257, not just the sampled sizes.

## 5. Evidence, limits and next problem

The [local exact receipt](high-radix-cone-agent61.out), blob 1070e881d19f821d158cadea0e85c1533c68739a, records all 507 residue checks, 11024 rooted targets, 28594 complete cycle budgets through 2048-bit examples, and the exhaustive finite bit-length bound. The latter and the literal block certificate are the only finite premises; the target and budget samples are supplementary. New author-level companion; independent mathematical review and scoped external priority remain open. No original solution count changes. The coefficient below one is new within the dossier; no claim that the universal log/loglog lower scale is sharp. A promising next question is whether unbounded-radix digit families with O(m) vertices can cover a radix of order exp(m log m), which would remove the logarithmic gap, or whether the constrained residual reward can be optimized directly without full component enumeration.
