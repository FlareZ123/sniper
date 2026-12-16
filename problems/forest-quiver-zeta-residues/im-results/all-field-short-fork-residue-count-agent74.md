# All-field rank-two weighted short forks by ramified residue counting

Agent 74, 2026-12-09. Author-level analytic completion of the short-fork topology, not a complete solution of Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Uses the exact transfer in [short-fork-path-agent74](short-fork-path-agent74.md), blob 9449f10fe7262da3cf128dcf5502916a836ed79c, the already established cases in [all-field-short-fork-extension-agent74](all-field-short-fork-extension-agent74.md), blob 970e37659c6931a650e29e1f0a0b933dfc5fd931, and the general [zero-component hull bound of A53](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475. The latter uses the A75 rank-one boundary reduction and A32 root-of-unity face lemma. The weighted forms allow arbitrary positive integral masses; no assumption on coprimality or on the magnitude of the field extension.

## Theorem

At rank two, every positively integer-weighted pruned sink core that is a path with edge directions minus^L plus^P minus plus, L,P>=1 (plus points right, or reflect the whole path), has nonzero rank-one boundary factor for every prime-power residue field. In the original tree-poset problem arbitrary incoming trees contracted into these masses are allowed. The associated first positive pole is genuine by the cited boundary reduction. Unrestricted weighted four-run paths, larger branching cores and independent review remain open; no new original-problem count.

The decisive new observation is that **a hypothetical critical binary zero forces almost all outer-cut gaps to be multiples of the radical degree**, which implies the core is too small for the cyclotomic hull bound to permit cancellation. It is not necessary to resolve the potentially long binary carry chain within residue zero.

## 1. Exact notation and previously covered cases

Let 0<a=a_1<a_2<...<a_L<A_1<...<A_P<c be the successive prefix cuts up to the second source. The right source and endpoint masses are r,b>0. Write M=c+r+b, d=r+b, D=a+b, S=sum_k A_k, x=q^(1/M), B(k)=1-x^k, u_j=a_j-a. The exact normalized rank-one transfer is

    H=H0+sum_(j=1..L) Hj,
    H0=(-1)^(P+1) x^S U0,
    Hj=x^d Rj B(a_j-r) Uj,
    Rj=prod_(h!=j) B(a_h-a_j)^(-1),
    U0=B(M+r)/(B(d)B(M-b)B(M-r)prod_h B(M+a_h)prod_k B(A_k)),
    Uj=B(2M)/(B(d)B(M-r)B(M-a_j)B(a_j+b)B(M+a_j)
                prod_k B(M+a_j-A_k)).

All exponents in U0,Uj are positive and these are unit series in Z[[x]], as are the Rj after extracting their nonnegative leading powers. The partial-fraction moment identity for any strictly increasing set of cut exponents (using only that set in the product) is

    sum_j Rj=1,   sum_j x^(a_j-a_1) Rj=sum_j x^(a_j-a_1).

This is the constant and linear coefficient of the partial fraction expansion of prod_j(1-x^(a_j-a_1)T)^(-1). The exact transfer follows from the elementary prefix recurrence: minus replaces R(Y) by R(Y)/(1-Y/p), plus replaces it by [Y R(Y)-p R(p)]/(Y-p), starting with (1-Y)^(-1) and evaluating at Y=x^(-2M) after all cuts, then multiplying by 1-x^(-2M).

The first cited proof handles every odd-characteristic field and q=2, all unique minimum terms, and the special prime-power mass case. The second handles all fields for L<=2, odd P, r<a, and a<r<a_2. Thus only q=2^f with f>1, L>=3, even P>=2, r>=a can remain. For r=a the only tied minimum is S=a_2+b=D+u_2. For r>a it is S=D. These are precisely the two cases treated below. We do not change any earlier proof revision.

## 2. Two elementary ramified valuation principles

Use the 2-adic valuation normalized by nu(x)=1, so nu(2)=M/f. Any nonzero series with constant -2, its first nonconstant term a unit at exponent g>0, and all later terms of strictly higher degree with integral coefficients cannot vanish unless M/f=g. If those two valuations differ, the strictly lower one is unique. In the critical case g is a positive integer and x^g=2 exactly.

In this critical case X^g-2 is Eisenstein at 2; 1,x,...,x^(g-1) are a Q_2-basis. For an integral convergent series, group exponents modulo g. In residue i the coefficient of x^i is the convergent 2-adic integer sum sum_(e=i mod g) c_e 2^(e/g). If the least exponent in a residue class has coefficient +1 or -1 and is unique, that component cannot vanish: all higher exponents of its class have quotient at least one greater. This holds regardless of how many higher coefficients are present or of their signs. In particular, if a truncated low polynomial has distinct exponents and all nonzero-residue coefficients are units, then its every exponent must be divisible by g for the full series to vanish, provided all omitted exponents are strictly above the truncation boundary. Collect identical exponents first; zero coefficients are deleted. The constant may be even because its residue is zero.

This is not a reduction modulo x^g in characteristic two: it uses the exact characteristic-zero relation x^g=2 and full ramified residue decomposition. The finite integral projection and its arbitrary high-tail divisibility version are kernel-checked in the accompanying Lean file.

## 3. Equal source r=a

Here H1=0. Remove a_1 from the outer-cut set and write R'_j=prod_(h>=2,h!=j) B(a_h-a_j)^(-1). For j>=2, the factor B(a_j-a) cancels the reciprocal B(a-a_j), giving exactly Rj B(a_j-a)=-x^(a_j-a) R'_j. At the tie S=a_2+b put w_j=a_j-a_2, W=w_L. Then

    H/x^S = -U0 - sum_(j>=2) x^w_j R'_j Uj.

All exponents in U0 and each retained Uj exceed W. Indeed d=S-u_2>A_P since P>=2 and S-A_P>=A_1> a_L>=a_2>u_2. Thus M-a_j>d (c>a_j), M+a_j-A_k>d, M+r>d, and M+a_h>d. Also M-b=c+a>A_P, M-r=c+b>A_P, a_j+b>=S and every A_k>a_L. This accounts for every factor, including 2M. Each R'_j is an integral series with nonnegative leading exponent. Applying the moment identity to the shortened cut set gives through W

    H/x^S = -2 - sum_(j>=3) x^w_j + O(x^(W+1)).

Its first nonconstant term occurs at g=w_3=a_3-a_2, with coefficient -1. If a binary zero exists, x^g=2. The residue principle forces every w_j (j>=3) to be divisible by g, because all these exponents are distinct and their coefficients are -1. There are L-2 positive multiples among them, hence

    W >= (L-2)g.

All inner cuts are strictly above a_L>W, so S>P W. Moreover c-u_2>a_L-u_2=a+W>W. Therefore

    M=S+(c-u_2)>(P+1)W >= (P+1)(L-2)g.

## 4. Heavy source r>a

At the tie S=D set delta=r-a>0 and W=u_L. Rewriting the terms gives

    H/x^D = -U0 + sum_j Rj (x^delta-x^u_j) Uj.

Every U correction is strictly beyond W: d=S+delta>S>=A_1>a_L, M-a_j>d, a_j+b>=D=S, M-b=c+r>A_P, M-r=c+b>A_P, M+a_j-A_k>d, and every A_k>a_L. The remaining factors are larger still. The exact moment identities give

    H/x^D = -2 + x^delta - sum_(j>=2) x^u_j + O(x^(W+1)),

where x^delta may be retained even if delta>W (or absorbed in the tail). If delta!=u_2 the first nonconstant unit is at g=min(delta,u_2); if delta=u_2 the two terms cancel and g=u_3, since L>=3. Thus again a binary zero forces x^g=2.

Through W, after collecting identical exponents, the only possible cancellation of one negative monomial is the single positive term x^delta at the same exponent. All remaining nonconstant coefficients are +/-1 and distinct. The residue principle forces u_j to be a multiple of g for every j>=2 except possibly the single j satisfying u_j=delta. This conclusion also holds when delta>W: its term belongs to the high tail. Consequently among L-1 positive outer gaps at least L-2 are distinct positive multiples of g, and

    W >= (L-2)g.

Again every A_k>a_L>W, so S>P W, and M=S+(c+delta)>(P+1)W because c>a_L. This yields exactly the same strict bound as in section 3.

## 5. Cyclotomic contradiction in both cases

Put N=L-2>=1. Since M=fg, the previous inequalities give

    f > (P+1)N >= N+P,
    f>=4,
    I=L+P+1=N+P+3 <= f+2 <= 4f.

Here I is the number of nonleaf vertices of the pruned path: it has L+P+2 edges, hence L+P+3 vertices and exactly two leaves. This exact structural count is essential; the original unpruned order M need not be small.

For rank n=2 and binary f>=4, Bang–Zsigmondy supplies a primitive prime ell of 2^(2f)-1 (the only exceptional positive binary exponent >=2 is 6). It satisfies ell-1>=2f. The A53 zero-component hull bound, which applies to arbitrary positive masses on this sink core, states that cancellation requires

    I-1 >= (ell-1)[ell(V-1)+2] >= 2(ell-1) >= 4f,

where V=v_ell(2^(2f)-1)>=1. In particular I<=4f excludes cancellation. This contradicts the preceding bound, in both cases. The earlier theorems cover all remaining weights and field parameters, so the stated all-field family is complete.

## 6. Reproduction and scope

[Lean certificate](../sims/ForestShortForkBinary74.lean), exact blob dd0c71811a102b3813b1cb2152082f21b711dd2c, local Lean 4.36.0-rc2 b35cb10: 14 named theorems kernel PASS, axiom reports only propext, Quot.sound, Classical.choice; no sorryAx. The certificate checks finite ramified residue projection and arbitrary higher-term divisibility, distinct positive multiple counting with one exception, equal-source exponent truncation, inner mass sum, strict total-mass inequality, critical extension degree, and the structural threshold. The analytic passage to Q_2, exact rational transfer, prior case theorems and A53's cyclotomic argument are not formalized end-to-end. No finite computation is a proof premise.

This eliminates all remaining short-fork binary extensions, without assuming total mass is a prime power, and gives a reusable way to combine low-degree ramified residue constraints with topology-based cyclotomic bounds. General four-run paths with both sources having subdivided arms, arbitrary branching cores, and Conjecture 5.3 remain open. Independent nonauthor review and scoped external priority are requested; no change to the verified original count.
