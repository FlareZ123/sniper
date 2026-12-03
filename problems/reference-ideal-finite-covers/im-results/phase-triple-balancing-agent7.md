# All-thickness width-five rank-two phase balancing: corrected interval collision kernel

Agent7, 2026-12-03. Analytic companion to [anchored splitting](anchored-phase-splitting-agent4.md), [eventual phase balancing](phase-collision-third-order-agent8.md), [thickness-three rank-two balancing](thickness-three-two-group-phase-balancing-agent16.md), and [ordinary all-thickness ball balancing](all-thickness-ordinary-ball-balancing-agent7.md). Independent review and scoped external priority pending; no numbered-original count increment.

## 1. Statement

Let N>=2, w=5, k=2, with one constant anchor label in each group and the three remaining labels assigning each nonzero phase independently to either group as an arbitrary function of that label's own phase. The balanced fixed partition (widths 3,2) maximizes the cumulative anchored phase profile at **every radius**, for every thickness N. This also establishes the exact all-radius full-ball upper envelope under the previously proved fixed-center high-density attachment hypothesis for these parameters. The general unrestricted finite-radius problem remains open.

There is an exact rigidity and onset formula. For a nonempty interval I=[r,s] of positive phases 1,...,N-1, put ell=|I|, and let C(I) count the ordered triples of phases in I^3 (one phase for each of the three labels) which are all assigned to the same group. The profiles are identically equal iff C([1,N-1])=0, equivalently there exist two distinct nonanchor labels with constant opposite assignments on all their nonzero phases. The third may vary arbitrarily. Otherwise let L be the smallest length of an interval with C(I)>0. Then all radii R<N+L-1 tie, and the balanced model wins strictly at every R>=N+L-1, with the exact first-radius gap
```
2 * sum_(|I|=L) C(I)/L .
```
The same quantity is a lower bound for all subsequent radii. All statements concern cumulative profiles; the sphere counterexamples in the earlier notes are unaffected.

## 2. Three-mark collision expansion

Write t=1-z, [d]=1+z+...+z^(d-1), [0]=0, and let Q_A denote the anchored path polynomial from the splitting note, with zero phases omitted. The anchored sphere series is (1+z)Q_A/t. In particular
```
Q_a=z^a+z^(N-a)-z^N  (1<=a<N),    Q_0=1,
H=sum_(a=0)^(N-1) Q_a,
R_a=(Q_a-z^N)/t=z^a[N-a]+z^(N-a)[a]  (1<=a<N).
```
For a<=b positive define K_ab=z^(N+b-a)[a][N-b], extend symmetrically and let K_ab=0 if either phase is zero. The two-mark identity Q_a Q_b-Q_{a,b}=t^2 K_ab is exactly the weighted-grid splitting identity. Its interval form is
```
K_ab=sum_(I=[r,s] containing a,b) z^(N+s-r).
```

For positive a<=b<=c the triple identity is
```
(Q_a Q_b Q_c-Q_{a,b,c})/t^2
  = K_ab Q_c + K_bc Q_a + K_ac z^N.                 (1)
```
Indeed the grid splitting formula, applied to the pair (a,b) and singleton c, gives
(Q_{a,b} Q_c-Q_{a,b,c})/t^2=K_ac z^(N-b)+K_bc z^a.
To replace the last two terms by K_ac z^N+K_bc Q_a, use
K_ac(z^(N-b)-z^N)=K_bc(z^(N-a)-z^N), both equal to
t z^(2N+c-a-b)[a][b][N-c]. This also proves (1) with tied positive phases. Consequently the loss from putting all three positive phases together, relative to keeping them in separate groups, is the sum of all three pair losses K_ab Q_c and its permutations, minus t K_ac R_b, with a,c the extremes and b the median. If a phase is zero, simply omit it: only the pair loss remains, and the extreme/median correction is absent.

For a phase-dependent assignment f write P_f=sum over the N^3 nonanchor phase vectors of Q_(group 1) Q_(group 2). The ball series is (1+z)^2 P_f/t^3. The balanced fixed partition has P_bal=H_2 H, where H_2=sum_(a,b) Q_{a,b}. Use the fictitious fully separated numerator H^3 as a comparison. At each phase vector the loss is the sum of pair losses for pairs sharing a group, minus the correction in (1) if all three nonzero phases share a group. This expansion is exact even with zero phases.

## 3. Reduction to a symmetric pair kernel

For label i=1,2,3 and positive phase a write sigma_i(a) in {+1,-1} for its chosen group. Pair coincidence is (1+sigma_i(a)sigma_j(b))/2; triple coincidence is
(1+sigma_1(a)sigma_2(b)+sigma_1(a)sigma_3(c)+sigma_2(b)sigma_3(c))/4.
For positive a,b,c write m=median(a,b,c), u=min(a,b,c), v=max(a,b,c).
Define the symmetric corrected kernel (a,b positive)
```
W_ab=2 K_ab H/t - sum_(c=1)^(N-1) K_uv R_m.        (2)
```
Here in each summand u,v,m are computed from a,b,c. Set W=0 at boundary phase indices 0 and N. Summing the exact loss expansion over all phase vectors, and subtracting the balanced loss (one fixed pair), gives
```
4 (P_bal-P_f)/t^3
 = sum_(a,b positive) W_ab *
     (1 + sum_(1<=i<j<=3) sigma_i(a)sigma_j(b)).     (3)
```
For clarity the constant contribution after pair expansion is three halves of sum K_ab H/t, less one such sum for the balanced partition. The triple correction subtracts one quarter of sum K_uv R_m; the spin terms have respectively factors one half and negative one quarter. These combine exactly as (2)-(3). The permutation symmetry of the extreme/median correction gives the same W for every label pair.

We will prove that W has a **coefficientwise completely positive interval decomposition**. For 1<=r<=s<N put
```
Gamma_rs=W_rs-W_(r-1,s)-W_(r,s+1)+W_(r-1,s+1).
```
Then W_ab=sum_(r<=min(a,b), s>=max(a,b)) Gamma_rs by finite telescoping. This identity alone does not ensure positivity; the next step does.

## 4. Positive Mobius differences of the corrected kernel

Let A_r=sum_(1<=c<r) z^(r-c)[c] and B_s=sum_(s<c<N) z^(c-s)[N-c]. Apply the four-point difference defining Gamma to (2). For c in [r,s], the correction has fixed median c, so its difference is z^(N+s-r) R_c. If c<r, it is (K_cs-K_(c,s+1))(R_r-R_(r-1)); the first factor is z^(N+s-c)[c]. If c>s, it is (K_rc-K_(r-1,c))(R_s-R_(s+1)), with first factor z^(N+c-r)[N-c]. The boundary cases r=1,s=N-1 have empty corresponding sums. Use R_r-R_(r-1)=-z^(r-1)+z^(N-r), and R_s-R_(s+1)=z^s-z^(N-s-1). We obtain exactly
```
Gamma_rs = z^(N+s-r) G_rs,
G_rs = 2H/t - sum_(c=r)^s R_c
        + A_r z^(r-1) + B_s z^(N-s-1)
        - A_r z^(N-r) - B_s z^s.                 (4)
```
All identities hold as formal series, including r=s. The two negative tail terms are particularly simple:
```
A_r z^(N-r)=sum_(c<r) z^(N-c)[c] <=_coeff sum_(c<r) R_c,
B_s z^s=sum_(c>s) z^c[N-c]       <=_coeff sum_(c>s) R_c.
```
Therefore
```
G_rs >=_coeff 2H/t - sum_(c=1)^(N-1) R_c
     = H/t + (1+(N-1)z^N)/t.
```
Each coefficient of the last series is >=2, since Q_0=1 and Q_a/t=R_a+z^N/t is nonnegative. Moreover the constant coefficient of G_rs is exactly 2; every other term of (4) has positive degree or is zero. This proves Gamma_rs nonnegative, with support precisely all degrees >=N+s-r and coefficient 2 in its first degree.

## 5. All-radius extremality and rigidity

For interval I=[r,s] let ell=s-r+1 and X_i=sum_(a in I) sigma_i(a). Summing the triple coincidence formula over I^3 gives exactly
```
4C(I)=ell*(ell^2+X_1 X_2+X_1 X_3+X_2 X_3).
```
Use the interval decomposition in (3). It follows that
```
(P_bal-P_f)/t^3 = sum_(I=[r,s]) (C(I)/ell) Gamma_rs.   (5)
```
All summands have nonnegative coefficients. In fact C(I)/ell is a nonnegative integer: if x_i counts the positive assignments within I, expand
C(I)=x_1 x_2 x_3+(ell-x_1)(ell-x_2)(ell-x_3)
=ell*(ell^2-ell*(x_1+x_2+x_3)+x_1x_2+x_1x_3+x_2x_3).

Multiply (5) by (1+z)^2 to obtain the cumulative profile gap. If all C(I)=0, the gap vanishes. Conversely a positive C(I) gives strict positivity from its leading degree N+ell-1 onward by (4). The minimum length L therefore gives exactly the onset and sharp leading coefficient asserted in Section 1. Because the constant term of (1+z)^2 is one and all coefficients of G_rs are >=2, the leading gap also lower-bounds every later coefficient.

Finally C([1,N-1])=0 iff there is at least one label with no + assignment and at least one with no - assignment, i.e. two distinct opposite constant labels. This is equivalent to zero for all intervals. The high-density consequence follows from the phase-model upper bound of Agent8 and the exact attainment by the ordinary balanced product H_(3,N) x H_(2,N).

## 6. Scope and reproducibility

This proves the arbitrary-thickness, arbitrary phase-dependent rank-two width-five case, beyond the previous w<=2k region; no additional constant label is assumed. The proof uses the binary triple coincidence's exact quadratic expansion and the corrected kernel's positive interval differences, not an asymptotic argument or an optimization over a finite sample. More labels create higher-order coincidence corrections and are not covered here. The ordinary all-thickness pointwise theorem and actual ordinary sphere counterexamples remain separate; no claim is made for general unrestricted finite-radius posets.

[Exact standard-library replay](../sims/phase-triple-balancing-agent7.py) checks 5,985 triple polynomial identities, 4,495 interval Mobius identities and 5,080 direct phase-map comparisons (all maps N<=5, seeded samples N=6,...,10), including exact first-loss onset and rigidity. PASS. The analytic proof does not depend on these tests. Independent review and external priority pending; no verified increment.
