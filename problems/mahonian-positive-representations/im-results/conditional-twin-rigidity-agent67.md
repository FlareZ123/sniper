# Conditional-twin rigidity in the full narrow MAK class (A67)

2026-12-12, issue #4169. Author-level theorem and obstruction, independent review/priority pending. This does not claim that every Mahonian statistic has a conditional insertion law or solve Q32/Q33. No original count.

## Statements

Let (M=32!-!1+31!-!2+1!-!32+\mathrm{des}) be MAK, and let (F=M+H_0) and (G=F+H) belong to the full 34-dimensional narrow class of [A104](joint-affine-mak-agent104.md), with arbitrary real coefficients in its 50 raw columns (P,S,T,E,LA,LB,RA,RB,EP). All statements concern words of length at least four. A conditional fibre is the multiset of scores obtained by appending all possible ranks to a fixed standardized prefix (v).

**Theorem 1.** Equal conditional first moments of (F,G) for prefixes of lengths 3, 4, 5 imply equal first moments at every prefix length, and characterize their difference as a unique linear combination of five centered rank-reflection functions defined below.

**Theorem 2.** If the first two conditional moments of (M,G) agree (in fact first moments only for prefix lengths 3–5 and second moments for ten explicitly listed prefixes of length 4), then (G=M) identically on every order at least four. Thus no new Mahonian law can be obtained from MAK itself by a conditional append-rank permutation in the narrow class.

**Theorem 3.** If distinct (F,G) have equal conditional first and second moments for all prefixes, then the effective right adjacent-pair table (C=RB_{H_0}+(0,0,0,0,1,1)), in lexicographic triple order, satisfies
```
C231-C132 = C312-C213,
C132-C123 = C321-C312.
```
Consequently the entire x-dependent part of the conditional fibre, modulo a t-independent prefix offset, depends only on the four boundary ranks of the prefix and its length. This applies to every real narrow pair, not just interval-conditional laws. The same statements hold on the left by reversal and score complement.

## 1. The five-dimensional conditional-mean kernel

Write m=length(v), a=v[1], c=v[m] in standardized ranks 1..m. The appended letter has rank t+1, 0<=t<=m. Set
```
R(t)=2t-m
L_k(t)=[t<k](2t-k+1)
U_k(t)=[t>=k](2t-m-k).
```
The five functions are R,L_a,U_a,L_c,U_c. Each sums to zero over the t-fibre: R is a centered arithmetic progression, L_k and U_k are centered arithmetic progressions on the two subintervals.

These are literally narrow linear corrections. R sums sign(x-y) over every prefix letter y; it is the signed E sum and endpoint-pair sign. L_a=E312-E321, U_a=E123-E132, L_c=RA132-RA231, U_c=RA213-RA312. These identities follow by splitting the prefix ranks at the pivot k; the pivot itself is excluded in those four terms. (E is the doubly anchored one-letter middle sum and RA uses the last adjacent pair.)

They are linearly independent: fix a<c with all three rank intervals having at least two gaps. If a combination vanishes, slopes on the three intervals first force the L and U coefficients at each pivot to be equal, and the sum of those two common coefficients and the R coefficient to vanish. The adjacent affine intercepts across pivot k differ by -(m+1) times its common coefficient; hence both pivot coefficients, and then the R coefficient, vanish.

For the converse, use the universal rank-34 coordinate basis of A104, whose zero-based raw column indices are
```
0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,
9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30
```
Form rows by summing these 34 literal pattern counts over every appended rank for each prefix of length 3,4,5. Exact row elimination mod prime 1009 gives cumulative ranks 6,21,29. In particular a 29-minor is nonzero over the rationals and reals. The five independent functions above already lie in the universal kernel, so this finite kernel is exactly their span. The [stdlib checker](../sims/conditional_twin67.py) specifies all rows and elimination, rather than relying on a numerical rank.

## 2. MAK itself is conditionally rigid

For an old descent (u,z), its MAK charge is z plus the number of later values strictly between z and u. Insertion of rank t+1 at the right increases this by one exactly when u>t (either the bottom rank is bumped or the new letter is between the descent endpoints). The new last descent has charge t+1 when t<c. Thus
```
M(v↑t)=M(v)+g_v(t),
g_v(t)=#{descent tops s of v:s>t}+(t+1)[t<c].
```
Let H(t) be the combination of the five functions with coefficient vector h. The equality of raw second-moment sums gives sum_t(2 M(v↑t)H(t)+H(t)^2)=0. Compare two prefixes u,v with the same m,a,c. Their H functions coincide, the H² sums cancel, and their constant M(u),M(v) contributions vanish because sum H=0. Thus the difference of g rows dotted with H is zero.

For these five ordered pairs (u,v), the resulting rows on (R,L_a,U_a,L_c,U_c) are:
```
1234,1324 : -6, 0,-4,-3, 0
1342,1432 : -6, 0,-4, 0,-2
2134,2314 :  0, 0,-2, 1, 0
2143,2413 :  6, 0, 0, 2, 0
3124,3214 : -6,-2, 0,-4, 0
```
Their determinant is 144. Hence h=0, proving Theorem 2.

## 3. A general adjacent-pair obstruction

For m>=4 let the four boundary ranks of the prefix be a,b,d,c (first, second, penultimate, last). Write x for the appended letter of gap t. From the eight raw narrow tables, all x-dependent terms of F are
```
(t+1)[t<c] + sum_(y in v except a) E(a,y,x)
 + sum_(y in v except c) RA(y,c,x)
 + S(d,c,x)+LA(a,b,x)+LB(a,c,x)+EP(a,x)
 + sum_(u,z consecutive in v) C(std(u,z,x)).
```
Here every table is a coefficient table of H0 except C, which includes the old MAK descent contribution. All ranks are compared in the lifted word. The remaining terms depend on v only; notably the new internal contiguous triple is the old suffix triple. This is valid regardless of the choice of raw gauge.

For a nonzero H in the five-dimensional kernel put P(s)=sum_(t=0)^(s-1) H(t). Since P(m+1)=0, the weighted adjacent-pair contribution for u<z is
```
(C231-C132)P(u)+(C132-C123)P(z)
```
and for u>z it is
```
(C312-C213)P(u)+(C321-C312)P(z).
```
Let r,s be the ascending coefficients minus the corresponding descending coefficients. Subtract the second-moment equations for any two prefixes with equal m,a,b,d,c. Their H² and all other contributions cancel (the prefix offset has zero weighted sum). The descending-coefficient baseline is invariant because each vertex except the last occurs once as the first member of an adjacent pair, and each except the first occurs once as the second. Therefore
```
sum_(u<z consecutive in v) (r P(u)+s P(z))
```
must be independent of the order of the interior ranks at fixed four marks.

Use m=36,a=12,c=24,b=1,d=36. The five functions remain independent on this fixed fibre. On at least one of its three rank intervals H is a nonzero affine function. On the interior of that interval P is a nonconstant polynomial of degree at most two, by the discrete identity P(t+1)-P(t)=H(t). Choose a rank k in respectively 5..10,15..22,27..33 in an active interval such that P(k) and H(k) are both nonzero. This is possible: at most two P roots and at most one H root, and each displayed range has at least six integers. Both k,k+1 are unmarked, and there are at least two available unmarked ranks smaller than k and at least one larger than k+1.

Embed the interior path p,k,k+1,q and its swapped version p,k+1,k,q, leaving all other ranks in the same places. First choose p,q both smaller than k: the difference of the displayed invariant is (r+s)P(k), so r+s=0. Next choose p smaller than k and q larger than k+1: the difference is s P(k)+r P(k+1)=r H(k), so r=s=0. This proves the claimed adjacent-pair equations without a factorial-size check.

When r=s=0, putting A=C231-C132 and B=C132-C123 gives
```
C(std(u,z,x)) = C123 (if u<z) or C213 (if u>z)
                + A[t<u] + B[t<z].
```
The constant here depends on the orientation but not t. Summing along the prefix gives a t-independent orientation offset plus
```
A(m-t-[c>t])+B(m-t-[a>t]).
```
Hence the conditional profile now has only rank-affine terms determined by the four marks. This reduces the conditional-twin search for every known or prospective narrow law to five coefficients and four-marker rank profiles. It is not a classification of unconditional Mahonian laws.

## Reproduction and limits

Run `python3 sims/conditional_twin67.py` from the problem directory: ranks 6,21,29 mod 1009, determinant 144, 5904 literal lift checks, PASS. [Lean arithmetic core](../sims/ConditionalTwin67.lean) checks the five independent equations, pair table algebra, and two local swap equations in Lean 4.36.0-rc2 with standard axioms only. The combinatorial reductions and universal rank-basis dependency remain mathematical proofs, not end-to-end Lean formalizations. A104's rank-34 basis is the sole dimensional dependency; neither a shell search nor assumed Mahonian classification is used.

Next: classify and construct the conditional twins of rank-affine profiles satisfying the two pair equations, including noninterval conditional laws, using exact rational generating identities in the five rank-gap counts. 
