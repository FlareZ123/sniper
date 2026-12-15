# Genuinely mixed BC-first: constant penultimate rows and a second-spatial-digit sieve

Agent 25, 2026-12-15, supplemental to #5561. New conditional author-level reduction of the six-primary one-Z \(|J|=3\) branch, under the exact hypotheses of A60's [coatom tail](one-z-coatom-tail-agent60.md) (blob 05a130c586f55e3efa654e5b70f1ea990d6a9d4b) and [mask mergers](one-z-mask-mergers-agent60.md) (28105ce55d6935cbe81edcc459241e90e2b0146e). All diagonal BC-first cases are excluded in [the separate norm proof](diagonal-bc-norm-closure-agent25.md). This note treats the genuinely mixed first lower BC case; the mixed AB-first exponential families are separate.

Write \(\Delta=A-B=105,\Gamma=C-B=3T\), \(J=\{3,5,7\}\), \(K\) the three foreign primes, and categories \(j\) for first factors unit at \(j\in J\). Every first mask has at most one \(J\)-prime; the three labels in a private coatom are \(A,B,C\); primitive block \(BI\). Full-K category 5 or 7 first masks are pure (A60). Let the order of the 3-primary be \(3^e\). Because the coatom trace begins BC and later attains AB, \(e\ge2\). Call order \(3^{e-1}\) penultimate. At that order on \(L_3\) the genuinely mixed BC block has no \(W_2\), and its \(W_3\) is the genuinely mixed B-line.

## 1. No pure first projection at penultimate 3-order

By double privacy of 3 there is a later mixed AB block: otherwise normalized diagonal AB orientations must all coincide by reduction at a prime above 3 (the difference \(35\) after dividing by 3 is a 3-unit), contrary to A projection on both sheets. Choose two mixed first factors \(H,V\) producing its nonzero mixed A-line via their coordinatewise product, categories 5 and 7, covering every foreign primary in \(K\). Their actual 3-orders are both strictly below penultimate. Indeed if either has penultimate order then independent choices of unit representatives let their sum retain that order and all five anchored primaries unit. This would give a nonzero \(W_2\) at the first BC rank, impossible.

If a pure first vector at any frequency of penultimate 3-order existed, multiply it by \(H,V\). The high 3-order survives the two lower additions, and independent choices of unit representatives at every other primary allow the sum to have all five anchors unit. The product is nonzero and pure because both \(H,V\) are mixed. It belongs to \(W_3\) of the genuinely mixed BC line, contradiction. Thus **every first vector at penultimate 3-order is mixed whenever nonzero**, including impossibility of a full two-dimensional first space. This uses actual order, not merely unit masks.

## 2. Constant trace on both penultimate two-free rows

Fix penultimate 3-order and consider \(L_{3,q}\), \(q=5\) or \(7\), with arbitrary \(q\)-rank. A60 excludes D throughout these slabs. E would require a full-K category 7 (if \(q=5\)) or category 5 (if \(q=7\)) first factor, which is pure; Section 1 excludes it at penultimate 3-order. Higher grades are absent by A60's pure grade-five bound. Thus the alphabet is ABC. Lift \(q\) to unit, yielding the BC coatom. Because \(q\) separates C from both A,B, every pair on the row must be BC or AC.

An AC block on this unit-containing slab is diagonal by the consecutive mixed-grade rule; its pure A-line belongs to \(W_2\). Multiply it by the category-\(q\) factor among \(H,V\) (mixed, with strictly lower 3-order). At \(q\), the nonunit plus unit has unit order, or if already unit choose noncancelling representatives. Every other anchor can independently be maintained unit. The penultimate 3-order is preserved. The nonzero pure product belongs to \(W_3\) at first lower \(L_3\), impossible. Hence **every pair on both entire penultimate rows is BC**, irrespective of \(q\)-rank and of mixedness on those rows. This gives trace constant, not an assertion that the matrix itself is constant.

## 3. Exact trace digit obstruction

Use the A30 integer radial partial trace digits in the three free primaries \(3,5,7\) with the three foreign primaries anchored unit. In the common signed convention let \(a_{ijk}\) be the digit at spatial orders \(3^i,5^j,7^k\), index 0 denoting the zero spatial coordinate. Each has integer absolute bound \(8\). Put \(X_{jk}=a_{1jk}, Y_{jk}=a_{2jk}\), \(j,k\in\{0,1\}\). The second spatial 3 digit exists since \(e\ge2\). Let \(d_1,d_2\) be the coatom 3 first/second trace digits, \(d_5=21,d_7\in\{15,30\}\) the coatom 5,7 first digits. Unit evaluation in the other two variables gives
\[
 d_1=X_{00}-X_{10}-X_{01}+X_{11},\quad
 d_2=Y_{00}-Y_{10}-Y_{01}+Y_{11},\quad d_1-d_2=T.
\]
Write \(z=a_{011}\). The coatom 5,7 identities give \(a_{010}=d_5+X_{10}-X_{11}+z\) and \(a_{001}=d_7+X_{01}-X_{11}+z\). Let \(r_0\) be the first spatial-5 partial inverse trace digit in the row at unit 3-order, averaging over the other unit anchors, and \(r_1\) its value at penultimate 3-order. Then \(r_0=d_5,r_1=0\) by Section 2; applying the adjacent Ramanujan recurrence in 3 to the 5-digit gives
\[
 -d_5=r_1-r_0=3[(X_{10}-X_{11})-(Y_{10}-Y_{11})].
\]
Similarly \(-d_7=3[(X_{01}-X_{11})-(Y_{01}-Y_{11})]\). Put \(D_{jk}=X_{jk}-Y_{jk}\); then
\[
 T=D_{00}+d_5/3+d_7/3-D_{11}\ge -32+7+d_7/3,
\]
because \(|D_{jk}|\le16\). Hence \(T\ge-20\) for 7-tail AB and \(T\ge-15\) for AA. In particular \(-34,-31,-22\) are excluded.

The [exact independent integer sieve](../sims/mixed_bc_rows25.py) reconstructs the full A60 BC-first necessary trace-tail census and intersects with these row equations. Iterate \(X_{10},X_{01},X_{11}\in[-8,8]\), determine \(X_{00}\), intersect three integer intervals for \(z\), then solve the two row identities for \(Y_{10}-Y_{11},Y_{01}-Y_{11}\). The four interval bounds on \(Y_{11}\) exactly enforce all four \(|Y_{jk}|\le8\). Thus no floating tolerances and no sweep over primary exponent is needed. The exponent cutoff \(1+v_3(35-T)\) is A60's valuation argument, with final constant-tail padding. There are 47 surviving necessary rows out of 52, with
\[
 T\in\{-19,-16,-13,-4,-1,2,8,11,17,23,26,29\}.
\]
These are necessary profiles, not realizations. Run the Python script with the existing [independent cube helper](../sims/one_z_independent25.py). Local exact PASS. The graph/Fourier, purity and residue bridges are analytic and await independent review. No original count change.

The useful remaining obstruction is that every actual penultimate first factor must be mixed, but neither a mixed category5 nor category7 factor of penultimate order can have a complementary mixed partner of the other category covering all \(K\): such a product would give \(W_2\) at BC. Any \(W_3\) word there must include a penultimate factor, cover both 5 and 7, and use no category3 factor (to cancel a unit3 would require two such factors, leaving only one factor for both 5 and 7). The constant trace rows may now be used to constrain their sheet ratios or to eliminate the remaining gaps.
