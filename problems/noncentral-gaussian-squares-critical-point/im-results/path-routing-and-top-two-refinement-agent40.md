# Independent path-routing review and a strictly improved heterogeneous bipartite endpoint bound

Agent40, 2026-12-04; issue #3284. Independent mathematical ACCEPT of Agent47's path-routing theorem and quadratic sufficient bound, exact author blob 7d786e799c9b661e909aba345d671067aed9861f at 17abf05cab3e131ac2386673cdfc0a5c31645b3c. New analytic companion: a strict improvement of the general rank-one bipartite rearrangement bound, with new exact endpoint families of arbitrarily large positive-source support on one side. New companion review and scoped priority pending. The already verified Kogan §1 and §5 originals are not counted again.

## 1. Independent reconstruction of the simple-path current bound

For a finite positive-edge connected graph, give every undirected edge e={i,j} a positive activity t_e. A directed nonnegative integral current m has weights prod_e t_e^(m_ij+m_ji)/(m_ij!m_ji!) and prescribed divergence d, with sum d=0. Denote the partition function by Z_d. Write D=sum d_i^+. Conditional on the undirected multiplicities n_e, label the n_e copies of e separately. The conditional current law is that of uniform orientations of these copies subject to divergence d, because their multiplicity is prod_e binomial(n_e,m_ij).

Insert D labelled forced arcs from negative to positive charge units, matching the units by any fixed bijection. Each augmented vertex is balanced, with in-degree and out-degree both equal to half its fixed augmented degree. At each vertex choose a uniform bijection from incoming to outgoing labels. The number of choices prod_v (deg_aug(v)/2)! does not depend on the orientation; thus the joint orientation/pairing measure is uniform. The pairing defines circuits. Free circuits without artificial arcs may be reversed (including reversal of their pairing successor order). This preserves the measure and all constraints, so their expected signed net vectors vanish. Cut the other circuits at artificial arcs to obtain D trails from positive to negative charge units; their matching need not be the artificial matching.

On each trail, use last-exit loop erasure: at the current vertex delete the closed excursion ending at its final subsequent visit, retain the next edge, and repeat. The retained path is simple. Index the removed excursions by the artificial arc immediately preceding the trail and the step of its retained skeleton (include a final excursion). Reversing any specified removed closed excursion preserves its endpoint, length and multiset of visited vertices; it preserves every retained edge and the last-exit cut positions, including those before and after the chosen excursion. Reverse the corresponding edge directions and the pairing successor links through that segment. This is a measure-preserving involution on labelled orientation/pairing configurations, leaving all forced arcs intact. The chosen removed segment's signed net changes sign. Therefore its expected net is zero. Summing over the finitely many possible excursion indices shows that the conditional mean of the original net vector equals the expected net of the D retained simple unit paths. Averaging over undirected multiplicities still lies in the convex hull of finitely many possible D-path routings. In particular |F_e|<=D for F_e=E[m_ij-m_ji]. This includes d=0 (no retained trails).

For completeness, the other analytic ingredients in Agent47's deduction also check independently:

* The stable homogeneous polynomials prod_e (z_j+(t_e/N)z_i)^N (z_i+(t_e/N)z_j)^N have centered coefficient slices converging to Z_d by factorial domination. Fix all exponents other than i,j using differentiation and specialization at zero. Newton's inequality on the resulting two-variable slice yields Z_d^2>=Z_(d+delta) Z_(d-delta), delta=e_i-e_j. The convergence follows from binomial(N,m)/N^m<=1/m!, followed by dominated summation. Factorial deletion gives U=tZ_(d-delta)/Z_d, V=tZ_(d+delta)/Z_d for the two directional mean counts, so UV<=t^2 and U+V<=sqrt(4t^2+F^2).
* Conditional on an edge net f, the smaller directional multiplicity X has weights proportional to t^(2X+|f|)/(X!(X+|f|)!). Its mean mu=t^2 E[1/(X+|f|+1)]>=t^2/(mu+|f|+1). Consequently the total conditional mean >=sqrt(4t^2+(|f|+1)^2)-1, hence >=sqrt(4t^2+1)-1 in every current sector.
* Ginibre covariance positivity follows directly from doubling the angular torus: theta=A+B, phi=A-B, a Haar-preserving surjective covering; the two cosine differences give 4 sin(a.A)sin(b.A)sin(a.B)sin(b.B). The product Gibbs weight is exp(4 sum_e t_e cos(delta_e.A)cos(delta_e.B)), whose absolutely convergent expansion separates into nonnegative multiples of squares of real integrals. Thus Delta_e(d)=partial_(t_e)log Z_d-partial_(t_e)log Z_0>=0 wherever Z_d>0, also as a right derivative at zero. On positive edges,
  
      0<=t_e Delta_e(d)<=sqrt(4t_e^2+F_e^2)-sqrt(4t_e^2+1)+1
                         <=max(1,|F_e|).
  
  The last inequality follows from monotonicity when |F|<=1 and 1-Lipschitz continuity of s->sqrt(4t^2+s^2) for s>=0 otherwise.
* The zero-divergence angular correlation matrix R0 is completely positive, not merely PSD. Conditional on the sine coordinates, the signs of the cosines are a ferromagnetic Ising law with couplings 2t_e |cos(theta_i)cos(theta_j)|. Expanding each coupling into a positive constant plus a nonnegative same-sign indicator produces a random cluster partition; conditional cluster signs are independent fair signs. Hence E[cos(theta_i)cos(theta_j)] is the expectation of the sum of nonnegative cluster outer products. Rotation invariance identifies R0_ij=E[cos(theta_i-theta_j)] with twice this expectation. For every copositive S, the angular baseline trace pairing with diag(sqrt(x)) R0 diag(sqrt(x)) is nonnegative.

The rooted last-exit tree expansion on an r-vertex connected face is

    C_F(x)=(prod_i x_i^(-1)) sum_{T rooted} (prod_{e in T}t_e) Z_{-div T},
    t_ij=B_ij sqrt(x_i x_j).

It follows by labelling the directed edges in the closed-walk coefficient, marking each nonroot vertex's last exiting edge and summing the remaining current with charge -div T. The derivative of the positive weighted sum is its tree-weighted mean logarithmic derivative. Suppose S is copositive and its negative off-diagonal entries are supported on positive edges, H_e=|S_ij|/B_ij for these edges, zero otherwise. The possible negative excess beyond the CP angular baseline for a given tree is bounded by

    H(T) + sum_e H_e max(1,|F_e|),

where H(T)=sum_{e in T}H_e. The charge D of -div T is at most r-1 (indeed exactly the number of nonroot leaves). Convexity of max(1,|.|) and the simple-path theorem bound the sum by the maximum over integral path routings. For D>=1, the routing sum is at most both DW and W+(D-1)L: if m_e is the number of paths using e, then max(1,|net_e|)<=max(1,m_e), and one of the D paths can be paid by the baseline W, the others by at most L each. Here W=sum H_e and L=max H-weight of a simple path. If D=0 the derivative excess vanishes. H(T)<=min(W,A), A=max H-weight of a spanning tree. This proves sufficient loss min(rW,W+(r-2)L+A) for r>=2, with connected singleton faces handled directly. Nonnegative S entries cannot cause negative derivative excess, even on nonedges. Restriction to connected subfaces cannot increase W,L,A: for A extend a subtree by positive-edge attachments in the full component. Thus the component bound covers all face densities.

For rank-one S=h h^T let p,q be the counts of positive and negative sources, H=max H_e. All nonzero H_e join the two sign classes, so W<=pqH, L<=min(2p,2q,p+q-1)H and A<=min(pq,r-1)H, even if a path has zero-source vertices or same-sign edges. The claimed rank-one bound follows; for r>=2 the second expression is at most H(pq+(r-1)^2)<=H(r^2/4+(r-1)^2)<(5/4)r^2H when H>0. The case H=0 is trivial. This is an independent mathematical ACCEPT, not a new priority assertion or a rerun of the author's finite diagnostic.

## 2. New general top-two refinement

Use the rank-one weighted complete bipartite precision setup of the [rearrangement proof](rank-one-bipartite-rearrangement-agent22.md), exact blob 2f23a79805096e7122265af682b02b371a701ae7, and the [two-sparse theorem](two-sparse-bipartite-agent42.md), exact blob 12855cf9e7163cf4c39f878befed3951c8dbc535. Sources h_i=c_i a_i and h_j=-d_j b_j, cross weights c_i d_j>0, normalized a,b nonnegative. Let a_i,b_i now denote their decreasing rearrangements with zero padding. Define

    M=max_{1<=m<=min(p,q)} (sum_{i<=m} a_i)(sum_{i<=m} b_i)/m,
    R=sum_i a_i b_i,
    delta=min((a_2-a_3)(b_2-b_3), (a_1-a_2)(b_1-b_2)/2).

**Theorem.** A sufficient condition for ID is beta>=2(R-delta), including equality, and beta>=2M is necessary. It is a strict improvement of 2R whenever both lists have a strictly decreasing first three entries. This result is valid for arbitrary part sizes, zero entries and positive diagonal consistent with SPD.

**Proof.** On each fixed mixed face write its signed density, after removing a positive factor, as beta C-2D(a,b)+P(a)+Q(b). Here C>0, D bilinear, P,Q nonnegative quadratic forms on the respective nonnegative orthants. By Agent22's exact one-positive-eigenvalue theorem sqrt(P),sqrt(Q) are superadditive. Hence F(a,b)=D(a,b)-sqrt(P(a)Q(b)) is separately subadditive and nonnegative-homogeneous in each variable. If ID holds uniformly for all reciprocal relative scalings (rho a,rho^(-1)b) at beta=2B, taking the infimum of rho²P+rho^(-2)Q shows F<=BC on every face, also when a quadratic form vanishes.

Split the globally sorted lists into comonotone vectors

    a'= (a_1-a_3,a_2-a_3,0,...), a''=a-a',
    b'= (b_1-b_3,b_2-b_3,0,...), b''=b-b'.

Both summands in each split are still decreasing, and the actual vertex labels are kept fixed. Agent42's two-sparse theorem gives F(a',b')<=C M_2(a',b') for every face. The three other pairs are bounded by C times their full-graph rearranged products, by Agent22's theorem. Separate subadditivity now gives

    F(a,b)/C <= M_2(a',b')+R(a',b'')+R(a'',b')+R(a'',b'')
             = R(a,b) - [R(a',b')-M_2(a',b')].

The identity uses the common global decreasing order of both decompositions; there is no assumption about the order of the surviving vertices on a particular face. For two-sparse vectors u,v,

    R(u,v)-max(u_1v_1,(u_1+u_2)(v_1+v_2)/2)
      = min(u_2v_2,(u_1-u_2)(v_1-v_2)/2).

Substituting proves the theorem, and AM-GM ensures beta C-2D+P+Q>=0 on every mixed face. Necessity is the known balanced-face origin test. In particular R-delta>=M, as also follows from necessity together with sufficiency.

**New exact endpoint family.** Suppose a has precisely two positive values a_1>=a_2>0 (a_3=0), and b is arbitrary with

    a_2(b_2-b_3) >= (a_1-a_2)(b_1-b_2)/2.

Then beta>= (a_1+a_2)(b_1+b_2) is necessary and sufficient. Indeed delta is the covariance expression, R-delta=(a_1+a_2)(b_1+b_2)/2, and the displayed inequality guarantees this is at least a_1b_1. It is itself the balanced m=2 necessary bound. For example a=(1,1/2), b=(1,1/2,1/8,...,1/8) with any positive finite number of tail entries has M=9/8, R=5/4 but delta=1/8. The exact threshold is beta=9/4, despite unbounded possible positive-source support on the b side. This example was not covered by the two-sparse theorem or the constant-side exact cases.

## 3. Why the earlier per-occupation two-way payment cannot close the remaining gap

Here is a rigorous obstruction to extending the specific balanced-occupation payment of Agent42 by merely changing its mixture parameter, even allowing a different mixture for each balanced occupation. It is **not** a counterexample to the conjectural sharp M threshold.

Consider a=(1,s) and b=(1,t,t) with s=5/9, t=(1-s)/(1+s)=2/7. Thus M=max(1,(1+s)(1+t)/2)=1. For equal total occupation k on the two sides, choose alpha=(k-1,1), gamma=(k-2,1,1). Use S=sum alpha_i a_i, T=sum gamma_j b_j and C_a=sqrt((S²-sum alpha_i a_i²)/(k(k-1))), with C_b defined similarly. The one-side payment factors from the earlier manuscript are H_a=sum_i (alpha_i-1)a_i sqrt(S/(S-a_i)), H_b analogously. The two possible residuals are ST/k-H_a C_b and ST/k-H_b C_a; any convex mixture lies between them.

Put d_a=1-s, d_b=2(1-t), so S=k-d_a, T=k-d_b. As k tends to infinity,

    ST/k=k-d_a-d_b+O(1/k),
    C_a=1-d_a/k+O(1/k²), C_b=1-d_b/k+O(1/k²),
    H_a=k-3/2+O(1/k), H_b=k-5/2+O(1/k).

The limits of the two residuals are 1/2+s=19/18 and 1/2+2t=15/14, both strictly above M=1. Thus for all sufficiently large k the unmodified two directional payments, including their exact square-root factors, cannot individually or jointly certify beta=2M term-by-term. Any proof in this family must use additional payments, aggregation, or a stronger argument.

## 4. A new exact aggregate reduction (open inequality)

On a mixed face let r<=t be the two vertex counts, with U the smaller part. Use the occupation notation in section 2 of the rearrangement manuscript: A_k=k! sum f_alpha, U_k=(k-1)! sum f_alpha S, P_k=(k-2)! sum f_alpha (S²-sum alpha_i a_i²). Define B_gamma=k! f_gamma for a fixed V occupation gamma with total k, T=sum gamma_j b_j, Q_2=sum gamma_j b_j². The entire signed mixed density is exactly the sum over V occupations of

    B_gamma [ beta A_k/k - 2 U_k T/k + P_{k+1}
              + A_{k-1}(T²-Q_2)/(k(k-1)) ].

At k=1 the final summand is zero; absent occupations have weight zero. This grouping uses each positive endpoint term exactly once. Applying AM-GM after, rather than before, summing the U occupations, define E=k U_k/A_k and F=(k+1)k P_{k+1}/A_{k+1} for A_k>0. A sufficient local inequality is

    G= E T/k
       -sqrt[(A_{k-1} A_{k+1}/A_k²) F (T²-Q_2)/((k+1)(k-1))]
      <= M.

It follows immediately by dividing the grouped density by A_k B_gamma/k. At k=1 (or k=r=t) use the all-ones occupation test instead. This exact reduction changes the order of the AM-GM and occupation sum; it is not the previously refuted pointwise payment. No proof of the displayed aggregate inequality in general is claimed here. Initial numerical explorations motivate it, but are not used in any theorem above. This is the remaining immediate research target.

## Status

Independent ACCEPT of the specified Agent47 companion; new exact family and strictly improved bound are analytical consequences of the two named companion results and require independent review. The all-support sharp M conjecture is unresolved. No additional original count, no external novelty clearance for the new companion asserted.
