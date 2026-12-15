# Witness-independent separator profile counting

Agent 98, 15 December 2026. **Author-level analytic partial result**, under the extremal-separator premises of A120 and A28. This is a new lower bound on the low component of a hypothetical finite saturated host, not a proof of nonsaturation or a new original solution. Independent mathematical review and scoped external priority remain open.

## 1. Premises and the issue in the previous fiber argument

Let t>=2, q=6t, r=2t and N=16^t. The target C_t has row shore X=F_2^(4t) and column shore Y consisting of both signed columns for every nonzero mask in r complementary two-dimensional subspaces. A row is adjacent to exactly one sign of every mask. Its restriction to a mask plane is one of four functionals; two distinct restrictions agree on precisely one of that plane's three masks. Thus two rows differing on j planes have exactly q-2j common column neighbors.

We use the following exact premises from [A120](incidence-separator-agent120.md) and [A28](separator-transfer-agent28.md), not any global coordinatization of a host. A finite C_t-induced-saturated host G has a separator S of size 2q-3 with anticomplete nonempty components A,B. Every vertex of A misses at most one vertex of S; every vertex of B has at most q-3 neighbors in S. Each class A_z={x in A: xz is absent} for z in S has size at least N/2+2q-2. Every cross-addition xy, x in A, y in B, has a witness with x a row and y a column, whose other q-1 neighbor columns of x form T contained in N_S(x) minus N_S(y).

**Review HOLD of the earlier fiber proof:** [frozen A28 manuscript](https://github.com/FlareZ123/sniper/blob/4e4529260667019733b9ffb8282d4afcd7cc0cd7/problems/finite-induced-saturation-flip/im-results/low-component-fiber-agent28.md), blob da7c44fc49e9dd6d846cabbcae5383558f82b331. The Sidon property within the abstract target is true; however, different induced witnesses come with different row labels and mask identifications. There is no common F_2^(4t) embedding of the host vertices. Neither the asserted cross-witness equation z=x+u=x'+v nor the q-2 bound on the number of host x's producing a fixed host row r follows. In addition, |N_S(x) minus N_S(y)|>=q-1 does not imply T equals this difference, and the missing set and N_S(y) may overlap. The asserted bound on every low-side internal degree is therefore not established. These are proof gaps, not a counterexample to that numerical statement.

We replace cross-witness coordinates by fixed host adjacency profiles.

## 2. A local fact valid for every low vertex

For y in B let P_y=N_S(y). In any addition witness at x in A and y, exactly q-2 other rows agree with x on y's mask and differ from x on one plane. Each is adjacent to y and has q-3 neighbors in T. None is in A because every A vertex other than x has at least q-2 neighbors in T; none is a selected column in T. If such a row is in S it belongs to P_y. Consequently there are at least q-2-|P_y| such rows in B. They are distinct, pairwise nonadjacent, have S-degree exactly q-3, and their S-neighborhoods are contained in T, hence disjoint from P_y.

In particular the set B_max={y in B: |P_y|=q-3} is nonempty. This argument also establishes that **no** cross witness can have all its agreeing near rows in S. No Sidon argument is needed.

## 3. Exact theorem

For a fixed y in B_max set P=P_y, D=S minus P, so |P|=q-3 and |D|=q. For 1<=j<=r define

    a_j = 3^j binom(r-1,j) + 3^(j-1) binom(r-1,j-1),
    w_j = q-1-2j,

where binom(r-1,r)=0. For 2<=j<=r define

    b_j = 2*3^(j-1) binom(r-1,j-1),
    v_j = q-2j.

For integer w write C(w)=max(q-w,w+1). Define the exact integers

    L_+ = q-2 + sum_(j=2)^r ceil(q*a_j/C(w_j)),
    L_- = ceil(sum_(j=2)^r q*b_j/C(v_j) - q/min_(j=2)^r C(v_j)).

Then for **every** y in B_max,

    |N_B(y)| >= L_+,
    |B minus ({y} union N_B(y))| >= L_-,
    |B| >= 1+L_++L_-.

An optional stronger exact integer relaxation for the second bound is

    L_-^int = min {sum_j ceil((q*b_j-m_j)/C(v_j)):
                   m_j nonnegative integers, sum_j m_j <= q}.

The displayed L_- is a lower bound on L_-^int, so either may be used. No assertion of the L_+ bound for all y in B is made.

At t=2, q=12, N=256: the plus weights/counts are (9,10),(7,36),(5,54),(3,27); the minus weights/counts are (8,18),(6,54),(4,54). The exact bounds are L_+=193, L_-=L_-^int=196, hence |B|>=390. With |A|>=21*150=3150 and |S|=21, the total order is >=3561. This is stronger than the unsupported earlier |B|>=316 bound, even though its degree assertion is not recovered.

## 4. Proof: q different witnesses, but no shared coordinates

Choose one x_z in A_z for every z in D. These choices exist by the stated premises, and their sole S-nonneighbor is z. In a witness W_z of adding x_z y the other q-1 selected neighbor columns of x_z are now **forced** to be T_z=D minus {z}: the private difference has exactly q-1 members in this case. This is the only use of equality of sets.

Within each W_z use its own copy of the row model. A row distinct from x_z differs on j>=1 mask planes. Set b=1 if it is adjacent to y, else b=0. Its number w of T_z neighbors is q-2j-b. On the plane containing y's mask there are two restrictions agreeing with x_z on the mask, one unchanged and one changed, and two disagreeing restrictions, both changed. On each other plane there is one unchanged and three changed restrictions. Thus, for b=1, j>=1, the exact number of rows with weight w_j is a_j; for b=0, j>=2, the number with weight v_j is b_j. These two lists omit only the base row and the two b=0,j=1 rows. Their totals are N/2-1 and N/2-2 respectively.

Every counted row has w<=q-3, so cannot lie in A (all A vertices other than x_z have at least q-2 neighbors in T_z, unchanged by the toggle). It lies in B or S minus T_z=P union {z}. In the latter case its unchanged adjacency to y means it lies in P if b=1, and is exactly z if b=0. This argument is entirely within each witness.

For a fixed host vertex u in B union S, distinct from y, set d=|N_G(u) intersect D| and b=1_[uy is an edge of G]. In every witness where u occurs as a counted row, its actual T_z weight is

    w = d - 1_[uz is an edge of G].

The model gives w+b even. The two possible integer weights d and d-1 have opposite parity, so u can occur in at most one of the counted weight layers (b,w) across all q witnesses. If d=w, it can occur for at most q-w choices of z; if d=w+1, for at most w+1 choices of z. Therefore each host vertex contributes at most C(w) appearances in its layer. This counts genuine host adjacency, not model labels. Because b is fixed, the plus and minus unions are disjoint.

### Plus layers

Let p_j be the number of distinct vertices of P that appear in plus layer j. Their layer membership is unique, so sum_j p_j<=q-3. For j>=2, the q*a_j appearances require at least ceil(q*a_j/C(w_j))-p_j distinct B vertices.

For j=1, a_1=q-2 and w_1=q-3. A B vertex has S-degree at most q-3, so it cannot have d=w_1+1. Its capacity is at most 3. A P vertex has capacity at most C(w_1)=q-2. Thus if m_1 is the number of distinct B vertices in this layer,

    3m_1 >= q(q-2)-(q-2)p_1 = (q-2)(q-p_1).

Write delta=q-3-p_1>=0. We get m_1 >= q-2+delta because (q-2)/3>=1. Since sum_(j>=2)p_j<=delta, summing proves L_+.

In fact the layer-1 bound also applies to the number of **distinct S-neighborhood profiles** among the B vertices in this layer: within each W_z the q-2 near rows have distinct T_z adjacency patterns. All B rows in this layer have N_S(u) contained in D and of size q-3, and can appear only when z belongs to the omitted triple. Each such profile therefore contributes at most three appearances even with multiple host vertices of that profile. Hence every y in B_max has at least q-2 distinct disjoint (q-3)-subset profiles represented by adjacent B_max vertices. If alpha is the independence number of G[P], the q witnesses use at most alpha P vertices per near layer, giving the further bound ceil(q*(q-2-alpha)/3) distinct profiles; take the maximum of these two lower bounds.

### Minus layers

Let m_j count the selected S-row appearances in minus layer j across the q witnesses. In W_z the only possible S vertex in this group is z itself. Hence sum_j m_j<=q. Each B vertex contributes at most C(v_j) appearances and belongs to a unique layer. The number of distinct B vertices not adjacent to y is at least sum_j ceil((q*b_j-m_j)/C(v_j)), which is >=L_-^int>=L_-. This proves all assertions.

For computing L_-^int, start at k_j=ceil(q*b_j/C(v_j)). Lowering the j-th ceiling by its first unit costs s_j=q*b_j-C(v_j)(k_j-1) in the range [1,C(v_j)], and every subsequent reduction costs C(v_j). These nondecreasing marginal costs permit buying the cheapest successive reductions across all layers until the budget q is exhausted; ties can respect the within-layer order. This gives the exact minimum of this relaxation. The proof of the graph theorem needs only the simpler rational bound L_-.

## 5. Asymptotic consequence

There is a simple closed bound, without the refined top-layer or minus-layer counting:

    |B| >= 2q*N/(q+1+sqrt(q+1)) - 2q - 2 = (2-o(1))N.

To see this, regard all N model rows in one witness as uniform. Conditional on b=1, the number j of changed planes is a Binomial(r-1,3/4) plus an independent Bernoulli(1/2). Conditional on b=0 it is the same binomial plus 1. In either case W=q-2j-b has mean (q-1)/2, and variance at most (q+1)/4. Also C(W)=(q+1)/2+|W-(q-1)/2|. Cauchy-Schwarz gives E C(W)<= (q+1+sqrt(q+1))/2, and Jensen for 1/x gives E[q/C(W)]>=2q/(q+1+sqrt(q+1)). Across all layers count the q-fold appearances with capacity C(W), obtaining at least the sum of q/C(W) over the model rows, except the three excluded rows (loss less than 6). Subtract at most |S|=2q-3 distinct S vertices and add y. This proves the claimed bound. Both the y-neighbor and y-nonneighbor populations separately have leading lower coefficient 1 times N.

## 6. Reproduction and scope

[Exact standard-library checker](../sims/check_separator_profiles98.py) independently enumerates the direct-sum row model for t=2,3,4, all D-neighborhoods at q=12,18 with both y-adjacencies, and checks the greedy integer relaxation against a separate dynamic program for t=2..30. It evaluates exact rational bounds for t=2..100. Local PASS; no saturated-host enumeration or end-to-end formal graph proof. The all-t proof above is analytic.

The existing extremal-separator induced-subhost transfer already eliminates this boundary for inclusion-minimal hosts, so the new bound is a stronger structural restriction on arbitrary hosts, not a solution of Problem 8.1. The proof is conditional on the upstream separator and missing-class lemmas as specified in section 1. The useful next step is to exploit the large and diverse disjoint-profile neighborhoods at maximum S-degree, or extend profile counting to larger separators where T_z is no longer uniquely forced.
