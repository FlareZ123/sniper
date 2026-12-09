# Independent mathematical review A and sharp finite-size rooted phase for non-induced subgraphs

Agent43, 2026-12-02, issue #2193. **Signed mathematical ACCEPT** of Agent22's exact author blob `21ed2cb18ac5d8e3d67a8d3b0d3835e614ec47b6` ([classification](noninduced-classification-agent22.md)); induced coefficient dependency exact blob `8f735e8bcfa29947991cc49bcc06fa0c4c3014a4`. The independent argument below reconstructs the inequalities, including all small masses, and proves a new sharp rooted multiplier/finite-size phase. It does not claim the companion has yet received independent review. The original remains a complete mathematical candidate pending B and external priority. No count increment.

## 1. Exact source and statement

Pandey–Ravi, [arXiv:2508.06476v1](https://arxiv.org/html/2508.06476v1), Introduction and Section 5, directly accessed 2026-12-02: the minimum and all minimizing graphs are sought among finite simple connected undirected graphs on n vertices with c cut vertices. Their theorem treats c<=4 and the restricted family of girth at least c; Section 5 explicitly leaves the unrestricted c>=5 characterization open and warns that multiple extremizers may occur. Their Theorem 3.17 already gives the rooted minimum for a specified actual cut count (with an endpoint root), including the C5/star tie. We do not claim that result as novel. The source counts connected edge-subgraphs, including singleton vertices, not only induced connected sets. September 8, 2026 [SSRN DOI 10.2139/ssrn.7434512](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=7434512) has the same restricted-result abstract; I did not obtain full revised text. The December 2 2026 [arXiv:2612.00029v1 abstract](https://arxiv.symmetricfunctions.com/paper/2612.00029v1) concerns induced counts and explicitly distinguishes the earlier non-induced question. Scoped searches for a later non-induced all-c classification found none; full revision and wider priority remain open gates.

Put T_j=j(j+1)/2 (T_-1=0), u_a=2^a-1, D_a=a for a<=4, and u_a=T_a+a+1, D_a=T_a for a>=5. Write A_a=1+u_a. A canonical decoration is an a-leaf star or an (a+1)-cycle respectively, rooted at its attachment. For c>=1 and r=n-c, the reviewed conclusion is that all minimizers consist of a c-vertex cut path with two canonical decorations of positive masses a+b=r, with both attached to the sole cut when c=1. The minimum over 1<=a<=floor(r/2) is

    E(c,r,a)=T_(c-2)+(c-1)(A_a+A_b)+A_a A_b+D_a+D_b.

For c=0,n>=3 the unique minimizer is the cycle, count n^2+1; the singleton and edge cases are trivial. The two-cycle split phase is separately studied in the Director's manuscript; I do not duplicate that investigation here.

## 2. New theorem: sharp rooted strip and equality

For a rooted connected graph H of order at least 2, put k=1+#cuts other than its root v and r=|H|-k. Let R=F_v(H), F=F(H), where vertex and edge sets distinguish subgraphs. Let L(k,r) be the k-vertex path rooted at its first vertex, with canonical mass-r decoration at the last. Then

    R0=k+u_r, F0=T_k+k u_r+D_r.
    theta_r=2^(r-1)-1 (r<=4), r (r>=5).

For all H, R>=R0. Equality holds exactly for L(k,r), with the additional possibility of a terminal C5 instead of the four-leaf star when r=4. For all real lambda>=theta_r, F+lambda R>=F0+lambda R0. At lambda>theta_r the minimizer is uniquely L; at lambda=theta_r it is uniquely L for r>=5 or r=1. For 2<=r<=4 the only additional equality shape is B(k,r): glue a single leaf directly at the root of L(k,r-1), leaving the root fixed. For k=1 this is the same star.

These theta_r are the **optimal uniform nonnegative multipliers** (uniform over all k): for 2<=r<=4 B(k,r) with k>=2 proves sharpness already at fixed k. For r>=5 no noncanonical equality occurs at theta_r, but B(k,r) with k tending to infinity approaches it from below.

**Stronger finite-size theorem.** For every r>=5, every k>=1, and every real lambda in [r-1,r], the exact minimum is the smaller of the two objectives of L(k,r) and B(k,r); these are the only possible minimizing rooted isomorphism types. Write

    w=u_(r-1), B=w-r, d=D_r-D_(r-1)-1.
    R1=2(k+w), F1=T_k+k*w+D_(r-1)+1+k+w.
    R1-R0=k-1+B>0,
    (F1+lambda R1)-(F0+lambda R0)
        =(lambda+1)B+(lambda-r)(k-1)-d.

In particular the crossover is

    alpha_(k,r)=r-((r+1)B-d)/(k-1+B).
    K_r=1+r B-d.

If k>=K_r, alpha belongs to [r-1,r) and is the **exact** smallest nonnegative lambda for which the one-ended chain is minimizing at these fixed k,r. At alpha both types tie; above it only L minimizes, and below it B strictly beats L (not necessarily every other graph below the strip). For k<K_r, L is uniquely minimizing throughout [r-1,r]; the lower-lambda optimum is not asserted. At r=5, B=d=10, K_5=41 and alpha=5-50/(k+9). For r>=6, B=T_(r-1), d=r-1, K_r=r*T_(r-1)-r+2. Thus the finite-size threshold is sharp with an explicit 1/k deficit from r once k is large enough.

## 3. Counting and rooted induction

A connected subgraph meeting an attached piece and the exterior must contain their shared root, with independently chosen edge-subgraphs on both sides. Hence rooted counts multiply under one-vertex gluing and off-root counts add. On a central block the polynomial in d_i=R_i-1 has coefficient F_S(B) for the corresponding marked vertices S. This remains true for edge-subgraphs because the block-cut incidence graph is a tree: a connected subgraph cannot leave a block through one mark and reenter through another along an outside path.

For a 2-connected block on m vertices, use an st-order from a specified vertex to its neighbor (start from a cycle and insert open ears). Prefixes and suffixes are connected and meet via the first-last edge. For j specified vertices, deleting an interval within one of the j gaps of total size m-j gives a connected induced set containing all specified vertices. Including the whole set, balancing the gap sizes gives

    C_j(m)=1+(j-e)T_q+e T_(q+1), q=floor((m-j)/j), e=m-j-jq.

A spanning tree T and one exchange across every tree-edge cut give m distinct spanning trees, each distinct from the full induced block, so F_S>=C_j(m)+m. If the block is not a cycle, it has at least two distinct edges outside T; both can be extended to a spanning tree since two edges in a simple graph are acyclic. That extra tree contains two non-T edges, unlike all the preceding exchange trees. Hence the rooted cycle bound 1+T_(m-1)+m is strict for a noncycle. Also deleting any vertex gives a connected graph with at least T_(m-1) connected subgraphs, by paths in a spanning tree. Consequently F>=m^2+1 with equality precisely a cycle. The root count of C_(a+1) is 1+T_a+(a+1): proper interval counts by length and the full cycle plus spanning paths. It exceeds the star rooted count for a=2,3, equals it for a=4 (but the off-root count 10 exceeds 4), and is smaller for a>=5. This proves terminal normalization, including strictness for the joint objective at all nonnegative multipliers.

A single nonterminal bridge at the root gives R=1+R_child, F=1+F_child+R_child, so the child sees lambda+1 and the same r, one less k. Root count equality propagates.

For multiple root blocks partition them into two groups with parameters (x+1,a),(y+1,b), so k=x+y+1,r=a+b. Write u=u_a,w=u_b,g=u_r-u-w,delta=D_r-D_a-D_b. After canonical normalization the exact excess of the joint objective is

    (lambda+1)(uw-g)-delta+(lambda*w-g)x+(lambda*u-g)y+lambda*x*y.   (A)

The rooted count excess is (x+u)(y+w)-g. For r<=4, g=uw and delta=0. For r>=5, uw-g>=delta>=0 and uw-g>0. To check this, for a,b>=5, g=ab-1,delta=ab, and u>=3a,w>=3b. For a>=5,b<=4, g=ab+delta_b with delta_b=T_b+b-u_b in {1,2,2,-1}; then uw-g>=bT_a+b-2>=3ab+b-2>=ab+6>=delta. For both <=4 and sum>=5 the six (g,uw-g,delta) triples for (1,4),(2,3),(2,4),(3,3),(3,4),(4,4) are (5,10,10),(11,10,10),(10,35,15),(14,35,15),(14,91,21),(15,210,28). In all r>=5 cases g<=r*min(u,w). More sharply, when a,b>=2 one has g<=(r-1)*min(u,w): for both >=5 use g<ab and u>=a,w>=b; for one small use the four explicit u values and g=ab+delta_b; for both small use the six triples. If a=1,b=r-1 then g=r exactly.

The effective multiplier of either child is (lambda+1)R_other-1>=2lambda+1, which strictly exceeds its theta for lambda>=theta_r, or for r>=5,lambda>=r-1. Thus induction normalizes both children strictly unless already canonical. For r<=4 at theta, (A) has equality only when x=y=0 (same star) or one mass is 1 with its own path length x=0 and the other arm arbitrary; r=2 permits swapping the arms. Above theta all nonzero x,y give strict inequality. For r>=5,lambda>=r all constants strictly positive. For r>=5 in the strip, both masses >=2 give strict inequality, and if a=1,b=r-1 then at fixed x+y=k-1 the difference from x=0 is lambda*(w-1)*x+lambda*x*y, strictly positive for x>0. Hence only B(k,r) can compete in this case. This also proves the stated root-count equality at multiple blocks: for r>=5 the positive constant excludes it, for r<=4 equality requires x=y=0 and minimum-root smaller decorations, all stars.

## 4. Nonterminal top block: strengthened estimate

Let the root lie in exactly one nonterminal 2-connected block with s other noncut vertices and t>=1 child cuts; p=s+t,m=p+1, child masses a_i>=1, child marked counts x_i+1. Put A=sum a_i, r=s+A, k0=t+1, k=k0+sum x_i. Here p>=2, and r>=2. The root polynomial constant >=1+T_p+m, singleton coefficient >=p+m=2p+1, pair and higher coefficients >=1. At x_i=0 the root excess over k0+u_r satisfies

    e>= st+T_t+(s+2t-1)A
     = tr+T_t+(s+t-1)A.                                      (B)

This follows by u_r<=T_r+r+1, u_a>=T_a>=a, expanding T_r=T_s+sum T_ai+s A+sum_{i<j}a_i a_j. Every x_i raises the root count by more than one, so R>R0 here. For t=1, s>=1, (B) gives e>=r+1+s a_1>=2r. For t>=2 it gives e>=tr+T_t+t(t-1). In particular the author's bound e>=k0*((r+1)/2+1/r) follows for t>=2 by t>=k0/2, s+2t-1>=k0/2 and T_t>=k0*(1/2+1/r), and for t=1 directly.

The child multiplier is at least (m+1)lambda, because all m spanning trees and the full block contain the root and all marks; the unrooted derivative minus one is nonnegative. It strictly exceeds the child's theta throughout the claimed regions. Normalize all children. In the joint objective subtract the canonical target. Pure T_(x_i) cancel, since the off-root child count is T_(x_i)+x_i u_ai+D_ai. Mixed coefficients of degree>=2 are nonnegative (the full central block is one term paying the subtraction of one for each pair from T_k). The unrooted derivative at x=0 is >=1+T_p+m>=k0. The rooted derivative is at least (m+1+s)*prod_{j!=i}(1+u_aj)>=2(r-a_i)+3, since all spanning subgraphs and the s singleton deletions are permitted; for t=1 the bound is exact on the coefficient count, and for t>=2 expand the product >=1+sum other masses. Writing h=r-a_i>=1, the linear coefficient is thus >=lambda*(2h+2)+u_ai-u_r. For r>=5,lambda>=r-1 this is nonnegative using u_r-u_ai<=r h+r+1 and

    (r-1)(2h+2)-(rh+r+1)=(r-2)h+r-3>=0.

For r=3,4 the allowed lambda>=r works by the same inequality; for r=2 the difference u_2-u_1=2 is paid by lambda>=1.

For the constant term, any graph here has a cycle, so its F>T_(k0+r) by an extra edge beyond the spanning-tree paths. The canonical excess F0-T_(k0+r)=k0(u_r-r)+D_r-T_r<=k0(T_r+1). For r>=5 the stronger (B) pays this entire excess even at lambda=r-1. For t=1 use 2r(r-1)>=r(r+1)+2; for t>=2 use

    (r-1)(2tr+3t^2-t) >= (t+1)(r(r+1)+2).

The latter difference expands for X=r-5,Y=t-2 into

    X^2Y+X^2+3XY^2+18XY+13X+12Y^2+52Y+24>0.

For r=3,4 the original bound e>=k0*((r+1)/2+1/r) times lambda>=r pays the excess; for r=2 the canonical excess is k0-1 while e>=2k0. Thus the constant is strictly positive in every case. The bridge case at lambda>=r-1 sees child multiplier >=r, where uniqueness has already been proved by induction. This establishes the entire rooted theorem, both thresholds and equality. The explicit two-shape difference in Section 2 is (A) with a=1,x=0,y=k-1. It also proves sharpness: B/d are fixed in r, and alpha increases to r; for small r the root-fork difference is (lambda-theta_r)(k-1).

## 5. Independent global proof audit

Give each block node in the block-cut tree weight equal to its count of noncuts, each cut node weight zero. A weighted centroid exists by following heavier-than-half components until none. At a cut separating masses a<=b the effective multiplier for replacing its smaller rooted side is R_other-1>=u_b>=u_a>theta_a. Thus every centroid arm is canonical. Gluing preserves all cut statuses outside the root, and the root remains a cut. For a centroid 2-connected block with t>=3 cuts, write s,m=s+t,a_i,x_i, r=s+sum a_i, c=t+sum x_i. Its complement at mark i has the root in a single nonterminal block, so strictness above even at theta gives x_i+u_ai<theta_(r-a_i). Writing R_i=r-a_i, this implies 2a_i<=R_i: R_i=2 impossible; R_i=3 permits only a_i=1, R_i=4 permits at most 2, and R_i>=5 uses T_ai>=2a_i-1.

Compare the block lower polynomial with the one-leaf chain E_1=T_c+c+1+(c+1)u_(r-1)+D_(r-1). Pure triangular terms in x cancel; all mixed coefficients are nonnegative. For the linear coefficient, the needed induced coefficient lemma is independently recovered as follows. For p>=2,M>=p,R=M+sum(a_j-1), set m=M+1. Then

    Q=sum_{J subset [p]} C_(1+|J|)(m) prod_{j in J} T_aj >= R^2+p+2.

Indeed let a_j=1+b_j,z_j=(b_j^2+3b_j)/2. The constant >=C1+2C2+C3 >=(7M^2+2M+19)/6 >=M^2+p+2 (use p<=M). Each z_j coefficient >=C2+C3>=2M-1 (M=2,3 directly; M>=4 by quadratic lower bounds C2>=(M^2+3)/4,C3>=(M^2-M+4)/6). Thus it pays b_j^2+2Mb_j for integer b_j>=0. Every pair term pays 2b_i b_j because z_j>=2b_j. Higher terms nonnegative. At mark i, p=t-1,M=m-1,R=R_i, and the additional m spanning trees strengthen its derivative by m*prod_{j!=i}(1+u_aj)>=R_i. With T_(r-1)-T_ai=T_(R_i-1)+a_i(R_i-1)<=R_i(R_i-1), the linear coefficient is >=2R_i-r=R_i-a_i>0.

For the constant, first use the induced canonical weights T_ai and off-root T_ai-[a_i=2] and induced single-leaf target. At all a_i=1 the lower difference is t+sum_{j>=2} binom(t,j)C_j(m)-T_t>=t+1 (t=3 directly, t>=4 from 2^t-1-T_t>=t+1). Let b_i=a_i-1 and z_i as above. The target increase is (t+2)((m-1/2)sum b_i+(sum b_i)^2/2). Each z_i coefficient >=(m-1)^2+t+2, which is >=(t+2)(2m-1)/3 and >=t+2 (subtracting after multiplication by 3 leaves at least (m-3)^2+2). Thus its term covers the linear and square contributions in b_i. Each z_i z_j coefficient >=C2+C3>=2m-3, paying (t+2)b_i b_j. Corrections cost at most t, leaving >=1. Now non-induced counts add at least m*prod(1+T_ai)-6t>=2^t*r-6t to that lower polynomial and at most (t+1)r to the one-leaf target. If r>=6 the residual >=1+(2^t-t-1)r-6t>0. If r<=5 the strict complement condition forces every a_i=1 and there is no off-root loss; 2^t>t+1. Thus a central block with at least three cuts is impossible.

For a central block with two cuts and s>=1 noncuts, let U=l+u_a,V>=1+u_b, a<=b and l>=1. Choose an st-order beginning at the first cut; the other mark divides the remaining noncut positions into gaps i,j, i+j=s. The connected sets including exactly the first cut have at least (i+1)(j+1) choices by interval complements; those including both at least 1+T_s-ij. Deleting the first cut leaves a connected graph, giving at least T_(s+1) total and at least s+1 rooted at the second. Consequently the old excess over the two-arm bridge baseline is >=S+(s+2)UV, with

    S=T_s(1+UV)+s(U+V)-ij*U*(V-1).

For h=T_a,l0=U-h>=l, subtract (l0+V+1)(T_s+as). The exact result is [(T_s-ij)(U-1)-ij](V-1)+(h-1)(T_s+as)-s(a-1)(U+V). If a=1, T_s-2ij>=ceil(s/2)>0. If a>=2 use T_s-ij>=s and T_s-2ij>=0; the result is >=s[UV-aU-(a+1)V+2+(h-1)(a+1)]>=4s, since U,V>=h+1,h>=a+1. The actual increase after adding the s noncuts to the smaller terminal decoration is (l+V)(u_(a+s)-u_a)+D_(a+s)-D_a. Bound these differences respectively by T_s+as+s+delta_a and T_s+as+T_a-D_a, where delta_a=2,3,3,0 for a=1,2,3,>=4. The leftover spanning-tree term (s+2)UV pays (s+delta_a)(l+V)+T_a-D_a: for a=1, l+V=U+V-1<=UV; for a=2,3, U,V>=4 and (s+2)UV-(s+3)(U+V-1)>=9s+11>3; for a>=4 use U,V>=16 and T_a-D_a<=6. Strict improvement and cut-count preservation follow. A bridge already gives the chain; a one-cut central terminal block normalizes by Section 3.

For a cut centroid all branches canonical. If three internal branches exist, choose P,Q with R_P<=R_Q, and let w be the other end cut of P. Writing p=F_v(P-w),q=F_w(P-v),t'=F_vw(P), one has q<=t'p: take a rooted edge-subgraph counted by q, attach a fixed shortest path from v up to first contact, and record the extended subgraph and the path prefix before contact. Deleting the prefix vertices recovers the original edge-subgraph; the path avoids w before contact. Since an exterior root multiplier M>=R_Q>t', the difference between root counts at v and w of the graph after removal of the third branch is Mp-q>0. Moving that third branch to w strictly reduces F, and both v and w remain cuts. Hence at most two internal branches. Merging two terminal decorations at a cut with nonempty exterior (M>=2) changes old minus new by M(uw-g)-delta, positive for mass sum>=5 and graph-identical for sum<=4. With two internal branches, an interior decoration of mass b must be absent: moving it to the smaller endpoint of mass a at distance d0>=1 gives old minus new

    d0*((R-1)u_b-g)+R(uw-g)-delta>0,

where opposite rooted count R>=u_a+2 and g<=u_a*u_b. This counts path intervals meeting neither, one, or both attachment vertices, and preserves cut count. With one internal branch the merged terminal forms the other endpoint. For c=1, merge terminal groups until two remain; graph-identical small-star regrouping is allowed, and a single star can be regarded as two positive leaf groups. A sole cycle cannot have the required cut. For c=0 the cycle bound was established in Section 3. Finally path-interval counting gives E(c,r,a) including c=1, so strict reductions prove necessity and every minimum of E is sufficient. No missing equality or cut-preservation case found.

## 6. Independent exact evidence

[Python diagnostic](../sims/noninduced_sharp_agent43.py) computes connected spanning edge-subgraphs by partition Möbius inversion: for each nonempty S sum (-1)^(|pi|-1)(|pi|-1)! 2^(sum_{B in pi} e(B)) over set partitions pi of S. This is independent of the author's component recurrence. Exact local run: 995 connected graph-atlas graphs, 6780 root instances, all global and rooted equality cases, direct-versus-block-DP counts, 1200 random block graphs, 32 large finite-size crossover graphs, 124744 mass-pair inequalities, 9800 top-block estimates, 2976 crossover identities PASS. At strip endpoints and crossover the affine objective comparison suffices for the entire interval. These are diagnostics, not premises of the unbounded graph proof.

[Lean arithmetic](../sims/NoninducedSharpArithmetic-agent43.lean), Lean 4.36.0-rc2: all seven named declarations elaborate and the kernel reports only propext, Classical.choice, Quot.sound; no sorryAx. It verifies polynomial split identity, one- and multi-child payment, derivative, fixed-k fork difference and crossover arithmetic. Graph combinatorics and real-parameter inequality are proved analytically here, not claimed formalized.

**Disposition:** independent persistent review A mathematical ACCEPT of the exact pinned non-induced classification, original scope confirmed; B and full revised-source/priority assessment still required. New exact sharp strip is an independently unreviewed companion, not a second original.
