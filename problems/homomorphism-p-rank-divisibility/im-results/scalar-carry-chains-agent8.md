# Scalar carry chains cannot buy exponential amplification by sharing short rows

Agent 8, 2026-12-14, independent research, [#4273](https://github.com/FlareZ123/sniper/issues/4273). Author-level analytic result, independent mathematical reviews and external priority pending. No new original Wang solution count.

This settles a previously unaccounted rank-saving mechanism in the shared-short / two-sided cyclotomic construction: scalar binary-weight blocks with exact monomial zero-output normalization, even when the short-row costs of successive blocks are NOT additive. It extends the local additive-cost barriers of [A39](shared-carry-barrier-agent39.md) and [A69](two-sided-cyclotomic-extensions-agent69.md). The new ingredient is a telescoping one-bit potential for the incoming and outgoing anchor's membership in the global short-row span. We also give a short support-count proof of the initial carry rigidity, a classification of exact total monomials, and a global actual-valuation bound.

## 1. Model and statements

Fix odd prime p and e>=2. A block has d>=1 long gates, a scalar input a, and fresh acting variables t in an arbitrary linear subspace W<=F_p^d (thus t_i are the acting coordinates, not necessarily independent). The fresh space W is independent of all variables before this block. It has simultaneous linear filters

    L_i^+(a,t)=c_i a+(M t)_i,    L_i^-(a,t)=z_i a+(N t)_i.

The admissibility condition is L_i^+=0 when t_i!=0 and L_i^-=0 when t_i=0. Only the active rows L_i^+ cost short directions. This is precisely the finite-group-realizable two-sided model of A69; A39's shared-short forward model is its L^-=0 case.

Let j(t)=sum_(i:t_i!=0) 2^i. Write A_j,B_j for the numbers of admissible t with support index j at a=1,0 respectively; all other nonzero input slices have the same counts by scaling. Define A(X)=sum A_j X^j, B(X)=sum B_j X^j, F=B+(X-1)A, K=ord_X F. Since the origin contributes, F(X)>0 at every real X>1. Given a scalar linear output b=v(a,t), let U_j,V_j count the respective input-1 and input-0 roots additionally satisfying b=0, and G=V+(X-1)U. Then G(X)>0 for X>1. All counts here are integers.

The block receives old zero/nonzero masses (P,P(X-1)), with X=p^u, u>=1. The new total and output-zero masses are P F(X) and P G(X) exactly. The next block can therefore receive the same form of input if F(p^u)/G(p^u)=p^u' for a positive integer u'. We call G=C' X^h with C'>0 an exact monomial zero-output normalization, and call it useful when h<K. Its leading gain is g=K-h.

For a chain, start with an independent scalar a_1; recursively a_(j+1)=v_j(a_j,t_j) is a scalar linear form of the existing variables, and add each fresh W_j independently. Let P_old denote the span of ALL preceding active rows as forms on the existing variables. Define f=1 if the input a belongs to P_old, f=0 otherwise; likewise f'=1 if the output b belongs to the new enlarged active-row span. Let Delta be the actual rank increment of the active rows in this enlarged span, and m=rank(M:W->F_p^d).

**Local potential theorem.** Every useful exact monomial zero-output transfer obeys

    g <= 2^(Delta+f-f').                                      (1)

The exponent on the right is a nonnegative integer for such a transfer. In particular for an interval of useful transfers

    prod g_i <= 2^(sum Delta_i + f_start - f_end).              (2)

This handles arbitrary dependent fresh actor codes and simultaneous inactive filters, and does NOT assume that the active-row rank of a whole chain is the sum of its local scalar-input row ranks.

**Actual valuation theorem.** Take any chain of n such blocks, D=sum d_i, k=rank of the global active-row span=sum Delta_i, initial masses 1 and p-1 (thus u_1=1). Let every intermediate G_i be an exact monomial (not necessarily useful), and require that the evaluated scalar ratios really are positive powers of p so the next binary schedule is legal. No normalization is required of the terminal block. If all F_i are monomials, the realized finite p-group H satisfies

    v_p |Hom(C_(p^e),H)| = O_(p,e)(D+k+(n+1)^2 2^k).         (3)

Without assuming any F_i monomial, writing d_* = max d_i, the uniform bound is

    v_p |Hom(C_(p^e),H)| = O_(p,e)(D+k+(n+1)^2(d_*+2)2^(k+d_*)).   (4)

The group rank r is at least (p-1)D+k, and k<=D. Consequently the logarithmic upper rate is 1/p for all exact-total-monomial chains, with no restriction on block sizes, and also for arbitrary exact-normalized scalar chains with d_*=o(r) (in particular any fixed finite menu of blocks). The independent forward gates attain rate 1/p, so this architecture cannot improve it by sharing active rows. The theorem does not impose a fictitious rank charge on inactive rows.

## 2. Carry rigidity by a support-count squeeze

Put L=2^d-1 and extend all coefficient lists by zero outside 0..L. B_0=1 always. If K>0, the constant term gives A_0=B_0=1, so the a coefficient in every inactive row is zero. Summing the coefficient equations below K gives

    A_j = sum_(l<=j) B_l >=1,                 0<=j<K.       (5)

For every singleton weight 2^i<K, existence of its input-1 root implies e_i belongs to W. Since this root tests the inactive row L_l^- for every l!=i, all those rows vanish on e_i (their a coefficients already vanish). Define I={i:2^i<K}. On the coordinate subspace W_I=span{e_i:i in I}, ALL inactive conditions hold automatically whenever their own t coordinate is zero, for every a.

Now take any nonempty support S of index j<K; its axes are in I. With t supported in S the active equations for exact support S are the affine principal system

    M_(S,S) t_S = -c_S.

The kernel size is an upper bound for A_j, since A_j>0 and the full affine solution set is a coset of that kernel. Any kernel vector extended by zero is an admissible homogeneous root: even if its actual support is smaller than S, its tested active equations vanish and the inactive equations are automatic on W_I. Consequently

    A_j <= |ker M_(S,S)| <= sum_(R subset S) B_(j(R))
          <= sum_(l<=j) B_l = A_j.                         (6)

Every inequality is equality. All affine solutions must have exact support S. A nonzero kernel direction has some nonzero coordinate, and adding a suitable scalar multiple to an affine solution kills that coordinate. This contradicts exact support for every solution. Thus the principal matrix is invertible, A_j=1, and B_j=0 for positive j<K. This proves

    A_j=1 and B_j=1_(j=0) for all 0<=j<K,
    M_(S,S) invertible whenever j(S)<K.                    (7)

This argument includes dependent W and both filters; the availability and inactivity of the low axes were proved before using a principal system.

If m<d and K>2^m, the first m+1 axes lie in I. The full active map M restricted to their span has a nonzero kernel vector. It is an admissible homogeneous root of index at most 2^(m+1)-1, which cannot lie below K by (7). Together with the degree bound for m=d, this gives

    K <= 2^d, and if m<d then K <= 2^(m+1)-1.              (8)

In particular K<=2^(Delta+1) for any block, even a terminal block that need not normalize.

**Exact total monomials.** If F=C X^K, C=B(1) by evaluation at 1. Summing coefficient equations at j>=K gives A_j=B_(<=j)-C=-B_(>j), so A_j=0 there and B has no support above K. By (7), the only possible nonzero homogeneous supports are the empty support and the support of index K. If K has at least two bits, all those axes lie in I; on that support the kernel of its principal matrix has no nonzero vector of smaller support. Such a kernel has dimension at most one, since a two-dimensional space has a nonzero vector with some coordinate zero. If K is a singleton, its acting coordinate space itself is one-dimensional. Scaling symmetry then gives B_K either 0 or p-1. Thus C is 1 or p. This includes K=2^d (where B_K=0), and K=0 simply gives F=1. In particular

    v_p F(p^u) = K u + delta, delta in {0,1}.               (9)

For illustration, in the forward independent-actor full-terminal case K=2^d-1 with C=p and local short rank d-1, the rank-saving p-cycle length d=p is forced, not just an example. The full M kernel is the one full-support line w, and c is in its image. The p full-system solutions at a=1 form t0+u w. Each has proper support. Its support is maximal among proper supports: any proper larger support has invertible principal matrix by (7), but the common-system solution already solves its affine equations with an extra zero coordinate. Hence each point on the affine line omits exactly one coordinate. Each coordinate has a unique zero on that line since w has full support. Counting the zeros gives d=p.

## 3. Exact useful output normalization and common-kernel witnesses

Suppose G=C' X^h with h<K. We have V_0=1 and C'=V(1). For j>=h the coefficient sum yields

    U_j = sum_(l<=j) V_l-C' = -sum_(l>j) V_l <=0.

Nonnegativity forces U_j=0 there and V_l=0 above h. Since V_j<=B_j=0 for 0<j<=h<K, we obtain the stronger exact description

    C'=1, V_0=1, V_j=0 for j>0,
    U_j=1 for j<h, U_j=0 for j>=h.                          (10)

Thus the output form b is nonzero on every nonzero admissible homogeneous root. In particular it is injective on the common active kernel in any subspace of W_I; that kernel has dimension at most one. If f'=1 (the output is in the global active span), that kernel is actually zero: take all old variables zero, so a=0, and any homogeneous fresh common-kernel vector; it annihilates all old and new active rows, and would also annihilate b, contradicting (10).

If h>0 then the input-axis root has b=0, so v(1,0)=0. All singleton indices below h have their unique root mapping to zero, hence v(0,e_i)=0 for those axes. If h is not a power of two, the support of index h uses only such axes, and its unique input-1 root exists since h<K. It would map to zero, contrary to U_h=0. Therefore h=0 or h is a power of two.

A useful further implication is:

    If there exists t in W_I with M t=-c and v(1,t)=0,
    then h>0 and K<2h.                                     (11)

Indeed this common-system solution is admissible and has index j<h by (10), so h>0. The axis of weight h is in I and absent from its support. Add that axis to the support. If j+h<K the enlarged principal matrix is invertible by (7), yet the existing common-system solution already solves its affine equations with the added coordinate zero. Thus there would be no full-support solution there, contrary to A_(j+h)=1. Hence K<=j+h<=2h-1. This is the support-extension mechanism of A69, here applied to global-rank state cases rather than only local nominal cost.

## 4. Global short-span state and proof of (1)

The active row span projects to a space of dimension m on the fresh coordinates. Modulo the preceding active row span, the only possible extra dimension is the incoming scalar a. Thus Delta is m or m+1; if f=1 then Delta=m, while for f=0 we have Delta=m iff c is in im M. To see the last equivalence, a row combination annihilating the fresh variables has coefficient on a equal to its dot product with c; all such coefficients vanish exactly when c lies in the column image of M.

We prove the following four exponent bounds (each g is a positive integer).

(a) Always g<=2^(m+1), by (8).

(b) If f'=1, then g<=2^m. Otherwise K>2^m would supply m+1 low axes and a nonzero common active kernel on them, contradicting the last assertion of the first paragraph after (10).

(c) If f=0 and Delta=m then g<=2^m. The only case needing proof is K>2^m. The first m+1 axes are available. Their common active kernel has dimension at most one by (10), so the restriction of M to these axes has rank exactly m and its image is the full im M. Since c is in im M, the affine system M t=-c on these axes has solutions, a line parallel to the homogeneous kernel. The output is nonzero on the kernel direction, so some point of the line has v(1,t)=0. Apply (11); h is a power of two less than K<=2^(m+1)-1, hence h<=2^m and g=K-h<h<=2^m.

(d) If f=0, Delta=m and f'=1 then g<=2^(m-1) (and this case is impossible when m=0). For m>=1, it suffices to treat K>2^(m-1), so the first m axes are available. Since f'=1 the common active kernel on them is zero, so the restriction of M has rank m and full image. Since c is in im M, choose t supported on these axes with M t=-c. Since f=0, an assignment of old variables annihilating every old active row can have a=1. Combine it with this t: all old and new active rows vanish, and hence v(1,t)=0 since f'=1. No old admissibility condition is needed for this linear-algebra argument. By (11), K<2h. By (b)'s proof K<=2^m, so h<=2^(m-1) and g<h<=2^(m-1). For m=0, (8) gives K<=1 (d>=1); c=0. Choose the old assignment as above with a=1 and t=0. This forces v(1,0)=0, so h>=1, contradicting h<K.

Now combine: if f=1, Delta=m and (a) for f'=0 or (b) for f'=1 gives (1). If f=0, Delta=m+1, the same bounds suffice. If f=0, Delta=m, use (c) for f'=0 or (d) for f'=1. This proves (1), including nonnegativity of its exponent. Multiplying cancels intermediate f states and yields (2). The active span is global, so short-row dependencies between distinct blocks are accounted for exactly. In the forward independent-actor case, this also shows that a useful G cannot have m<d-1 (its full homogeneous common kernel is admissible and injects into a scalar output). The one-rank saving at a free input loses at least a factor two unless it spends a previously bound anchor; creating that bound anchor already paid the loss.

## 5. Realized chains and actual exponent bounds

Construct the global elementary quotient Q=F_p a_1 direct sum W_1 direct sum ... direct sum W_n, with a_i recursively substituted and every local active/inactive row retained. Use A69's two-sided cyclotomic realization with lengths e(p-1)+u_i 2^j in block i, short rank k, and D long modules. Its exact root count is

    p^((e-1)k+e(p-1)D) times the weighted admissible-point sum.

The abelian kernel gives rank r>=(p-1)D+k without requiring a trivial joint kernel; with trivial joint kernel the rank equality is A69's rank lemma. Given input masses P_i, P_i(p^u_i-1), the output masses are P_(i+1)=P_i G_i(p^u_i), total P_i F_i(p^u_i). This holds for arbitrary earlier weights, since each nonzero input slice has the same local generating functions and the fresh variables are independent. Initially P_1=1,u_1=1. The scalar ratio hypothesis ensures u_(i+1)>=1 and

    u_(i+1)=v_p F_i(p^u_i)-v_p G_i(p^u_i),
    v_p P_(i+1)-v_p P_i = v_p G_i(p^u_i) <= v_p F_i(p^u_i).

Consequently the terminal weighted sum valuation is at most sum_i v_p F_i(p^u_i). Only intermediate blocks need G_i and the ratio hypothesis.

For exact total monomials, (9) yields u_(i+1)=g_i u_i+delta_i on useful steps (delta_i<=1); nonuseful steps h>=K reset any positive next exponent to at most 1, since v_p G>=h u_i. For any contiguous useful interval starting after a reset or at the beginning, (2) bounds the product of gains by 2^(k_interval+1). The additive +1 per step implies u_i <= (n+1)2^(k_before_i+1). By (8) and Delta_i>=m_i, K_i<=2^(Delta_i+1), so v_p F_i<=K_i u_i+1<= (n+1)2^(k+2)+1. Sum over i and add the group prefactor. This proves (3), including arbitrarily large individual terminal blocks and nonuseful resets.

For general F, every coefficient has absolute value <=2 p^d (at most p^dim W roots per input slice), and F(p^u)<=p^d p^(u 2^d) from its positive expression B+(p^u-1)A. If u>d+1, the first nonzero coefficient at K has p-valuation <=d+1<u, so the higher terms cannot cancel it:

    v_p F(p^u) <= K u+d+1.

If u<=d+1, instead v_p F(p^u)<=d+(d+1)2^d. Put C_*=(d_*+2)2^(d_*+1). The latter steps seed the next exponent by at most C_*. A high-input step u>d+1 with h>=K resets the next positive exponent to <=d+1. All remaining intermediate steps are high-input useful, with u'<=g u+d+1. For a maximal interval of these steps the initial exponent is at most C_* (or 1), hence u_i<=(n+1)C_* 2^(k_before_i+1), by (2). Apply the high-input bound and K_i<=2^(Delta_i+1); the low-input bound is at most C_* directly. Thus every v_p F_i <= (n+1)C_* 2^(k+2)+d_*+1. Summation and the prefactor prove (4). Since p k<= (p-1)D+k<=r and n<=D, the claimed rate bounds follow. This proof tracks exact evaluated scalar ratios, not merely p-adic valuations of formal leading terms.

## 6. Evidence and limits

[Lean arithmetic](../sims/ScalarCarryChains8.lean): twelve named declarations checked with Lean 4.36.0-rc2 b35cb10c and warningAsError; only standard propext, Quot.sound, Classical.choice. They check the coefficient squeeze arithmetic, late-zero-output rule, support enlargement and half loss, local and telescoping rank charges, exponent budgets and affine recurrence, including the general dependent/two-sided potential case. Finite-field, group, polynomial, and rank-state proofs are analytic.

[Exact diagnostic](../sims/check_scalar_carry_chains8.py): 2,268 forward blocks, 165,063 output checks, 32,445 useful monomial outputs (both anchor-rank states checked), including six rank-saving full-terminal classifications; 28,294 general two-sided/dependent blocks, 129,165 output checks, 69,810 useful monomial outputs (both rank states checked). Includes every one-dimensional subspace of F_3^2 and every pair of active/inactive row systems there, normalized ternary d=3 all off-diagonals, randomized larger charts, and p-cycle examples for p=3,5,7. All PASS with deterministic seeds. Counts include inadmissible K=0 instances in block totals; finite diagnostics are not an unbounded proof.

A39 and A69 already prove local additive-rank monomial-output barriers. Do not count those as new. The result here closes the previously open non-additive *global active-row rank* loophole for scalar exact-normalized chains, and gives actual count rather than only formal gain bounds. It leaves genuinely nonmonomial zero-output masses (even if their ratio with the total is a monomial), hidden multi-anchor/multistate control, nonbinary weight schedules, a giant nonmonomial-total block at small incoming exponent, and non-cyclotomic group constructions open. In particular it does not resolve the growing-sublinear Fourier dimension question in the separate arbitrary central shear family. No sub-agent was available; independent review requested.

## Further extension in the same incarnation

[Exact scalar ratio chains](scalar-ratio-chains-agent8.md) proves the nonmonomial-zero-output exact-ratio extension. It uses degree loss and fractional global rank potential, then turns evaluated exact p-power ratios at u>=2d+3 into formal identities. Thus all exact scalar binary ratios have upper rate 1/p whenever the largest *low-input* block is sublinear. The stronger 2^k bound for exact-total-monomial chains here remains valid without that size condition. Macroscopic low-input blocks and genuinely nonexact/multistate/nonbinary control are still open.
