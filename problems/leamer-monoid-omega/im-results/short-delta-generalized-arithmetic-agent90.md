# Short Delta certificate and generalized arithmetic Leamer monoids (Agent 90)

**Status:** new author-level companion results to the independently verified Problems 5.1, 5.3, 5.4/K. Not a new original count. Question 5.2 remains open in general. The matching-step theorem below is a closed-form contribution to Problem 5.5, whose full wording allows arbitrary gap steps. The arbitrary-step Apéry construction at the end also addresses Problems 5.5 and 5.6 computationally.

## 1. A smaller exact maximum-Delta rectangle, not a full-Delta rectangle

Write S for the positive-height Leamer monoid with identity, \(\mu=\max_z\min L(z)\), and let \(M_x,M_n\) be the maxima of the singleton/ray bases in [the verified finite atom decomposition](finite-delta-catenary-agent90.md). Put \(K=\mu+1\).

If \(d=\max\Delta(S)\) occurs between lengths \(r,r+d\) with \(r+d>K\), select \(K\) atoms from the longer factorization. Their sum has a length at most \(\mu\). Choose its largest length strictly below \(K\), say \(t\). If \(K-t<d\), replacing the selected subfactorization gives a forbidden intermediate length of the original element. Thus \(K-t\ge d\); maximality forces equality. This is the maximum-gap specialization of Haarmann et al., Lemma 3.9 (not claimed as novel).

For a type count vector of length at most \(K\), each coordinate is either its fixed base sum or that base sum plus an arbitrary nonnegative slack. Consequently all lengths at most \(K\) are preserved by independently capping the coordinates at \(KM_x+1,KM_n+1\). Therefore the maximum of the successive gaps in the truncated length sets over that rectangle equals the actual maximum Delta. This provides a compact finite exact calculation of the maximum using only integer bitset DP. If its observed gaps already fill the interval from 1 to the maximum, that certifies the complete Delta set. Otherwise, invoke the verified Presburger algorithm for the missing possibilities. One must not assume the truncated computation captures every smaller gap.

**Exact warning example.** For \(\Gamma=\langle19,26,28,30,36\rangle\), step \(s=17\), we have \(F=89,H=2,m=19,\mu=4,M_x=91,M_n=4\). The short rectangle is \(456\times21\), with lengths at most 5. Its gap set is precisely \(\{1,3\}\), with witnesses \(L(66,3)=\{2,3\}\), \(L(95,5)=\{2,5\}\). However \(L(114,6)=\{2,3,4,6\}\), so gap 2 occurs. The exact global Delta set is \(\{1,2,3\}\), not a counterexample to Question 5.2. In particular no gap-2 witness has upper length at most \(\mu+1\): such a witness would be preserved by the type-coordinate caps. This refutes the stronger short-length-witness hypothesis, not intervality. The bitset algorithm below reproduces these statements. The finite nontrivial atom set is empty; vertical ray bases are (28,2),(30,2),(45,2),(54,2),(57,4),(62,2),(71,2),(74,3),(78,2),(80,2),(91,2).

## 2. Matching-step generalized arithmetic theorem

Let
\[
 \Gamma=\langle a,ah+d,\ldots,ah+kd\rangle,\qquad
 a\ge2,\ h,d\ge1,\ 1\le k<a,\ \gcd(a,d)=1,
\]
and take the Leamer step to be \(d\), which is a gap: any non-\(a\) generator exceeds \(d\), and \(a\nmid d\). Larger \(k\) can be reduced to \(a-1\) since any index \(i\ge a\) represents a redundant generator by subtracting multiples of \(a\) from its index. Write each horizontal coordinate uniquely as \(x=aq+dr\), \(0\le r<a\), \(q\in\mathbb Z\). Let \(B=\lceil(a-1)/k\rceil=\lfloor(a-2)/k\rfloor+1\).

**Theorem.** The following formulas hold.
* \(\Gamma\)-membership: \(x\in\Gamma\iff q\ge h\lceil r/k\rceil\).
* Infinite columns are exactly \(q\ge hB\). For \(q<hB\), the positive heights are exactly \(1\le n\le k\lfloor q/h\rfloor-r\) (an empty range is no column).
* Every height-one element is atomic. If \(B\ge2\), the finite-column nontrivial atoms are exactly \(h\le q<2h,\ 2\le n\le k-r\). The infinite-column nontrivial atoms are exactly \(hB\le q<h(B+1),\ n\ge\max(2,kB-r+1)\).
* If \(B=1\), all columns are infinite; the nontrivial atoms are exactly \(h\le q<2h,\ n\ge2\).
* \(\mu=B+1\), and
\[
 \Delta(S)=\{1,\ldots,M\},\qquad
 M=\begin{cases}
 B,&k=1\text{ or }d>B(h-1),\\
 \max(1,B-1),&\text{otherwise}.
 \end{cases}
\]
* The catenary degree is \(B+2\) if \(M=B\). In the remaining regime \(B\ge2,k\ge2,d\le B(h-1)\) the proved general bounds give \(B+1\le c(S)\le B+2\); the exact finite algorithm resolves each instance. No unproved closed-form catenary claim in that regime is made here.

For \(h=1\) the established arithmetic formulas of Haarmann et al., Theorem 4.3/4.5 and Corollary 4.6, are recovered. For \(h>1\) the drop in maximum Delta is real and is not captured by simply replacing the first generator with \(ah\).

### Membership and atom proof

A representation by non-\(a\) generators uses a sum \(I=r+at\) of indices in \([1,k]\), \(t\ge0\), requiring at least \(\lceil I/k\rceil\) such terms, and hence \(q\ge h\lceil r/k\rceil\). Conversely distribute \(r\) among \(\lceil r/k\rceil\) such indices and use \(a\)'s for the remaining \(q\). The case \(r=0\) uses only \(a\)'s. Moving by \(d\) increments \(r\) until wraparound; at a wrap \(q\) increases by \(d\). Before the first wrap the largest membership requirement is \(hB\). If \(q\ge hB\) all future requirements hold. Otherwise the first missing residue occurs at \(k\lfloor q/h\rfloor+1<a\), unless the initial residue is already missing. This gives the column formula. All nonzero elements have \(q\ge h\).

For a split, canonical quotients add with a nonnegative carry contribution \(d\lfloor(r_1+r_2)/a\rfloor\). Thus in the finite block \(h\le q<2h\) no split is possible. In a higher finite block \(t=\lfloor q/h\rfloor\ge2\), if the top height \(kt-r\ge2\), split it using quotients \(h,q-h\), and distribute \(r\) between residues \(r_1\le k-1,r_2\le k(t-1)-1\); the sum of these capacities is \(kt-2\ge r\). Heights \(k-r_1,k(t-1)-r_2\) are positive. Lower heights down to 2 are obtained by lowering the summand heights. This proves the finite atom assertion.

In the first infinite block \(hB\le q<h(B+1)\), both summands in a split must be finite if \(B\ge2\), since an infinite summand requires quotient at least \(hB\) and the other at least \(h\). Their total heights are at most \(kB-r\), using \(\lfloor q_1/h\rfloor+\lfloor q_2/h\rfloor\le B\) and \(r_1+r_2\ge r\). If \(kB-r\ge2\), attain the bound by the noncarry split \(h,q-h\) and residue capacities \(k-1,k(B-1)-1\) exactly as above. For \(q\ge h(B+1)\), subtract the height-one element with quotient \(h\), residue 0, leaving an infinite column, so all heights at least 2 are reducible. If \(B=1\), the first block cannot split at all and later blocks split by the same subtraction.

### Maximum minimum length

If \(B=1\), every reducible element has quotient at least \(2h\), hence length 2, and reducible elements exist. Thus \(\mu=2\). Assume \(B\ge2\). Any factorization of length at least \(B+2\) has \(q\ge h(B+2)\), \(n\ge B+2\). If \(n+r\ge kB+2\), it has the length-two factorization given by the vertical atom of quotient \(hB\), residue \(r\), height \(n-1\), plus the trivial atom of quotient \(q-hB\), residue zero. If \(n+r\le kB+1\), distribute \(r,n-1\) among \(B\) finite block atoms of quotient \(h\), each with nonnegative residue and positive height summing to at most \(k\); this allocation is possible because \(n-1\ge B\), \(r+n-1\le kB\). Add the trivial atom of quotient \(q-hB\), residue zero. Length is \(B+1\). Therefore \(\mu\le B+1\).

The target \((q,r,n)=(h(B+1),0,kB+1)\) has length \(B+1\) (B finite top atoms and a trivial). Any nonvertical factorization of length at most B has height at most \(kB\). Any factorization containing a vertical and another atom must use exactly two terms: the quotient budget permits only one other, with no carry and both residues zero. Its required height is at least \(kB+2\), impossible. The target itself is not atomic by the column formulas. Hence \(\mu=B+1\).

### Upper bound and exceptional drop

For \(B=1\), the verified general bound \(1\le\max\Delta\le\mu-1\) gives the result. For \(B\ge2\), the same bound gives \(M\le B\). Suppose \(k\ge2\) and \(d\le B(h-1)\). If gap \(B\) occurred, Section 1 implies a witness with lengths 2 and \(B+2\), no intermediate lengths. Its quotient and height satisfy \(q\ge h(B+2),n\ge B+2\). If \(n+r\le kB+1\), the preceding construction gives length \(B+1\). If \(n+r\ge kB+3\), take a vertical atom with quotient \(hB\), residue \(r\), height \(n-2\), and two trivial residue-zero atoms, of quotients \(h,q-h(B+1)\). This gives length 3.

It remains \(n+r=kB+2\). Write \(Q=(2h-1)(B+1)\).
* If \(q\le Q\), use \(B+1\) finite block atoms: their quotient sum can be any integer in \([h(B+1),Q]\), independently distribute residues and positive heights summing to \(r,n\) because \(n+r\le k(B+1)\).
* If \(q>Q,r\ge1\), use \(B\) finite block atoms of quotient \(h\) with total residue \(r-1\), total height \(n-1\), and a trivial atom of residue 1, quotient \(q-hB\ge2h\).
* If \(q>Q,r=0\), we have \(q\ge h(B+2)+B(h-1)\ge h(B+2)+d\). Use a vertical atom of quotient \(hB\), residue \(a-1\), height \(kB\), and two trivial atoms with respective residues 1 and 0, quotients \(h\) and \(q-d-h(B+1)\ge h\). The residues sum to \(a\), so the canonical quotient increases by \(d\), producing the desired target and length 3. Residue-1 trivial is allowed since \(k\ge2\).

All cases contradict the assumed gap. Thus \(M\le B-1\) in the exceptional regime.

### Witnesses for every allowed gap

Suppose \(B\ge2,k\ge2\). Fix \(q_*=h(B+2)+d-1\). For \(1\le\beta\le B\), consider \((q_*,0,k\beta+2)\). A length \(\beta+2\) factorization uses \(\beta\) finite top atoms of quotient \(h\), residue zero, height \(k\), and two trivial residue-zero atoms with quotient sum \(q_*-h\beta\ge2h\). A length-two factorization uses a vertical atom of quotient \(hB\), residue \(a-1\), height \(k\beta+1\), plus a trivial atom of quotient \(2h-1\), residue 1; the single carry gives \(q_*\). The vertical threshold is at most \(k\), since \(k(B-1)<a-1\), so this is allowed.

No vertical factorization of length at least 3 exists: a carry would require quotient at least \(h(B+2)+d>q_*\), whereas without carry all residues are zero and the height would be at least \(kB+3\). A nonvertical factorization with at most \(\beta\) terms has height at most \(k\beta\). One of length \(\beta+1\) cannot contain an ordinary height-one atom because the remaining \(\beta\) terms have height at most \(k\). Hence such a factorization consists entirely of finite block atoms. Their residue sum is at most \(k(\beta+1)-(k\beta+2)=k-2<a\), so it must be zero. Their quotient sum is at most \((2h-1)(\beta+1)\). Conversely, if \(q_*\le (2h-1)(\beta+1)\), distribute the quotients in \([h,2h-1]\) and the heights in \([1,k]\) to attain it. Thus the witnessed gap immediately above 2 is
\[
g_\beta=\begin{cases}\beta,&q_*>(2h-1)(\beta+1),\\
\beta-1,&q_*\le(2h-1)(\beta+1).\end{cases}
\]
Here \(g_1=1\), and the sequence increases by 0 or 1 at each step. Its last value is \(B\) exactly when \(d>B(h-1)\), because \(q_*-(2h-1)(B+1)=d-B(h-1)\). It attains every integer from 1 to that last value.

For \(k=1,B=a-1\ge2\), all nonvertical atoms have height 1. For each \(1\le\beta\le B\), take the target with quotient \(q_*\), residue \(r=B-\beta\), height \(\beta+2\). Its long factorization consists of \(\beta+1\) trivial atoms with quotient \(h\), residue zero and one trivial with quotient \(q_*-h(\beta+1)\ge h(r+1)\), residue \(r\). Its short factorization uses the vertical atom of quotient \(hB\), residue \(r\), height \(\beta+1=B-r+1\), and a trivial residue-zero atom of quotient \(q_*-hB\). Any factorization of at least 3 terms containing a vertical cannot carry, since this would force quotient at least \(h(B+2)+d\); its vertical residue is then at most \(r\), so its height is at least \(\beta+1\), and the total height at least \(\beta+3\), impossible. Without verticals the only possible length is \(\beta+2\). This witnesses gap \(\beta\). Finally, the catenary claims follow from \(M+2\le c(S)\le\mu+1=B+2\).

## 3. Arbitrary-step Apéry boxes (all numerical monoids)

This removes conductor-sized atom tables when the numerical multiplicity is small. Let \(a\) be the multiplicity of any numerical monoid \(\Gamma\), \(w_r\) its Apéry representative for \(0\le r<a\), \(Q_r=(w_r-r)/a\). Write a positive gap \(s=au+v\), \(0<v<a\), and \(L=a/\gcd(a,v)\). Write starts as \(x=aq+r\). Define the threshold
\[
 T_r(n)=\max_{0\le i\le\min(n,L-1)}
 \left[Q_{(r+iv)\bmod a}-iu-\left\lfloor(r+iv)/a\right\rfloor\right].
\]
Then \((x,n)\in S\) for \(n\ge1\) exactly when \(q\ge T_r(n)\). Indeed the individual membership inequalities are precisely these inequalities for \(0\le i\le n\). After one full residue period \(L\) the subtracted quotient increases by \(s/\gcd(a,v)>0\), so later inequalities are weaker. The table stabilizes for \(n\ge L-1\), and any finite positive column has height at most \(L-2\).

For \(n\ge2\), define
\[
 R_r(n)=\min_{\substack{r_1+r_2\equiv r\pmod a\\0\le r_i<a,\ 1\le j<n}}
 [T_{r_1}(j)+T_{r_2}(n-j)+\lfloor(r_1+r_2)/a\rfloor].
\]
A positive-height element of height \(n\) is reducible exactly when \(q\ge R_r(n)\). Necessity is canonical carry; sufficiency allocates any additional quotient to one summand. Thus at height \(n\ge2\) the atoms are exactly the quotient interval \([T_r(n),R_r(n)-1]\). For \(n\ge N=\max(2,2L-3)\), one summand of any height split has height at least \(L-1\), where T is constant, and the other can be reduced to height 1 while the first absorbs the difference (remaining at least \(L-1\)). It suffices to minimize over the residue splits at heights \(1,n-1\). Consequently R is also constant for \(n\ge N\).

The entire atom set is therefore a union of at most \(aN\) disjoint boxes in quotient-height coordinates: height 1 rays, bounded quotient intervals at each fixed height \(2,\ldots,N-1\), and bounded quotient interval times height ray for \(n\ge N\). This is an \(O(a^2)\) type description regardless of conductor size. In count variables, a type of count \(c_i\) and quotient range \([l_i,u_i]\) contributes total quotient \(l_ic_i+t_i\), with \(0\le t_i\le (u_i-l_i)c_i\), or with unrestricted nonnegative \(t_i\) if the range is unbounded and \(c_i>0\). Height slack is analogous. In actual horizontal coordinates the base term is \((al_i+r_i)c_i\) and slack \(at_i\), avoiding a nonlinear carry. All constraints are Presburger. This gives a compressed exact length-membership relation for arbitrary gap steps, including the generalized arithmetic family with explicit Apéry values \(w_{dr\bmod a}=ah\lceil r/k\rceil+dr\), and interval-generated monoids (h=d=1). This is not a proof of intervality for arbitrary steps.

## Reproducibility and attribution

* [Source paper](https://arxiv.org/abs/1309.7477), v2, Section 5 Problems 5.1--5.6; Section 3 maximum-gap lemma and Section 4 ordinary arithmetic formulas credited. The broad Problems 5.5 and 5.6 allow arbitrary step. Extracted source text was inspected; PDF screenshot endpoint failed.
* [Short-rectangle implementation](../sims/delta_short_rectangle.py). Independent 138 exact small parameter comparisons of the matching-step theorem, including exceptional threshold, and witness-length checks, passed. All universal claims rely on the proofs, not on finite testing.
* Narayan, arXiv:2610.02495, computes Delta of the underlying generalized arithmetic **numerical monoid**, not of the Leamer monoid; it is a distinct invariant. Scoped search did not identify this matching-step Leamer formula in prior work, but independent review/priority assessment remains necessary.
