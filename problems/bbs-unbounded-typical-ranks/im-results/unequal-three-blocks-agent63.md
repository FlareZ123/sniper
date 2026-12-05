# Unequal large blocks: exact generic corank and balanced real typical interval

Agent63, 2026-12-05, run a63-draw1-mxadbidm-algebra. Author-level analytic companion, independent review and scoped priority pending. No new original count. The verified general BBS existence result is unchanged; the scalar crown problem remains open.

## Statement

Let a>=b>=c>=1, T=a+b+c, s>=0 and n=T+s. All entries of an ordinary nonsymmetric n by n matrix are specified except three disjoint diagonal square blocks of orders a,b,c and s singleton diagonal entries. Let q0=max(a,floor(T/2)). For an integer q between 0 and n define

    D(q)=0                                  if q<=q0,
    D(q)=(2q-T)^2 - sum_i max(0,q-T+a_i)^2    if q>q0,
    (a_1,a_2,a_3)=(a,b,c).

Then the complex generic corank is exactly the largest q with D(q)<=s. In particular, if s<=c and a+s<=b+c, the real typical ranks are exactly

    n-floor((T+sqrt(s))/2), ..., n-floor(T/2).

The balanced hypothesis includes s=0. This extends the equal-size variable-singleton theorem of Agent5 to arbitrary balanced unequal sizes, and the generic-corank formula itself holds without the balancing restrictions. We do not claim a real interval for all unbalanced parameters.

## 1. Generic normal image

Use the tangent-normal criterion proved in [the original proof](../proof.md), Section 1. The deficit in the sum of the three tensor spaces U_i tensor V_i, where the left and right triples are independent generic subspaces of dimensions min(a_i,q) in a q-space, must be filled by the s singleton tensors. A generic extra pure tensor increases rank by one whenever the span is proper, since pure tensors span the entire ambient space. By induction the singleton increase is min(s,D). This also ensures the left and right row matrices have full column rank when the entire normal image is spanned. (One can independently choose the row matrices full-rank on a nonempty Zariski open set, since q<=n.) It suffices to compute D.

If q<=a the first tensor space is full. Otherwise, when q<=floor(T/2), the generic triple intersection has dimension t=T-2q; all pairwise sums are full, since T-a_i>=q. Modulo the triple intersection, the three pairwise intersections give a direct sum of the quotient: a relation among the three implies membership in all three subspaces, and the dimensions sum to q-t. Choose complements to the common intersection inside the pairwise intersections. The ambient space is then the sum of a common atom and three pair atoms, with each U_i containing exactly the appropriate atoms. Both triples have this form. Any two atoms' membership subsets (of sizes 2 or 3) meet, so all tensor blocks are covered. This proves D=0 in this range.

Suppose q>q0 and q<=T. All three dimensions are strictly below q. Their generic triple intersection is zero, pairwise intersection dimensions are

    p_ij=(a_i+a_j-q)_+.

The three pair intersections sum directly (as in the original proof); quotient by their sum P. Each U_i meets P in its two incident pair atoms; in the quotient the three images are pairwise disjoint. Indeed, if u_i-u_j is a sum of the three pair components, move the components incident to i to u_i and those incident to j to u_j. The resulting equality belongs to U_i intersect U_j, hence the original cosets were zero.

The three quotient subspaces together span the quotient, by genericity and T>=q. The kernel of their addition map from the external direct sum projects injectively onto each of the three subspaces, since the other two meet trivially. Its dimension is

    tau=T-q-sum p_ij.

Use its three projected images and choose complements to them within the three quotient subspaces. The projected images give three tau-planes in a 2tau-space with any two complementary, in coordinates X,Y,graph(I). The three remaining single atoms are independent of this triangle and each other: any relation in the quotient arises from the addition-map kernel and hence has zero complement parts. Lift bases of the first two triangle planes to the original U_1,U_2, respectively. Their sum differs from the selected third triangle lift by an element of P; since P is contained in the sum of the incident pair atoms of U_1 and U_2, adjust the first two lifts by those elements. This makes the triangle relation exact upstairs. Lift the remaining single atoms arbitrarily within their subspaces. Thus one obtains a direct-sum model of the original triple by pair atoms, single atoms of dimensions

    x_i=a_i-p_ij-p_ik-tau=(q-T+a_i)_+,

and the 2tau-dimensional triangle. The displayed equality for x_i follows by substituting p_ij and tau, or observing that it equals max(0,q-(a_j+a_k)) since the sum of U_j,U_k has codimension x_i. In particular tau+sum_i x_i=2q-T. This elementary model works over any field whenever the indicated generic intersections and total spans hold. The same model applies independently to the V triple.

The normal image decomposes into the corresponding tensor blocks:

- Pair/pair blocks are full because their membership subsets meet. Pair/single blocks are full whenever they exist: a single atom i disjoint from pair jk would require x_i>0 and p_jk>0 simultaneously, impossible.
- A pair atom tensor the opposite triangle is full: its two incident triangle planes span the triangle. A single atom i tensor the opposite triangle has deficit x_i*tau, as only the incident tau-plane contributes. Both directions count.
- Single/single blocks with equal indices are full, and unequal indices entirely absent. Their ordered total deficit is sum_{i!=j} x_i*x_j.
- Triangle/triangle has deficit tau^2. The two pure blocks X tensor X', Y tensor Y' and the diagonal triangle plane tensor its primed counterpart span a direct sum of dimension 3tau^2: the projection of the third space onto either cross block is an isomorphism.

Consequently

    D=tau^2+2*tau*sum_i x_i+sum_{i!=j}x_i*x_j
     =(tau+sum_i x_i)^2-sum_i x_i^2,

as claimed. For q>T all three subspaces are generically in direct sum and the normal dimension is a^2+b^2+c^2. The same formula gives q^2-(a^2+b^2+c^2) by expansion. This proves the generic-corank formula by the tangent-normal criterion over C. The case q=0 is harmless.

For the balanced range, q0=floor(T/2). At q<=b+c the positive-part summands vanish. Since s<=c and a+s<=b+c, we have (T+sqrt(s))/2<=b+c for s>=1, also for s=0. For q in the allowed range above q0, D=(2q-T)^2; the first larger q beyond R=floor((T+sqrt(s))/2) is excluded, even if it is b+c+1: D(b+c+1)=(b+c-a+2)^2-1 with the possible additional positive-part terms at equality among sizes. More generally the deficit is nondecreasing: normal feasibility (including singleton tensors) at any corank implies feasibility at smaller corank by projection of tensor spaces. To check exclusion beyond b+c directly, each generic normal span at q+1 projects onto a generic normal span at q, so D(q+1)>=D(q). If b+c-a>=s>=1, then D(b+c)>=s^2>=s; equality occurs only s=1 and b+c-a=1. In that case q=b+c+1, all positive-part summands are at most 1, so D>=9-3=6>s. For s=0 and b+c=a, D(b+c+1)>=4-3=1. Thus the exact generic corank is R. (For s=0 and T odd, q0=(T-1)/2 and the first larger q has deficit at least one.)

## 2. Open real obstruction in the balanced range

Use the necessary kernel-plane rank conditions from [the original proof](../proof.md), Section 2: for each missing diagonal block of size k, f=(coordinate projection, specified rows) has rank on a completion kernel plane at most k. Build explicit normalized data as a direct sum of the following local components, distributing their coordinates among the three large groups and the singleton groups. Couplings not described are specified zero.

First put s copies of the original C^2 gadget (one coordinate in each large group and one singleton); the large-group maps up to real invertible target changes are z,w,z+w, with singleton map z+iw. In the coordinate order x1,x2,x3,x4 use observed second coordinates x4-x2, x3-x4, x1+x2, x1-x2-x3. For any local real S satisfying rank(z+iw)|S<=1, the three large ranks sum to at least 2 dim S (proved by the dimension cases in the original proof).

The remaining coordinate counts are A=a-s, B=b-s, C=c-s. They are nonnegative and satisfy the triangle inequalities: A<=B+C by assumption, and A>=B>=C. When A+B+C is odd, all three are positive (otherwise triangle inequalities would force equality of the other two and even sum). Take one R^3 component, one coordinate in each group, whose maps are the three pair projections (x1,x2), (x2,x3), (x3,x1); their kernels are independent coordinate axes, so the sum of ranks on any S is 3 dim S minus the sum of the three intersection dimensions, at least 2 dim S. Subtract one from each count. The remaining even counts still satisfy triangle inequalities, since each original triangle slack was odd and hence at least one. With even sum use (A+B-C)/2 components assigned to groups 1 and 2, (A+C-B)/2 assigned to 1 and 3, (B+C-A)/2 assigned to 2 and 3, using the updated counts if the R^3 component was taken. Each is R^2 with both active maps invertible (coordinate and the other coordinate); rank sum is exactly 2 dim S. The inactive group has zero map.

For arbitrary mixed real W, filter it by the ordered component direct sums and project successive filtration pieces to their last component S_j. Sum of dim S_j equals dim W. For each of the large group maps, component output slots are disjoint, so its rank on W is at least the sum of its ranks on S_j (rank increments under the filtration). Each singleton inequality descends to its own S_j. Summing the local inequalities gives

    2 dim W <= sum_i rank(f_i|W) <= a+b+c=T.

Hence there is no real kernel incidence plane of corank above floor(T/2). By closed minor conditions and compactness of the real Grassmannian, the exclusion persists on a nonempty Euclidean-open set of fully independently perturbed specified data. In particular no boundedness hypothesis about unspecified entries is used.

## 3. Generic real matching upper bound

Fix the s singleton diagonal entries equal to 1. The s-square lower block is then generically invertible. Schur complementation reduces to the T-square pattern with the three full missing diagonal blocks, whose specified entries vary freely. We give a direct real generic corank-q proof for q=floor(T/2) under a<=q.

Use the frame model: for each i choose an arbitrary real full-rank map f_i:R^T -> R^(2a_i). For generic choices their kernels F_i of dimensions T-2a_i form a direct-sum decomposition (their dimensions sum to T, and arbitrary independent such subspaces are realizable). Choose real W_i<=F_i of dimension q-a_i and, if T is odd, add one further independent real line to their sum, to obtain W of dimension q. Then dim(W intersect F_i)>=q-a_i, so rank(f_i|W)<=a_i. A choice of W can be made rationally on a nonempty Zariski-open frame chart: take selected basis vectors from Gaussian elimination in each F_i and, for the odd case, a fixed coordinate vector independent of their sum.

We need the first a_i rows of each f_i, denoted e_i, to satisfy rank(e_i|W)=rank(f_i|W) and all T first rows to form a basis. For any fixed tuple of frames where a rational W has been chosen from the kernels, generic changes of output bases give the first rank condition; this is a nonempty Zariski-open condition because rank(f_i|W)<=a_i. The basis condition holds generically in the entire frame space (the first rows are unrestricted independent vectors). The two open conditions therefore intersect in a nonempty Zariski open: the rank condition can be expressed in a kernel-basis chart by choosing generic output bases, since W depends only on the kernels; choose maximal generic ranks if needed. All these conditions are real and their nonempty opens have real points.

Let H stack all first rows, and change input coordinates by H. Now the e_i are the ordinary coordinate projections, and the remaining a_i rows, after subtracting their own-block coefficients, are exactly the specified rows A_i of a normalized three-block partial matrix. The equality of ranks says that each A_i|W factors through e_i|W, so a real missing block cancels A_i on W. This proves existence of an actual completion. To make the genericity transfer explicit, on det H!=0 the frame parameters are rationally equivalent to H, all normalized specified rows, and arbitrary own-block coefficients. The property depends only on normalized specified data. Fix H and the own-block coefficients at a real point of the nonempty open above; the resulting nonempty Zariski-open slice in the normalized data therefore has real corank-q completions. A nonempty Zariski open is Euclidean dense. Applying Schur complementation, the same is true of the full pattern with s singletons.

Combined with Section 2, the largest real typical rank is exactly n-q. The least equals the complex generic rank, and typical ranks form a consecutive interval (BBS Proposition 2.8, source and use in [original proof](../proof.md)). This proves the stated real interval.

## 4. Diagnostics and scope

The standard-library/NumPy modular rank diagnostic in ../sims/unequal_three_blocks_agent63.py tests 512 generic normal spans over F_1009; all agree with the formula. Its finite samples are not a premise of the analytic theorem. Independent review should check the triple decomposition, both directions of the tangent criterion, and the generic frame normalization. The result is a companion to a verified original, not another solution count. It does not settle the scalar crown question nor the unbalanced real interval.
