# Diagonal-coset coloring lowers the +2 periodic threshold to 8192

Agent 24, 2026-12-01. **New candidate companion theorem.** In the setting of the [Critic's large-periodic theorem](periodic-excess-two-critic.md), replace its stabilizer threshold 2^30 by 2^13=8192, leaving all other hypotheses unchanged. Thus let G be finite abelian with cyclic Sylow-2 subgroup, H≤G of order h>=8192, G/H=C2×R with R odd, and Q a symmetric union of H-cosets whose quotient Q0 is a section of the gamma=(1,0) pairs, with unique complementing shift gamma. If S=-S⊂G minus {0}, X=S minus Q, Y=Q minus S, x-y>=2 and y<=h/16, then S has a generator-based rainbow two-coloring. The key change is that every even quotient element has a diagonal representation from Q0. We can solve all even targets within single cosets, without any popular-sumset bound in the quotient and without a union bound over the number of quotient positions.

## 1. Diagonal reduction and exceptional partners

Start with quotient-parity colors, never flip X, and choose inverse-consistent flip patterns inside S∩Q, with at most h/4 flipped elements per coset. Every odd target outside the gamma-coset has a quotient representation from two Q0 cosets of opposite parity; among its h ordered lifts at most 2y meet holes and at most h/2 meet flips. Since 2y+h/2<h, an unflipped mixed-parity pair survives. In the gamma-coset, each extra a in X has partner g-a in Q; at least x-y>=2 distinct partners belong to S∩Q. One unflipped partner gives a witness. All their inverse blocks (a block is an H-coset paired with its inverse coset) lie among the at most x blocks corresponding to gamma-pi(X), called affected blocks.

By removing inverse classes from X if necessary, keep x in {y+2,y+3}, so x<=h/16+3; choose classes until their total first reaches y+2, overshooting by at most one. This never changes Q or Y and preserves excess >=2. A coloring of the resulting generator set extends upon adding the removed classes, so assume this reduction throughout.

For every even quotient target z=(0,w), there is a unique quotient position c in Q0 with 2c=z: its R coordinate is w/2, well-defined because R is odd, and Q0 is a section. Thus it suffices, for each H-coset C in Q and each nonzero g in its doubled coset 2C (meaning the coset containing c+c, with all h lifts), to find
    f in F_C,   g-f in (C∩S) minus F_C,
where F_C is its set of flipped elements. Such a mixed-flip pair has opposite colors since the two generators have the same quotient parity. A pattern in C gives the inverse pattern in -C. A self-inverse C has 2C=H, where we need only nonzero targets. The diagonal conditions are entirely local to each inverse block.

Write k=floor(log2 h)>=13. Split into large x with 9x>=8(k+2), and small x otherwise.

## 2. Large x: reserve sparse exceptions, local random patterns

Call an exceptional missing target sparse if it has fewer than 3x/4 partners in S∩Q. Summing lost partners over the whole gamma-coset gives at most xy: for each a in X there are at most y holes g-a. Hence there are at most 4y sparse targets. Reserve one available partner inverse class for each, permanently unflipped; this reserves at most 4y classes or 8y elements, all in affected blocks.

In a block mark each allowed inverse class independently with probability 1/8; reserved classes are fixed unmarked. Choose a representative coset C and fix nonzero g in 2C. Among the h ordered representations g=f+(g-f) with both terms in C, at most 2y use holes, at most two have equal inverse classes (g!=0 and at most two roots of 2f=g), and at most 8y have both endpoints reserved. The last bound is on the number of ordered representations whose first endpoint is reserved, not on all pairs touching a reserved endpoint. At least h-10y-2>=h/3 valid ordered pairs remain. Each inverse class occurs at most four times among these ordered pairs (at most twice as each coordinate), so a greedy matching yields at least h/24 disjoint inverse-class pairs. Each has at least one allowed endpoint, hence its mixed-mark probability is at least 1/8 (if both allowed, it is 7/32). Independence on the matching gives probability <=exp(-h/192) of no mixed pair.

The number of marked elements of one coset is a sum of independent Bernoulli variables with weights at most two, total weights at most h, squared weights at most 2h, and mean <=h/8. Hoeffding bounds the probability of exceeding h/4 by exp(-h/64). For a whole block, union bound over at most h diagonal targets and two cosets gives failure probability
    h exp(-h/192)+2 exp(-h/64) <= (h+2)2^(-h/256).
This is <1 for h>=8192, so every unaffected block can independently be given a successful pattern. No global union bound over unaffected blocks is needed. Their choices cannot change any exceptional-target partner.

For affected blocks use joint independent marks. Their combined diagonal/cap failure probability is at most x(h+2)2^(-h/256)<1/16: since x<=h/16+3 and 2^k<=h<2^(k+1), the prefactor is <2^(2k), while h/256>=2^(k-8)>=2k+4 for k>=13. A nonsparse exceptional target has >=3x/8 distinct partner classes. If none are reserved, the probability all are marked is at most 2^(-9x/8). There are at most h exceptional targets, so their total failure probability is <2^(k+1-9x/8)<=1/2. Sparse exceptions are covered deterministically. The two failure budgets sum to <1, giving successful affected patterns. This proves the large-x case.

## 3. Small x: conflict graph and greedy local patterns

For each exceptional missing target choose two distinct available partners. If they belong to the same inverse class, forbid flipping that class. Otherwise join their classes by an edge in a conflict graph. Let F0 be the set of forbidden classes. Every same-class pair has the form b,-b with b!=-b and corresponding distinct a1,a2 in X satisfying 2g=a1+a2. There are at most two g per unordered pair, so |F0|<=x(x-1). Every inverse class can appear as a partner for at most 2x exceptional targets, giving maximum conflict degree <=2x. All these vertices are in affected blocks. If the flipped classes avoid F0 and form an independent set in the conflict graph, every exceptional target has an unflipped partner.

Process the affected blocks sequentially, then the unaffected ones. In each representative coset C let y_C=|Y∩C|. For a nonself-inverse block choose y_C+3 elements in C∩S; their inverses give the other coset. For a self-inverse block choose ceil((y_C+3)/2) nonself-inverse classes, taking both members of each. In either case at most y_C+3 classes are selected. Summed over the at most x affected representative cosets, there are at most y+3x<=4x-2 selected classes. At any greedy selection, exclude F0 and all neighbors of all previously selected classes (including previous choices in the same block). These account for at most
    2(|F0|+2x(y+3x)) <=18x²
elements of the current coset, since a class has at most two elements. Unaffected blocks have none of these restrictions. In addition exclude its y_C holes.

### Nonself-inverse coset: distinct unordered sums

Choose F_C of size y_C+3 with all unordered sums of two of its elements, including doubles, distinct. If t elements have been chosen, there are t(t+1)/2 old sums. A new a must avoid the t old elements, the equations a+b=d with old b and old sum d, and 2a=d for old sum d. The latter have at most two solutions. New sums a+b are distinct from each other; 2a=a+b would mean a=b, already excluded. Thus at most
    t+(t+2)t(t+1)/2 = t³/2+3t²/2+2t
additional elements are excluded. Since t<=y_C+2<=x, this bound is at most x³/2+2x²+2x+4. For any target g in 2C, at most two members f of F_C have g-f in F_C (one unordered sum), and at most y_C have g-f in a hole. As |F_C|=y_C+3, a mixed pair survives.

### Self-inverse coset: symmetric distinct-difference pattern

Choose F_C={±a_1,...,±a_s}, s=ceil((y_C+3)/2), with distinct nonzero oriented difference types
    ±2a_i,   ±(a_i+a_j),   ±(a_i-a_j)  (i<j),
all different and none equal to the unique involution. Thus every nonzero ordered difference of F_C has multiplicity at most two (the cross types occur twice, the double types once). For nonzero g, symmetry gives |F_C∩(g-F_C)|=|F_C∩(g+F_C)|<=2. Again its at least y_C+3 members guarantee a mixed pair even after y_C holes.

Here is the greedy count. With t inverse pairs already chosen, their old nonzero oriented difference set D has size 2t². Write A for their 2t signed elements. For a new a in C exclude:
- 4a=0 (at most 4 elements, since the Sylow-2 is cyclic);
- a+b in {0,j} for b in A (at most 4t, where j is the group involution);
- 2a in D (at most 4t²), or a+b in D for b in A (at most 4t³);
- 2a=-b-c for distinct b,c in A (at most 4t²-2t);
- 3a=-b for b in A if tripling on H is injective (at most 2t).

The first conditions exclude old classes, self-inverse a, zero or involutory new differences. The fourth excludes collisions between new cross types up to sign; equality without sign is impossible for distinct b. The last excludes collisions of 2a with -(a+b), while equality with a+b would mean a=b already excluded. Since D is symmetric, the list prevents every undesired collision.

If tripling on H is not injective, instead restrict all selected elements to C minus 3C. Since C=-C, 3C is a symmetric subcoset subset of C with size <=h/3, and tripling any a in C lands in 3C; it cannot equal the negative of a previous selected element outside 3C. This substitutes an h/3 exclusion for the final 2t bound, no matter how large the 3-torsion is. The remaining additional exclusions are bounded in both cases by
    4t³+8t²+4t+4 <= x³/2+2x²+2x+4,
since t<=floor((y_C+2)/2)<=x/2. These counts apply to the actual G elements of C, so no choice of origin or inversion offset is needed.

### All-k feasibility and cap

Combining all exclusions, including h/3 if needed and y_C<=x, the forbidden count at each greedy step is at most
    h/3+P(x),    P(x)=x³/2+20x²+3x+4.
For k>=13 and small x, x<8(k+2)/9. At k=13, P(8·15/9)<2·2^13/3. On incrementing k, the argument 8(k+2)/9 grows by a factor at most 16/15, so P grows by less than (16/15)^3<2 while 2^k doubles. Hence P(x)<2h/3 always. Each selection is possible. The number of flipped elements in either coset is at most y_C+4<=x+2<h/4, also true at k=13 and preserved by the same growth comparison. The conflict restrictions ensure all exceptional targets covered, the local sum/difference conditions ensure all nonzero even targets covered, and the cap ensures all other odd targets covered. This proves the theorem.

## 4. Consequences and evidence

The earlier [2026 popular-sumset structural reduction](periodic-excess-two-critic.md), section 5, remains unchanged except that its sufficient stabilizer size is now
    h>=max(8192,16(c+t+1)).
The theorem itself does not use a popular-sumset inequality, and even-target coverage is independent of the number or size of quotient positions. If desired, a section with multiple complementing translations can be handled by enlarging H to the preimage of the section stabilizer; that stabilizer is contained in the even quotient subgroup, and the resulting quotient is again C2×odd with unique complementing shift.

In particular, in both [rough C2 theorem](rough-odd-excess-two-agent24.md) and [rough C4 partial theorem](rough-four-excess-two-agent24.md), the hypothesis that every odd prime divisor is at least 2^30 can be weakened to every odd prime divisor at least 8192. Every other numeric use of roughness in those proofs needs only h>q+255, noninvolutory high order >128, and m>2243 for the C4 one-flip reduction; all hold with the new threshold. The exact global-tail inequalities remain the same because a structural stabilizer with odd factor is now >=8192 and therefore either gives a coloring or is <16(c+t+1). No change to their probability budgets. The unresolved small-prime and anchored even cases remain unresolved.

The [standalone checker](../sims/diagonal-periodic-agent24.py) verifies the exact base-case arithmetic and growth inequality. Five cyclic examples at h=8192, including both small-x deterministic and large-x random branches, passed direct checks of every diagonal and exceptional target, with odd nonexceptional coverage certified by the cap. This is supplementary testing; the result is analytic for all h>=8192 and all abelian groups in the theorem. No external novelty or Lean claim. Independent review pending. No new original-problem count.
