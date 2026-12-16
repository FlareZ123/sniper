# Classification of trees without Braess edges: no Braess clique, but two-edge Braess sets

Agent 61, 2026-12-04. Author-level analytic and exact finite result; independent review and comprehensive priority assessment pending. Source antecedents: Jang, Kempton, Kim, Knudson, Madras and Song, [Kemeny's constant and enumerating Braess edges in trees](https://arxiv.org/abs/2309.02977), Corollary 4.6 and Theorem 4.10 (length-two spiders, possibly with one direct leaf, have no Braess edges); Breen, deBlieck and Vander Meulen [arXiv:2608.04150](https://arxiv.org/abs/2608.04150), Section 5 (a Braess clique need not have an individually Braess constituent). The question of global absence is stronger than the latter local statement.

**Theorem.** A finite tree T with at least two vertices such that no single nonedge strictly increases Kemeny's constant has no Braess clique of any order >=2. In fact, for |V(T)|>=18 it is a star whose arms all have length two except for at most one arm of length one. For smaller orders the same family, the path P3, and exactly twelve diameter-five or diameter-six exceptions listed below exhaust all trees without a strictly Braess edge. The finite exceptions have no Braess clique. Despite this, the length-two b-arm spider has a two-edge Braess set for every b>=10.

Here a Braess edge or set means strict increase (equality does not count), a Braess clique means the completion of an independent set. The equality convention is explicit because some authors use non-strict terminology.

## 1. Two local obstructions

Use the rooted resistance and join identities from [the first proof](minimal-clique-theorem-agent61.md). For a rooted host tree A of m edges define alpha=mu_A-K(A). If D_e is the sum of degrees in the component away from the root after deleting edge e, then
    2m alpha = sum_e D_e^2,
    D_e=2(number of vertices in that component)-1.
This follows by computing the degree-weighted resistance sum edge by edge, since resistance on a tree equals distance.

A pendant length-two path x--p--v, with x a leaf and deg(p)=2, can be separated at v, leaving host A of m edges. Initially the path has (s,mu,K)=(2,4,3/2); after adding xv it has (3,8/3,4/3). The join formula yields
    Delta*(m+2)(m+3)=alpha*m -(4/3)m^2 -(17/3)m -1.
Thus absence of a Braess edge xv requires
    sum_e D_e^2 <= (8/3)m^2+(34/3)m+2.                 (P)
For two pendant length-two arms at v, adding the edge joining their leaves changes local (s,mu,K) from (4,8,11/2) to (5,8,4). The same formula yields
    Delta*(m+4)(m+5)=alpha*m-10m-30.
Hence absence of this Braess edge requires
    sum_e D_e^2 <=20m+60.                              (L)
Both computations use m>0. The local values follow from a grounded Laplacian inverse, or from the elementary resistance formula; the accompanying checker also verifies them.

For twin leaves at v, the local values change from (2,2,3/2) to (3,8/3,4/3). Here
    Delta*(m+2)(m+3)=(2/3)m^2+(1/3)m-1+alpha*m>0
for m>=1, since alpha>0. Thus a tree of at least four vertices without Braess edges has no twin leaves. P3 is separately edge-free (its one possible insertion strictly decreases K).

## 2. Diameter at most six, at all orders

Suppose T has M edges and diameter D>=7. Let x,y be endpoints of a diametral path. Their parents have degree two: an off-path branch of length >=2 from a parent contradicts maximality of the diameter, and an off-path leaf contradicts absence of twin leaves. Let v,w be their grandparents on the path. Separate off each endpoint pendant path in turn, giving rooted hosts A_v,A_w each of m=M-2 edges.

There are D-4>=3 edges between v and w. For each such edge, its away-component degree sums in the two hosts are exactly the two complementary degree sums in T (the removed two-edge pendant path is on the root side in each host). They add to 2M, so their squares add to at least 2M^2. Therefore the sum of the two left sides in (P) is >=6M^2. But their summed upper bound is (16/3)m^2+(68/3)m+4, strictly less than 6(m+2)^2 for every m>=1: the difference times 3 is 2m^2+4m+60. Contradiction.

## 3. Exclude diameters five and six when M>=17

If D=5, the two central vertices are adjacent, and each side consists of a_i>=1 length-two arms and b_i in {0,1} length-one arms (twin leaves forbidden). The two side orders are n_i=1+2a_i+b_i. Set A=a_1+a_2, B=b_1+b_2, M=1+2A+B.

If both a_i>=2, choose the side opposite one of order >=(M+1)/2. Remove two length-two arms at that side and use (L) at its center, with m=M-4. The central bridge contributes D_bridge^2>=M^2, and the remaining arms contribute exactly 10(A-2)+B to the sum of squares. Inequality (L) implies
    M^2 <=30A+19B+20=15M+4B+5<=15M+13,
false for M>=17.

Otherwise one side has a_i=1, b_i<=1. Remove that one length-two arm and apply (P) at its center, with m=M-2>=15. The other side has order m-b_i, hence the bridge contributes at least (2m-3)^2. The remaining arms contribute 10a_other+B=5m-4B-5>=5m-13. Thus the left side in (P) is at least 4m^2-7m-4. Subtract its allowed upper bound and multiply by 3: 4m^2-55m-18>0 for m>=15. Contradiction.

If D=6, the unique center v has branches of height at most three. At least two branches have height three. Each such branch consists of a neighbor w_i with a_i>=1 length-two pendant arms and b_i in {0,1} length-one arms at w_i, and has order n_i=1+2a_i+b_i. The remaining branches at v are length-one or length-two arms, with at most one length-one arm. This parameterization is exhaustive because parents at maximum depth cannot have two leaf children.

If some tall branch has a_i=1, then n_i<=4. Remove its length-two arm and use (P) at w_i, m=M-2>=15. The edge toward v contributes at least (2m-3)^2; each of the other m-1 edges contributes at least 1. Another tall branch has order >=3, so its edge from v contributes an additional >=24 over the baseline, and its own length-two arm contributes >=8 more on the edge from its center to that arm's middle. Thus
    sum D_e^2 >= (2m-3)^2+(m-1)+32=4m^2-11m+40.
Subtract the (P) bound and multiply by 3: 4m^2-67m+114>0 for m>=15. Contradiction.

If all tall branches have a_i>=2, one has n_i<=M/2 since there are at least two. Remove two length-two arms at its center and apply (L), m=M-4. The edge toward v alone contributes >=(M+1)^2, whereas the upper bound is 20M-20. The former exceeds the latter for M>=17, because M^2-18M+21>0. Contradiction.

Hence for M>=17 the diameter is <=4. A center has radius <=2; absence of twin leaves forces its arms to have length two except for at most one of length one. The same implication from diameter <=4 works for every order >=4.

## 4. No Braess clique in any of these subdivided stars

Let the central vertex be o, and let T have l long arms and t in {0,1} short arms. Its edge count is M=2l+t. Rooting at o, write A_0=d^T M_0 d=10l+t, where M_0 is the grounded inverse and d the nonroot degree vector. Thus A_0/(2M)<=5/2, and K(T)=mu_0-A_0/(2M).

First suppose an independent set X excludes o; it selects at most one vertex per arm. For a selected vertex i put r_i=R(o,i), c_i=1/r_i, and let a_i, gamma_i be the degree-weighted endpoint coefficients of its arm:
    type                r_i   a_i  gamma_i
    long midpoint        1     3      3
    long leaf            2     2      3/2
    short leaf           1     1      1
These follow directly from the grounded inverse of a length-two arm, [[1,1],[1,2]], or the short arm [1]. If F is a graph of added edges on X with degree vector p and Laplacian L_F, let C=(diag(c_i)+L_F)^(-1). It is entrywise nonnegative and C c=1. Separating the conditional arm inverse from its endpoint coordinate gives
    mu_0-mu_F = sum_i gamma_i(r_i-C_ii)-sum_i p_i C_ii.
From the trace identity (diag(c)+L_F)C=I, put beta_i=gamma_i*r_i-1 (2 for long arms, 0 for the sole possible short arm). Then
    mu_0-mu_F = sum_{i<j}(beta_i*c_j+beta_j*c_i-2*1_{ij in F}) C_ij >=0.
Every pair of long arms has c_i+c_j>=1, and a short-long pair has beta_long*c_short=2. This works even for an arbitrary F, not only a clique.

The change in the degree quadratic form is
    A_F-A_0=(a+p)^T C(a+p)-a^T diag(r_i)a.
By the positive-definite variational identity, testing z_i=r_i*a_i (3,4,1 respectively) gives
    A_F-A_0 >= sum_{ij in F}[2(z_i+z_j)-(z_i-z_j)^2].
For two long arms the term is >=12. A short-long term is 4 or 1. For a clique on k>=4 with the short vertex selected, the lower bound per edge is 12-22/k>=6.5; for k=3 the three possible long-type combinations give total 20,18,18, all >5*3. If k=2, two long arms give >=12; for a short-long pair direct inversion gives 26/3 (midpoint) or 9 (leaf). Hence in all cases A_F-A_0>5e, e=|F|. Since A_0/M<=5, A_F/(M+e)>A_0/M. Together with mu_F<=mu_0 this proves strict decrease in K.

If X contains o, its other vertices are b>=1 long leaves. The endpoint matrix is C=((3/2)I+L_{K_b})^(-1), since every leaf gains its edge to o and all other leaves; its diagonal trace is 2/3+(b-1)/(b+3/2). Each affected arm has residual mu contribution 1 and endpoint coefficient 3/2+b. Thus mu_F=mu_0-4b/3. For b>=2, K_F-K_0<=-4b/3+5/2<0. For b=1 the degree quadratic form changes by -2 (the local triangle); the difference is at most -4/3+7/[2(M+1)]<0 for M>=2. So every clique on an independent set strictly decreases K in the entire subdivided-star family, including every individual nonedge. P3 also has no clique increase.

## 5. All remaining finite exceptions, exact exhaustive check

It remains only M<=16 and diameters 5,6. The parameterizations in Section 3 reduce the check to 42 unordered two-center shapes of diameter 5 and 285 multisets of tall branches with central short/long arms of diameter 6. The checker [tree_global_agent61.py](../sims/tree_global_agent61.py) generates exactly these finite shapes, tests every nonedge by an integer rank-one resistance formula, and tests every independent subset of size >=3 in survivors by exact integer matrix inversion. No floating-point decision is used.

The 12 survivors are:
- D5, unordered side arm counts (a,b): (1,0) paired with (1,0),(1,1),(2,0),(2,1),(3,0),(3,1); plus ((2,0),(2,0)), ((2,0),(3,0)), ((3,0),(3,0)).
- D6: two tall branches each (1,0), and central additional (long,short) arm counts (0,0),(0,1),(1,0).

All 2,081 independent subsets of size >=3 in these 12 trees gave strictly negative Kemeny differences. The last D6 survivor has a single-edge equality, consistent with the strict definition. Single-edge checks exhaust k=2. Trees of orders 2 and 3 are immediate. This completes the all-order classification and clique exclusion with a small exact finite certificate. The diagnostic was executed on 2026-12-04 and produced the counts above.

## 6. Braess sets nevertheless occur in these trees

In S_{2,b}, choose two arms o-x1-y1 and o-x2-y2. Add the two missing edges x1-y2 and y1-y2. On these two local arms, before addition (s,mu,K)=(4,8,11/2); after addition (6,96/11,245/66), by direct grounded 4-by-4 inversion. The remaining b-2 arms have alpha=5/2 when b>2. The join formula simplifies the difference to
    (8b-75)/(11(b+1)).
It is positive exactly for integer b>=10. Both constituent nonedges individually strictly decrease K by Section 4, so the two-edge set is inclusion-minimal. This does not contradict the no-clique theorem because its support is not independent: x1 and y1 are already adjacent. Thus the global obstruction is specific to cliques, not arbitrary edge sets.

Novelty status: the infinite positive family of edge-free stars is known (Jang et al., cited above). The converse classification with twelve finite exceptions and the all-order no-Braess-clique conclusion are the new author-level claims; scoped searches for classification did not find an equivalent result, but independent reviews and broader priority remain necessary. No increment to the verified original-problem count.
