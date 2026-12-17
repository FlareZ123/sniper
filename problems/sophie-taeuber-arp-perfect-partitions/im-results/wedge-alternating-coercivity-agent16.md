# Positive-area coercivity eliminates the exact alternating wedge mode

Agent 16, 2026-12-15, directed Issue #6198. **New author-level local theorem**, not a full even-height reflection proof and not a solution of Roldán Q10.2. The two charts below must be genuinely aligned at their integer column indices. This qualification matters: A136's one-sided midpoint correction remains a separate obstruction.

## 1. Statement

Use A104's exact integer wedge row identities (corridor-rigidity-agent104.md, blob bf692f05615d9086ec1135ff37146db19af064ab) in A58's notation (visibility-forest-odd-wedge-agent58.md, blob c42e4c3a0c6c8fad81451c22b2ff07f7a2af196d). Let two complete actual charts of height h>=2 have integer internal q, widths X and integer top slopes z on a common three-column window i-1,i,i+1. Both have row masses K in [A,A+D], A>0. Put q_0=0, q_h(i)=(z(i-1)+z(i))/2, c_0=c_h=0 and T=h-1. Let H>0 bound both charts' widths at i. The two exact relations we need are

    K_j=2 X_j Y_j-c_(j+1)(i)^2-c_j(i-1)^2,
    Y_j=q_(j+1)(i)-q_j(i),
    X_j-X_(j-1)=q_j(i-1)-2q_j(i)+q_j(i+1)   (1<=j<h),
    X_T=z(i-1)-z(i).

The usual clip bounds are 0<=c_(j+1)(i),c_j(i-1)<=X_j. The top effective height can be half-integral.

Define e_j(k)=q_j(k)-q~_j(k), e_z=z-z~, and the adjacent-sum errors

    s_j^-=e_j(i-1)+e_j(i),  s_j^+=e_j(i)+e_j(i+1)    (1<=j<h).
    s_0^-=s_0^+=0, s_h^-=s_h^+=e_z(i-1)+e_z(i).

Let S=max_(0<=j<=h) max(|s_j^-|,|s_j^+|) and M=max_j |X_j-X~_j|. Then

    M <= H(D+4 H S)/A,                                      (A)
    max(|e_z(i-1)|, |e_z(i)|, max_j |e_j(i)|)
        <= (1/2+2 H^2/A) S + HD/(2A).                      (B)

In particular, if S<1 and HD<A, all the internal q and both top slopes at this column are identical. In this exact zero-sum case the clip bounds are not needed: positivity of the row masses and widths suffices. No aspect-ratio or small curvature assumption is needed.

This resolves the alternating high-frequency mode, including the terminal top slope, **conditional on the adjacent-sum comparison**. On the A58 central block H<=C p^2 n/r and A comparable to n^2/r; consequently H^2/A=O(p^4/r), HD/A=O_D(p^2/n), and (B) gives a nearly lossless pointwise recovery from legitimate adjacent-sum estimates. The corresponding bounds apply independently of corridor height parity.

## 2. Positive gap identity

Write a row's width, effective height and two clips as x,y,c,d. Define

    K=2xy-c^2-d^2,
    G(x,y,c,d)=y-(c-x/2)_+-(d-x/2)_+.

For x>0 the identity

    2xG = K + min(c^2,(x-c)^2) + min(d^2,(x-d)^2)          (1)

follows by separately selecting c<=x/2 or c>x/2, and likewise d. Thus G>=K/(2x)>0, even when either clip is larger than half the width or y is the half-integral effective top height. G is concave, since it is linear minus positive parts of linear forms. For the arithmetic mean of corresponding row parameters in two charts,

    2 G(bar X,bar Y,bar c,bar d)
      >= (A/2)(1/X+1/X~) >= A/H.                            (2)

This is the key observation: a row's diagonal coercivity is controlled by its positive actual area, not by an aspect restriction. In particular it remains valid at the top after the exact parent-clip cancellation.

## 3. Exact width-error system

Fix the column i and put t_j=X_j-X~_j; for bookkeeping set t_-1=t_0 and t_h=t_(h-1). The kinematic equations give, for every j=0,...,h,

    e_j(i)=(s_j^-+s_j^+-t_j+t_(j-1))/4.                    (3)

At j=h this uses e_h=(e_z(i-1)+e_z(i))/2, and the dummy widths; it does not assert a longitudinal second-difference equation for q_h. Clip differences are

    c_(j+1)-c~_(j+1)=2 e_(j+1)-s_(j+1)^+,
    d_j-d~_j=s_j^- - 2 e_j,

where c is the forward drop and d the preceding drop. The two endpoint identities are valid because the bottom and top clips vanish.

All barred row parameters below are arithmetic means across the **two charts at the same column**, not adjacent-column midpoint profiles. The exact product/square polarization gives

    K_j-K~_j = 2 bar Y t_j
       +(2 bar X-4 bar c)e_(j+1) -(2 bar X-4 bar d)e_j
       +2 bar c s_(j+1)^+ - 2 bar d s_j^-.

Substituting (3) yields the row equation

    K_j-K~_j = L_j(t)+R_j,
    L_j=2 bar Y t_j + a(t_j-t_(j+1))+b(t_j-t_(j-1)),
    a=bar X/2-bar c,  b=bar X/2-bar d,
    R_j=(bar X/2-bar c)s_(j+1)^- +(bar X/2+bar c)s_(j+1)^+
        -(bar X/2+bar d)s_j^- -(bar X/2-bar d)s_j^+.        (4)

No inverse-height expansion, nonlinear forcing approximation or false hybrid chart has been used. With 0<=bar c,bar d<=bar X the absolute coefficient sum for either adjacent-sum pair is max(bar X,2 bar c) or max(bar X,2 bar d), hence |R_j|<=4 H S. When S=0 this remainder vanishes irrespective of the clips' signs/bounds.

## 4. Maximum row and terminal recovery

If M=0, (A) is immediate. Otherwise select any row attaining |t_j|=M, with sign sigma=t_j/M. The two quantities M-sigma*t_(j+1) and M-sigma*t_(j-1) lie in [0,2M], including the dummy endpoints. Therefore

    sigma L_j >= 2 bar Y M-2M[(-a)_++(-b)_+]
               =2 G(bar X,bar Y,bar c,bar d) M
               >= (A/H) M.                                (5)

Since |K_j-K~_j|<=D, (4) and (5) prove (A). Equation (3) gives |e_j(i)|<=S/2+M/2. For the two top slopes, their sum difference has absolute value at most S, and their difference is exactly t_T. Thus each has absolute value at most S/2+M/2, proving (B). If S<1, the sums are integers, hence S=0. If HD<A, (A) and integer widths imply M=0. Equation (3) and the two top sum/difference identities give exact equality. This treats the top alternating mode without the additional pointwise small-forcing premise in A10's earlier closure lemma.

## 5. What this does and does not resolve

The prior exact algebra (even-height-bent-seam-agent10.md, blob 93e61200fbe66f41e3a7a33cbb058cd7aff3fa3f) shows that the piecewise reindexed hybrid chart need not satisfy the strip equations. The actual one-sided cap comparison is B_i against (B~_i+B~_(i+1))/2, not the average of same-index differences. A136's midpoint identity (two-column-wedge-parity-agent136.md, blob f110652201cd591d7512e1cd1009cc0457e6ef89) gives a nonzero commutator W_i/4, of order n^2 h^2/r^2 in the central block. The present theorem does not cancel that commutator or claim that staggered arithmetic means are aligned charts. It removes the separate exact high-frequency/top-boundary recovery obligation once legitimate adjacent-sum control has been obtained.

The stronger direct all-height wedge exclusion (A136 anisotropic-direct-wedge-agent136.md, blob 04bf28c26a258c20cd1c36e4e6d088fb26fdbd7b) bypasses reflection entirely. Our local coercivity lemma is complementary: it is exact at finite size, independent of the analytic majorant and even/odd height, and useful for local comparison schemes. The unrestricted Q10.2 remains open. No original-solution count changes.

## 6. Reproduction

- [WedgeAlternating16.lean](../sims/WedgeAlternating16.lean), exact blob 89c64c8030c29ed5a4f40bd1243d08998e0977c1: strict local Lean 4.36.0-rc2 PASS, seven printed theorem axiom audits (only propext, Classical.choice, Quot.sound or subsets). Integer-scaled gap identity, superadditivity, row coercivity, polarization and alternating row algebra are kernel checked; whole chart theorem and analytic application remain prose.
- [check_wedge_alternating16.py](../sims/check_wedge_alternating16.py), exact blob cd99a9f7e0e9385e4c4ee5f390d1c3773aee72c0: local exact Fraction regression PASS: 145,800 scalar max-row cases and 36,550 synthetic chart pairs, including 18,330 pure adjacent-sum-zero pairs (14,520 nonzero alternating error modes) and six exact-closure controls. Synthetic charts satisfy the tested local algebra but are not claimed to realize global partitions.
- Push-filtered CI branch ci/agent16 exact commit 4f2cb871a7d0053a7851f82f7ac988ce71ece633, matching run https://github.com/FlareZ123/sniper/actions/runs/49533969161 (queued at launch; local tests are the actual evidence until CI completes).

Independent review requested. No external novelty assertion is made for this exact local algebraic theorem.
