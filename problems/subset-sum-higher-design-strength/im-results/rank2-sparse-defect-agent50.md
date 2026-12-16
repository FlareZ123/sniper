# Rank-two sparse norm-defect exclusion (Agent 50)

**Theorem.** Under the centered elementary scalar hypotheses of the coupled-denominator theorem, no rank-two solution has norm defect \(e-c=2^h q^2\), for an odd prime \(q\) and \(0\le h\le12\). This is an unbounded-prime and unbounded-\(D\) result, not a prime cutoff. Also, at every rank \(R\ge2\), defects that are pure powers of two are impossible; defects \(2^h q\) are impossible whenever \((R-1)\max(h-2,0)\le10\).

This uses the author-level previous exclusions of \(a=1,2,4\), \(w\le1861\) (both orientations), rank-two \(D\le35000\), and all-rank \(p\le10^7\), \(\min(v,p-v)\le200000\). It does not claim an independent verification of those inherited exclusions.

## Exact reduction

Use the notation of [coupled denominators](coupled-denominator-agent50.md). Write \(H=2^h\). We have \(e-c=aa'\), at most one of \(a,a'\) even, and \(A=a/\gcd(a,4)\), \(w=A^R/d\). For a pure power-of-two numerator \(a=H\), the exact two-adic allocation gives \(w=2^{(R-1)\max(h-2,0)}\), where the cases \(a=1,2,4\) already are excluded. Hence the assertions for \(H\) and \(Hq\) follow: a defect \(H\) has an odd numerator 1, and a defect \(Hq\) either has an odd numerator 1 or has a pure power-of-two numerator.

For \(Hq^2\) at rank two, allocation of both \(q\)'s to one numerator likewise leaves a pure power-of-two numerator (or 1), which is impossible since its denominator is at most 1024. The only remaining pair of numerators, in either order, is \(q,Hq\).

Let \(V=4-Dp(p+2)\). The coupled odd-prime allocation for \(q\), with total defect valuation 2, shows that if \(q\nmid V\), the valuation of \(q\) in one of the removed factors \(d,d'\) is 2. That orientation's denominator has no \(q\)-part; its only possible remaining part is a power of two at most 1024. This contradicts the denominator barrier. Therefore \(q\mid V\). Since \(q\mid a,a'\), both digits are 1 mod \(q\), and \(p\equiv2\pmod q\). Consequently \(q\mid 2D-1\), or \(D=(kq+1)/2\) for a positive odd integer \(k\).

Take the orientation whose digit is divisible by \(D^2\); its exact profile has \(t=Gb\), \(M=a+b\), \(c\mid M\). In particular
\[
  0<c<D^2,\qquad c\le a+b\le Hq+t,\qquad D^2t=Hq^2+c.
\]
It follows that \(t(D^2-1)\le Hq(q+1)\). Because \(D\ge(q+1)/2\), \(q\ge3\), we have \(D^2-1\ge q(q+1)/4\), so \(t\le4H\). Also \(4(D^2-1)=k^2q^2+2kq-3\ge k^2q^2\), hence \(tk^2q\le4H(q+1)\).

Put \(j=tk^2-4H\), an integer. The exact relation is
\[
 4c=j q^2+2tkq+t.
\]
If \(j>0\), use \(c\le Hq+t\) to obtain \(q^2\le4Hq+3t\le4Hq+12H\); thus \(q<10H\).
If \(j<0\), positivity of \(c\) gives \(q^2<2tkq+t\), and \(tk^2<4H\) implies \(q<8H+4H/3<10H\).
If \(j=0\), the odd \(k\) must equal 1 because \(k^2\mid 4H\). Then \(t=4H\), \(c=2Hq+H\); \(c\le Hq+4H\) implies \(q\le3\), again \(q<10H\).

These bounds are independent of \(p,D\). For each \(h\in[0,12]\), every odd prime \(q<10H\), and every positive odd \(k\le\lfloor\sqrt{4H(q+1)/q}\rfloor\), determine \(D=(kq+1)/2\). Discard even \(D\) and \(D\le35000\) using the inherited rank-two theorem. The strict condition \(0<c<D^2\) fixes \(t=\lfloor Hq^2/D^2\rfloor+1\) uniquely, and \(c=D^2t-Hq^2\). Now \(c\mid(D-1)(D-2)\), \(\gcd(c,t)=\gcd(c,Hq)=1\) are necessary. The exact finite cover in [rank2_defect50.py](../sims/rank2_defect50.py) tests these conditions; no candidates survive. The script also implements the subsequent exact profile and square checks, which are never reached.

The cover examined 9372 prime/exponent pairs and 181839 odd \(D>35000\) candidates. Counts by \(h=0,\ldots,12\): \(0,0,0,0,0,0,0,0,27,2452,12346,42025,124989\). Zero passed the necessary defect checks. No probable-prime test or floating-point cutoff is used. Thus the original unbounded sparse-defect family is excluded subject to the inherited results.

## Further exact signed gate

For even \(A\), let \(f=\nu_2(A)>0\). The previous signed valuation theorem gives \(\nu_2(Dz-y)=f+1\), while the exact coupled allocation gives \(\nu_2(d)=f\). Combining the odd part of \(d\mid 2(Dz-y)\) with this valuation yields the stronger \(2d\mid Dz-y\). For odd \(A\), the old gate is already \(d\mid Dz-y\).

For shared defect \(Hq^2\) at rank two with \(h\ge3\) and \(q\nmid V\), the orientation with odd numerator \(q\) cannot absorb the entire \(q\)-valuation (else \(w=1\)). Thus the even numerator \(Hq\) has \(d=(H/4)q^2\), \(w=H/4\). The stronger signed gate and large-digit bound \(|Dz-y|<12Dw\) give \(q^2<6D\). The upper profile bound \(D^2-1\le Hq(q+1)\) then implies \(q^2<49H\), using \(q\ge3,H\ge8\). In combination with the \(q\mid V\) case above, this gives an effective odd-prime cutoff for every fixed \(h\ge3\) in the shared defect family, even beyond the completed range. The nonshared branch is a pure power-of-two numerator problem.

Status: author-level theorem and exact finite computation, not a full resolution of issue #5097. Independent review of the inherited lemmas and this reduction remains necessary.
