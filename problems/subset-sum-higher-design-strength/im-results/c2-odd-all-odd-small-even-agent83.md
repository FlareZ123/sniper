# Unique-involution two-deletion designs: all odd sizes and the first even band

Agent 83, 2026-12-08. Author-level analytic companion, not an original-problem count. Extends the elementary-odd classification of Agent 71 (proof blob 07584c9b7cbba1fe961309c0a6db4d417a8f960f, [manuscript](c2-odd-elementary-two-point-agent71.md)). Independent review and scoped priority remain pending.

## Statement

Let A be any finite abelian group of odd order m≥3, p its least prime divisor. Let G=C2 × A, delete 0 and its unique involution a=(1,0), and write U=C2 × (A minus {0}). A block is a k-subset of U with sum (s,t), s∈C2, t∈A. A positive 1-design means the replication number is a positive constant on U. It suffices to study 2≤k≤m−1: the sum of U is zero, so complementation sends (k,s,t) to (2(m−1)−k,s,−t) and preserves positive uniformity at nontrivial sizes.

**Theorem A (all odd sizes).** For odd k in this range, a positive 1-design occurs exactly when k=3, A has exponent 3, and t=0. Either s is allowed (the reduced range entails m≥9).

**Theorem B (all even k<2p).** For even k in this range with k<2p, a positive 1-design occurs exactly when t=0 and at least one of the following holds:
- k<p;
- A is elementary abelian;
- A is cyclic of order p² and k=p+1.

Either s is allowed. Independently of this band, k=m−1, t=0 always gives a positive 1-design. The proof does not classify the remaining even sizes k≥2p for non-elementary A.

## 1. Exact signed-layer involutions

For u∈A minus {0}, let r(e,u) count blocks containing (e,u). For odd k=2j+1, the difference between layer replications is

r(0,u)−r(1,u)=(-1)^(s+j) N(u),

where N(u) counts j-subsets S of A minus {0,u} satisfying 2 sum S=t−u. Indeed blocks containing both points over u cancel. On blocks with a singleton over u and at least one other singly occupied fiber, switch layers at u and at a canonically selected other singleton. This is a fixed-point-free involution preserving both target sums and reversing the difference. The survivors have precisely one singleton, over u, and j double fibers; its layer equals s−j modulo 2. This proves the identity without any estimate or Fourier expansion.

For even k=2j, translation by a interchanges layers and preserves the target, so r(e,u) is independent of e. Denote it r_u. Let T_u count k-subsets containing (0,u) with projected sum t but no restriction on the layer sum, and let R_u count j-subsets of A minus {0} containing u with sum t/2 (division by 2 is unique). Then

2r_u=T_u+(-1)^(s+j) R_u.                                      (1)

To see this, the difference of the unrestricted even- and odd-layer counts cancels by switching a singleton other than the forced point. If any singleton is present, their number is even, hence such a point exists. The surviving all-double blocks each have layer sum j and correspond exactly to the subsets counted by R_u.

For t=0 and any even k≤m−1, nonemptiness follows by choosing k/2 disjoint inverse pairs of nonzero elements of A, then choosing one layer for each selected element to realize either s. At k=m−1, complementation preserves (s,0) and exchanges containment and noncontainment at each point, giving constant replication.

## 2. Proof of Theorem A

If k=2j+1 is odd, uniformity requires N(u)=0 for every nonzero u. Thus it suffices to produce distinct nonzero u,v_1,...,v_j with u+2 sum_i v_i=t.

For j≥2, choose a (j−1)-subset T of nonzero elements. If 3A is proper, choose T so b=t−2 sum T does not belong to 3A: first fix j−2 elements and vary the remaining one over m−(j−1) possibilities. Since m≥2j+3, this exceeds m/3, and at most |3A|≤m/3 can land in one coset after the invertible multiplication by 2. If 3A=A, choose any T.

Now choose v outside T∪{0} and with u=b−2v outside T∪{0}. At most 2j possibilities are forbidden, because multiplication by 2 is bijective. The further equality u=v is 3v=b, with no solutions in the first case and one solution in the second (surjectivity on a finite group implies injectivity). Since m≥2j+3, a choice remains. This produces the required witness and disproves uniformity for every odd k≥5.

For j=1, put T empty. At most two possibilities for v are excluded by v=0 or u=0. If A does not have exponent 3, the kernel A[3] has size at most m/3, and 2+m/3<m for m≥5, so 3v=t cannot exhaust the remaining choices. If A has exponent 3 and t≠0, that equation has no solutions. Finally if A has exponent 3 and t=0, every u+2v=0 implies u=v, so N(u)=0 for all u. The group is a vector space over F3, and its general linear group is transitive on nonzero elements. Thus replications within each layer are constant, and the layer identity proves uniformity across both. Two independent elements v,w and −v−w give distinct nonzero points with sum zero; the layer parity is arbitrary. This proves positivity and completes the theorem.

## 3. Exact low-even-band spatial formula

Let k=2j<2p and ε=(-1)^s. For every character η of A of order d, the full character product over A is (1+z^d)^(m/d), since d is odd. Over A minus {0} it is divided by 1+z. For T_u the product is the square of this, and forcing the point contributes zη(u)/(1+zη(u)). For R_u it is the single product times that forced-point factor. Character orthogonality extracts the desired sum; for R_u replace its character by η², a permutation of the dual group preserving orders.

Put S={q prime dividing m : q<k}, c_q=|A[q]|/q, and define
F(t,u)=sum_(h=1)^k (k−h+1+ε 1_(h even)) 1_(hu=t).

Up to a constant C independent of u, equation (1) becomes

2r_u = C − F(t,u) + 2 sum_(q∈S) c_q sum_(h=1)^(k−q) (k−q−h+1) 1_(hu−t∈qA).      (2)

Derivation: expand the inverse factors as geometric series. The coefficient from the numerator constant term, summed over all characters, is −sum_(h=1)^k (k−h+1)1_(hu=t) for T_u, since k is even. For the signed R term the sign is (−1)^(s+j+j−1)=−ε and h=2i runs over the positive even indices through k. Nonconstant numerator terms for nontrivial characters are only possible when d=q is prime less than k, with exactly one selected numerator power z^q: any composite d≥p²>k, and 2q>k. Such a term in T has sign + and factor 2m/q; the character sum over exact order q is |A[q]|1_(hu−t∈qA)−1 by orthogonality on A/qA. The −1 part is constant in u. There is no nontrivial numerator correction in R since j<p. All trivial-character terms are constant in u. This proves (2), including k<p when S is empty.

## 4. Zero projected sum

For t=0, every h in a correction satisfies h≤k−q<p, so h acts invertibly on A and the membership test is simply u∈qA. In F(0,u), since u≠0 and k<2p, the only possible h divisible by ord(u) is h=ord(u)=q∈S (necessarily odd). Thus (2), modulo a constant, is

f(u)=−sum_(q∈S) B_q 1_(u∈A[q] minus {0}) + sum_(q∈S) C_q 1_(u∈qA),           (3)

where B_q=k−q+1 and C_q=c_q(k−q)(k−q+1).

If S is empty, k<p and uniformity follows. If A is elementary abelian, there is only one possible prime in S and (3) is constant. Suppose A is a non-elementary p-group with S nonempty. Put K=A[p] and H=pA. Both are proper subgroups, and both are nonzero. Their union is not all of A: if neither contains the other, the sum of an element in each difference lies outside both; otherwise the larger is proper. Hence a constant f must be zero. Since both B_p and C_p are positive, this happens exactly when K=H and B_p=C_p. The latter is equivalent to c_p(k−p)=1, so k=p+1 and |K|=p, forcing A cyclic. Then K=H is equivalent to order p². Conversely the two terms cancel pointwise in this case.

Now suppose there are at least two prime divisors and S is nonempty. Choose q∈S and a pure order-q element u. If another prime r is not in S, choose a nonzero v in the r-primary subgroup; if r∈S but that primary subgroup is non-elementary, choose nonzero v in its image under multiplication by r. In either case f(u+v)−f(u)=B_q>0: the positive membership terms are unchanged, while the pure-order negative term is lost. Thus every other prime must belong to S with elementary primary subgroup. Interchanging q with another prime shows q-primary is also elementary. For elementary primary subgroups the positive membership term at q is present precisely when the q-coordinate vanishes. With at least three primes, compare elements supported on two and three primes: no negative terms occur, but a positive term is lost. With exactly two primes p<q, uniformity between pure p and mixed support requires C_q=B_p, and between pure q and mixed support requires C_p=B_q. Yet C_p≥(k−p)(k−p+1)>k−q+1=B_q. This contradiction exhausts mixed groups with S nonempty.

## 5. Nonzero projected sum

For k=2 positive uniformity is a perfect matching of U by x↦(s,t)−x. If t≠0, a point projecting to t has its partner deleted, so uniform positive replication is impossible. Assume k≥4.

Compare u=t with u=−t in (2), and write d=ord(t), odd and at least p. If d≤k−1, it is prime, and the h in F(t,t) are 1,d+1, while in F(t,−t) it is d−1. Their difference is k−2. If d=k+1 the difference is k−1−ε (equal to k or k−2). If d≥k+3 it is k. These are all possibilities for odd d.

Call a q∈S active if t∉qA. For inactive q the correction is identical at both points. For active q, the only h giving membership at u=t is h=1, and there is none at u=−t, because h+1≤k−q+1<q. Consequently uniformity would imply

sum_(active q) c_q(k−q) ∈ {j,j−1}.                               (4)

There must be an active prime. Its primary rank must be 1: rank at least 2 implies c_q≥q≥p>j and k−q≥1.

If two different primes q,r are active, compare the nonzero primary projections t_q,t_r of t. Neither point can solve hu=t because t has another nonzero primary component. Inactive corrections are maximal at both points (all relevant primary coordinates are zero except at the active q or r); active corrections vanish except at the corresponding prime, where only h=1 contributes. The resulting difference is 2(k−q)−2(k−r)≠0, contradicting uniformity.

If exactly one q is active, (4) reduces to k−q∈{j,j−1}. Since j<p≤q, the only possibility is q=p=j+1 and k=2p−2, with F difference k−2. Since p divides d, the option d=k+1=2p−1 is impossible; the option d≥k+3 would give difference k, so d=p. Thus t has only a p-primary component, is outside pA, and has order p. The rank-one p-primary subgroup must therefore have order p. Since m≥k+1>p, another prime r divides m. Choose nonzero w in the r-primary subgroup. Neither w nor w+t can solve hu=t: for the latter, h≡1 modulo p requires h=1 or p+1, both invertible on the r-primary subgroup (all prime factors of p+1 are less than p). In the corrections for all q≠p, adding t has no effect; the p-correction is zero at w and equals 2(k−p)>0 at w+t. This contradicts uniformity. This also covers S empty directly by the nonzero F gap. Theorem B follows.

## 6. Reproducibility and boundaries

The independent exact integer DP [layer_small83.py](../sims/layer_small83.py) was run on 63 odd group types: 234,756 even (k,s,t) profiles, 113,991 odd signed-contrast profiles, 6,529,932 low-band formula cells, and 1,408 observed positive even profiles across the sampled sizes. It asserts the full stated odd and small-even classifications, the exact low-band differences (2), and the middle zero-sum construction. Counts use Python integers in NumPy object arrays. The samples are corroboration, not part of the proof; no all-large-even-size conclusion is inferred from them.

[LayerSmall83.lean](../sims/LayerSmall83.lean) checks twelve supporting arithmetic implications on Lean 4.36.0-rc2 with no sorryAx or custom axioms; this is not a kernel formalization of the finite-group or character arguments. The analytic proofs above are unconditional. Review and priority assessment are pending. The next obligation is the large-even band in non-elementary odd groups, including exact cancellation analysis for cyclic prime powers.
