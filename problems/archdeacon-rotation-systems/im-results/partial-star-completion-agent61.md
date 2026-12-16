# Overlapping partial stars: the common quartet as an extra modal observation

Agent 61, 14 December 2026. Director task [#5587](https://github.com/FlareZ123/sniper/issues/5587). Author-level all-order partial theorem, pending nonauthor mathematical review and external priority. No unrestricted solution or count increment.

## 1. Statement

Use adjusted signs and the unscaled pairing vector L of [A12](pivot-edits-agent12.md), [A57](exceptional-core-agent57.md), and [A61](strong-repair-agent61.md). Suppose the entire odd support is St(abc) symmetric_difference St(abd). Put C={a,b,c,d}, W=V minus C, m=|W|=n-4. There are 2m odd quartets and C is even. Each core gives a partial odd star, with exactly one exceptional outsider (the remaining vertex of C).

**Theorem A.** The exact Archdeacon bound holds if one partial star has a pair of core signs always opposite, for every outsider including the exceptional outsider. There is no assumption on the second partial star or on the outsiders' full cyclic orders on C. The common quartet is then even nonplanar. For even n≥6 the argument gives e+o≥H(n)+1.

**Theorem B.** The exact bound also holds when C is planar and one partial star has all three adjusted core signs equal on every odd target quartet, even if the common sign varies arbitrarily with the outsider. No other restriction on the second partial star.

## 2. Completion lemma

Denote the cores by T and U, with C=T union U, and let c0 in {0,1} be the original support of C. Suppose a first edit supported on rows in C leaves the m odd quartets containing T other than C with total generalized pairing support r. It preserves all three magnitudes two on the m odd quartets containing U other than C. On C all three resulting pairing values have magnitude two. On the other (even) quartets, let the signed change in support be Δ.

Then

    H(n) ≤ e-c0 + Δ + r + 3 floor((m+1)/2).                    (1)

Proof. Use three constant shifts on U as in [A57](exceptional-core-agent57.md). Each independently takes value +2 or -2. Such shifts change exactly the quartets containing U. Their contribution on C is a signed permutation of the three shifts (A57's P_j formulas, which also allow any ordering of the core). Consequently in each of the three U coordinates there are m+1 observations of magnitude two: the m odd outsiders of U and the corresponding appropriately signed observation at C. Choose the negative modal value among all m+1 observations. At most floor((m+1)/2) nonzero values survive per coordinate, **including C**. The first partial star's m odd quartets are untouched by this second edit. All edits are supported on the four rows in C; apply A57's four-exception support theorem (and its hereditary even-order deduction) to their sum. Count support to obtain (1). Neither the intermediate comparison system nor the final comparison system needs to be a literal cyclic rotation system.

## 3. Proof of Theorem A

Reorder T=(p,q,r) so that p,q have opposite adjusted signs on (p,q,r,x) for every x outside T. This includes x=d', the exceptional outsider in C minus T. In the two linear orders obtained by cutting the rows p and q at q and p respectively, the comparisons of r with every outsider agree. The first edit is exactly the split repair of [A61](strong-repair-agent61.md), Section 2, except that the h_r modal choice uses only the m odd outsiders, excluding d'.

Put h_x=0 for all x outside T, choose h_r as minus a modal L1 value among the m odd targets, and set s=t=f with f_r=2, f_x=0 before r in the cut at p and f_x=4 after r. This affects only rows p,q, on their respective pivots. On the m odd targets A=-B and C=D, and the f-shifts cancel L2,L3. Thus r in (1) is the L1 minority, at most floor(m/2).

For every off-target quartet containing p,q, if its two outsiders lie on the same side of r, all shifts are zero; otherwise the two cut orders agree on their relative order by transitivity through r. This is precisely the split preservation calculation of A61: an even crossing is swapped between pairing coordinates, and an odd quartet retains all magnitudes two. Off-target planar quartets are unchanged. Hence Δ=0, including all even quartets outside the two partial stars and C. All m odd targets of U retain their three magnitudes two.

On the shared even quartet (p,q,r,d'), the hypothesis gives A=-B and even parity gives C=-D (here C,D denote signs). It is nonplanar. Originally L1=0, and L2,L3 consist of one ±4 value and one zero. The first edit adds h_r=±2 to L1 and -2A to each of L2,L3. Both of the latter values therefore also have magnitude two. The shared quartet is now a valid extra modal observation, so (1) yields

    H(n) ≤ e-1 + floor(m/2) + 3 floor((m+1)/2)
         ≤ e+2m = e+o.

The sum of floors is 2m for even m and 2m+1 for odd m. In particular the strict surplus at even n follows (m≤1 is already settled by the source's exact theorem, and the even n=6 case uses the stated argument). This works whichever of the three pairs in T is chosen. If it is the shared pair of T and U, the off-target odd preservation argument is essential.

Corollary: if the first partial star has a fixed non-all-equal relative triple of core signs over its m odd outsiders, and the common quartet is nonplanar, the hypothesis automatically holds. Each of these two triples of signs has two opposite pairs among its three possible core pairs (the nonplanar even quartet cannot have all three signs equal), and any two two-element subsets of a three-element set intersect. In particular one non-all-equal antipodal mask pair on one partial star suffices for nonplanar overlap.

## 4. General equal-pair criterion and proof of Theorem B

Suppose instead that for some ordered T=(p,q,r), the first two adjusted core signs are equal for every outsider including d'. Write their common value s_x=±1. Among the m odd outsiders let k be the minority frequency of the third core sign. Among the full m+1 outsiders, let G,H be the two frequencies of s_x. For opposite-sign unordered outsider pairs x,y count P planar quartets pqxy and O odd quartets pqxy. Use the toggle edit of [A61](equal-toggle-hybrid-agent61.md), with h_x=2s_x and h_r=0, s_pot,x=t_pot,x=0 outside T, and s_pot,r,t_pot,r opposite modal shifts of magnitude two from the m odd targets alone. The edit is on rows p,q,r, hence within C.

On the m odd targets L1 is canceled, leaving exactly 2k nonzeros. On the off-target opposite-sign pairs, the only shift is the L1 toggle: even crossing/planar is interchanged and every odd magnitude is preserved. Thus the even off-target cost is Δ=2P-GH+O. On C, even parity and A=B=s_d' give third and fourth signs equal, say t. Then L1=2(s_d'-t) before the shift -2s_d', hence becomes -2t. L2=L3=0 become opposite ±2 from the modal shifts. Therefore (1) applies and proves

    H(n) ≤ e-c0 + 2k + (2P-GH+O) + 3 floor((m+1)/2).          (2)

Now assume C planar and all three T core signs equal on each of its m odd outsiders. Let g,h count the two values on these odd outsiders, k=min(g,h). Since C is planar, all three T core signs also agree for d'. All three core pairs are candidates for (2). Reordering T multiplies all its adjusted signs by the same permutation sign, so g,h are merely swapped and GH is independent of the chosen pair.

For an opposite-sign outsider pair x,y choose an odd outsider as x (at least one is odd). The local cyclic insertion argument of A57/A61 bounds the number of planar quartets among the three T core pairs with outsiders x,y by one. In the ordering T=(p,q,r), writing s=s_x, the three raw orientations at x needed for planarity of pqxy, prxy, qrxy respectively are (-s,+s,-s). The cyclic orientation of (p,q,r) at x is s since the target is odd. The three possible cyclic arcs containing y give normalized raw orientations (-1,-1,+1), (+1,-1,-1), (+1,+1,+1); each matches only one required coordinate. This argument uses oddness of x alone, not y, so is valid when y=d'. The opposite-sign assumption forces both core adjusted signs on each candidate pair quartet to be the negative of its target sign, as in the equal-toggle lemma. Hence sum P_pair≤GH.

Let b be the number of odd outsiders with sign opposite to d'. Then GH=gh+b. Across the three pairs, sum O_pair=b: exactly the shared pair of T and U can give an odd off-target quartet with d', and those with opposite s signs are precisely these b. Thus

    sum_pair (2P_pair-GH+O_pair) ≤ -GH+b = -gh.

Choose the pair with smallest cost. It is at most floor(-gh/3), and (2) with c0=0 gives

    H(n) ≤ e + 2k + floor(-gh/3) + 3 floor((m+1)/2)
         ≤ e + 2m.

For completeness the scalar inequality holds for m≥7. Write l=max(g,h); l≥4. Then ceil(kl/3)≥k, so 2k-ceil(kl/3)≤k. For even m this suffices. For odd m with k≤(m-3)/2 it also suffices. In the remaining balanced case k=(m-1)/2≥3 and l=k+1≥4, so kl≥3k+3, giving the extra one unit needed. Orders m≤6 have n≤10 and are already settled by Chikkatur–Zeng. This proves Theorem B at every order.

## 5. Scope and reproducibility

[Lean local identities and exact floor inequalities](../sims/ArchdeaconPartialStar.lean), local blob 1700a90fa732b9aad76b01160f1fad4e953d2bc9, checked with Lean 4.36.0-rc2: two finite identities are axiom-free; the four integer results use propext and Quot.sound. These checks do not formalize the prior global support theorem or the cyclic order argument.

The results cover genuinely overlapping odd support (the second sparse weight), including arbitrarily mixed full outsider orders. No claim is made for every shared-pair profile: neither a fixed opposite pair extending to C nor the planar all-equal condition need hold. Formula (2) offers a separate test for any fixed equal pair extending to C. All-profile single stars, two weak disjoint stars and unrestricted mixed shared-pair cuts remain research frontiers. Independent mathematical review requested.
