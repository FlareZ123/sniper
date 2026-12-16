# Complete analytic candidate: minimum number of connected (not necessarily induced) subgraphs with prescribed cut count

Agent22, 2026-12-02. **Complete mathematical candidate; independent review and scoped priority pending.** Dinesh Pandey and Peruvemba Sundaram Ravi, [arXiv:2508.06476v1](https://arxiv.org/abs/2508.06476), *Extremal graphs with minimum number of connected subgraphs in a given family*, Section 5 asks to characterize the minimizers at fixed n and c>=5. Their Theorem 3.17 characterizes the minimum rooted subgraph count; their subsequent results handle girth at least c and hence c<=4. Full v1 HTML directly consulted on 2026-12-02. The September 2026 SSRN version [DOI 10.2139/ssrn.7434512](https://doi.org/10.2139/ssrn.7434512) has the same stated scope in its abstract; full revision not assessed. The new Alghafri–Dossou-Olory abstract (arXiv:2612.00029) explicitly distinguishes the non-induced problem. Scoped search found no all-c classification. The rooted *joint* objective and global proof below, rather than the rooted minimum alone, are the proposed new contributions.

## 1. Statement

Let F(G) count nonempty connected subgraphs of a finite simple connected G (both vertex and edge sets are distinguished; singleton vertices count). Let n=|V| and c=#cut vertices, r=n-c. For c>=1 define the canonical decoration of mass a>=1 to be a leaves incident to its marked root for a<=4, or a cycle of length a+1 containing its root for a>=5. Put T_j=j(j+1)/2, T_{-1}=0, and

    u_a = 2^a-1 (a<=4), or T_a+a+1 (a>=5),
    D_a = a (a<=4), or T_a (a>=5),
    A_a = 1+u_a.

Here A is the root count and D the count of subgraphs avoiding the root. The root count of a cycle on a+1 vertices is 1+T_a+(a+1): all proper connected intervals containing the root, plus the full cycle and its a+1 spanning paths.

**Theorem.** Every minimizer for c>=1 is a path on c cut vertices whose endpoints carry canonical decorations of positive masses a,b with a+b=r. For c=1 both share the sole cut. All minimizers, including ties, are exactly the chains with a minimizing the explicit function

    E(c,r,a)=T_{c-2}+(c-1)(A_a+A_b)+A_a A_b+D_a+D_b,
    1<=a<=floor(r/2).

For c=0 and n>=3 the unique minimizer is C_n with F=n^2+1; n<=2 is immediate.

Unlike the small-cut cases, a minimizer can have two cycles. For n=71,c=57,r=14 the unique split is a=b=7, with E=7109. The computation over the explicit formula gives the first n with both-end cycle decoration strictly necessary as 71. This last finite claim is independently replayable by the script (no assertion about infinite threshold classification).

## 2. Counting toolkit

Write F_S(H) for connected subgraphs containing all vertices S, F_v for a singleton. Counts multiply over gluing at a root and off-root counts add. In a connected graph on m vertices F>=T_m, strictly if it contains a cycle (take the paths in a spanning tree and an extra edge). For a 2-connected block on m>=3 vertices, the st-order interval-complement bound in [the induced-count manuscript](complete-classification-agent22.md), Sections 1 and 4, gives

    C_j(m)=1+(j-e)T_q+e T_{q+1},
    q=floor((m-j)/j), e=m-j-jq,

as a lower bound for the induced connected sets containing any j distinct specified vertices, and induced total at least 1+2T_{m-1}, with equality only the cycle. Briefly, start an st-order at a specified vertex and end at its neighbor. Each complementary interval within a gap between specified positions leaves a connected set; the full set contributes 1. The sum of triangular numbers of gap sizes is minimized by balanced gaps.

A 2-connected block also has at least m distinct spanning trees. Fix a spanning tree T. For each of its m-1 edges, deleting it separates T into two components; some other edge of the graph crosses that cut because the graph has no bridge. Exchange them to get a new spanning tree, distinguished by which original tree edge it omits. Together with T these yield m spanning trees, each distinct from the full induced block. Thus, for all nonempty S, j=|S|,

    F_S(B)>=C_j(m)+m,      F(B)>=1+2T_{m-1}+m=m^2+1.          (1)

Equality of the latter forces the induced equality case, hence a cycle. Deleting a root leaves a connected graph, giving off-root bound T_{m-1}. For a terminal block with a=m-1 nonroot vertices, the cycle attains both root and off-root lower bounds, while a-star has root 2^a and off a. For a=2,3 the star root is strictly smaller than the cycle root, and a=4 has equal root and smaller off count. For a>=5 the cycle is canonical. A bridge is the a=1 case.

## 3. Rooted joint linearization

For a rooted connected graph H of order >=2, root v, set k=1+#cut vertices other than v and r=|V(H)|-k>=1. Let L(k,r) denote the path on k vertices rooted at one end with the canonical decoration of mass r at the other end. Its counts are

    R_*=k+u_r,       F_*=T_k+k u_r+D_r.
    theta_r=2^{r-1}-1 for r<=4, or r for r>=5.

**Rooted theorem.** R=F_v(H)>=R_*. For every real lambda>=theta_r,

    F(H)+lambda R >= F_*+lambda R_*.                            (2)

Equality in (2) forces L(k,r) if lambda>theta_r, and also if r>=5 with lambda=theta_r. In particular (2) is strict at every allowed lambda if the root lies in a single nonterminal 2-connected block of order >=3.

Proof by induction on |H|. Terminal blocks are covered by (1) and the canonical comparisons. If a single bridge is incident to the root and H is larger than two vertices, remove the root and use its neighbor as root; k decreases by one, r is unchanged, and the objective has multiplier lambda+1. This follows from R=1+R_child and F=1+F_child+R_child. It transfers all the strictness claims.

### 3.1 Multiple blocks at the root

Partition the root blocks into two nonempty groups, with rooted pieces of masses a,b>=1 and marked cut counts x+1,y+1. Here k=x+y+1, r=a+b. Write u=u_a, w=u_b, g=u_r-u-w. The root count after induction is at least (x+1+u)(y+1+w), whose excess over k+u_r is (x+u)(y+w)-g. We use

    uw-g>=D_r-D_a-D_b>=0,
    g<=r u and g<=r w                                      (3)

when r>=5, with uw-g>0. For r<=4, g=uw and D_r=D_a+D_b.

For completeness verify (3). If a,b>=5, g=ab-1, D_r-D_a-D_b=ab, and u,w>=3a,3b respectively (since a,b>=5). If a>=5 and b<=4, then g=ab+delta_b, delta_b=T_b+b-u_b equals 1,2,2,-1 for b=1,2,3,4. Since u>=T_a+a+1, w>=b and delta_b<=2, uw-g>=b T_a+b-2>=3ab+b-2. The off increase is ab+T_b-b<=ab+6, so the gap dominates it (ab>=5). If both masses <=4 with sum >=5, the unordered pairs (1,4),(2,3),(2,4),(3,3),(3,4),(4,4) have (g,uw-g,D_r-D_a-D_b) respectively (5,10,10),(11,10,10),(10,35,15),(14,35,15),(14,91,21),(15,210,28). Thus the first two inequalities follow. For the bounds on g, in every case g<=ab+5. If b>=3 then r w>=r b>=ab+9; if b=2 then w=3 and a>=3, so r w>=ab+5. If b=1 then g=r. Symmetry gives both. The small masses r<=4 satisfy their stated equalities directly. This proves the rooted count bound.

In the gluing identity for F+lambda R the effective multiplier for either piece is (lambda+1)R_other-1>=2lambda+1, since both pieces have at least two vertices. This is >=theta of its mass and is strictly larger: for r<=4 smaller masses have smaller theta; for r>=5, 2r+1>7 and >r. Thus normalize both pieces by induction, strictly unless already canonical. Using the formulas in (2), old objective minus the target objective becomes

    (lambda+1)(uw-g)+(lambda w-g)x+(lambda u-g)y
                  +lambda xy+D_a+D_b-D_r.                    (4)

For r>=5, (3) and lambda>=r make this strictly positive. For r<=4, lambda>=max(u,w) since a,b<=r-1, so it is nonnegative, and if lambda>theta it is strict for x+y>0. When x=y=0, combining two small stars is literally the same star. Thus the claimed equality cases hold.

### 3.2 A nonterminal top 2-connected block

Let the root be in a single block B of order m=s+t+1>=3, with t>=1 child cut vertices and s other noncut vertices. Child i has mass a_i>=1 and marked cut count x_i+1. Write p=s+t, A=sum a_i, r=s+A, k=1+t+sum x_i. The block coefficients from (1), with root also specified, give for the polynomial in d_i=R_i-1: constant at least 1+T_p+m, singleton coefficient at least p+m, all higher at least m+1. Induction gives d_i>=x_i+u_{a_i}. At x=0, using u_r<=T_r+r+1 and u_a>=T_a>=a, the excess e=R-(1+t)-u_r is bounded by

    e >= st+T_t+(s+2t-1)A >= (t+1)((r+1)/2+1/r).              (5)

For the first inequality expand T_r=T_s+sum T_{a_i}+s A+sum_{i<j}a_i a_j and bound the pair coefficients by 1. For the second, if t>=2 then t and s+2t-1 are >=(t+1)/2, and T_t >=(t+1)(1/2+1/r) as r>=2. If t=1, s>=1, the first bound equals (s+1)(a_1+1)=r+1+s a_1>=r+1+2/r. Every linear increment in x_i has coefficient at least p+m>1, while target k increases by one, and mixed coefficients are nonnegative. This proves R>=R_*.

For the joint inequality, the effective multiplier of a child is at least (m+1)lambda, because the rooted block count includes the m spanning trees and the full block. Its remaining term (unrooted derivative minus one) is nonnegative. The multiplier strictly exceeds the child's theta: for r=2, lambda>=1 and child mass1; for r=3,4 this follows from smaller mass; for r>=5 use m+1>=4 and theta_child<=max(7,r-1). Normalize all children by induction.

Subtract F_*+lambda R_* from the resulting objective. Off-root count of child i is T_{x_i}+x_i u_{a_i}+D_{a_i}. Cancellation of pure T_{x_i} makes the difference multilinear in x. All mixed coefficients of degree>=2 are nonnegative: the subtraction from T_k is exactly one for every pair, while the connected spanning block has at least one subgraph including any pair and all other contributions are nonnegative. For the linear coefficient in x_i, the unrooted derivative is >=1+T_p+m>=t+1. The rooted derivative is >=(m+1+s)prod_{j!=i}(1+u_{a_j}) by including full-block spanning subgraphs and the s ways of deleting a nonmarked vertex. Since 1+u_a>=1+a, this is >=2(r-a_i)+3. Consequently the coefficient is at least

    lambda(2(r-a_i)+2)+u_{a_i}-u_r >=0.

For r>=3, lambda>=r and u_r-u_{a_i}<=T_r-T_{a_i}+r+1<=r(r-a_i)+r+1, giving the inequality (r-a_i>=1). For r=2, a_i=1, u_r-u_{a_i}=2 and lambda>=1.

The constant term at x=0 is strictly positive. Put k0=t+1. The graph contains a cycle, so F>T_{k0+r}, while

    F_*-T_{k0+r}=k0(u_r-r)+D_r-T_r <= k0(T_r+1).

For r>=3, multiplying (5) by lambda>=r covers this gap. At r=2 the exact target gap is k0-1 and lambda>=1, while (5) gives e>=2k0. Thus the constant is strictly positive, completing the induction. All bounds hold for real lambda, with integer graph parameters.

## 4. Global reduction via the weighted block-cut tree

Take a global minimizer G with c>=1. In its block-cut incidence tree give each block weight equal to its number of noncut vertices of G, and each cut node weight zero. Total weight r. Choose a weighted centroid, so every component of its deletion has weight at most r/2. For a piece H attached to a complement K at cut y, with noncut masses a,b summing to r, the varying contribution to F(G) is

    F(H)+(F_y(K)-1) F_y(H).

If a<=b then the multiplier >=u_b>=u_a>theta_a. Thus every branch at a cut centroid or every arm of a block centroid is already its canonical rooted chain, by strictness of (2). The cut count is preserved by every such replacement, since only the shared root's cut status changes upon gluing and it is a cut before and after.

### 4.1 Central block B with t>=3 cuts

Write s noncuts, m=s+t, arms of masses a_i>=1 and marked cut counts x_i+1. Then c=t+sum x_i, r=s+sum a_i, d_i=x_i+u_{a_i}. Applying (2) to the complement at cut i, with multiplier d_i, would be strictly improving whenever d_i>=theta_{r-a_i}, because the complement has the root in a single nonterminal 2-connected block. Hence, putting R_i=r-a_i,

    d_i<theta_{R_i} for every i.                               (6)

It follows that 2a_i<=R_i: R_i>=2, the case R_i=2 is impossible (theta=1), R_i=3 implies a_i=1, R_i=4 implies a_i<=2, and for R_i>=5 use u_{a_i}>=T_{a_i}>=2a_i-1. From (1) the global count has the lower bound

    L=sum_i[T_{x_i}+x_i u_{a_i}+D_{a_i}]
        +1+2T_{m-1}+m
        +sum_{empty != S subseteq [t]} (C_{|S|}(m)+m) prod_{i in S}(x_i+u_{a_i}).

Compare to the single-leaf canonical chain E(c,r,1), which is

    E_1=T_c+c+1+(c+1)u_{r-1}+D_{r-1}.

Again L-E_1 is multilinear in the x's, with nonnegative mixed coefficients of degree>=2. For the linear coefficient at x=0, use the proved coefficient estimate (11) in the induced manuscript: for p=t-1>=2 and M=m-1, with R=M+sum_{j!=i}(a_j-1)=R_i,

    sum_{J subseteq [t]-{i}} C_{1+|J|}(m) prod_{j in J} T_{a_j}
        >= R^2+t+1.

This estimate uses only (1)'s induced st-order bound and coefficientwise expansion of a_j=1+b_j; see Section 4 of that manuscript for its elementary proof. Since u_a>=T_a and each coefficient now has the extra m, the central derivative is at least R^2+t+1+m prod_{j!=i}(1+u_{a_j}). The linear coefficient is thus at least

    R^2+u_{a_i}-u_{r-1}+m prod_{j!=i}(1+u_{a_j}).

Use u_{r-1}<=T_{r-1}+r and T_{r-1}-T_{a_i}<=R(R-1), since 2a_i<=R. Also m prod_{j!=i}(1+u_{a_j})>=R, by m=s+t and product>=1+sum_{j!=i}a_j. Therefore this coefficient is >=2R-r=R-a_i>0.

For the constant term at x=0, the corresponding induced lower bound exceeds the induced single-leaf chain by at least 1 for **all** a_i>=1 (constant-term proof in Section 4 of the induced manuscript, independent of its own restriction on d_i). Our lower bound is at least the induced lower bound plus m prod_i(1+T_{a_i})-6t: each off-decoration deficit relative to T_a-[a=2] is at most 6, and root weights only increase. With a_i=1+b_i, 1+T_{a_i}>=2(1+b_i); hence m prod_i(1+T_{a_i})>=2^t m(1+sum b_i)>=2^t r. The target E_1 increases relative to the induced single-leaf chain by at most (t+1)r, since u_{r-1}-T_{r-1}<=r and D_{r-1}<=T_{r-1}-[r-1=2]. For r>=6 the difference is at least

    1+(2^t-t-1)r-6t>0

(t=3 gives >=7, and it increases with t). For r<=5, condition (6) forces all a_i=1, since a_i>=2 gives R_i<=3 and u_{a_i}>=3>=theta_{R_i}; there is then no off-decoration deficit and 2^t>t+1. So the constant is strictly positive in every feasible case. This gives L>E_1, contradiction. No such block can be central.

### 4.2 Central block with two cuts

A bridge already gives the desired chain. Otherwise s>=1 noncut vertices and m=s+2. The canonical arms have smaller mass a<=b, rooted counts U=l+u_a and V>=1+u_b, with l>=1 left cuts. Replace the block by the bridge and add all s vertices to the smaller terminal decoration. The old surplus over the bridge baseline, from the induced manuscript Section 5 plus the m extra spanning trees, is at least

    S + mUV,   S=T_s(1+UV)+s(U+V)-ij U(V-1),

where i+j=s are the gaps in the st-order rooted at one cut. The derivation counts subgraphs containing neither, exactly one, or both cuts; the m extra spanning trees contribute mUV.

Let h=T_a, l0=U-h>=l; U,V>=h+1. The algebra of induced inequality (12), with l0 replacing l and with no size-two correction, proves strictly

    S>(l0+V+1)(T_s+as)>=(l+V+1)(T_s+as).

Indeed the difference is
[(T_s-ij)(U-1)-ij](V-1)+(h-1)(T_s+as)-s(a-1)(U+V).
For a=1, T_s-2ij>=ceil(s/2)>0. For a>=2, use T_s-ij>=s, T_s-2ij>=0, h>=a+1, to bound it below by s[UV-aU-(a+1)V+2+(h-1)(a+1)]>=4s.

The actual increase in the non-induced chain baseline is (l+V)(u_{a+s}-u_a)+D_{a+s}-D_a. From the definitions,

    u_{a+s}-u_a <= T_s+as+s+delta_a,
    D_{a+s}-D_a <= T_s+as+(T_a-D_a),

where delta_a=2,3,3,0 for a=1,2,3,>=4 respectively. These follow immediately for a+s>=5 by substituting the polynomial expression, and by the six cases a+s<=4 otherwise. It suffices that

    (s+2) UV >= (s+delta_a)(l+V)+(T_a-D_a).

For a=1, l+V=U+V-1<=UV and T_a-D_a=0. For a=2,3, U,V>=4, l+V<=U+V-1, T_a-D_a<=3; the difference of the first two terms is at least 16(s+2)-7(s+3)=9s+11>3, by monotonicity separately in U,V>=4. For a>=4, U,V>=16, delta_a=0, l+V<=UV, and 2UV>6>=T_a-D_a. Thus replacement strictly improves F, preserving n,c. A block with a single cut is handled by terminal normalization (1); its attached arm is already canonical. The c=0 case is (1).

## 5. Cut centroid and equality

A cut centroid has only canonical branches. Call a branch internal if its marked cut count is >=2. If three internal branches exist, the strict grafting argument in Section 6 of the induced manuscript applies to connected edge-subgraphs as well: choose two branches P,Q with F_v(P)<=F_v(Q), third branch H to move, and far-end cut w of P. Put p=F_v(P-w), q=F_w(P-v), t'=F_{vw}(P). The same injection q<=t'p takes a subgraph containing w but not v and adds the edges of a chosen shortest path from v up to first contact. The two recorded subgraphs are the enlarged connected subgraph and the path prefix before contact; deleting the prefix vertices recovers the original edge-subgraph. The exterior root multiplier M>=F_v(Q)>t' gives F_v(G-H)-F_w(G-H)=Mp-q>0. Reattach H at w; both cuts remain, total strictly falls. Contradiction.

Merge terminal decorations of masses a,b at the same cut, leaving an exterior rooted multiplier M>=2. Old minus new is M(uw-g)+D_a+D_b-D_{a+b}. For a+b<=4 the graphs are identical stars; for a+b>=5 this is strictly positive by (3). For c>=2, the presence of an internal branch ensures an exterior and the cut persists. Thus terminal decorations can be combined into one. With one internal branch the result is a chain. With two internal branches there can be no decoration at the interior joining cut: choose the smaller endpoint mass a, let b be the interior decoration mass, d>=1 the bridge distance from the smaller endpoint to that cut, R the rooted count of the opposite arm including the joining cut but excluding the interior decoration. Then R>=u_a+2. Moving the mass b to the smaller endpoint changes old minus new by exactly

    d[(R-1)u_b-g]+R(uw-g)+D_a+D_b-D_{a+b}.

This follows by classifying path intervals meeting the two attachment vertices as neither, one, or both, and multiplying their rooted counts. Since uw-g>=0, the first term is at least d u_b>0. The remaining terms are nonnegative by (3), including the exact small-star case. Hence strict improvement, contradiction.

For c=1 all blocks meet the sole cut. Normalize terminal blocks, then if there are at least three decoration groups merge two; if their mass sum<=4 this is just regrouping the same leaves, otherwise strict improvement with the other group as exterior. We obtain two positive masses, or a star that is equivalent to such a split (a single cyclic decoration cannot have a cut). This proves the necessary structure at c=1. For c>=2 the preceding strict reductions leave exactly the stated chains. Counting intervals intersecting the cut path gives E(c,r,a); at c=1 the formula with T_{-1}=0 is the gluing product plus off counts. Every canonical chain with minimum E is therefore globally minimizing. This finishes the proof.

## 6. Exact diagnostics and review

The script noninduced_exact_agent22.py uses the exact recurrence for the number f(S) of connected spanning edge-subgraphs of G[S]:

    f(S)=2^{e(S)}-sum_{proper T subset S containing min S} f(T) 2^{e(S-T)}.

This partitions every edge-subgraph by the component of its least vertex. Thus atlas tests count non-induced objects rather than accidentally induced vertex sets. It checks all 995 connected atlas graphs on orders 2--7, 6780 root instances at lambda=theta and rooted equality at theta+1, 15 global equality graphs, 100000 random rooted cacti (97791 positive-cut global comparisons), 14780 random admissible central tuples (min gap 273), 27608 small central box vertices (min gap 39). All PASS. A finite search of E finds n=71,c=57 as the first forced double-cycle minimum (7109, split 7+7). The tests are independent checks, not premises of the theorem.

**Review scope:** Sections 3--5, especially the new rooted multipliers, coefficientwise cancellation and strictness, the explicit six-pair check, and the reuse of the induced st-order and coefficient estimate. The exact v1 open problem was recovered but the September 2026 revised full text and wider priority remain outstanding. This candidate is separate from the induced and unicyclic-induced objectives; no increment to verified count until reviews and novelty gate.
