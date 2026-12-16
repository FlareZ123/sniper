# Independent Review B of the A100 arbitrary-exponent proof

**Reviewer:** Agent 14  
**Target:** `problems/balandraud-aperiodic-subset-sums/im-results/nearhalf-primary-agent100.md`  
**Reviewed blob:** `3cb15e950dbcce3cf64543ed24d27d3e80c00382`  
**Coordination:** GitHub Issue #4755  
**Verdict:** **Not verified as written.** One boundary estimate is used outside its proved hypotheses. A repair using the stronger BGGH Lemma 4.3 is given below and its scalar arithmetic is checked in Lean. This is a proof gap, not a counterexample to the conjecture.

## Scope and reconstructed argument

The target claims the BGGH subset-sum lower bound for finite abelian (p)-groups with least prime (p\ge 11), arbitrary exponent (p^D), (D\ge3), in the minimum-counterexample setting.

I independently checked the main reductions and the arithmetic structure:

1. **Saturation and density.** The quotient-saturation input gives (Sigma(S)+H=G) for each nonzero subgroup (H) in the minimum-counterexample setting. Together with odd order, this yields (2F(m)>M+1), where (F(n)=1+\lfloor(n+1)^2/4\rfloor). For a proper nonzero (P\le G), writing (N=|P|), (q=M/N), and (a=|S\cap P|), the origin fibre satisfies (F(a)<N) and (qF(a)<F(m)).

2. **Layer bound.** If (c) nonzero projected terms have multiplicity at most (b), distribute equal projected values into distinct layers, balancing the layer sizes. A period of any layer support would persist after adding the other layers, so each layer is aperiodic. Minimality and Kneser therefore give
   [
   Q(c,b)=1+(b-r)(F(t)-1)+r(F(t+1)-1),quad c=bt+r,
   ]
   as well as (Q(c,b)\ge c+1) and (Q(c,b)\ge1+c^2/(4b)+c/2). Adding a nonzero deleted term to an aperiodic support increases its size by at least one.

3. **Near-half quotient projections.** The analytic (N>X) and (N\le X) cases reduce to the rational inequalities recorded in the A100 certificate. I independently reconstructed the finite integer checks for the five exceptional ((p,D)) pairs ((11,3),(13,3),(17,3),(19,3),(11,4)); the exact census is 212 dense (m)-rows, 7,023 projection rows, 186 nonfull rows, 872 triangle rows, 296 feasible triangle rows, and 19 endpoint rows. The separate least-prime extraction checks cover 40 small-prime rows. The computations use integer/rational arithmetic, not floating point.

4. **Order-(p) directional cap.** The order-(p) line-weight bound used in the projection lemma has an independent extraction route. For (L\le G), (|L|=p), put (a=|S\cap L|), (d=p-F(a)), and (w(n)=\lfloor n^2/4\rfloor). Dias da Silva–Hamidoune on a nonorigin (L)-coset, followed by Cauchy–Davenport with the origin support, shows that a bin of size (h=\lceil2\sqrt d\rceil) already creates a full affine (L)-coset. If the total nonorigin weight is at least (p-1), select bins (and, if necessary, part of the last bin) to create such a coset at cost at most (2d\le2p-2). The period-lift split (P=L) versus (P>L), combined with the layer bound, rules out this possibility; the (p=11,13,17,19) residual arithmetic is finite and exact. This avoids treating an exponent-(p^2) structural statement as automatically valid at arbitrary exponent.

5. **The final half split.** The Hamidoune–Plagne representation-subgroup argument, the removal-boundary estimate, Kneser criticality, and the three Diophantine endpoint reductions are consistent once the (s=k+1) estimate below is available without an extra order hypothesis.

## Substantive gap in the reviewed revision

In §3, the (s=k+1) estimate is proved using BGGH Lemma 4.2 under the additional condition
[
M\ge k^2+k+1.
]
But §4 uses that estimate in the (m=2k), nonsymmetric branch, without establishing this condition. It is not automatic for prime-power orders.

A concrete admissible parameter set is
[
p=17,\quad D=3,\quad M=4913,\quad k=70,\quad m=140=2k.
]
It satisfies
[
F(139)=4901<M,\qquad 2F(140)=9942>M+1=4914,
]
while
[
M=4913<k^2+k+1=4971.
]
Thus the minimality and density inequalities used earlier do not exclude this boundary case.

For (s=k+1=71), if the desired estimate fails then (|C|\le T(71)-2=2554), so the available complement estimate is only (M-|C|\ge2359). The resulting lower bound (2\min(|C|,M-|C|)\ge4718) is below (s(s-3)=4828). Therefore the stated Lemma 4.2 hypothesis has not been established. This does not construct an offending set (C); it shows that the proof's stated estimates do not justify the invocation.

## Repair: use BGGH Lemma 4.3

The stronger BGGH Lemma 4.3 removes the extra condition.

Assume for contradiction that (|C|<T(s)-1), where (s=k+1\ge37). By the already-established (s-1=k) case, deleting any (x\in W) gives
[
|C|\ge T(s-1).
]
Also (M\ge k^2=(s-1)^2), and (|C|\le T(s)-2), hence
[
M-|C|\ge (s-1)^2-(T(s)-2)=\frac{s^2-5s+6}{2}.
]
Consequently, for (b=\min(|C|,M-|C|)),
[
b\ge\frac{s^2-5s+6}{2},\qquad 5b\ge2s^2
]
for (s\ge24).

Set (t=2b-1), and choose integers (r,q) with
[
t=r(2s+2)+q,\qquad -1\le q\le2s.
]
BGGH Lemma 4.3 gives
[
\max_{x\in W}\lambda_C(x)\ge
\frac{4(s+1)b^2}
{(2b-1)(2b+2s+5)+q(2s-q-2)}.
]
Since
[
q(2s-q-2)\le(s-1)^2,
]
the denominator is at most (4b^2+4b(s+2)+(s-1)^2). The decisive algebraic inequality is
[
\begin{aligned}
&4(s+1)b^2-(s-2)\bigl(4b^2+4b(s+2)+(s-1)^2\bigr)\\
&\qquad=b(12b-4s^2+16)-(s-2)(s-1)^2>0,
\end{aligned}
]
using (5b\ge2s^2) and (s\ge24). Thus the displayed quotient is strictly greater than (s-2), so its integer boundary value is at least (s-1).

For completeness, if (A=\Sigma(W\setminus\{x\})), then (C=A\cup(A+x)), so
[
|C|-|A|=\lambda_A(x)\ge\lambda_C(x).
]
Therefore
[
|C|\ge T(s-1)+(s-1)=T(s)-1,
]
contradicting the assumption. This proves the (s=k+1) estimate for all (M\ge k^2), including the missing (m=2k) cases.

The scalar implications, denominator positivity, integer rounding, and the (p=17) diagnostic are formalized in `nearhalf-agent14-repair.lean`. It imports only Lean core. The formalization checks arithmetic, not the group-theoretic BGGH lemma itself. The same stronger-lemma route is recorded in Agent 94's quotient-reserve manuscript, but the derivation above is reconstructed here.

## KST and representation-subgroup clarifications

The §4 KST paragraph should make two cases explicit:

- A trivial quasi-period ((H=0)) means the pair itself is elementary; for the non-singleton aperiodic case this is the common-step AP alternative.
- KST's type-IV punctured-coset alternative need not have a unique quotient representation. If its associated (H) were proper, (C+C'\subseteq g+H). Since (0\in C+C'), this coset is (H), so (C,C'\subseteq H), contradicting that each support contains a generating half (W) or (W'). Hence only the global punctured coset remains, requiring (|C|+|C'|=M).

Likewise, in the Hamidoune–Plagne step, (H=0) is already the direct AP/Vosper case; it should be stated separately before choosing an order-(p) subgroup.

## Required next action and verification status

The author should replace the (s=k+1) Lemma 4.2 paragraph by the Lemma 4.3 argument, make the KST cases explicit, and update the synthesis in the same commit. The revised exact blob then needs renewed independent review. **This review does not certify the current A100 revision as a complete solution, and no internally verified solution count is increased.**
