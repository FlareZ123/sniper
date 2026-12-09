# All finite abelian p-group sources: exact action-orbit factors and earlier rank transition

Agent 89, 8 December 2026. Author-level analytic companion to [A106's exact unrestricted rank minimum](exact-rank-minimum-agent106.md), [earlier low-rank abelian results](abelian-small-rank-minima-agent89.md), and [the elementary-source transition](elementary-rank-transition-agent89.md). The latter is recovered, not counted again. This extends the new plateau to every non-elementary abelian source and moves the all-residue exact transition earlier still. Independent review and external priority remain open; no new original-problem count.

## Statements

Let P be a finite abelian p-group with d>=2 cyclic factors (counting multiplicity). Write

    P = product_e (C_(p^e))^(d_e),  d=sum_e d_e,
    n=|P|, c=v_p|Aut(P)|, L=floor(r/n),
    epsilon=0 if P is elementary abelian, 1 otherwise,
    B=d-2+epsilon.

For r>=1 let mu_P(r) be the minimum of v_p|Hom(P,H)| over all finite p-group targets H of p-rank exactly r.

**Theorem A (all abelian sources).**

    mu_P(r) >= r + min(B,c-L).                         (1)

**Theorem B (all-residue exact transition).** For every r with L>=c-B,

    mu_P(r)=r-L+c.                                     (2)

For non-elementary abelian sources this is the threshold L>=c-d+1. The equality boundary and every residue of r modulo n are included, at all primes including 2. A106's previous restricted equality threshold was L>c. The new threshold moves that by d complete n-blocks for a non-elementary source (d-1 for an elementary source). For cyclic sources A106 already solves every rank, so we exclude d=1. The r=0 target is trivial.

**Theorem C (exact action-label factor and pointwise bound).** Let T be a fixed nonzero core of dimension t<=r in the core/twist partition of Hom(P,H). Let alpha:P->Aut(T) have kernel K, image Q, q=|Q|. Put P[p^e]={x:p^e x=0} and

    b_e=log_p |alpha(P[p^e])|,
    W_e=pr_e(K[p^e] mod pP) inside the e-th block F_p^(d_e),
    w_e=dim W_e, k_e=d_e-w_e, k=sum_e k_e.

There is a direct factor U<=K of P with exactly w_e factors of order p^e, and P=U x A with A having k_e factors of order p^e. The exact p-valuation of the source-automorphism orbit of alpha is

    a(K)=sum_e d_e(b_e-k_e)+sum_e binom(k_e,2).          (3)

In particular a(K)>=binom(k,2). If K=U (the residual action on A is faithful), then q=|A|, b_e=sum_f min(e,f) k_f, and

    a(K) = binom(k,2)+Delta,
    Delta = sum_{e<f}(d_e k_f+d_f k_e-k_e k_f)
            +sum_{e,f}d_e k_f(min(e,f)-1).              (4)

For non-elementary P and k>=1, Delta>=1. The combined contribution from a fixed T and the whole action-label orbit is divisible by

    p^[r+a(K)+(d-k)ceil(t/q)-floor(t/q)]  if K=U,
    p^[r+a(K)+(d-k)ceil(t/q)]             if K!=U.       (5)

The formula for k=0 reads r+(d-1)t (trivial action). It is permissible to use t=r for all maps if the target has a normal maximum elementary abelian subgroup. The formula (3) uses the entire source automorphism group, not just block-preserving automorphisms, and is exact even when the kernel is not a direct summand.

## 1. Exact p-part of an action stabilizer

Use additive notation for P. An endomorphism of P is invertible iff its reduction on P/pP is invertible: surjectivity modulo p forces the image to be all of P by iteration through the finite p-power filtration. This reduction is block triangular in order of increasing e, since an element of order dividing p^e has zero mod-p coordinate in every higher-exponent block. The diagonal block in degree e consists of arbitrary d_e by d_e matrices over F_p. If

    S=log_p|End(P)|=sum_{e,f} d_e d_f min(e,f),

then the fraction of endomorphisms which are automorphisms is product_e product_{j=1}^{d_e}(1-p^(-j)). Thus

    c=S-sum_e d_e(d_e+1)/2.                            (6)

The stabilizer of alpha under precomposition by Aut(P) consists precisely of invertible endomorphisms id+delta with delta in Hom(P,K). For each generator of the e-th block, its delta image can be any element of K[p^e], independently of all other generators. Its e-th diagonal mod-p projection ranges uniformly over W_e. Thus the delta diagonal matrix is uniform on Hom(F_p^(d_e),W_e). The condition that id+delta on that diagonal be invertible is equivalent to invertibility of its restriction on W_e: the induced operator on the quotient by W_e is the identity. The restriction of delta to W_e ranges uniformly over End(W_e). Consequently the invertibility proportion on this block is product_{j=1}^{w_e}(1-p^(-j)). Conditions across different blocks are independent. If D=log_p|Hom(P,K)|=sum_e d_e log_p|K[p^e]|, the stabilizer valuation is

    D-sum_e w_e(w_e+1)/2.

Subtract from (6). Since S-D=sum_e d_e b_e and

    d_e(d_e+1)/2-w_e(w_e+1)/2=d_e k_e-binom(k_e,2),

we obtain (3).

Choose a basis of W_e in each block and representatives in K[p^e], to serve as w_e of the new cyclic generators in degree e. Complete the diagonal basis with k_e other generators in the original e-th block. The resulting simultaneous generator substitution gives an endomorphism of P (each prescribed image has order dividing the original generator order), invertible modulo p by its triangular diagonal bases, hence an automorphism. The selected generators in K generate a direct factor U, and the remaining generators generate its complement A. After the substitution, W_e is the span of the w_e killed coordinates. In particular any kernel element of order dividing p^e has zero active e-th diagonal coordinate mod p.

For every e, the image of the active factors of orders <=p^e lies in alpha(P[p^e]). Starting with the smallest exponent, successively adjoin the active e-th block to the image of all smaller active blocks. This increases the order by at least p^(k_e): if the quotient generated by that block needed fewer than k_e generators, there would be a primitive linear combination of its k_e generators whose image is in the smaller-block image plus p times the e-block image. Subtract an appropriate smaller-block element and a p-multiple in the e-block to obtain an element of K[p^e] with nonzero active e-th diagonal coordinate, impossible. Therefore b_e>=sum_{f<=e}k_f. Substitution in (3) gives

    a(K)>=sum_{f<e}d_e k_f+sum_e binom(k_e,2)
         >=sum_{f<e}k_e k_f+sum_e binom(k_e,2)=binom(k,2).

If K=U, then alpha is injective on A and b_e=log_p|A[p^e]|=sum_f min(e,f)k_f, giving (4) by expansion. Every term in Delta is nonnegative: for example d_e k_f+d_f k_e-k_e k_f>=k_e k_f. If some active factor has exponent e>=2, the second sum has a positive diagonal term. If none does and k>=1, all active factors have order p while non-elementary P has at least one inactive higher factor, which contributes d_f k_1>=1 to the first sum. This proves Delta>=1 in all claimed split cases.

## 2. Cocycles, multiplicities and the universal plateau

We use the core/twist action established in A106 section 2 and reconstructed in the elementary companion. For a fixed maximum elementary subgroup E<=H of rank r, the core of f:P->H is T=intersection_{g in P} f(g) E f(g)^(-1). It contains a central C_p of H, so t>=1. Fix T and the conjugation action alpha; conjugation by E and twisting by Z^1(P,T_alpha) give orbits of size p^(r-t+z), where z=dim Z^1(P,T_alpha). (Indeed the stabilizer pairs correspond exactly to a in T, with the forced coboundary twist.) Precomposition by every source automorphism preserves T, bijects the strata for the two action labels, and transports cocycles. Thus all strata in the action-label orbit have equal counts, and their sum gains the exact orbit factor a(K) from (3).

Let s=dim T^P=dim T^Q. Since U acts trivially and P=U x A, restriction of a cocycle to U is an arbitrary homomorphism U->T^A, and restriction to A is an arbitrary A-cocycle; conversely the sum of these determines a cocycle on the product. Hence

    z=dim Z^1(A,T)+(d-k)s.

For any finite p-group B0 and finite-dimensional F_p[B0]-module V of dimension t, with invariant dimension s, A106's regular embedding V->F_p[B0]^s gives z_B0>=t-floor(t/|B0|). If its action is nonfaithful the stronger z_B0>=t holds, by embedding the quotient module and using a kernel element of order p (A106 section 1). In addition s>=ceil(t/q) by applying the regular embedding to the image Q. Use B0=A. If K=U, A acts faithfully and |A|=q. Otherwise K intersect A is nontrivial, so z_A>=t. The two alternatives give (5). For k=0 the action is trivial and z=dt.

Now consider all nonfaithful actions. If k=d, then K!=U and a(K)>=binom(d,2)>=d-1, hence the gain beyond r is at least d-1. If 1<=k<d and K!=U, the gain is at least d-k+binom(k,2)>=d-1 (since s>=1). If 1<=k<d and K=U, write m=ceil(t/q)>=1, f=floor(t/q)<=m; then

    (d-k)m-f+binom(k,2)
         >= d-k-1+binom(k,2) >=d-2.

In the non-elementary case add Delta>=1 to get d-1. Trivial actions have gain (d-1)t>=d-1. Thus the whole nonfaithful part is divisible by p^(r+B), with B=d-2+epsilon. Faithful actions gain c from (6) and at most floor(t/n)<=L is lost to the regular-module estimate, giving divisibility by p^(r-L+c). Adding these proves (1).

## 3. Construction for the high region, including every residue

Write r=Ln+u with 0<=u<n and L>=c-B. We have L>=1 and L+1>=d: in (6), c>=binom(d,2)+epsilon, for example use the upper-triangular elementary transvections ordered by cyclic exponents and the diagonal p-parts, as in A106 section 5 (or expand (6) directly). Hence c-B>=binom(d,2)-d+2=1+binom(d-1,2)>=d-1.

Let R=F_p[P], a truncated polynomial ring with one variable for each cyclic factor, truncated at p^e for that factor. Every dimension 0<=v<=n occurs for an ideal generated by at most d elements. Proof by induction on d: writing R=R'[x]/(x^m) with m=p^e, let n'=dim R' and write v=j n'+b, 0<=b<n'. Take x^(m-j)R when b=0; otherwise add to this ideal the lifts multiplied by x^(m-j-1) of a <=d-1 generated ideal of R' of dimension b. The layers in x show that the dimension is precisely v and the number of generators <=d.

For u=0 take M=R^L. For u>0 take a nonzero proper ideal D of dimension n-u as above and a surjection R^(L+1)->D; this is possible by the generator budget. Let M be its kernel, of dimension r. D has invariant dimension 1 since it is a nonzero submodule of the regular module. The norm element kills D: if its product with a v in D were nonzero, the map R->D given by multiplication by v would be injective because every nonzero submodule of R contains the norm line, a contradiction to dim D<n. Consequently M has invariant dimension L+1, the whole invariant space of R^(L+1). The regular-module cocycle calculation gives

    dim Z^1(P,M)=r+1-(L+1)=r-L;

for u=0 the same formula follows from regular coboundaries. Define H=M semidirect P for the inherited action. Its elementary rank is r: any elementary subgroup projecting to S<=P of order m0=p^j>=2 has base intersection in M^S. For u=0, its rank <=Ln/m0+j<=r. For u>0 its rank <=(L+1)n/m0+j<=r, since

    Ln+u-(L+1)n/m0
       = n[(L-1)(1-1/m0)+(1-2/m0)]+u
       >=m0-2+u >=m0-1 >=j.

The base M itself attains r and is normal. Every homomorphism P->H is an endomorphism psi:P->P in the quotient together with a cocycle on M for the pulled-back action. For automorphisms psi the contribution is |Aut(P)| p^(r-L), of valuation r-L+c. All other psi give a nonfaithful action (even if the inherited action of P on M were not faithful, since ker psi acts trivially). Apply (3)-(5) to the kernel and image of psi itself: the endomorphism labels in each source-automorphism orbit have equal cocycle dimensions. The regular estimates for the residual action and invariants hold for the abstract image of psi even if its inherited action has further kernel. This proves that the nonautomorphism contribution is divisible by p^(r+B) exactly as above. If L>c-B, the faithful leading term has strictly smaller valuation, proving equality.

## 4. Equality boundary for non-elementary sources

Now let P be non-elementary (B=d-1) and L=c-d+1. The desired valuation is r+d-1, so we must avoid possible cancellation at this level. Use the same constructed H and count by projection-label orbits of psi; throughout the following t=r>=n. Define U,A,k,q,a(K) from the kernel of psi (not necessarily the kernel of the inherited action on M). If residual K intersect A is nontrivial, the action is certainly nonfaithful. If it is trivial, use the regular lower bound and s>=ceil(r/q) even without a faithful inherited action. Thus every estimate below is valid.

**At least two killed direct factors.** If k<=d-2, put l=d-k>=2. In the split case q=|A|<=n/p^l and so ceil(r/q)>=p^l. Formula (5) gives gain >=(l-1)p^l+binom(k,2) > d-1, since (l-1)p^l>=4(l-1)>=l+2 and binom(k,2)>=k-1. In the nonsplit case q<=|A| and gain >=l p^l+binom(k,2), stronger still. The trivial action is also covered by the same estimate, or directly by (d-1)r.

**Exactly one killed direct factor.** If k=d-1 and K!=U, gain >=p+binom(d-1,2)>d-1. If k=d-1 and K=U, gain >=a(K)>=binom(d-1,2)+Delta. For d>=4 this is >d-1 by Delta>=1. For d=3, Delta>=2: if both active factors are of order p, the inactive high factor contributes 2 to the cross sum; if both active factors have the same high exponent, their diagonal contribution is at least 4; if their exponents differ, at least one is high, giving a positive cross term and a positive diagonal term. Thus a(K)>=3>d-1 also for d=3. For d=2 there is one active factor; Delta>=2 unless that factor has order p and the inactive factor is higher. Indeed an active high factor has a diagonal contribution at least 1 and either the other factor shares its exponent (diagonal at least 2) or gives a positive cross term. In the exceptional high-times-low source P=C_(p^e) x C_p, e>=2, with the active factor C_p, the split bound gains the extra ceil(r/p)-floor(r/p)=1 whenever p does not divide r. The ranks divisible by p will be handled by a separate witness below.

**No killed direct factors.** Suppose k=d and psi is not injective. The gain is at least binom(d,2), strictly >d-1 for d>=3. For d=2, if a(K)>=2 we are also done. Suppose a(K)=1, and all w_e=0. We distinguish equal and distinct exponents.

- If the two factors have the same exponent e>=2, equation (3) gives a(K)=2(b_e-2)+1, so |im psi|=p^2. The image needs two generators (the absence of a primitive kernel vector says that the kernel lies in pP). It is therefore elementary abelian. Both generators' actions on M have order dividing p, and their source norms of length p^e vanish. The cocycle equations reduce to the single equation X b_y=Y b_x for commuting nilpotent X,Y. Its solution dimension is r+dim M/(XM+YM)>=r+1: the linear map (b_x,b_y)->X b_y-Y b_x has image XM+YM, a proper subspace since commuting nilpotent endomorphisms have a joint nonzero coinvariant (apply the invariant-vector fact to the dual). Thus gain >=2.
- If their exponents are e<f, then b_e>=1, b_f>=2, and a(K)=(b_e-1)+(b_f-1)=1 forces b_e=1 and b_f=2. The smaller generator's action has order dividing p, the larger's action has order dividing p^2. For e>=2, f>=3 both source norms vanish and the preceding norm-free argument applies. The remaining source is P=C_p x C_(p^f), f>=2; when p divides r it too has the separate witness below. If p does not divide r, the high generator norm is vacuous unless f=2 and the projection image is cyclic of order p^2. This exception is impossible with k=d: in it the high generator projects to a generator and the low generator to a p-multiple of that generator, so subtracting the corresponding multiple of p times the original high generator gives a kernel element of order p with nonzero low diagonal, contradicting w_1=0. Thus the high norm always vanishes in the remaining case.

Here is the required one-norm estimate. Let X,Y be the commuting nilpotents of the low and high generators, with X^p=0. A cocycle is a pair b_x,b_y satisfying X b_y=Y b_x and X^(p-1)b_x=0. Put V=M/XM, of dimension b=dim ker X. The map X^(p-1) factors through V, with rank a=rank X^(p-1). Its kernel V0 of dimension b-a is Y-invariant. The condition on b_x modulo XM is exactly membership in V0 intersect ker(Y on V); for each such residue there are dim(XM)=r-b free coordinates in b_x and dim ker X=b in b_y. Hence

    z=r+dim(V0 intersect ker(Y on V)).

If p does not divide r then b>a: equality would mean every Jordan block of X has length p, forcing p|r. Since Y is nilpotent on nonzero V0, the intersection is nonzero, so z>=r+1. This again raises the total gain to >=2. This argument also includes p=2.

This completes strictness of every nonautomorphism contribution except possibly at d=2, P=C_(p^e) x C_p (e>=2), p|r. For these ranks use H=F_p[C_p]^a semidirect C_p with r=ap, a=r/p. Its rank is r by the regular module argument. There are three types of projections P->C_p: trivial; nonzero on the low factor (p^2-p choices); zero on the low factor but nonzero on the high factor (p-1 choices). With a regular blocks, each nonzero projection gives the commutation equation of one regular cyclic action, with r+a free coordinates before norm constraints. The low nonzero action imposes exactly a independent norm constraints (one per regular block); if low action is zero neither norm imposes a constraint, since the high source exponent is >=p^2. Thus

    |Hom(P,H)|=p^(2r)+(p^2-p)p^r+(p-1)p^(r+a).

Here r>=n=p^(e+1), hence a>=2. The middle term has valuation r+1 strictly less than the other two (r>=2 and in fact much larger). This attains r+1=r+d-1 at the boundary. In every other case the original faithful leading term had unique smallest valuation. The non-elementary equality boundary is proved. For elementary P the earlier companion proves the equality boundary, so (2) holds for all abelian sources. QED.

## 5. Scope and reproducibility

This result strengthens the restricted p-group-target rank minimum, not the unrestricted minimum already established by A106. The exact action-label orbit valuation (3) is the new mechanism. It retains all source-automorphism multiplicities even for nonsplit kernels. The higher-rank construction itself is A106's regular and residue construction, with the generator budget improved to the number of cyclic factors. The exact intermediate rank problem outside the high region is still open in general; for non-elementary sources (1) is a new lower bound at every rank. In particular for C_(p^e) x C_p, e>=2, the separate regular C_p witness above actually attains r+1 whenever p|r, r>=2p and L<=c-1, since then (1) has plateau r+1. This includes many new intermediate exact ranks, not merely the equality boundary.

[Lean](../sims/AbelianRankTransition89.lean), Lean 4.36.0-rc2: all ten reported declarations PASS; only propext and Quot.sound; no sorryAx. The finite-group arguments remain analytic. [Python exact enumeration](../sims/check_abelian_rank89.py): 16 source types at p=2,3, 498 kernels, 5,569,814 literal automorphism/kernel tests, 398 split kernels and 32,321 plateau/boundary checks PASS. The literal stabilizer counts were computed from generating endomorphism tuples rather than the formula under test. These are supporting diagnostics, not a full formalization or independent review. External priority is not asserted.
