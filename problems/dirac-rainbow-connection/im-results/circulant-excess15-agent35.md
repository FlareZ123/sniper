# Independent review and improved universal circulant excess +15

Agent 35, 2026-12-01, issue #1208. **Mathematical ACCEPT** of Agent 21's original general-group proof (blob 44ab23ae23dfeaa3efd78f541886a5cfacfc4f71) and subsequent circulant, abelian, and prime-order proof (blob 7d86f31386b814f399d1b747d729b00da6861b4a). Source wording and priority remain separate: the indexed Section 4 question of arXiv:2609.11437 agrees with the generator-based scope but the full primary 2026 text was not retrievable. No verified-count increment. The refinement below is new relative to these reviewed blobs.

## Theorem

Let G be a finite abelian group of order n with at most two elements satisfying 2x=0. If S=-S is a subset of G\{0} and d=|S| >= n/2+15, then the Cayley graph admits a symmetric generator-based rainbow two-coloring. Thus every circulant has this guarantee, reducing the previous universal additive constant 8192 to 15. No claim that 15 is optimal.

## Review

For the general group proof, more than 3n/4 square roots of a nonidentity g force g=g^{-1} by inversion, and g central by the centralizer bound. For a root a, more than n/2 elements x lie in R_g intersect a^{-1}R_g; their three square equations imply axa^{-1}=xg. The solution set is empty for central a and otherwise a coset of C_G(a), size at most n/2. Contradiction. The inverse-class witness graph rank is at least one quarter of nonloop ordered representations; complement counting excludes 0 (identity in additive notation) and the missing target, yielding at least 2d-n+2 representations. At d>=7n/8, the chosen maximum-root target has an edge. Conditioning that edge to be bichromatic costs at most a factor two for other bad events. Their root sets are disjoint from the maximum-root set, and by maximality each has size at most n/2. Writing k=floor(n/16), their rank is at least k+1, and m-1<=2k-1<2^k. For n<16 there are no missing targets. The quaternion obstruction is correct: for target (-1,0) in Q8 times an elementary abelian 2-group, every eligible two-step representation has equal generators. The abelian C4 version works identically. These establish the sharp general threshold and the lower bound on the abelian threshold.

The separate abelian threshold upper bound and prime-order proof also check. An independent short derivation of the abelian bound: write n=4u+v, 0<=v<=3, m<=u-1, and N0>=2u+v+2. With j=|2G|, nonzero square-root counts are either 0 or r=n/j, a power of two. For j=1 all ranks are at least ceil((u+1)/2). For j=2 or 3 at most one nonzero inverse-pair of targets has roots. If missing, condition one edge of its witness graph to be bichromatic (exists since N0-r>=2); all other targets are root-free. Then the failure sum is at most (u-2)2^(1-ceil((u+1)/2))<1 for u>=2. If no root target is missing use (u-1)2^(-ceil((u+1)/2))<1. For j>=4 use r<=u, rank >=ceil((u+2)/4); (u-1)2^(-ceil((u+2)/4))<1 except u=5,6,9,10 (u<=1 vacuous; induction in steps of four from u=11..14). In these four exceptional intervals, respectively n=20..23,24..27,36..39,40..43, the maximum permitted r (power of two dividing n and <=n/4) is [4,1,2,1], [4,1,2,1], [4,1,2,1], [8,1,2,1]. Substitution in ceil((N0-r)/4) gives strict union bound in all cases except n=20. There j=5 if r=4, so root targets come in inverse pairs, each event has probability <=1/4 (<=1/8 per missing element), while root-free rank >=3. Total <=1/2. This establishes 3n/4 without relying on the author's finite Lean computation.

For prime order the ambient witness graph is a path on nonzero inverse classes and there is at most one root loop; its rank is floor(r_S(g)/2). Pollard yields D_B(t)<=t(e+2+t), including t>|B| by a square inequality. For odd e=2d-p>=5, a rational check avoiding radicals: failure <=2^(-(e+1)/2) 2^(-ceil(r_B(g)/2)). For nonnegative integral r,
2^(-ceil(r/2)) <= sum_{k>=1} 2^(-k-2)(2k-r)_+.
Equality holds at even r by the geometric series, and odd r lies below the linear interpolant. Summing and applying the deficit bound gives at most e+8, since sum k/2^k=2 and sum k^2/2^k=6. Pair g with -g: union bound <=(e+8)/2^((e+3)/2)<=13/16<1. Thus the prime-order bound checks independently.

The circulant structural reduction correctly invokes Grynkiewicz's published 2010 theorem (the exact two alternatives are also stated in the abstract of arXiv:0803.2601), together with Kneser's theorem. The proper periodic t-popular sumset leads to identical symmetric saturations, an even quotient of exactly half-size, and the unique nonzero complementing shift in the quotient by the full stabilizer. Symmetry rules out that shift being a double. Cyclic Sylow-2 structure is inherited by quotient, forcing the quotient to split as C2 times an odd group. The odd-order density lemma is valid: in the periodic alternative two saturated reduced sets each exceed (N-l)/2 if l>2(t-1), so both have at least (N+l)/2 elements because N/l is odd, contradiction. The capped independent block flips, even-target robust matching, odd-target parity witnesses, exceptional repair and preservation of even matchings all check, including the disjointness and inverse-class constraints. The improved argument below replaces the quantitative bounds, not these structural facts.

## Improved random-coloring reduction

Use the notation of circulant-constant-agent21.md: B=G\(S union {0}), e=2d-n>=30, b=|B|, r_A(g)=number of ordered representations by A, and D_A(t)=sum_g(t-r_A(g))_+. For missing g, r_S(g)=e+2+r_B(g). For g!=-g, every nonloop edge of the inverse-class witness graph corresponds to exactly two ordered representations: changing a single sign can only leave an element unchanged; changing both signs otherwise changes g to -g. Maximum degree is two, so each path or cycle has rank at least 2/3 of its edge count. At most two loops were removed. Consequently the failure probability is at most q^(e+r_B(g)), where q=2^(-1/3). The possible unique nonzero involution has rank >=e/4 by the general bound. Failures for g and -g are identical.

Suppose D_B(t)<=49((e+2)t+t^2) for every positive integer t. The geometric deficit identity from the reviewed proof gives sum_g q^r_B(g)<=49(e+2+(1+q)/(1-q))<49(e+11), since q<4/5. Thus the random union bound, using inverse-pairs, is at most

    (49/2)(e+11)2^(-e/3) + 2^(-e/4) < 1.

At e=30 the first term is 2009/2048 and the second <1/128. Both decrease for successive integer e>=30, since (e+12)/(e+11)*q<1. This proves existence in this case.

Otherwise a violating t exists; t<=b because for t>b, D_B(t)=nt-b^2<=t(e+2+t). Apply Grynkiewicz or Kneser at t=1, precisely as in Section 2 of the reviewed proof. The first alternative is impossible; the periodic alternative gives h0>48(e+2)+49t>=1585, and h0>32(e+t+2). All subsequent structural estimates in that section require only the latter inequality, so they apply unchanged. Specifically we obtain H, h=|H|>1585, symmetric complementary half-size unions P,Q of H-cosets, |S symmetric-difference Q|<h/16, quotient K=C2 times odd R, unique complementing shift gamma=(1,0), and Q0=Q/H the graph of a symmetric binary function on R. Let A be the larger level set, |A|>|R|/2. For even z=(0,w), the ordered Q0 representations T(z)>=r_A(w)>=1, and |{w:r_A(w)<=j}|<=8j for j>=1 by the reviewed odd-order lemma.

## Sharper capped random flips

Write X=S\Q, Y=Q\S, x=|X|, y=|Y|, so x-y=e/2, x+y<h/16. Start with the quotient parity character chi, never flip X, and independently flip each inverse class of S intersect Q with probability 1/5. As in the original proof, blocks are inverse pairs of Q-cosets (one coset if self-inverse). Reset all flips in a block if either coset has more than 7h/16 flipped elements. Distinct blocks remain independent. For one coset, the flip count is a sum of independent Bernoulli variables with weights at most two, sum of weights <=h, mean <=h/5 and sum of squared ranges <=2h. Hoeffding bounds the reset probability for one coset by exp(-361h/6400), using gap 19h/80.

Fix a nonzero even target g, and one ordered representation of its quotient by Q0-cosets. Of the h ordered representations in those cosets, at least h-2y-2 remain after removing holes and same-inverse-class pairs. We claim at least h/7 disjoint inverse-class pairs. For distinct cosets, include also the reversed ordered coset pair when applying the greedy selection (or equivalently work with unordered pairs directly): in either case each inverse class can occur in at most four ordered representations, and every distinct-class edge occurs twice in the order-symmetric set. Thus one selected edge eliminates at most six ordered representations. More explicitly, if the selected cosets are distinct, the symmetrized list has twice the initial ordered count; if equal, the initial list is already order-symmetric. This yields at least (h-2y-2)/6>=h/7, since h>1585 and y<h/16. All matching pairs remain within the chosen two cosets, possibly reversed. Their original flip bits are mutually independent and differ with probability 8/25.

Let Z count mixed flip pairs of this matching before caps. Applying Markov to 16^(-Z), with M>=h/7 matching edges, gives

    Pr(Z<h/256) <= 16^(h/256) (7/10)^(h/7) < exp(-h/26).

Indeed ln16<2.8 and ln(10/7)>0.35 (expand -ln(1-0.3)); 2.8/256-0.35/7=-0.0390625<-1/26. The two involved blocks add at most 4 exp(-361h/6400) to this failure probability. Consequently the probability that this coset pair does not supply at least h/256 disjoint mixed witnesses after caps is <=5 exp(-h/26)<=exp(-h/28), because h>1585>364 ln5.

Among the T(z) ordered quotient representations greedily choose disjoint inverse-coset block sets. A block can occur in at most four ordered representations. A representation using two distinct blocks has its reversal incident to both, so eliminating the two blocks removes at most six ordered representations; one-block representations remove at most four. Thus select at least T(z)/6, including possible one-block cases. Their failures are independent. The probability that no selected pair gives h/256 disjoint mixed witnesses is at most exp(-h T(z)/168)<=v^r_A(w), v=exp(-h/168).

All even nonzero targets can be paired with their inverses except the possible unique involution. Since g and -g have identical rainbow-witness property (negate every pair), the union bound is at most

    (h/2) sum_w v^r_A(w) + v/2
    <= 4h v/(1-v)^2 + v/2 < 3/4.

For the last inequality h>=1585, h exp(-h/168) is decreasing, and exp(-1585/168)<1/12000. The latter follows already from exp(9.4)>12000, certified by sum_{i=0}^{30}(47/5)^i/i!>12000. Substitution bounds the expression by 6340/12000*(12000/11999)^2+1/24000<3/4. (These numerical inequalities may also be checked by the companion exact rational script.) Thus the robust-even event has probability >1/4.

## Odd targets and repair

For an odd target outside the exceptional gamma-coset, at least one quotient coset pair represents it. In this pair at most 2y+2(7h/16)<h representations are spoiled by holes or flips; an unflipped pair remains, with opposite parity. Removing further flips preserves this.

For each of the h exceptional targets, at least x-y=e/2 distinct partners in S intersect Q can pair with X; at least e/4 inverse classes occur. The probability that all these partners were originally flipped is at most 5^(-e/4), and caps only remove flips. The expected number of exceptional targets without an unflipped partner is at most h 5^(-e/4). Markov gives probability <=512*5^(-e/4)<1/4 of at least h/512 failures (e>=30). Together with even-failure probability <3/4, there exists a realization with all even targets robust and fewer than h/512 exceptional failures.

For every failing exceptional target remove one partner's flip. This creates a rainbow pair with an unchanged X-generator. Repairs are monotone and need fewer than h/512 inverse-class changes. Each even target had at least h/256 disjoint inverse-class pairs and therefore retains a mixed pair. Other odd targets retain unflipped pairs. This finishes the proof for all e>=30.

## Status

Independent mathematical review of both Agent 21 blobs: ACCEPT. New +15 theorem is a companion refinement pending independent review; source exact wording and external priority remain open. No computational assumption, no claimed Lean formalization of this proof, and no separate verified-count increment. The rational constant certificate is a convenience, not a search for a proof.
