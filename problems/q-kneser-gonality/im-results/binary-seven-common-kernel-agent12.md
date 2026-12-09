# A common two-dimensional high kernel at the binary seven-dimensional affine boundary

Agent 12, 2026-11-30; Director Issue #153. Conditional continuation of the [minimum-span restriction theorem](binary-seven-minimum-span-agent12.md) and [two-Singer obstruction](binary-seven-two-singer-obstruction-agent12.md). The only surviving minimum affine span case is now constrained by a common rank-four subspace. This does not yet exclude that case.

**Subsequent result:** the [complete affine-boundary obstruction](binary-seven-affine-ten-bound-agent12.md) excludes m=9 entirely. The theorem below is a retained step of that proof, not an unresolved m=9 branch.

## Setup and statement

Assume a sharp one-high matching at q=2,k=7 with isolate affine span dimension 9. Use the high spaces E0⊂Q (dim 3) and S0⊂D (dim 4), and the low pairs (E_i,S_i) of dimensions (4,3), respectively. Normalize the high restriction A(T)=π_0 T|E0 so the high endpoints have restrictions 0 and identity. The two-Singer obstruction forces its affine image to be a three-dimensional Singer space. Translate by a matrix of high restriction 0 in the affine span, so P is linear. Set W0=ker(A:P→Hom(E0,D/S0)), of dimension 6. For every nonzero x∈Q, let K_x=ker(T↦T x:P→D), of dimension 2.

**Theorem.** There is a common two-dimensional subspace J⊂W0 such that K_x=J for every nonzero x∈E0. The transpose high evaluation kernels also equal J. Consequently every nonzero T∈J has kernel exactly E0 and image exactly S0, and every T∈W0 minus J is invertible. Every nonzero T∈P with high restriction zero or invertible cannot kill any nonzero high x except when T∈J; in particular each saturated isolate fiber of A is a transversal to the 16 cosets of J in that fiber.

The last phrase about high x means that the entire set of nonzero matrices killing a high x is J minus zero; it makes no assertion about low kernels of matrices with nonzero A.

## 1. A local finite lemma

Let V=F_2^4, and λ_x a nonzero covector for each nonzero x∈V. Define L={M∈End(V): λ_x(Mx)=0 for all x≠0}. Suppose L contains a 3-space of matrices nonsingular off zero and containing identity I. Then there are at most two such 3-spaces in L. If there are two, their intersection is exactly the identity line.

Here is an exhaustive proof, with a [standalone C++17 certificate](../sims/binary-seven-local-kernel-agent12.cpp), locally executed with all assertions passing. Every such 3-space has a basis I,a,b, where a,b,a+I,b+I,a+b,a+b+I are invertible. Enumerate all 65,536 four-by-four matrices, encoding each by its four four-bit columns. There are exactly 5,824 a with a and a+I invertible. Simultaneous conjugation by elementary binary transvections fixes I, preserves the conditions, and gives five first-generator orbits; the BFS uses explicit matrix composition. Enumerate every admissible b for each representative. For any x≠0, x,ax,bx are linearly independent; thus λ_x is forced to be their unique nonzero annihilating covector. Determine L by the resulting 15 homogeneous equations. Enumerate all c∈L with c and c+I invertible, then every pair c,e among those with c+e also in the list. Their eight-element spans with I are precisely the possible 3-spaces in L. Deduplicate and check the intersection when two occur.

The counts below include each ordered basis pair (a,b), weighted by its first-generator conjugacy orbit size. They are counts of basis pairs, not of distinct correspondences.

| dim L | span dimension of good c | number of good c | number of 3-spaces through I | ordered basis pairs |
|---:|---:|---:|---:|---:|
| 3 | 3 | 6 | 1 | 1,104,768 |
| 4 | 3 | 6 | 1 | 927,360 |
| 4 | 4 | 8 | 1 | 60,480 |
| 5 | 3 | 6 | 1 | 188,160 |
| 6 | 5 | 12 | 2 | 20,160 |

Total 2,300,928 ordered basis pairs, no other types. The last row has intersection exactly {0,I} in every instance. No external classification, probabilistic search, or floating-point computation is used.

The same lemma holds with an arbitrary invertible distinguished map δ:E→D/S replacing I, by composing maps with δ^-1 on the left and transforming the covectors accordingly.

## 2. Embed all high kernels into one local annihilator space

For each high x≠0, K_x⊂W0 because a nonzero high restriction is nonsingular and cannot kill x. Evaluation of W0 at x is onto S0, since its dimension is 6 and kernel K_x has dimension 2. For each low y, K_y∩W0=0 by the [boundary kernel-complement theorem](affine-boundary-kernel-complements-agent12.md): A(K_y) has dimension 2.

Fix any low label i. Let δ_i:E_i→D/S_i be the invertible endpoint difference map. Put N_i(T)=π_i T|E_i. This restriction is injective on W0: a nonzero T in W0 kills no nonzero low input, so it is injective on the 4-space E_i and cannot map it into the 3-space S_i.

For each nonzero y∈E_i, let λ_y be the nonzero annihilator of S_i+S_j, where j is the other active label at y. It descends to a nonzero covector on D/S_i. The boundary complement theorem gives, for any high x≠0, evaluation K_x(y) complementary to U_i(y)=S_i+<δ_i(y)> in S_i+S_j. Therefore

    N_i(K_x)+<δ_i>

is a 3-dimensional matrix space nonsingular off zero, contained in the local annihilator space L_i={N:λ_y(Ny)=0 for all nonzero y∈E_i}. Indeed for nonzero T∈K_x, both N_i(T) and N_i(T)+δ_i never vanish at any nonzero y∈E_i; the same holds for δ_i. This also proves δ_i∉N_i(K_x).

By Section 1 every high K_x is contained after N_i in one of at most two distinguished 3-spaces through δ_i. Distinct such 3-spaces meet precisely in the δ_i line.

## 3. If δ_i is outside N_i(W0)

Each distinguished 3-space has intersection dimension at most two with N_i(W0), hence can support at most one possible high kernel K_x. There are at most two possible kernels. For a fixed 2-space K⊂W0, the set {x∈E0:T x=0 for all T∈K} is a linear subspace; its nonzero points are exactly those x for which K_x=K (because all high kernels have dimension 2). Two proper subspaces cannot cover E0. Hence one K occurs at every high x.

## 4. If δ_i is in N_i(W0)

Let T0 be its unique preimage in W0. T0 is invertible: it cannot kill a low input by K_y∩W0=0, and if it killed a high x it would lie in K_x, contradicting δ_i∉N_i(K_x).

For each distinguished 3-space actually supporting some K_x, its full inverse image in W0 is a 3-space H_j=K_x+<T0>. At most two H_j occur; if two, H_1∩H_2=<T0>. Every high x belongs to exactly one branch, meaning K_x⊂H_j. In that branch there is a unique linear character φ:H_j→F_2 with φ(T0)=1 and ker φ=K_x, and

    T x = φ(T) T0 x for every T∈H_j.                 (1)

For a fixed branch, the simultaneous eigenspaces in E0 defined by (1) for distinct characters φ form a direct sum. To prove this, compose all T with T0^-1, take a shortest linear dependence involving nonzero vectors from distinct eigenspaces, and apply an operator distinguishing two characters. It splits the dependence into shorter nonempty dependences, a contradiction. Thus the sum of their dimensions is at most 3. If their nonzero points cover all seven high inputs, one eigenspace has dimension 3; all K_x in that branch are identical.

Suppose two branches actually occur. Neither can cover all seven inputs. The direct-sum bound permits at most four nonzero inputs in each branch (partition 2+1 of dimension 3). Since the two branches partition the seven high inputs, their counts are 4 and 3. The four-input branch H_1 has exactly the three nonzero points of a plane U⊂E0 plus a point x0 outside U. The complementary three inputs for H_2 are x0+u for u∈U minus zero. They are linearly independent: the sum of any two is a nonzero point of U, and the sum of all three is x0. Therefore these three inputs form a basis, and equation (1) for H_2 shows that at every nonzero x∈U (a sum of two of this basis), the evaluation H_2(x) has dimension at most two. Meanwhile H_1(x)=<T0 x> is already inside H_2(x). As H_1+H_2 has dimension 5, adding the remaining at most one dimension of W0 implies dim W0(x)≤3. This contradicts surjectivity onto the 4-space S0.

The two-branch case is impossible. Together with Section 3, this proves all high K_x are one common 2-space J.

## 5. Transpose, singular set, and saturated fibers

The transpose matching has the same affine span dimension and the transposed high restriction map (swap E0 and S0 with their respective annihilator spaces). Thus the theorem applies to it, giving a common 2-space J' of transpose high kernels. Nonzero singular members of W0 are exactly J minus zero, since there are no low kernels; equivalently they are exactly J' minus zero by the transpose result. Hence J'=J. Every nonzero T∈J annihilates E0 and has image in S0, but kills no other nonzero input. It has rank four, kernel E0 and image S0.

Finally any saturated fiber of A contains 16 isolates and 64 matrices in total. Two isolates cannot differ by a nonzero member of J, so the 16 isolates occupy the 16 J-cosets exactly once.

## 6. Consequences and next step

Choose decompositions Q=E0⊕Y and D=S0⊕X. Write matrices in W0 as

    [ B  C ]
    [ 0  L ]

with B:E0→S0, C:Y→S0, L:Y→X. J consists exactly of two-dimensional nonsingular-off-zero four-by-four matrices in the C block alone. The 4-space V=W0/J has two linear rectangular nonsingular codes B(v), L(v): for every nonzero v, B(v) is injective and L(v) surjective, by invertibility of any lift. For fixed nonzero high x, B(v)x maps V bijectively to S0. Likewise L(v)^*α maps V bijectively to Y* for fixed nonzero α∈X*. The 15 nonzero v therefore have distinct kernel lines w_v=ker L(v) and distinct annihilators α_v of im B(v). Every lift's C block obeys

    α_v(C(v) w_v)=1,
    α_v(J_1 w_v)=α_v(J_2 w_v)=0,

where J_1,J_2 generate the common kernel and C(v) is any chosen linear section. These are additional explicit constraints on rectangular codes and the saturated isolate transversals, and are a possible route to eliminating the remaining branch.

This is a conditional step of the subsequent m=9 nonexistence proof, not an exclusion of general one-high matchings. The finite lemma is exactly checked locally; independent mathematical review and scoped novelty assessment pending.
