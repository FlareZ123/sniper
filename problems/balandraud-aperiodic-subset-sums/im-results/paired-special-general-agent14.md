# All order-four origin pairs excluded: four repeated layers without an odd-quotient hypothesis (A14)

2026-12-12. **Complete author-level minimum-counterexample exclusion**: in any subgroup/quotient-closed class of finite abelian groups, no lexicographic minimum BGGH counterexample contains both x and -x for an element x of order four. The ambient group and its quotient by <x> may have arbitrary even primary components. This supersedes [the cyclic-four-primary special-pair theorem](paired-special-four-agent14.md) in both scope and method. No new external preprint dependency, no unresolved small-order case within this branch. Independent review and external priority remain HOLD.

## 1. Reserve-completed periods, all ambient orders

Set P0=<x> (order four), t=2x, Q=G/P0, M=|G|, m=|S|, delta=M-|Sigma(S)|, F(n)=1+floor((n+1)^2/4). Use A11 quotient saturation and origin cap, corrected [A87](even-involution-rigidity-agent87.md) (blob bcae128359f9c9fbfd23e29360f7336db4c55c97), and the elementary reserve-completion argument of [A14](paired-special-four-agent14.md) Section 2. In particular Sigma(S) is proper, delta>=1, 0 and all nonzero involutions are absent, F(m-1)<M, F(m)>M/2+1 by the special t-pair, and for every nonzero proper subgroup P of order h and index q, its origin occupancy a satisfies F(a)<h and q F(a)<F(m). The special pair is the complete S intersection P0; its support {0,x,-x} has three elements. Thus every P0 coset contains at least three support points, by saturation. M=4 itself is immediate, so M>4.

For M>=100 the A87 cost-two scalar list restricts all lifts to (h,a)=(2,0),(4,2). For M<100 and 4|M, the exact checker [paired_special_general14.py](../sims/paired_special_general14.py) checks all 2470 admissible scalar rows and gives 42 survivors, again only those two pairs. The hypotheses are precisely the full-coset lift and aperiodic projected residual support z, with c>=m-a-2 nonzero projected residual terms and multiplicity <=h; z>=Q(c,h)=1+(h-r)(F(l)-1)+r(F(l+1)-1), c=hl+r; and all-coset baseline B=max(F(a),h/2). We require z<q and Bq+(h-B)z<F(m). No assumption on the isomorphism type of G or P is made in this scalar test. The additional small-order fact is that every surviving row with h=4,a=2 has m>=11.

For any special pair P0 origin support of size three, *any* two outside distinct terms in one P0 coset, together with the origin support, fill that P0 coset. The same cost-two lift argument then gives h=4=P0 and projected residual aperiodic, because the two origin terms are already subtracted in a. For any full-P0-fiber set containing the reserve translate, the completed period lift also has h=4 and hence period zero in Q. In Q the second special pair projects to an involution, but the pair is removed. If any *other* outside P0 reserve exists disjoint from one of those two terms, the projected involution would contradict aperiodicity of the residual support. Thus if a projected involution term s exists, every outside reserve must contain s.

To finish the reserve existence and eliminate the exceptional situation, first consider the case with no outside t-pair. Reserving {x,-x}, if the period lift is order four then it is P0: a cyclic-four lift with a=2 contains a t-pair not removed, necessarily an outside t-pair if different from P0. In P0 the four-layer estimate with c=m-2 gives 4z>=m^2/4+m+1>=F(m), impossible. So the residual projected modulo <t> is aperiodic and, with no outside t-pair, its distinct nonzero projections give at least F(m-2) full binary positions. Quotient saturation then gives |Sigma(S)|>=2F(m-2)+1>=F(m) for m>=3, contradiction. This proves an outside t-pair exists.

Use any outside t-pair as reserve together with the special origin pair; the completed period modulo P0 is zero by the preceding cost-two argument. The order-four lift row forces m>=11 in the small-order range; for M>=100, the density bound gives m>=14. If there is exactly one outside t-pair, then S has exactly two t-pairs in total. Every P0-coset of j elements has at most two t-pairs, and its occupancy j contributes max(0,j-2) as a lower bound on the number of t-pairs there. After removing the origin and the outside reserve, the residual contains no t-pair, hence each P0 coset has at most two terms. Its aperiodic projected support has z>=1+(m-4)^2/8+(m-4)/2. This gives |Sigma(S)|>=4z+3delta>=4z+3>=F(m) at m>=11 (even the weaker three-layer estimate in Section 2 suffices). Contradiction. There are therefore at least two disjoint outside t-pairs, allowing a reserve avoiding any single outside term. This excludes every nonzero projected involution in Q, since such a term would give a period in the residual support. Notice that we have not assumed the ambient binary rank bound or the stronger A94 pair-lift statement; only A87's cost-two scalar theorem is needed.

We have established the following usable conclusion for all m: m>=11, Q has no nonzero involution among projections of S outside P0, and any full-P0-fiber subset containing the reserve translate from the origin pair and any two distinct outside terms in one P0 coset is aperiodic. Any such full-fiber subset Y gives |Sigma(S)|>=4|Y|+3delta.

## 2. Force a projected sign orbit of weight at least six

The projected nonzero sign orbits {a,-a} have size two. Balance actual occupancy on their two sides by flipping singleton actual antipodes: a genuine antipodal pair contributes one term on each side, and each other term may independently be placed on either side without duplication. The support translates and minimality is preserved; the special pair stays fixed. All conclusions of Section 1 apply to this sign-equivalent set.

If every projected sign orbit has weight at most five, this balancing makes each outside P0 bin have at most three terms. Reserve any outside pair, together with the special pair. The residual projection is aperiodic, has m-4 nonzero terms and multiplicity <=3. Distinct-set layers by minimality and Kneser give z>=1+(m-4)^2/12+(m-4)/2. Consequently
    |Sigma(S)| >= 4z+3delta >= m^2/3-2m/3+13/3 > (m^2+2m+5)/4 >= F(m)
for m>=11, since m^2-14m+37>0. Contradiction. Thus a weight>=6 sign orbit exists.

## 3. Count two translated two-copy supports

Orient all outside projected sign orbits as indexed sequences, allowing duplicate actual residues after flips (this translates the support). Each normalized actual residue has multiplicity at most two. Every orbit of weight>=3 therefore has two distinct actual residues; an interior selection count admits two distinct actual sums, since one can choose either of two distinct indexed terms together with the same remaining terms. Adding the three-element origin support fills the P0 fiber.

Let T be the distinct antisymmetric directions of weights>=5. It is nonempty, and reserve two actual terms in a single sign-side P0 bin of a weight>=6 orbit. Such a side has at least three terms. There are at least four copies of every T direction in the normalized residual after the reserve. Decompose the normalized outside sequence into four copies of T and four further distinct layers L1,L2,L3,L4, assigning every remaining occurrence of a direction to a different layer (weights <=8). Put u=|T|, k1=|L1|+|L2|, k2=|L3|+|L4|, n=m-2=4u+k1+k2.

We can orient the T directions so that four copies of T are zero-sum-free. Indeed fix a missing P0-fiber point and any projected subset representation of its coset (exists by saturation). Every weight>=5 block has selected count either zero or its full weight; otherwise interior selection fills that fiber. Reverse the sign of each fully selected T block, translating the support and missing position accordingly, keeping the originally selected terms outside T fixed. A nonempty zero-sum of four copies of T would then select 1..4 terms in some block of weight>=5, creating an interior representation of the missing fiber, contradiction. No assertion that the whole oriented sequence is zero-sum-free is needed.

Write B=Sigma(T^2), where superscript means repeated indexed copies, and s=sum(T). Its support is a translate of Sigma(T union (-T)), a distinct nonzero set of size 2u<m. Because B is a summand of the normalized projected residual support (reserve leaves four copies), it is aperiodic. Minimum-counterexample induction gives |B|>=F(2u). Four-copy zero-sum-freeness implies
    B intersect (2s+B) = {2s}.
For an equality b1=2s+b2, the positive coefficient vector 2+count(b2)-count(b1) lies in [0,4]^T and sums to zero, hence is zero, forcing b1=2s,b2=0.

Let R be the set of all sums of four copies of T admitting an interior coefficient in {1,2,3}. The sets B minus {0} and (2s+B) minus {4s} lie in R: in the first at least one coefficient is 1 or 2; in the second at least one is 2 or 3. Thus
    |R| >= 2|B|-3 >= 2F(2u)-3.
This is the crucial replacement for the odd-quotient triangular and restricted-double estimates.

Define E1=Sigma(L1)+Sigma(L2), E2=Sigma(L3)+Sigma(L4) and Y=R+E1+E2. Every represented point has some T direction with an interior total count (the four repeated layers select 1..3 and the other layers add at most weight-4), so its P0 fiber is full. Moreover Y contains the reserve translate. At the reserved direction of weight w>=6 a projected reserve selection has total count 1..w-1. Allocate between one and three of these copies to the four T layers and the rest to the later w-4 slots; this is always possible. All other block counts can be allocated freely. Hence R's interior condition holds and the reserve-completed lemma makes Y aperiodic. Each E_j is a translate of the support of the distinct union L_{2j-1} union (-L_{2j}), and aperiodic as a summand of Y; minimality gives |E_j|>=F(k_j). Kneser twice now yields
    |Y| >= 2F(2u)+F(k1)+F(k2)-5.

Since F(2u)=u^2+u+1 and 4F(k)>=k^2+2k+4, and since 8u^2+k1^2+k2^2 >= (4u+k1+k2)^2/4,
    |Sigma(S)| >= 4|Y|+3delta
                >= 8u^2+k1^2+k2^2+2n-1
                >= n^2/4+2n-1
                 = m^2/4+m-4
                >= F(m)   (m>=11).
Contradiction. This closes the special order-four origin-pair branch for every ambient group, including even quotients and small cardinalities. It does not settle paired sets without such a special pair.

## 4. Evidence

[Exact small scalar checker](../sims/paired_special_general14.py): 2470 rows, 42 survivors, only (2,0),(4,2); minimum m=11 at (4,2). [PairedSpecialGeneral14.lean](../sims/PairedSpecialGeneral14.lean): six strict kernel checks, including floor bounds, high-weight forcing, four-copy square/payment; Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. The group-theoretic proof and the scalar-lift dependency are analytic. No use of an odd-only clause, restricted doubling, or any recent zero-sum-free conjecture or preprint. Review and priority HOLD; no original-problem count change.
