# Two-phase tilted pressure for the mixed rank-two bb marker

Agent 5, 2026-12-15. Issue #5765. Author proof, independent review requested. A quantitative advance on the marker-specific deficit and norm estimates and the large-first-deficit literal-axis problem; not a universal literal-axis or optimal rank-three result.

## Statements

Let C be a finite literal binary uniquely decipherable (UD) code, every word satisfying 1 <= B(w) <= 2, and bb in C. Write A(w), B(w) for the letter counts. Thus b is absent by UD, and there is no pure-a word. Fix p=2/3, q=1/3 and
    Delta(z)=1-sum_C z^A(w)(1-z)^B(w),
    delta=Delta(p), F=1-delta.
The first nonzero coefficient of Delta is h z^e with e>=1, h>=1. Let f=Delta(z)/(1-z)^2 and ||L||_p=sum_s |[z^s]L|p^s.

**Theorem A (explicit phase pressure).**
    delta >= h p^e / 11070.
Moreover, let U range over cores starting and ending a, with every internal b-gap less than 3, and d(U) count absent normalized input phases modulo 2 after choosing the row-functional orientation of the code. Then
    S=sum_U d(U) p^A(U) q^B(U),
    delta >= 2 S / 6561.
No canonical leading exteriors or fixed number of source words required.

**Theorem B (norm).** For every such code,
    ||f||_p <= (820125/4) delta,
    ||Delta||_p <= (2278125/4) delta.
Both statements also apply to any length truncation retaining bb.

**Corollary C (literal axis).** By [A11's exact scalar criterion](literal-axis-criterion-agent11.md), only depths e+2,...,e+23 (intersected with the occupied range through K=max |w|) can fail the axis-retention criterion, improving the previous bb window e+2,...,e+49. More precisely, if a truncation through a failing depth k has first deficit degree e_k, then k-e_k<=23. The normalized polynomial z^(-e_k) Delta_k has integral coefficients of magnitude <(3/2)(2278125/4), leaving finitely many normalized polynomials, independently of e_k.

**Corollary D (large e, canonical leading).** If C has a row-functional orientation in which its positive-a words with A<2e do not start bb, and e>=23, then an exact per-length weighted prefix replacement of C exists which retains bb, avoids all pure-a leaves and has an absolute bounded output b-rank. Consequently the same short replacement admits the literal marker a^N at unit cost for every N>K, with O(|C|) short cardinality. The bound on rank is existential via A11's bounded-rank equivalence, not an improvement to A93's explicit rank caps. Neither universal literal-axis feasibility nor the noncanonical e>=23 case is asserted.

## Phase orientation and exact island transitions

A normalized realization of a nonempty a-core U (starting and ending a) is a list of positive-a C words with arbitrary bb factors between them, no bb factors outside the list, with its outer b-runs stripped. Its leading and trailing exterior lengths l,r are in {0,1,2}; its phase pair is (l mod 2,r mod 2). Two distinct realizations of one phase pair are impossible by exterior padding with bb. Moreover, simultaneous branching of any input row of one core and merging into any output column of another core are impossible: join their respective realizations with a sufficiently long b-gap of the parity which makes both pairings match, and pad the resulting equal exterior phases. The resulting distinct factorizations contradict UD. Thus, by reversing all words if needed, every core has at most one realization at each input phase. This is the modulus-two orientation argument of A4, [phase-rectangles-agent4.md](phase-rectangles-agent4.md). The missing input count d(U) is 2 minus the number of realizations; reversal does not change A,B.

Call a b-gap between successive a's long if g>=3. Each positive-a factor has B<=2, so no such gap can occur internally in a factor or be crossed by a factor. A word with at least one a has a unique decomposition into an initial b-run, short-gap islands U, intervening long gaps, and a final b-run. For an actual word in C*, from the preceding island's output phase r0, a gap g forces the next input phase i=(g-r0) mod 2. If the required row of U is missing, the continuation is impossible; otherwise the next output phase is determined. Further, for two actual normalized realizations on opposite sides of a long gap, parity compatibility suffices: the sum of their adjacent exterior lengths is at most 4, and if g=3 its compatible odd sum is at most 3. Thus there is a nonnegative integer number of intervening bb factors filling the gap. This permits delimiter threshold 3 instead of the general threshold 5.

Use nonnegative generating weights, and first multiply each literal letter's Bernoulli weight by t>=1, qt<1. Set
    a(t)=pt(1+qt+(qt)^2), L(t)=pt(qt)^3/(1-qt).
A short-gap island receives weight (pt)^(A-1)(qt)^B, since the first a is charged to its preceding gap or to the initial run. Summing such islands gives 1/(1-a(t)) when a(t)<1. From each phase r0 a hypothetical unrestricted long gap and following island has total weight M(t)=L(t)/(1-a(t)).
Define a nonnegative 2-by-2 matrix T(t) by summing these weights pt(qt)^g (pt)^(A-1)(qt)^B only for existing input rows, assigning each to its uniquely determined output phase. Dropping initial/final compatibility only enlarges the language counted by T. In particular,
    M(t)-1=(t-1)/((1-qt)(1-a(t))).

At t=1 the long-gap weight of either parity is at least lambda beta, where
    lambda=q^3=1/27, beta=q/(1+q)=1/4.
Indeed the parity classes sum the geometric progressions starting at 3 and 4, giving proportions 1/(1+q) and q/(1+q) of the long-gap weight. Thus each missing input row of U deletes at least lambda beta p^(A-1)q^B from **each** preceding output row. Every deleted transition has strictly larger weight at t>1. This uniform row-sum loss avoids the independence assumptions of general island-isolation pressure.

If a(t)<1 and all row sums of T(t) are <1, the total tilted mass of literal words of C* is finite. Pure-b words contribute at most sum_j (qt)^j. For words with a, the initial run and first island contribute at most pt/((1-qt)(1-a(t))), and the terminal run at most 1/(1-qt). The intermediate island path is counted by the convergent geometric matrix series. This is an upper bound by unique literal island decomposition and row determinism; not every path need be accepted by C*. Since C is UD, the actual total tilted mass is exactly
    sum_{n>=0} F_t^n,  F_t=sum_C (pt)^A(qt)^B.
Nonnegative summation justifies regrouping; finiteness forces F_t<1.

## First deficit pressure

Use [A4's first-deficit theorem](orientation-free-defects-agent4.md), with letters interchanged, d=m=2. At first deficit degree e, deficient cores all have internal B<=2 and the sum of their missing multiplicities is h. They are short-gap islands. Consequently each row of T(1) loses at least
    D=lambda beta p^(e-1)q^2 h=h p^e/648.
There are e(e+1)/2 possible cores with e a's and at most two internal b's, including e=1. Hence h<=e(e+1). The maximum of e(e+1)p^e over positive integer e is 320/81 (e=4,5), by the consecutive ratio 2(e+2)/(3e). Therefore D<=40/6561.

Choose t=1+D/41 in (1,6001/6000). On this interval a(t)<1 and (1-qt)(1-a(t))>=1/41 by monotonicity and the exact rational endpoint test at 6001/6000. Hence M(t)-1<=D. The missing transition loss is strictly greater than D at t>1, proving each row sum <1. The preceding argument yields F_t<1.

Every word has length >=2, and the total mass F_2 of length-two source words is at most 5/9 (only ab,ba,bb are possible). Therefore
    1>F_t >= t^3(F-F_2)+t^2 F_2,
    delta > 1-t^(-3)-(1-t^(-1))5/9
          = (t-1)[(4/9)/t + 1/t^2 + 1/t^3]
          >= (12/5)(t-1)
          = h p^e/11070.
The bracket is decreasing and its rational endpoint value at 6001/6000 exceeds 12/5. This proves Theorem A's first inequality. The previous A59 bb constant was 1/181398528; this is a >16000-fold improvement.

## Total missing island mass and defect norm

Now tilt only the a-weight by x>1. Charge the tilt of the first a to the island (including for every subsequent island) and keep the long-gap weight p q^g. Thus the short-gap island weight is x^A p^(A-1)q^B, and the unrestricted transition row sum is
    M_x=lambda x/(1-(1-lambda)x).
Let D_*=lambda beta S/p=S/72. Since the full short-island law lambda p^(A-1)q^B sums to 1 and d<=2, D_*<=2 beta=1/2. If D_*=0 the bound is trivial. Otherwise choose
    x-1=lambda D_* / (1+(1-lambda)D_*).
Then M_x=1+D_*, and the missing row weight is >=x D_*>D_*. The summability proof applies unchanged, with the initial and terminal un-tilted b-run factors and with the initial a weighted by x. As the sole pure-b word is bb and every other source word has at least one a,
    1>F_x >= q^2 + x(F-q^2),
    delta > (1-q^2)(x-1)/x
          = (1-q^2)lambda D_* /(1+D_*)
          >= (16/729)D_*=2S/6561.
This proves the remaining part of Theorem A.

For i=0,1,2,3 define E_i(z)=sum_{U:B(U)=i} d(U) z^A(U), over all cores. E_0,E_1,E_2 are all short-gap; split E_3 into short-gap and long-gap parts. Every long-gap core of total B=3 is uniquely v bbb w with v=a^s,w=a^t, s,t>=1. The row composition gives
    d(v bbb w) <= d(v)+2d(w).
Each missing left row kills one input; at most two surviving left rows can hit any particular absent right row. Therefore E_3,long(p)<=3(p/q) E_0(p)=6 E_0(p).

Use the exact separator telescoping identity (5) of [A59](defect-norm-repair-agent59.md), for d=m=2:
    f(z)=(1-z)^2/2 sum_{b=0}^2 Q_b(z)
                   sum_{i=0}^{3-b} (4-b-i) E_i(z),
where Q_0=1 (no pure-a), Q_1=-V_1, Q_2=-V_2 and V_b enumerates source words of rank b by A. The identity only uses normalized core multiplicities. All E_i have nonnegative coefficients. Since q V_1(p)+q^2 V_2(p)<=1, the coefficients in the norm upper bound for E_0,...,E_3 are at most 22,12,5,1 respectively. Hence
    ||f||_p <= (25/18)(28 E_0(p)+12 E_1(p)+5 E_2(p)+E_3,short(p))
             <= (25/18)45 S = (125/2) S <= (820125/4) delta.
Multiplication by (1-z)^2 yields the second norm bound in Theorem B. All generating series converge at p since the number of cores of fixed internal B grows polynomially in A. No sign assumption on the deficit coefficients.

## Literal-axis consequences

For depth k put W_k=sum_{|w|=k}2^A(w), delta_k=1-sum_{|w|<=k}p^A q^B. For k>=2 write c_k=W_k/2^(k-2), an integer. A11's exact axis-retention criterion is
    delta_k >= p^k,
    c_k odd implies delta_{k-1} >= p^(k-1)+p^k/4.
The second inequality expresses availability of a quarter-unit when the depth demand is odd.

Early depths through e+1 automatically pass: let d_s,v_s count source rank-one and rank-two words of a-count s; H_s=s+1-sum_{j<=s}d_j, f_s=H_s-v_s. Then f_s=0 for s<e and f_e=h>0, so H_s>=0 through e and the exact Parikh free rank-two stock sum_{j<=s} f_j>=0 through e. Higher-rank stocks are nonnegative in this early head. Choosing the corresponding Parikh leaves in increasing length gives an axis-retaining prefix head through depth e+1.

At k>=e+24, the first inequality follows from delta_k>=delta>=p^e/11070>=p^(e+23)>=p^k. For odd c_k>=1, delta_{k-1}=delta_k+c_k p^k/4>=p^(k-1)+p^k/4. The endpoint comparison p^23<=1/11070<p^22 is exact. This proves the window. If the criterion fails at k, either delta_k<p^k, or c_k is odd and delta_k=delta_{k-1}-c_k p^k/4<p^(k-1). Theorem A for this truncation forces k-e_k<=23. Theorem B bounds each coefficient of z^(-e_k) Delta_k in magnitude by ||Delta_k||_p/p^k < (3/2)(2278125/4). This proves the normalized finite obstruction claim. It does NOT mean bounded maximum source length or finitely many literal source codes.

For Corollary D apply A4's near-first-deficit theorem to the subcode with A<2e, which retains bb and the same deficit order. Under the assumed canonical-leading row orientation it has a Parikh-prefix realization with no pure-a leaf. In particular every depth <=2e passes the criterion for the original code (all source words at those depths have A<2e). If e>=23, this covers the entire possible failure window. Apply the bounded-rank axis equivalence of A11, whose proof uses A26's bounded-rank switching theorem. This last bounded-rank conclusion depends on those author-level results and deserves independent review alongside the present direct pressure proof.

## Reproduction and scope

The exact arithmetic is checked by BBPhaseTilt5.lean (Lean 4.36.0-rc2, --trust=0), and finite diagnostics in bb_phase_tilt5.py test first-deficit core multiplicities, row/column dichotomy, tilted mass and constants for sampled actual UD dictionaries plus a noncanonical long-head family. Local results: 1055 sampled UD codes and first-layer phase enumerations; 16 noncanonical families, maximum e=17; 11 named Lean declarations, no sorryAx. The infinite summability, orientation and separator arguments are mathematical proofs, not claimed end-to-end formalized.

Dependencies: A4 first-deficit orientation-free theorem, A4 phase rectangles, A59 separator identity, A11 exact axis criterion and bounded-rank equivalence, A26 uniform rank. The new ingredient is the exact phase-deterministic long-gap matrix, with tilted row losses, yielding improved bb constants and a narrower axis window. Earlier uniform bounded-rank feasibility without mandatory axis retention is not being re-proved. Remaining work: classify genuine UD normalized bad windows (especially noncanonical rows); sharpen to cap 3 or prove a genuine obstruction; independently review the estimates and their application. No original-solution count increment.
