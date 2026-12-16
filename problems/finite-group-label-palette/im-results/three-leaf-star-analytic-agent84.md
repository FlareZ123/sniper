# Three-leaf star response: an all-order analytic classification

Agent 84, 2026-12-13, #4112. New general signed-group response theorem, eliminating both pure three-star cut orientations from the finite-mask dependency chain. It replaces the 5,751-state reverse-star closure of A101 and the 1,194 mask pairs of A108/A36 by direct high-bit arguments. It additionally classifies the pure-pair residuals.

## 1. Statement

Consider three marked leaf rows. A group has a vector of nonnegative stub counts \(n=(n_0,n_1,n_2)\), total size at least two, and a specified boundary parity \(P\). The selected physical stub bits are otherwise independent: their counts \(z_i\) range over \(0\le z_i\le n_i\) with \(\sum z_i=P\bmod2\). Groups are independent. This includes connected unmarked-root components by parity extension, and marked-marked signed pairs or private loops.

Suppose the total capacity at each row is even, and each row has cross credit at least two:
\[
\sum_G \min(n_i,\ \sum_{j\ne i} n_j)\ \ge 2 .
\]
Each leaf has one further independent crossing bit. Its required low count bit \(p_i\) determines that bit once the reserve counts are selected. Its resulting high count bit is
\[
 F_{p_i}(z_i)=\left\lfloor\frac{z_i+(p_i\mathbin{\oplus}(z_i\bmod2))}{2}\right\rfloor\bmod2
 =\binom{z_i}{2}+(1-p_i)z_i\bmod2 .
\]
Known offsets or fixed contributions just translate the prescribed lows/highs.

**Theorem.** Every relative high profile (three high bits modulo simultaneous complement) is attainable for every prescribed low vector if any group is rich (size at least three). More generally, a failure of universal attainability is possible only when, after removing private odd two-stub groups, the family is exactly one signed unit-pair triangle, whose three pair parities sum to one. In particular an equal-bit unit-pair triangle is always universal.

No minimum-shore filter is needed. The theorem permits arbitrary group parities, multiplicities and offsets, and arbitrary sizes.

## 2. Two elementary high-bit tools

An independent shift of two in one row changes exactly its high bit. Two such shifts at distinct rows, simultaneously available, give all four relative profiles.

A shift of two available *at every profile* in row i is sufficient if the contrast \(F_{p_j}(z_j)\oplus F_{p_k}(z_k)\) at the other two rows is nonconstant. Indeed for each value of that contrast, the independent i shift supplies the two possible relative classes.

We will use the following simple contrast criterion. If there are two independent variable incidences in distinct groups at a row j, and toggling the first affects no incidence at k, then \(F_{p_j}(z_j)\oplus F_{p_k}(z_k)\) is nonconstant, regardless of the low targets and fixed offsets. Orient the two binary variables so their contribution at j is \(x+y\); their mixed second difference in \(F_p\) is one, since \(F_p(n+2)=1-F_p(n)\). The term at k has zero mixed second difference. This remains true if the second variable also changes an incidence at k. The variables can be chosen by flipping two stubs within their own groups to preserve parity.

In particular, under the theorem's row-parity and credit hypotheses, the contrast between any two rows j,k is nonconstant whenever an independent high shift exists everywhere in the third row i. To prove the contrast claim, if some group permits a change by two in j or k while holding the other rows fixed, use that change. Such a change is possible whenever a cross group has at least two stubs at one of these rows, or a private group there is not a rigid odd two-stub group. Otherwise all cross incidences in j and k have capacity one per group, and all their private groups have even size and fixed counts. Their numbers of cross incidences are therefore even and at least two. The positive cross credit of i gives a group connecting i to one of j,k. Toggle that row's incidence and an i incidence together, holding the other contrast row fixed. There is a second group at the toggled row. The mixed-difference criterion proves nonconstancy.

Thus any coordinate capacity at least three immediately proves the theorem, since the coordinate has both high options at every compatible fixed parity and other-coordinate profile. A private even two-stub group likewise proves it.

## 3. Conditional shifts from capacities of two

We may henceforth assume all coordinate capacities are at most two and all private groups are rigid odd two-stub groups. Discard these fixed contributions into the offsets. Every cross group with capacity two at row i can supply a high shift at i by setting its two i bits equal and meeting its parity on the other rows. Call this a conditional shift.

If two different groups have conditional shifts in distinct rows, choose both independently and obtain universality. If one group has capacity two in two different rows, its two shifts can be chosen together unless it is exactly \(D=(2,2,0)\), up to row permutation, with odd prescribed parity. The exception has a shift at either occupied row separately, its other count then fixed at one. If another group supplies any conditional shift, choose D's shift at a different row, so again we are done.

In the remaining D case let i be the third row. Its cross occurrences are even and at least two, and all have unit capacity. Pick a group containing i and another row j. In that group toggle i and j, holding the remaining row k fixed. There is another independent occurrence at i, so by the mixed-difference criterion the contrast of i and k is nonconstant, independently of fixed offsets. Choose D's conditional shift at j (its contribution at k is the fixed count one). The two possible contrasts, together with the independent j shift in D, yield all four relative classes.

It remains to consider conditional shifts occurring at just one row i, in groups of capacity vector \((2,1,0)\) or \((2,1,1)\) with i the doubled row. All j,k cross capacities are unit.

First suppose there is a \((2,1,0)\) group G, with the single stub at j. In its even-i sector G gives a high shift at i and fixes its j bit. If any other group links i to k, we can toggle a k stub independently of j there, and k has another independent occurrence (its cross count is even and positive). The contrast of j,k is nonconstant with G's sector fixed. Otherwise all k occurrences are unit pairs to j, and there are at least two. The cross credit of i is at least two while G supplies only one, so another group links i to j. Toggle j and i in that group, holding k fixed, and use one of the k-j unit pairs as the second independent j occurrence. The contrast is again nonconstant, and G's high shift at i gives universality.

Now all conditional groups are of type \((2,1,1)\). Choose one G. In its even-i sector its j,k bits form a signed unit pair with sign P, and i has an independent high shift. If any other cross group involves i, it provides a j or k toggle independent of the other contrast row. The toggled row has another occurrence, since its total cross capacity is even, and the contrast is nonconstant with G in its even-i sector. Hence the only remaining shape has no other cross group at i. Apart from G, every cross group is a unit pair j-k. Their number N is odd and positive, because G supplies one stub at each of j,k and the total capacities there are even.

For this shape write the pair bits at j as \(x_\ell\) and those at k as \(x_\ell\oplus s_\ell\) (\(\ell=0,\ldots,N\)), with pair zero the contribution of G. In G's even-i sector the contrast is an affine function of the independent \(x_\ell\), with linear coefficient
\[
 \sum_m s_m+s_\ell+p_j+p_k\bmod2
\]
at \(x_\ell\). This follows by expanding the binomial formula in Section 1; the cross terms cancel. If nonconstant, the independent high shift at i completes the argument. If constant, all signs equal some s, and since N+1 is even the condition is \(p_j\oplus p_k=s\).

Switch G to its odd-i sector (i count one). This flips exactly \(s_0\). Let X be the sum of the other j bits, Y the sum of the other k bits. Since N is odd, \(Y\bmod2=(X\bmod2)\oplus s\). Choose the other bits so \(X\bmod2=p_j\); then \(Y\bmod2=p_k\). The identity
\[
F_p(n+1)\oplus F_p(n)=1 \quad\Longleftrightarrow\quad n\bmod2=p
\]
shows that flipping pair zero's k incidence changes the contrast to its opposite. Moreover varying \(x_0\) now changes both j and k highs, since their other-count parities are p_j,p_k. Thus in this odd-i sector we get both relative profiles of the previously missing contrast (i's count is fixed one). In the even-i sector the i shift gives both profiles of the original contrast. All four are achieved.

This disposes of every conditional shift case, without any restriction on minimum nonsingleton shores.

## 4. Unit triples

Suppose no conditional shift exists. Every cross group is either a signed unit pair or a unit triple \((1,1,1)\). If a rich group exists it is a unit triple, and there must be an even number of triples, because the total capacity sum over the three rows is even. Select two of them and fix all other contributions into the offsets.

Let the two triple bit vectors be \(x,y\), with arbitrary prescribed total parities. The row high after its boundary bit restores low p is
\[
 F_{p_i}(x_i+y_i)=x_i y_i+(1-p_i)(x_i+y_i)\pmod2.
\]
Complement both triple bits in rows with p_i=0. This adjusts the two prescribed parities and translates the high target, reducing the response to the three coordinatewise products of two arbitrary prescribed-parity vectors. Every target modulo common complement has a representative of weight zero or one. To obtain weight zero, choose the two support sets disjoint; if both require odd size, use distinct singletons, otherwise use an empty support whenever even. To obtain the singleton at row i, put i in both supports, and satisfy their remaining parity on the two other rows by disjoint choices. Thus every relative profile is achievable. This proves the rich-group theorem completely.

## 5. Exact pure-pair frontier

If no rich group and no private even pair exists, all variable groups are signed unit pairs. Write \(m_{01},m_{02},m_{12}\) for the multiplicities of the three row pairs. Their parities agree since all three row degrees are even. The cross graph is connected by the credit condition.

If all multiplicities are even, at least two row pairs have multiplicity at least two. Two pairs of the same sign can be set in tandem to toggle the highs at both their endpoints. Two opposite-sign pairs can instead be set in tandem to toggle just one endpoint, and either endpoint can be chosen by choosing their starting bits. For two distinct row pairs these relative high toggles can always be chosen independent (if both are uniform signs the omitted rows differ; if one is mixed it has two choices). The pairs are disjoint groups, hence the four relative profiles follow.

If all multiplicities are odd and one is at least three, choose two of the same sign in that row pair ij. Their tandem toggle shifts both highs, independently of the remaining pairs. The remaining ij pair and an ik pair provide independent i toggles, one holding j fixed. The contrast of i and j is therefore nonconstant; the tandem shift then gives both relative profiles for each contrast.

The only case left is exactly one pair on each of the three row pairs. If the sign sum is zero, complementing both incident bits at selected rows gauges all signs to zero. At a row with two reserve incidences this changes its count \(n\) to \(2-n\), with \(F_p(2-n)=1-F_{1-p}(n)\); hence arbitrary-low relative universality is unchanged. The equal-bit triangle with one free crossing bit per vertex is universal by the elementary common-phase triangle identity proved in [A84's cut repairs](analytic-cut-repairs-agent84.md), Section 3 (and PathTriangle84.lean).

An odd sign sum gauges to a single negative pair. It really can fail: choose sign zero on 01 and 02, sign one on 12, and all p_i=0. With pair variables \(x,y,z\), the three highs are \(x\lor y,\ x\lor z,\ y\lor\neg z\). They cannot satisfy \(h_1=h_2\ne h_0\): if h_0=0, x=y=0 makes the other two opposite; if h_0=1, requiring both other highs zero is impossible. This proves the exact stated frontier.

## 6. Application to both three-star cut orientations

In the signed no-virtual local model, suppose a minimum nonsingleton root three-cut consists of three distinct active edges forming a star. The leaf shore has three marked rows, each with one crossing bit; all nonloop degrees are odd, so their reserve capacities are even. The internal root-cut lower bound two gives the cross credits of Section 1. The leaf shore's unmarked-root groups have at least three stubs; marked-marked pairs and loops have two. If there is an unmarked root there is a rich group, so Sections 1–4 give all relative highs for the prescribed uniform middle on the leaf shore. If there are exactly three roots, minimum distinct active degree forces the marked triangle of equal-bit pairs. Fix any extra reserves into offsets and apply the equal-bit triangle identity directly. Thus no enumeration over the 512 inner-type triples is needed either.

The center shore has unmarked roots (the shore is nonsingleton). At least one one-row group there has >=3 stubs, giving either high at the consistent center low. Set the leaf crossing bits from their prescribed lows and then the center high to the common transformed high of the leaves. Aggregate parity guarantees its low; both shores extend by tree parity completion. The odd-shore middle flip repairs every crossing comparison and preserves the others.

This works for either orientation (minimum shore center or leaves), with arbitrary offsets and signed reserve groups. It replaces the finite response parts of [A108](minimum-threecut-response-agent108.md), [A36](two-active-mincut-agent36.md) Section 5, and [A101](minimum-nonsingleton-repair-agent101.md) Section 2; their root-shore geometry and other cut orientations are unchanged.

[StarThree84.lean](../sims/StarThree84.lean), Lean 4.36.0-rc2, proves the unbounded arithmetic shift, step, and mixed-difference identities with propext and Quot.sound, and the two-triple relative response identity axiom-free. The full graph proof above is analytic, not claimed end-to-end kernel checked. The earlier finite mask certificates remain valid independent regression tests. No original verified-problem count change.
