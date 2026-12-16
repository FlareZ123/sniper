# Contextual local flows for the ordered-partition poset (A9)

## Statement

Let `OP(n,j)` be the set of ordered partitions of an n-element labelled set into j nonempty blocks. The cover relation splits one block into two consecutive nonempty blocks (equivalently, merges two consecutive blocks). Put D=10^12. For every integer 1<=j<n:

* if D j <= 721347510000 n - 823289628874, there is a matching saturating OP(n,j) into OP(n,j+1);
* if D j >= 721347530000 n + 843571803826, there is a matching saturating OP(n,j+1) into OP(n,j).

Thus the remaining interval of possible failure of Rossi's Conjecture 1.2 has width 0.00000002 n + 1.666861432700. Compared with the published asymptotic window of width n/234+O(1), the linear coefficient is reduced by a factor exceeding 200,000. These are all-n results, not extrapolations from an LP.

This is a computer-assisted rational proof, with a finite exact certificate and an elementary unbounded-tail argument. The finite coefficients were sought by numerical LP, but neither a solver nor floating-point arithmetic is used to establish any inequality. Independent review is pending. A full Hall/Sperner proof is NOT claimed.

## Definitions and certificate

For a composition t=(t1,...,tl) of n, put t0=t(l+1)=0. Its entries are sizes of the labelled blocks. For a split of a block s=x+y into ordered blocks x,y, with sizes a,b immediately outside the split (0 when absent), give the labelled cover edge nonnegative weight K(a,x,y,b). This is a new context-dependent choice, unlike the pair-only K(x,y). Set

    Omega(a,s,b) = sum_{x=1}^{s-1} binom(s,x) K(a,x,s-x,b).
    U(t) = sum_{i=1}^{l} Omega(t[i-1],t[i],t[i+1]).
    V(t) = sum_{i=1}^{l-1} K(t[i-1],t[i],t[i+1],t[i+2]).

U is the total weight of finer neighbors of ANY labelled partition of shape t; V is the total weight of its coarser neighbors. All weights are assigned to individual cover edges, so no additional binomial factors enter V.

Use two certificates, one for each direction. All numerical data are in [context9.json.gz](../certificates/context9.json.gz). Define cat(s)=min(4,s) for s>=1, cat(0)=1. K for x+y<=10 is given by the stored positive integer (divided by D) indexed by the lexicographically smaller of (cat(a),x,y,cat(b)) and (cat(b),y,x,cat(a)). For x+y>10 use K(a,x,y,b)=c/binom(x+y,x). Thus Omega(a,s,b)=c(s-1) when s>10. The scalar c is the stored tail divided by D. The potential Phi(a,x,y) is stored in lex order of triples of categories, also divided by D. Beta is the stored beta divided by D. All the quantities below are rational.

For the upward certificate beta=.721347510000, c>=beta, and every positive x,y, exterior a,b>=0 satisfy

    K(a,x,y,b) <= [Omega(a,x,y)+Omega(x,y,b)]/2
                + 1 - beta*(x+y)/2 + Phi(a,x,y)-Phi(x,y,b).   (1)

For downward beta=.721347530000, c=0, and the inequality reverses. To verify (1) check all a,b categories 1..4 and x,y in 1..11. If x>=11 increases, categories and potentials do not change, Omega(a,x,y)=c(x-1), and the other Omega is unchanged. For upward the RHS has nonnegative slope (c-beta)/2, while K is nonincreasing by the binomial tail. For downward K=0 and the RHS decreases. The same argument applies to y. Hence the finite check suffices for arbitrary sizes, including padding.

For a composition t of length l>=2, sum (1) over its l-1 adjacent pairs. The potential telescopes. The two boundary terms are

    E_left(s,t) = [beta*s-Omega(0,s,t)]/2 + Phi(0,s,t),
    E_right(t,s)= [beta*s-Omega(t,s,0)]/2 - Phi(t,s,0).

Therefore upward V(t)<=U(t)+l-1-beta*n+B, and downward V(t)>=U(t)+l-1-beta*n+B. Upward B is the sum of the separate maxima of the endpoint terms; downward it is the sum of their minima. They suffice even at l=2. The check is finite for s in 1..11 and other categories 1..4: for s>=11, slope is (beta-c)/2<=0 upward (maximum), and beta/2>0 downward (minimum). Exact certified values:
 
    B_up = 1147498326618 / D
    B_down = 626190754816 / D.

### Upward merge correction

For a child composition t with adjacent blocks x,y and their immediate outer neighbors a,b, merge x,y to s=x+y, obtaining p. The change U(p)-U(t) is

    Omega(a,s,b)-Omega(a,x,y)-Omega(x,y,b)
      + [Omega(z,a,s)-Omega(z,a,x)]       (if a exists)
      + [Omega(s,b,w)-Omega(y,b,w)]       (if b exists).

Here z,w are next outer neighbors, zero if absent. Minimize each bracket independently over its exterior category (using reversal symmetry). An absent neighbor contributes zero. The result is a lower bound. Check x,y in 1..11 and a,b in 0..11. Increasing x or y beyond 11 does not change the expression: the linear tail terms in the merged and individual Omega cancel, categories stay fixed. If a or b exceeds 11, its bracket vanishes and categories are fixed. Thus all merges satisfy

    U(p) >= U(t)+delta_U,   delta_U = 324208697744/D.       (2)

Since j<n, U(p)>0 for every parent at rank j. At rank j+1 the boundary bound and (2) give V(t)<=U(p) for every parent p of t provided

    j <= beta*n + delta_U-B_up.

Send K/U(p) along each finer edge of p. Every parent sends total 1. Every child receives at most V(t)/min_{p adjacent}U(p)<=1. Hall's theorem (or integer flow integrality) yields a matching saturating the parents. This gives the first stated inequality.

### Downward split correction

The only changed V terms in a split are the new central pair, the two pairs with immediate neighbors, and the two next outer pairs whose context changes. For a left neighbor a with preceding block z and next preceding u, the left correction is

    K(z,a,x,y)-K(z,a,s,b)
    + [K(u,z,a,x)-K(u,z,a,s)] (if z exists).

If a does not exist the left correction is zero. The right correction is its reflection. Minimize over z in 0..11 and u categories 1..4, and similarly on the right, and add the central K(a,x,y,b). Check x,y in 1..11 and a,b in 0..11. Downward K is zero for pair sum>10, so replacing any larger actual positive block size by 11 preserves every value (including the context category); if a merged block is involved, it remains above the support threshold. This proves for every split p -> t that

    V(t) >= V(p)+delta_V,   delta_V = -469762558642/D.      (3)

For j in the stated downward range, every child of rank j+1 has at least one adjacent pair of singletons. Otherwise each of its j adjacent pair sums is >=3, while the sum of those sums is <=2n-2, contradicting j>2n/3. Its V(t) is consequently positive. The boundary bound for the parent (j>=2), with (3), gives V(t)>=U(p) for every child t when

    j >= beta*n + 1-B_down-delta_V.

Send K/V(t) down each coarser edge. Each child sends total 1; each parent receives at most U(p)/min V(t)<=1, or zero when U(p)=0. Hall again gives the claimed matching.

## Exact reproducibility

Run (from the dossier's certificates directory):

    gzip -dc verify_context9.py.gz > /tmp/verify_context9.py
    python3 /tmp/verify_context9.py context9.json.gz

The verifier uses Python integers and Fraction only. It tests all 1,936 quadruples in (1) for each direction, computes the boundary extrema and all independent correction minima in the stated finite ranges, and compares to the four stored rational constants. Actual minimum doubled slack on the D scale is 12474 upward and 4644 downward. It reports all inequalities passed. Its finite checks, combined with the explicit tail proofs above, establish the theorem. No inference depends on the LP accuracy. The floating-point printouts in the verifier are for readability only; the assertions use exact arithmetic. The numerical search and data are not an independent review. An attempted Lean monolithic finite table check exceeded the local runtime; this certificate is not claimed kernel-verified.

## Exact finite extension

For any composition s, the size of its orbit under label permutations is w(s)=n!/prod(s_i!). Splitting one component is the cover relation on compositions; each orbit-to-orbit incidence bipartite graph is biregular. Hence an integer capacity flow on this quotient, with vertex capacities w(s), saturating the smaller rank, yields a fractional matching in the labelled graph by distributing each edge flow uniformly over the corresponding incidence edges. Every labelled vertex receives the same contribution as its orbit siblings; Hall turns this into a matching. Conversely a matching projects to a flow. This reduction was already in Rossi's paper.

The exact [flow code](../certificates/fubini_flow9_fast.cpp.gz) uses compositions as cut masks, consecutive colex indices, integer capacities, and residual augmenting paths. Its optional normalized mode divides each side by its capacity gcd and scales the totals to equality using a further gcd; this verifies the stronger uniform-marginal transport for that pair. The warm-start floating procedure merely chooses a feasible integer initial flow; correctness depends on the subsequent exact capacity checks and literal final conservation verification. Compile with assertions enabled:

    gzip -dc fubini_flow9_fast.cpp.gz > /tmp/fubini_flow9.cpp
    g++ -O3 -std=c++17 /tmp/fubini_flow9.cpp -o /tmp/fubini_flow9
    /tmp/fubini_flow9 28 20 normalized

The formerly uncovered pairs (n,j) through n=28 are
(10,7), (13,9), (16,11), (17,12), (19,13), (20,14), (21,15),
(22,15), (23,16), (24,17), (26,18), (27,19), (28,20).
Exact normalized flows were found for these, not just approximate Sinkhorn solutions. The final normalized total at (27,19) was 109862522173884200; at (28,20), 1576219059279817260. These finite computations use 128-bit arithmetic for factorials, totals and checked scaling, and the fast code also checks each scaled vertex capacity before conversion to 64 bits. The implementation is deliberately restricted to n<=28. With the published bounds and the new all-n inequalities, all adjacent rank pairs through n=29 are now covered; n=30,j=21 is not certified here. The normalized property for all n,j does not follow (indeed, Rossi gives low-rank failures). The rank polynomial P_n(x)=sum_j j! S(n,j)x^j satisfies P_n=x[(1+x)P_(n-1)]', P_1=x. By Rolle inductively all roots lie in [-1,0]; Newton implies log-concavity. Thus adjacent matchings at all ranks of a given n imply the Sperner assertion by chaining toward a largest rank.

## Source and remaining work

G. Rossi, *On the Sperner property of the ordered partition poset*, arXiv:2611.34537v1 (25 Nov 2026), Conjecture 1.2 and Theorem 1.3. MO 515645 asks for the Sperner property. Published rigorous coverage j<=2n/3 or 39j<=28n-36 upward; 11j>=8n-2 or 18j>=13n+5 downward. The context certificate is an extension of the paper's local edge-weight strategy; its numerical pair-only slopes and bounded-size flow tests are prior work. Scoped search and repository duplicate check found no prior context-bound result, not a definitive novelty clearance.

The remaining central adjacent levels must be handled, preferably by a transport/induction argument that uses global rather than worst-case local balance. Shrinking asymptotic decimals further by itself cannot finish the conjecture because the additive gap persists. No original-problem verified count changes.
