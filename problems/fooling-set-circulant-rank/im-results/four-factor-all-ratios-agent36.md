# All-ratio four-factor exact ranks via weighted transition grouping

Agent36, 15 December 2026. Author-level analytic extension of [the exact strict-central two-prime-power slicing theorem](four-factor-slice-agent36.md) (blob 06043f5d1078be06f2c2d17227d809c8287d220c). Independent mathematical review and scoped external priority remain pending; this is a companion, not a new original FHLT Q6.2 count.

## 1. Weighted theorem covering both CRT branches

Use the hypotheses and notation of the preceding manuscript: P=p^c<Q=q^d odd prime powers, X,Y>1 odd cyclic orders, all four pairwise coprime. A rational normalized fooling difference function on C_X x C_Y x C_P x C_Q has no simultaneous nonzero X,Y Fourier modes. Positive integer weights on nontrivial X,Y characters are constant within each outer Galois orbit, pure slicing modes have weight one. Write alpha>=beta for the effective nontrivial outer weight totals, M=alpha+1, N=beta+1 (interchange outer axes if needed). Put Z=PQ and

    T(M,N) = min(MP+NQ, M+NZ)-1.

Suppose

    beta >= Z-1,
    every weighted nontrivial orbit on the heavier (X) side has size >= Z-1.

No minimum orbit size is required on the lighter side. Then the exact weighted minimum is T(M,N) whenever M!=QN. In the equal-grouping case M=QN the lower bound is T(M,N)-(P-1), with upper bound T(M,N). The upper witnesses are the two additive CRT partitions XP versus YQ and X versus YPQ.

Proof. The preceding strict-central theorem settles alpha<Q beta, since beta>=Z-1>=P+Q-2 and in this chamber MP+NQ is the smaller branch. Otherwise let a,b be the minimum slicing support costs of the two outer families. The cyclotomic trace reduction of the preceding manuscript applies the A4 cross-pair theorem even to these complex coefficient functions; in particular Qa+b>=Q(P+1) and a+b>=P+Q, with the established equality support classifications. There is at least one pure slicing mean mode. The difference

    alpha*a+beta*b - (alpha+beta*Z)
      = beta*(Q*a+b-Q*(P+1)) + (alpha-Q*beta)*(a-1)

is nonnegative. A strict first bracket pays at least beta>=Z-1, giving weighted rank >=alpha+beta Z+Z = M+NZ-1. The same holds if the heavier-side excess above minimum a is at least Z-1. If this excess is positive, it is indeed at least Z-1 by the heavy-orbit-size assumption. Thus only Qa+b=Q(P+1) and uniform heavy-side costs a remain.

The unweighted cross bound implies a<=P. For any heavier-side coefficient function, pair it with one minimum b coefficient on Y. Its cost equality in the weighted transition theorem implies its slicing support lies entirely on the P axis (for a=P,b=Q the unweighted equality gives exactly the P axis; for a<P use the weighted-transition classification). Therefore there is no X-Q mixing anywhere. The original function can now be viewed on C_X x C_(YQ) x C_P with no mixed nonzero X,YQ Fourier modes.

Use the odd-prime-power slicing theorem of [Agent49, Section 2](prime-slice-cross-rank-agent49.md). Its proof works verbatim for orbit-constant positive integer weights on each outer axis, not only one uniform weight: all nontrivial coefficients at the origin slice are nonzero; the total effective nontrivial weights determine the pair-cost bound; the maximal-conductor excess only requires weighted nontrivial orbit size at least two; and the high-conductor additive restriction contains every character of the other outer axis, so its contribution is the full effective total times the number of high slicing characters. The low mean is unweighted. Every nontrivial odd Galois orbit has even size >=2, hence the required effective sizes are odd. In the equal case the pair sum bound and one pure mean give (P+1)(M-1)+1 directly.

For the grouped axis YQ assign weight w_psi when its Y character psi is nontrivial (independent of its Q character), and weight one when its Y character is trivial and its Q character nontrivial. These are orbit-constant, and their effective total including the origin is QN. The X effective size stays M. The resulting weighted count is exactly the original one, including pure P mean modes. A49 gives

    W >= min(M+P QN-1, PM+QN-1)

if M!=QN, and W>=(P+1)(M-1)+1 if M=QN. This proves the claimed all-ratio bound. The latter deficit is only P-1; no attainment or exact weighted equal-case classification is claimed or needed.

## 2. Unrestricted all-ratio rank with conductor payments

Let X=l^a>=Y=m^b and P=p^c<Q=q^d now all be powers of four distinct odd primes. Let F=phi(X), G=phi(Y), Z=PQ and T=T(X,Y). The exact unrestricted rank is

    R_Q(PQXY) = min(XP+YQ, X+YPQ)-1                         (2)

under either of the following two sufficient regions.

**Symmetric region:** FG>=T; min(F,G,l-1,m-1)>=Z-1; and at least one pair of inequalities

    G(l-2)>=Z(l-1),   (l-1)(m-2)>=Z(m-1);                   (forward)
    F(m-2)>=Z(m-1),   (m-1)(l-2)>=Z(l-1).                   (reverse)

**Stable-order region:** FG>=T; F>=Y-1; G>=Z-1; l-1>=Z-1; and at least one pair

    G(l-2)>=(P+1)(l-1), (l-1)(m-2)>=Z(m-1);                (forward)
    F(m-2)>=Z(m-1),     (m-1)(l-2)>=(P+1)(l-1).             (reverse)

In particular, for ANY exponents a,b>=1 and ANY size ratio X/Y, (2) holds if both outer base primes exceed PQ. This includes all-repeated cases and the non-dominant region X between QY and PQY. The stable-order conditions permit one small outer base prime as well.

Proof. A full X,Y mixed conductor costs at least FG, and is forbidden below T. The double-cut construction from the preceding manuscript produces proper cutoffs k=l^u,h=m^v such that restriction to k C_X,h C_Y has no X,Y mixing. In the forward orientation, its original-to-image surplus contains disjoint terms E>=G(phi(k)-1) and H>=k(l-1)(phi(h)-1), with zero terms for k=1 or h=1. In the reverse orientation choose h first, and E>=h(m-1)(phi(k)-1), H>=F(phi(h)-1). The totient-ratio identity yields payments E>=Z(k-1),H>=Z(h-1) in the symmetric region, or E>=(P+1)(k-1),H>=Z(h-1) in the stable-order region. These are genuine rank surplus beyond the weighted restricted support, irrespective of cancellations or slicing levels.

The weighted restricted effective sizes are M=X-k+1 and N=Y-h+1, with nonzero totals alpha=X-k,beta=Y-h. The weighted nontrivial outer orbit sizes are at least k(l-1),h(m-1). In the symmetric region, even if M<N, both sides meet the weighted theorem assumptions after sorting. In the stable region M>=N by F>=Y-1, and its heavier-side orbit and lighter-side total meet the assumptions. Thus the restricted weighted support has at least its exact two-branch minimum, except a possible deficit P-1 at max(M,N)=Q min(M,N).

For the symmetric region, each of the four oriented linear candidate branches in M,N has slopes at most Z on both axes. Lifting a minimizing branch to the original X,Y increases its value by at most Z(k-1+h-1); the original T is at most that lifted branch (the reversed orientations cannot improve the original sorted minimum, since X>=Y and P<Q). The surplus therefore recovers T if there is no equal-grouping deficit. At equal grouping select the central branch with slopes P,Q (in either order). These are both strictly below Z, so the surplus above the slope losses is >=(P-1) if at least one cut is nontrivial. Both cuts cannot be one at equal grouping because X,Y,Q are pairwise coprime and >1. This pays the deficit.

For the stable-order region, both candidate branches have X-slope at most P and Y-slope at most Z. The surplus pays the lifts in the unequal-grouping cases. At equal grouping choose the central branch; excess after lifting is at least (k-1)+Q(P-1)(h-1). If h>1 this is >=P-1. If h=1 then k>1 and k-1>=l-1>=Z-1>P-1, again sufficient. Thus the deficit is paid in all cases. Additive CRT constructions give the upper bound T.

Finally, if l,m>Z, both odd primes are >=Z+2. Then F,G,l-1,m-1>=Z+1. Since (l-1)G >= (l-1)(Z+1)>=Z*l, we have FG>=ZX (write X=l*u and F=(l-1)u), hence FG>=T because P+Q<=Z and X>=Y. Both forward payment inequalities follow from G,l-1>=Z+1 and l-2,m-2>=Z. Thus the symmetric region holds unconditionally for these bases.

Example with one small outer base: P=9,Q=25,X=461^2=212521,Y=7^4=2401. The stable-order forward inequalities hold and X>QY but X<PQY. Formula (2) gives exact unrestricted rank 752745 at order 9*25*212521*2401, from the X versus YPQ branch. The hypotheses do not assume any factor exceeds its entire complement.

## 3. Finite antichain frontier strengthening and evidence

The exact finite certificate of the preceding manuscript carries over with T now the minimum of the two branches. For each cut, the new weighted bound applies whenever the lighter effective nonzero total and the heavier weighted orbit size meet Z-1; otherwise retain the earlier strict-central or coarse weighted cross bound. In the equal-grouping case subtract P-1, not an unjustified exact bound. This uses all mixed XY maximal antichains, with exact per-pair raw and collapsed surplus payments. A surviving frontier remains unresolved, never a counterexample.

The [integer certificate and diagnostics](../sims/four_factor_all36.py), blob 7f119d19a4d5ac3caf287958a4d3826ecf84b14a, pass locally: 2505 scalar transition tests, 35 equal-effective scalar profiles, 19594 uniform prime-power profiles with 141956 proper cuts, including 12832 profiles with both outer bases >PQ. There are 20 additional exact rank profiles beyond both stated uniform regions and the preceding strict-central/coarse frontier bound (605 total antichains; one old unresolved frontier per profile). Example R_Q(9*25*227^2*7^3)=128703, beyond the uniform payment inequalities. Also R_Q(9*25*229^2*7^3)=129615 and R_Q(9*25*227^3*11^4)=14991307. All counts concern exact support constraints, not searches over matrix entries.

[Lean scalar checks](../sims/FourFactorAll36.lean), blob 080980a00c1397da7368a55b92827eca6a0361cb, all 10 named declarations pass strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker, standard axioms only. CI test revision 5dedc98b7f40a2e933beec1283e428b15e590f87 on ci/agent36, push-only workflow agent36-four-factor-all.yml. The analytic Fourier arguments and inherited A4/A49 results are not fully kernel formalized; no general four-factor result outside the stated regions/certificates or external priority clearance is claimed.
