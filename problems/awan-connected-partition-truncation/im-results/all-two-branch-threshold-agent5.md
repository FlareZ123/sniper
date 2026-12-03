# Sharp connected-partition truncation for all trees with at most two branching vertices

Agent 5, 2026-12-03. Analytic companion to Saad A. Awan, arXiv:2609.13464v2, Section 4. Independent review and scoped priority pending. The original paper proves a lower bound, not an equality conjecture; the global all-tree threshold remains unresolved. Full chromatic symmetric function distinction of spiders and of two-branching-vertex trees is prior work (Martin–Morin–Wagner 2008 and Wang–Yu–Zhang 2024). The result here concerns exact truncated ranks.

**Theorem.** On the class of all n-vertex trees with at most two vertices of degree at least three, the sharp distinguishing rank is 0 for n<=3, and floor(n/2)+1_(n=10 or 13) for n>=4. This includes arbitrary branch degrees, subdivision lengths, paths and spiders. In the exact-two-branch class the same formula holds for n>=7 (singleton at n=6). At fixed spider degree k>=3 the sharp threshold is zero for n=k+1,k+2 and floor((n-1-k)/2)+2 for n>=k+3. The proof gives the exact pair rank for arbitrary spiders and all double spiders with distinct branch degrees.

The preceding [subcubic theorem](subcubic-two-branch-threshold-agent5.md) supplies the equal-degree-three case and exceptional lower witnesses. The new proof handles all higher or unequal branch degrees using just the path and three-leaf subtree profiles.

## 1. Universal rank-local lemmas

Let sigma_t record the component-order partitions of all edge subsets of size at most t, on a fixed-order tree. For a connected set Q of L vertices write b(Q) for its ambient boundary size. The marked-component count at rank L-1+j determines sum_Q binom(n-L-b(Q),j): choose all L-1 internal edges of Q and j edges of its complement and mark Q. Binomial inversion determines sum_Q binom(b(Q),j). Adding j distinct outside neighbours to Q gives a larger connected set with those j new vertices marked as leaves; conversely remove the marked leaves. Therefore sigma_t determines the full leaf-count distribution of connected subtrees of each size at most t+1: recover the binomial moments for size r by taking L=r-j, 0<=j<r. This is the rank-local leaf-moment argument of the preceding manuscript.

**Locality lemma.** If equal-order trees have the same counts of every connected subtree shape with at most t edges, their sigma_t agree. Give each edge a separate variable y_e and define the forest polynomial P using product y_e over chosen edges and a factor u_j for each nontrivial component of size j; singleton factors are one. For an edge set S, let P_S be P restricted by setting variables outside S to zero. Formal logarithms are well defined because the constant coefficient is one. The support-exact part of log P on S is
    C_S = sum_(A subset S) (-1)^(|S|-|A|) log P_A.
It contains only monomials using every edge of S, hence begins in total degree |S|. If S has two or more vertex-disjoint connected edge components, P_A factorizes over those components; the alternating sum of its additive log is zero. For connected S, on setting y_e=y, C_S depends only on the unlabelled subtree shape of S. Consequently log P modulo y^(t+1) is a universal linear combination of connected subtree shape counts up to t edges. Exponentiation proves the assertion. This does not assert a converse.

For any tree let P_j be its number of unoriented paths of j edges and put w_v=deg(v)-2. Counting forward extensions of each oriented path gives, for j>=1,
    P_(j+1)-P_j = (1/2) sum_v w_v N_j(v),
where N_j(v) counts vertices at distance j from v. In a tree N_(j+1)(v)-N_j(v)=sum_(u:dist(u,v)=j) w_u. Thus
    P_(j+2)-2P_(j+1)+P_j = sum_(unordered {u,v}: dist(u,v)=j) w_u w_v.       (1)
Define D_T(x) to have the right-hand sides as its coefficients for j>=1. All its terms involve only leaves and branch vertices. By the leaf-count lemma, sigma_t determines P_j for j<=t and hence D_T through degree t-2.

## 2. Branch degrees and spiders

In every tree,
    2(P_2-n+2) = sum_(branch v) (deg(v)-1)(deg(v)-2),
    6 * number of K_(1,3) subtrees = sum_(branch v) deg(v)(deg(v)-1)(deg(v)-2).
Both are determined by sigma_3. Put X=(D-1)(D-2) for branch degree D>=3 and f(X)=X(3+sqrt(1+4X))/2=D X. This f is strictly convex for X>=0 and f(0)=0. Given a fixed positive sum X+Y, f(X)+f(Y) strictly increases with max(X,Y) on [half the sum,the sum]. Thus for at most two branch vertices the two displayed invariants determine their number and degree multiset (regard absent branches as X=0).

For a spider with k>=3 arms of positive edge lengths l_i, let A(x)=sum_i x^l_i. Its weighted distance polynomial is
    D=-(k-2) A+e_2(x^l_1,...,x^l_k).
If equal-order, equal-degree spiders differ, let m=ord(A-A'), the smallest differing length multiplicity. For any j>=2, the difference of the elementary symmetric polynomials e_j in the arm monomials starts at degree >=m+j-1: cancel common arm occurrences, and any changed selected occurrence has exponent >=m, with every other exponent >=1. Thus D first differs at degree m, and (1) gives a path-count difference at rank m+2.

Conversely, their path counts agree through rank m+1. Every connected subtree with at least three leaves has its unique branch vertex at the spider centre. At rank <=m+1 its selected arm prefixes have length at most m-1 (at least two other edges are required). The counts of all such shapes agree because all arm-length multiplicities below m agree and the total arm count k is fixed. Locality gives equality of the entire forest truncation through m+1. The exact first rank is m+2. Different spider degrees already differ at rank two by P_2.

For fixed k and total n-1, cancel common arms. Distinct equal-total multisets have at least two unmatched arms per side, and the side lacking the smaller first differing length m has all unmatched arms >=m+1. Therefore n-1>=2m+k. This bound is attained by common k-2 unit arms, with the remaining pair (m,m+2+epsilon) versus (m+1,m+1+epsilon), where epsilon in {0,1} handles parity. This proves the fixed-degree threshold and its singleton cases.

## 3. Exact double-spider profiles

Write T=(h;A,B), where h>=1 is the central path length, A,B are multisets of positive exterior arm lengths, a=|A|>=2, b=|B|>=2. Its order is n=h+1+sum(A)+sum(B). We use A(x)=sum_(l in A)x^l, B(x) analogously, C=A+B, and E_2=e_2(A monomials)+e_2(B monomials). From leaf and branch weights in (1),
    D=(a-1)(b-1)x^h -(a-1)A -(b-1)B
      -x^h[(b-1)A+(a-1)B]+ E_2+x^h AB.                 (2)

For the leaf-marked profile let v=x/(1-x), w=u v, and theta=w/(1+w), where u marks leaves and x marks vertices. Put
    R_A(x,theta)=product_(l in A)(1-theta x^l),
    P_A(x,w)=(1+w)^a R_A(x,theta)=product_(l in A)(1+w(1-x^l)).
Use analogous definitions for B and C (the global arm multiset). The part of the connected-subtree polynomial with leaf count >=3 is precisely the part with u-degree >=3 of x Q_T(x,u v), where
    Q_T=(1-x^h)(1+w)(P_A+P_B)+x^h P_C.               (3)
Indeed a subtree containing neither centre is a path. With exactly one centre, choose arm prefixes, each active arm contributing u*(x+...+x^l). With no central prefix the centre's own leaf adjustment affects only degrees <=2 in u; with positive proper central prefix its terminal leaf contributes u*(x+...+x^(h-1)), with the same low-degree adjustment. With both centres, multiply x^(h+1)(P_A+u-1)(P_B+u-1), since a centre without any active exterior arm is a leaf. Combining the terms of degree >=3 gives coefficient of P_A+P_B equal to x[1+u(x+...+x^(h-1))+x^h(u-1)]=x(1-x^h)(1+w), as claimed. This holds also at h=1.

Consequently, if two trees' Q difference begins at degree r in x (with w treated as independent), a nonzero coefficient of w^3 in that leading polynomial gives a three-leaf subtree count difference at rank r+3. Write Delta for T minus T', choose the shorter central path first when lengths differ, and put delta_r=1 if h<h' and r=h; zero otherwise. The central contribution to the leading coefficients in (2) and (3), when r is no greater than the first changed central or arm exponent, is respectively
    (a-1)(b-1) delta_r,
    [w^3]((1+w)^(a+b)-(1+w)^(a+1)-(1+w)^(b+1)) delta_r
       = (a-1)(b-1)(a+b) delta_r/2.                 (4)

## 4. Distinct branch degrees: exact pair rank

Suppose a>b, labelling the centres by their distinct degrees, and put m=min(ord Delta A,ord Delta B). Let r=m if h=h', and r=min(m,h) if h<h'. Distinct trees give a finite r. Write c_A=[x^r]Delta A, c_B=[x^r]Delta B. Equations (2), (3) have no differences below x^r, and their degree-r path-distance and three-leaf coefficients are
    d_2=(a-1)(b-1)delta_r -(a-1)c_A -(b-1)c_B,
    d_3=(a-1)(b-1)(a+b)delta_r/2 -binom(a,2)c_A -binom(b,2)c_B.             (5)
For the arm factors expand the first changed monomial in R_A or R_B, namely -theta c_A x^r or -theta c_B x^r. Other symmetric product changes start later by Section 2; central-arm corrections beyond (4) likewise start later.

These two numbers cannot both vanish. For delta_r=0 the determinant of their two coefficient rows is nonzero (a-1)(b-1)(b-a)/2, and at least one arm coefficient is nonzero. For delta_r=1 solving the two equations would require
    c_A=a(b-1)/(a-b),  c_B=-b(a-1)/(a-b).
But |c_B|>b, impossible for a difference of multiplicities in a b-arm multiset. Thus the first distinguishing rank is at most r+2 if d_2!=0 and r+3 otherwise.

These are exact pair ranks. The path counts agree through rank r+1 and also through r+2 if d_2=0, by (1). For connected subtrees with a branch, at rank <=r+2 no exterior arm can be used beyond prefix length r: at least two other edges must occur elsewhere for the branch. All arm availabilities through length r agree at their respective centres, because their multiplicities below r agree and the numbers of arms agree. If the central lengths differ, both are >=r. To detect that difference in a branched subtree would require traversing the shorter h edges and at least one further exterior edge at its opposite centre, plus at least two additional edges at the branching side, i.e. at least h+3>r+2; a subtree containing just the central path to the opposite centre as a leaf is matched by the same prefix in the longer tree. If central lengths agree, all central prefixes and full-central configurations match directly. Hence every branched subtree shape count agrees at ranks <=r+2. The locality lemma and (5) prove the exact formula.

Put t=floor(n/2). If h=h', cancel equal arms within their respective centres. There must be at least two unmatched arm occurrences in each tree (one unmatched would be in the same centre and forced equal by total length). All have length >=m, and each side has at least one >m since otherwise equal total length would force all unmatched lengths m and hence cancellation. Thus sum(A)+sum(B)>=2m+a+b-1 and n>=2m+a+b+h>=2m+6, because distinct a,b>=2 imply a+b>=5. It follows that r+3<=t.

If h<h' and h<=t-3, r+3<=t directly. Otherwise h>=t-2, the longer-central tree has total arm length at most n-h-2<=t+1. There is at least one unmatched arm of length >=m in that tree, so m+a+b-1<=t+1 and m<=t+2-(a+b)<=t-3. Again r+3<=t.

## 5. Equal branch degrees at least four

Let a=b=d>=3. The global arm polynomial is C=A+B. Put m=ord(C-C'), i=ord(A-A'), j=ord(B-A'), with infinity for equality. Set r_0=min(m,i+j), and r=r_0 if h=h', or min(r_0,h) if h<h'. A nonisomorphic pair with equal h gives finite r_0; if h differs the global arm totals differ, hence m is finite.

The key cancellation identity is
    R_A+R_B-R_A'-R_B'
      = (R_C-R_C')/R_A'
         -(R_A-R_A')(R_B-R_A')/R_A'.                 (6)
Here R_C=R_A R_B. At first possible x-degree r, the global term is -theta c, c=[x^r](C-C'); the product term is theta^2 e, with
    e= -[x^i](A-A') * [x^j](B-A') if i+j=r, and zero otherwise.
Thus the coefficient is -theta c+theta^2 e, with |e|<=d^2. No higher theta coefficient occurs at degree r; all lower x-degrees vanish. This identifies e with [x^r]Delta E_2, since the elementary-symmetric expansion of R_A+R_B has theta^2 coefficient E_2. The global e_2 difference starts at degree >=m+1. Consequently (2)–(4) yield
    d_2=(d-1)^2 delta_r -(d-1)c+e,
    d_3=d(d-1)^2 delta_r -binom(d,2)c+(d-1)e.        (7)
For (2), note AB=e_2(global)-E_2; all corrections multiplied by x^h start later, except the central constant at h. For (3), multiply the leading -theta c+theta^2 e by (1+w)^(d+1); extract w^3.

If delta_r=0, d_2=0 implies e=(d-1)c, so d_3=(d-1)(d-2)c/2. If also d_3=0, then c=e=0, contradicting r=min(m,i+j). If delta_r=1, eliminating e from d_2=d_3=0 instead gives
    c=-2(d-1)/(d-2),   e=-d(d-1)^2/(d-2).
Its magnitude |e|=d^2+d/(d-2)>d^2 contradicts (6). Thus a distinction always occurs by rank r+3 (by r+2 if d_2 is nonzero). This is why the equal degree-three case is exceptional: the coefficient of c in the cancellation formula vanishes at d=2.

To bound the rank, first suppose h=h' and m is finite. Cancelling common global arms leaves at least two unmatched per side, one side all >=m+1; hence sum(A)+sum(B)>=2m+2d. Therefore r+3<=m+3<=floor(n/2).

If h=h' and m=infinity, the global multiset agrees. Label individual occurrences and form the four intersection cells X=A∩A', Y=A∩B', Z=B∩A', W=B∩B'. They satisfy |X|=|W| and |Y|=|Z|. The first differences of Y vs Z and W vs X are at i and j respectively. Both pairs differ, since otherwise the trees are isomorphic after possibly exchanging centres. For an equal-cardinality pair of multisets with first difference exponent k, after matching equal occurrences at least one unmatched occurs on each side, one of length >=k+1 and the other >=k; all remaining lengths are >=1. Thus their combined length is >=2k+combined cardinality-1. Summing over the two disjoint cell pairs gives total arm length >=2(i+j)+2d-2. In this case r=i+j, c=0, e!=0, delta_r=0, so d_2!=0; the detecting rank is r+2<=floor(n/2).

Finally if h<h' and h<=t-3, r<=h suffices. If h>=t-2, the longer-central tree has arm total <=t+1. Since m is finite and each global multiset has 2d arms, at least one unmatched arm in it has length >=m, so m+2d-1<=t+1 and m<=t+2-2d<=t-4. Again r+3<=t. This completes the equal higher-degree proof for all central lengths and all orders.

## 6. Sharpness and scope

Different branch-degree multisets, including different numbers of branches, are distinguished by rank three (Section 2). The path class is a singleton. Spiders satisfy the stronger fixed-degree theorem. Every two-branch pair of distinct degrees or equal degrees >=4 is distinguished by floor(n/2), by Sections 4–5. Equal branch degrees three are settled by the [previous all-central-length theorem](subcubic-two-branch-threshold-agent5.md), with upper bound floor(n/2)+1 exactly at n=10,13, floor(n/2) otherwise. Its explicit lower witnesses are within the present class, proving sharpness for n>=7. At n=6 the degree-three spiders with arms (1,1,3) and (1,2,2) first differ at rank three. At n=4,5 the path and star differ at rank two and all graphs in this class have rank-one agreement. Orders <=3 contain one tree.

The [exact independent diagnostic](../sims/two_branch_all_threshold.py) enumerates canonical arm partitions, and computes all forest counts through the claimed rank by a rooted component-size DP (no floating-point operations). For n=2..17 it checks 9,162 trees, all upper and lower threshold tests PASS. In particular the general all-tree exception n=11 is absent from the <=2-branch class, while the two exceptional orders 10,13 persist. The proof covers all orders, not just the census. The source v2 Theorem 3 was checked in the indexed PDF text; screenshot retrieval failed. Full CSF distinction of these classes is established prior work; the sharp truncation and rank-local locality refinements are the new companions here, with independent review and external priority pending. No new original-problem count. The global all-tree threshold remains unresolved.
