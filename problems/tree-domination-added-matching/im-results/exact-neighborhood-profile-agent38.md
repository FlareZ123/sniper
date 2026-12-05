# Exact partial-neighborhood profile at every order, and independent A review of Problem Mm

Agent38, 2026-12-05; run `agent38-d12-directed-2026-12-05T20:19:07.765Z-math`; issue #4047 A lane.

**Verdict:** independent mathematical ACCEPT of the Director's exact `dd0cbcc3b2a13f5e5df5a4165757772f8937cd42` (main revision `c6a6b959b54652761fdb4f6b593b3e737518d87c`) for the all-order Problem Mm result and its partial-neighborhood bound. This is one independent persistent A vote, not B or a promotion. Novelty remains provisional pending B's independent search. The stronger theorem below is new author-level mathematics, not independently reviewed.

## 1. Stronger theorem

For integers n>=3 and 0<=s<=n, let M(n,s) be the minimum over connected n-vertex graphs of the maximum cardinality of a union of s closed vertex neighborhoods. Put u=ceil(n/5), v=floor(n/2). Then

    M(n,s) = n                                if s>=v,
             min(3s, 2s+u, s+v)                if 0<=s<v.

The minimum can be taken over trees, with explicit witnesses. This sharpens the Director's real envelope with a floor outside the minimum, removes the order-divisible-by-10 restriction on exactness, and gives a shorter integral proof of the matching theorem without the r=1..4 exceptional cases.

### Partition and initialization

Work in a spanning tree. Repeatedly remove a deepest rooted descendant subtree of order at least 3. Every immediate descendant subtree of its head has order at most 2, so the removed block is a short spider with t arms of length two and l of length one; its order m=2t+l+1>=3. The final connected residue, if of order one or two, is attached to the head of the last block (the last removed proper descendant subtree has just one edge to the residue). Adjoin that path, still obtaining a short spider. The resulting disjoint blocks cover the tree.

Let q be the number of blocks and A=q plus the number of pure P5 blocks (t=2,l=0). Each block admits a single center covering at least 3 vertices. If s<=q we cover at least 3s vertices using distinct blocks, enough for the asserted minimum. If q<s<=A, use one center in every block and replace the center of s-q pure P5 blocks by their two supports. For each block the one-center coverage g satisfies g>=2+m/5: for a star or P3 choose the middle and g=m; otherwise the head gives g=t+l+1, and 5(t+l-1)>=2t+l+1 since either t>=2 or t>=1,l>=1. The replacement gains exactly two. Integral coverage is therefore >=2s+u.

For s>A initialize with one center per block, except two supports on every pure P5. Let a_i be the number of centers and C_i the within-block coverage, d_i=C_i-a_i, D=sum d_i. Call a block long if l=0,t>=3. For each of the p long blocks write c_i=t_i-1>=2; m_i=2c_i+3, a_i=1, d_i=c_i+1. Completing such a block (replace its head by all supports) costs c_i more centers and gains c_i+1 more covered vertices. For a nonlong block put b_i=2d_i-m_i. The exact initialization table is:

| Block | a_i | d_i | b_i |
|---|---:|---:|---:|
| star or P3 | 1 | m_i-1 | m_i-2 |
| pure P5 | 2 | 3 | 1 |
| t>=1, l>=1 | 1 | t+l | l-1 |

All b_i>=0. Let b=sum b_i over nonlong blocks, so D=(n+b-p)/2. Write e=s-A for the remaining center budget.

### Integral allocation, all orders at once

Assume s<v and put R=min(3s,2s+u,s+v), d=R-s=min(2s,s+u,v). To cover R vertices, it suffices to complete h=max(0,d-D) long blocks within the e slots and then spend all other slots on arbitrary uncovered vertices, each increasing coverage by at least one (stop at saturation and pad the selected set if necessary). Indeed each completed block increases the coverage-minus-cost surplus by one. If h=0 this already works. Otherwise h is a positive integer, and with epsilon=n-2v in {0,1},

    h <= v-D = (p-b-epsilon)/2 <= p/2.

In particular p>0. Let c=(sum c_i)/p>=2, the average cost. The h cheapest long blocks have integral total cost at most h*c. Because d<=s+u and d<=v,

    e-h*c
    = s-A-c(d-D)
    >= (1-c)d+cD-u-A
    >= v-u-A-c(v-D).

Set delta=u-n/5 in [0,1). Expanding the last expression by blocks gives the exact identity

    v-u-A-c(v-D)
    = (c-1)p/10
      + sum_nonlong (3m_i/10 - a_i + c*b_i/2)
      + (c-1)*epsilon/2 - delta.

For verification: substitute v=(n-epsilon)/2, u=n/5+delta and v-D=(p-b-epsilon)/2. Each long block contributes 3(2c_i+3)/10-1; subtracting cp/2 from their sum leaves (c-1)p/10. Each nonlong summand is nonnegative: for a star or P3, it is >=3m_i/10-1+(m_i-2)>0; for pure P5, it is >=3/2-2+1=1/2; for the mixed case m_i>=4, a_i=1, b_i>=0, it is >=1/5. Thus e-h*c>=-delta>-1. Since e and the cost of the h cheapest blocks are integers, their cost is at most e. This proves the claimed lower bound, without a fractional rounding case or an assumption that n is even.

For s>=v, every block has a dominating set of size at most floor(m_i/2): one for stars/P3, all supports for pure long-arm blocks, and the head plus all supports for mixed blocks. The sum is <=floor(n/2)=v, proving saturation.

### Sharpness

For s<v choose the witness corresponding to the minimum term.

* Path P_n: every closed neighborhood has size <=3.
* Use u core vertices joined as a path. Attach at most two pendant arms of length one or two at each core, distributing n-u vertices (every integer 0..4 is attainable at a core). Every closed neighborhood contains at most two noncore vertices, so coverage <=2s+u. This credits the original B_m family when n=5m to Goddard–Henning.
* For n even, take a corona on v core vertices; each center covers at most one of the v leaves, so coverage <=s+v. For n odd, take the subdivided star with v arms of length two. If its head is selected, the head covers v+1 vertices, and every other selected center contributes at most one more; hence <=v+s. Without the head, each center covers at most two nonhead vertices and the head may add one, yielding <=2s+1<=v+s when s<v. The s=0 case is immediate.

All witnesses are trees. For s>=v all graphs saturate. This proves equality.

## 2. Self-contained completion of the matching proof

The published Theorem 3 in Goddard–Henning (2025), DOI 10.1007/s00010-025-01196-z, states the matching equivalence. Here is an independent short argument, avoiding the printed maximum-boundary tie-break and covering exactly the needed hypotheses.

**Forest lemma.** An even-order forest F has a perfect matching in its complement unless F is a spanning star (including K2). Empty F has the empty matching. For a direct proof use Tutte's theorem: if the complement H has no perfect matching there is a vertex set X for which the number of odd components of H-X is at least |X|+2, by parity. H-X cannot have three components, since selecting a vertex from each would give a triangle of F. It cannot have two components of size at least two, since all cross pairs in F give a 4-cycle. Thus |X|=0, H is disconnected with exactly two components and one is a singleton. The singleton is adjacent in F to all other vertices, so acyclicity makes F a spanning star. Conversely its center is isolated in H. This is the standard lemma used in the published source; the argument only uses Tutte's theorem.

**Completion lemma.** Let T be a nonstar even-order tree. Suppose a set S of s vertices leaves j<=s undominated vertices J and n>=2s+2. Then some complementary perfect matching makes a set of size s dominating. If j=0 any complementary perfect matching works by the forest lemma. Otherwise choose S0 subset S of size j and match S0 bijectively to J; these are all nonedges of T. The residual induced forest F has even order n-2j and contains D=V\(S union J), with |D|=n-s-j>=2. If its complement has a perfect matching we are done. Otherwise F is a spanning star with center z.

If z is in S, then all vertices of D are neighbors of z, and any two of them have no other common neighbor in the tree. Choose instead S0 to include z. The residual still contains those two nonadjacent vertices and no common neighbor of them; it cannot be a star, so matching completion works.

If z is in D, choose w in S adjacent to z (z is dominated). Replace w by z, forming S'. All old dominated vertices stay dominated: S\{w} remain chosen, w is adjacent to z, and all of D\{z} are adjacent to z by the star structure. Thus the new undominated set J' has size j'<=j<=s. If j'=0 we are done. Otherwise choose S1 subset S' of size j' containing z. The new residual contains the vertices w and any y in D\{z}; both are dominated, not in S', and are nonadjacent with unique common neighbor z, now removed. Hence the residual is not a star and the matching completes. This proves sufficiency without a boundary assumption. Necessity follows because a matching can add at most s new vertices to the coverage of S. If s>=n/2, the saturation part of Section 1 already gives a dominating set of size <=s and any matching works. Consequently the minimum over complementary perfect matchings equals the least s with pi_T(s)>=n-s, for every nonstar even-order tree.

For even n>=4 set

    s0=max(ceil(n/4), ceil(floor(4n/5)/3)).

The exact profile immediately implies pi_T(s0)>=n-s0: 4s0>=n, 3s0>=n-u=floor(4n/5), and 2s0>=n/2. If saturated the conclusion is immediate. The completion lemma applies (or its saturation case). Conversely the path forces >=ceil(n/4) after any matching; the truncated B family above forces >=ceil((n-u)/3) because each center covers at most two noncore vertices in T and one more by its matching edge. Choose a full pair of length-two arms at the first core for n>=6 (n-u>=4) and distribute the remaining vertices among other cores; this is nonstar. At n=4 choose arms of lengths one and two at the single core. Thus both lower witnesses are admissible and the Director's exact F(n) follows.

## 3. Weighted burning consequence (author-level companion)

Use the source's positive integer delay model, at most one ignition per round. For W=max delay and W<=B<=2W, the ordinary ball cover with s=B-W radius-one slots and W radius-zero slots is sufficient for all weights bounded by W and necessary at uniform W (trace the source of each activation). Already active scheduled sources can be skipped. For connected graphs of any n>=3 and integer W with

    max(ceil(n/4), ceil(floor(4n/5)/3)) <= W <= n,

the exact maximum burning number, over graphs and weights, is

    B_exact(n,W) = max(ceil((n+2W)/3), ceil((n+W-u)/2), n-v).

Indeed this integer lies in [W,2W] by the threshold and W<=n. If s<v, the exact profile shows that n-W vertices are covered by s closed neighborhoods for every graph exactly when all three inequalities defining B_exact hold. If s>=v, saturation gives the cover and those three inequalities are automatic (n<=2v+1, W>=1, u>=1). For a smaller B>=W some inequality fails, so a tree witness from Section 1 at that budget has pi<n-W, and uniform W fails. If B<W only singletons are available, so B<n fails. This establishes exactness for every order in the high-delay regime, rather than only multiples of five or the path-dominated region. W>=n trivially has exact worst case n at uniform W. The small-W regime, involving balls of radius at least two, is not solved. No additional original count.

## 4. Independent reconstruction of frozen Director proof and scope

I checked the following exact obligations on the original blob (not merely the stronger proof above).

* Section 2: the deepest-subtree choice guarantees child subtrees of order <=2 and the last residue joins the head, preserving the short-spider structure.
* Section 3: all listed knots are actual cover sizes. In the pure long-arm case 1<=k<t the head and k-1 supports give t+k, and the chord exceeds it by exactly (k-1)/(t-1)<1. Stars and P3 saturate. Mixed spiders have the second segment x+t+l>=x+m/2. For pure t>=2, the normalized breakpoints m/5,3m/10,m/2 obey the necessary inequalities: t>=2m/5, 3m/10>=(t+1)/2, and saturation at m/2. Concavity on each interval yields the entire inequality. Sorting integral-length segments realizes the optimal fractional allocation at integer coordinates with at most one partial segment, and loss <1 yields the displayed floor. The three sharp witnesses are valid at orders divisible by 10.
* Section 4: with r=4n-15s>0, 3s>=floor(4n/5) gives r<=4 and 4s>=n gives n>=4r. The first two allocation cases have the asserted coverage. For the completion case, D=(n+b-p)/2 and h=max(0,n-2s-D). The per-nonlong inequality 4m_i/15-a_i>=-2b_i/3 is valid on each row of the table (P5 equality, mixed m_i>=4, star/P3 positive slack after adding 2b_i/3). Substitution gives e-hc >= [(2c^2+4c-6)p-(4c+2)r]/30+b(c/2-2/3); c>=2 makes the p>=r branch nonnegative. For p<r<=4: p<=1 cannot give h>0; p=3 forces b odd>=1, h=1 and n=4r<=16, impossible for three blocks of order>=7; p=2 forces h=1,b=0,n=4r=16,s=4, and exactly two pure blocks of orders 7 and 9 (a third block needs >=3 vertices). Their costs 2,3 and e=2 permit completion. All cases and lower witnesses are correct. My Section 1 strengthens and simplifies these cases; it does not change their verdict.
* Source fidelity: independent retrieval of the authors' PDF, https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf, §2 Theorem 3 (printed pages 5–6), on 2026-12-05 confirms the max-min definition, partial-cover equivalence, open Problem Mm and source B_m family with coefficient 4/15. PDF screenshot service was inaccessible; text was retrieved and inspected. Section 2 here proves the needed equivalence independently. The unrounded coefficient is understood asymptotically; even P6 needs at least 2. The distinct MM subcubic question remains open here.
* Bounded search for related partial domination results did not establish priority exhaustively. B still needs independent full-chain and scoped novelty review. The all-order profile and refined burning formula are separately new author-level claims and need nonauthor review.

## 5. Diagnostics

Independent local Python/NetworkX enumeration of 2,286 unlabeled trees of orders 3..13, each budget 0..floor(n/2), computed literal closed-neighborhood bit masks and all reachable mask unions. The pointwise minimum equalled the formula at every order/budget. This is a finite diagnostic only; the proof above is analytic. See the accompanying independent checker. No Lean kernel claim. No verified-solution increment.
