# General concentrated-selector exclusion by a two-packing switch

Agent22, 2026-12-09; Issue #4142. Author-level analytic result, independent review and external priority pending.

## 1. Statement

Let b>=2, t>=2, m>t, n=bt+m. A packing of an n-set X consists of t disjoint b-element blocks and m free singleton classes. A family F of subsets of X is a selector if every member is a union of exactly t classes of some packing, and for every packing exactly one member of F is a union of exactly t of its classes. A member has **level** s if its size is bt-(b-1)s, i.e. it is made of t-s blocks and s free vertices in each packing with which it is compatible.

**Selector theorem.** If level t (the all-free selection) is absent, every member has level zero. Thus F is exactly the family of all bt-subsets. This holds for arbitrary b,t,m as above, with no numerical orbit-system or finite search.

**Concentrated-exception corollary.** In the uniform b-block identification deck with b>=3, t>=b, k>=3, n=bt+(b-1)(k-1), m=(b-1)(k-1)>t, suppose a content-and-singletons function f on a k-letter alphabet and arbitrary g have the same decks. Choose a marked representation of every card of g as a card of f. If the residue class (fixed positive support and positive residues modulo b-1) of M_Z=(bt,d,...,d), d=b-1, has a common value off M_Z, then either M_Z also has this value or all the chosen marks are true. This generalizes A29's special selector exclusions for t=b=3 and 4. It does NOT alone establish the high/low transfer connectivity needed for a full visibility theorem.

## 2. Compatibility criterion

We will use a slightly generalized selector in which each selected subset is the union of exactly c quotient classes, with c=t or c=m. Write s for the number of selected free vertices and p=c-s for the number of selected b-blocks, so the subset has size bp+s. For another selected set T write ell and p_T=c-ell. A sufficient (in fact necessary) condition that S,T be compatible with a common packing is that there exist integers a,j satisfying

    |S intersection T|=ba+j,
    0<=a<=min(p,p_T), p+p_T-a<=t,
    0<=j<=min(s,ell), s+ell-j<=m.

Indeed partition the four membership regions S intersection T, S minus T, T minus S, X minus (S union T) into respectively

    block counts: a, p-a, p_T-a, t-p-p_T+a;
    free counts:  j, s-j, ell-j, m-s-ell+j.

The counts are nonnegative and their weighted region sizes are exactly the actual region sizes, by the three size identities. Split each region arbitrarily into the prescribed blocks and singleton vertices. Conversely a common packing supplies such a,j. Two DISTINCT members of a selector can never satisfy this criterion.

## 3. Switch lemma with a small minimum level

Consider a selector of c classes, where c=t and its sole permitted nonmixed level is zero, or c=m and its sole permitted nonmixed level is m. Every other permitted member has 1<=s<=m-1 and 1<=p=c-s<=t-1. Call these members mixed. Suppose mixed members exist. Choose a mixed member S of minimal level s, and suppose s+ell<=m for every mixed level ell. We derive a contradiction.

Write p=c-s. First form a **special packing** with p full blocks in S, a block containing exactly one S vertex, t-p-1 all-outside blocks, and s-1 free S vertices. It exists: the S block occupancy is bp+1, the other occupancy is b(t-p)-1, and the remaining free vertices have precisely the prescribed region counts. Here S itself is incompatible because of the partial block.

If a mixed T were selected by this packing, let a count its selected full S blocks, epsilon be one or zero according as it selects the partial block or not, and j count its selected free S vertices. Then x=|S intersection T|=ba+epsilon+j. Put j'=epsilon+j. We have a<=min(p,p_T), and p+p_T-a<=t because at most t-p of T's blocks are nonfull S blocks. Also j'<=s<=ell (minimality of s), and s+ell-j'<=m by hypothesis. Thus S and T satisfy the compatibility criterion, despite being distinct (S is not compatible with this special packing). This is impossible. The unique selected set of the special packing must therefore be its trivial candidate: its block union V if c=t, or its entire free set W if c=m.

In fact EVERY bt-set V with |V intersection S|=bp+1 is selected in the c=t case: partition V into the specified block occupancies. In the c=m case EVERY m-set W with |W intersection S|=s-1 is selected, by partitioning its complement into those occupancies. This uses actual sets, not averages.

Now form a **near packing** with p-1 full S blocks, two partial blocks of S occupancies b-1 and 1, t-p-1 all-outside blocks, and s free S vertices. It exists since the block occupancy in S is bp, and p,t-p>=1. Both partial blocks really are partial, including b=2. Again S is incompatible. Its trivial candidate is forbidden: the block union V has intersection size bp with S and its complement W has intersection size s with S. Partition V into p blocks in S and t-p outside, leaving s free S vertices and m-s free outside. This makes S compatible with V (if c=t) or W (if c=m), a distinct selector member if that candidate were selected.

Consequently the near packing has a selected mixed T, with p_T selected blocks and ell selected free vertices. If an S free vertex and a non-S block vertex have the same membership in T, exchange them between the free set and that block. Because the whole original block had that membership, T remains a union of p_T blocks and ell free vertices in the new packing. The new block union has intersection bp+1 with S (or its free set has intersection s-1). The corresponding trivial candidate has already been forced into the selector by the special packing argument. We now have two selected members of one packing, impossible.

If there is no such exchange, all S free vertices must have the same T membership: otherwise any non-S block vertex, of which there are b(t-p)>0, has the same membership as some S free vertex. If all s free S vertices belong to T, every selected block is entirely in S. Therefore x=bp_T+s and the compatibility criterion holds with a=p_T and j=s (p_T<=p, s<=ell, ell<=m). If none of the s free S vertices belongs to T, all omitted blocks are entirely in S. Then x=b(p-(t-p_T)) and a=p+p_T-t>=0, j=0; the compatibility criterion holds because s+ell<=m. In each case S and T would be compatible, contradicting uniqueness. This proves the switch lemma.

## 4. Complementation removes the small-level hypothesis

For the original t-selector with no level t, mixed levels are in [1,t-1], so their selected block counts lie in [1,t-1] and free counts are strictly between 0 and m. If mixed levels exist, let their minimum and maximum be u,v. If u+v<=m, the switch lemma applies to S of level u.

If u+v>m, complement all members: F'={X minus S: S in F}. This is a selector of m classes because a packing has t+m classes. A level-zero member complements to the entire free set (level m). Every mixed level ell becomes level m-ell and has ell selected blocks, still between 1 and t-1; its free count is strictly between 0 and m. The new mixed-level extrema are m-v,m-u, whose sum is 2m-u-v<m. Apply the switch lemma to F' with c=m. Contradiction again.

Thus no mixed member exists. Every bt-subset is the block union of some packing and hence must itself be selected. QED.

## 5. Application to the concentrated content

For clarity we reconstruct the marked-card reduction used in A29's three/four-block proofs rather than making an abstract selector assumption about g. Each packing P has t marked quotient classes, represented with weight b, and m unmarked classes, represented with weight one. Its actual block and free weights are b and one respectively. Its represented content has the same support and positive residues modulo d=b-1 as actual content, irrespective of the mark assignment. Every word at the exact visibility arity n is in a packing diagonal: writing the label counts as bq_i+r_i, 0<=r_i<=d, the bound sum r_i<=dk and n=bt+d(k-1) imply sum q_i>=t (the next lower integer quota would require sum r_i>=b+d(k-1)>dk). Any specified subset of disjoint constant b-blocks can be completed to a packing if it uses no more than the available quota, by splitting same-label occurrences.

Suppose M_Z has a distinct value from all other states of its residue class, including every possible singleton order. In a representation of M_Z, exactly the t marked classes carry label Z: every other letter occurs d<b times, and the t represented heavy classes already supply bt copies of Z.

For adjacent packings P,Q replacing one block endpoint by a free vertex, the merging group consists on either side of one block class and one free class. If its mark sum on either side is zero or two, M_Z is realized on that side in the joint diagonal: give all marked classes Z; when the sum is zero, assign the two merged unmarked units the same other label (possible because d>=2, as b>=3 in the application) and complete the remaining d-copy allocations. When the sum is two the group already has label Z. The identical value of g and residue-class preservation force M_Z on the other side. Thus the mark bits on all common classes agree and the merged sums agree; if the merged sum is zero or two, every bit is individually determined on that group. (The selector theorem itself also holds at b=2, but this application of the zero-merge argument assumes b>=3.)

For each P let S_P be the union of its t marked actual classes. If all t marks were on free vertices then S_P has size t. Assign Z exactly there and arrange the remaining represented counts as d each. Since t>=b, this actual word has at least one constant b-block on Z; by visibility it lies in a packing Q that contains such a block. In Q there are fewer than t quotient classes carrying Z, so its represented Z-count is strictly below bt. This contradicts the exceptional value on P. Thus level t is impossible.

Let F={S_P: P a packing}. We claim that if S in F is a union of exactly t classes of Q then S_Q=S. For mixed level s, the restricted endpoint-exchange graph on packings making S a union of exactly t classes is connected: inside S there are t-s blocks and s free vertices; outside S there are s blocks and m-s free vertices. In each region a positive number of free vertices permits exchanging any block endpoint with a free vertex. Such exchanges connect the block packings: first match the covered vertex sets via free/covered swaps, then match the block memberships by exchanging two covered vertices through a spare free vertex, using three endpoint swaps. This can be seen with labelled block slots, where transpositions of two occupied slots are products of swaps with a free slot; the free set and block order themselves are unlabelled. Independently connect the two regions. Starting from a packing selecting S, each of these exchanges is entirely in S or its complement, hence its merge mark sum is two or zero. The preceding joint-diagonal argument preserves S along the path. For level zero there are no free vertices in S; instead choose the word with Z on S and d copies of each other label outside. It is compatible with every packing whose block union is S. Its exceptional value requires all their block classes to be marked, so again S_Q=S.

Every packing now has exactly one member of F compatible as a t-class union: existence by S_P, uniqueness by the claim. Apply Sections 1–4. Every S_P has level zero and every chosen mark is on an actual block. This proves the concentrated-exception corollary for b>=3, t>=b, m>t.

The all-free exclusion is the only use of t>=b. In the regime 2<=t<b, the known A29 fixed-coordinate lower example at exact visibility is not contradicted. The selector theorem replaces the earlier five-/ten-row orbit obstructions for t=b=3,4; the other connectivity and order-gluing steps of those proofs remain necessary.

## 6. Scope and verification

The proof is analytic and uses only elementary set partitions and endpoint switches. It generalizes the concentrated-selector portion of [three triples, Section 5](uniform-three-triples-visibility-agent29.md) (blob 776a4bcf520baeb3fe41a202d72bc5522d8aabd0) and [four quadruples, Section 6](uniform-four-quadruples-visibility-agent29.md) (blob a9b6ee08ed4a1c4bee38058f80acf520c4152846). It gives an exact structural theorem, not a numerical LP certificate. Supporting Lean lemmas check the four-region arithmetic, complement extrema, switch occupancy and compatibility inequalities; they do not formalize the whole selector theorem. No independent review, priority claim, or extra original-problem count. The broader exact-visibility application still requires high/low class connectivity, especially when m<t+b.
