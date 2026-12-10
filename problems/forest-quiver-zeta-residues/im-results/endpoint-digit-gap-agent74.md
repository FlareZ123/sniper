# Endpoint digit-gap theorem: all-field two-cut closure at E=g

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem for the rank-two four-run weighted-path endpoint tie in Lee–Maglione–Voll Conjecture 5.3. Uses [paired transfer](endpoint-reverse-singleton-agent74.md) blob b74a470c379dd1f004f0a13f54aad90acfc9daf9, [first-gap classification](endpoint-first-gap-agent74.md) f5d1f8c5e6cdd7999f9643aa3a4bc3272196baaf, [full convolution window](endpoint-full-convolution-agent74.md) 7b420f6e80c53e4a8df47572f35fc1b8a41bfd04, [lattice descent](endpoint-ternary-descent-agent74.md) 7916b988f8ae555d71e4580e5fd7d9ab847902d4, and [A53 hull bound](zero-component-hull-agent53.md) 904b4dc726234b65b3e2f00f75b3b9db13713475. The earlier theorem only excluded binary two-cut profiles with specified d-alignment. The present result removes that restriction for E=g and Q>=2. No independent review, scoped novelty determination or original-problem count asserted.

**Theorem.** For P=1, S=D<T, in rank two on the weighted path minus^L plus^1 minus^Q plus^R, assume both outer runs have at least two cuts and let g be their least positive gap. Then:
1. Every ternary field is noncancelling if min(L,R)<=4, with no restriction on E=T-S or masses. Together with the preceding first-gap theorem this gives all odd fields in this structural family.
2. Every prime-power field is noncancelling if min(L,R)=2, E=g and Q>=2, with arbitrary positive masses. In binary characteristic both even-Q and odd-Q nonaligned profiles are covered, not just d-divisible gaps.
3. For any odd Q>=3 and E=g, the exact correction-free paired-transfer window extends through B+H+g, where H is the sum of outer gap maxima and B=B_Q the largest inner cut. This holds regardless of arm lengths or characteristic, and can be reused beyond (1),(2).

Reflect for T=D<S. The binary E>g profiles with equal first gaps, Q=1 both-long binary ties, larger binary arms, and large-index ternary arms with min(L,R)>=5 remain unresolved, as does unrestricted original 5.3.

## 1. Notation and ternary carry cap

Write a=a_1, b=b_1, a_i=a+u_i, b_j=b+v_j, u=u_L, v=v_R, H=u+v, U=sum_i X^u_i, V=sum_j X^v_j. Here u_1=v_1=0, S=A_1=a+b, B_1<...<B_Q=B, M=S+B+c, c>0. Put x=q^(1/M), P_B=prod_k(1-x^B_k), eps=(-1)^(Q+1). The earlier exact reduction and windows give, for E=g and Q>=2,

    N = 1-U(x)V(x)+eps*x^g/P_B + O(x^(B+g+1)),             (1)

where N vanishes exactly when the boundary factor does. In particular H<B_1, and the convolution has no other corrections through H. The error is an integral convergent series, not an Archimedean asymptotic.

In the sole residual ternary case Q even and equal first gaps E=g, put F=UV-1+X^g. Its coefficients are nonnegative, the first is 3 at g, and the top coefficient is 1 at H. If the short arm has <=4 cuts, every coefficient is <=4: away from g, each pair representation uses a distinct short-arm gap; at g the coefficient is exactly 3. By the earlier first-unit comparison a zero forces x^d=3, d=M/f positive integral. Collect coefficients in residues modulo d, or perform the usual base-three carries in increasing degree. For each exponent e<=H a putative zero requires digit zero, hence c_e+C_(e-d)=3*C_e, with initial carry 0 at negative exponents. Since c_e<=4 and incoming carry<=1, induction gives C_e<=1. At the top degree c_H=1, so 1+C_(H-d) is either 1 or 2, impossible. This is a complete proof in this family; no bound on d or f is used. It also shows more generally that any ternary zero requires some convolution coefficient at least 5.

## 2. A binary digit-gap lemma

Fix positive integers d,w and x=2^(1/d) in the 2-adic field, nu(x)=1. Since X^d-2 is Eisenstein, every integral element admits a unique convergent expansion with digits 0 or 1 at the nonnegative integer degrees of x. Put eta=gcd(d,w), m=d/eta, n=w/eta. Define D=(1+x^w)^(-1). We prove:

* The gaps between consecutive nonzero digits of D, including from its digit at degree zero, are <=w+eta. If a digit gap is strictly larger than w, its lower endpoint is at least (m-1)w.
* For 0<g<w, the nonzero digits of (1-x^g)/(1+x^w) have gaps <=w+g. The same holds for (1+x^g)/(1+x^w) whenever eta divides g.
* For g=w, the nonzero digits of (1-x^g)/(1+x^g) have gaps <=2g after its first positive digit d+g.

These are unbounded exact statements; in the last assertion only the gap after a positive digit is needed.

**Signed state rule.** For a raw integral series with coefficients a_e in {-1,0,1}, carry by the identity x^d=2. At degree e, let c be the incoming carry from e-d (zero initially), b_e the residue of a_e+c mod 2 in {0,1}, and c_e=(a_e+c-b_e)/2. Induction gives c_e in {-1,0}. A raw nonzero event emits digit 1 precisely if incoming state is 0; its outgoing state is 0 for sign +, -1 for sign -. A non-event retains its state and emits digit 1 exactly if the state is -1. Thus the state of any residue records the sign of its most recent raw event. The recurrence is valid even for an infinite signed series: the rearrangement at each degree changes only the coefficient d steps later, the carries are bounded, and the resulting partial sums converge in nu. This proves it is the unique digit expansion.

For D, the raw events A_k=kw, k>=0, have sign (-1)^k. In a fixed residue modulo d they are spaced m w=n d. Every event with k<m emits digit 1, and every event with k congruent to m modulo 2 emits digit 1 even thereafter. Additionally a negative event at odd k emits digit 1 at all intermediate degrees kw+j d, 1<=j<n, before the next event of its residue. These additional progressions have period 2w once their originating negative event exists. Modulo 2w their n-1 phases are distinct: gcd(m,n)=1, and the order of m in Z/(2n) is n or 2n. They do not equal an event phase since j m is nonzero modulo n. Together with the guaranteed event phase, there are n distinct occupied eta-lattice positions on a circle of 2n positions. The largest cyclic gap is <=n+1 lattice steps, since the n occupied points must all fit in the complement of the interior of a gap. Hence the steady support has gap <=w+eta.

There is no exceptional larger initial gap. Any gap greater than w between actual digits must lie between two guaranteed events at (k-1)w and (k+1)w and contain the intervening event kw with digit zero (the initial interval before the first guaranteed event is at most w, since degree zero is a digit). A zero event implies k>=m. Thus its lower endpoint is >=(m-1)w. Any phase from a negative event with negative index would have its last possible intermediate exponent strictly below (-w)+m w=(m-1)w. All steady phases inside this gap are therefore actual, proving the claimed bound.

Now let sigma be +1 or -1 and 0<g<w. The raw events of (1+sigma*x^g)/(1+x^w) are A_k=kw with sign (-1)^k and C_k=kw+g with sign sigma*(-1)^k. If eta does not divide g, the two types occupy disjoint residues modulo d. In the minus case their guaranteed parity classes are complementary, giving consecutive guaranteed events with alternating gaps w+g and w-g, with the initial gap from zero no longer. This proves the claimed bound in that case.

If eta divides g, let h in {0,...,m-1} be uniquely chosen so alpha=g+h w is divisible by d, and let beta=m w-alpha. Both positive distances are multiples of d. Set a'=alpha/d and b'=beta/d, so a'+b'=n. In each residue, the event after A_k is C_(k+h), the event after C_l is A_(l-h+m). The preceding events are C_(k+h-m) and A_(l-h), respectively, when their indices are nonnegative. Put sigma=(-1)^s0, s0 in {0,1}. By the signed state rule, guaranteed digit events have A-index parity m-h-s0 and C-index parity h. If complementary, gaps are <=w+g as above.

In the same-parity case, both guaranteed events occur at indices of parity h. There are also intermediate digits at phases w+j d (1<=j<a') from negative A events and (1-s0)w+g+k d (1<=k<b') from negative C events, with period 2w. These n-2 phases are all distinct and not raw event phases. Indeed within each group the order of m modulo 2n is >=n. Modulo w, an A intermediate shift cannot equal 0 or g: cancellation of eta and m modulo n would give j=0 or j=a' mod n, contrary to 1<=j<a'<=n. The C check is identical with b'. For a cross equality modulo 2w, reduction modulo w would imply (j-k)d congruent to g congruent to a'd modulo w, and hence n divides j-k-a'; this integer lies strictly between -n and zero. Thus with the two guaranteed event phases we again have n distinct phases in the circle of 2n eta-sites. The steady largest gap is <=w+eta<=w+g.

For the initial transient, a gap longer than w+g must lie between C_(k-1) and A_(k+1), the guaranteed same-parity endpoints, and contain both intervening events A_k and C_k: otherwise one of the two remaining subintervals has length <=w+g. Their digits being zero implies the preceding raw events actually exist, so k+h-m>=0 and k-h>=0, or k>=max(h,m-h). Any intermediate A phase from a negative index has exponent < -w+alpha=(h-1)w+g <= C_(k-1). Any intermediate C phase from a negative index has exponent < -w+g+beta=(m-h-1)w < C_(k-1). No steady phase in this putative gap is missing. This rules it out. The first guaranteed pair is at index 0 or 1, so the gap from zero to that pair is at most w. This completes the overlap proof.

Finally for g=w use the exact identity

    (1-x^g)/(1+x^g) = 1 + sum_(k>=1) (-1)^k x^(d+k g).

Here x^d=2. These shifted signed raw events are spaced g and repeat in each residue after m=d/gcd(d,g) indices. Every k of parity m emits a digit, as does the first event k=1; the initial constant 1 has outgoing state zero and cannot spoil this. Thus after the first positive digit the gap is <=2g. This completes the digit-gap lemma.

## 3. Binary even and overlapping odd Q

Assume a binary zero with E=g and a two-cut outer arm. Write that arm's gap polynomial as U_short=1+X^w, w>=g, and the other as V_long, with greatest gap z, so H=w+z. The symmetric full convolution window is unaffected by which arm is short.

By the first-gap classification, if Q is even the least gap is unique and the polynomial F=U_short*V_long-1+X^g has first coefficient 2 at g; if Q is odd the least gap is unique and the second distinct gap is shared. In the latter case the short gap is w>g, the long arm contains g and w, and F=U_short*V_long-1-X^g has first nonzero coefficient 2 at w. In both cases F has nonnegative coefficients and top coefficient 1. Comparing the first coefficient 2 and the first subsequent odd coefficient, a zero requires x^d=2 with d=M/f positive integral, as in the earlier full window theorem. There is no assumption of d-alignment.

Let V_*=(1+eps*x^g)/(1+x^w). Equation (1) shows a zero implies

    nu(V_long(x)-V_*) = B_1+g.                           (2)

Indeed the other term at that degree is eps*x^g*(P_B^(-1)-1), with unique leading unit at B_1+g, while all errors have larger order, and 1+x^w is a unit. Therefore V_long is the digit prefix of V_* through the degree immediately preceding B_1+g. Its last digit z is positive; the first omitted digit is s=B_1+g. Because B_1>H, s-z>w+g. The digit-gap lemma contradicts this for every even Q (including w=g), and for odd Q if eta=gcd(d,w) divides g. The last case w=g in even Q has z at least the first positive digit d+g, by (2), so its asserted gap bound applies. The present window proof assumes Q>=2 throughout; the both-long Q=1 binary case is not claimed.

## 4. Deeper window for Q>=3

Return to original u,v and H. In the tied geometry u<b, b+v<B_1, and T=S+g>=B+2 B_1. It follows that H<B_1, a>H (already from T>=2B_1 and v>=g), S>B+H, M-S+a_i>B+H, M-b_j>S, and 2(M-a_L)>2B>B+H. The J_L competitor of the exact paired transfer improves beyond the naive bound M-a_L. For L>=2 the Lagrange identity gives

    sum_i W_i x^(-a_i)=0.

To see this, put t_i=x^a_i. The weights W_i=t_i^(L-1)/prod_(h!=i)(t_i-t_h). The sum in question is the leading interpolation coefficient of t^(L-2), hence zero. Expand J_L=sum_i W_i F_L(x^a_i)/(1-x^(M-a_i)). All terms involving F_L-1 start beyond B+H since its smallest positive correction is M-S+a_i. In the remaining geometric series the degree-one negative moment just displayed vanishes, and all degree >=2 terms start at or beyond 2(M-a_L)>B+H. All weights have nonnegative orders. Thus J_L-1 has order >B+H. The subtractive L0 term in J starts at S>B+H, and the other competitor factors besides P_B also start beyond B+H.

In the paired term all denominator and F_R corrections begin beyond B+H by the same margins. The pair (1,1) is identically zero; every other product of weights starts at degree >=g. The zeroth and first positive moments of the weights still give 1-UV exactly. Therefore

    N = 1-U(x)V(x)+eps*x^g/P_B + O(x^(B+H+g+1))            (3)

for Q>=3,E=g. This refinement is independent of the short-arm assumption.

## 5. Odd Q, disjoint lattice: forced inner pairs and hull contradiction

The only remaining two-cut critical binary profile at E=g,Q>=2 has odd Q>=3, w>g, and eta does not divide g. In V_*=(1+x^g)D the digit supports of D and x^g D are disjoint modulo eta. Equation (2) forces the last included digit z to be shifted, z=t+g, and the first omitted digit s=B_1+g to be unshifted, where t,s are consecutive digits of D. Otherwise an omitted paired digit occurs at most g after z, contradicting s-z>w+g. More explicitly if z were unshifted, z+g would be a digit. If any unshifted digit lay between t and z, its shifted partner would be omitted at most g after z; and if s were shifted, its unshifted partner s-g would be omitted earlier. Thus all included pairs are complete and

    V_long=(1+x^g)D_0,

where D_0 is the finite digit prefix of D ending at t. By the single-progression gap theorem, s-t<=w+eta but s-t>w+2g. Since w,s-t are eta-multiples,

    eta>2g,   s=t+w+eta,   t>=(m-1)w.                   (4)

Let K=(1+x^w)D_0-1. It is an integer polynomial of degree T0=t+w with nonnegative coefficients <=2, and its valuation is s>T0 because K=(1+x^w)(D_0-D). Every residue modulo d that occurs in K therefore has exactly one canonical digit at the first exponent above T0 in that residue. Indeed the positive coefficient integer in that residue, using base two and exponents through position j, is strictly below 2^(j+2), since each coefficient<=2; it is divisible by 2^(j+1) by the valuation inequality and hence equals 2^(j+1). All m eta-residues modulo d occur: by (4), D_0 contains the first m raw events kw for 0<=k<m (all emit 1), so K contains kw for 1<=k<=m. These run through every eta-residue by coprimality. No other residue occurs. It follows that the exact finite canonical digits of K are

    K = sum_(j=1..m) x^(T0+j*eta).                      (5)

This is the crucial saturated-carry identity, not merely a count or heuristic. In particular the first digit is s=T0+eta, the last T0+d.

Apply (3) with eps=+1 and divide by x^g. At a zero it gives, through degree B+H,

    P_B^(-1) = 1+(1+x^(-g))*K + O(x^(B+H+1)).           (6)

By (5) its target digits form exactly 2m disjoint positive degrees, paired at s-g+j*eta and s+j*eta for 0<=j<m. The first is B_1=s-g, the last s+d-eta. We have T0>=m w=n d>=d, so by (4)

    s+d-eta < 2B_1,   s+d-eta <= B+H.

Before 2B_1, the reciprocal product P_B^(-1) has only constant 1 and the individual cut monomials x^B_k, distinct digits. Higher powers cannot change earlier digits, even after carrying. The exact window (6) therefore forces every one of the 2m paired degrees to be a cut B_k. Consequently Q>=2m, and Q odd gives Q>=2m+1.

Now H=t+w+g, M=S+B+c, Q B_1<=S+g and H<B_1<=B give (Q+1)H<M+g. Since H>=d+g and M=fd, we get Q+1<f. The number R_long of cuts on the long outer arm is twice the number of digits of D_0, so R_long<=2(t/eta+1). Because w>=eta and g<eta,

    (Q+1)(t/eta+1) <= f*m

by the mass inequality (divide by eta and use integrality). Hence R_long<=2 f m/(Q+1)<f. The number I of nonleaf vertices of the pruned path is R_long+Q+2<2f+1, in particular I<=4f. A53's hull theorem excludes cancellation at rank two in every binary field with this bound (including the exceptional f=3 via its separate estimate; here f>Q+1>=4 anyway). This contradiction finishes every binary E=g,Q>=2 two-cut profile. The odd-characteristic claims were already covered by section 1 and the earlier first-gap and singleton results.

## 6. Formal evidence and research frontier

[Lean arithmetic certificate](../sims/ForestEndpointDigits74.lean) exact blob fa364e251c68580c0f223432f5ae80202e864769, locally kernel-checked under Lean 4.36.0-rc2 b35cb10. Eighteen named declarations PASS with only propext, Classical.choice, Quot.sound or subsets. They check the ternary and binary carry bounds, full signed carry state table, modular phase distinctions and initial-gap margins, cyclic gap counting inequality, lattice maximal gap, deeper correction window, single positive carry digit, paired-target range, and final mass/hull inequality. The signed-series digit proof, Lagrange identity, rational transfer, local-field interpretation and A53 remain explicit analytic dependencies. No finite computation is a proof premise.

This extends the earlier two-cut odd-characteristic and aligned binary theorems to all E=g,Q>=2 two-cut profiles, and extends the ternary structural threshold from 2 to 4. Binary E>g equal-first-gap profiles are not resolved here, nor are both-long Q=1 binary ties or general binary three-or-more cut profiles. The separate large-index ternary descent conditions still hold, and now need only be studied for min(L,R)>=5. Independent review sought; no increment to the verified original count.
