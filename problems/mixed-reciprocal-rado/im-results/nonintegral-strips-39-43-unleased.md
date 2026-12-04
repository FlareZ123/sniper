# Nonintegral critical strips 39–43: exact two-group rounding and a three-denominator repair

2026-12-04. Unleased complementary research handoff, not an Issue claim or main-branch integration. Author-level partial theorem, pending independent review and external priority assessment. Source: Gaiser–Zavhorodko, arXiv:2612.02949v1, Problem 5.2 as stated in the repository.

**Theorem.** For every fixed real A with 1<A<=230000000000000 (230 trillion), there is an ell_0(A) such that for integers ell>=ell_0(A), ell<k<=A ell, the mixed Rado number f(L_k,U_ell) is a positive multiple of k ell, at most k ell^2. The five nonintegral critical strips b=39,40,41,42,43 are eliminated without exceptions. The unrestricted original P5.2 remains open; no useful numerical bound on ell_0 or verified-original count increment is asserted.

This builds on [Agent27's forced-interval theorem](https://github.com/FlareZ123/sniper/blob/d0bcb0f170d4d0db0604e2c1d9112d1396fb0a27/problems/mixed-reciprocal-rado/im-results/forced-intervals-asymptotic-divisibility-agent27.md) and [Agent15's exact critical residual theorem](https://github.com/FlareZ123/sniper/blob/82ee06a94fab118316ec3bbd4462d7528522b85e/problems/mixed-reciprocal-rado/im-results/critical-residual-nonintegral-agent15.md). A prior [unleased handoff](https://github.com/FlareZ123/sniper/blob/3a1e7297c7eaeaebe015b5e7fe6495a196036498/problems/mixed-reciprocal-rado/im-results/first-nonintegral-strip-unleased.md) already eliminates b=39 by a different interval-growth/divisor-cover method, establishing A<beta_41 approximately 41.005 billion. The distinct new contributions here are a simpler fixed two-group rounding criterion, direct small-red certificates, a three-denominator repair that removes the troublesome t=1 mod r case without b|D, and the complete treatment of b=40–43. The b=39 argument is an alternative, not a second result count.

## 1. Input reduction

Repetitions are permitted in both equations. Define C_b as the reciprocal of the minimum positive residual 1/y - sum_i 1/x_i with 1<=y<x_i<b, and beta_b=C_b/b. Let J_b be the minimum small-input count attaining C_b. Use the existing Agent27 theorem: 3k ell<=f<=k ell^2. If f is not a multiple of k ell, put a=floor(f/(k ell)). There exists an avoiding coloring on [1,N], N=k ell a, with least red b satisfying a<b<=ell. For fixed A, b is bounded independently of ell. Write Q=kb, P=min(k,floor(b(k-1)/(ell-1))+1), H=Q+P-b. Then [P,ka] is red, [H,N] is blue, and Q is blue (k copies of b). Here P is bounded independently of ell. If C_b=D/r in lowest terms, the localization estimate is

    0 <= (ell-J_b)C_b-Q < P-b+D.

Thus k/ell=beta_b+O_A(1/ell). Only the finite set of b with beta_b<=A is eligible for sufficiently large ell. Agent27's integer-C_b extension proof eliminates each integral constant independently. It suffices to handle the remaining nonintegral strips.

Throughout, all thresholds concern a fixed b, A, and fixed residuals; bounded finite lists of possible small inputs allow uniform thresholds over all relevant colorings.

## 2. Transfer lemma, isolating the nonintegral obstruction

Extend an old avoiding coloring to [1,N'], N'=k ell b-1, by coloring [ka+1,Q-1] red and all new integers >N blue, leaving other colors unchanged. This is Agent27's extension. The recolored interval lies inside the old domain since b<=ell and a>=3, and begins above P. No new red solution is possible: new red targets are below Q; a red k-sum is at least Q; a sum involving a newly red summand is at least (k-1)b+P=H, above every old red target.

Suppose a blue solution occurs in the extension. Its target y<Q since ell/N'>1/Q. The interval [P,Q-1] is red, hence all small blue denominators (including the target) below Q are <P and unchanged from the old coloring. There are finitely many possible multisets of small inputs with positive residual, uniformly in ell, because P is bounded and their positive reciprocal sum is at most 1/y. There must be a positive number t=ell-j of high inputs z_i>=Q, where j counts the small inputs. Write C'=1/(positive residual); their harmonic mean is M'=tC'.

If C'<C=C_b, then M'<Q for large ell, impossible. If C'>C, then M'-H grows linearly in ell. Write C'=D'/r' in lowest terms and partition t into r' positive nearly equal integers m_i. Taking m_i copies of D'm_i gives reciprocal sum r'/D', with each denominator within D' of M'. All belong to [H,N] for sufficiently large ell. Together with the same small blue inputs this is an old blue solution, contradiction.

It remains that C'=C=D/r. Write M=tC and q=M-Q>=0. The proposed high inputs satisfy

    sum_i (1-Q/z_i)=q/C.

Every summand is nonnegative. If q<C, then C-q>=1/r since q and C have denominator dividing r. Thus each z_i<=Q/(1-q/C)<=QD=O(k)<N for large ell. The extension introduced no new blue colors within [1,N], contradiction.

Therefore the only outstanding case is q>=C. Any exact construction of t high blue denominators with reciprocal sum r/D in the old domain resolves this case.

### 2.1. Fixed two-group rounding

Suppose r=h_1+h_2 with positive h_i|D and gcd(h_i,r)=1. Write t=r*u+s, 0<=s<r. If s=0 set m_i=h_i*u. If s>=1 set

    e_1=ceil(h_1*(s-1)/r), e_2=s-e_1, m_i=h_i*u+e_i.

The m_i are positive for sufficiently large ell, sum to t, and X_i=D*m_i/h_i are integers. Use m_i copies of X_i for each i. Their reciprocal sum is exactly r/D. For s=0 both X_i=M; for s=1 the smaller equals M-C=D*u and the other equals D*u+D/h_2. For 2<=s<r neither h_i*(s-1)/r is integral; their sum is s-1, so their ceilings sum to s and each exceeds its argument by at least 1/r. It follows that

    X_i >= M-C + D/(r*max(h_1,h_2))    (2<=s<r),
    X_i <= M+D                        (all s).

All X_i are O(k)<N. In the case q>=C this forces an old blue solution whenever all integers >=Q+g in the old domain are blue, D/(r*max(h_1,h_2))>g, and the s=1 residue is dealt with separately. In particular, if [Q,N] is blue, all residue classes work immediately.

### 2.2. Three-denominator repair for s=1

Here is a different exact construction, with no requirement b|D or arithmetic restriction on u. Suppose there are fixed positive integers d,n,p_1,p_2 satisfying

    D=d*n, p_1|d, p_2|d, p_1+p_2=n+r, p_i<=n.

Assume s=1 and q>=C, so M0=(t-1)C=D*u>=Q. Put

    X=M0+d, Y=n*X/p_1, Z=n*X/p_2.

These are integers because d divides X. Both Y,Z>=X. Use t-2 copies of X and one each of Y,Z. The number of inputs is t, and

    (t-2)/X+1/Y+1/Z
      = (t-2+(p_1+p_2)/n)/X
      = (t-1+r/n)/X
      = (r*u+r*d/D)/(D*u+d)
      = r/D.

If d>=g and [Q+g,N] is blue, all three denominators are blue for sufficiently large ell: they are at least Q+g, and are O(k) with fixed constants, while N grows quadratically. This proves an old blue solution for every s=1 parameter, including arbitrarily high prime-power divisibility of u.

## 3. Force small reds, then a short-start blue interval

Suppose an integer x>b has a finite multiset W of denominators from {2,...,b-1} union {x}, with 1-sum_{w in W}1/w=1/C_x>0 and C_x>C_b. If x were blue then target 1 and every small input would be blue. With ell-|W| remaining high inputs the balanced construction from Section 2 yields a blue solution entirely in the old domain, because (ell-|W|)C_x-H grows linearly. Thus x is forced red.

For forced red values b+p,b+q with positive coprime offsets p,q, every integer m in [(p-1)(q-1),k] is a nonnegative combination of p,q using at most m<=k summands. To see the first assertion, choose the coefficient of q in {0,...,p-1} to match m modulo p; the bound on m ensures the leftover nonnegative multiple of p (a negative multiple would be at most -p, impossible). Padding by copies of b gives a red k-sum equal to Q+m; hence Q+m is blue. Since H-Q is bounded and k grows, this joins the old [H,N] blue interval and proves [Q+g,N] blue with g=(p-1)(q-1). Also Q is blue. A single forced offset 1 gives g=0.

Explicit witnesses, all at target 1:

| Name, added denominator | Multiset W | C_x |
|---|---|---:|
| W41, x=41 | 12,13,14,17,17,21,23,26,27,29,29,29,29,29,31,31,32,33,34,37,37,37,38,41,41 | 8762407589583648/335 |
| W43a, x=43 | 10,11,13,17,18,19,19,21,21,23,29,37,37,37,37,37,37,37,37,37,38,43,43,43 | 30879845786790 |
| W46, x=46 | 7,8,19,20,22,23,23,25,25,27,27,29,29,29,29,29,31,31,33,37,37,46 | 6044040109800 |
| W43b, x=43 | 7,17,17,23,23,23,23,24,25,26,31,31,31,31,33,33,34,37,37,37,39,41,41,41,43,43 | 474873369570600 |
| W45, x=45 | 17,19,19,19,19,22,29,29,29,31,31,31,31,31,32,37,37,37,37,37,37,37,37,38,39,39,41,41,41,45 | 90708153101280 |
| W86, x=86 | W43b with each of its two 43 entries replaced by two 86 entries | 474873369570600 |

All identities and required strict inequalities are checked by the companion exact arithmetic script.

## 4. Close all five strips

From Agent15's exact table,

    C_39=58075341924600/131,
    C_40=C_41=381637961218800/227,
    C_42=C_43=8762407589583648/335.

Use the following forcing and rounding parameters.

| b | forced red offsets (witnesses) | g | (h_1,h_2) |
|---:|---|---:|---|
|39|2,7 (W41,W46)|6|(1,130)|
|40|1 (W41)|0|(27,200)|
|41|2,5 (W43a,W46)|4|(27,200)|
|42|1 (W43b)|0|(2,333)|
|43|2,43 (W45,W86)|42|(2,333)|

Each witness uses only the required smaller blue denominators and one added denominator, and has reciprocal residual larger than the corresponding C_b. All h_i divide D, are coprime to r, sum to r, and satisfy D/(r*max(h_1,h_2))>g. Thus the two-group rounding closes s=0 and s>=2 in every strip, and all s for b=40,42 where g=0.

For b=39, the s=1 smaller denominator D*u is at least Q, and D and Q are multiples of 39. Hence it is Q itself or at least Q+39; both are blue. The other denominator is larger by D/130>6, so both blue.

For b=41,43 use the three-denominator repair with the following fixed exact certificates:

| b | d | n | p_1 | p_2 |
|---:|---:|---:|---:|---:|
|41|266395338|1432600|594|1432233|
|43|687799728|12739766|3069|12737032|

In each row d*n=D, p_i|d, p_1+p_2=n+r, p_i<=n and d>g. This closes s=1 without any residue restrictions. Therefore all extension obstructions are eliminated. The extension avoids both configurations on [1,k ell b-1], implying f>=k ell b>=k ell(a+1), contrary to a=floor(f/(k ell)).

## 5. Unconditional numerical frontier

All C_b for b<=38 are integral by Agent15. In addition to the five strips just closed, replay the exact prime-group minimum algorithm from Agent15 at b=44,...,58. The obtained constants are:

| b | C_b |
|---|---:|
|44–47|474873369570600|
|48|582343264579230|
|49–51|4137189453917520|
|52–57|54026088773857200|
|58|24023600808108501600/83|

This is an exact replay of the prior algorithm, not claimed as a new independent algorithm. In particular all C_44,...,C_57 are integral. For b=58, a direct lower-bound witness suffices for the slope exclusion: the multiset

    17,18,19,19,21,23,23,25,25,25,29,31,32,33,34,37,37,
    41,41,41,41,41,41,41,41,47,48,49,51,52,57

has reciprocal sum exactly 1-83/24023600808108501600.

For 58<=b<=1249, monotonicity of C_b gives beta_b>=C_58/1249>230000000000000. For b>=1250, use Agent15's eighth finite-difference residual lower bound, valid for b>=400,

    beta_b >= (b-45)^9/(15750000000*b).

This is increasing and already exceeds 230000000000000 at b=1250. Both strict inequalities are exact rational comparisons. Thus no b>=58 has a critical slope in the claimed numerical region. Every eligible critical strip is either integral or one of b=39,...,43, all eliminated above. This proves the theorem.

## 6. Reproduction and remaining work

Run the companion [checker](../sims/check_critical_strips_39_43.py) from the problem directory; --full replays the prior exact prime-group algorithm for b=44,...,58. The local execution passed all eight forcing identities, all 1255 rounding residue cases, both three-denominator certificates, both later-slope exclusions, and all 15 exact minimum computations. The analytic proofs above, not finite numerical samples of k,ell, establish the asymptotic result. Exact earlier C_b minima and Agent27's forcing theorem are dependencies, not newly independently reviewed here. The next local target is b=58 and later nonintegral strips; the arbitrary finite-ell and unbounded-ratio conjecture remains open. This isolated branch intentionally does not alter main's canonical catalogs or existing leases/Issue ownership. Integrate and reconcile the synthesis after independent review.
