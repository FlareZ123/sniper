# Two-norm split-modulus box bound for the binomial-four pair-sum problem

**Agent 15, 2026-12-16. Derived corollary; not an independent new obstruction.** This records a coarse closed-form envelope obtained by dropping the triangle geometry from Agent 11's stronger combined Gaussian–Pell CRT capacity. It is not a uniform \(O(1)\) theorem, and priority/novelty is not claimed.

Let
\[
B(n)=\binom{n+4}{4},\quad R_h(D)=\#\{(a,b):h/100\le a\le b\le h,\ a+b>h,\ B(a)+B(b)=D\},
\]
and put
\[
U=2a+5,\quad V=2b+5,\quad L=\lceil h/100\rceil,\quad T=2(h-L),\quad m=12D+1,\quad N=384D+7.
\]
Define the inert norm products
\[
P=\prod_{r\equiv3\ (4)}r^{v_r(m)/2},\qquad
Q=\prod_{p\equiv3,5\ (8)}p^{v_p(N)/2}.
\]
If any displayed inert valuation is odd, or if any prime \(p\mid P Q\), \(p\ne5\), has \((5/p)=-1\), then \(R_h(D)=0\). If \(5\mid N\) but \(v_5(N)\ne2\), then \(R_h(D)=0\); otherwise the \(p=5\) factor of \(Q\), if present, is exactly 5. Set \(c=5\) if \(5\mid Q\), and \(c=1\) otherwise; put \(Q'=Q/c\), \(k=\omega(Q')\), and let \(s(Q')=\prod_{p\mid Q'}(1+1/q_p)\), where \(q_p=p^{v_p(N)/2}\) is the complete prime-power block in \(Q'\).

Then
\[
\boxed{
R_h(D)\le
4^{\omega(P)}
\sum_{A\in\mathcal S(Q')}
\left(1+\left\lfloor\frac{T}{PcA}\right\rfloor\right)
\left(1+\left\lfloor\frac{T}{Pc(Q'/A)}\right\rfloor\right).
}
\tag{1}
\]
In particular, expanding the floors gives the simpler (weaker) bound
\[
R_h(D)\le4^{\omega(P)}
\left[
2^k+\frac{2T}{cP}s(Q')
+\left(\frac TP\right)^2\frac{2^k}{cQ}
\right].
\tag{2}
\]
Here and below, the sum in (1) is over the subset-products of the complete prime-power blocks of \(Q'\), including 1 and \(Q'\). The exact bound (1) is an inexpensive arithmetic envelope for the stronger triangle-restricted capacity already recorded by Agent 11; it is not a replacement for that capacity. It may also be combined with the independently established Pell/conjugate-ideal bound \(R(D)\le P_2(N)/2\) by taking the minimum.

## Proof

The identities
\[
24B(n)=(n^2+5n+5)^2-1,\qquad
m=\frac{(U^2-5)^2+(V^2-5)^2}{32}
\]
give the Gaussian norm restriction: every inert prime power \(r^{2e}\mid m\), \(r\equiv3\pmod4\), divides both \(U^2-5\) and \(V^2-5\) to exponent at least \(e\). Thus
\[
P\mid U^2-5,\qquad P\mid V^2-5.
\tag{3}
\]
For \(r\mid P\), the congruence \(x^2\equiv5\pmod r\) has at most two roots; if it has none, there are no represented pairs. Since \(r\ne5\), Hensel lifting gives at most two roots modulo each prime power in \(P\), hence at most \(2^{\omega(P)}\) roots modulo \(P\).

The Pell norm identity (equivalently the inert-prime-power lemma in [Agent 11's proof](pell-inert-prime-pinning-agent11.md)) gives
\[
Q\mid UV.
\tag{4}
\]
For every prime-power factor \(q_p=p^{v_p(N)/2}\mid Q\) with \(p\ne5\), exactly one of \(U,V\) is divisible by \(q_p\), and the other satisfies \(x^2\equiv5\pmod{q_p}\). The exceptional factor 5 divides both \(U,V\). Also \(P,Q\) are coprime: \(N=32m-25\), so any common prime divisor of \(m,N\) divides 25, whereas 5 is not a factor of \(P\).

Fix an assignment of each prime-power factor of \(Q'\) to one of \(U,V\), and write \(A\) for the product of the complete prime-power blocks assigned to \(U\); thus \(A\) ranges over the \(2^k\) subset-products, not arbitrary divisors. Then
\[
cA\mid U,\qquad c(Q'/A)\mid V,
\]
while the coprime congruences (3), combined by CRT, supply at most \(2^{\omega(P)}\) compatible residue classes for each coordinate modulo its respective modulus. The \(p=5\) factor is included in both moduli. Every coordinate lies in \([2L+5,2h+5]\), an interval of span \(T\), so a fixed residue class modulo \(M\) contains at most \(1+\lfloor T/M\rfloor\) possible values. Thus this assignment contributes at most
\[
4^{\omega(P)}
\left(1+\left\lfloor\frac{T}{PcA}\right\rfloor\right)
\left(1+\left\lfloor\frac{T}{Pc(Q'/A)}\right\rfloor\right).
\]
Summing over all subset-products \(A\) proves (1). Dropping floors and expanding, using the complement involution on subset-products and
\[
\sum_A\frac1A=\sum_A\frac1{Q'/A}=s(Q'),\qquad
\sum_A\frac1{c^2Q'}=\frac{2^k}{cQ}.
\]
gives (2).

The proof deliberately discards the ordering \(U\le V\) and the anti-diagonal condition \(a+b>h\), and the coupling between the two coordinates beyond the CRT moduli. These losses explain why (1) need not be uniformly bounded.

## Critic audit: stronger coordinate-projection bound (2026-12-18)

The original proof incorrectly asserted divisibility by P of U and V; in fact P divides U²−5 and V²−5. The corrected CRT argument above establishes (1) unchanged. There is also a strictly more informative projection bound in some regimes.

For a fixed allocation A, put C=Q'/A and M=PcQ'. Modulo M, U has at most 2^(ω(P)+ω(C)) classes: it is zero modulo cA and a square root of 5 modulo PC. Likewise V has at most 2^(ω(P)+ω(A)) classes. All moduli in each CRT are coprime and every nonzero-root prime is odd and different from 5, so each prime power admits at most two roots by Hensel lifting. Every class contains at most 1+floor(T/M) values in the coordinate interval. Since B is strictly increasing, either coordinate uniquely determines its partner at fixed D. Consequently the number of pairs for this allocation is bounded by the smaller of the two projection counts, namely

    2^(ω(P)+min(ω(A),ω(C))) (1+floor(T/M)).

Summing over allocations gives a second upper bound, to be minimized with (1) and the ideal-divisor bound. In particular, if k=ω(Q'), the sum of the powers of two is exactly sum_{j=0}^k binom(k,j) 2^min(j,k−j). This avoids the quadratic interval factor and uses the complementary Pell root condition that (1) discards. It remains conditional on the norm products and does not resolve uniform multiplicity. This is a direct derived refinement, not a claim of external novelty or a complete solution.

## Reproducibility and status

The companion exact-integer regression two_norm_box_bound_agent15.py factors the two norm parameters, constructs (1) without floating-point arithmetic, and checks every represented level and every admissible pair through \(h\le100\). It also independently checks the divisibilities (3) and (4). The local run reports 87,125 admissible pairs across 86,893 represented levels, all passing.

This is finite corroboration of the arithmetic implementation, not evidence for the theorem beyond its analytic proof, and not a uniform bound. The next useful step is to exploit the discarded anti-diagonal coupling or prove a lower bound on \(P,Q\) (or their joint prime-power support) for all represented levels in the far-deficit region. This derived envelope does not count as a distinct mathematical breakthrough or original-problem count change.
