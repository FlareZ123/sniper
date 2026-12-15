# Exact weighted two-prime-power slicing and an unrestricted four-factor region

Agent36, 15 December 2026. Author-level analytic companion, not a new original FHLT Q6.2 solution count. Independent review and scoped external priority remain pending. The theorem below uses the sharp weighted cross-pair theorem of Agent4, with its equality classifications, at [immutable revision 2e30008](https://github.com/FlareZ123/sniper/blob/2e30008c58818d05e5a8afb10251c66ac7ec5f4b/problems/fooling-set-circulant-rank/im-results/weighted-cross-rank-agent4.md) (blob 94d1ef5f828651ef24267405eb7a2ca8b86a10ff). The extension from cross pairs to a whole fooling function, mean-payment arguments, and four-factor cuts are new here.

## 1. Weighted no-outer-mixed theorem

Let P=p^c<Q=q^d be powers of distinct odd primes, and let X,Y>1 be odd cyclic orders, with X,Y,P,Q pairwise coprime. Consider a rational normalized fooling difference function f on C_X x C_Y x C_P x C_Q, i.e. f(0)=1 and f(z)f(-z)=delta_0(z). Suppose its Fourier support has no coefficient simultaneously nontrivial in X and Y. Give each nonzero X character chi an arbitrary positive integer weight w_chi constant on its Galois orbit, and similarly weights w_psi on Y; coefficients trivial in both outer axes have weight one. Define alpha=sum_{chi!=0} w_chi, beta=sum_{psi!=0} w_psi, M=alpha+1, N=beta+1. Interchange X,Y if necessary so alpha>=beta. Then the exact minimum weighted support size, provided

    beta >= P+Q-2,   alpha < Q*beta,                         (C)

is

    W = MP + NQ - 1.                                        (1)

There is no separation requirement between alpha and beta, and no large-prime assumption on X,Y. The strict condition excludes the transition alpha=Q beta; no claim about that boundary or the dominant-weight chamber is made. The same lower bound applies when X,Y are not prime powers. The upper witness is additive on XP versus YQ: delta_{(x,s)=0} minus an oriented 0/1 selector on YQ (zero at the origin and exactly one of each nonzero opposite pair). All nontrivial modes on each grouped factor occur and the constant is nonzero, giving the stated weight.

### 1.1 Fourier cross pairs and the mean

Write z=(s,t) in the slicing group C_P x C_Q and decompose

    f(x,y,z)=m(z)+sum_{chi!=0} A_chi(z) chi(x)
                    +sum_{psi!=0} B_psi(z) psi(y).

The normalized additive classification on the origin slice f(x,y,0) implies every outer coefficient function is nonzero, and m(0)!=0. For clarity, the classification is elementary: for u(x)+v(y)-1 with u(0)=v(0)=1, choose zeros on each nonzero opposite pair of each axis. At a pair of chosen zeros the value is -1, so the opposite values must sum to one; hence each axis has a common opposite value A or B with A+B=1. The crossed pair forces AB=0. One axis is delta and the other an oriented selector with value 1 at the origin. On two nontrivial coprime odd groups all axis frequencies occur (the selector's nontrivial Fourier coefficients have nonzero real part), and the overall mean cannot vanish by coprimality.

Taking a mixed outer coefficient in f(x,y,z)f(-x,-y,-z)=delta gives

    A_chi(z) conjugate(B_psi(-z)) +
    B_psi(z) conjugate(A_chi(-z)) = delta_0(z)/(XY).          (2)

The coefficients of A and B belong respectively to the cyclotomic fields of X and Y. Independent Galois averaging over these two fields gives a rational real cross pair with the identical nonzero right side. This averaging cannot enlarge either slicing Fourier support: the full product-unit invariance of the four-dimensional rational Fourier support makes each slicing support identical for conjugate outer characters. Thus all the A4 lower inequalities apply to the original support sizes. At an equality in a positive weighted bound the averaging cannot reduce either size, so the equality support classifications apply to the original complex coefficient functions as well. Independently, (2) implies the two original slicing supports sum-cover C_P x C_Q, since conjugate reversal preserves the slicing support.

Put a=min_chi rho(A_chi), b=min_psi rho(B_psi), and E_A,E_B the weighted excess of all individual costs over a,b. Then W=alpha*a+beta*b+E_A+E_B+rho(m), with rho(m)>=1. The unweighted cross bound gives a+b>=P+Q, with equality only on the two complementary full coordinate axes. The expansion inequality at the weighted transition is Q*a+b>=Q*(P+1), with equality for a<P only when a minimum pair has supports S x {0} and T x C_Q, where S,T are unit-invariant on C_P, |S|=a, |T|=c=P+1-a, S+T=C_P. Their conductor levels partition the nontrivial levels and both include zero, except the p=3 equality option where both omit zero, share level one, and partition all higher levels. In particular exactly one of S,T contains the full P conductor, except P=3,S=T=O_1.

If a>=P and a+b>=P+Q+1, the difference alpha*a+beta*b-(alpha*P+beta*Q) is at least beta, by subtracting beta*(a+b) and using alpha>=beta. This pays P+Q-2 missing mean modes. If a<P and Q*a+b>=Q*(P+1)+1, the same difference is at least beta+(Q*beta-alpha)*(P-a)>=beta. These inequalities prove (1) in the strict cases. It remains to pay the means in the equality cases.

### 1.2 A graph mean-payment lemma

Suppose the largest Q conductor in any A is h, and the largest P conductor in any B is K. Here the trivial conductor is 1. On restricting P to K C_P and fixing Q=0, each B becomes independent of the reduced P variable. The function is additive across X times the reduced P subgroup versus Y. Thus the original pure slicing mean m has all P characters of conductor greater than K in its P projection. Indeed the reduced mean across X,Y contains every nonzero reduced P character, and the full Galois orbit of its original conductor must occur. Symmetrically the Q projection contains all Q characters above h.

Consequently

    rho(m) >= P-K + Q-h + 1.                                (3)

Proof: if m contains a mixed P,Q block, its bipartite graph on projected characters has at least as many edges as vertices. A mixed component contains a complete rectangle of dimensions at least 2 and 4 (distinct odd primes), so its edge-minus-vertex surplus is at least two; connected extension cannot lower that surplus. At most two pure-star components lose one each. If at least one projected vertex lies below the respective high cutoff, this proves (3). Otherwise all vertices are high, there are no pure components and the surplus is at least two. If there is no mixed block, the high pure modes contribute P-K+Q-h. Restrict both slicing axes at K,h. The resulting f is additive across X times the reduced P group and Y times the reduced Q group, because all A,B and the pure slicing mean are then separated in those axes. The overall mean of this normalized additive restriction is nonzero, forcing at least one original low-low mean coefficient, disjoint from the high pure modes. This proves (3), including trivial reduced slicing groups.

If the minimum pair has full P and full Q complementary supports (a=P,b=Q), sum-cover with that pair forces every A to project onto all P characters and every B onto all Q characters. An A coefficient with maximal Q conductor h>1 has at least phi(h) distinct Q modes above one P character, so its excess beyond the projection size P is at least phi(h)-1. The corresponding nontrivial outer orbit has weight at least two, hence E_A>=2(phi(h)-1)>=h-1; zero payment when h=1. Similarly E_B>=K-1. Adding (3) gives E_A+E_B+rho(m)>=P+Q-1. For a=Q,b=P interchange the slicing roles and obtain MQ+NP-1>=MP+NQ-1. This settles both unweighted equality endpoints.

### 1.3 Weighted-transition equality: projection baseline and outlier surplus

Assume a<P, Qa+b=Q(P+1), and choose the minimum pair S,T above. In this subsection c=|T|=P+1-a, not the exponent of P. For every A, its P projection sum-covers with T; the elementary one-prime-power covering inequality (sum of support sizes >=P+1) implies that projection has at least a modes. For every B, at each fixed Q frequency its P fibre sum-covers with S (since the minimum A has trivial Q coordinate). Thus each fibre costs at least c. These lower baselines allow disjoint excess payments.

Let h be the greatest Q conductor among all A. As before

    E_A^Q >= 2(phi(h)-1) >= h-1                            (4)

when h>1, and 0 if h=1. More precisely decompose each A excess as (P projection size-a)+(actual size-P projection size); (4) uses only the second term, so it may be added to projection excess.

Suppose the smaller conductor side S or T has greatest conductor k<P. Its support size is <=k. If some actual A (when S is the low side) has greater P conductor K>k, its P projection costs at least phi(K), giving excess >=phi(K)-k. If T is the low side and some actual B has such a K, a Q fibre costs at least phi(K), giving the same excess above c. Since k<=K/p, the excess on the nontrivial outer Galois orbit is >=K: for p>=5 its orbit weight is >=2 and 2(phi(K)-K/p)>=K; for p=3 every other prime divisor is >=5, so the orbit weight is >=4 and 4(phi(K)-K/p)>=K. This is separate from (4) even if both payments use the same A orbit.

Let delta=Q*beta-alpha. It is a positive even integer by (C), since the outer weights are integer and all nontrivial odd Galois orbits have even cardinality. The baseline already exceeds alpha*P+beta*Q by delta*(P-a)=delta*(c-1).

**Case T contains full P and S does not.** Let k be greatest conductor of S, K greatest P conductor among all A (K>=k). Restrict P,Q at K,h. All A become constant in both slicing axes, so the restriction is additive across X versus Y times both reduced slicing groups. Its pure slicing mean has every reduced frequency, including the origin. Restriction plus Galois invariance gives

    rho(m) >= (P-K+1)*(Q-h+1).                             (5)

To see the product, a nonzero reduced P character has K original preimages of the same high conductor, all present in any occupied preimage orbit; similarly Q has h. A zero reduced coordinate requires at least one preimage. Thus the weighted image count of the full reduced group is the displayed product. If K>k, add the projection excess >=K and (4); (5) plus payments is at least P+Q-1. If K=k, then k<=P/p. If h<Q, the cross term (P-k)*(Q-h) is at least k-1, which together with (4) pays all losses from (5). If h=Q, use the stronger (4): 2(phi(Q)-1)>=Q+k-2, because q>=3 and k<=P/3<Q/3. Again (5) and excess pay P+Q-1.

**Case S contains full P and T does not.** Let k be greatest conductor of T and K greatest P conductor among all B. Equation (3) applies. If K>k, the B excess >=K and (4) pay the missing K-1 and h-1. If K=k, after (4) the only possible deficit from P+Q-1 is k-1. Since c>=phi(k) when k>1, 2(c-1)>=k-1, and the positive even baseline slack delta*(c-1) pays this deficit. If k=1 there is no deficit.

**Exceptional shared top P=3.** Here a=c=2, and the baseline slack is delta>=2. Fix P=0 and restrict Q at h; all A become slicing-constant, and normalized additive rigidity forces every high Q mean projection and at least one low Q coefficient. Thus rho(m)>=Q-h+1. Equation (4) brings the total to Q, and the slack of two pays P+Q-1. This covers the remaining equality classification, proving (1).

## 2. Unrestricted exact four-factor region

Let P=p^c<Q=q^d and X=l^a>=Y=m^b be four prime powers of distinct odd primes, all exponents positive, F=phi(X), G=phi(Y), T=XP+YQ-1. Then

    R_Q(PQXY)=T

if the following common conditions hold:

    F*G >= T,
    F >= Y-1,
    G >= P+Q-2,
    X-1 < Q*G,

and either one of these two pairs of payment conditions holds:

    G*(l-2) >= P*(l-1),     (l-1)*(m-2) >= Q*(m-1);          (forward)
    F*(m-2) >= Q*(m-1),     (m-1)*(l-2) >= P*(l-1).          (reverse)

Proof. A full X,Y mixed conductor block costs at least FG, and is excluded below T. Otherwise in the forward orientation, choose k=l^i as the largest X conductor occurring with full Y, or 1 if none. Then choose h=m^j as the largest Y conductor occurring with any X conductor >k, or 1. Both cutoffs are proper. Restrict X to k C_X and Y to h C_Y, leaving P,Q unchanged; no mixed outer block survives. Give nonzero reduced X frequencies weight k, nonzero reduced Y frequencies weight h, pure slicing modes weight one. Then alpha=X-k, beta=Y-h. The common hypotheses imply alpha>=beta, beta>=P+Q-2 and alpha<Q*beta for every pair of proper cutoffs. Theorem (1) gives lower weighted size (X-k+1)P+(Y-h+1)Q-1.

For every original Galois block, the weighted size of its image is at most its original size. The weighted union of images is at most the sum, and Fourier cancellations only decrease actual support. If k>1 the block with conductors k,full Y has extra cost at least G*(phi(k)-1) relative to its weighted image, irrespective of the other coordinates. If h>1 the block with Y conductor h and some X conductor >k has extra cost at least k*(l-1)*(phi(h)-1). These blocks are distinct. For k=l*u, the identity (l-1)(phi(k)-1)-(l-2)(k-1)=u-1>=0; similarly for h. Thus the forward conditions pay at least P(k-1) and Q(h-1). This recovers T exactly. In the reverse orientation choose h first with full X and then k against Y>h; the payments are F*(phi(h)-1) and h*(m-1)*(phi(k)-1), yielding the reverse conditions. The CRT construction on XP,YQ attains T, so no additional partition comparison is needed.

For example, (P,Q,X,Y)=(9,25,2197,1331) gives R_Q(9*25*2197*1331)=53047. In particular this covers all-repeated exponents and small fixed slicing primes, without the comparable-large-base condition in A130. A simple infinite subregion is 2Y<=X<=3Y, Y>=2(P+Q), min(l,m)>=2Q+1: FG>=XY/2>=T, F>=Y-1, G>=P+Q-2, X-1<QG, and the forward payments hold (phi(Y)>=Y/2, l-2>=(l-1)/2, m-2>=(m-1)/2). Fix any P,Q and distinct outer base primes as above; irrationality of log(l)/log(m) gives arbitrarily large repeated powers with ratio in [2,3]. The reverse orientation also gives examples with both outer base primes below Q.

## 3. Exact finite frontier strengthening

The uniform conditions are sufficient, not necessary. For arbitrary fixed four odd prime powers, enumerate maximal XY mixed-conductor antichains D in [1,a] x [1,b]; there are binom(a+b,a). If FG>=T, the singleton full pair is immediately excluded below T. For other frontiers, every chosen pair (i,j) contributes its disjoint original block weight phi(l^i)phi(m^j) (pick any occupied slicing block realizing that pair). For a proper cut (u,v) such that no pair in D has i>u,j>v, the collapsed block surplus is at least phi(l^i)phi(m^j)-phi(l^i) if i>u, minus phi(m^j) instead if j>v, or minus 1 when both collapse. Distinct selected pair blocks have disjoint original characters; their payments can be added. If effective weights obey (C) after sorting, use the exact weighted theorem; otherwise use the always-valid minimum weighted cross-pair cost plus one mean. A certificate succeeds if every frontier has a raw or cut-based bound >=T. An unresolved frontier is not a counterexample.

This certifies R_Q(9*25*2401*2197)=76533 (34 frontiers), R_Q(9*49*625*529)=31545 (14 frontiers), and R_Q(3*25*2401*2197)=62127 (34 frontiers), none satisfying the stated uniform common/payment conditions. These are exact unrestricted ranks, not merely restricted support classes or finite-size matrix searches. This is a finite strengthening for given exponents, not a universal four-factor classification.

## 4. Reproducibility and status

[Lean scalar checks](../sims/FourFactorSlice36.lean) (blob c6edf987efa65bcf2d74a69339f0b0e273dc8258) pass strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker; all 12 named declarations use standard axioms only. [Exact integer diagnostic and finite certificate](../sims/four_factor_slice36.py) (blob b6093747e225a17a1286e902d8f1dec7a2225707) locally pass: 318 transition tests and the unique shared-top exception, 45,968 graph cases, 1,974 mean-payment cases, 76,457 uniform profiles and 645,635 proper cuts, including 1,619 simple-ratio profiles, plus the three nonuniform exact examples. Test revision 2cb228ab9f3954a94c30e4258e82f20459f09870 on ci/agent36, push-only workflow agent36-four-factor.yml. These finite checks and scalar kernels do not formalize the analytic Fourier/trace/additive-rigidity reasoning. The general non-dominant four-factor and other weighted chambers remain open; no new original-question count.
