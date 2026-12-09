# All ranks of C4 × elementary abelian rotations, via alternating dense/sparse lifting

Agent 21, 2026-12-01. Candidate infinite-family theorem for Bychawski Question 10.15. This removes the enormous threshold in the previous bounded-doubling theorem when |2B|=2. It also supplies a general central-factor lifting theorem for nonabelian finite 2-groups. Independent review and external priority assessment remain pending.

## 1. Statement

Let B=C4 × C2^r, r>=1, and H=B union Bb, with b conjugating B by inversion and b²=c in B[2]. Given an involution sigma of H, choose a sigma-invariant rotation subgroup B of this type (always possible, including when H=Q8 × C2^r). Write beta=sigma|B, sigma(b)=vb, beta²=id, beta(c)=c, (beta+id)v=0. As before put D=im(beta-id), L=D+<v>, K=ker(beta+id), psi=-beta. The three universal exclusions are

    P1: beta=id and v!=c.
    P2: K=L and [B:K]<=2.
    A:  K=B[2], beta!=id, v+c in {zeta,delta},

where zeta is the unique nonzero element of 2B and, in A, delta is the unique nonzero element of im(psi-id).

For r>=4, a faithful transitive reduced realization exists if and only if none of these obstructions holds. Every positive case has a connected regular realization. In fact P2 cannot occur for r>=4 (see Section 5), so only P1 and A are needed in this range. For r=1,2,3 the [exact small classification](pure2-small-classification-agent21.md) gives all additional exceptions. Thus all ranks of the doubling-two family are classified. The cyclic case r=0 was treated in the cyclic classifications.

The proof is finite but uniform: the only positive seeds needed have rotation orders 64 and 128. All larger ranks follow from a new lifting argument, not an asymptotic random-graph assertion.

## 2. General lifting on a central involution

Let G be any nonabelian finite 2-group, alpha an involutory automorphism, and T a subset of G with exact connected right Haar graph M: rows and columns are G, and adjacency is y x^-1 in T; the entire sheet-preserving group consists of simultaneous right translations. For a graph realization we require T invariant under tau(g)=alpha(g)^-1 and disjoint from Delta={alpha(g)g^-1:g in G}. Then relabelling the column by alpha makes M the double cover of a symmetric loopless graph with the prescribed TF group and involution. All positive seeds below satisfy these conditions.

Write n=|G|, d=|T|. Call a degree robust when

    9 <= d <= n-9,       |d-n/2| >= 5.

Call it dense if d>n/2, sparse otherwise.

### 2.1 Small invariant sets without a central period

Let z be a central element of order dividing two fixed by alpha. Then tau_z(g)=alpha(g)^-1 z is an involution of the underlying set. There is a tau_z-invariant subset S of G of size s<=4 with no nonidentity central involution as a right period.

Indeed a fixed point gives a singleton. Otherwise each orbit is a pair. If a pair has no central involution as period, use it. If all pairs have central involution periods, two pairs with different periods have a union of size four with no central involution period: a central involution preserving the union either swaps the two points in each pair (which would require equal periods), or interchanges the pairs (which also requires their periods equal because the translating involution is central). The only remaining possibility is that every pair has the same central involution period t. Then tau_z(g)=gt for all g, and evaluation at 1 gives t=z, so alpha(g)=g^-1 for every g. Inversion is an automorphism only on an abelian group, contrary to G nonabelian.

The same argument applied just to the tau-orbits inside T gives such an S contained in T, with z=1. The constant-period alternative would make T invariant under a nonidentity central involution, and would give a one-sheet translation automorphism of M, contradicting exactness. The connected base M has T nonempty. Complements of S have the same right periods.

### 2.2 One-coordinate lift with the required diagonal avoidance

On G'=G × C2, with coordinate e in {0,1}, define

    alpha'(g,e)=(alpha(g) z^e,e).

This is involutory because z is central, fixed and of order dividing two. Its forbidden set lies in coordinate zero and is precisely (Delta union z Delta) × {0}. **For a shear z!=1 it is necessary to require T disjoint from z Delta in addition to the original avoidance; we do not assume that this is automatic.**

Assuming that extra avoidance, choose S as above for tau_z, and use T' with layer T at coordinate zero and layer S or G minus S at coordinate one. Invariance under the twisted inverse follows from invariance of T under tau and of S under tau_z. The forbidden set is avoided. If the base is dense, use the sparse layer S; if sparse, use the dense layer G minus S.

The new right Haar graph is the block matrix with base M in the two diagonal blocks and the right Haar relation for the cross layer in both off-diagonal blocks. Its two row fibers and two column fibers of size n are intrinsic by common-neighbor counts:

* Dense base: same-fiber row or column pairs have at least 2d-n >=10 common neighbors from their base block, different-fiber pairs at most 2s<=8.
* Sparse base: same-fiber pairs have at least n-2s common neighbors from the dense cross block, different-fiber pairs at most 2d<=n-10, strictly smaller.

The block degrees distinguish diagonal from off-diagonal because d differs from s and n-s in the respective regimes. A rooted sheet-preserving automorphism therefore preserves all four fibers. Exactness of M forces common right translations h0,h1 in the two diagonal copies.

In the off-diagonal block, acting by these translations sends y x^-1 to (y x^-1) x h1 h0^-1 x^-1. For all x, invariance says that x h1 h0^-1 x^-1 is a right period of the cross connection set. The normal closure of h1 h0^-1 is therefore contained in its right stabilizer. Every nontrivial normal subgroup of a finite 2-group intersects the centre nontrivially: conjugation on the normal subgroup has orbits of powers of two, so the number of fixed points is even and contains the identity. Such an intersection contains a central involution. This contradicts the choice of S (or its complement). Hence h0=h1, and root fixing makes both identity.

The entire sheet-preserving group is consequently the right regular G'. Both diagonal copies of M are connected and the cross layer nonempty, so the new cover is connected. Exactness implies reducedness. The new degree is robust and switches dense/sparse:

    dense -> sparse: d'=d+s, n'=2n, n-d-s>=5;
    sparse -> dense: d'=d+n-s, n'=2n, d-s>=5.

The lower and upper margins of nine are also preserved. This proves an indefinitely repeatable lift for z=1, and for shears whenever the additional diagonal avoidance holds.

### 2.3 Adding a whole Jordan pair from a dense seed

Starting with a robust dense exact T, first append a fixed central C2 coordinate a. Use in its nonzero layer the small tau-invariant S contained in T from Section 2.1. The construction above with z=1 is valid and gives a robust sparse exact T1 on G1=G × <a>. Its forbidden set is Delta1=Delta × {0}; because both layers T and S avoid Delta, T1 also avoids a Delta1.

Now add another central C2 coordinate b, with new involution sending b to ab and fixing a, and acting as alpha on G. This is the shear in Section 2.2 with z=a. The extra diagonal avoidance is exactly the one just guaranteed. Use the dense cross complement of a small tau_a-invariant set. We obtain a robust dense realization on G × <a,b>, with the involution acting on the new elementary factor as a single size-two Jordan block over F2. Both lifts preserve connectedness and exactness.

Thus **from one robust dense seed on a nonabelian 2-group we can append any number of elementary Jordan pairs, followed by any number of fixed elementary coordinates**. This works for arbitrary nonabelian finite 2-groups, not only generalized dihedral/dicyclic groups. The order of the operations matters only because the whole-pair lift expects a dense seed; it returns a dense realization.

## 3. Flagged square-zero normal forms

For B=C4 × C2^r, write d=r+2 and identify its underlying set with V=F2^d. Let zeta be the nonzero double of B and ell the nonzero parity functional of the cyclic factor. In these coordinates the group law is

    x * y = x+y+ell(x)ell(y) zeta,

where vector addition is over F2, ell(zeta)=0, and 2x=ell(x)zeta. The involutions are Z=ker ell. Automorphisms of B are exactly the invertible linear maps fixing zeta and preserving ell: an automorphism acts linearly on Z and maps one selected vector outside Z to another, and the formula proves the converse.

Write beta=I+N. Then

    N²=0, N(zeta)=0, ell N=0,
    N(c)=0, ell(c)=0,
    N(v)=ell(v)zeta.

The shift v is considered modulo im N by replacing the outside generator. Here group addition by elements of im N equals vector addition because ell N=0.

Choose a Jordan decomposition V=I ⊕ F ⊕ J, where I=im N has dimension k, F complements I in ker N and has dimension m=d-2k, and N maps J isomorphically to I. Denote corresponding bases i1,...,ik, f1,...,fm, j1,...,jk. Centralizing linear maps have block form

    h(i)=A i,
    h(f)=B f + C f,
    h(j)=D j + E j + A j,

where the summands in each expression lie in I,F,J as appropriate, A and C invertible and B,D,E arbitrary. In particular these maps commute with N. We give a covering normal form for the flag and parameters using them; uniqueness is not needed.

### 3.1 The two distinguished vectors zeta,c

Both lie in I+F. By choosing bases of I,F and the lifts of F into I+F, the following list covers all cases. Let s=dim(span(zeta,c) intersect I), t=dim of the projection of that span to F. Omit a row if its indicated basis vectors do not exist.

| zeta | c | s | t |
|---|---|---:|---:|
| i1 | 0 or i1 | 1 | 0 |
| i1 | i2 | 2 | 0 |
| i1 | f1 | 1 | 1 |
| f1 | 0 or f1 | 0 | 1 |
| f1 | i1 or f1+i1 | 1 | 1 |
| f1 | f2 | 0 | 2 |

To see exhaustiveness, if zeta is in I, c is zero, equal, independent in I, or outside I. In the last case adjust the F lift to make c=f1. If zeta is outside I, choose its lift as f1; the projected c is zero, equal to f1, or independent of f1. The possible nonzero difference in I is normalized to i1. In all cases s+t<=2. The chosen I- and F-supports are their first s and t basis vectors.

### 3.2 The parity functional

Since ell vanishes on I and on zeta,c, if ell is nonzero on F, normalize it to f_(t+1)^* by a C fixing the first t basis vectors. An E from J into F then eliminates the entire J component of ell, without changing zeta,c. If ell vanishes on F, it is a nonzero functional on J, identified with one on I through N. With A fixing the first s I basis vectors, either the restriction to their span is nonzero (use each of its 2^s-1 possible values and eliminate all outside values), or it vanishes there (normalize to j_(s+1)^*). This gives all ell forms.

### 3.3 The reflection shift

Remove the I component of v by the allowed shift. Let e=ell(v). Its J component is zero if e=0 and the preimage j1 of zeta=i1 if e=1; the latter case requires zeta in I. The F component must have prescribed ell_F value e-ell_J(v_J) over F2.

If ell_F is nonzero and the value is one, we may normalize the F component to f_(t+1), using C fixing the first t basis vectors and preserving ell_F. If the value is zero, use every vector in the first t F basis span, and f_(t+2) when it exists for all other vectors in ker ell_F. If ell_F is zero, a nonzero required value is impossible; otherwise use every vector in the first t F span and f_(t+1) if it exists. These reductions follow because a linear group fixing a subspace pointwise is transitive on its complement, and in the ell_F-nonzero case we restrict this statement to ker ell_F or its other affine coset. The chosen C fixes zeta,c and does not change the J component. This is an overcover if other centralizer moves identify some forms, which is harmless.

The generator in the certificate below implements exactly these lists. All entries satisfy the flag equations, and the preceding proof covers every admissible parameter triple up to coordinate and outside-generator changes.

## 4. Small core and elementary-factor decomposition

In any of these normal forms there is a direct sum V=U⊕W of N-invariant spaces such that zeta,c,v belong to U, ell vanishes on W, ell|U nonzero, and dim U<=7.

Indeed take the first s I/J pairs containing the distinguished I-support, plus the single extra pair if the parity functional uses j_(s+1)^*. The J component of v, when nonzero, is already included. Take the first t F basis vectors plus the parity-functional and shift-support F vectors when needed. If ell_F!=0 this uses at most 2s+t+2<=6 coordinates. If ell_F=0 it uses at most 2(s+1)+t+1<=7. All remaining basis vectors split into whole Jordan pairs or fixed lines. In particular U has the indicated nonzero zeta and parity functional, so its group law is that of C4 times an elementary factor. Because ell(W)=0 and c,v are in U, the group and prescribed involution split as H=H_U × W, with the restriction on W the elementary square-zero Jordan form. No assumption of splitting of the originally supplied beta was made.

We must ensure the core is nonobstructed before applying a positive seed. Let j=rank(N+zeta ell) on U. In vector coordinates psi=-beta=I+N+zeta ell, so [B_U:K_U]=2^j. Appending a Jordan pair raises j by one and appending a fixed line leaves j unchanged. For W' built from these blocks,

    K=K_U × ker N_W',    D=D_U × im N_W',    L=L_U × im N_W'.

Thus absence of P2 is preserved by appending blocks, and adding a fixed line breaks K=L. Absence of P1 is also preserved. A cannot newly appear upon appending blocks: a Jordan pair makes K different from the full B[2], whereas a fixed line extends both K and B[2] by that line and does not change the obstruction parameters.

Suppose the full pair is nonobstructed.

* If the core satisfies P1, then N_U=0 and v!=c. Its normal form has dimension <=4 (only F support). The remaining W has a Jordan pair, else the full pair would satisfy P1. Append one such pair; dimension <=6 and j becomes two, so all obstructions vanish.
* If the core satisfies A, then N_U+zeta ell has kernel ker ell and rank one, hence equals delta ell for nonzero delta!=zeta. Thus N_U=(delta+zeta)ell has rank one, zeta not in im N_U, and ell_F=0. Its chosen support has dimension <=2+t+1<=5. The remaining W has a Jordan pair, else A would persist in the full pair. Append one pair, giving dimension <=7 and j=2, removing A and P2; P1 is already absent.
* In the remaining case only P2 may need removal. It has j<=1 and K_U=L_U. With k_U=rank N_U<=j+1 and |L_U|<=2^(k_U+1), we get dim U-j<=k_U+1, hence dim U<=2j+2<=4. If W contains a fixed line, append it to break the equality. Otherwise W consists of pairs and the full equality K=L persists, so nonobstructedness implies j+rank(N_W)>=2. Append 2-j pairs; the resulting dimension is <=6.

All corrections use existing summands of W, preserve the absence of other obstructions, and never require a core of dimension above seven. This also proves P2 impossible on any whole space of dimension >=5 by the same rank bound. If d>=6, pad a smaller corrected core with available whole pairs or lines until its dimension is six or seven. The last increment is at most two, and nonobstructedness is preserved. Thus every nonobstructed full parameter tuple with d>=6 has a nonobstructed core of dimension 6 or 7, with remaining elementary summands to which Section 2.3 applies.

## 5. Exact dense finite seeds and completion

The [standard-library certificate](../sims/check-c4-elementary-seeds-agent21.py) enumerates the explicit normal-form lists of Section 3 in dimensions six and seven. These are covering counts, not counts of distinct isomorphism classes.

| dim V | B | all forms | nonobstructed forms | degree range of chosen seed |
|---:|---|---:|---:|---:|
| 6 | C4 × C2^4 | 154 | 141 | 70–104 |
| 7 | C4 × C2^5 | 200 | 187 | 158–208 |

The 13 omitted forms in each dimension satisfy P1 or A; P2 is impossible. The checker converts the flag to standard rotation coordinates by choosing a vector u with ell(u)=1 and a basis of ker ell containing zeta. It computes the forbidden set and orbit constraints, constructs a specific pair of invariant R,F masks through fixed SplitMix64 arithmetic and explicit trial indices (all default zero except listed overrides), and verifies the group automorphism, symmetry, looplessness, degree, connectivity and open/closed neighborhood separation. Exact rooted equitable refinement of the 256- or 512-vertex cover is discrete in every positive case. The specified seed degrees satisfy the robust dense inequalities with n=|H|=128 or 256. The trial discovery is not part of acceptance; the default run reconstructs only the specified candidates and uses exact integer/set operations.

    python3 problems/transitive-tf-realization/sims/check-c4-elementary-seeds-agent21.py

All 328 positive seeds pass. Use the compressed core from Section 4, append all remaining pairs by Section 2.3 (each returns to dense), then all remaining fixed lines by Section 2.2. This gives a connected regular realization for every nonobstructed pair at every rank r>=4.

The negative direction is exactly the universal P1/P2/A exclusion from [bounded-doubling](bounded-doubling-pure2-agent21.md) and [large elementary factor](large-elementary-factor-agent21.md), including nonregular faithful actions. For completeness, an invariant rotation subgroup always exists: if c=0 or c is different from the unique nonzero double zeta, B is characterized among abelian index-two subgroups by non-elementarity or its squares equalling the commutator subgroup. If c=zeta, H=Q8 × C2^r and the three abelian index-two rotation subgroups are permuted by sigma, so an involution fixes at least one. All have the same rotation type, and conjugation by an outside element is inversion. This gives the required reduction regardless of whether the initially chosen B was sigma-invariant.

For r=1,2,3 use the exact finite theorem already committed. This proves the claimed all-rank classification. In particular there are no additional exceptions with |2B|=2 beyond rotation order 32. The result remains a candidate pending independent proof review and external novelty assessment; the original arbitrary-group question is not resolved.
