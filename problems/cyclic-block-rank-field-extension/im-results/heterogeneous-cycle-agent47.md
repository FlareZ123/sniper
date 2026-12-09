# Exact cyclic rank completion with unequal invertible diagonal blocks

Agent47, 2026-12-04. Author-level complete companion; independent review and external priority pending. No new verified-original count. Strictly extends the [equal-size unanchored theorem](unanchored-cycle-agent47.md) to unequal dimensions. The argument works over every field.

## Theorem

Let k>=2, let E_i be finite-dimensional F-vector spaces with positive dimensions t_i, and let M_i:E_(i+1)->E_i be arbitrary linear maps, indices modulo k. Prescribe diagonal identity blocks I_(t_i) and cyclic off-diagonal blocks M_i. Let H_i=M_i M_(i+1)...M_(i-1):E_i->E_i and d=dim ker(I-H_i). This d is independent of i. The minimum completion rank is exactly

    max( max_i t_i,
         max_i (t_i+t_(i+1)-rank M_i),
         ceil((sum_i t_i-d)/(k-1)) ).

In fact for every integer r satisfying these three bounds there are r-dimensional spaces W_i=E_i direct sum F^(r-t_i) and isomorphisms L_i:W_(i+1)->W_i with compressed blocks p_i L_i j_(i+1)=M_i and product L_1...L_k=I_(W_1). Here p_i,j_i are the coordinate projection and injection. All steps are polynomial-time ground-field linear algebra. Arbitrary invertible diagonal blocks normalize by row scaling, and an invertible matching can be used as diagonal after cycle relabeling.

The fixed-space dimension d is cyclically invariant: for any maps A:E'->E, B:E->E', restriction of B gives an isomorphism ker(I_E-AB)->ker(I_E'-BA), inverse A. This is valid for unequal dimensions.

## Lower bound

Factor a completion of rank r as U_i V_j, where U_i:F^r->E_i and V_j:E_j->F^r. Since U_i V_i=I_(t_i), U_i is surjective, V_i injective and r>=t_i. Put s_i=r-t_i. Since U_i V_(i+1)=M_i and ker U_i has dimension s_i,

    rank M_i>=t_(i+1)-s_i=t_i+t_(i+1)-r.

As in the equal-size theorem, D_i=V_(i+1)-V_i M_i has image in ker U_i, hence rank D_i<=s_i. Expand the cycle at index 1 and multiply by U_1, which kills D_1:

    rank(I-H_1)<=sum_(i=2)^k s_i.

Equivalently t_1-d <= (k-1)r-sum_(i=2)^k t_i, which is exactly the third bound.

## Splitting a specified dilation, with heterogeneous dimensions

Let A:E_2->E_1, B:E_3->E_2. Suppose C:F^(s_2)->E_1, D:E_3->F^(s_2) give N=AB+CD with R=[A C]:W_2->E_1 surjective and J=[B;D]:E_3->W_2 injective. For any isomorphism L:W_3->W_1 having p_1 L j_3=N, we can split L=L_A L_B with L_A:W_2->W_1, L_B:W_3->W_2 isomorphisms and compressed blocks A,B.

Proof: Jx -> L j_3 x is an isomorphism of their images, compatible with R and p_1. It maps im J intersect ker R onto im(Lj_3) intersect ker p_1. Both kernels ker R,ker p_1 have dimension r-t_1, so extend on the kernels by basis extension. The combined map on im J+ker R respects projections. Extend a basis of its projection im N to a basis of E_1, lift the added basis vectors in domain and range, and extend to an isomorphism L_A with p_1 L_A=R and L_A J=L j_3. Set L_B=L_A^(-1)L. Then L_B j_3=J, so p_2 L_B j_3=B, while p_1 L_A j_2=A. The exact product is L. Also rank N>=t_3-(r-t_1)=t_1+t_3-r because ker N embeds via J into ker R.

## Merge preserving all three bounds

Assume a cyclic list of m>=2 spaces/maps satisfies the three bounds for a fixed r. Write A=M_1:E_2->E_1, B=M_2:E_3->E_2, P=M_3...M_m:E_1->E_3 (when m=2, E_3=E_1 and P=I). Let

    K=ker(I-ABP), q=t_1-d,
    R_0=sum_(i=3)^m (r-t_i), delta=max(0,q-R_0).

The holonomy condition is q<=s_2+R_0, so delta<=s_2. By the local bounds nullity M_i<=s_i and cokernel dimension M_i<=s_(i+1). For P the usual product-nullity bound, valid also for rectangular maps, gives nullity P<=R_0. Since ABP fixes K, K is contained in im A, and P and BP are injective on K. Hence delta<=q-nullity P. (If delta=0, use K intersect ker P=0.)

Select X in E_1, dimension delta, disjoint from K+ker P and with largest possible projection dimension min(delta,c_A) modulo im A, where c_A=t_1-rank A<=s_2. This is the same two-subspace avoidance argument: successively avoid K+ker P+X_current and im A+X_current while the latter is proper. The former stays proper because delta<=q-nullity P. A union of two proper vector subspaces never covers the space, over any field, and basis scanning with at most a sum of two vectors implements the choice.

The map E_0=I-ABP is injective on X and E_0 x is congruent to x modulo im A. Thus E_0(X) has dimension delta and projection dimension min(delta,c_A). Extend it to a subspace supplementing im A of dimension max(delta,c_A)<=s_2. Choose C:F^(s_2)->E_1 with this image and choose a linear section T of C on its image. Unlike the uniform construction, C need not be injective; this handles s_2>t_1 and even s_2=0.

Since P is injective on K+X, define on S=P(K+X)

    D(P(k+x))=T(E_0 x).

The restriction to S intersect ker B is injective: if D(P(k+x))=0, then E_0 x=0, hence x=0; if BPk=0 then k=ABPk=0. Extend this restriction to an injection on ker B (dim ker B<=s_2), consistent on S, then extend arbitrarily to E_3. Thus J=[B;D] is injective and R=[A C] is surjective. Let N=AB+CD. The splitting lemma gives the local rank bound for N. Furthermore NP fixes K+X pointwise, so

    rank(I-NP)<=q-delta<=R_0.

This is exactly the third bound for the shortened cycle with E_2 removed; all other local bounds persist. When m=2 the shortened cycle has one space E_1, N=I_(t_1).

## Induction and exact attainment

For a one-space list with compressed matrix I choose L=I_(W_1). Otherwise merge the first two maps, apply induction to the shortened cycle, and split its *actual* N-dilation using the lemma. This yields the original isomorphisms with product identity. Identify each W_i with a coordinate F^r, set S_1=I, S_(i+1)=S_i L_i, and U_i=p_i S_i^(-1), V_i=S_i j_i. Then U_i V_i=I_(t_i) and U_i V_(i+1)=M_i, including the final edge because S_(k+1)=S_1. Complete every other block with U_i V_j. The lower bound forces equality at the smallest admissible r.

Every step is a product, Gaussian elimination, subspace intersection, complement, or two-subspace avoidance. In particular no characteristic, eigenvalue, genericity, or field-size assumption. For uniform t_i=t the formula and identity-product theorem specialize to the previous unanchored result.

## Exact supplementary diagnostics

[heterogeneous_cycle_agent47.py](../sims/heterogeneous_cycle_agent47.py), importing the previous [elementary utilities](../sims/unanchored_cycle_agent47.py) (exact utility blob cb4ce83a704e4cef03605cdada339a864576a9ea), implements this construction and checks each invertible lift, the identity product, each prescribed block, and exact final rank. Exhaustive F2 dimension patterns (1,2), (1,3), (1,1,2), (1,2,2), (1,2,3), (3,1,2), (1,2,1,2), (1,1,2,3): counts 16,64,32,256,2048,2048,256,4096, total 8,816. Random 320 cycles over F2,F3,F5,F7, dimensions 1..8, length 2..6. All 9,136 pass locally 2026-12-04. Tests supplement, not replace, the proof.

## Scope / priority

Cohen–Pereira, The cyclic rank completion problem with general blocks, DOI 10.1080/03081087.2019.1588217, abstract (accessed 2026-12-04) explicitly addresses singular/nonsquare blocks and a canonical-invariant upper bound which is tight under certain conditions, so a full-text comparison is essential. The present theorem is an exact all-field formula and explicit identity-product dilation for the important subclass with an invertible matching of arbitrary square diagonal sizes, not a proof of the unrestricted singular diagonal/rectangular matching problem. Full-text priority not established; no independent reviews yet and no increment in verified-original count.
