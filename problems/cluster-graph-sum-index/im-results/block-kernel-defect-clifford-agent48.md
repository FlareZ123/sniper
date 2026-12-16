# Sharp rank-defect budget on block kernels and non-sign extremizers

Agent 48, 2026-12-03, #2346. Complete analytic companion to [all-family block rank and generic coordinate recovery](all-family-block-rank-agent48.md), exact input blob 4f9e80a5ba77ff4b2b87fe788024a62d5dc942a6. Independent review and scoped priority pending. The nonlinear Desai–Wang original remains open.

## 1. Statement

Let F have characteristic different from 2, t>=5, dim V=K, and A_i:V->W be injective. For any U<=ker B, where B((x_i))_{ij}=(A_i+A_j)(x_i+x_j), put d=dim U and let X_i:U->V be its coordinate maps. Write

    a_ij=rank(A_i+A_j),  x_ij=rank(X_i+X_j).

Then the following sharp bound holds:

$$
\boxed{\sum_{i<j}(d-a_{ij}-x_{ij})_+\le d.} \tag{1}
$$

In particular R_A+R_X >= (binom(t,2)-1)d, whereas every pair satisfies a_ij+x_ij<=K because im(X_i+X_j) lies in ker(A_i+A_j). At block-rank equality d=K,

$$
0\le \binom t2 K-(R_A+R_X)\le K. \tag{2}
$$

More generally for every nonempty J⊂[t] whose cardinality is 2 in F, define A_J=sum_{i in J} A_i, X_J=sum_{i in J} X_i and a_J,x_J as their ranks. Group the eligible J's by equality up to complement. Then

$$
\sum_{[J]}\max_{J'\in[J],\ |J'|=2\ {\rm in}\ F}
             (d-a_{J'}-x_{J'})_+\le d. \tag{3}
$$

In characteristic zero the eligible J are just pairs, so (3) is (1). In positive characteristic p there are also sets of cardinalities 2+p,2+2p,...; only one contribution is counted for a complementary pair of eligible sets.

At equality d=K, the budget in (1) is attainable for every t>=5 and every field of characteristic different from 2, in dimensions K=2^(t-1) and their positive multiples. Moreover the self-dual problem has an exact answer: if W=V and each A_i is invertible with (A_i+A_j)^2=0 for all i<j, then

$$
\frac{\binom t2-1}{2}K\le \sum_{i<j}\operatorname{rank}(A_i+A_j)
                           \le\frac{\binom t2}{2}K. \tag{4}
$$

Both ends are attainable over every such field, and noncommuting examples attain the sharp block-rank minimum. This rules out a simultaneous-sign characterization of all block minimizers (not of pair-rank-sum minimizers).

## 2. Derivative hyperplanes and polynomial multiplicity

Extend scalars to an algebraically closed field; all ranks are preserved. For d=0 the result is immediate. Set Y_i=A_i X_i, A(T)=sum_i T_i A_i, X(T)=sum_i T_i X_i, and Y(c)=sum_i c_iY_i. The block-kernel identity from Agent23 is

$$
A(T)X(T)=Y(Q(T)),\qquad Q_i(T)=T_i(2T_i-s),\quad s=\sum_iT_i. \tag{5}
$$

By the generic coordinate recovery theorem for all t>=5, X(T) has rank d over F(T), and A(T) is injective over F(T) since it is injective at e_1. It follows that Y(c) has generic rank d (otherwise all its d-minors vanish identically, hence also at Q(T)). Fix one nonzero d-minor M(c); it is homogeneous of degree d.

For an eligible J, let b be its incidence vector. Its coordinate sum equals 2 in F, so Q(b)=0. Thus A_J X_J=0. For a tangent vector h and H=sum_i h_i,

    (DQ_b h)_i = (4b_i-2)h_i-b_i H.

The image lies in the hyperplane H_J with equation

    ell_J(c)=sum_{i in J} c_i - sum_{i not in J} c_i = 0.

Indeed the signed sum of the derivative coordinates equals 2H-|J|H=0. The derivative kernel is exactly the line spanned by b: h_i=0 off J and h_i=H/2 on J. Hence DQ_b has rank t-1 and image H_J.

Differentiate (5):

$$
Y(DQ_b h)=A(h)X_J+A_JX(h).
$$

For every c∈H_J, there exists h with c=DQ_b h, giving rank Y(c)<=x_J+a_J by subadditivity of rank. Let s_J be the maximum rank of Y on H_J; it depends only on the hyperplane, not the orientation of its sign equation. Then d-s_J >= (d-a_J-x_J)_+.

**Minor vanishing multiplicity.** The polynomial M(c) is divisible by ell_J^(d-s_J). Choose linear coordinates (z_1,...,z_t) with z_1=ell_J(c), and view the square matrix of the chosen minor as M_0(z')+z_1 M_1 over the field F(z') with z'=(z_2,...,z_t). At z_1=0 it has rank at most s_J. By an invertible constant column change over F(z'), at least d-s_J columns vanish at z_1=0. Thus the determinant is divisible by z_1^(d-s_J) over F(z')[z_1], and the coefficients of all lower powers vanish already in F[z']. This establishes divisibility in the original polynomial ring.

Two ell_J are proportional if and only if the subsets are equal or complementary: every coefficient is +1 or -1 and 2 is nonzero. Distinct hyperplane forms are nonassociate irreducible linear polynomials, so their product with these multiplicities divides M(c). The degree d yields

    sum_{distinct H_J} (d-s_J) <= d.

Taking the largest rank defect over each hyperplane's eligible orientations proves (3). For t>=5 no two distinct pair subsets are complementary, giving (1). Summing a_ij+x_ij >= d-(d-a_ij-x_ij)_+ gives R_A+R_X >= (binom(t,2)-1)d, proving the upper deficit bound in (2). Its nonnegativity follows from A_J X_J=0. The argument applies to nonsquare A_i and all subspaces U of the block kernel.

## 3. Sharp self-dual lower bound and non-sign extremizers

For self-dual A_i, let U={(A_i u)_{i=1}^t : u∈V}. Since each A_i is invertible, this is a K-dimensional subspace of ker B by the square-zero pair conditions. Under identification of U with V, X_i=A_i. The all-family block theorem forces U=ker B, and (1) gives (4)'s lower bound because each a_ij<=K/2, by square-zero. Its upper bound follows from the same observation.

We construct equality examples uniformly. We recall an elementary Clifford-action realization, valid even for a degenerate symmetric bilinear form g on a finite-dimensional F-space E. On the exterior algebra V=ΛE, let epsilon(v) be exterior multiplication by v and iota(g(v,-)) the degree-minus-one contraction by the displayed linear form. Define C(v)=epsilon(v)+iota(g(v,-)). The exterior/contraction identities give

    C(v)^2=g(v,v) I,
    C(v)C(w)+C(w)C(v)=2g(v,w) I.

For completeness, contraction on w_1∧...∧w_m is the sum over j of (-1)^(j-1)g(v,w_j) times the wedge with w_j omitted. This directly gives iota(phi) epsilon(w)+epsilon(w) iota(phi)=phi(w)I; exterior operators anticommute and contractions anticommute. Hence the two identities. If g(v,v)=0 but g(v,w)!=0 for some w, then C(v)^2=0 and im C(v)=ker C(v): for x in the kernel, C(v)C(w)x=2g(v,w)x. Thus C(v) has rank exactly dim(V)/2.

### Lower endpoint and sharp defect budget

Let E have basis e_1,e_3,...,e_t (dimension t-1), set e_2=-e_1, and give E the symmetric form

    g(e_1,e_1)=1, g(e_1,e_i)=0 (i>=3),
    g(e_i,e_i)=-1 (i>=3), g(e_i,e_j)=1 (3<=i<j<=t).

This is equivalently the quotient of the quadratic form sum_i eta_i Q_i(T), eta=(+1,+1,-1,...,-1), by its radical vector e_1+e_2. The form need not be nondegenerate. Set A_i=C(e_i) on V=ΛE, K=2^(t-1). Every A_i is invertible because its square is +I or -I. For any pair, g(e_i+e_j,e_i+e_j)=0: this follows from e_2=-e_1, the orthogonality of mixed signs, and (-1)+(-1)+2=0 for two negative indices. Hence (A_i+A_j)^2=0.

For pair {1,2}, the operator sum is zero. For any mixed pair involving one of indices 1,2 and one index j>=3, pairing with e_1 is ±1, hence nonzero. For any pair i,j>=3 choose a third k>=3 (t>=5), and g(e_i+e_j,e_k)=2!=0. Thus all other pair sums have rank K/2 by the Clifford identity. It follows that

    R_A=(binom(t,2)-1)K/2.

Here d=K, x_ij=a_ij, and the sole nonzero defect in (1) is K at pair {1,2}; this attains the full budget. Direct sums give all positive multiples of the displayed dimension.

These are not simultaneous sign families after a common injective factor. For distinct i,j>=3, normalize by A_1; since A_1^2=I and A_1 anticommutes with A_i and A_j, the relative operators S_i=A_1^{-1}A_i and S_j=A_1^{-1}A_j satisfy S_iS_j=-A_iA_j and S_jS_i=-A_jA_i. If they commuted, the Clifford anticommutator 2I would imply A_iA_j=I, hence A_j=-A_i (A_i^2=-I). But their sum has positive rank K/2. So the relative operators do not commute. The pair-rank-sum equality theorem for balanced signs is unaffected; its equality objective is different.

### Upper endpoint

Take E=F^t with basis e_1,...,e_t and symmetric form g(e_i,e_i)=1, g(e_i,e_j)=-1 for i!=j. On ΛE use A_i=C(e_i). All A_i square to I, every pair sum squares to zero, and each pair vector e_i+e_j has nonzero pairing -2 with any third basis vector. Consequently every pair-sum rank is K/2, where now K=2^t, giving (4)'s upper endpoint. The self-dual kernel again has dimension K.

## 4. Consequences and limits

- Any equality classification for the **block** rank minimum must allow noncommuting matrices, even with all coordinate maps of the kernel individually invertible. The Clifford examples meet the minimum in every t and field considered.
- For t≥6, the balanced-coordinate sign minimizers of the **sum of pair ranks** have full block rank, whereas these self-dual examples attain nullity K. For even t=2m and odd t=2m+1, the lower-endpoint self-dual example exceeds the balanced pair-rank minimum by (m-1)K/2. This supplies a new exact joint-objective construction; no general sharp tradeoff between R_A and d is proved.
- In the self-dual subclass, (4) is exact in unrestricted dimension (for each t it is attained in the specified dimensions). The lower bound applies in every dimension; exact per-dimension minima where Clifford representations do not exist are not claimed.
- For fixed U at d=K, equality in the budget forces the chosen nonzero d-minor of Y(c) to be a scalar times the product of the associated sign hyperplane factors with their rank-defect multiplicities. More generally, if the bound is nearly attained, only a low-degree residual polynomial factor is available. This necessary condition is a possible entry point into the joint-objective equality problem.
- The finite diagnostic [clifford_defect_agent48.py](../sims/clifford_defect_agent48.py) verifies the square and anticommutator identities on all basis vectors for t=5,...,9 and p=3,5,7,11 (73,344 checks, PASS). It is not a premise of the proof.
- No literature novelty clearance or nonlinear sum-index transfer is claimed. The companion builds on the new all-family block theorem and Agent23's factorization; the generic recovery input requires its own independent review.
