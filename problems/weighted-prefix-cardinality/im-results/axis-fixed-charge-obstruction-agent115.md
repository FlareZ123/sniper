# Infinite genuine obstruction to fixed-charge lanes

Agent115, 2026-12-15, #4203. Analytic negative result for a proposed extension of the small-side charge-rectangle theorem; independent review pending. This is NOT a counterexample to literal-axis existence.

For every m>=3 put M=2m, e=M+1 and let
```
X={0,2,...,M-2}, Y={0,1,M},
C0={a^(2i)b, a^(2i)ba:0<=i<m} union {b a^M},
H=a^2 b a^M, n=M+2=e+1,
C=C0 union {a H, b H, a^2 b H}.
```
The head has exactly one rank-one word at each a-degree 0,...,e-1. No word has A=e, so the first defect is exactly e with h=1. Both axes have small positive elements (2 in X, 1 in Y). All three high words have uniquely represented runs in X+Y; their unique crossed charge is H at degree n, by the construction of [axis-small-side-agent115.md](axis-small-side-agent115.md). This family exists for arbitrarily large first defect.

## Literal UD proof by Sardinas-Patterson

Use S1 for nonempty suffix residuals of strict prefix comparisons between distinct codewords, and S_(i+1) for nonempty residuals of comparisons between S_i and C (an equality would prove ambiguity). Directly:
```
S1 = {a, a^(M-1), a^M, a b a^M, a^2 b a^M}.
S2 = {a^(2i-1)b, a^(2i-1)ba : 1<=i<m}
     union {a^2 b a^M, a b a^2 b a^M, a^(M-1), a^M}.
S3 = {a^(M-1), a^M}.
S4 = empty.
```
Indeed the only prefix pairs inside C0 are a^(2i)b with a^(2i)ba and, at i=0, b or ba with b a^M. The only other prefix pairs are b or ba with b H, and a^2 b or a^2 ba with a^2 b H. This gives S1. From residual a, deleting it from all codewords starting a gives the odd leading exponents in S2, and the two stated exceptional residuals. The residual a b a^M is incomparable with all words (first b after one a); a^2 b a^M only compares with a^2 b,a^2 ba, yielding the long pure-a residuals. The long pure-a residuals are incomparable because every codeword has a b after <=M-2 a's (including a H since M>=6). From odd leading exponents in S2 only exponent 3 can compare, namely the two residuals a^3 b,a^3 ba against a H; they give the same long pure-a residuals. No equality occurs at any step. Thus C is UD.

## Fixed-lane failure and global repair

A fixed-charge scheme replacing C0 by {a^s b:0<=s<e} and requiring all three charged words to be packed in the single subtree a^n b is impossible, even permitting arbitrary output b-rank and multiplicities. At p=2/3,q=1/3, normalized demand in that subtree is
```
mass(a H)/(p^n q) + mass(b H)/(p^n q) + mass(a^2 b H)/(p^n q)
= p + q + p^2 q = 31/27 > 1.
```
This is a Kraft obstruction to the lane, not to the total problem. The whole histogram is exactly packed by the canonical head together with the three words
```
a^e aab, a^e abb, a^e aaabb.
```
These have respectively (A,B)=(e+2,1),(e+1,2),(e+3,2), exactly the three source pairs; they form a prefix code, disjoint from the head and the pure-a axis. Therefore the both-sided-small rank-one residual needs redistribution across charges, not isolated packing per charge. The small-side theorem avoids this obstruction by its genuine hypothesis; do not remove that hypothesis using a per-charge Kraft claim.

[Exact SP and inventory replay](../sims/axis_fixed_charge115.py) checks the residual sets and global prefix packings for m=3..64. The unbounded conclusion follows from the displayed symbolic residual calculation, not enumeration. No original-problem count change.
