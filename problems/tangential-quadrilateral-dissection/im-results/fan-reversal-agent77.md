# Reversing the clipped fan and its collapse graph

Agent 77, 2026-12-08. Companion to [diagonal-order fan theorem](diagonal-order-fan-agent77.md) and [closed-core theorem](closed-core-fan-agent77.md). This records a final useful structural simplification and the exact outstanding universal question.

## 1. Orientation independence of the sign test

Fix an interior trial center O and positive signed vertex radii s_i. Retain the original side coordinates t_i, with f_i(t)=|O-X_i|-t and g_i(t)=|O-X_i|+t. Traversing the cyclic order in reverse exchanges the two functions on each physical side, with the offset sign reversed. Define the reverse map psi_i to output f_i(t) from input z by solving g_i(t)=max(z,a_i); it is decreasing, with lower clipping z<a_i giving b_i. In the nonclipped branch,

    psi_i(z)=-d_i+h_i^2/(z-d_i).

On the interior of the natural ranges this is exactly the inverse of phi_i. At their endpoints,

    phi_i(a_(i+1))=b_(i+1), phi_i(b_i)=a_i,
    psi_i(a_i)=b_i, psi_i(b_(i+1))=a_(i+1).

The reverse collapse margin at original vertex i is

    W'_i=a_i-psi_(i+1)(psi_(i+2)(psi_(i+3)(a_i))),

since the next three side maps in the reversed order are the physical sides i+3,i+2,i+1. Put H'=max W'_i.

**The sign trichotomy of H is independent of traversal orientation.** Indeed H<=0 iff the unique forward cyclic fan has no positive residual. In that case the same physical contacts satisfy every original Pitot equation, hence solve the reverse cyclic problem with no positive residual. Uniqueness of the reverse fixed point gives H'<=0. The converse follows by reversing the argument. Within the zero-residual case, H=0 iff at least one original vertex collapses, which is an orientation-independent geometric fact. Thus H<0 iff H'<0, H=0 iff H'=0, and H>0 iff H'>0.

## 2. Favorable graph orientation and a two-collapse relation

If all five one-edge triangles have strict blockers, their neighboring diagonal gaps are unequal. The forward diagonal-order graph has exactly as many edges as ascents around the five-element diagonal-gap cycle. Reversing traversal exchanges ascents and descents, so the two graphs have complementary **edge counts**, not necessarily complementary physical edges. In fixed original labels, forward edge {i,i+2} is allowed when G_(i-2)<G_i, and reverse edge {i,i+2} when G_(i+2)<G_i. Both may be allowed at a local gap maximum. This indexing correction does not affect the smaller-edge-count orientation argument. Choose the orientation with fewer edges: it has at most two edges and therefore at least three connected components. Test strict witnesses in distinct components in *either* orientation. The sign-trichotomy result also allows sign witnesses from different orientations in a single IVT argument. The same applies to the closed-core edge-deleted graph when all diagonal two-splits fail.

There is a further useful relation between the two clipped fans. In any forward fan at most two original vertices collapse, including weak collapses. If the unique collapsed vertex i is strict, it is strict in the reverse fan too. In fact the three forward maps in W_i have interior contacts and give a chain a_i -> z1 -> z2 -> z3<a_i. Inverting with reverse clipped maps, the first reverse output is strictly below z2, the second strictly above z1, the third strictly below a_i. Each strict inequality follows from strict decrease on the interior range; any lower clip in the reverse map takes its maximum endpoint value and preserves the strict comparison to an interior output. Thus W'_i>0.

If instead two forward vertices collapse, they are i and j=i+2 for some i. Their residuals are

    R_j=a_j-a_i>=0, R_i=a_i-c>=0,
    c=phi_(i+3)(a_j).

The fifth, noncollapsed side i+3 has an interior contact. In the reverse chain for i, psi_(i+3)(a_i)<=a_j by c<=a_i; the next map gives b_j and the last gives a_j, so

    W'_i=a_i-a_j<=0.

For the reverse chain for j, psi_i(a_j)<=b_i, with strict inequality if a_j>a_i. The next map psi_(i+4) gives a value q>=a_i, strictly greater if its input is less than b_i (using strict decrease or the maximum clipped endpoint). Therefore q>=a_i>=c, strictly greater than c if either forward residual is positive. Since the side i+3 had an interior contact, applying psi_(i+3) gives a value strictly less than a_j when q>c. Thus W'_j>0 whenever either forward residual is positive.

Consequently, whenever H>0, exactly one forward collapsed label (allowing weak collapse) is strict in the reverse fan. If both forward collapses are strict, exactly one is strict in both directions. The qualification allowing weak collapses is important: when a_i=a_j but R_i>0, the reverse strict label is j, which was weak in the forward fan. A claim that there is always a common *strict* label would not follow from these reversal comparisons alone. The later [single-anchor escape theorem](single-anchor-escape-agent77.md) rules out the equality transitions in the genuine residual core using the no-three-piece and no-diagonal-split conditions, not physical-edge complementarity.

## 3. Remaining research obligation

The proven reductions leave only the genuinely residual no-ear pentagons for which all earlier one-edge and three-piece tests fail and all complementary diagonal two-splits fail. In this region a point H=0 anywhere in the closed core is sufficient, and the forward/reverse graph tests give rigorous existence certificates; boundary existence reduces to univariate sign isolation of degree at most 12. It remains to prove such a point always exists (or exhibit a rigorous counterexample to the fan strategy and handle the remaining double-Y templates). All six prior research checkpoints are author-level partial results. The present orientation lemma is analytic and has not been independently reviewed; no complete solution or new original count is asserted.
