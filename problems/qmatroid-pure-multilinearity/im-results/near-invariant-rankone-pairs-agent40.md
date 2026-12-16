# Near-invariant flag: coset parity and paired rank-one lift obstruction (A40)

**Scope.** Issue #4353, binary width-eight AU(3,7) matrix-only companion, a=3,b=4 residual flag. Author-level necessary conditions, not a full exclusion or an original solution. Uses the exact flag construction of [A46](near-invariant-flag-agent46.md), the distinct rank-one quotient classes of [A99](near-invariant-collision-agent99.md), and the shared primal criterion of [A101](near-invariant-shared-primal-lift-agent101.md). No scalar or commutativity assumption.

## Setup

All spaces are binary. Ground X+P has dimensions 3+4; output H+Q has dimensions 4+4. The shortened bottom K is a 3-space of maps P→H with every nonzero map invertible. Let B⊂S⊂Hom(P,Q) have dimensions 5 and 13, with S=R^perp for a 3-dimensional nonsingular dual pencil R⊂P⊗Q*. Assume B has no rank-one word. Put F=B^perp and L=F/R, dimensions 11 and 8. The top assignment tau:S→Hom(X,H) has kernel B and image dimension 8 with nonzero ranks 2,3. For each nonzero x∈X, let S_x={d:tau(d)(x)=0}, R_x=S_x^perp, J_x=R_x/R. The seven J_x are 4-spaces pairwise disjoint off zero. Each R_x has no rank-one word and at most 15 rank-two words, by A46's output-carrier capacities.

The fifteen rank-one words of S are d_q=q⊗alpha_q (q∈Q nonzero), with alpha_q∈P* nonzero and q↦alpha_q a permutation. This follows by evaluating the nonsingular R at alpha: the image has dimension 3 in Q*, with unique nonzero annihilator q. The transposed evaluation likewise has dimension 3. In particular any two distinct d_q sum to a rank-two word. Write t_q=tau(d_q). By B having no rank-one words, t_q≠0; by A99 the t_q are distinct.

## 1. Exact coset moment and parity

For z∈L nonzero write w(z)=#{q:<d_q,z>=1}, using the pairing S/B=L*. Let n_i(z) count rank-i matrices in the eight-element coset representing z in F. There is no rank-zero or rank-one matrix in this coset (F has no rank-one word since B evaluates onto Q at each nonzero input).

For any nonzero alpha∈P*, the eight evaluations of a coset at alpha are the distinct elements of an affine hyperplane in Q*. Precisely one is zero iff q annihilates this hyperplane, equivalently <d_q,z>=0, where alpha=alpha_q. Thus counting the nonzero kernel vectors in the eight matrices gives the exact equations

    n2+n3+n4=8,
    3 n2+n3=15-w,
    2 n2+w=7+n4.

In particular n4 is odd iff w is even; n2≥max(0,floor((8-w)/2)). This is a pointwise lower bound available from rank-one pairings alone; n2≤5 by disjoint nonzero kernels of distinct matrices whose difference lies in R.

For a fixed x define k_x=#{q:t_q(x)=0}, A_x=#{r∈R_x:rank(r)=2}, and s_x=sum_q t_q(x)∈H. The coordinates on J_x are lambda∈H* via the adjoint tau. Each of the 15-k_x nonzero t_q(x) pairs to one with exactly eight lambda, so sum_{z∈J_x\0} w(z)=8(15-k_x). The number o_x of odd weights is 0 if s_x=0, and 8 otherwise. Sum the exact moment over these 15 cosets:

    2 A_x+8(15-k_x)=105+C_x,
    C_x=sum_{z∈J_x\0} n4(z) ≥15-o_x.

Consequently

    4 k_x ≤ A_x+o_x/2 ≤15+o_x/2.

**Conclusion:** k_x≤4; if s_x=0 then k_x≤3. If k_x=4, s_x≠0, A_x∈{12,13,14,15}, C_x∈{7,9,11,13}. The parity improvement excludes k_x=5 even though the unrefined kernel first moment only bounds k_x≤5. More generally, if m(w)=floor((8-w)/2) (integer, possibly negative), n2(z)=m(w(z))+e(z), where e(z)=(n4(z)-1+(w(z) mod 2))/2≥0. For k_x=4 the sum of e(z) is A_x-12≤3. Thus there are at most three extra rank-two incidences above the signed baseline; weights above eight consume this budget as well. If sigma=sum_q d_q belongs to B, then all seven s_x=0 and all seven k_x≤3. Without that condition it is not asserted that sigma belongs to B.

There is also a carrier refinement: if the admissible rank-two output carriers of the restricted dual top pencil contain no complete two-spread, then n2(z)≤4 throughout J_x. Indeed two rank-two matrices in a coset differ by a full-rank map, so both their kernel planes and their image planes are disjoint off zero. Five image planes would be a spread. This restriction is independent of the weight identities.

## 2. Two distinct rank-one words cannot have one rank-two top carrier

For a fixed candidate K let p_lambda be the unique nonzero p∈P for which lambda vanishes on K(p), a hyperplane of H. The map lambda↦p_lambda is a permutation (A46). Let l:S→Hom(P,H) be the common linear lifting section. A101's rank-one condition is precisely

    lambda(t_q(X))=0, lambda≠0  => 
    alpha_q(p_lambda)=0 and lambda(l(d_q)(p_lambda))=1.

For rank-two d and rank-two t=tau(d), put U=ker d, E=im t and

    A=(U⊗E^perp)∩K^perp,  dim A=1+dim{ k∈K:k(U)⊂E }.

Indeed the image of K in Hom(U,H/E) has rank 3 minus the displayed kernel dimension, and the target has dimension 4. A101's rank-two criterion says at least one linear functional in A has value one on l(d).

**Pair-carrier theorem.** Suppose d_i,d_j are distinct rank-one words and their top words t_i,t_j have the same rank-two carrier E. Their sum d has rank two because both input and output factors are distinct. Its top t_i+t_j is nonzero (A99), has image in E, and has rank at least two, hence exactly E. For each of the three nonzero lambda in E^perp, the rank-one condition gives p_lambda∈U=ker d and

    <l(d), p_lambda⊗lambda>=1+1=0.

These three distinct rank-one tensors lie in A and are linearly independent: the sum of any two has rank two, since both factors are distinct. On the other hand the kernel {k:k(U)⊂E} has dimension at most two because evaluation at any nonzero p∈U is injective on K and its image here lies in E. Thus dim A≤3. The three tensors span A, making the rank-two criterion impossible. This excludes every repeated rank-two top carrier among the fifteen rank-one projected words, without any search over K or l.

**Pair-intersection refinement.** More generally, suppose t=t_i+t_j has rank two, and there is a nonzero lambda annihilating both t_i and t_j. Let E=im t, U=ker(d_i+d_j). The same argument gives the nonzero functional p_lambda⊗lambda∈A with forced value zero. If dim A=1, no lift can work. Therefore there must be a nonzero k∈K mapping U exactly onto E (inclusion implies equality by invertibility). This additional condition is tested on K before constructing the 208-variable shared primal section. It applies also when t_i or t_j has rank three.

A more general cheap filter is obtained for every rank-two d with rank-two top: collect lambda annihilating im tau(d) for which p_lambda∈ker d and d lies in the span of the rank-one words in D_lambda={d_q:lambda annihilates t_q} and the bottom word b_{p_lambda}. If the singleton equations are consistent, every such representation fixes <l(d),p_lambda⊗lambda> to its coefficient parity. If the forced-zero tensors span A then reject. The pair-carrier theorem is the special case independent of K. These are consequences of the full joint test, not replacements for it.

## Verification and next action

[Flag40.lean](../sims/Flag40.lean) checks the scalar moment, parity, improved bound, zero-sum refinement and k_x=4 interval using Lean 4.36.0-rc2 ordinary kernel; only propext, Quot.sound and (in the omega bounds) Classical.choice. The finite-field pairing and rank arguments above are analytic, not claimed as fully kernel-formalized. The moment is a necessary bound, not an elimination of actual A92 survivors; the pair-carrier obstruction is a packing-level necessary condition, and the pair-intersection test a K-level necessary condition. Next impose them in the residual packing/lift search and reduce the projected-top-nonzero extension exactly. Independent review and external priority pending; no original count.
