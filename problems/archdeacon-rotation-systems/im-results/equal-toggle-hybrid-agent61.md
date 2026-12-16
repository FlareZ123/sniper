# Equal-core toggle and simultaneous hybrid odd-star repair

Agent 61, 14 December 2026, [#5587](https://github.com/FlareZ123/sniper/issues/5587). Author-level all-order analytic extension of [strong repair](strong-repair-agent61.md), using A57's equal-core toggle but adding preservation of off-target odd magnitudes and hybrid interaction analysis. Independent review and external priority pending; no complete unrestricted solution.

## 1. One equal-core pair amid arbitrary other full stars

Let F be full odd triple-stars with pairwise core intersection at most one. For a selected T=(a,b,c), suppose the adjusted core signs A_x=B_x=s_x on (a,b,c,x) for every outsider x, without assuming the third sign C_x equals s_x. Put m=n-3, g=#{x:s_x=+1}, h=m-g, k_C=minority frequency of C_x. Among the gh pairs of outsiders with opposite s signs let P_ab count planar abxy, O_ab count odd abxy. Write e for the original even nonplanar count and o_rest for odd quartets not in F.

**Theorem 1.** There is an admissible simultaneous skew edit proving

    H(n) <= e + 3 o_rest + 2 k_C + 2 P_ab - gh + O_ab
             + sum_{U in F minus {T},j=1..3} m'_j(U),

where the primed minority frequencies are evaluated after the equal-core toggle below and before the independent constant modal edits of the other stars. Every other odd quartet still has three values of magnitude two. In particular replace the last sum by 3 (|F|-1) floor(m/2).

Proof. Use A12's independent pair potentials (unscaled). Set h_x=2s_x, s_pot,x=t_pot,x=0 for x outside T; at c set h_c=0. On the target, A=B=s_x, odd parity gives C=-D, so L1=2s_x and L2=-L3=2C_x. The h-shift cancels L1 for all x. Choose s_pot,c and t_pot,c to cancel the two respective modal values of L2,L3. They are opposite signs of magnitude two, so the residual is 2 k_C, and the induced comparison increment w_c=(s_pot,c-t_pot,c)/2 is even. At outsiders w_x=0. At a,b the edits are arbitrary single pivots, as in [A12](pivot-edits-agent12.md), Theorem 2.

For x,y outside T with s_x=s_y, all pair-potential shifts are zero. If s_x=-s_y, the core cut orders force the adjusted signs at a,b on (a,b,x,y) to be A'=B'=-s_x: in row a the opposite comparisons of c to x,y put them on opposite sides, and in row b the comparisons are reversed because A_x=B_x. The only shift is h_x-h_y=4s_x. If abxy is even, C'=D', so L2=L3=0 and L1 is either zero (planar) or -4s_x (crossing). The shift interchanges these two cases. If abxy is odd, C'=-D', so L1=-2s_x becomes +2s_x; the other two values are unchanged. Thus the original even support changes by exactly 2P_ab-(gh-O_ab), and every off-target odd pairing magnitude remains two. Quartets without ab are unchanged.

Apply the independent three-coordinate modal edits of [A90](matching-edits-agent90.md) to all other selected full stars, now using their post-toggle signs. Since their quartets are disjoint, these do not touch the target and affect no original even quartet. At a,b allow two arbitrary exceptional rows. At every other row, including c, any edits form a matching with even increments (a weak core meets T in at most one vertex). A90's matching stability and A57's four-exception global theorem apply, at odd order and by deletion at even order. Final support counting proves the formula. The one-star version of the toggle is A57; the off-target odd preservation and hybrid use are new.

## 2. All-equal star: exact two-star class and many-star bound

Now assume all three adjusted core signs of T are equal for every outsider (the signs may vary arbitrarily with x). This property is invariant under reordering the three core vertices up to an overall sign, so the same g,h and k=min(g,h) apply to all three possible pairs.

For any opposite-sign outsider pair x,y, at most one of abxy, acxy, bcxy is planar. Here is a direct proof of the A57 local bound that does not assume these three quartets are even. For an ordered T=(a,b,c), put s=s_x. The raw cyclic orientation of (a,b,c) in row x is s, since D_x=-s. Planarity of abxy, acxy, bcxy respectively requires the three raw signs of (a,b,y), (a,c,y), (b,c,y) in row x to be (-s,+s,-s). Indeed the core signs of each of these pair quartets are the negative of the corresponding sign on T+x ordered with that pair first. Reordering (a,c,b,x) introduces one overall minus, while (b,c,a,x) is even. Inserting y into the three arcs of the cyclic core order makes the normalized sign vector one of (-1,-1,+1), (+1,-1,-1), (+1,+1,+1). Each agrees with (-1,+1,-1) in exactly one coordinate. Thus sum_{pairs} P_pair<=gh.

If there are q=|F|-1 other selected stars, each contributes at most two odd quartets counted across the three O_pair: if its core is disjoint from T, none can contain two T vertices; if it shares one T vertex, its only possibilities add one of the two remaining T vertices. The outsider pair must additionally have opposite s signs. Each odd quartet outside F contributes at most once to this count, since it must contain exactly two T vertices. Consequently sum O_pair<=2q+o_rest. Choose the best of the three possible core pairs in Theorem 1 to obtain

    H(n) <= e + 3 o_rest + 2 k + floor((2q+o_rest-gh)/3)
                     + 3 q floor(m/2).                        (1)

**Corollary 2.** If the odd support is exactly two quartet-disjoint full stars and either one is supported on a single antipodal mask pair, the original conjecture holds. In fact it holds if either has an agreeing pair (the preceding strong theorem) or all three core signs always equal. For the latter use (1) with q=1 and o_rest=0. For m>=5, l=max(g,h)>=3, so floor((2-kl)/3)<=-k and the bound is e+k+3 floor(m/2)<=e+2m. Smaller n are covered by Chikkatur–Zeng's exact n<=10 theorem. Thus no restriction on the other star's signs or on one shared core vertex is needed. A single antipodal mask pair always has either an opposite core pair or the all-equal core pattern.

For an arbitrary number of other full stars with o_rest=0, (1) gives a new exact sufficient criterion

    2k + floor((2q-gh)/3) + 3q floor(m/2) <= (q+1)m.

For example, for m even and g=h=m/2 this holds if (3m/2+2)q<=m^2/4. The saving from one balanced all-equal star can therefore cover a number of arbitrary modal stars growing linearly in n. This is a sufficient condition for any existing rotation system meeting the hypotheses, not a claim that every specified star profile is realizable.

## 3. General simultaneous split/toggle/modal theorem

Partition a pairwise-linear family of full odd stars F into S (chosen agreeing pair), E (chosen always-equal pair), and W (ordinary modal). Require all chosen pairs of S and E to be vertex-disjoint. Permit at most four vertices of chosen pairs to belong to other cores in F. The latter is a sufficient exception bound; it may be weakened by counting only rows that actually receive both kinds of edit.

For each S-star apply the split base of [strong repair](strong-repair-agent61.md), with h_c=0 initially (only f=s_pot=t_pot changes). For each E-star apply the h-toggle base of Section 1, with s_pot,c=t_pot,c=0 initially. Compute all base edits from the original rotation system and add them simultaneously. For each E-star let d_T=2P_T-g_T h_T+O_T as above. Let gamma be the sum of corrections over off-target quartets on which two opposite-pair h-toggles are both active: the correction is +2 if originally crossing and -2 if originally planar. Thus gamma<=2 binom(|E|,2).

Then

    H(n) <= e + sum_{T in E} d_T + gamma + 3 o_rest
             + sum_{T in S} m'_1(T) + 2 sum_{T in E} m'_2(T)
             + sum_{T in W,j=1..3} m'_j(T).                    (2)

Here minorities are of the surviving +/-2 coordinates after the base edits. In particular the last three sums together are <=floor(m/2)(|S|+2|E|+3|W|).

To prove the interaction claim, any quartet contains at most two selected pairs, necessarily opposite pairs. If it is not a target, a nonzero split at the first pair implies A=-B and shifts (L2,L3) by (-4A,-4A). A nonzero toggle at the first pair implies A=B and shifts L1 by -4A. For a nonzero split or toggle at the opposite pair (C,D), the exchanged ordering has pairings (-L1,L2,-L3), so its shifts in the original ordering are respectively (0,-4C,+4C) and (+4C,0,0).

* Two active splits require A=-B,C=-D, hence even; their combined shifts negate L2,L3 and leave L1=0. No even cost.
* Two active toggles require A=B,C=D, hence even; combined shift 4(C-A) negates L1. Each alone would toggle support, so their combined cost zero differs from the sum of individual costs by precisely gamma_Q above.
* An active split and toggle force opposite/equal signs on the respective pairs, hence odd. Together they negate all three coordinates. Each individual shift preserves odd magnitude; their coordinates do not interfere.

If a quartet is a target, its own pair is either agreeing or equal. Any other selected pair it contains is opposite, and its own triple cannot be contained by quartet-disjointness. In an odd target with A=-B the opposite pair has C=D, so only another toggle can be active and it merely flips the remaining L1 before the final modal choice. In an odd target with A=B the opposite pair has C=-D, so only another split can be active; it flips both L2,L3 and leaves the target's L1 cancellation intact. The residual L2 and L3 remain opposite. Hence each target retains exactly its designated one or two surviving coordinates, each of magnitude two. All off-target odd quartets likewise retain magnitudes two, and the even support cost is exactly sum d_T+gamma.

Now finish the target-specific modal choices: for S use h_c to cancel a modal surviving L1; for E choose opposite s_pot,c,t_pot,c cancelling modal opposite L2,L3; for W use A90's three independent constant modal shifts. These affect only their own star quartets. The w_c increment for an E-star is even. Outside the chosen-pair rows, all changes are even matching edits (other weak core comparisons and E-third-row edits), since core intersections are at most one. At each chosen-pair row with no other core membership the entire edit is one pivot; at the remaining at most four rows allow arbitrary edits. The same A12/A90/A57 hereditary stability theorem yields M>=H(n). This proves (2). The bound is exact for the specified edits and mode choices, not a claim of universal success.

## 4. Verification and limitations

[Lean](../sims/ArchdeaconEqualHybrid.lean) (local blob 8f12b15a88089afda7b1472557937c93e4470a15), Lean 4.36.0-rc2: seven checked declarations (six finite identities axiom-free; the scalar integer inequality uses only propext and Quot.sound). The cyclic ordering and global ND transfer are analytic. The preceding A61 theorem supplies split identities; A57 supplies the underlying one-star equal-core idea. General single stars with no fixed equal/agreeing pair and two-star systems outside these sufficient criteria remain open. No unrestricted asymptotic improvement or complete-original count change.
