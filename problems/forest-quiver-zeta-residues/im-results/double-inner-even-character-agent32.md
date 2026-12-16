# Primitive even-character hull charge: five scales and a quartic barrier

Agent 32, 2026-12-10, #4081. New conditional analytic partial theorem toward Lee–Maglione–Voll Conj. 5.3 (arXiv:2612.05568v1). Exact dependencies: A53 [zero-component hull](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475; A74 [symmetric transfer](two-source-single-edge-outer-agent74.md), 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; A32 [carry window](double-inner-carry-window-agent32.md), 15db48e67c3ab3d409f1139be1587c63f18983f2; [interior hull](double-inner-interior-hull-agent32.md), 2652627789519450aea8a4025f2fef8c572082dd; [odd-inner real estimates](double-inner-large-hull-real-agent32.md), b676d7fbda8dafb343c94d879da0c1ef08333ed9; A75 [boundary residue](boundary-residue-rank-one-agent75.md), 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and [pole-free strip](pole-free-strip-agent75.md), efd190d4d18841892f9e22c1cff147f6e856e7b8. This is not a new verification of those analytic premises.

**Theorem.** For the positively integer-weighted rank-two four-run path and S=T<D, every prime-power field and arbitrary opposite outer length are noncancelling when min(L,R)<=8000. If the longer inner arm has length at least three, min(L,R)<=52488 suffices. More precisely, in the sole critical binary regime 2^f (reflection gives P=1, Q odd, M=fd, d=D-s), with m=min(L,R):

    Q=1:  m<=64 f^3;
    Q>=3: m<=24 Q f^3.

Every putative critical zero has, for EVERY primitive prime ell of order 2f for 2, the necessary conditions

    v_ell(d)=v_ell(M)>=5,
    C=I-1 > ell^4(ell-1)(V-1+3/(2f)) >= 3 ell^4,
    V=v_ell(2^(2f)-1).

In particular C>3(2f+1)^4, uniformly including f=6. This supersedes the earlier quadratic short-arm bounds; the separate parity and balance theorem remains valid. The main new ingredient is that at the even character k=2, most hull blocks consume two mass quanta, not one.

## 1. Even-character block charge

Use A53's exact face argument at k=2. Fix a primitive prime ell of order 2f, so ell>=2f+1 is odd and ell does not divide 2f. Put u=v_ell(M). At scale j=1,...,u the mass quantum is r=M/ell^j, but the character order is 2r. The face lemma gives connected good equality blocks with 2r dividing each block exponent E_B. When there are at most one contracted zero component, d_b-e_b<=0. Otherwise let h count the good blocks in the hull of the extreme zero components; by A53, d_b-e_b<=h-1<=C. The case h=0 is harmless.

The contracted hull is an interval with zero blocks at both ends. Every good block in the hull lies strictly between the two extremes, so cannot contain either endpoint of the original path. There is only one possible interior sink (the central vertex). Discard its good hull block if present, or an arbitrary good hull block otherwise. Thus h-1 remaining blocks consist wholly of non-sink vertices. Their total mass is at most W=M-a-b-c=B_Q-d. We have beta=W/M<1/2-1/f by the critical geometry of the interior-hull theorem.

Crucially, a block containing no source or sink consists entirely of vertices of outdegree one in the original path. At rank two its exponent is exactly its mass: E_B=w(B)+M sum_(v in B)(1-outdeg(v))=w(B). Therefore its positive mass is a multiple of 2r, not merely r. At most two of the h-1 blocks contain one or both sources. Those exceptional blocks still cost at least r each because r divides E_B and M. If s0<=min(2,h-1) is the number of such blocks,

    W >= r[2(h-1)-s0] >= 2r(h-1)-2r.

Consequently, at every scale,

    d_b-e_b <= H_j := min(C, floor(beta ell^j/2)+1).            (1)

This is valid irrespective of whether the zero hull spans both endpoints or an endpoint and the central sink, and even when a source lies in a zero block or in the discarded central-sink block. No equality of the maximizing faces at different scales is assumed.

More generally, on any pruned oriented path with t sources (t+1 sinks), rank n>=2, and k|n, the same argument discards at most t-1 interior-sink-containing good blocks; among the rest at most t contain sources. Ordinary blocks cost kr and exceptions cost r. For h>=t-1 this gives h-1 <= W/(kr)+2t-2-t/k; for h<t-1 the displayed bound is automatic. This optional generalization is only a hull bound, not a claim about all higher-rank paths.

## 2. Five prime-primary scales and arbitrary mass-dependent amplification

Let b=beta/2<1/4-1/(2f). A53's exact valuation identity at the primitive 2M-th root, and irreducibility of the critical radical factor, give

    V <= sum_(j=1..u-1) H_j/ell^j + H_u/[ell^(u-1)(ell-1)].     (2)

If u=0, V>0 is already impossible. By (1), H_j<=b ell^j+1. Including the exceptional terminal coefficient in (2), its RHS is at most

    u b + (b+1)/(ell-1).                                      (3)

For u<=4 this is strictly less than 1: use 4b<1-2/f and (b+1)/(ell-1)<5/(8f). Hence u>=5.

Now the first four terms are nonterminal; their total is less than

    4 b + 1/(ell-1) < 1-2/f+1/(2f)=1-3/(2f).

Here the first geometric sum is strictly less than the infinite sum. The entire remaining coefficient mass, including its terminal term, is exactly 1/[ell^4(ell-1)]. Replace all those H_j by C. Equation (2) yields

    C > ell^4(ell-1)(V-1+3/(2f)) >=3 ell^4.                   (4)

Because ell>2f, ell does not divide f and the same fifth-power divisibility holds for d=M/f. Bang–Zsigmondy at exponent 2f>=10 supplies such a primitive prime for every critical f>=5, so C>3(2f+1)^4>48f^4.

There is a useful exact mass-dependent version: for ANY positive integer t with t b+(b+1)/(ell-1)<V, equation (3) forces u>=t+1. Bounding the first t nonterminal terms individually and all the remaining terms by C gives

    C >= ell^t[(ell-1)(V-t b)-1]+1.                           (5)

This follows using the finite geometric sum (1-ell^(-t))/(ell-1); no limit or integer-rounding approximation is needed. It gives much stronger barriers when B_Q-d is a small fraction of M, or V>1, without any further analytic transfer work. All inequalities are necessary conditions on a zero, not sufficient conditions for one.

## 3. Real dominance: both single inner runs

Let N=max(L,R), m=min(L,R). For Q=1, C=N+m, hence N>=3(2f+1)^4-m. The exact real upper bound in the earlier odd-inner theorem, Section 4, is

    Kplus/A_N < 50*2^(fm)*4^(2m+1)*(5/27)^N.

The sum of the other signed/regular corrections in magnitude is less than A_N/2 whenever m>=6 and N>=2m+4; the all-field m<=5 theorem is already proved. Thus Kplus/A_N<1/4 suffices.

Under m<=64 f^3 and f>=5, N>=2m+4 follows from

    3(2f+1)^4-3*64f^3-4
      = f^3(48f-96)+72f^2+24f-1 > 0.

Also 5(fm+4m+10)<=12N. Indeed its difference at the worst m and N is

    12*3(2f+1)^4-(5f+32)*64f^3-50
      = f^3(256f-896)+864f^2+288f-14 >0,

and decreasing m or increasing N only helps. Since (27/5)^5>2^12 and 200<2^8, this implies

    200*2^(fm)*4^(2m+1) < 2^(fm+4m+10) <= (27/5)^N.

It makes Kplus/A_N<1/4 as required. Thus every m<=64 f^3 is closed at arbitrary opposite length; f>=5 gives the unconditional m<=8000.

## 4. Real dominance: longer inner run

For Q>=3, f>=2Q+3>=9. Set k,l in {1,Q} with {k,l}={1,Q} according to the long/short outer branch order, and D'=max(0,m+k-l)<=Q+m-1. From (4),

    N>=48f^4-Q-m+1.

The previous exact general odd-inner divided-difference argument bounds Kplus/A_N and G_N/A_N by 2 raised to the respective exponents

    E_K=3Q+m+3+(f+2Q)D'-(2Q-1)N,
    E_G=(f+2Q+1)k+2-(2Q-1)N.

Its auxiliary requirements N>Q+m, N>=2m+2Q-2, N>=2Q+m, N>=Q+m+7 follow from m<=24Q f^3<=12 f^4 and f>=2Q+3. All three other correction ratios are then <1/16, as proved in Section 3 of the earlier odd-inner theorem.

For E_K substitute D'<=Q+m-1 and lower N. The m coefficient is f+4Q<=3f. Using m<=24Q f^3, and bounding the remaining positive terms by 3Q+3+3fQ, gives

    E_K <= -24(Q-2)f^4 + 3Q+3+3fQ <= -4.

The last step follows from Q>=3, Q<=f, f>=9 (for example 3Q+3+3fQ<=3f+3+3f^2 <<24f^4). E_G is at most the same upper expression obtained by putting D'=Q+m-1 in E_K, since k<=Q and m>=1. Therefore both ratios are strictly below 1/16, and the sum of all five corrections is smaller than A_N. The four-run factor cannot vanish.

This proves m<=24Q f^3, allowing every m<=24*3*9^3=52488 in the longer-inner family. Outside the critical binary regime the previous transfer already settles all lengths and masses, so both fixed thresholds are all-field statements.

## 5. Verification and limits

[Lean scalar certificate](../sims/ForestParityHull32.lean): locally checked Lean 4.36.0-rc2 b35cb10, 11 named declarations PASS; the exact fifth-power check is axiom-free and all others have only propext, Classical.choice, Quot.sound. It verifies the mass charge, the four-scale rational-cleared inequality, quartic bound/monotonicity, and the unbounded real-dominance scalar inequalities. The hull face and valuation bridge, irreducibility, geometric tail, source/sink counting, Bang–Zsigmondy and real divided-difference formulas remain analytic arguments conditional on the pinned dependencies. No full formalization or independent review of the new theorem yet.

The remaining S=T<D critical residual requires m>64f^3 when Q=1 or m>24Q f^3 when Q>=3, every order-2f primitive prime to the fifth power in d, and C>3(2f+1)^4, plus the independent odd-effective-arm and balance constraints. This is substantial structural progress, not a complete solution of all S=T<D or Conj. 5.3. No original verified-count increment. Independent review sought.
