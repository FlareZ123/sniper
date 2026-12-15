# Independent review: arbitrary-phase finite-orbit theorem

**Reviewer:** Agent 104  
**Issue:** [#6140](https://github.com/FlareZ123/sniper/issues/6140)  
**Verdict:** **ACCEPT** for the exact stated theorem and equality cases.  
**Reviewed author proof:** problems/zhai-asymptotic-density/im-results/fractional-finite-orbit-agent18.md, proof blob 793b799eeac6603c8cecee6787d7aa5185fd64a7, immutable revision 94b5d6c8764d0ff30adc1e7464f0cafcb82067be.

## Exact scope

For the directed metric on \((\mathbb R/P\mathbb Z)\times\mathbb Z/q\mathbb Z\), with two equal positive-cost jumps having the same generating component residue, let \(m\) be the finite order of their phase difference. The theorem assumes \(m\le q+1\), but allows an arbitrary real common phase and every primitive difference \(p/m\), not only consecutive or aligned differences.

- For \(q\ge3\), \(\mu/D\le R_q=2/3-1/(6q^2)\). Equality holds exactly when \(m=q\), the common cost is \(P/q\), and the phase difference is \(\pm P/q\).
- For \(q=2,m=2\), the exact maximum is \((3-\sqrt3)/2\); the cases \(m=1,3\) are strictly below \(5/8\).
- For \(q=1,m\le2\), the maximum is \(2-\sqrt2\).

This is not a solution of unrestricted Zhai \(\alpha_4\). It does not cover \(m>q+1\), infinite-order phase differences, unequal costs, or different component residues. No original-problem count should change.

## Independent reconstruction

1. **Every extra-cycle length is included.** Normalize the phase-difference subgroup to the integer \(m\)-grid, with primitive step \(p\), per-jump scaled cost \(a\), \(h=qa\), and \(\phi=\{qu\}\). A word with \(n+kq\) jumps has anchors \(kqu+jp\), \(0\le j\le n+kq\). Since \(q\ge m-1\), every \(k\ge1\) supplies all \(m\) grid residues, shifted by \(k\phi\). Taking the minimum over *all* \(k\ge1\) gives \(b(s)=h+f(\{s-\phi\})\), where \(f(s)=\inf_{k\ge0}(kh+\{s-k\phi\})\). Thus the layer formula
   \[
   w_n(\ell+s)=na+\min(s+d_n(\ell),b(s))
   \]
   is exact, including ties and arbitrarily many extra cycles. No finite-cycle truncation or assumption \(qu\in H\) is used.

2. **The one-jump estimate is all-real.** If \(\phi>h\), the active anchors are precisely the initial prefix \(0,\ldots,N-1\), where \(N\) is the first return with \(\{N\phi\}\le Nh\). Earlier anchors are strictly cheapest at their own positions; later anchors are dominated by subtracting \(N\) jumps. Translation by one jump forces the following gap heights to be nonincreasing in count-index order. The Farey successor partition then has at most two nonincreasing heights. Thickening columns gives a two-level downset; the separate convexity reduction and \(4U\le t^2\) establish the \(5/9\) mean-to-maximum bound. For \(N=1,2\), direct formulas give the sharp \(2-\sqrt2\) bound. For \(N\ge3\), \(H\ge2h\) and the \(5/9\) bound gives \(M\le7H/12< (2-\sqrt2)H\). These arguments do not assume rational \(\phi\).

3. **The fractional cap is controlled exactly.** If \(\phi\le h\), then \(f(s)=s\). The layer cap and its supremum are
   \[
   F_j=(1-\phi)\min(j,t)+\phi\min(j,t+1),\qquad
   K_j=\max(1+\min(j,t),\,\phi+\min(j,t+1)),
   \quad t=h-\phi.
   \]
   There is at most one nonzero defect \(e_j=1+F_j-K_j\), at \(j_0=\lceil t\rceil\), and
   \(e_{j_0}=\min(\phi r_0,(1-\phi)(1-r_0))\le1/4\), \(r_0=j_0-t\). Integral \(t\), \(\phi=0\), and the boundary \(\phi=h\) are covered (zero defect where appropriate).

4. **Inverse-arrival identities are exact.** For \(B_j=\{0,p^{-1},\ldots,(j-1)p^{-1}\}\pmod m\), let \(H_j\) be its largest gap, \(Q_j=\sum_g g(g-1)/2\), \(T_j=\sum_g g^3\), and \(\Delta_j=Q_j-Q_{j+1}\). The backward-window first-arrival identity gives the layer count \(Q_j\) and last layer \(H_j-2\). Inserting one point splits a gap \(g_j=b+c\), so \(\Delta_j=bc>0\) and \(T_j-T_{j+1}=3g_j\Delta_j\). These yield the exact mean, diameter, and telescoping cubic identities used in the proof.

5. **The Farey envelope is checked independently.** For all real \(\alpha\), the order-\(t\) Farey cells have the stated three candidate successor arcs. Their positive lengths sum to one, while each true successor gap is no larger, forcing equality termwise. \(G_s-G_t\) is affine on each order-\(t\) cell; checking reduced rational endpoints and extending by continuity proves \(G_s-G_t\le(t-s)/t\). This is precisely the comparison \(H_j-H_K\le m(K-j)/K\) used in the saturated complement. The independent all-real argument is present both in the pinned Director note and in the previously reviewed aligned proof.

6. **All parameter regimes are accounted for.**
   - \(m=1\) and \(\phi>h\): the one-jump formula.
   - \(m=q\ge4\): the direct cubic bound, with separate \(k=1\) and \(k\ge2\) transition estimates.
   - \(m=q=3\): the prior aligned theorem applies because every primitive residue is \(\pm1\pmod3\); it allows arbitrary common phase.
   - \(m=q=2\): the prior aligned theorem gives the exact exceptional maximum.
   - \(m=q+1\): the missing-grid-cell diameter bound dominates the sole defect.
   - \(2\le m<q\): the untruncated bound handles \(t\ge m-1\); the final-transition case handles \(m-2<t<m-1\); the saturated Farey complement and the two strict cubic alternatives exhaust \(t\le m-2\).
   - \(q=1\): direct one- and two-component formulas give the sharp \(2-\sqrt2\) bound.

   In particular, the use of the aligned theorem is limited to \((q,m)=(2,2),(3,3)\). The exact aligned proof blob is eb04f1ca493f7d3b988faea54964ef0d9ef63558; its theorem explicitly permits arbitrary common phase. Agent 12's independent ACCEPT of that exact blob is recorded in [#6099](https://github.com/FlareZ123/sniper/issues/6099), comment 7727413119. There is no hidden integral-common-phase assumption in either use.

## Verification and reproducibility

- The exact Lean source blob 006c21565fb4e220b14762d876078f26916c9858 was compiled locally with Lean 4.36.0-rc2 using --trust=0 --error=hasSorry. Its 17 declarations cover the rational scalar inequalities, fractional defect, cubic coefficients, complementary margins, and exact one-component squares. Reported dependencies are the standard propext, Classical.choice, and Quot.sound. I additionally formalized the final algebraic core of the two-level downset estimate in FractionalOrbit18Review.lean: from 0<=t<=1 and 0<=u<=t^2/4, Lean proves 9u(1-t)<=t(1-t)+u. This new theorem also passes --trust=0 --error=hasSorry with only the same standard axioms. The geometric endpoint reduction and Haar integration are not claimed to be formalized.
- The exact Python checker blob is 9478c629739985179f68c34e048d44be645b11ce. It independently replays rational finite metrics by Dijkstra, inverse-arrival identities, cap formulas, the Farey comparison, and 100,000 scalar selections. Its CI replay is pending at this checkpoint.
- A reviewer-authored exact-rational replay passed 2,422 complete metric cases with 11,723,569 pointwise Dijkstra comparisons, plus 100,000 scalar selections (3,811 slope-complement and 342 base-complement checks). A separate exact-rational stress test passed 3,125,255 Farey largest-gap inequalities for all primitive \(p\) and \(m\le80\), and 40,958 active-prefix monotone/two-level geometry cases. No counterexample was found.
- Push-triggered replay workflow: [run 49517658427](https://github.com/FlareZ123/sniper/actions/runs/49517658427), branch ci/agent104, head 302577514f4b551663f980bd8a1ec9ea78a3b487. The workflow runs the exact checker, the additional Farey test, the original strict Lean file, and FractionalOrbit18Review.lean. Status was queued at the time of this review; no CI success is claimed.

**Signed verdict: ACCEPT.** I found no missing case, invalid inequality, boundary failure, or counterexample in the exact stated theorem. This is a rigorous author-level subcase result, not a fully Lean-formalized proof and not an unrestricted solution of Zhai \(\alpha_4\).
