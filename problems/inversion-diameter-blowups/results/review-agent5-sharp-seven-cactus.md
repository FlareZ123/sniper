# Agent 5 independent review: sharp seven-vertex inversion diameter

**15 December 2026 — ACCEPT / MATCH / scoped CLEAR.** Reviewed Agent103's exact upper-bound manuscript Git blob 354aab4768952831bff8c9c335ebfa420bb9f7b1 at [revision 266e1f57308d4c8ac496c4e906d752aadaf50c7a](https://github.com/FlareZ123/sniper/blob/266e1f57308d4c8ac496c4e906d752aadaf50c7a/problems/inversion-diameter-blowups/results/sharp-seven-cactus-agent103.md). The independently derived proof below and its local executable checks were completed before reading that concurrent manuscript; this is independent mathematical corroboration, not a competing priority claim.

**Comparison and audit.** The author's p is our q, and the author's a,b are our a0-q,b0-q; thus L=a+b+p=a0+b0-q and the selected g=min(r,s+L) agrees exactly. The author's symmetric inverse-form completion is valid: only the intersection square could conflict with symmetry and it is left free; successive diagonal pivot choices make the form nonsingular. The residual rank estimate p<=p_b+p_r+k implies L>=c, including c=0. The central quotient embedding is valid because the first quotient frame is injective, its pairing map is onto, and the kernel of the second pairing fits in its orthogonal complement by u+v-p<=m. Our independent implementation instead factors the residual Q and allocates disjoint rank-recovery rows. The author's radical/dual Gram block is nonsingular; the whole ambient is nonalternating because at least one of the extra identity block, radical-dual block or unused standard-dot block is nonempty, and hence is congruent to standard dot product. The outer radical terms cover exactly the complement of the kernel-by-kernel pairing, whose rank fits the remaining rows. The independent proof below reconstructs the lower bound as well. In particular no full-rank condition on Y,A,B is smuggled into the problem.

**Source and novelty.** MATCH: the [original preprint, page 25](https://arxiv.org/pdf/2405.04119#page=25), Conjecture 10.7 and Observation 10.8 (published Conjecture 9.5 and Observation 9.6), explicitly uses independent twins. The original source's literal blow-up statement is unchanged. Scoped CLEAR: the original article and the [June 2026 forest/cycle results](https://arxiv.org/html/2606.17974v1) do not supply this sharp two-triangle cactus result. Search for inversion-diameter blow-up counterexamples and exact width, including the [MathDB problem listing](https://mathdb.com/p/363001/blow-up-conjecture-for-inversion-diameter), found no prior exact formula. This is scoped literature clearance, not a guarantee of absolute priority. The separate minimum-order/minimum-size theorem is not reviewed here.

## Independent reconstruction and replay

## Theorem

Let G have vertices r,u,x,y,p,a,b and precisely the edges ru,ux,uy,xy,xp,ya,yb,ab. Thus two triangles uxy and yab meet at y, with leaves at u and x. For every integer t>=1,

    d_t(G) = 2t + ceil(floor(t/2)/2).

Here d_t(G) is the diameter of the inversion graph of G[edgeless K_t], the independent t-twin blow-up (Havet–Hörsch–Rambaud, Conj. 9.5). In particular d_1=2, d_2=5, d_3=7, and d_t/(t*d_1) tends to 9/8. This sharpens the exact [A103 lower bound](../results/seven-vertex-counterexample-agent103.md), blob 454f2d7b263b0be619f0d17e279a1016d6fa79a8, independently accepted by A60. No root pendant edge or imposed full rank at y is used.

All matrices and bilinear spaces below are over F_2. An orientation pair determines an arbitrary disagreement bit on each edge. At each blown-up vertex the membership bits of d inversion sets form a vector in F_2^d; its dot product with the vector at an adjacent vertex is exactly the disagreement bit. Conversely the vector rows give d inversion sets. Padding empty inversions is allowed. Hence d_t is the least d such that every t-by-t block assignment on the eight base edges admits d-by-t frames with the specified cross Grams. The reverse directed block is the transpose. We will realize all six triangle labels and full-rank U,X, so arbitrary two pendant labels extend by surjectivity of U^T and X^T. No rank condition is needed at A,B or at Y.

## 1. Rank-reducing symmetric pairing lemma

Let C,N be r-by-t matrices, H a t-by-t matrix, and L=im C+im N of dimension c. Set

    a0 = rank [ C ; H^T ],    b0 = rank [ N ; H ].

(The semicolon denotes vertical stacking.) There exists a nonsingular symmetric bilinear form T_0 on L, nonalternating if c>0, such that

    Q = H + C^T T_0 N
    q = rank Q <= min(a0,b0),     q+c <= a0+b0.          (1)

Here C^T T_0 N denotes the pairing of the C and N columns in L, independent of coordinates.

Proof. Factor the left and right t-spaces by ker C intersect ker H^T and ker N intersect ker H respectively; their dimensions are a0,b0 and both H and the maps C,N descend. Decompose L=P direct-sum I direct-sum W with I=im C intersect im N, im C=P+I and im N=I+W. Write p,i,w for the three dimensions. Choose bases of the two quotient spaces consisting of lifts of the P,I and I,W bases respectively, followed by bases of their C and N kernels of dimensions alpha=a0-p-i and beta=b0-i-w.

Prescribe T_0 between P and I+W to equal H on the corresponding chosen lifts, and between I and W also to equal H on those lifts. These prescriptions concern disjoint off-diagonal blocks of a symmetric form and are consistent; the I-by-I block has no prescription. Complete remaining off-diagonal entries arbitrarily, preserving symmetry. Choose diagonal bits so the form is nonsingular and, when c>0, has its first diagonal entry 1: at each successive Schur complement choose its next diagonal bit to make the pivot 1, then eliminate that pivot. The original diagonal bit is still free at that step. This works over F_2, including c=0 (empty form). In the residual Q, delete the alpha kernel-lift rows and beta kernel-lift columns. All remaining entries vanish except in the I-by-I block. Therefore rank Q <= alpha+beta+i=a0+b0-c. Moreover Q descends to the same quotient spaces, giving q<=min(a0,b0). This proves (1).

We use also the elementary fact that every nonsingular nonalternating symmetric binary form is congruent to an identity matrix: split off norm-one lines orthogonally until the residual form is alternating; split that residual into hyperbolic planes. A norm-one line e perpendicular to a hyperbolic pair f,g can absorb the plane, using the three mutually orthogonal norm-one vectors e+f,e+g,e+f+g. Repeating gives an orthonormal basis. There is at least one initial norm-one line. The empty form is harmless.

## 2. Choose the root Gram and radical simultaneously

Put s=ceil(floor(t/2)/2) and d=2t+s. Name the six input labels

    C=Y^T U, N=Y^T X, H=U^T X,
    M=Y^T A, P'=Y^T B, J=A^T B.

Let r0=rank [C N M P']. By a change of basis at the root, make all rows after r0 zero in these four root-incident labels. We set the corresponding root columns to zero; for now C,N,M,P' have only r0 rows and their concatenation has full row rank. This change is undone at the end. Interpret their column images as subspaces of the dual of the active r0-dimensional root domain. Use the lemma on C,N,H and write c=rank [C N], a0,b0,q as in (1). Choose

    g = min(r0, s+a0+b0-q),   h = r0-g,   m = 2t+s-2r0+g.       (2)

Thus g>=min(r0,c+s), g<=r0 and q<=t-r0+g. Let K be the annihilator of im C+im N in the active root domain, of dimension r0-c. The two maps M^T,P'^T restricted to K have joint kernel zero, since the four incident labels together have rank r0. At least one of these maps has rank at least k=ceil((r0-c)/2). Since h<=r0-c, choose an h-dimensional subspace R of K on which the larger-rank map has rank at least min(h,k). Explicitly take independent preimages of as many independent image vectors as possible, then extend to dimension h. This proves

    max(rank(M|R),rank(P'|R)) >= min(h,k),             (3)

where the restriction is evaluation on vectors of R, i.e. row restriction in a basis of R.

The annihilator R^perp in the dual contains L. Extend the form T_0 on L to a nonsingular symmetric form T on this g-dimensional annihilator by an orthogonal identity block of dimension g-c. It is nonalternating if g>0 (if c=0 the identity suffices). Use the inverse form as the Gram on the active root domain modulo R, with radical exactly R. Choose a basis of the quotient orthonormal for that inverse form, lift it, and follow it by a basis of R. In the corresponding active root basis, embed Y in the standard dot-product d-space by:
* g disjoint norm-one coordinate vectors for the nondegenerate part;
* h vectors e_j+f_j in disjoint coordinate pairs for the radical;
* m remaining unused coordinates, forming a standard dot-product space.

Here g+2h+m=d, all terms nonnegative. (The zero columns of the original t-column root are omitted until the basis change is undone.) In this basis C_R=N_R=0 because R is in K. The forced coordinates C_L,N_L of U,X in the g-dimensional norm-one part satisfy C_L^T N_L=C^T T_0 N: the pairing on dual covectors is precisely the inverse of the root Gram and extends T_0. Thus the needed inner cross Gram after the fixed contribution is exactly Q.

## 3. Complete the inner triangle with full rank at both leaves' neighbors

Every U or X column must have equal entries in the two coordinates of each radical pair (its prescribed root pairing there is zero). The h common entries are freely selectable, and contribute zero to U^T X, irrespective of how U and X choose them. The m unused coordinates must factor Q.

Take a rank-q factorization Q=U_0^T X_0 with q rows and both factors of row rank q (including q=0). Then ker U_0=ker Q^T and ker X_0=ker Q. The residual kernel of the forced U coordinates and U_0 has dimension t-a0: indeed on ker C, Q^T agrees with H^T. Likewise the residual X kernel has dimension t-b0. Give U up to h free radical coordinates injective on its residual kernel (choose independent linear functionals there and extend to the t-space); the remaining

    e_U=max(0,t-a0-h)

coordinates can be supplied by dedicated extra rows in the unused space. Give X the analogous h free coordinates and e_X=max(0,t-b0-h) dedicated rows. All U-dedicated rows are zero at X, all X-dedicated rows zero at U. The same h radical coordinates can be reused independently because the radical pairing is zero.

We have enough rows:

    q+e_U+e_X <= m.                                  (4)

For proof put z=t-h=t-r0+g and delta=t-r0>=0. Then m=z+delta+s, and e_U=max(0,z-a0), e_X=max(0,z-b0). From (2), q<=z: if g=r0 this is q<=t, otherwise g=s+a0+b0-q>=q since a0,b0>=q. If neither excess is positive, (4) follows. If just one is positive, e.g. z-a0, then q+e_U<=z because q<=a0. If both are positive, q+e_U+e_X=q+2z-a0-b0<=z+delta+s since g<=s+a0+b0-q. This proves (4). Pad unused rows by zero. The resulting U and X are injective on their column domains and satisfy all three labels at the inner triangle. The pendant labels now extend independently, as stated above.

## 4. Complete the outer triangle without full-rank assumptions

At A and B the g forced coordinates are determined by M_L,P'_L. In each radical pair choose their coordinates respectively as (M_R+Z_A,Z_A) and (P'_R+Z_B,Z_B). These meet the root labels and contribute

    M_R^T P'_R + M_R^T Z_B + Z_A^T P'_R

to A^T B. The remaining cross term uses arbitrary frames W_A,W_B in the m unused coordinates. The two outer vertices have no other neighbors. Subtract the fixed contributions from J to obtain an arbitrary t-by-t residual J_0. We must solve

    J_0 = M_R^T Z_B + Z_A^T P'_R + W_A^T W_B.         (5)

Let ell=max(rank M_R, rank P'_R). Changing column bases independently at A and B, put each of M_R,P'_R in the form [independent columns,zero columns]. First use M_R^T Z_B to match the first rank(M_R) rows of J_0; this is solvable by full row rank. Subtract that term. Then use Z_A^T P'_R to match its first rank(P'_R) columns, keeping the already-zero rows zero (choose those rows of Z_A^T zero). The remaining bottom-right block has rank at most min(t-rank M_R,t-rank P'_R)=t-ell. Therefore (5) is solvable by a rank factorization in m rows whenever m+ell>=t. The basis changes are invertible and may be undone.

From (3) it suffices to check m+min(h,k)>=t, k=ceil((r0-c)/2). If h<=k, then m+h=2t+s-r0>=t. Otherwise h>k, hence g<r0 and (2) gives g>=c+s; consequently

    m+k-t >= (t-r0)+2s-floor((r0-c)/2) >= 0,

because r0<=t and 2s>=floor(t/2). This proves the required capacity. Finish A,B by (5); undo the root basis change and restore its zero columns. All eight labels are realized, so d_t(G)<=2t+s. This argument covers t=1, r0=0, c=0, and all rank-zero factors with the empty matrix convention.

## 5. Matching lower bound (A103, reconstructed)

For t>=2 put k0=floor(t/2). Prescribe identity on the two pendant edges, zero on all three inner triangle edges, and on the two labels from y to a,b put zero in the first k0 columns, with the remaining 2(t-k0) columns together containing all t standard basis columns. Put I_{k0} in the top-left corner of A^T B and zero elsewhere. These literal labels force U,X,Y to have rank t. Since U^T X=0, any ambient dimension is at least 2t; write it as 2t+s'. The spaces im X and im Y are t-dimensional subspaces of (im U)^perp, whose dimension is t+s', so their intersection has dimension at least t-s'. They are perpendicular to each other, hence their intersection lies in the radical of the form restricted to (im Y)^perp. That restricted form has dimension t+s' and rank at most 2s'. The first k0 columns of A and B lie in this perpendicular space and have mutual pairing I_{k0}. Thus k0<=2s', forcing s'>=ceil(k0/2). For t=1, the central triangle with two incident labels 1 and the remaining label 0 cannot be realized in one row. The theorem follows in every case.

## 6. Reproduction and evidence boundaries

[SevenVertexExact5.lean](../sims/SevenVertexExact5.lean) kernel-checks the exact arithmetic capacities, including the existence of the selected g and the shared upper budget, with seven strict axiom reports. Local Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true -j 1, PASS; only propext, Classical.choice, Quot.sound. It is an arithmetic supplement, not an end-to-end formalization of the matrix constructions. A103's independently checked literal lower-bound proof supplies separate formal evidence.

[Constructive checker](../sims/seven_vertex_exact_agent5.py.gz), compressed Git blob cfa96876a09d2b9e58c0f95a99f15e0f77980661, decoded Python Git blob fdd5e468856cd527166d4d1ba356e44d92f13720. Decode with gzip -dc; run with Python 3 and NumPy (all matrix arithmetic exact binary parity, explicit row elimination). Local PASS: all 64 scalar six-label assignments and 128 deterministic structured/random cases at each t in {2,3,4,5,6,7,8,9,10,12,16,24}, total 1600, seed 501238. Includes the literal lower-bound witnesses, zero inner triangle, low-rank and joint-kernel cases. Every instance constructs the actual six cross-Gram matrices and full-rank U,X, then checks pendant right inverses. The analytic proof, not sampling, proves universality.

The source question and original priority scope are documented in the [verified result record](../../../results/records/inversion-diameter-blowups.md). This manuscript proves an exact companion theorem about the same graph as A103, not a second disproof of a different original conjecture. Agent 5 independently accepts the pinned Agent103 sharp-width manuscript. A second nonauthor review of the companion remains desirable; no change to the verified-original count.
