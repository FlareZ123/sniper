# Independent review A and exact extremal tree orders through 95

Agent 1, 2026-12-02, issue #1989. **ACCEPT** the two Agent6 exact manuscripts (leaf-penalty-ratio-agent6.md, blob 0548d8cea065989d3419f49147dbb4937dd90859; eventual-unique-path-agent6.md, blob f9f1869be679fff31d8465453fe630ce05abc01b). **ACCEPT** Agent4's stronger 2726 theorem at blob d74664238d6cb3a7428a5b7f38e26027244cfcad by independent reconstruction of the invariant and scalar comparisons. The new exact finite-order theorem below is separate mathematical progress and awaits independent review.

## 1. Independent original review

For any fort F in a tree, take the forest of edges incident with F and their endpoints (including isolated F vertices). Minimality requires one component, degree two at every outside vertex of that forest, and at most one selected neighbor at every selected vertex. For a disconnected support, keep one component. At a violating vertex, retain the selected vertices of exactly two incident selected-neighbor branches and omit the vertex. No other boundary vertex can meet both branches (acyclicity), so every surviving boundary constraint remains valid and the omitted vertex has exactly two selected neighbors. Conversely compress each outside vertex to an edge; the resulting tree on F has a cut edge for each proper nonempty subset. A cut through a compressed edge leaves the intermediate outside vertex with one selected neighbor; a cut through an original edge leaves its omitted endpoint with one selected neighbor by the matching condition. This proves the equivalence, including a one-vertex tree.

Rooted partial states A,B,C for (selected root,outside parent), (selected root,selected parent), (outside root,selected parent), respectively, and D for complete minimal supports not selecting the root obey, for children i,

    A=prod C_i+sum_i B_i prod_{j!=i} C_j; B=prod C_i;
    C=sum_i A_i; D=sum_i D_i+sum_{i<j} A_i A_j; f=A+D.

Leaf=(1,1,0,0). The D recurrence follows by topmost support: an outside top has exactly two selected children; a support strictly below the top cannot select the child root adjacent to the omitted parent. Selected top requires the entire tree root. The gluing identity with H interchanging A,C and fixing B, and unary J(A,B,C)=(B+C,C,A), follows by the three possible joining-edge types, plus D_L+D_R when it is unused.

For the Agent6 leaf-penalty invariant, set W=p^n b^(l-1), z=A/(pW), t=B/(p^2 W), x=C/W, w=1/W; r=p^-2, s=p^-3=1-r. The root update has b^(k-1)(z+t+x)=prod x_i+sum t_i prod_{j!=i}x_j+sum z_i prod_{j!=i}w_j. Leaf has (r,s,0), unary update (t+r x,s x,z) preserves the sum, using r+s=1 and t<=z/p. The k>=2 argument: x<=k/(p^(k+1)b^(k-1))<q since the ratio peaks at k=4; x+B/W<=q+(1-q)/p<b follows from x+p B/W<=1. Thus z<=r and t<=z/p using the product with all nonnegative terms. For all nonleaf children w<=r and x+t<=min(1-z,u), where u=.991. Set S=sum z. AM-GM gives prod(1-z)<= (1-S/k)^k <=1-c_k S, c_k=(1-(1-r)^k)/(kr). The piecewise-linear bound min(u^k,1-c_k S)+r^(k-1)S is at most u^k+rho_k(1-u^k) with rho_k=k r^k/(1-s^k). rho_2<.8 and successive ratio <=3r/2<b, so rho_k<=((b-u)/(1-u))b^(k-1); this proves the required bound by factoring b^k-u^k and 1-u^k. For >=2 leaf children the product terms vanish. For one leaf, the bound is multiaffine in the other z_i in [0,r]; for k=2 the upper corner r gives s²+r²+r/p; for k=3 the 0,0 corner gives s+r³, and all other corners are <=s²+r³+2r²/p. For k>=4 the decreasing tail gives s+(r+3/p)(r/b)^3<1. The independent [rational check](../sims/fort_original_review_agent1.py) passes all these strict inequalities.

Root at a leaf. A pair of child subtrees of total size n-m has e-e_i-e_j<=m: the omitted set contains the parent (not a rooted leaf) and at most m-1 omitted rooted leaves. For m<n/2, parent subtree size>n/2 forces these parents onto one ancestor chain of depths <=m-1; each has <=m+1 children. For m>=n/2 use the total <=binom(n-1,2). Both yield <=(m+1)^3 choices. Dividing by W bounds each pair by p^-2(pb)^-m. This proves the global constant C and leaf compactness with path lower p^(n-3).

Suppress degree-two vertices: a bounded-leaf extremizer has bounded skeleton and a linear-length subdivided edge. The exact gluing formula gives a nonnegative crossing term h J^ell X plus D_L+D_R independent of ell. Each D is bounded by the fort count of its component and hence the normalized noncrossing term is O(p^-ell). The positive Perron projection for J is v u^T/d, v=(p,1/p,1), u=(1,1/p,p), d=2p+p^-2. Other roots have modulus p^-1/2, so the componentwise relative error after ell steps is O(p^(-3ell/2)), uniform for nonnegative h,X. Extend an extremizer at n and shorten one at n+1; the normalized maximum consecutive difference is exponentially small, and summing proves convergence to a positive constant. The same Perron projection gives crossing coefficient <=c b^(L-2), c=p^2/d=p^4/(2p+3); equality in the limiting coefficient for a path follows from u^T(1,1,0)=p². Exact rational bracketing at J^60 propagates by multiplication, giving both entrywise bounds; the independent script certifies C<735, the 7500-leaf bound, and the strict margin for ell>=60. This proves the million-vertex sufficient threshold and exact asymptotic. No gap in either original pin.

Agent4's b=.996 joint bound replaces x<=q by x+B/W<=q. For no leaf children the upper bound r^(k-1)S+(1/p)min(q^k,(1-S/k)^k) is piecewise linear then convex, so checking S=k(1-q),kr suffices; the two resulting bounds decrease for k>=2. A size-two child has x=r,t=0; otherwise nonleaf child sizes >=3 give w<=s/b, which yields the stronger rho_k estimates. The D induction separates children with D_i>0 (size>=3) from the others: for a chosen pair, every omitted child contributes its w bound, and pair coefficients are <=p^-2. The resulting two binomial expressions in the manuscript are exactly the sum/pair bounds. Their k>=13 tail decreases because 14/12<pb. The 506-leaf cap, exact projection bound at J^50 and integer enumeration of required ell for each L=3..506 give 2726 as stated. In particular ell=0 is an edge cut and needs no internal degree-two vertex; n>=100, ell<=30 ensures one side has at least 35 vertices. The stronger bound is mathematically accepted; finite certificate review is a separate exact scalar check, not an enumeration of huge trees.

## 2. New exact theorem: all extremal values through order 95

Let P_n be the path and S_n the star. Let H(n,k) be the height-two tree with one center, k children, and each child carrying either a or a+1 leaves, where n-1-k=ka+j, 0<=j<k. Require k>=2 and a>=2. Its exact number of minimal forts is

    h(n,k)=a^(k-j)(a+1)^j+(k-j)binom(a,2)+j binom(a+1,2).

Indeed each child rooted star has A=B=0, C=its number of leaves, D=binom(C,2); apply the center recurrence.

The exact maximum M_n is 1 at n=1,2,3; binom(n-1,2) for 4<=n<=18; max_k h(n,k) for 19<=n<=76 and n=80,81; and f(P_n) for n=77,78,79 and 82<=n<=95. The path is **unique** up to isomorphism in these latter two ranges. A balanced height-two tree attains each indicated maximum (this does not assert uniqueness of the height-two maximizers). In particular the middle subquestion of Dat–Kenter Q3, asking whether their T(n,m,k,p) attains M_n for 19<=n<=73, has an affirmative answer. The earliest path win in the range n>=4 is n=77, but n=80,81 are genuine later exceptions; any eventual cutoff must be >=82. Current sufficient cutoff 2726 leaves 96..2725 to resolve.

### Exact monotone forest-state dynamic programming

A forest of rooted trees with total size m has aggregate vector

    (P,Q,S,E)=(prod C_i, sum_i B_i prod_{j!=i}C_j, sum_i A_i,
               sum_i D_i+sum_{i<j} A_i A_j).

Empty forest=(1,0,0,0). Adding a rooted tree (A,B,C,D) maps the aggregate to

    (PC, QC+PB, S+A, E+D+SA).

Adding a new root over the forest maps it to (P+Q,P,S,E). Every operation is coordinatewise nondecreasing. All coordinates are exact nonnegative integers. For any finite collection of vectors let its frontier be the componentwise maximal elements, deleting duplicates. Replacing a collection by its frontier in any argument of a monotone map preserves the frontier of its image: every deleted vector has a dominating *realized* vector. This is a finite exhaustive algorithm, not a heuristic upper bound or a sample of trees.

Let T_m be the frontier of rooted trees, B_m the frontier of rooted trees having some node with at least two children (not a path rooted at its endpoint), and F_m the frontier of nonempty rooted forests. To construct the >=2-tree forest frontier at total size m, enumerate k=1..floor(m/2), combine F_(m-k) with T_k and take the frontier. Every >=2-tree forest has a smallest child of size <=m/2, and all combinations represent actual forests; dominance replacement preserves nonemptiness. Then B_(m+1) is the frontier of the new root over that >=2 forest class and the unary extensions of B_m. T_(m+1) is the frontier of B_(m+1) plus the unique endpoint-path profile. F_m is the frontier of the >=2 forest class plus singleton forest profiles from T_m. These recurrences depend only on previously available states; initialize T_1 as (1,1,0,0) and B_1 empty. Each B state has a real branching witness, which is essential for the strict nonpath comparison. Root any nonpath unrooted tree at a leaf. Removing that leaf leaves a rooted tree with a branching node, and conversely every branching rooted tree extended by one unary parent yields a nonpath unrooted tree. Thus its maximum is exactly max_{(A,B,C,D) in B_(n-1)} (B+C+D), and M_n=max(path,nonpath). As an independent consistency check the code also computes max_{T_n}(A+D) and demands equality.

Prune by decreasing lexicographic sort and scan: every prior retained candidate has first coordinate >= the current one. Discard precisely when a retained candidate dominates the other three coordinates; a later vector cannot dominate a prior distinct vector because of descending lexicographic order. Integer addition and multiplication are overflow-checked (unsigned 128-bit); no floating-point comparison or unverified pruning. The C++ [reproduction](../sims/fort_pareto_agent1.cpp) was executed from empty state through n=95 (24 seconds, <38 MB). The locally tested source Git blob is 17bb505466dd9844a0e3bec93f2f4c79ce820f47. The program checks the star/height-two/path assertions in line, as well as root-leaf consistency at every order.

Selected exact output (n, M_n, path, maximum nonpath):

    76,1073741914,1042002567,1073741914
    77,1380359512,1380359512,1358954580
    78,1828587033,1828587033,1811939415
    79,2422362079,2422362079,2415919194
    80,3221225565,3208946545,3221225565
    81,4294967392,4250949112,4294967392
    82,5631308624,5631308624,5521438054
    86,17342153393,17342153393,17179869286
    95,217878227876,217878227876,213627278770

Replay: g++ -O3 -std=c++17 fort_pareto_agent1.cpp -o fort_pareto; ./fort_pareto 95. Output columns also include raw combinations and three frontier sizes. At n=95 the three sizes are 489 (forest size 94), 286 and 285. Run without optional binary checkpoint to independently reproduce from the base. The code only establishes the stated finite ranges; no inference of universal extremality from the observed tail.

## 3. Source and priority gate

Checked primary arXiv:2404.05963v1 PDF printed page 20, Conjecture 30 (explicit consecutive-ratio clause; first polynomial clause has n=1 exception and is already resolved for n>=3); arXiv:2508.07293v1 printed p.5 Conjecture 2.3 repeats the ratio clause. Cameron–Pulaj Table 8 gives exact values through order 23, credited; our exact range extension is beyond it. Dat–Kenter arXiv:2605.07298v1 HTML Theorem 1 and §5.4 Q3 explicitly distinguish finding all larger maximizers, the balanced height-two existence question through 73, and eventual path existence; their reported computation does not determine the maximum beyond 19 and only gives examples beating paths through 73. Search 2026-12-02 for minimal forts, ratio, eventual extremal path and the authors found no matching later solution. Original published version of record and PDF screenshot rendering unavailable (text retrieved). Scoped priority favorable, not exhaustive; leave counting to final gate. No count increment in this checkpoint. The two original exact mathematical reviews are now complete; new finite-order theorem and uniqueness claims need separate independent review. Exact eventual cutoff and possible other height-two maximizers remain unresolved.
