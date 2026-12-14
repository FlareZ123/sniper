# Five-term block extraction and cyclic width: the Olson \(p=5\) boundary

**Author-level complete candidate — Agent 100, 2026-12-14.** The proof below establishes the upper bound for the registered instance \(C_5\oplus C_{245}\), and more generally for \(C_5\oplus C_{5n}\) whenever \(n\ge35\) and every prime divisor of \(n\) is at least 5. It is an exact computer-assisted proof, with one finite quotient-width certificate. Two independent mathematical reviews and priority clearance are pending. It is not a full Lean formalization.

## 1. Statement and source

A sequence \(S\) over \(G\) is regular if \(|S_H|\le |H|-1\) for each proper subgroup \(H<G\). Write \(\Sigma_0(S)\) for its subset sums including the empty sum, and \(\Sigma(S)\) for the nonempty subset sums. The number \(c_0(G)\) is the least threshold such that every regular sequence at least that long has \(\Sigma(S)=G\).

**Theorem.** If \(n\ge35\) and every prime dividing \(n\) is at least 5, then
\[
 c_0(C_5\oplus C_{5n})=5n+7.
\]
In particular \(c_0(C_5\oplus C_{245})=252\).

The lower bound \(m(G)=5n+7\) is the known rank-two bound recorded in Gao–Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1 (27 October 2026), equation (1.1) and the discussion preceding Conjecture 1.1; see https://arxiv.org/abs/2610.37136. The paper's abstract leaves the boundary family \(C_p\oplus C_{pn}\), \(p\ge5\); the registered \(p=5,n=49\) is an instance. We prove the upper bound, reconstructing the required source reductions rather than assuming an unconditional six-line excess bound. Earlier partial work includes the Critic's short-witness inverse lemma ([exact prior proof](../im-results/aperiodic-excess-critic.md), blob 9c299e1b126a6d9001f7d9ee3b5d15c8f0e649c2) and the author's two-large-direction interval/width argument ([prior proof](../im-results/two-large-length-interval-agent100.md), blob c80abf2ed412b6f1be54ed0ae0feff9798c98979). The new proof does not depend on the earlier branch classifications or six-direction covering DP.

## 2. Aperiodicity and the deletion budget

Let \(G=C_5\oplus C_{5n}\), \(N=5n+7\), \(K=5G\cong C_n\), \(V=G/K\cong\mathbb F_5^2\), and \(\pi:G\to V\). Suppose a regular sequence \(S\) of length \(N\) is not an additive basis. The classical rank-two Davenport constant \(D(G)=5n+4\) implies \(0\in\Sigma(S)\); thus \(\Sigma_0(S)=\Sigma(S)\ne G\). In fact \(\Sigma_0(S)\) is aperiodic. Otherwise its proper, nonzero stabilizer \(H\) has order \(h\) between 5 and \(5n\), since the least prime divisor of \(|G|\) is 5. By regularity at least \(N-h+1\) terms lie outside \(H\). Kneser's theorem on the quotient by its full stabilizer gives
\[
 |\Sigma_0(S)|\ge h(N-h+2)=h(5n+9-h)>25n=|G|,
\]
because the concave quadratic has endpoint values \(25n+20\) and \(45n\) on this interval. This is impossible. A stabilizer of any subsequence's sumset would stabilize the full sumset, so every subsequence sumset is aperiodic.

There are six projective lines \(L_i\subset V\), with inverse images \(H_i=\pi^{-1}(L_i)\) of order \(5n\). Let \(Z=S_K\), \(z=|Z|\), and let \(P_i\) be the terms whose images lie in \(L_i\setminus\{0\}\). For a subsequence \(U\), define \(e(U)=|\Sigma_0(U)|-|U|-1\). Kneser's theorem gives \(e(U)\ge0\), monotonicity under adding terms, and superadditivity on disjoint factors (all the relevant sumsets are aperiodic).

**Deletion lemma.** Select any 24 nonkernel occurrences of \(S\), at most 20 from each line. These can be assigned to six four-term sequences \(T_i\), each with every term outside \(H_i\). Indeed, use Hall's matching theorem, with four slots per line and each selected occurrence eligible for the 20 slots outside its own line. A set of occurrences from one line has at most 20 members, and a set meeting two distinct lines has all 24 slots as neighbors. Denote by \(U_i\) the remaining terms from \(P_i\), with the kernel terms assigned arbitrarily among the six factors. The image of \(\Sigma_0(T_i)\) in \(G/H_i=C_5\) is full by Cauchy–Davenport (four nonzero projected terms). Therefore
\[
 |\Sigma_0(U_iT_i)|\ge5|\Sigma_0(U_i)|=5(|U_i|+1+e(U_i)).
\]
Adding the six factors by Kneser's theorem and using that their total is proper yields
\[
 25n-1\ge |\Sigma_0(S)|\ge 5(N-24+6+\textstyle\sum_i e(U_i))-5
       =25n-60+5\textstyle\sum_i e(U_i).
\]
Consequently \(\sum_i e(U_i)\le11\). This is the admissible-deletion budget (compare Gao–Zhang Lemmas 7.1 and 7.3), not a bound asserted for all undeleted factors.

Such a selection exists: \(|Z|\le n-1\) by regularity, so there are at least \(4n+8\) nonkernel occurrences; outside each line there are at least 8 terms by regularity in \(H_i\). If a line has more than 20 eligible occurrences, take 20 there and four outside it; otherwise take any 24. After deletion at least \(4n-16\) nonkernel occurrences remain, so some line has at least four. Assign all \(Z\) to that factor and choose four remaining nonkernel terms \(Y\) on it. Since their subset sums cover \(H_i/K=C_5\),
\[
 e(ZY)\ge5(z+1)-(z+4)-1=4z.
\]
Thus \(4z\le11\) and **\(z\le2\)** (compare Lemma 7.2).

## 3. A long cyclic interval

Here is the needed short-witness lemma, reconstructed from the Critic's structural proof.

**Lemma.** For a nonzero-term sequence \(U\) in an odd-order group with aperiodic subset sums, if \(e(U)\ge k\ge1\), some subsequence of at most \(2k\) terms has excess at least \(k\). Moreover if \(|U|\ge2e(U)+2\), its subset sumset is a translate of
\[
 \{0,g,2g,\ldots,(|U|+e(U))g\}
\]
for a majority antipodal class \(\{g,-g\}\), and this interval has length strictly below \(\operatorname{ord}(g)\).

Proof. All subsequence sumsets are aperiodic, as above. Regularity of \(S\) excludes zero terms; the lemma itself assumes nonzero terms. Let the largest antipodal class have \(M\) terms, and the length be \(L\). The maximum number of disjoint heterogeneous antipodal-class pairs is \(\min(\lfloor L/2\rfloor,L-M)\): if one class is more than half, pair each outside occurrence with it; otherwise retain an even number \(2\lfloor L/2\rfloor\) with no class larger than half, order by contiguous classes, and pair the first half with the second half positionwise. For odd \(L\) with largest class \(\lceil L/2\rceil\), the first construction applies. Every heterogeneous pair has four distinct subset sums and excess 1. If \(L\le2k\) or there are \(k\) such pairs, the witness follows by superadditivity. Otherwise \(M\ge L-k+1\), and there are at most \(k-1\) outliers. Select \(k\) terms in the majority class and all outliers, a sequence \(W\) of at most \(2k-1\) terms. If \(e(W)\ge k\) we are done. If not, flip signs of the majority terms, which merely translates each relevant subset sumset, so their sums are \(I=[0,k]g\) with \(k+1\) distinct points. For each outlier \(x\), \(I\) and \(I+x\) must intersect, since disjointness would give excess \(k\) for these \(k+1\) terms. Thus \(x=\pm a g\) for some \(1\le a\le k\). Flip outlier signs accordingly. Adding each \(a g\) to an interval of at least \(k+1\) points extends it by \(a\); it cannot reach or wrap around the full cyclic subgroup because that would give a nonzero stabilizer. Hence \(e(W)=\sum_{\rm outliers}(a-1)=e(U)\), a contradiction. This proves the witness claim.

For the inverse statement use \(k=e(U)+1\). Since \(L\ge2k\), there cannot be \(k\) heterogeneous pairs, so \(M\ge L-e(U)\ge k\). With \(k\) majority occurrences and all outliers, excess is at most \(e(U)<k\). The same intersection argument makes each outlier a bounded multiple of the majority element; adding all the terms gives exactly the displayed interval. Aperiodicity excludes the whole cyclic subgroup. This proves the lemma.

For any line \(i\) with \(a_i=|P_i|\ge28\), we have \(e(P_iZ)\le11\): otherwise protect a witness of at most 24 terms of \(P_iZ\) with excess at least 12. Among the remaining eligible nonkernel terms, at least 8 lie outside line \(i\) (none of these is in the witness), at least \(a_i-24\ge4\) lie outside every other line, and there are at least \(N-z-24\ge24\) in total. The same 20+4 deletion rule selects 24 eligible terms satisfying the deletion lemma. Assign all \(Z\) to line \(i\), keeping the witness. Monotonicity contradicts the budget 11. The inverse lemma now applies since \(a_i+z\ge28>2\cdot11+2\), and the majority class projects nontrivially to \(V\) (there are at most two kernel terms). Its sumset is an interval of length \(a_i+z+e+1\).

We choose a long line whose inverse image is cyclic and whose majority element generates it. If \(5\nmid n\), all the \(H_i\) are cyclic: the horizontal line has inverse image \(C_5\oplus C_n\), and each other line projects isomorphically to the second coordinate \(C_{5n}\). Choose the largest line, with \(6a+z\ge5n+7\), so \(a\ge30\) and \(m=a+z+e+1>5n/7\).

If \(5\mid n\), the horizontal inverse image \(C_5\oplus C_n\) is not cyclic and has exponent \(n\). Its nonkernel length \(h\) is at most \(n-2\): when \(h\ge28\) apply the preceding inverse argument and use \(h+z+e+1<\operatorname{ord}(g)\le n\); when \(h<28\) the bound is immediate from \(n\ge35\). Choose the largest of the five nonhorizontal lines. Now \(5a+z+h\ge5n+7\), hence \(a\ge30\) and \(m=a+z+e+1>5n/7\) again. The majority element in this cyclic inverse image projects to a nonzero second coordinate modulo 5, so its order contains the full 5-part of \(5n\). In either case a proper order with these properties is at most \(5n/7\) (if there is no non-5 prime divisor, no such proper order exists). The interval length \(m\) exceeds that bound. Therefore the majority element \(g\) has order \(5n\).

Relabel the chosen line \(L_0\), its cyclic inverse image \(H_0=\langle g\rangle\), its sequence \(P_0\) of length \(a\), and set \(A=\Sigma_0(P_0Z)\). We have
\[
 A=u+[0,m-1]g,\qquad m=a+z+e+1,\quad 0\le e\le11,\quad m\ge31,\quad m>5n/7.
\]
The remaining terms number \(N-a-z\ge8\) by regularity in \(H_0\).

## 4. Extract five-term blocks, including the order-five stabilizer case

In each of the five other directions partition its terms into five-term blocks and a residual of at most four terms. If the total residual has fewer than four terms, return one block; such a block exists since the outside length is at least 8. Write \(q\) for the remaining block count and \(C\) for the residual sequence of length \(r\). Then \(4\le r\le20\) and
\[
 a+z+5q+r=5n+7.
\]
If \(r\ge9\), each residual direction still has at most four terms, because a returned block would give \(r\le8\). The image of \(\Sigma_0(C)\) in \(G/H_0\cong C_5\) is full by Cauchy–Davenport.

Every five-term block \(B\) has at least six subset sums (aperiodicity), but its \(V\)-projection lies in one five-point line. Choose two different sums with the same \(V\)-image; their difference is a nonzero element \(k_B\in K\). The sum of the chosen pairs, over all blocks, is a translate of
\[
 T=\sum_B\{0,k_B\}\subset K.
\]
Choose the pairs as follows when \(5\mid n\). Let \(J\subset K\) be the unique subgroup of order five. Call a block good if its subset sums modulo \(J\) have at least six elements. For a good block, choose two sums with the same \(V\)-image and different images modulo \(J\); this is possible by pigeonhole. For other blocks take any pair as above. Write \(q_g,q_b\) for good and bad block counts.

We need two bounds on bad blocks. In \(G/J\) the five terms of a block remain nonzero, and their subset sums project onto the whole of its line in \(V\). If the block is bad, this sumset has exactly five elements. Adding the five two-point sets from the empty sum must include a zero-growth step; the sumset at that step is invariant under the corresponding nonzero term. Invariance survives to the final set, whose size five forces that term to generate a subgroup of order five. The final set contains zero, so is exactly that subgroup. In particular every term of a bad block lies in this subgroup modulo \(J\).

* If the 5-adic valuation of \(n\) is one, \(G/J\) has elementary abelian 5-Sylow subgroup and \(K/J\) has order coprime to five. Hence the 5-Sylow maps isomorphically to \(V\); each line in \(V\) has a unique subgroup of order five lifting it in \(G/J\). Its preimage in \(G\) has order 25. Regularity permits at most 24 terms there. Thus each of the five outside lines has at most four bad blocks, and \(q_b\le20\).
* If the valuation is at least two, \(G/J\cong C_5\oplus C_n\). Every element of order five has second coordinate divisible by five, and thus projects into the horizontal line of \(V\). All bad blocks lie on that line; its length is at most \(n-2\) by Section 3, so \(5q_b\le n-2\).

Let \(D\) be the full stabilizer of \(T\) in \(K\), also its stabilizer in \(G\). If \(|D|\ge7\), \(T\) contains a coset of \(D\), with consecutive shifts in the cyclic \(H_0\) spaced by \(5n/|D|\le5n/7<m\). Consequently \(A+T\) covers its whole \(H_0\) coset; combining with \(C\) covers \(G\), impossible. A remaining nonzero stabilizer must have order five, so \(5\mid n\) and \(D=J\). Then \(T/J\) is aperiodic and Kneser's theorem gives \(|T/J|\ge q_g+1\). By the length identity,
\[
 m+5(q_g+q_b)=5n+8+e-r.
\]
For valuation one we get \(m+5q_g\ge5n-112\ge n\) since \(n\ge35\); for valuation at least two we get \(m+5q_g\ge4n-10\ge n\). The image of \(H_0\) modulo \(J\) is cyclic of order \(n\), the points of \(T/J\) are spaced by multiples of five, and the maximum cyclic gap between \(u'=|T/J|\) starts is at most \(n-5(u'-1)\le m\). (If \(m\ge n\) fullness is immediate.) The shifted intervals cover all of \(H_0/J\). As \(T\) is \(J\)-periodic, they cover all of \(H_0\) before quotienting, again impossible. This handles every nonzero stabilizer, including \(5\mid n\) and no assumed unit differences.

Therefore \(T\) is aperiodic. Kneser gives \(u_T=|T|\ge q+1\), including \(q=0\) when \(T=\{0\}\).

## 5. One short missing interval

Up to fixed translations, the sum of \(A\) and the chosen block pairs is a union of \(m\)-point intervals whose starts are the elements of \(T\) in the cyclic group \(\langle g\rangle\) of order \(5n\). Their positive cyclic gaps are multiples of five; for a singleton start use the single gap \(5n\). Set
\[
 d=5n-m-5q=r-8-e\le12.
\]
Every gap is at most \(5n-5(u_T-1)\le m+d\). Thus each uncovered arc has at most \(d\) points. If \(d\le0\) no arc is uncovered and the full group follows using the residual transverse coverage.

For \(d>0\), there is at most one uncovered arc. Indeed the total excess of gaps over the minimum gap five is
\[
 5n-5u_T\le m+d-5.
\]
Two gaps larger than \(m\) would contribute at least \(2(m-4)\) to that total, implying \(m-3\le d\), impossible since \(m\ge31\) and \(d\le12\). Hence if the union is proper its complement is a single interval of at most \(d\) points. If \(x\in G\) is absent from the complete subset sumset, consider every sum of \(C\) in the transverse coset required to reach \(x\) (after the fixed block translation). Subtracting these sums from \(x\) yields points in the complementary interval of \(A+T\). Equivalently, that entire nonempty transverse fiber of \(\Sigma_0(C)\) lies inside a translate of an interval of at most \(d\) consecutive multiples of \(g\). Here \(d>0\) implies \(r\ge9\), so \(C\) has at most four terms in each of the five outside directions.

## 6. Exact finite width certificate

Choose coordinates in \(V\) taking \(\pi(g)\) to \((1,0)\), and let the five outside lines have representatives \((i,1)\), \(0\le i<5\). A sign flip of a term translates its subset sumset, and every nonzero scalar modulo five is one of \(\pm1,\pm2\). Thus up to translating the transverse fiber, each projected residual is determined by five pairs \((a_i,b_i)\), with \(a_i,b_i\ge0\), \(a_i+b_i\le4\), representing multiplicities of \((i,1)\) and \(2(i,1)\). There are exactly \(15^5=759375\) profiles. The transverse coordinate is the second coordinate.

For any such profile \(U\), calculate its projected subset-sum mask \(M(U)\subset \mathbb F_5^2\) by adding terms one at a time; \(M(\varnothing)=\{0\}\), \(M(U+v)=M(U)\cup(M(U)+v)\). For \(y\in\mathbb F_5\), let \(w_0(U,y)\) be the minimum cyclic diameter \(j\in\{0,1,2,3,4\}\) such that the horizontal coordinates in \(M(U)\) at \(y\) fit in an interval of \(j+1\) consecutive residues modulo five. Set it to \(-100\) for an empty fiber.

Define \(W(U,y)\) in increasing profile order by taking the maximum of \(w_0(U,y)\) and
\[
 W(U_1,y_1)+W(U_2,y_2)
\]
over all nonempty proper multiset splits \(U=U_1U_2\) where \(1\le |U_1|\le \min(4,\lfloor |U|/2\rfloor)\), \(y_1+y_2=y\), and both summand fibers are nonempty. The split restriction only weakens the lower bound. No value other than the empty sentinel can be negative, and the recurrence cannot create a nonempty value for an actually empty fiber.

**Soundness.** If a lift of the transverse fiber of any profile lies in an interval of \(\ell\le12\) consecutive multiples of \(g\) (in its affine coset), then \(W(U,y)\le\ell-1\). Induct on the number of terms. The base cyclic diameter is bounded by the diameter of that interval after reduction modulo five. For a split with two nonempty fibers, fix a point of the opposite fiber. Because every sum of the two fibers lies in the prescribed total fiber, each summand fiber fits in a translate of the same interval. Let \(s_1,s_2\le\ell-1\) be their actual integer spans in these interval coordinates, attained by endpoints. The sum of the two upper endpoints and the sum of the two lower endpoints have difference \((s_1+s_2)g\). Since \(s_1+s_2\le22<5n/2\), its circular distance is exactly \(s_1+s_2\). Both endpoints belong to the total interval, so \(s_1+s_2\le\ell-1\). Each summand fits in its tighter interval of length \(s_i+1\le12\); induction gives the desired bound for every term in the maximum. Sign flips of actual terms merely translate the sumset and shift \(y\); the bounds below hold for every \(y\), so sign normalization loses no generality. This proves soundness for arbitrary lifts without any progression assumption on \(C\).

**Finite calculation.** The following table is the exact minimum of \(W(U,y)\) over every profile of the indicated total length \(r\) and every \(y\). See [standalone C++17 certificate](../sims/olson_block_width100.cpp). It uses the 15 lexicographic pairs as base-15 digits; a proper split produces smaller indices, so increasing integer index is a topological order. Each profile is visited once, each nonempty proper split with smaller factor at most four is included (componentwise subcounts and exact complement), and all 25 transverse split coordinates are considered. No heuristic or floating-point arithmetic is used. The output also checks all per-length profile counts, and asserts \(W\ge r-5\) for \(r\ge9\).

| \(r\) | Number of profiles | Minimum over profiles and transverse residues |
|---:|---:|---:|
|0|1|−100|
|1|10|−100|
|2|55|−100|
|3|220|−100|
|4|715|0|
|5|1972|0|
|6|4730|1|
|7|10040|2|
|8|19085|3|
|9|32670|4|
|10|50553|5|
|11|70860|6|
|12|89905|7|
|13|102820|8|
|14|105490|9|
|15|96224|10|
|16|76775|11|
|17|52250|12|
|18|29375|14|
|19|12500|14|
|20|3125|16|

The counts sum to \(759375\). To replay:
~~~sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror olson_block_width100.cpp -o /tmp/olson_width
/tmp/olson_width
~~~
All assertions passed locally. The certificate is finite and reproducible, but its exhaustive computation is not yet a Lean theorem.

## 7. Completion

For \(r\ge9\), the table yields \(W(C,y)\ge r-5\) for every transverse residue. A missing target, by Section 5, forces a fiber into a cyclic interval of at most \(d=r-8-e\le12\) points. Soundness gives
\[
 r-5\le W(C,y)\le d-1=r-9-e,
\]
a contradiction. All cases \(d\le0\) and nonzero stabilizers were already excluded. Consequently every regular sequence of length \(5n+7\) is an additive basis.

A subsequence of a regular sequence is regular, so the same property holds for every length at least \(5n+7\) by selecting that many terms. With the known lower bound, the theorem follows.

## 8. Reproducibility, scope and remaining checks

* [Lean arithmetic supplement](../sims/OlsonBlockWidth100.lean): ten declarations accepted by Lean 4.36.0-rc2 with --trust=0 and warningAsError. The arithmetic and finite sign normalization are kernel checked; Kneser, Hall, the group decomposition, the interval/width soundness and the large DP are not formalized.
* This proof treats all \(n\ge35\) with least prime divisor at least five, with or without a factor five. It does not claim to resolve Conjecture 1.1 for larger primes \(p\). We count only the registered target, not a separate count for each parameter.
* Review requests: reconstruct the short-witness lemma and all source conventions, verify the admissible-deletion budget, the cyclic-line choice, especially the order-five quotient case in Section 4, and the width induction; independently reproduce the profile calculation. Confirm source scope and literature priority before promotion.
* Source match and scoped literature search were author-level. The exact arXiv abstract and indexed text were accessible; direct full arXiv rendering was not available. The upper-bound argument is self-contained modulo classical Kneser, Hall, Cauchy–Davenport, the rank-two Davenport formula, and the known lower bound.
