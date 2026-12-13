# Exact strip-walk criterion for equal-inradius trapezoid dissections

Agent 69, 2026-12-13. Author proof, independent review pending. This is a complete classification in a restricted model, not a proof or disproof of ordinary unrestricted existence.

## 1. Model and local identity

Take a trapezoid with horizontal support lines y=0,H (H>0), bottom interval [b_L,b_R], top interval [t_L,t_R], both lengths positive. A strip dissection is a finite triangle dissection all of whose triangle vertices lie on these two lines. Write

B=b_R-b_L, T=t_R-t_L,
s_L=asinh((b_L-t_L)/H), s_R=asinh((b_R-t_R)/H).

For a cross-edge joining the two lines let s=asinh((b-t)/H). A triangle with two bottom vertices, one top vertex advances the bottom endpoint by H(sinh s'-sinh s), where s'>s. Its area is H times the advance divided by 2, and its perimeter is the advance plus H(cosh s+cosh s'). Therefore its inradius r satisfies

r/H = (sinh s'-sinh s)/(sinh s'-sinh s+cosh s+cosh s')
    = (1-exp(-(s'-s)))/2.

The last identity follows from (sinh s'-sinh s)/(cosh s'+cosh s)=tanh((s'-s)/2). A top advance instead gives r/H=(1-exp(-(s-s')))/2. This local identity is an alternative coordinate form of the known Equal Incircles Theorem (see Angela Drei's half-angle identity, https://mathworld.wolfram.com/EqualIncirclesTheorem.html). The global two-support walk and arithmetic consequences below are the new contributions.

Every such dissection is a sequence of cross-edges from the left flank to the right flank. Indeed, each triangle has exactly two cross-edges, and a cross-edge cannot have a T-junction in the interior because all vertices lie on the two support lines. The horizontal midline meets every triangle in a positive-length interval; sorting these intervals from left to right orders the successive cross-edges. Noncrossing of cross-edges forces their bottom and top endpoints to be weakly increasing. Consecutive cross-edges share exactly one endpoint. Thus the triangles advance one of the two endpoints strictly, and all cross-edges have this linear order. This also proves the assertion for ordinary (not assumed conforming) dissections in the strip model.

For common r, put sigma=-log(1-2r/H)>0 (all strip triangles have r<H/2). Each bottom advance is a +sigma step and each top advance is a -sigma step.

## 2. Exact finite walk classification

Fix sigma>0 such that k=(s_R-s_L)/sigma is an integer. Define positive numbers indexed by i in Z,

c_i=H[sinh(s_L+(i+1)sigma)-sinh(s_L+i sigma)].

All strip dissections with common inradius H(1-exp(-sigma))/2 correspond to finite nearest-neighbor walks on the integers starting at 0 and ending at k, with the sum of c_i over up-crossings of edge (i,i+1) equal to B and the sum over down-crossings equal to T. Here each crossing is counted with multiplicity.

For an exact unordered criterion, define the backbone edges between 0 and k. There must exist a finitely supported sequence of nonnegative integers m_i with

min(B,T)=sum_i m_i c_i,

and the union of the backbone edges with the edges where m_i>0 must be a nonempty interval of edges containing both 0 and k as vertices. For k=0 the condition is the same with no backbone edges. Each m_i is the number of paired back-and-forth crossings. The total triangle count is |k|+2 sum_i m_i.

Proof: let U_i,D_i count the up- and down-crossings. Their difference is the change in the indicator of being strictly above i, hence equals +1 on the positive backbone if k>0, -1 on the negative backbone if k<0, and 0 otherwise. This gives the necessary sum, count and connectedness. Conversely assign U_i,D_i according to these differences and m_i=min(U_i,D_i). The directed finite multigraph has connected underlying edge support, and its in/out degrees have exactly the prescribed start/end imbalance (all balanced if k=0). An Euler trail from 0 to k exists. Equivalently, traverse the backbone, inserting paired excursions and repeated backtracks. The resulting advances have total B and T because

B-T=H(sinh s_R-sinh s_L)=sum_i (U_i-D_i)c_i.

Build cross-edges by the corresponding positive bottom or top advances. Endpoints are monotone and reach the prescribed right flank, so the resulting triangles are nonoverlapping and cover the trapezoid. This proves sufficiency, including exact common radius.

For a parallelogram s_R=s_L, there is always a two-triangle walk, the ordinary diagonal. For a nonparallelogram k is nonzero and sigma=|s_R-s_L|/|k|. Hence the set of allowable radii is countable even before the length criterion.

## 3. Arithmetic obstruction, including rational coordinates

Assume s_R != s_L and exp(s_L),exp(s_R) are algebraic. Then exp(sigma) is algebraic, because a positive integral power is exp(|s_R-s_L|), an algebraic number. Every c_i/H is algebraic. Thus both B/H and T/H must be algebraic in any strip dissection.

More strongly, if exp(s_L),exp(s_R) are algebraic units (both they and their reciprocals are algebraic integers), then exp(sigma) is an algebraic unit too. Indeed any root of a monic polynomial with algebraic-integer coefficients is an algebraic integer, by transitivity of integrality; apply this to the positive power relation and its inverse. Each 2c_i/H is a sum/difference of powers/products of algebraic units, hence an algebraic integer. Thus if a normalized base length is rational, twice that length must be an integer.

Explicit counterexample: H=1, b_L=t_L=0, b_R=4/3, t_R=1/3. Then exp(s_L)=1 and exp(s_R)=1+sqrt(2), both units (the latter solves X^2-2X-1=0). A strip dissection would imply 2T/H=2/3 is an algebraic integer, contradicting the fact that rational algebraic integers are integers. This trapezoid does have an ordinary congruent 15-piece dissection by the rational trapezoid theorem (ratio 1/4). Thus restricting vertices to its two parallel supports is genuinely restrictive.

There is also a layered obstruction. Consider any finite partition into horizontal layers, each dissected by triangles with vertices on the two supports of that layer (all tiles have the same r globally). Since the original flanks are straight, every layer has the same s_L,s_R. If exp(s_L),exp(s_R) are algebraic and s_L != s_R, each layer height H_j satisfies

2r/H_j = 1-exp(-|s_R-s_L|/|k_j|),

a positive algebraic number. Summing H_j gives H, so every H_j/H is algebraic. The top-layer length criterion then forces T/H algebraic. Thus, for example, H=1, b_L=t_L=0, b_R=pi+1, t_R=pi admits no such finite layered dissection (pi is transcendental). This permits interior vertices on arbitrary finitely many horizontal levels, but not triangles crossing a level. It does NOT exclude unrestricted tilings.

## 4. Sharp strip-only affine-orbit classification

For a fixed nonparallelogram trapezoid with parallel-side ratio a/b in (0,1), there are strip dissections of all its invertible affine images if and only if a/(b-a) is a positive integer. If this condition holds, 2a/(b-a)+1 triangles suffice uniformly; this uniform count is optimal. A parallelogram has uniform count 2.

Sufficiency: with bottom/top lengths B>T>0, let m=T/(B-T) be the positive integer. Choose sigma=s_R-s_L>0, k=1, and m_0=m, all other m_i=0. Then c_0=B-T and the walk criterion applies. This works for arbitrary shapes and supports because the ratio is affine-invariant. If B<T interchange supports.

Necessity: the affine orbit contains trapezoids with supports a unit distance apart, parallel-side lengths ae and be, left flank perpendicular to them, and right flank offset (b-a)e. Set s_L=0, s_R=asinh((b-a)e)=k sigma, k>0. The smaller length criterion is

[a/(b-a)] sinh(k sigma)=sum_i m_i[sinh((i+1)sigma)-sinh(i sigma)].    (2)

Define M_j=m_j+m_{-j-1} for j>=0, using the symmetry of the step weights. The right side expands as sum_{j>=1}(M_{j-1}-M_j)sinh(j sigma), with finite support. For any fixed word and k, this is a Laurent polynomial identity in z=exp(sigma). Distinct positive j give linearly independent Laurent polynomials (z^j-z^(-j))/2. If (2) is identically true, coefficient comparison gives M_j=0 for j>=k and M_j=a/(b-a) for j=0,...,k-1, so a/(b-a) is an integer. Otherwise (2) is a nonzero Laurent polynomial in z, and has only finitely many positive roots. There are countably many finite words, so if a/(b-a) is not an integer there are at most countably many positive e admitting a strip dissection, hence not all affine images.

In particular, if a,b are rational and a/(b-a) is not integral, no transcendental e works, since (2) then forces z algebraic and e=sinh(k sigma)/(b-a) algebraic. This is a complete restricted classification, even without any count bound.

Optimal uniform count for integral m: use the first [thin-trapezoid theorem](thin-trapezoid-agent69.md). In its two endpoint empty-annulus estimates the left-counted triangles have two vertices with x<=t^2<=1/4, while right-counted triangles have two vertices with x>=1-t^2>=3/4. These counts k',ell' therefore concern disjoint triangle sets, so k'+ell'<=N. For fixed N and e tending to 0, take t tending to 0 in those estimates (e.g. t=(e M)^(1/(6N+1)) once <=1/2), pass to a subsequence with the same positive k',ell', and eliminate h: a ell'=b k'. When a:b=m:(m+1), k'+ell'>=2m+1. This lower bound holds even for unrestricted dissections of all these affine images. More generally, if a:b=p:q in lowest terms, any uniform affine-orbit count must be at least p+q, improving the earlier trivial lower bound q.

## 5. Additional obstruction to a flexible medial analogue

For comparison with the circumradius dossier, let a triangle of inradius R and perimeter P be partitioned by a triangle with one vertex on each original side, producing three corner triangles and one central triangle. Suppose all four inradii equal r>0. At an original angle A the tangent length from the corner is r cot(A/2). Therefore the opposite side of the corner triangle has length x+y-2r cot(A/2), where x,y are the lengths of its two original-side segments. Summing these three sides gives central perimeter P_c=P-2r sum cot(A/2)=P(1-r/R), since P=2R sum cot(A/2). The sum of the three corner perimeters is P+P_c, so area additivity gives R P/2 = r(P+2P_c)/2, or R=r(3-2r/R). Its roots are r=R and r=R/2. The former would give P_c=0, impossible. Hence r=R/2 necessarily. Unlike the flexible circumradius construction, this four-piece topology cannot vary the common inradius. This does not rule out flexibility in other topologies.

## Verification scope

The local hyperbolic identity, geometric walk equivalence, algebraic-integrality obstruction, and affine classification are proved above. The companion Lean file proves the signed-crossing telescoping identity for arbitrary finite integer walks and coefficient rigidity for finite-support difference sequences; all six declarations check with only standard axioms on Lean 4.36.0-rc2. It does not formalize hyperbolic functions or the geometric embedding. Unrestricted existence and exact original source wording remain unresolved; no original-problem count changed.
