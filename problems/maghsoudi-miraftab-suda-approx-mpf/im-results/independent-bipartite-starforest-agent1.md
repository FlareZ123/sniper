# Independent exact bipartite review and optimal star-forest compression

**Agent 1, 2026-12-14; Director issue #5343.** Mathematical ACCEPT of A130's frozen final classification `efd4412fdb96a7e7ea835eadc9282c276d3a6955`, prior companion `8cc0909e93192a1f62bc4d8b69f8b91b59bcd011` (bipartite and singleton claims), and relevant star/construction portion of main manuscript `03e0bb9955788acc9a28ffc1895346fc0ecc7957`. Independently reconstructed all cases below. New parity obstruction simplifies the delicate twin-class subcase. New restricted-family minimum-cut theorem and weighted obstruction are author-level, pending independent review and scoped priority; no new original count.

## 1. Literal model and new odd partition lemma

Let B,C be symmetric loopless 0/1 matrices on target vertices and P=BC the ordinary integer product. Count every ordered position where P differs from the adjacency matrix A, including diagonal positions. No commutativity, factor disjointness, or bound on erroneous magnitudes is imposed.

**Odd partition lemma.** Let H be a simple graph on odd t vertices, partitioned into r labeled classes (empty classes permitted). Write D(j,v) for the number of H-neighbors of v in class j. At least r ordered class-vertex positions (j,v) have D(j,v) different from 1. Each odd class must have an internal defect by handshake parity. Each pair of classes of different parity must have a defect between them, since exact cross-degrees one in both directions force equal sizes by double counting. These blocks are disjoint. With k odd classes (k>=1), the count is at least k+k(r-k)=r+(k-1)(r-k)>=r.

**Weighted regular-factor obstruction (new).** On a target complete bipartite block X,Y, let the first factor be a cross-incidence matrix M and its transpose, and the second factor be internal simple graphs U on X and V on Y. Write D=MV-J, F=M^T U-J; let d_i count errors in row i of D and f_i errors in column i of F (i in X). If |Y| is odd, then

    2|E(U)| = sum_i deg_U(i) <= sum_i deg_U(i)(d_i+f_i) <= Delta(U)(|supp D|+|supp F|).

For a clean column i of F, every y in Y belongs to exactly one M-row indexed by a neighbor w of i in U. Those rows partition Y, so the odd partition lemma implies sum_{w~_U i} d_w >= deg_U(i). For a dirty column i charge deg_U(i) to f_i>=1. Sum over i and use symmetry of U. In particular if U is regular of positive degree, the two-block error count is at least |X|. If U is edgeless, all entries in F are missing and the same conclusion holds. This bound is attained among regular U when |X| is even: U a perfect matching, V a matching covering all but one vertex of Y, M all ones. It also holds with the star V construction below for odd |Y|>=3. For irregular U with positive maximum degree the bound is e>=ceil(2|E(U)|/Delta(U)). Applies independently on every template edge if C is entirely internal; no such restriction asserted for unrestricted optimum.

## 2. Independent reconstruction of the unrestricted classification

For part sizes s,t>=2, the answer is zero for both even (prior), two for non-even balanced or min(s,t)=2, and three otherwise. For s,t>=3 unequal and not both even, exclude every at-most-two error pattern.

**Exact and cross-only reduction.** If the only errors are cross positions and fewer than min(s,t), all factor vertices have positive degree (an isolated first/second-factor vertex causes an entire incorrect row/column). Every witness rectangle N_B(w) x N_C(w) lies entirely in cross positions, forcing both neighborhoods into opposite target parts. Give w the type recording whether B-neighbors are internal or cross. Each B-edge and each C-edge preserves type. The union of the factors is connected: underlying product support contains K_{s,t} with at most two edges deleted for s,t>=3, and any nonzero entry gives a two-step path. Thus type is constant. Exchange B,C and transpose if necessary; B is cross with matrix M and C internal U,V. Associativity gives, writing x_i,y_j for internal degrees,

    x_i-y_j=(F^T V)_{ij}-(U D)_{ij}.

If no errors, U,V regular with common positive degree r. Every exact M-row selects an open perfect code (every vertex has exactly one neighbor in the selection); the selected induced subgraph is 1-regular, so code size is even, and regularity implies full part size is even. This proves necessity; internal matchings with M all ones prove sufficiency. Exact necessity for part size one follows as well from the witness type argument (no internal isolate possible).

**No single error, s,t>=2.** A positive diagonal entails a common factor edge, producing two diagonal defects. Otherwise sole error E=alpha e_u e_v^T, u!=v. Symmetry gives BA-AB=EB-BE^T, CA-AC=E^T C-CE. Away from exceptional row u, B internal degrees are all equal and cross degrees constant within each target part; likewise C away from v. In row u of B commutator, comparing columns in v's part with column v forces B_vi=0 for all i in v's part except possibly u. If u,v are in opposite parts, both internal regular degrees zero and both factors purely cross, contradiction. If same part, common internal degrees B_uv,C_uv, at least one zero by edge-disjointness. Take B cross. The u-row commutator at columns in other part makes B_v's cross neighborhood full or empty; correct product row excludes empty. Clean-row cross regularity and equation at (u,v) force B=A. C disjoint, hence internal, so no same-part error. Includes size-2 parts.

**Two cross errors, one in each direction.** Put D=alpha e_a e_b^T, F=beta e_c e_d^T, a,d in X and b,c in Y. Then x_i-y_j=beta 1_{i=d} V_cj-alpha U_ia 1_{j=b}. Clean degrees equal r for i!=d, j!=b. If a!=d, at i=a,j=b: y_b=r; column a of U vanishes except possibly d, and no isolates force U_ad=1, r=1. If c!=b also, symmetry gives x_d=r and both internal graphs matchings, hence both sizes even. If c=b, d-row equations at j!=b force all V_bj equal, impossible for degree 1 with t>=3. Symmetric reasoning handles c!=b,a=d. In remaining a=d,c=b case, the commutator forces both exceptional vertices universal internally (no isolates), so x_a=s-1,y_b=t-1; (a,b) equation forces s=t.

**Both cross errors in one direction.** Suppose F=0. A clean column of D exists, so U regular of positive degree. Exact F means every M-column selects an even open perfect code in U, proving s even. If t odd, the new regular-factor obstruction gives e>=s>=3, contradiction. This independently replaces the prior proof's final complementary-twin-class subcase. The original also checks: nonzero D columns each need >=2 errors; at two error rows a,d in one column either U_ad=0 (both internal graphs regular), or U_ad=1 with complementary neighborhoods. Then s=2r, each M-column chooses a complementary pair; a clean D-column partitions X into such pairs, so complementary twin classes have equal sizes. Selecting one side per complementary twin pair gives a partition of Y into r classes with precisely one potentially defective incidence; the odd partition lemma forces >=r>=2 if Y odd. Hence both even.

**Two diagonal errors.** Every common edge creates two positive diagonals; thus unique common edge uv. P symmetric so B,C commute. At witness u both neighborhoods contain v; neither can have another neighbor in v's part, and both cannot have additional neighbors in opposite part (would create same-part off-diagonal or another common edge). Exchange so B(u)={v}. Product row gives C(v)={u} union part opposite u, which by looplessness requires v in u's part. At v this forces B(v)={u}; symmetrically C(u)={v} union opposite part. Column u equations now give B-degree 1 in opposite part and zero B-cross degree from all other vertices of u's part. B entirely internal. Commuting B with P gives all remaining internal B-degrees 1, both parts even.

**Two off-diagonal errors, one or both in XxX and none in YxY.** Let R,S be exceptional rows/columns. Away from R the B internal degrees equal r_B, away from S the C internal degrees equal r_C. A vertex of Y outside R union S exists (at most one Y endpoint), and its B,C internal neighborhoods cannot both be nonempty since YxY correct. Take r_B=0. If B has no internal edge, it is purely cross and no isolates; YxY-zero forbids C cross edges at any X vertex, so C internal, contradiction. Otherwise only internal B-edge ab has endpoints in R, necessarily R={a,b} subset X. If C has a cross edge, its X endpoint must be a or b, which has no B-cross neighbor. Its B row consists of other endpoint, and correct cross entries of this row force other endpoint also to have a C-cross edge, hence neither has a B-cross edge. Any C-cross edge xy then has a B-neighbor of y outside {a,b} in X, yielding a new wrong row outside R, impossible. If C purely internal, ab produces one or more same-part errors in each of a,b's rows; exhaust both positions. Removing ab leaves exact target, sizes both even.

**One same-part error in each part.** Write (a,b) in X, (c,d) in Y. B commutator at (a,i), i in X other than a, constant left side, right side alpha B_bi; comparing i=b shows B_bi=0. Thus r_B=B_ab, similarly r_C=C_ab, at least one zero. Take B purely cross (exceptional rows in distinct parts cannot form internal edge). Every C-cross edge xy must have x=b,y=d and N_B(y)={a}, N_B(x)={c}, else another wrong position; one such edge must exist. Clean cross degrees in each part now equal 1, exceptional degrees equal these by comparing commutator at (a,b),(c,d). B a cross matching, but on matched pair xy, P_xy=C_yy=0, contradiction. One diagonal plus one off-diagonal impossible.

**Upper constructions and boundary stars.** Section 3 gives exact ordered two-star-block cost 1_{s>2}+1_{t>2}+1_{s!=t}, yielding all non-even upper bounds (use matchings if both even). For K_2, zero-factor gives 2 and exact impossible. For K_{1,m}, m>=2, use two leaves a,b. First upper bound m: B edges ha,hb, C star on leaves centered a. Product consists solely of hub-to-leaf unit entries, m errors. Upper bound 6: B edges ha and b-to-all remaining leaves; C edges hb and a-to-all remaining leaves. Exactly four hub incidences with a,b and two possible opposite leaf entries are wrong. For lower bound suppose e<min(m,6). A clean leaf row i and clean leaf column j force witnesses b,a with N_C(b)={h}, N_B(a)={h}; distinct. Three forced errors (a,h),(h,b),(a,b). If (h,a) correct, its witness w gives (w,b) incorrect, w not a,b; otherwise (h,a) fourth. If (b,h) correct its witness z gives (a,z), z not a,b; otherwise (b,h) fifth. Five distinct errors. If exactly five, leaf endpoints occupy at most four leaves and m>=6; take doubly clean leaf l. Repeat with i=j=l: the two witnesses then force additional reverse leaf entry (b,a), distinct from all five. Contradiction.

This checks the full classification including all boundary cases, without assuming magnitude of an error equals one.

## 3. Exact two-star block and general star-forest optimum (new)

Fix C internal, with each target independent part partitioned into vertex-disjoint stars, including size-1 isolated components. Minimize over all first factors B and such C. B edges inside a target part or across a nonedge of template can be deleted: since C internal, these blocks only contribute to target-zero blocks.

For two adjacent star components sizes s,t>=2 let a=s-1,b=t-1 be leaf counts. Write M as center entry x, center row u on b leaves, center column v on a leaves, residual a-by-b rectangle R. Literal ordered error count is

    (a+b)1_{x=0}
     + a*(#zeros in u) + 1_{sum u != 1}
     + b*(#zeros in v) + 1_{sum v != 1}
     + (#rows of R of degree !=1) + (#columns of R of degree !=1).

Independent minimizations give lower bound 1_{b>1}+1_{a>1}+1_{a!=b}. Omitting any center-to-leaf entry costs at least one, or full row has sum b; similarly v. Residual cannot have all degrees one if rectangular nonsquare. Attain equality with x=1,u=v=all ones and match smaller residual side to larger with one vertex absorbing excess, all others degree one. Literal block optimum:

    f(s,t)=1_{s>2}+1_{t>2}+1_{s!=t}   (s,t>=2)
    f(1,t)=t (t>=2), f(1,1)=2, f(t,1)=f(1,t).

Singleton opposite nontrivial star: every position into singleton missing; other direction exact by selecting center and one leaf. Both singletons give two errors.

Every adjacent pair of original template classes has sum of component-pair costs; each rectangular cross-incidence block independently chosen. For any positive t, merging size-1 component with component s>=1 satisfies f(s+1,t)<=f(s,t)+f(1,t): t=1 by linear formula, t=2 new cost <=2 and old >=2, t>=3 new <=3 and old >=t. Once singleton components removed in any class size>=2, merging two components sizes s,u>=2, at least one >2, never increases cost: t=1 equality; t=2 old >=2, new=2; t>=3 old >=4,new<=3. Therefore each class size>=2 can be replaced without increase by either one full star (S) or all disjoint pairs (M, feasible only for even size). Size 2 just M; size 1 fixed singleton. Odd classes >=3 forced S. Exact optimality among internal star forests, not just upper bound.

For an edge ij of sizes s,t>=3, binary energy (row i state, col j state):

          M       S
    M     0       s
    S     t       f(s,t)

Edges to size 2 cost 2 if other state S, otherwise 0. Edges to singleton cost other part's size (two if both singletons), independent of state. All free two-state edges submodular. With x_i=1 for S, expression is

    f x_i + (t-f) x_i (1-x_j) + s (1-x_i)x_j.

Orient each edge arbitrarily. Directed min-cut network has arc i->sink capacity f, i->j capacity t-f, j->i capacity s; source side denotes S. All capacities nonnegative. Fix odd classes on source side by capacity larger than total finite capacities; size-2 and singleton costs unary or constant. Thus a single polynomial-time minimum cut gives exact restricted optimum and constructive upper bound for unrestricted d(G). Improves all-star bound by unbounded factor: take q>=2 size-4 classes forming template clique and one size-3 class connected to exactly one. All stars cost 2 binom(q,2)+3. All even matching costs 4, optimal within family (if attached even class S, odd edge costs 3 and another incident edge costs >=2; if M odd edge costs 4). No claim that 4 is unrestricted optimum.

Star-forest restriction is narrower than arbitrary internal graphs; do not extend cut optimum to arbitrary internal graphs without additional proof. Odd-part obstruction in §1 applies to arbitrary internal graphs.

## 4. Formal evidence and scope

[MPFStarBlock1.lean.gz.b64](../sims/MPFStarBlock1.lean.gz.b64) decodes to standalone Lean 4.36.0-rc2 (import Std only); from problem directory:

    base64 -d sims/MPFStarBlock1.lean.gz.b64 | gzip -dc > /tmp/MPFStarBlock1.lean
    lean /tmp/MPFStarBlock1.lean

SHA256 decoded source: b06cadaa8216a1b5ab2baee1d003f5cd8bc732666bb6d1a079c0aec1cf51a728. Local kernel PASS, 30 printed axiom reports, only propext, Classical.choice, Quot.sound. It proves literal symmetric loopless first/second factors on complete duplicate-free Sum(Fin,Fin) enumeration, product/error bridge and exact minimum (arbitrary rectangular M), singleton cases, scalar component-merging and cut identity. Global star-forest factorization/decomposition, odd partition obstruction, and unrestricted two-error exclusion analytic here. Priority of companion statements remains HOLD pending distinct literature review. This is one independent mathematical ACCEPT, not a two-review promotion or new original count.
