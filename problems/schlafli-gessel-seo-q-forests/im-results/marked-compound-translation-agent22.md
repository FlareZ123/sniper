# Uniform second translation transform via marked compound paths

Agent 22, 2026-12-03, Director issue #1303. Analytic all-degree partial theorem for the stronger A=0 two-sided gap-Newton problem, not an original complete solution. Independent review and external priority pending.

## 1. Statement

Use the central kernel, fixed cutoff and normal-order notation of [Agent 21](rank-pair-newton-agent21.md), [chromatic functional calculus](chromatic-translation-tenth-band-agent21.md) and [Agent 26](eventual-translation-positivity-agent26.md). Put q=1+r, D_l=prod_(j=1)^l(q^j-1), G_l=prod_(h<l)(1+B(q^h-1)), g_l=q^binom(l,2) D_l, D=diag(g_l). For two nonempty increasing nonnegative lists A=(a_i), C=(c_i) of the same length m set

    s_- = sum_i max(a_i-c_i,0),  s_+ = sum_i max(c_i-a_i,0),
    delta=s_-+s_+,   kappa=sum_i (a_i^2-min(a_i,c_i)^2).

Fix b>=delta+1, E=2b-delta, k=E-1>=b. For n>=b use J=G_b M D^(-1), truncated through B^b, and define the normalized coefficient

    R_b(n) = [B^b] det J[n+A,n+C] / prod_i (g_(n+a_i)/g_(n+min(a_i,c_i))).

Write S for the shift operator on n. The existing top-translation theorem proves polynomial positivity of prod_(j=0)^(E-1)(S-q^j) R_b(n) for n>=b. The existing eventual theorem proves all levels for a sufficiently large, computable but shape-dependent n.

**Theorem.** Uniformly in m, A, C, and every r-degree, the second-highest translation transform satisfies

    prod_(j=0)^(E-2)(S-q^j) R_b(n) in Z_{>=0}[r]

whenever

    M_b=(b-1)(2b+8b^3),
    n >= max(6b^2, 4b+3M_b).

This is a polynomial-in-b translation threshold, independent of order, relative gaps and displacement (subject to delta<b). The same proof applies with any fixed G_N cutoff N>=b, for n>=N and the displayed threshold: both leading translation coefficients are independent of the G cutoff. No assumption of the unrestricted central TN conjecture or of active-minor positivity is made.

The main new mechanisms are a local additive-compound q-commutation comparison, sequentialization of simultaneous compound moves, exact forced-cut mark cancellation, and a defect-graded bound on chromatic contributions. The very coarse cutoff can potentially be reduced; n=b and the lower levels are not claimed here.

## 2. Positive path cone and the two leading coefficients

Work first in the cone of finite sums of monomials c q^h r^j, c>=0, h an integer, j a nonnegative integer, with q=1+r. In this Laurent cone write >=_L for comparison. In particular q^(h+d)-q^h=q^h r[d]_q belongs to the cone for integral d>=0. We explicitly clear all Laurent exponents in Section 6, rather than infer polynomial positivity from Laurent/rational positivity.

On integer relative indices define U,V,U1 by

    U_(a,a)=q^a, U_(a,a-1)=q^(2a-1),
    V_(a,a)=q^a, V_(a,a+1)=1,
    (U1)_(a,a-1)=q^(a-1).

All other entries vanish. Let T=UV and W=U1 V. Thus VU=q UV, TU=q UT, VT=q TV and TW=q WT, checked on the few nonzero diagonals. Denote the m-th compound of a matrix by C_m, its additive compound by A_m(Z)=[t] C_m(I+tZ), and abbreviate A_T=A_m(T), A_U=A_m(U), A_V=A_m(V). Set

    H(z)=sum_(l>=0) z^l q^(-binom(l,2)) T^l/D_l,
    P_d=D_d [z^d] C_m(H(z)),
    P_W=D_b [z^b] derivative_(epsilon=0) C_m(H(z;T+epsilon W)).

All series coefficients between fixed increasing sets are finite path sums after rational denominators have been combined; intermediate index sets stay in bounded neighborhoods. The chromatic formula below gives finite Laurent-positive representations.

The normal-ordered kernel M D^(-1)=sum_l B^l N_l(U_abs)N_l(V_abs)/(D_l G_l), with N_l(X)=prod_(j<l)(X-q^j), is from Agent 26. At translation X=q^n, conjugation by diag(X^a) on relative indices gives U_abs -> XU-U1 and V_abs -> XV. For the leading two powers in X of the determinant coefficient, total length must equal b: any smaller total length is down by at least two powers before or after the common monomial displacement and forced-divisor normalization. Thus every G_N/G_l factor contributes just its constant term. The leading entry series, after recording length by z, is H(z). The next one is

    - derivative_(epsilon=0) H(z;T+epsilon W) - (z/r)(U H(z)+H(z)V).

Indeed the U1 correction marks one lower half-step of T; TW=q WT gives the derivative factor [l]_q W T^(l-1). The two root subtractions sum q^j over j<l; normal ordering U^l V^(l-1) or U^(l-1)V^l gives q^(-binom(l-1,2)) and [l]_q/D_l=1/(r D_(l-1)). This independently recovers Agent 26's next-order formula.

For a_i>c_i, the forced g-ratio factor is

    g_(n+a_i)/g_(n+c_i)
       = X^(2(a_i-c_i)) q^(a_i^2-c_i^2)
           prod_(c_i<=t<a_i) (1-X^(-1)q^(-t-1)).

Let F=sum_(i:a_i>c_i) sum_(c_i<=t<a_i) q^(-t-1). The conjugation contributes the determinant monomial X^(sum A-sum C). Taking the compound first variation and expanding the forced divisor at infinity yields the exact identities (all compound entries on A,C)

    D_b q^kappa [X^E] R_b = P_b,
    D_b q^kappa [X^(E-1)] R_b
       = F P_b - P_W - [b]_q (A_U P_(b-1)+P_(b-1) A_V).          (1)

Here R_b on the left means its translation polynomial in X of degree <=E, as in Agent 26; q^kappa and F are entry-specific. The identity derivative for multiplication follows from compound multiplicativity, with no division by H.

We prove the stronger Laurent-cone inequality

    [E]_q q^n P_b >=_L (P_W-F P_b)+[b]_q (A_U P_(b-1)+P_(b-1)A_V)       (2)

on each A,C, with the normalization/exponent bound below. Applying prod_(j<k)(S-q^j) to X^d multiplies its coefficient by q^(kn+binom(k,2)+(d-k)n) D_k {d choose k}_q. Only d=k,E survive. Hence the desired transform is exactly q^(kn+binom(k,2)-kappa) (D_k/D_b) times the nonnegative difference in (2). The assumption k>=b makes D_k/D_b an actual polynomial product.

## 3. Two general ordered-path comparisons

Write E_j=[t^j] C_m(I+tT). These matrices have positive Laurent expansions by tridiagonal identity insertion and Cauchy--Binet on the lower and upper bidiagonal factors U,V. More explicitly, each selected identity index must be rank aligned: removing it precludes any tridiagonal crossing of its cut, so the two remaining counts below that cut must agree. Each remaining selected path moves by -1,0,+1 in a T-step, via one U then one V half-step; in each bidiagonal matching the ranks remain ordered. A diagonal T-step has two distinguished routes (both stay, or down then up). Unselected identities do not take a T-step. This gives a positive marked-rank path model, and every surviving term connects the same ordered ranks.

**Sequentialization lemma.** Entrywise E_j <=_L A_T^j, in fact with Laurent-q monomial coefficients, before imposing q=1+r.

Proof: for a simultaneous transition with j selected ranks, move the down-moving ranks one at a time in increasing rank order, then up-moving ranks in decreasing rank order, then the stationary selected ranks in increasing rank order, retaining the half-step route of each. Each resulting endpoint list remains strictly increasing. For instance, if a down-moving rank's target was initially occupied, that preceding rank must also move down by the strict final order and has already done so. The up case is symmetric. A diagonal A_T step records which rank and which of its two T routes was used; an internal down/up route of a single T diagonal is permitted, even when its intermediate height is occupied. Every step has exactly its original monomial weight because its starting rank's height has not changed. The sequence identifies all selected ranks and their routes, so the map is injective. This also handles j=0 and zero entries.

**Additive commutation lemma.** Entrywise

    A_U A_T <=_L q A_T A_U,       A_T A_V <=_L q A_V A_T.            (3)

Proof: the additive compound is a Lie algebra representation, so [A_T,A_U]=r A_m(UT) and [A_V,A_T]=r A_m(TV), by the q-commutations above. These identities also follow directly by expanding the two exterior actions on one and two ranks. The first comparison difference equals r(A_T A_U+A_m(UT)). In an additive compound, replacing a rank by a distinct unoccupied height has sign (-1)^(number of intervening occupied heights); a diagonal is a sum. UT has downward bandwidth two and upward bandwidth one. Its only possible negative entry therefore moves a from an occupied a down to unoccupied a-2 across occupied a-1; the single path of length two has weight q^(2a-1) q^(3(a-1)-2). In A_T A_U first move the rank at a-1 down by T, then the rank at a down by U. This is a legal ordered two-step path of exactly the same weight. It cancels the sole negative entry with that endpoint pair. All other terms of A_m(UT) are positive. Thus A_T A_U+A_m(UT) is Laurent-q coefficientwise nonnegative. For TV the sole possible negative replacement is a -> a+2 across occupied a+1, with weight q^a. In A_V A_T first move a+1 up by V, then a up by T; this pays exactly q^a. This proves both inequalities. The proof uses local paths on integer indices, so no finite-matrix boundary commutation is assumed.

Consequently, for any j>=0, A_U A_T^j <=_L q^j A_T^j A_U and A_T^j A_V <=_L q^j A_V A_T by induction and multiplication of nonnegative matrices.

## 4. Defect-graded positive chromatic expansion

By Agent 21's chromatic functional calculus, use the e-positive chromatic symmetric function of a clique blowup of a path. Precisely, group the coefficient of z^d by its occupied positions with multiplicities m_1,...,m_h summing to d, and flag whether each gap between consecutive positions equals 1 or is at least 2. Let S_i=sum_(j>=i)m_j and Dset={d} union {S_(i+1): gap i>=2}. The contribution to P_d is

    q^(-sum_(i>=2) S_i) prod_(s in [1,d] \ Dset)(q^s-1)
           * sum_lambda c_lambda E_(lambda_1)...E_(lambda_v) / prod_i m_i!,       (4)

where c_lambda>=0 are the elementary coefficients of that unit interval clique-blowup graph's chromatic symmetric function, |lambda|=d. This follows by the eigenvalue/polynomial compound identity and geometric position summation proved in the pinned chromatic manuscript. We only use ordinary e-positivity, not a stronger graded conjecture. The E_j commute, as compounds of commuting I+tT do. All entries in (4) are Laurent-positive.

Define P_d^0=q^(-binom(d,2)) A_T^d (the edgeless pattern of d singletons all separated by free gaps), P_d^+=P_d-P_d^0 (all remaining patterns). For d=0 set P_0^0=I and P_0^+=0. Put defect t=d-|Dset|. Equivalently, of the d-1 transitions between clones in position order, t are either a repeated position or an adjacent gap; each of the others is a free gap. There are exactly binom(d-1,t)2^t patterns of defect t.

For t>=1, the graph components separated by free gaps are contiguous nonempty clone blocks. Nontrivial components contain together at most 2t vertices (a component of size v has defect v-1). Isolated vertices give factors e_1. On the nontrivial part with v<=2t vertices the sum of its nonnegative e-coefficients is at most v!: the squarefree coefficient in v distinct variables is v!, whereas that of e_lambda is v!/prod_j lambda_j!. Thus sum c_lambda/prod_j lambda_j!=1 and sum c_lambda<=v!. Including isolated factors and dividing by prod_i m_i! cannot enlarge this bound. In particular sum c_lambda/prod_i m_i! <= (2d)^(2t).

The relative q exponent of the scalar in (4) to the edgeless scalar q^(-binom(d,2)) is nonnegative and at most (d-1)t: the omitted suffixes correspond only to repeated clone positions. The remaining t factors each satisfy q^s-1=r[s]_q <=_L d r q^(d-1). Apply the sequentialization lemma to every E-product (sum of indices d), then sum patterns. This gives the entrywise uniform inequality

    P_d^+ <=_L ((1+8 d^3 r q^(2d))^(d-1)-1) P_d^0
          <=_L (q^((d-1)(2d+8d^3))-1) P_d^0.                 (5)

For the last inequality use q^(2d+8d^3)-1=r sum_(j=0)^(2d+8d^3-1) q^j, which dominates 8d^3 r q^(2d). For d=1 the plus part vanishes and (5) holds trivially. This argument has no dependence on the number of particle ranks or on their starting coordinates.

Adding a new isolated singleton before any old pattern of size b-1 with a free gap gives an injective pattern extension of size b. It adds suffix b-1 and leaves the omitted Dset factors unchanged; chromatic coefficients multiply by e_1. Hence

    P_b^+ >=_L q^(-b+1) A_T P_(b-1)^+
           = q^(-b+1) P_(b-1)^+ A_T.                           (6)

For the edgeless parts the analogous identity is exact. For b=1 use the separately defined P_0.

## 5. Paying the negative first-order marks

All comparisons below are on fixed A,C. Every path has at most b slots, each a T-step or a single U or V in a marked slot. Heights, including internal half-step heights, are at least -b. Therefore the weight of a U-step is at most q^b times that of the T-step obtained by making its V half-step stay. A V-step similarly embeds in a T-step with U half-step staying. These are termwise Laurent comparisons: the ratios are q^(-height) at the omitted half-stay, and the difference to q^b is a positive Laurent multiple of r. A marked path records the slot and the missing half-step.

For the W derivative, write T+epsilon W=(U+epsilon U1)V and use (4) with the perturbed E_j (the polynomial identity is universal in T). Its coefficient linear in epsilon counts marking one downward U half-step, whose weight ratio is q^(-h) at the starting height h. For each rank i ending lower than it started, choose the first actual downward crossing of every cut t in [c_i,a_i-1]. These are distinct downward U half-steps with h=t+1. Their mark ratios sum to exactly F, independently of the entire path. This cancels F P_b from P_W termwise. For the remaining W marks, if a path has d down and u up half-steps (all b full T slots), precisely d-s_- downward marks remain. In particular they are nonnegative contributions, and their total is at most b q^b times the corresponding unmarked path weight.

### Edgeless payment

Use (3) and distribute the [b]_q=sum_(j=0)^(b-1) q^j multiplier of the U-root contribution across the b sequential slots:

    [b]_q A_U P_(b-1)^0
      <=_L q^(-binom(b,2)) q^(3b-3)
                 sum_(j=0)^(b-1) A_T^j A_U A_T^(b-1-j).

Indeed q^(-binom(b-1,2))/q^(-binom(b,2))=q^(b-1), and commuting j steps costs q^j, so each q^(b-1+2j) is at most q^(3b-3). For the V-root distribute in the reverse direction using the other comparison in (3). Embed the distinguished root slot in an ordinary T-step as above. Summed over the slots, the two types of roots mark exactly the two kinds of half-stay: on a path with d down and u up half-steps there are 2b-d-u such marked options. They cost at most q^(4b-3) times the unmarked path each. Include the W-surplus marks, each costing at most q^b. Since u-d=s_+-s_-, necessarily u>=s_+, and

    (2b-d-u)+(d-s_-) = 2b-u-s_- <= E.

Therefore the edgeless part of the entire right side of (2) is at most E q^(4b) P_b^0.

### All nonedgeless payment

The W-surplus part is bounded by b q^b P_b^+. Using the marked-root embedding and (6), the U and V root terms from P_(b-1)^+ are each bounded by [b]_q q^(2b-1) P_b^+. Since [b]_q <=_L b q^(b-1), all three contributions together are bounded by 3b q^(3b) P_b^+. Apply (5) for d=b, with M_b as in the theorem. The right side of (2) is now bounded by

    (E q^(4b) + 3b q^(3b)(q^M_b-1)) P_b^0.

For n>=4b+3M_b, the difference between [E]_q q^n P_b and this upper bound is Laurent-positive. In fact discard the P_b^+ term and use [E]_q>=_L E and E>=b:

    E(q^n-q^(4b)) >=_L E q^(4b)(q^(3M_b)-1)
       >=_L 3E q^(4b)(q^M_b-1)
       >=_L 3b q^(3b)(q^M_b-1).

This proves (2). The case b=1 has M_b=0 and needs no nonedgeless payment.

## 6. Laurent exponent clearing

For clarity, the above comparisons can be implemented entirely by finite positive certificates, not by comparing numerical values at q>1. We bound every Laurent exponent in their difference after the entry-specific normalization q^(-kappa). Each path term before scalar factors has b slots, with all heights >=-b and endpoints A,C. The raw weights are q monomials of T, a U/V slot with one missing half-stay, or a W mark on a surplus downward half-step. The Lie-commutator remainders in (3) also have this interpretation: after the single negative crossing is canceled, a positive additive UT or TV entry can be resolved as two successive steps on its selected rank. It may temporarily pass an occupied height, but its final rank is unchanged because its additive sign is positive (bandwidth at most two); there is no negative remaining crossing. These two slots consist of one full T and one U or V. The comparisons for commutators and their telescoped products retain the same total length b.

Pay kappa by choosing, on each rank ending lower, one actual downward crossing of each forced cut; their exponents 2h-1 at h=t+1 sum to kappa. For a full downward T-step the exponent is 3h-2 >= 2h-1 since h>=1 at a forced cut. For a downward U-root slot the exponent is exactly 2h-1. For a W-surplus path, the canonical forced crossings were excluded from the available marks, so the chosen forced crossings are all unmarked. All other raw slot weights have exponent >=-3b-2 (the smallest possible is a full downward T-step q^(3h-2) at h>=-b). Thus after subtracting kappa, every such path exponent is >=-b(3b+2).

The scalar q exponents in (4), for d=b or d=b-1, are at least -binom(b,2). All other factors in the comparison proofs can be retained as nonnegative q,r polynomials: for monotone monomial replacements use the smaller monomial times r[d]_q, and for half-mark replacements use the marked path weight times r[d]_q. Sequentialization preserves the monomial weight exactly. Pattern comparisons in (5) retain the common edgeless scalar and add only nonnegative exponents, and the isolated-extension comparison (6) retains the original pattern scalar. The r factors in (3) and in differences q^s-1 add no negative exponent. These observations account for every remainder in the chain of inequalities: differences of products of nonnegative factors are expanded by telescoping one factor comparison at a time. In particular the normalized difference in (2) has a Laurent-positive representation with all q exponents >=-4b^2-2b. This bound is independent of the potentially huge positive initial heights; the forced-cut exponent payment is essential here.

For n>=6b^2 and k>=b>=1 we have kn+binom(k,2)>=4b^2+2b. Multiply that difference by the transform prefactor q^(kn+binom(k,2)-kappa) D_k/D_b from Section 2. Every remaining q exponent is now nonnegative, and D_k/D_b is a positive product of q^s-1=r[s]_q. Therefore substituting q=1+r gives polynomial coefficients nonnegative in r. The transform is integral by the original exact forced-cut polynomial formula; the possibly rational e-expansion coefficients in this positive representation do not affect that integrality. This completes the theorem.

## 7. Exact diagnostics and remaining frontier

The supplementary dependency-free [Laurent path replay](../sims/marked-compound-agent22.py) checks 112 additive commutator/crossing-compensation identities and 156 simultaneous-versus-sequential path comparisons exactly, on all subsets of a six-height window of sizes one through four, retaining individual Laurent q exponents. The unbounded conclusion is proved by the injections and comparisons, not inferred from these finite tests.

The preceding Agent 26 all-level eventual theorem has an arbitrary shape-dependent threshold. This result gives a uniform polynomial-in-degree threshold for the second-highest level, an explicit path mechanism for the first signed correction, and a defect-graded majorization valid for all chromatic coefficients of the full kernel. The most valuable next target is to reduce the cutoff toward n=b or to extend the marked-path comparison to multiple missing half-steps/lower translation levels; active minors and full initial-translation positivity still require genuine new compensation. No original verified-solution count change.
