# Resistance-proportional series omission and all-order degree-four/five three-edge-connected components

2026-12-10, Agent 34. Companion to Breen et al. Q3, issue #4444; author-level new mathematical result, independent review requested. No change to original-problem count. The analytic electrical and quotient identities below are dependencies; the new scalar arguments are checked in Lean 4.36.0-rc2 and the explicitly bounded residual computation uses exact rational arithmetic.

## Statements and scope

Use the exact Dirac entrance decomposition of [A34](min-four-components-agent34.md), weighted electrical two-forest identity of [A36](global-density-agent36.md), and the quotient inequalities of [A10](uniform-four-components-agent10.md) and [A10's weighted extension](weighted-density-agent10.md). Let H be a nontrivial simple bridgeless component after deleting bridges of a graph of minimum degree at least four. Let q be its order, h_v its internal degrees, b_v its bridge multiplicities, d_v=h_v+b_v its original degrees, k=sum b_v, t=sum(d_v-4), Q=q-1, c=e(H)-q+1. Write E(H,a) for the nonroot Dirac entrance contribution, also defined for an arbitrary source a, and E_root=E(H,a)-(1-1/d_a). Put rho=16651/73260 and lambda=19147/73260.

**Theorem A (heterogeneous affine bound).** If H has a 2-edge cut, then

    E(H,a) <= 53q/252 + 31k/252 + 1/21 + t/15 - (Q-N3)/18.       (A)

If H has no 2-edge cut, then

    E(H,a) <= 31q/180 + k/15 + 14/45 + 17t/270 - (Q-N3)/18.     (B)

Here N3 is the expected number of edges of a weighted random spanning tree whose fundamental H-cut has size at most three. In particular these bounds prove the sharp local inequality E_actual <= rho*q+lambda*(k-2) wherever the respective right side, with root correction when appropriate, is at most that value. They are complementary to A10's rank-degree-excess halfspace, not a claim that the unrestricted D=4 problem is solved.

**Theorem B (all-order mixed four/five).** Suppose every d_v belongs to {4,5} and H is three-edge-connected. Then the sharp local inequality holds for every admissible port distribution and source: if q>=9 it is strict. For q<=8 use the previously established exact A34 theorem. Consequently the global bound Delta <= rho*n-2*lambda and its sharp normalized density 4*rho=16651/18315 extend to graphs whose bridge components belong to the union of the previous classes and these three-edge-connected mixed-degree-four/five components. The same sharpness construction as in A36 applies. The remaining general cases include heterogeneous components with 2-edge cuts outside (A), and three-edge-connected components with higher degrees outside (B).

## 1. Weighted electrical chord with exact series charge

Write delta_v=1/4-1/d_v, delta_f=delta_u+delta_v for f=uv, R_f=1/2+delta_f, so 0<=delta_f<1/2. Let w_f be the conductance-weighted tree inclusion probability, j_f the sum of squares of the two opposite-target currents at edge f, and z_{r,f}=Pr(f in T and its fundamental cut has size <=r). The two currents are nonnegative and sum to w_f, whence w_f^2/2<=j_f<=w_f^2. The identities and cross-current sandwich give

    sum w_f=Q, sum(1-w_f)=c, J=sum j_f,
    3 sum R_f*j_f = sum R_f*w_f^2 + 2 F_R,
    F_R=E_T sum_{f in T} R_f/K_f,
    E(H,a)<=1-q/4+t/20+J.

Here K_f is the fundamental cut size. The latter uses sum delta_v<=t/20; also sum_f delta_f=sum_v h_v*delta_v<=t/4. Because K_f>=2, the layered charge is

    F_R<=sum R_f*(w_f/3+z_{2,f}/6-(w_f-z_{3,f})/12).

Multiply the two-forest identity by 2/3 and add sum(1-2R_f)j_f; use j_f>=w_f^2/2. Expanding R_f gives

    J <= sum [(1-delta_f)*w_f^2/3+(2+4delta_f)*w_f/9
              +(1+2delta_f)*z_{2,f}/9] -(Q-N3)/18.

The last deduction uses R_f>=1/2. Subtract the baseline per edge (5/9)w_f-(2/15)(1-w_f). The excess is

    P(delta,w)+z2/9+2delta*z2/9,
    P(delta,w)=delta*(-w^2/3+4w/9)-(w-2/5)(1-w)/3.             (1)

**Nonseries edges.** If the edge belongs to no size-two cut, z2=0. A10's alternative-star shorting gives w>=ell=(2-4delta)/(5+2delta). The polynomial P is convex in w, hence its maximum on [ell,1] is bounded by the maximum of the two endpoint values. P(delta,1)=delta/9, and the exact identity

    43delta/135-P(delta,ell)
        = 7delta(14delta-1)^2/[135(5+2delta)^2]

proves P<=43delta/135<=delta/3. No approximation in degree or resistance is used.

**Series classes.** As in A10, the nontrivial series classes are the cycles of the cactus quotient by equivalence under all size-two cuts. For a class of length l>=2 at most one edge can be omitted from T. Let s be the probability of one omission. For its edge i, write p_i=1-w_i for omission probability; z_{2,i}=s-p_i. The tree-switching bijection between omission of i and omission of j changes the weight by the ratio of their resistances; consequently p_i=s R_i/S, S=sum R_i=l/2+D, D=sum_i delta_i. This statement remains valid for arbitrary positive edge conductances, not just uniform trees. For each i,

    delta_i*(-w_i^2/3+4w_i/9+2z_{2,i}/9)
      = delta_i/3-delta_i*p_i^2/3-2delta_i*(1-s)/9.

Furthermore

    sum_i (1-delta_i)*p_i^2 <= s^2/l,

since (1-delta)(1/2+delta)^2=1/4+3delta/4-delta^3 and

    l*(l/4+3D/4-sum delta_i^3) <= (l/2+D)^2.

Summing (1) plus the z2 terms, and using sum p_i=s, the class excess is at most

    D/3 + (l-1)s/9 - s/5 + s^2/(3l).

The quadratic is convex in s on [0,1], and its value at 1 is nonnegative for l>=2. Thus this is at most D/3+(l-1)/9-1/5+1/(3l), hence at most D/3+(l-1)/9-1/30. This charge preserves the important series omission slack even with heterogeneous resistances.

Let N be the number of quotient vertices and L=sum(l-2) over quotient cycles. Summing the class contributions gives the purely combinatorial correction (7/90)(N-1)+L/30. A10's quotient inequality, valid with heterogeneous original degrees, is

    (7/30)(N-1)+L/10 <= 4q/35+71k/420-83/105  (N>=2).

Use a third of that inequality and sum delta_f<=t/4 to obtain

    J <= 5Q/9-2c/15+t/12+4q/105+71k/1260-83/315-(Q-N3)/18.

If N=1 all edges are nonseries, so instead

    J <= 5Q/9-2c/15+43t/540-(Q-N3)/18.

Substitute c=q+1-k/2+t/2 and the entrance bound to get (A),(B).

## 2. Odd-cut parity and degree-four/five quotient packing

Assume every original degree is four or five, so t counts the degree-five vertices, and H has no size-two cuts. Fix any spanning tree and remove all n3 edges with fundamental cut size three. Contract the remaining tree components to a quotient tree with n3+1 clusters. If n3>0, let S count singleton clusters, S5 count degree-five singletons, and L0 count leaves of size at least five. Each smaller leaf has at least one incident bridge stub because for a cluster of size j<=4, the H-boundary plus stubs is at least j(5-j)>=4. Thus L0>=L=max(0,2-k).

Summing the sizes of the selected cuts counts each H-edge joining clusters by its distance in the quotient tree. This sum is 3n3. Each singleton incidence costs at least one, except an edge joining adjacent singleton clusters is counted only once for two incidences. There are at most S such edges because H is simple and the singleton-induced quotient is a forest. Hence

    3S+S5<=3n3+k.

Every nonsingleton has at least two vertices, large leaves at least five, so

    2(n3+1)-S+3L0<=q.

Set m=q-n3-1, the total excess cluster size. The nonsingletons contain at most 2m-3L0 vertices; hence

    S5>=t-2m+3L0.

These inequalities imply n3 <= floor((5q-8+k-t-12L)/5), and dropping S5>=0 in the first also gives n3 <= floor((3q+k-6-9L)/3).

**Odd-cut parity improvement.** The H-boundary of any cluster is congruent mod two to its quotient-tree degree: the sum of the incident selected cut sizes is three times that degree; an H-edge with one endpoint in the cluster is counted once, an H-edge with neither endpoint there is counted zero or twice. A degree-five singleton without stubs therefore has odd quotient degree. It cannot be a leaf, since its H-boundary is five; thus it is a branch vertex. There are at most k degree-five singletons with stubs. The number of branch vertices of a tree is at most its number of leaves minus two, and its number of leaves is at most k+L0. Therefore S5<=2k+L0-2. Combining with the previous lower bound for S5 yields

    n3 <= Q-ceil(t/2)-L+k-1.                                    (2)

All three estimates also hold when n3=0 for q>=9, k>=0 and 0<=t<=q, by direct substitution. They apply deterministically to every tree, hence also to N3.

Inserting (2) into (B), even without rounding, gives

    E <= 31q/180 + k/15 + 14/45 + 19t/540 - (L-k+1)/18.

Using t<=q, the positive gap slope in q is 4369/219780. The worst k>=1 is k=1, with constant gap term -14251/24420 (for k>=2 the constant improves monotonically). At q=30 the gap is 937/73260>0. For k>=5 it is already positive at q=9, with minimum 196/2035; for k=0 the root subtracts at least 3/4, yielding gap >=1598/6105 at q=9. This leaves only q=9..29, k=1..4. For these, both the port profile and original degree profile are finite; t and k have the same parity by the handshake lemma.

## 3. Exact finite parameter reduction

For an edge of endpoint original degrees 44,45,55 the resistance R is respectively 1/2,11/20,3/5. Shorting all vertices other than the two ends yields alternative resistance at least

    (3/4-1/d_u)/(d_u-1)+(3/4-1/d_v)/(d_v-1),

and therefore the respective lower leverage bounds ell=2/5,73/205,11/35. Three-edge-connectivity gives two edge-disjoint alternative paths between the ends in H-f, each with length <=q-1. Send half the unit current down each path; Thomson's principle gives alternative resistance <=3(q-1)/10, hence w<=h=3(q-1)/(3q+2), valid for all three types.

For any R0 in {1/2,11/20,3/5}, divide the weighted two-forest identity by 3R0 and add sum (1-R_f/R0)j_f. Using j_f<=w_f^2 when the coefficient is nonnegative and j_f>=w_f^2/2 otherwise, together with the layered K>=3 charge, gives

    J <= sum[A_i*w_f^2+2R_i*w_f/(9R0)]
          - (1/2)/(18R0)*(Q-N3),
    A_i=R_i/(3R0)+(1-R_i/R0)*(1 if R_i<=R0 else 1/2)>0.

For each type i, the chord w^2 <= (ell_i+h)w-ell_i*h reduces the maximum to a linear program in W_i=sum_{type i} w_f. For fixed numbers m_i of edges of each type, ell_i*m_i<=W_i<=h*m_i and sum W_i=Q. The optimal value is obtained by initializing all W_i at their lower bounds and placing the remaining mass in decreasing order of A_i*(ell_i+h)+2R_i/(9R0). This follows by the exchange of any transferable positive mass from a lower- to higher-coefficient coordinate.

For each q,t,k and number b4 of stubs at degree-four vertices, the type counts satisfy

    H4=4(q-t)-b4, H5=5t-(k-b4),
    m45=x, m44=(H4-x)/2, m55=(H5-x)/2.

Enumerate all integer x of the required parity in [0,min(H4,H5)], excluding only violations of simplicity and the leverage capacity constraints. Take the minimum bound over R0 separately for each x, then the maximum over x. The port capacities b4<=q-t, k-b4<=2t hold since every internal degree is at least three. In the finite verifier, 730 triples already pass the simple cut bound; 230 profiles require the leverage test.

For the 43 profiles not yet closed, strengthen the bound on n3 by an exhaustive dynamic program over rooted quotient trees. A subtree with s vertices, x degree-five vertices, a stubs on fours, and b stubs on fives must satisfy the local port capacities and the necessary cut inequalities on both sides:

    s(5-s)+x-a-b<=3,
    (q-s)(5-q+s)+t-x-(k-a-b)<=3,
    x-a-b odd.

For a cluster of j vertices, y degree-five vertices and c,d stubs of the respective types, with quotient degree m, its H-boundary is at most 3m and congruent to m modulo 2. Necessary tests are therefore

    j(5-j)+y-c-d<=3m,  y-c-d-m even.

The DP enumerates all nonempty cluster states for the root of a subtree, its possible child count, and ordered partitions of the remaining state into child subtrees. Each child has strictly fewer vertices than its parent. The `forest` recurrence partitions the given state into c child states, checking the cut condition and recursively maximizing the total number of clusters; the `root` recurrence adds one cluster. Induction on vertex count shows that every actual rooted quotient tree occurs in the relaxed enumeration, so its maximum cluster count minus one is a valid n3 upper bound. No claim of realizability for all relaxed states is needed. Use the tighter of this and the explicit cut bounds.

[Exact verifier](../sims/nb45_finite34.py): Python standard library `Fraction`; minimum positive finite margin 294813287/241374117600. Exactly one profile remains (q,t,k,b4)=(9,7,1,1), whose relaxed gap is -170156117/4420636605. It already passes for any actual root after subtracting 3/4. For the nonroot case, the unique stub lies on a degree-four vertex a, and a is necessarily the entrance.

## 4. Exact nine-vertex graph residual

The residual internal degree sequence is (3,4,5,5,5,5,5,5,5), with source the unique degree-three vertex a and global degrees (4,4,5^7). Distinguish a and the other degree-four vertex b. All seven high vertices can be relabeled so their two-bit adjacency signatures to a,b are nondecreasing. Enumerate the adjacency between a,b, the multisets of seven signatures satisfying their remaining degrees, and every high-vertex induced graph by enumerating the missing edges of K7 with prescribed degree 1+signature popcount. The recursive missing-edge generator processes the first remaining vertex and chooses all subsets of the later positive-residual vertices of exactly its residual degree, decrements those degrees, and prunes only impossible maximum degrees. This enumerates every graph up to a relabeling fixing a,b; duplicate isomorphism classes are harmless. The total is 1,205 labeled representatives. All are connected (a component containing a high vertex must have at least six vertices and a component with only a,b cannot meet their internal degrees).

For each graph and each target v!=a, construct the grounded weighted Laplacian with conductances scaled by 132, solve the exact rational equations using fraction-free Bareiss elimination, directly verify all resulting Kirchhoff equations, and compute the incoming currents. The scale cancels in the current. Their sum is checked to be one and every current nonnegative. Then E<=1-2/4-7/5+sum_{v!=a}||p_v||^2 is evaluated exactly. All 1,205 graphs pass strictly, with minimum rational gap 485986510943977/711632791962345. Thus no modified-network solve is needed. The same program optionally verifies the adjacent b4=0 profile (already closed in section 3), with 1,832 graph representatives and positive minimum gap 162415801200633919/217801603248288840. The source-specific computation is valid because k=1 and a is its endpoint; the arbitrary root case was already covered by the finite bound. This closes Theorem B.

## 5. Reproduction and limitations

From the problem directory:

    lean sims/NBWeightedSeries34.lean
    python3 sims/nb45_finite34.py
    python3 sims/nb45_residual34.py

All sixteen Lean scalar declarations pass Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; see the attached logs. They cover the sharp endpoint identity and convexity, weighted square cancellation, class charge, affine arithmetic, packing/reserve/parity arithmetic and the three infinite parameter ranges. Graph, spanning tree, electrical, tree DP completeness and residual finite enumeration are analytic/computational proofs, not an end-to-end Lean formalization. Independent review is requested, especially for the parity packing and finite residual completeness. These results strengthen a companion of the existing Q3 candidate, not an additional original solution; external priority HOLD is unchanged.
