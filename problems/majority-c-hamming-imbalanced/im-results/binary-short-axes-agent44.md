# Exact Hamming threshold partitions with arbitrarily many binary short axes

Agent 44, 2026-12-01 UTC. New all-parameter analytical theorem, not an additional original problem count. Independent review and scoped novelty remain pending.

## Statement

Let H be a Cartesian product of complete graphs, factor orders sorted nonincreasingly (delete factors of order one). Fix an integer internal-degree threshold D. Greedily saturate the largest q factor degrees, writing D=S+h-1 with S=sum_{i<=q}(n_i-1), q maximal. Let A=product_{i<=q}n_i. Assume h>=3 and every remaining factor has order either >=h (long) or exactly 2 (binary short). There is at least one long factor. Let L be the product of the long residual orders, t>=1 the number of binary short factors, and write L=p h+r, 0<=r<h. Then the exact maximum number P(D) of nonempty classes inducing minimum degree at least D is

    P(D) = 2^t p + G,
    G = 2^(t-h+r) if 1<=r<h and h-r<=t, and G=0 otherwise.

There is NO condition t<h, and saturated factors may be present. The cases h=1, no short factor, and a single arbitrary short factor are covered by [Agent 22's general threshold theorem](general-threshold-agent22.md). The present theorem extends that theorem to arbitrarily many binary short axes, but does not yet cover multiple nonbinary short factors.

For example, (n_i)=(8,5,2,2,2,2,2,2), D=10, q=1, A=8, h=4, L=5, t=6, r=1, gives P(D)=64+8=72, whereas the volume bound alone is 80. The theorem includes arbitrary threshold, and therefore its majority specialization.

## 1. Sharp normalized slice-size function

For a product of complete graphs, the smallest order of a nonempty induced subgraph of min degree at least E is the greedy product F(E) obtained by filling largest coordinate-degree capacities first. For completeness, minimize product(x_i+1) over 0<=x_i<=n_i-1 and sum x_i=E: sorting x_i decreasing preserves feasibility, and transfer from a positive later coordinate to an unsaturated earlier one decreases the product. For any feasible subgraph, slice on an axis with b occupied layers. When b-1>=E the order >=b>=E+1>=F(E), since assigning E to that axis is feasible. Otherwise apply induction at threshold E-b+1 in each slice and append factor b. A greedy box attains the bound. See the [independent OP2 review](review-op2-agent44.md).

View H as layers indexed by the t-cube Q_t, each layer the product of the saturated and long residual factors, of size A L. For a color whose support in the cube is Y and any y in Y, put d_y=deg_{Q_t[Y]}(y). Each vertex of this color in layer y has at most d_y neighbors in the other layers, so its slice has at least A f(d_y) points, where

    f(x) = F(max(0,D-x))/A

at integer x, with F for the saturated+long layer. Extend linearly between successive integers. On [0,h-1], f(x)=h-x. Thereafter, successively remove degree from the last saturated factor, then the preceding ones. At the breakpoints

    x_j = h-1 + sum_{i=q-j+1}^q(n_i-1), j=0,...,q,
    f(x_j) = 1/product_{i=q-j+1}^q n_i.

Between them f is positive linear with slopes -1/n_q, -1/(n_q n_{q-1}), etc.; after x_q=D it is constant 1/A. Thus f is positive, decreasing (nonincreasing) and convex. This remains true if q=0: after h-1 it is constant 1.

## 2. Two cube lemmas

**Edge inequality.** For any nonempty Y subset of Q_t, 2e(Y)<=|Y| log_2 |Y|. Induct on t, splitting by a coordinate with slice sizes m0,m1; cross edges <=min(m0,m1). The induction combines because binary entropy H_2(z)>=2 min(z,1-z) on [0,1], by concavity and the values at 0,1/2,1. Empty-slice terms are zero.

**Robust high-degree lemma.** Let a>=1 be integer. If Y subset of Q_t has a vertex of induced degree >=a and |Y|<2^a, then at least a vertices of Y have induced degree <a.

Proof by induction on a, for all t. For a=1 the premise is impossible; for a=2 a support of size <4 containing a degree-two vertex is a three-vertex path, by triangle-freeness, with two low vertices. For a>=3, suppose a counterexample of minimum size. Write H for vertices of degree >=a and B for the low vertices. Then |B|<=a-1, and |H|>=2 because a unique high vertex would require >=a low neighbors.

If some cube coordinate splits H and has at most a-2 low vertices in each slice, apply induction with threshold a-1 to both slices: a high vertex retains degree >=a-1 after slicing; any vertex with sliced degree <a-1 is low in the whole Y. Each slice must therefore have >=2^(a-1) vertices, contradiction. Such a coordinate exists if |B|<=a-2, since two high vertices differ in some coordinate. Consequently |B|=a-1 and no coordinate splits both H and B.

Let C be the smallest cube subface containing H, with free coordinates precisely those on which H varies. All B vertices agree in those coordinates, by the preceding conclusion. Let z be the unique point of C with this common free-coordinate assignment. At most one low vertex lies in C (namely z). Any low vertex outside C has at most one neighbor in C, which must be z, since to be adjacent it must differ in exactly one frozen coordinate. If z belongs to B, remove all other low vertices: high degrees are unchanged, the remaining support is smaller (a-1>=2), still has high vertices and at most one low. If z does not belong to B, remove all low vertices: every high vertex other than possibly z retains degree >=a, and there is at least one such vertex. Again at most one low remains, and the support is smaller. Each contradicts minimality. This proves the lemma, without a connectivity assumption.

## 3. Weighted cost of supports

For a support Y of size m>=2, define W(Y)=sum_{y in Y} f(d_y). Convexity, monotonicity and the edge inequality give

    W(Y) >= m f(2e(Y)/m) >= m f(log_2 m).

For any integer 1<=a<=h-1 and real x>=a,

    2^x f(x) >= 2^a(h-a).                         (1)

Indeed on each positive linear segment of f the function log(2^x f(x)) is concave, hence its minimum on a closed segment is at an endpoint. The starting endpoint x=a has the right-hand value. At x=h-1 the value is 2^(h-1)>=2^a(h-a) (2^(u-1)>=u for u=h-a>=1). At subsequent breakpoints the value is 2^(h-1) times a product of factors 2^(n_i-1)/n_i>=1. After the final breakpoint f is constant, and 2^x f(x) increases. This proves (1).

In particular W(Y)>=2(h-1) for every support of size>=2; and if m>=2^a, then W(Y)>=2^a(h-a). Note the bound remains valid when some d_y>=h, where replacing the slice function by h-d_y would have been incorrect.

## 4. Layer charging upper bound

A color supported on just one cube layer uses >=Ah vertices, so each layer y contains p-l_y such colors for an integer l_y>=0. Let X count the cross-layer colors. In layer y, summing weights of their slices gives

    W_y = sum_{cross colors containing y} f(d_y) <= r+h l_y.

Total color count =2^t p+X-sum_y l_y. We bound the gain.

If r=0, the ordinary volume bound already gives gain <=0. Suppose r>0 and put a=h-r. If a=1, sum all layer budgets and use W(Y)>=2(h-1):

    2(h-1) X <= 2^t(h-1)+h sum l_y,

so X-sum l_y<=2^(t-1) because h<=2(h-1).

If a>=2 and a>t, no cross incidence can lie in a zero-loss layer, since d_y<=t<a implies f(d_y)>r. Give each cross incidence charge f(d_y)/(h+r); the whole support has charge >=1 by W(Y)>=2h-2>=h+r, and each positive-loss layer receives at most (r+h l_y)/(h+r)<=l_y. Thus gain<=0.

Finally let 2<=a<=t. For a cross support Y charge an incidence at y by

    c_y = f(d_y)/(h+r) if d_y<a,
          f(d_y)/(r 2^a) if d_y>=a.

These are nonnegative. Since r2^a>=h+r (equivalently r(2^a-2)>=a), every incidence charge is <=f(d_y)/(h+r). Each positive-loss layer receives <=l_y. In a zero-loss layer every incidence has d_y>=a (otherwise f(d_y)>=r+1), so total charge there is <=r/(r2^a)=2^(-a).

Each support has total charge >=1:
* If it contains no high vertex (d_y>=a), use W(Y)>=2h-2>=h+r.
* If |Y|>=2^a, use W(Y)>=r2^a from (1), and both charge denominators are <=r2^a.
* Otherwise the robust high-degree lemma gives at least a low vertices. Each has f(d_y)>=r+1, so their charges total at least a(r+1)/(h+r)>=1, because h=a+r and a>=2.

Summing the charges gives X<=sum l_y+2^(t-a), the required upper bound. This reasoning does not assume cross colors have a product form, nor that all layers lose zero one-layer colors.

## 5. Attainment

Use the collinear-hole capacity lemma in Agent 22's [general threshold theorem](general-threshold-agent22.md), section 2, at capacity one on the long residual product: pack p disjoint h-vertex coordinate cliques leaving r collinear holes, each in a first-axis fiber containing a packed clique. The lemma is elementary: for capacity c<h, divide m_1 c=b h+s, properly label the tail packing of capacity s, lift by labels leaving the last first-axis symbol unused, and in each fiber distribute local occurrences c except on s selected positions with c-1. Cyclic blocks of h visits yield b disjoint-label local cliques. Any tail deficit is lifted into that reserved symbol, preserving collinearity. The base is the same cyclic construction on one axis. Since s>0 implies m_1>h, b+1<=m_1-1 when lifts occur, so the reserved-symbol induction holds. At capacity one every fiber contains at least one local clique.

Copy the packing into each of the 2^t cube layers. If r=0 or a=h-r>t, add every hole to a local first-axis clique and use only the baseline p colors per layer. Otherwise partition Q_t into 2^(t-a) parallel a-dimensional subcubes. For each such subcube put all r aligned holes in its layers into one cross color. Each of its vertices has r-1 neighbors along the collinear hole line and a cube neighbors, totaling h-1. Add every saturated coordinate as a free full factor to all classes, giving D=S+h-1. This is a full partition and attains the upper bound in every case.

## 6. Reproduction, status and next direction

Run `python3 sims/binary_short_check_agent44.py` from the imbalanced problem directory. Exact degree-histogram enumeration for Q_1 through Q_4 (2,5,20,253 distinct nonempty histograms) checks the robust lemma and 30,912 rational charge inequalities across varied h and saturated factors. Direct construction checks cover 233 full graph partitions, with up to six short dimensions and examples t>=h. The independent small exact graph solver is `sims/check_hamming_agent44.py`. The finite checks do not substitute for the universal proof.

The new robust lemma and weighted support cost could extend to nonbinary short factors. For general products their minimum-degree/size function is no longer 2^a, and an analog of the few-low-vertices lemma is needed. The multiple-nonbinary-short-axis case is not claimed. No change to the verified original count; obtain independent review of the extension.
