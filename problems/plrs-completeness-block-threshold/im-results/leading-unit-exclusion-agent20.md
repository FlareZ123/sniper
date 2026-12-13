# Sharp first-omission gate for every subcritical PLRS (A20)

2026-12-13. Author theorem, independently checkable full literal integer PLRS Lean proof, independent normal-agent reviews and scoped priority pending. No new original-problem count. In contrast to the previously solved consecutive zero-block threshold, the sufficiency below permits arbitrary nonnegative coefficients after the first unit run, in particular coefficients greater than one.

## Statement

Let g,d >= 1, L=g+d+1, and c=(c_1,...,c_L) be nonnegative integers with c_1=...=c_g=1 and c_L>=1. Let h_n=H_(n+1), n>=0, denote the source PLRS:
```
h_n = 1_(n<L) + sum_(i=1)^min(n,L) c_i h_(n-i).
```
Write T_n=1+sum_(j<n) h_j, b_n=T_n-h_n, and
```
r_0=1, r_i=2r_(i-1)-c_i,
delta=r_L=2^L-sum_(i=1)^L c_i 2^(L-i).
```
Subcritical means delta>=1: the positive characteristic root lambda is unique because x -> sum c_i x^(-i) is continuous and strictly decreasing from infinity to zero on x>0, and lambda<2 is equivalent to sum c_i/2^i<1.

**Theorem.** If (d-1)2^d+1 <= 2^g, every such subcritical PLRS is complete. Conversely, if (d-1)2^d+1 > 2^g, there exists an incomplete subcritical PLRS with its first zero at g+1, namely
```
c=(1^g,0^d,2^(d+1)-1).
```
Thus the displayed strict inequality is necessary and sufficient for existence of an incomplete subcritical PLRS of order L whose initial unit run has exactly g terms. The sufficiency needs neither a startup-pass assumption nor a binary or bounded-sum tail. This is a gate on the first omission, not a claim that every incomplete sequence first fails at the same Brown index.

Indeed c_1 must be 1 in every subcritical positive-initial PLRS. All r_i>=1, since once r_i<=0 all later residuals are nonpositive. While the preceding residual is 1, c_i can only be 0 or 1. Therefore the first nonunit internal coefficient must be zero. If all internal coefficients are one, subcriticality forces c_L=1, and the gap recurrence below proves completeness. These observations make the gate exhaustive as a necessary condition on first-omission position.

## Proof

Put N=c_L, m_i=1-c_i for g<i<L, and e=sum_(i=1)^L c_i-L-1. Thus m_i may be negative but m_i<=1. Positivity and nondecreasingness of h follow directly from the literal recurrence with c_1=1 and c_L>=1 (indeed strict increase for L>=2). Brown's criterion says completeness is equivalent to b_n>=0 for all n: by induction, if the first n positions represent the entire integer interval [0,sum_(j<n) h_j], adding h_n preserves the interval iff h_n<=1+sum_(j<n) h_j; if b_n<0, that endpoint plus one is missed by both the earlier positions and every later position. The Lean proof below formalizes this using distinct indexed selection, including the empty sum.

**Startup and signed tail.** For n<L, induction using r_n>=1 gives
```
1 <= h_n <= 2^n,
h_n=2^n if n<=g.
```
For d<=g+1, at every startup index n<L the literal identity
```
b_n = sum_(i=g+1)^n m_i h_(n-i)
    = sum_(i=g+1)^n m_i 2^(n-i) = r_n-1
```
holds (empty sums at n<=g). Here every involved n-i is at most g. In particular all startup gaps pass.

Compare with the nonterminal all-zero-block model v_n=1+sum_(i=1)^min(g,n) v_(n-i), v_0=1. Nonnegative recurrence coefficients give h_n>=v_n at n<L, hence 0<=D_j:=2^j-h_j<=2^j-v_j. The identity v_n-2v_(n-1)=-v_(n-g-1) for n>g, together with v_u=2^u for u<=g, gives
```
2^(g+1+u)-v_(g+1+u)=(u+1)2^u  (0<=u<=g).
```

For 0<=s<=g, direct expansion of T_(L+s)-h_(L+s) yields
```
b_(L+s)=(2-N)2^s+sum_(i=g+1)^(L-1) m_i h_(L+s-i)
       =delta 2^s-sum_(i=g+1)^(L-1) m_i D_(L+s-i).
```
The second equality uses delta=2+sum_(i=g+1)^(L-1)m_i 2^(L-i)-N. All the indicated indices are startup indices. Crucially, m_i D_j<=D_j even when m_i is negative. When d<=g+1 the full all-zero deficit bound therefore gives
```
k=max(0,d+s-g),
b_(L+s)>=delta 2^s-((k-1)2^k+1),                         (1)
```
using sum_(u=0)^(k-1)(u+1)2^u=(k-1)2^k+1 also at k=0.

**All-order healing.** Expanding the literal gap recurrence, or summing the literal forced recurrence for h and interchanging finite sums, gives for n>=L
```
b_n=sum_(i=1)^L c_i b_(n-i)-e,
e+delta=sum_(i=g+1)^(L-1) m_i(2^(L-i)-1)
        <=2^(d+1)-d-2.
```
In particular e<=E=2^(d+1)-d-3. If d=1 then E=0 and the already established startup positivity propagates indefinitely. For d>=2, the assumed gate forces g>=d+1, and dividing by 2^d and using the integer power 2^(g-d) gives 2^g>=d2^d. For e<=0 the same recurrence induction works. Otherwise e>0, and (1), with a=g-s, gives the following nonnegative lower bounds throughout the first g+1 tail gaps:
```
b_(L+g-a)>=(a+1)2^(d-a)-1  if 0<=a<d,
b_(L+g-a)>=2^(g-a)         if d<=a<=g.
```
The sum of the first d displayed bounds, a=0,...,d-1, is
```
S=4*2^d-3d-4 >= E,
```
using 2^d>=d+1. The sum of the last g gaps just before index L+g+1 is at least
```
S + 2^(g-d+1)-2 >= 4*2^d-d-6 >= 2E.
```
All other terms of the tail recurrence are nonnegative. The first g coefficients are one, so b_(L+g+1)>=2E-e>=e. At the next step the preceding window of g unit-weighted gaps contains this new gap and all d lower bounds comprising S, since g-1>=d. Thus b_(L+g+2)>=e+S-e>=e. Since c_1=c_2=1, the last two gaps >=e and all previous gaps nonnegative imply inductively every subsequent gap >=e. This establishes completeness without any finite cutoff or numerical search.

**Sharpness.** For c=(1^g,0^d,2^(d+1)-1), the residual is exactly one, the startup values are v, and
```
b_(L+g)=2^g-sum_(j=g+1)^(g+d)(2^j-v_j).
```
If d<=g+1, the sum equals (d-1)2^d+1. If d>g+1, all summands are nonnegative and just the first g+1 have sum g2^(g+1)+1>2^g. Hence the strict reverse gate always produces a negative gap, proving incompleteness.

## Literal kernel verification

[LeadingUnit20.lean.gz](../sims/LeadingUnit20.lean.gz), compressed Git blob `6276adc6532fe894d0f18c8efd6fd24c4bffe8d9`, decompressed Git blob `d0688f1d16d89bbbf4e97adb6fcb9ac3b34ce3b2`, decompressed SHA256 `dce01414d2a40de0e78d49e7435d688b4c934cbdf7fa1077a2b0b0ecd1ccfdee`. Reproduce with `gzip -dc sims/LeadingUnit20.lean.gz > /tmp/LeadingUnit20.lean && lean /tmp/LeadingUnit20.lean` using Lean 4.36.0-rc2 (import Std; no mathlib). Locally exit 0, no warnings; thirteen named axiom reports, each contained in propext, Classical.choice, Quot.sound. No sorry or native_decide.

The theorem `LeadingUnit20.sharp_existence` is the exact quantified equivalence above: c,h:Nat->Int, literal `plrs` predicate, nonnegative coefficients, leading ones, first zero, positive terminal, positive residual, and not `Complete h`. `Complete` quantifies every nonnegative integer and requires a finite `CanSum` derivation using distinct indices (nil, skip, take). `sharp_gate_complete` proves sufficiency without the first-zero condition. `seq_plrs` proves the literal recurrence for the constructive sequence; `witness_fails` proves its negative gap; `complete_of_gaps` and `negative_gap_incomplete` prove the indexed subset-sum implications. Other reported lemmas are `resid_eq`, `startup_gap`, `gap_recurrence`, `tail_gap_formula`, `tail_lower`, `long_gate`, `sharp_gate`. The real characteristic-root equivalence is the elementary analytic bridge above, not a Lean theorem about real algebraic roots.

## Scope and next work

Source: Bołdyriew et al., [arXiv:2010.01655v2](https://arxiv.org/abs/2010.01655v2), Conjecture 3.7. The unrestricted conjecture already has an internally verified critical-root disproof, so this is a structural subcritical companion, not another original count. For the special coefficient form (1^g,0^d,N), Tony Newton [arXiv:2611.10200v1](https://arxiv.org/abs/2611.10200v1), 6 November 2026, has prior complete threshold results; in particular the long unit-block exclusion of that special family and the witness are not claimed novel. The present universal exclusion applies to all later nonnegative coefficients, including signed internal defects. Scoped priority for this stronger conclusion is provisional; independent reviewers should check both scope and proof, not promote the previously resolved pure-block question. This analytic exclusion is orthogonal to A100's global finite subcritical certificate and does not by itself prove the full 2L-1 test.