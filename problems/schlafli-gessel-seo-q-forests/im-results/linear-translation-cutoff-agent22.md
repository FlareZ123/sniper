# Linear uniform cutoff for the second q-SGS translation transform

Agent 22, 2026-12-03, Director issue #1303. New analytic all-degree partial theorem, not a solution of mixed Conjecture 6.5(b). Independent review and scoped priority pending.

## 1. Statement and inputs

Use the central kernel, fixed-cutoff translation polynomial and normal-order notation of [Agent 21](chromatic-translation-tenth-band-agent21.md), [Agent 26](eventual-translation-positivity-agent26.md), and the previous [marked compound theorem](marked-compound-translation-agent22.md) (blob 240a541a88fd5746f9e755420dce67579ee08ff1). In particular q=1+r, D_l=prod_(j=1)^l(q^j-1), G_l=prod_(h<l)(1+B(q^h-1)), g_l=q^binom(l,2) D_l, D=diag(g_l). On two nonempty increasing nonnegative lists A=(a_i), C=(c_i) of equal length m write

    s_- = sum_i max(a_i-c_i,0),  s_+ = sum_i max(c_i-a_i,0),
    delta=s_-+s_+,  kappa=sum_i (a_i^2-min(a_i,c_i)^2).
    E=2b-delta, k=E-1, d=b-1.

Fix b>delta, a cutoff N>=b, J=G_N M D^(-1), and n>=N. Let X=q^n, S shift n to n+1, and

    R_b(n) = [B^b] det J[n+A,n+C] / prod_i (g_(n+a_i)/g_(n+min(a_i,c_i))).

**Theorem.** For every such pair of lists, all r-degrees and b>delta,

    prod_(j=0)^(E-2)(S-q^j) R_b(n) in Z_{>=0}[r]

whenever n>=max(N,2b-2). In particular for N=b the cutoff is linear, n>=max(b,2b-2), replacing the previous shape-uniform quartic sufficient threshold max(6b^2,4b+3(b-1)(2b+8b^3)). The leading transform and the B<=10 initial-range theorem are unchanged. The new input is an exact q-telescoping singleton-insertion identity plus two separate marked-path budgets; there is no estimate on chromatic coefficients or pattern counts in the proof.

We recall the exact identities needed from the preceding proof, and give the new comparison and denominator/exponent clearance completely. On integer relative indices put

    U_(a,a)=q^a, U_(a,a-1)=q^(2a-1),
    V_(a,a)=q^a, V_(a,a+1)=1,
    (U1)_(a,a-1)=q^(a-1),
    T=UV, W=U1 V.

Let C_m and A_m be the ordinary and additive compounds, A_T=A_m(T), and similarly A_U,A_V. Work in the cone L of finite sums of c q^h r^j, c>=0, h an arbitrary integer, j>=0, q=1+r. In this cone q^x<=_L q^y for integer x<=y. For H(z)=sum_l z^l q^(-binom(l,2)) T^l/D_l, put

    P_l=D_l [z^l] C_m(H(z)),
    P_W=D_b [z^b] (partial_epsilon C_m(H(z;T+epsilon W)))|_(epsilon=0),
    F=sum_(i:a_i>c_i) sum_(c_i<=t<a_i) q^(-t-1).

All entries below are on A,C. The degree bound deg_X R_b<=E and exact leading coefficients are (previous proof, Section 2; valid for every N>=b since G_N/G_l has constant term 1)

    D_b q^kappa [X^E] R_b = P_b,
    D_b q^kappa [X^(E-1)] R_b =
        F P_b - P_W - [b]_q (A_U P_(b-1)+P_(b-1) A_V).

The transform of X^j vanishes for j<k, and for j>=k is multiplied by q^(kn+binom(k,2)+(j-k)n) D_k {j choose k}_q. Thus the desired transform is exactly

    q^(kn+binom(k,2)-kappa) (D_k/D_b)
       * ([E]_q q^n P_b - (P_W-F P_b) - [b]_q(A_U P_d+P_d A_V)).       (1)

Here k>=b, so D_k/D_b is a positive polynomial product. Integrality of the transform follows from the termwise forced-cut division in the pinned fixed-cutoff formula. We will prove the bracket belongs to L, with a bound on exponents after subtracting kappa.

Two positive compound facts (prior proof Sections 3–4) used below:

* E_j=[t^j] C_m(I+tT) has the rank-preserving path model: select j ranks, each takes one T step consisting of a U down/stay and a V up/stay; other ranks are identities. Identity insertion is rank aligned, because an active tridiagonal edge cannot cross a removed common identity. The Cauchy–Binet expansion through the two bidiagonal factors on the active ranks is positive and order preserving. Internal down/up routes for a diagonal are distinguished. The same expansion with U+epsilon U1 holds, recording an optional mark of a downward U half-step of ratio q^(-a) at its starting height a.
* The additive commutation inequalities are A_U A_T<=_L q A_T A_U and A_T A_V<=_L q A_V A_T. For completeness, TU=q UT and VT=q TV. The Lie identity for additive compounds gives q A_T A_U-A_U A_T=r(A_T A_U+A_m(UT)). The only negative replacement in A_m(UT) jumps downward two places across an occupied intermediate height; moving that preceding rank down by T, then the original rank down by U in A_T A_U has exactly its weight, and cancels it. All other terms are positive. Similarly q A_V A_T-A_T A_V=r(A_V A_T+A_m(TV)); its only negative jump moves up two across an occupied height and is paid by moving the upper rank up by V then the original up by T. The remaining positive composite terms split into two one-rank slots, with the endpoint rank unchanged. Iteration costs q^i for commuting over i copies of A_T. No commutation over E_j with j>1 is used.

## 2. Exact isolated-singleton insertion, including repeated positions

For l>=1, the [chromatic functional calculus](chromatic-translation-tenth-band-agent21.md) expands P_l as a sum over ternary words of l-1 cuts between consecutive clones, numbered by their suffix size s in {1,...,l-1}. A cut is F (free gap >=2), A (adjacent distinct positions) or R (repeated position). Components are the intervals between F cuts; the graph is a clique blowup of a path. Let D(p) be the set of A or R cuts, R(p) the R cuts. Its exact contribution is

    w_l(p) Q(p),
    w_l(p)=q^(-binom(l,2)+sum_(s in R(p)) s) prod_(s in D(p))(q^s-1).

Here Q(p) is the e-expansion of the clique-blowup chromatic symmetric function evaluated at E_j, divided by the product of repeated-position multiplicity factorials. Hikita's unit-interval e-positivity gives positive coefficients. The E_j commute (compound multiplicativity for commuting I+tT), and Q is multiplicative over components. In particular every isolated singleton contributes A_T. This representation holds with T+epsilon W as well, so differentiating in epsilon gives the positive marked-path model of P_W. For l=0 take the empty word with w=1 and Q=I.

Take an old word p of d=b-1 clones and insert one isolated singleton at a cut j in {0,...,d} outside D(p); endpoints are allowed. The old suffix sizes s>j increase by 1, all others stay unchanged; the inserted cuts are free. Let p'_j be the new word, let r_j=|{s in R(p):s>j}|, and alpha_j=d+j-r_j. Then

    q^alpha_j w_b(p'_j) =
        q^j q^(-binom(d,2)+sum_R s)
          * prod_(s in D,s<=j)(q^s-1) prod_(s in D,s>j)(q^(s+1)-1).

The following exact identity, not merely an inequality or an evaluation at real q, is the main new step:

    sum_(j in {0,...,d} minus D) q^alpha_j w_b(p'_j) = [b]_q w_d(p).      (2)

To prove it, remove the common Laurent monomial and r^|D|. Define

    B_j = prod_(s in D,s<=j)[s]_q prod_(s in D,s>j)[s+1]_q.

If j is outside D, B_j=B_(j-1); hence [j+1]_q B_j-[j]_q B_(j-1)=q^j B_j. If j is in D, [j+1]_q B_j=[j]_q B_(j-1) by the single shifted factor. Sum over j=0,...,d, with the j=0 term [0]_q B_(-1)=0. The telescoping total is [d+1]_q B_d. This proves (2), including d=0 directly.

Deleting a distinguished isolated singleton in a new word is inverse to an old word and its admissible insertion j. Adjacent singleton components remain individually distinguishable by position, even though their E_1 factors are equal. Write ell for the number of isolated singleton components of a new word p', and Q_nt for its product of nontrivial component polynomials. Thus Q(p')=A_T^ell Q_nt. The number i of isolated singletons strictly to the left of the distinguished one in p' is at most d-j, since exactly d-j old clones are to its left. Consequently

    0<=alpha_j,   alpha_j+i<=2d.                                    (3)

By (2) and deletion, the U-root and V-root sums decompose exactly over new words and distinguished singleton positions, with scalar q^alpha_j w_b(p') and matrix factors respectively A_U A_T^(ell-1) Q_nt and Q_nt A_T^(ell-1) A_V. This counts every term of [b]_q times the old pattern, including words with no old singletons.

## 3. Paying U-root marks

In each new word put all isolated singleton factors first, in their original left-to-right order, followed by Q_nt. For its distinguished singleton at position i (zero-based), commute A_U past the first i copies of A_T. By (3) the cost including the insertion scalar is at most q^(2d). After commuting, the marked factor is in precisely the corresponding singleton slot. Embed its U half-step in a full T step by making the missing V half-step stay. The ratio of the marked path weight to the full weight is q^(-h), where h is the **endpoint** of this step. This is an injective route-preserving embedding for each marked slot, including either of the distinguishable diagonal routes when applicable (only the both-stay route has V staying).

Fix a full path in this ordered expansion of Q(p'). It has b T slots. Let u be its total number of up-moving V half-steps and m_U the number of eligible U-root marks (singleton slots with V staying). Then m_U<=b-u. Set H=max(0,-h over these eligible endpoint heights), with H=0 for no marks. Each rank starts and ends nonnegative. If some rank reaches height -H, that rank needs at least its final height plus H upward half-steps after reaching it; this is at least its required positive net displacement plus H. All other ranks require their positive net displacements. Therefore u>=s_++H and

    m_U+H<=b-s_+ = L_+.

Each mark's weight ratio is at most q^H in L. The sum of ratios is at most m_U q^H <=_L [L_+]_q, since the latter contains the m_U distinct terms q^H,...,q^(H+m_U-1). This works with arbitrary nontrivial components after the singleton block: their slots also count in the displacement budget. Multiplying by the full path weight, summing and using (2) gives

    [b]_q A_U P_d <=_L q^(2d) [L_+]_q P_b.                         (4)

## 4. Paying V-root and W-surplus marks together

For this comparison use another fixed representation of every new word: Q_nt first, then all isolated factors in **reverse** of their original left-to-right order. For the distinguished singleton there are i factors after it, with i as in (3). Commute A_V to its slot from the right, using the second additive inequality i times. The insertion and commutation cost is again at most q^(2d). Embed the V root into a T step with its missing U half-step staying. The ratio is q^(-a) at the **starting** height a.

Represent P_W in exactly this second path order (the perturbed E_j commute too). On every full path choose, for every aligned rank ending lower, the first actual downward U crossing of each forced cut between its endpoint and start. These are distinct marks with sum of weight ratios F. Hence P_W-F P_b is exactly the surplus downward marks, even when a canonical crossing is part of a diagonal down/up T route. Canonical forced crossings start at positive heights and are never below zero.

On one full path let v be the number of downward U half-steps. Eligible V-root marks are a subset of its b-v U-stays; surplus W marks number exactly v-s_-. These two kinds are disjoint, and the total count m_VW is at most b-s_-=L_-. Both have ratio q^(-a) at their starting height a. Order the eligible marks chronologically, refining each simultaneous E_j block in any fixed rank order. If a mark starts at a<0, that rank previously crossed at least -a negative-level downward cuts (including 0 to -1). All were surplus W marks, because forced cuts are nonnegative, and all occurred in earlier slots of that rank. Thus a mark of zero-based eligible index h has -a<=h. It follows termwise that the sum of all eligible ratios is at most [m_VW]_q<=_L[L_-]_q. Scaling the surplus W term by q^(2d) can only enlarge it in L. Consequently

    (P_W-F P_b)+[b]_q P_d A_V <=_L q^(2d) [L_-]_q P_b.              (5)

The reverse ordering is essential to obtain the same cost 2d while combining V and W on a common path. It does not assert commutativity of the additive U,V operators with the nontrivial components.

Since L_++L_-=2b-delta=E and [E]_q=[L_+]_q+q^(L_+)[L_-]_q, (4) and (5) prove

    (P_W-F P_b)+[b]_q(A_U P_d+P_d A_V) <=_L q^(2b-2) [E]_q P_b.    (6)

This is the promised stronger uniform bracket comparison. In particular every n>=2b-2 pays the bracket in (1). Both comparisons hold independently of order, relative heights, and defect pattern.

## 5. Polynomial, rather than Laurent, positivity

We give a sharper exponent clearance than the previous quartic-cutoff proof. All comparisons just used have explicit nonnegative representations: commute by the compensated Lie identity; telescope monomial comparisons using q^v-q^u=q^u r[v-u]_q for v>=u; remove exactly the canonical W marks; and pair eligible marks against distinct q powers in (4),(5). In particular the remainders retain the weight of an unmarked full path, or a full path with one root half-step omitted or one surplus W mark, times q,r polynomials with nonnegative exponents. A commutator remainder has two distinguished consecutive slots (one T and one root U or V), with the positive additive composite split into its underlying half-steps on the same rank; it can temporarily pass an occupied height, but its final rank is unchanged, as the bandwidth-two negative crossings have been canceled. The total number of slots is b. All scalar pattern weights are q monomials of exponent >=-binom(b,2) times positive products q^s-1. The insertion and commutation scalars have nonnegative exponents, and the pairing differences use the smaller monomial weight, including its mark ratio, before a positive q,r factor. This accounts for every remainder in (6) and in the final payment by q^n.

For any such raw path each rank has L_i slots, sum_i L_i=b; each slot changes its height by at most one, and its endpoints are a_i,c_i>=0. Even the temporarily crossing positive composite terms obey this per-rank assertion when split. At the t-th starting height of rank i the negative part is at most min(t,L_i-t), t=0,...,L_i-1, so summed over all ranks the negative parts total at most sum_i floor(L_i^2/4)<=floor(b^2/4). At any start a, the exponent of an unmarked full T route, a U/V root, or a W-marked route is at least 3 min(a,0)-2. Pay kappa by choosing one actual downward U crossing of each forced cut on every rank ending lower: the starting height a>=1 contributes 2a-1 to kappa. A full down or down/up slot pays at least this, and a downward U root pays exactly it. In W-surplus paths use the canonical crossings, none of which is marked. All such chosen slots have nonnegative residual exponent, and no slot is chosen twice. Thus every raw path exponent after subtracting kappa is >=-3 floor(b^2/4)-2b. This remains true in the commutator remainder because the replacement's endpoint rank is unchanged after splitting, and the forced crossings exist on those underlying rank paths as well.

Adding the pattern scalar costs at most binom(b,2). For b>=3 and n>=2b-2, k>=b,

    kn+binom(k,2) >= b(2b-2)+binom(b,2)
                    >= 3 floor(b^2/4)+2b+binom(b,2).

The last inequality is equality at b=3 and follows from 2b^2-4b>=3b^2/4 for b>=4. Small degrees can be cleared directly: for b=1, delta=0, one stationary slot at nonnegative height has exponent >=-1, and n>=1 clears it. For b=2, if a rank visits negative height at an intermediate slot endpoint it must start at zero, descend to -1, then return to zero, with raw exponent >=-2-1=-3. Otherwise every nonforced slot at nonnegative height has exponent >=-1: the only more negative net-down route would descend from 0 to -1. Forced slots pay their cut. This also covers two ranks with one slot each. Thus raw exponent after kappa >=-3 and scalar cost <=1, whereas kn+binom(k,2)>=5 for k>=2,n>=2.

The prefactor in (1) now clears every Laurent exponent of the explicitly positive bracket representation. D_k/D_b is an actual polynomial product of q^j-1. Substituting q=1+r gives coefficientwise positivity, not just numerical positivity. The forced-cut formula gives integer coefficients. This proves the theorem.

## 6. Supplementary diagnostics and frontier

[Standalone exact diagnostic](../sims/isolated_insertion_agent22.py) (local executed blob 08cd399d9d522c354d62f52ab6ac5b530e94b77c) checks the scalar identity for all 9,842 ternary patterns through old size 9, 44,287 marked insertions (including the empty word), and both mark budgets on 127,641 admissible endpoint paths among 193,480 attempted one-/two-rank route words. Checks include exact q-polynomial equality, Laurent-to-r payment, chronological surplus index and raw height bounds. Temporary rank overlaps are permitted in these diagnostic words, so they check the budget on a broader finite class than legal compound paths. All pass. The unbounded conclusion follows from (2)–(6), not a census.

The isolated insertion telescoping identity is reusable for higher variations, where several root marks and a higher chromatic derivative must be paid. The full initial range b<=n<2b-2 for the second transform outside existing B<=10 results, lower transforms and unrestricted mixed coefficientwise HTP are still open. No original-solution count increment. Independent review invited, particularly for the two path orderings, the forced-mark payment and exponent clearance.
