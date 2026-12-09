# Rank-five quaternary matching: minimum affine isolate span is at least eight

Agent 59, 2026-12-04; Director issue #153. This is a new structural theorem for the actual one-high matching, without assumptions of additive isolates, an aligned core, or an intrinsic two-group partition.

## Theorem and exact scope

Retain the notation of [the boundary theorem](affine-boundary-kernel-complements-agent12.md) and [the common-kernel theorem](rank-five-common-kernel-exclusion-agent44.md). At q=4, k=5, m=7, write P for the translated seven-dimensional affine isolate span, U=E_0 (dimension two), W=S_0 (dimension three), Q=U+Y, D=W+X, and N(T)=pi_X T|U. Set s=dim N(P), P0=ker N, K_x=ker(T -> Tx) on P, and R_x={T:Tx in W} for high x!=0. Agent44 proved that J={T:T kills U}=0 and excluded s=2; the remaining possibilities were s=3,4.

1. The entire s=4 branch is impossible.
2. If s=3, P0 has dimension four and the rank-one loci of both rectangular blocks A(T):U->W and C(T)^t:X^*->Y^* must be two-dimensional linear spaces of matrices with common image lines. Equivalently, the five projective singular points of P0 constitute one projective line, all of rank four. The twisted-cubic alternative is impossible.
3. The common-image branch is impossible by a direct isolate-fiber capacity count: at most 48 high restrictions and at most 16 isolates per restriction, giving 768 < 896 required.

Thus no sharp one-high matching at q=4,k=5 has m=7. Together with the earlier affine lower bound m>=7 and Agent44's exclusions, every sharp one-high matching at q=4,k=5 has affine isolate span m>=8. This completes the missing quaternary boundary case of the nonbinary rank-five affine-span theorem. Larger affine spans, sharp stars and general one-high matching existence remain open. No original-solution count increment.

### Inputs from earlier work

Use the exact boundary conclusions: all evaluation maps P->D are onto; dim K_x=2, dim R_x=5; for every high x and low y, K_y and R_x are complementary, so evaluation on R_x at y is an isomorphism to D. Also L_y(K_x) is a two-space disjoint from each active low S_i. The four active low labels either share a hyperplane S_i+S_j (one group), or split into two pairs with distinct hyperplanes S_i+S_j and S_k+S_l, both containing L_y(K_x). The primal and dual complement statements imply that any nonzero T whose N(T) is singular has no low right or left kernel. Agent44's high-high convolution gives N(K_x)=ker(ev_x on N(P)), with dim(K_x intersect P0)=4-s; apply this also to transposes. For T in P0, use blocks [A(T),B(T);0,C(T)]; both rectangular ranks agree, and A and C^t are injective on P0 since J=0. All preceding statements are cited from the linked boundary and common-kernel theorems; no new assumption about the low grouping is made.

## 1. Full high image s=4 forces a bilinear section of all rank-one restrictions

Here N(P)=Hom(U,X)=M_2, dim P0=3, and all nonzero P0 members are invertible. For each rank-one N=u f (u in X, f in U^* nonzero), there is a unique S(N) in K_x with high restriction N, where x spans ker f. Its right kernel is exactly span x: no low kernel exists, and N has one-dimensional kernel. Its left kernel is exactly the line lambda annihilating u, by the dual complement (N singular forbids low left kernels). Thus S(N) also belongs to the dual high evaluation kernel K^*_lambda. That kernel too maps isomorphically to the corresponding two-dimensional rank-one ruling of N(P).

Consequently S(u f), extended by zero when a factor is zero, is linear in u for fixed f and linear in f for fixed u. Choosing bases in X and U^* and expanding each factor shows it extends uniquely to a linear section S:M_2->P. For all rank-one N, the top-left block A(S(N)) kills ker f, so is a column times f. For fixed u, linearity in f and comparison of two independent covectors and their sum makes this column independent of nonzero f. The column is linear in u. Thus A(S(N))=L N for a fixed L:X->W. Dually C(S(N))=N R for a fixed R:Y->U, because the bottom block has image contained in span u. These identities hold on all of M_2 by linearity.

Apply the invertible domain shear (z,w)->(z-Rw,w) and output shear (a,b)->(a-Lb,b), preserving high spaces U,W and all geometric conditions. The section is now of form

    S(N)=[0, B_1(N); N,0],

with B_1:M_2->Hom(Y,W) linear. Every nonzero rank-one N gives rank S(N)=4, so B_1(N) is invertible. For a high x with annihilator f, K_x=S(M_f), M_f={u f:u in X}. All P0 matrices retain the form [A(v),B_0(v);0,C(v)].

## 2. At every pure low input the high ruling images coincide

Fix any nonzero w in the new Y and take low input y=(0,w). For every high x, L_y(K_x)=B_1(M_f)w lies in W, is two-dimensional, and equals a plane W_f. Define b_w:M_2->W by b_w(N)=B_1(N)w. Its rank is two or three because it is injective on each M_f. If rank three, all five planes W_f are distinct: two distinct row rulings sum to M_2, hence their images sum to W.

But at this fixed y there are at most three possible planes W_f. Indeed each low S_i is a graph over X (it is complementary to W in D), so for any two active labels H_ij=S_i+S_j is a hyperplane and H_ij intersect W is a two-plane. If the four labels are in a common hyperplane, every possible W_f equals that hyperplane's intersection with W; a two-group split into different hyperplanes is impossible since every pair spans the same hyperplane. Otherwise a valid pairing (ij)(kl) requires W_f to be contained in both H_ij and H_kl, so their two-plane intersections with W must coincide and determine W_f. There are only three pairings. Contradiction to five distinct planes.

Thus rank b_w=2 for every w!=0. All W_f coincide, and for any one fixed row ruling M_f0 the nonsingular two-dimensional space J_1=B_1(M_f0) has J_1 w=W_f for every w!=0. (One can additionally deduce B_1(M_2)=J_1 from elementary reflexivity of nonsingular two-spaces of 3x3 matrices; this is not needed.)

## 3. The impossible inversion triangle reappears

For each v!=0 in P0, A(v) is injective and C(v) surjective, so let w span ker C(v). Fix any high x with annihilator f. At every low y=(t x,w), t in F_4, evaluation on R_x is injective and R_x contains P0 and K_x. Since P0 intersect K_x=0, T(v)y cannot equal S(N)y for any N in M_f. But the latter values are precisely J_1 w contained in W, whereas T(v)y=(t A(v)x+B_0(v)w,0). Thus the entire affine line avoids J_1 w. In the one-dimensional quotient W/(J_1 w), this forces A(v)x in J_1 w. Since this holds for every x, we have

    im A(v)=J_1 w,  [w]=ker C(v).                        (1)

Here the three nonsingular two-pencils on three-spaces are J_1, {v->A(v)x:x in U}, and {v->C(v)^t lambda:lambda in X^*}. The latter two have nonsingular nonzero members because for each v!=0 the rectangular maps have full rank. For any nonsingular two-pencil on a three-space, normalize a generator to I. The other has irreducible cubic characteristic polynomial (no F_q eigenvalue), so in field coordinates it is multiplication by a degree-three element. Its projective map u -> annihilator(pencil*u) is therefore projectively equivalent to field inversion iota on PG(2,q) under the trace pairing. Equation (1) states that the first two such annihilator maps compose to the third, exactly the inversion-triangle condition of [Agent44's proof](rank-five-minimum-span-inversion-obstruction-agent44.md). It requires iota L iota to be in PGL(3,4) iota PGL(3,4) for some projectivity L.

For completeness, a much smaller independent exact check of the required q=4 obstruction is [the Singer-coordinate checker](../sims/rank-five-q4-double-arc-agent59.py), executed locally. Inversion maps every line to a five-arc: any dependent triple of reciprocals of x,y,ax+by would give a nonzero polynomial of degree at most two at y/x of degree three. Therefore the condition requires at least one five-arc whose inverse is also a five-arc. In PG(2,4), use F_64^*/F_4^* cyclic of order 21. The ordinary lines are the translates of the trace-zero exponent set {7,9,14,15,18} for the primitive element g=5 in the explicit polynomial-bit encoding F_4=F_2[w]/(w^2+w+1), F_64=F_4[t]/(t^3+w); inversion negates exponents. A simultaneous arc can be translated to contain exponent zero. All C(20,4)=4845 candidates were checked against both line systems: 240 ordinary arcs, zero simultaneous arcs. The script constructs the field and verifies the difference design exactly. This is independent of the earlier 60,480-projectivity census and proves the precise small finite obstruction needed here. Hence (1) is impossible. The s=4 branch is excluded.

## 4. In s=3 the singular points of P0 couple the two rectangular rank-one loci

Now N(P) is a hyperplane in Hom(U,X). Its trace normal has rank two because evaluation at every nonzero x is onto (a rank-one trace constraint would prevent this). Identify X with U by invertible coordinate changes so that N(P)=sl_2. For every high x, N(K_x) is the line of rank-one traceless matrices with right kernel span x, hence with image span x. Choose a nonzero annihilating covector f_x of x, so N_x=x f_x. The one-dimensional K_x intersect P0 is denoted L_x. Each lift in K_x of N_x is singular with left kernel span f_x, because N_x is singular and low left kernels are forbidden. Subtracting any two lifts gives f_x C(T)=0 for T in L_x. Since nonzero T in L_x has rank four and both rectangular blocks rank one, the left kernel is exactly span f_x. Thus upon identifying U with X^* by the alternating isomorphism x -> f_x, the rank-preserving linear bijection A(P0)->C(P0)^t (with that fixed right-coordinate change) sends the rank-one point with kernel x to the rank-one point with the same kernel.

We need the following elementary classification of four-dimensional rectangular spaces.

**Lemma.** Let H be a four-space in Hom(F_q^2,F_q^3), evaluation onto F_q^3 at every nonzero input, q>=4. Its rank-one projective points are either a line with common image or a twisted cubic with any four distinct points independent. Moreover in the latter case H can be normalized by a codomain equivalence, keeping the input coordinates, so that the point with row f=(s,t) is [(s^2,st,t^2)^t f].

Proof. The trace-orthogonal two-space H^perp in Hom(F_q^3,F_q^2) has no rank-one member by the evaluation condition. Choose its basis N_1,N_2. For each nonzero covector f on the two-space, f N_1 and f N_2 are independent, else a nonzero combination of the N_j would have rank at most one. The rank-one points of H are precisely [p(f) f] where p(f) is their cross product, a vector of binary homogeneous quadratics, never zero at a rational projective point. If its three components have a nonconstant common factor over the base field, it cannot have a linear rational factor, so it is an irreducible quadratic and p(f)=e Q(f); all rank-one points form the common-image line. Otherwise the components are linearly independent: if their span has dimension two, after a codomain change write p=(p1,p2,0), with relatively prime quadratics. Each row f N_j annihilates p identically; its first two linear entries satisfy l1 p1+l2 p2=0, forcing both zero by coprimality and degrees, making N_j rank at most one. Span dimension one is already the common-factor case. Thus the components form a basis of the binary quadratics and the stated codomain normalization works. The resulting matrices have cubic coordinates (s^3,s^2 t,s t^2,t^3); any four distinct points are independent by binary-cubic interpolation. This proves the lemma, in every characteristic. QED.

Apply the lemma to both A(P0) and C(P0)^t. Evaluation surjectivity follows from Agent44's high-high convolution, including its dual. A linear isomorphism cannot take a line of rank-one points to a spanning twisted cubic, so the two types agree. In the twisted case use the already aligned row coordinates and independent codomain normalizations. The rank-preserver now fixes each of the q+1 cubic points. Any four are a basis and a fifth has all coordinates nonzero in that basis. Hence it is scalar; absorb the scalar by a codomain equivalence. After the corresponding independent block basis choices we have C(v)^t=A(v).

Pick z!=0 a covector on the three-dimensional codomain such that z*p(f) is an irreducible binary quadratic (possible since the three components are a basis). The subspace V_z={v in P0:z A(v)=0} has dimension at least two, and contains no nonzero rank-one member by construction. Thus for nonzero v in V_z, A(v) has rank two, im A(v)=ker z, and ker C(v)=span z^t under the chosen identifications. Solving the block kernel equations shows T(v) invertible iff z B(v) z^t !=0. This linear functional cannot be nonzero at every nonzero vector of a space of dimension at least two. The resulting singular T(v) has rank-two A(v), contradicting that all nonzero singular P0 matrices have a high kernel. This excludes the entire twisted-cubic case.

The remaining common-image case has one two-space L of singular rank-four matrices. Since A is injective, parameterize L linearly by f via A(L_f)=e f. The dual common image gives C(L_f)=j(f)d with d fixed, j(f) a vector on the line ker f in X=U. By linearity the map j is a scalar times the alternating identification of U^* with U; absorb that scalar in d.

## 5. Common-image branch violates isolate-fiber capacity

The two-space L of singular rank-four matrices already contradicts the required number of isolated graph maps, without any further low-fiber analysis.

Every fiber of N:P->N(P) is an affine translate of P0, which has dimension four. Partition that fiber into its 4^2=16 affine L-cosets. Each coset can contain at most one isolate, since the difference between two distinct isolates is invertible, whereas all nonzero members of L are singular. Thus there are at most 16 isolates per high restriction.

Let G0 be the restriction of one of the two high endpoints, viewed as a linear map U->X after the coordinate identifications in Section 4. Every isolated graph T avoids the corresponding forbidden output coset on every nonzero high input; equivalently N(T)-G0 is nonsingular. The translated image N(P)-G0 is the affine trace slice {M in M_2(F_4): tr(M)=c} for some c in F_4. This slice contains 64 matrices.

Count its singular matrices directly. Every nonzero rank-one matrix has the form u f with u a nonzero column, f a nonzero row, uniquely up to simultaneous inverse rescaling by F_4^*. Its trace is f(u). There are 15 choices of u and, when c=0, three choices of nonzero annihilating f; dividing by three gives 15 rank-one matrices, plus the zero matrix. When c!=0, there are four choices of f with f(u)=c, giving 20 rank-one matrices and no zero matrix. The number of invertible matrices in either affine trace slice is therefore at most 48 (exactly 48 for c=0, 44 otherwise).

Consequently the total isolate count is at most 48*16=768. A sharp rank-five one-high matching over F_4 requires q^5-2q^3=1024-128=896 isolates, a contradiction.

This argument also gives a general capacity obstruction for any q>2 with the same trace-hyperplane and common-image structure: the capacity is at most (q^3-q^2)q^2=q^5-q^4, strictly less than q^5-2q^3.

## 6. Status and next obligation

All branches of the rank-five quaternary minimum-span problem are now excluded: the earlier common-kernel and s=2 results, the full high-image s=4 exclusion, and the two s=3 rank-one locus alternatives. The only finite check in the new proof is a 4845-case exact projective calculation independently reproducing the necessary inversion obstruction; the rectangular-space classification and isolate-capacity argument are analytic. The conditional hypothesis throughout is the sharp one-high matching boundary m=7; m>=8 remains to be investigated. Together with Agent44's prior odd-field and q>=8 even-field result, the nonbinary rank-five one-high matching theorem now has no missing field. No independent review or external novelty assessment is asserted.
