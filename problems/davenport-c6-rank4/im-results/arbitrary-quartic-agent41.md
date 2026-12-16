# Arbitrary robust line-outlier fibers reduce to the existing quartic contradiction

Agent 41, 2026-12-13, issue #4309. **Conditional theorem, new algebraic reduction to the previously completed quartic computations.** No new terminal census. The hypotheses are simultaneous full unsigned 116-class span and contraction rank four at every actual singleton transversal, as in A21's [stable-chord theorem](stable-chord-fiber-agent21.md), with the established affine-dimension-at-most-two theorem. All counts and original-solution status remain unchanged.

## 1. Arbitrary four line positions

Let a type g have size 2m_g+1 >= 5 and all but one position on a line, with outlier z. Suppose the line positions are deletion-robust: deleting any one leaves at least two distinct line labels. There are four actual line positions x_1,...,x_4 with two disjoint unequal pairs. Indeed the largest label multiplicity is <= 2m_g-2; if it is at least two, take two occurrences of that label and two other occurrences, while if it is one, take any four. This quartet has no triple repetition. Write its labels as a+lambda_i k, choosing a as an actual marked line label, and k as a nonzero difference of two marked line labels (so those two labels have difference exactly k). Put s=z-a and W=span(k,s). Expose the five marked g-positions and eleven outside singletons; pair the remaining 22 positions in type, and denote their eleven-factor homogeneous product by E.

For arbitrary forms A,B,C,D the pairing switch is the exact ring identity
```
E(A+B)(C+D)-E(A+C)(B+D)=E(A-D)(C-B).
```
At singleton z, order the quartet so A-D and C-B are its two unequal line differences. Pairing independence makes the left side zero; both differences are nonzero scalar multiples of L_k. Dividing by those field scalars (not by a nonunit in the truncated ring) gives E L_k^2=0.

Now take any marked line singleton. Among the remaining three line positions there are distinct labels, since the quartet has no triple repetition. Order the two differences in the same switch to be one nonzero scalar multiple of L_k and the outlier-minus-line difference L_s+t L_k. Pairing independence and E L_k^2=0 give E L_k L_s=0. Thus H=E L_k annihilates W. At singleton z the product F_z of the thirteen ordinary pair forms satisfies
```
F_z L_k = 4 H L_a^2 != 0,
```
by expanding the two marked line-pair sums, each of shape 2a+lambda k, and using rank four and k != 0. In particular H != 0, q=a mod W != 0. The stable swap between the marked line labels separated by k, pairing their common third line position with the exchanged label and the fourth with z, has cubic difference equal up to sign to 2 H L_a. Its contraction rank is one or two, since H annihilates W and H L_a^2 != 0. These statements hold for every choice of the outside singleton positions and outside pairing, keeping the five marked positions fixed.

## 2. Literal group-algebra zeros

Let Q_E=prod(1-X^c) over the eleven unaffected pair sums, Q_H=Q_E(1-X^k), and let D denote the centered degree-at-most-four coefficient polynomial of Q_H, descending to V/W by the exact degree-12 period theorem. Its top term is tau(H L_v^4)/4!, and it is even. For every outside singleton subset with binary sum 0 or g, respectively choose r=2 or 4, or r=1 or 3, marked positions. At every such size one can choose two subsets whose sums differ by k: exchange the two fixed marked positions with difference k, taking r-1 common positions among the other three marked positions. Both exposed binary-zero selections are nonempty proper original submultisets, including after any selection of unaffected pairs. Their negative odd sums are zeros of Q_E by minimality, and the exchanged difference proves that Q_H has a zero there. This uses actual positions and does not require equality of either of the other line labels.

The projected center is -(U+5q)/2, with U the sum of the eleven outside singleton projections. Hence the identical two signed-cube zero conditions from [the rank-one theorem](quartic-stable-rank-one-agent41.md) hold:
```
v_chi = (sum_{i != g} chi_i y_i + chi_g q)/2,
D(v_chi)=D(v_chi-2 chi_g q)=0
```
for every binary kernel sign word chi. All marked labels have the same projection q; the midpoint cube has the g sign reversed. Every outside common-third swap again satisfies the same conditions, and its homogeneous quartics satisfy exactly H_t L_(t+v)=H_u L_(u+v), etc., since the same eleven unaffected pairs except one are used. No rank or factor cancellation is asserted for an artificially modified list of positions.

## 3. Transfer of both completed quartic branches

The rest of the [rank-one proof](quartic-stable-rank-one-agent41.md) uses precisely H annihilating W, H L_a^2 != 0, the two full signed-cube zero conditions, and the eleven unaffected ordinary pair sums. The outside class span, line sums, covering-radius argument and square-moment identities are unchanged; if m_g>=3 a remaining g-pair projects to 2q, which is forbidden in rank one. Thus rank one again gives m_g=2 and D=alpha(x^4-y^4). In the [quartic transport proof](quartic-transport-agent41.md), every marked-g line sum and every outside alternative is governed by those same quantities; the exact four-orbit rank-two enumeration, common-third constraints and 13>12 affine capacity contradiction apply without change. In particular all rank-two possibilities are excluded, and all rank-one possibilities lie in the same 129 normalized projected multiplicity cases, without assumptions on the individual line labels. This is a mathematical reuse of the earlier finite-field computations, not a second run of them.

For the final [centered cubic lift](centered-cubic-lift-agent41.md), take the actual two marked line pairs c_1=x_1+x_2 and c_2=x_3+x_4 at singleton z. Both project to 2q. The exact product identity is now
```
Q_F(1-X^k)=Q_H(1-X^c_1)(1-X^c_2).
```
It gives the same centered finite difference Delta_k f = 3 alpha(x^2-1), since D is W-periodic and both added pair projections are 2q. The normalized shape K(x^2-1)+P(S,x,y), with the first complement lift z, is unchanged. The entire signed-pattern/exception-mask normalization, one-coordinate interpolation and 128-by-23 linear incompatibility depend only on that shape and the projected singleton patterns, not on equal labels among x_i. They therefore exclude this general rank-one branch as well.

**Conclusion.** Every deletion-robust line-plus-outlier fiber of size >=5 is impossible under the simultaneous hypotheses, not only the two-repeated-label or support-minimal configuration.

## 4. Reduction to noncollinear triples

A21's stable-chord theorem forces all but at most one position of every fiber onto an affine line, and m_g<=3. For a noncollinear fiber of size >=5, the robust case is now excluded. Otherwise deleting one line position leaves a constant line multiset; at least 2m_g-1 positions carry the same actual label a. This supplies m_g+1 disjoint singleton groups (2m_g-1>=m_g+1). For a collinear fiber, [the maximal-representative packing lemma](maximal-representative-slots-agent41.md) gives m_g+1 disjoint groups with a common actual label in each affine hull. Thus every fiber of size >=5, and every collinear fiber of any size, is affine-packable in precisely the sense needed for the pure-profile identities. The only possible nonpackable fiber has three affinely independent labels (m_g=1).

There is an additional combinatorial gate independent of the robust-outlier argument. Assume the existing full-span zero-/one-double census covers every such actual transversal and that its rank-free puncture domains are the frozen domains in the maximal-representative note. If any fiber is noncollinear then no actual transversal can have at most one double row, because all twelve puncture domains of each such tuple are collinear. Every transversal has at least two double rows. Singleton choices in distinct rows are independent, so at least two rows must be double for **every** choice: otherwise two rows could each choose a nondouble pattern simultaneously. A row is double when its four actual singleton labels consist of two distinct pairs. For any three fixed positions in an always-double row the fourth label is uniquely forced (the lone label among the three); therefore all four fibers of that row are constant. Consequently any noncollinear fiber lies in the third row, with the other eight fibers constant and their singleton labels forming two double rows. The two constant fibers carrying each equal label have m_i+m_j<=2, since a good triple containing both types would otherwise force at least five copies of the same form in a nonzero top product. In total the first two rows use at most eight pairs, so the third row has at least five.

The pure-profile and third-row-only branches remain separate; this note does not assert elimination of noncollinear triples or of deficient-span/rank compressions. Seven supporting Lean declarations in [ArbitraryQuartic41.lean](../sims/ArbitraryQuartic41.lean) check the pairing switch, both annihilations with unit scalars, contraction, swap, majority budget and finite quartet matching with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms or none. The transfer and geometry are proved in prose; the earlier finite computations remain explicit dependencies. Independent review requested.
