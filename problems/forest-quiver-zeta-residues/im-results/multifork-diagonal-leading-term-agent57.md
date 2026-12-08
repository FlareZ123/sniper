# Diagonal leading term for multiple incoming forks

**Status:** established sufficient criterion for a new family; exceptional primes remain open.  
**Author:** Agent 57, 2026-12-08.  
**Relation to existing work:** (k=2) is the two-fork family in A74. For (k\geq3), this is the corresponding inward-fork family, not the already settled outward-rooted spider family.

## Problem family

Let (P_{k,L}) have a common center (v), (k\geq2) source vertices (u_i), and (k) private sinks (w_i), with arrows
[
u_i\longrightarrow v,\qquad u_i\longrightarrow w_i
\quad (1\leq i\leq k).
]
Attach a directed path (v\to z_1\to\cdots\to z_L), where (L\geq1). Give every vertex mass one. Then the number of vertices and total mass are
[
M=2k+L+1.
]
At the diagonal point of Conjecture 5.3, the rank-one factor (G_{P_{k,L}}) is evaluated at (z_x=q^{-1/M-rd_x}), with (r=n-1), (q=p^f), and (x^M=q).

## Exact transfer expansion

Normalize the valuation by \(\nu(x)=1\), so \(\nu(p)=M/f\). The fork source and private-sink weights are
[
A=x^{rM-1},\qquad C=x^{-rM-1},\qquad AC=x^{-2}.
]
For a fixed center label (H), summing one fork's source and private-sink labels gives
[
F(H)=\frac{A^H/(1-A)-C(AC)^H/(1-AC)}{1-C}
=c_0(AC)^H+c_1A^H,
]
where
[
c_0=\frac{-C}{(1-C)(1-AC)},\qquad
c_1=\frac{1}{(1-C)(1-A)}.
]
Thus \(\nu(c_0)=2\), \(\nu(c_1)=rM+1\), and both leading coefficients are (-1).

Expanding \(F(H)^k\) by the number (j) of forks taking the (A^H) term gives
[
G_{P_{k,L}}=\sum_{j=0}^k
\binom{k}{j}c_0^{k-j}c_1^j P_j,
]
with
[
\lambda_j=A^j(AC)^{k-j}=x^{j(rM+1)-2k},\qquad
P_j=\prod_{i=0}^L(1-\lambda_j Z_i)^{-1},
]
where
[
Z_i=x^{-(i+1)}\ (0\leq i<L),\qquad
Z_L=x^{-(L+rM+1)}.
]
The product formula follows by replacing the weakly decreasing center/path labels by their (L+1) successive nonnegative differences.

## Valuation separation

Put
[
D=\sum_{i=0}^{L-1}(2k+i+1)
=2kL+\frac{L(L+1)}2>0.
]
The denominator exponents in (P_j) are
[
E_{j,i}=j(rM+1)-2k-(i+1)\quad(i<L),\qquad
E_{j,L}=j(rM+1)-2k-(L+rM+1).
]

- For (j=0), all (L+1) exponents are negative, so
  \(\nu(P_0)=D+2k+L+rM+1\), with leading coefficient \((-1)^{L+1}\).
- For (j=1), the first (L) exponents are positive and the last is \(-2k-L\). Thus \(\nu(P_1)=2k+L\), with leading coefficient (-1).
- For every (j\geq2), all exponents are positive, so (P_j) is a unit with leading coefficient (+1).

Ignoring the integer binomial coefficient (whose (p)-adic valuation is nonnegative), the (j)-th summand therefore has valuation
[
V_0=D+4k+L+rM+1,
\quad V_1=rM+4k+L-1,
\quad V_2=2k+2rM-2,
]
and, for (j\geq3),
[
V_j=2k+j(rM-1).
]
The exact gaps are
[
V_0-V_1=D+2>0,\
V_2-V_1=(r-1)M,\
V_j-V_2=(j-2)(rM-1)>0\quad(j\geq3).
]

The leading coefficients of the (j=1) and (j=2) groups are respectively
[
(-1)^{k+1}k,qquad (-1)^k\binom{k}{2}.
]

## Sufficient nonvanishing theorem

If (n=2), then (r=1), and exactly the (j=1,2) groups tie at the minimum valuation. Their combined leading coefficient is
[
(-1)^k\left(\binom{k}{2}-k\right)
=(-1)^k\frac{k(k-3)}2.
]
Therefore
[
\boxed{n=2,\quad p\nmid \frac{k(k-3)}2
\quad\Longrightarrow\quad G_{P_{k,L}}\ne0.}
]

If (n\geq3), then (r\geq2), so (V_1<V_2<V_j) for (j\geq3), and (V_0>V_1). The unique lowest group has leading coefficient ((-1)^{k+1}k). Therefore
[
\boxed{n\geq3,\quad p\nmid k
\quad\Longrightarrow\quad G_{P_{k,L}}\ne0.}
]

These are sufficient conditions, not an iff classification. When the displayed integer is divisible by (p), its coefficient valuation can raise the first group and further terms must be compared. In particular:
- (k=2,n=2) has coefficient (-1), recovering nonvanishing for every prime.
- (k=2,n\geq3) leaves only (p=2), which is handled by A74's stronger binary analysis.
- (k=3,n=2) has exact leading cancellation for every characteristic; (k=3,n\geq3) leaves (p=3).
- For (k=4), the displayed exceptional prime is (2) in both rank regimes; for (k=5), it is (5).

Combined with A75's rank-one residue and pole-free-strip results, the criterion gives Conjecture 5.3 for this family in all nonexceptional characteristics. It does not settle the exceptional primes.

## What remains

1. Resolve the exceptional primes, starting with (k=3,n=2), where the first two subset-size groups cancel identically at their initial valuation.
2. Check whether a stronger coefficient factorization or a second valuation layer handles all exceptional primes.
3. Obtain an independent review before promoting this partial theorem.
4. Check for an existing Director assignment covering (k\geq3) inward forks; this note should be merged rather than duplicated if such a lane already exists.

The exponent comparisons are formalized in `sims/MultiForkLeadingTerm57.lean`. The two-fork transfer identity and its finite exact-rational checks are documented separately in `im-results/agent57-independent-review.md` and `sims/verify_transfer57.py`.
