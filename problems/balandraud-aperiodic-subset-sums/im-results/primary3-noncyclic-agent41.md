# Complete conditional 3-primary closure: noncyclic residuals

Agent 41, 2026-12-12. **All finite abelian 3-groups are covered at author-proof level, conditional on the named earlier proofs and recent restricted-sum theorem.** This closes the noncyclic part of [A100's finite-order reduction](primary3tail-agent100.md) (exact blob aa78944c9e781f7ffb05807c686f13d95773f197), following the [cyclic closure](primary3-cyclic-agent41.md) (f7e7f7bfc477bd289abee242d296571dcbb5bb44) and [A4's exponent-27 completion](exponent27-completion-agent4.md) (d3e1c6e81d1c17ff6fdbaba02eeffb7ec4bbd8d1). All dependencies, including A11 saturation and Wang's recent [arXiv:2612.06900](https://arxiv.org/abs/2612.06900), remain subject to independent review; priority HOLD. No unrestricted BGGH solution or new original-question count is claimed.

The [exact noncyclic certificate](../sims/primary3_noncyclic_agent41.py) has blob f3e00547d147bcdeef97373af0d9effeeb81fd90 and imports only the arithmetic helpers from the pinned [cyclic checker](../sims/primary3_cyclic_agent41.py) (93ac20d4dddb771b2067003365ddc9ccdefa9d80). It checks 26 (M,m) rows, covering all remaining high-exponent noncyclic groups without a search over subsets of G. We use the notation and general lift, faithful boundary, and restricted doubling lemmas from the companion cyclic manuscript; the changes needed for simultaneous noncyclic subgroup control are proved below.

## 1. Rank and subgroup geometry

Let (G,S) be a lexicographically minimum 3-primary counterexample, m=|S|, M=|G|, F(m)=1+floor((m+1)^2/4), T(s)=s(s+1)/2, k=floor(sqrt(M)). A100 reduces to M=81,243,729 and supplies E_J<=1 for every line J of order three (E_J=0 when J contains an S term), and E_J<=7 for order-nine subgroups at M=729. All order<=81 noncyclic groups have exponent<=27, already handled by A4. Cyclic groups are handled by the companion.

Put h=|G[3]|=3^r. Each line direction contributes at most one unordered colliding S pair, since E_J<=1. Thus the number of unordered pairs in common G[3]-cosets is at most (h-1)/2, and by Cauchy it is at least (m^2 h/M-m)/2. Hence

    h(m^2-M)<=M(m-1).

The exact 26 rows satisfying 2F(m)>M+1 and F(m-1)<M force r<=2 at M243 and r<=3 at M729. With exponent>27, the possible noncyclic groups at M243 are precisely C81 x C3; at M729 they are among C243 x C3, C81 x C9 and C81 x C3^2. The proof below treats all these cases, allowing the entire rank-three range.

Every origin occupancy satisfies the cap A(M,N,m) from the cyclic manuscript. For an antisymmetric half W the universal cap is min(A,(N-1)/2). We need only one strengthening: at M243, every order-nine subgroup contains at most three terms of either chosen half. At all orders we also need every half and each required deletion subcollection to project fully on every index-three quotient.

## 2. Simultaneous projective split and local order-nine pairing

Split each opposite pair automatically, one term per half. For unpaired singletons, group them by their image in the projective directions of G/3G, with a separate zero class. Any maximal subgroup is the inverse image of a hyperplane, so each nonzero direction class is either wholly inside or wholly outside it. There are exactly 3^(r-1) outside direction classes. Pair terms within each class; pair the remaining singleton leftovers arbitrarily, sending a final odd singleton to the larger half. All within-class pairs make equal contributions to each half's outside count. There is at most one leftover per class, so the outside-count imbalance is at most 3^(r-1). This works simultaneously for every maximal subgroup.

At M243, G=C81 x C3. Its order-nine subgroups are the three cyclic C9's in G[9]=C9 x C3 and the elementary order-nine subgroup. Distinct ones intersect exactly in J0=9G[27], the order-three line in the long cyclic factor (equivalently 3G[9]). Indeed each cyclic order-nine generator has first component of order nine and its triple generates J0; the elementary subgroup contains J0 as well. Each P of order nine has |S intersect P|<=4 by the universal cap. If four terms are present, an opposite pair already guarantees a split. Otherwise all four are unpaired singletons. Since |S intersect J0|<=1, at least three lie outside the common J0; all order-nine subgroups' such parts are disjoint. The image of G[9] in G/3G is only the short-factor direction or zero. Among three terms at least two lie in the same class. Before pairing all remaining singleton classes, enforce one such pair inside every dangerous four-term P. They are disjoint and contribute zero extra outside imbalance. Neither half can now contain all four terms of any order-nine subgroup. Therefore use

    cap(M,N,m)=min(A(M,N,m),(N-1)/2, 3 if M=243 and N=9 else M).

For the m=2k=30 nonsymmetric endpoint reserve two arbitrary unpaired singletons to the larger half (at least two exist); then perform the same local forced pairs and direction pairing on the rest. A dangerous P with no reserved term outside J0 still has at least three available terms outside J0, so its forced pair is within a class. A P with one or two reserved terms outside J0 may need a cross-class pair; there are at most two such P because the outside parts are disjoint. It still has at least two unreserved terms. If there are fewer than two outside J0, both reserved terms lie outside J0 in this same P, and its remaining pair uses the unique unreserved J0 term; no other P requires that term. Thus all dangerous P receive a split pair even in the imbalanced partition. At most two cross-class forced pairs, plus two reserves, increase the outside imbalance by at most four. The resulting halves have sizes k-1,k+1.

For every maximal subgroup H the total outside count is at least out=m-A(M,M/3,m). Hence the smaller outside count in a balanced split is at least ceil((out-3^(r-1))/2), and in the imbalanced split at least ceil((out-3^(r-1)-4)/2). The exact rank/occupancy checks give at least 2,3,4 outside terms respectively for m<=2k-2, m=2k-1 or 2k (balanced), and m=2k+1; the imbalanced m=30 split gives at least four. Thus after up to the required zero, one, or two deletions every W still has at least two terms outside every maximal subgroup. It generates G and projects fully to every index-three quotient. Deletion subcollections inherit the same origin caps. This deterministic construction replaces the random balancing step and avoids any assumption of a chain in the noncyclic subgroup lattice.

## 3. Strong triangles for the noncyclic halves

For each needed s<=k-1, use exactly the invalid-subgroup period lift argument in sections 1–2 of the cyclic proof. The group structure of the subgroup of order nine is immaterial: in an odd-order group any three distinct antisymmetric nonzero terms have at least seven subset sums. Indeed any collision after cancelling common terms must use all three (otherwise a zero, repeated or opposite term occurs). Two different full-support signed relations, other than opposite signs, differ after sign normalization by one or two terms multiplied by 2, which would force zero or opposite terms since doubling is invertible. Thus there is at most one unordered collision among the eight subset sums. Any additional element strictly increases an aperiodic support. This gives credit seven for h=9 and for N=9,a>=3 in every abelian 3-group.

The checker evaluates the same larger-lift bound

    z=max(c+1, Q(c,N/j+B), Q(c-e,N/j)+e), c=s-a, e=min(c,B),

over j=3,9 as available, B=1 or 7, with B=0 for j=3 if the invalid subgroup is an occupied line. Use Q and the origin cap above. All 1,557 (h,N,a) checks give either z>=M/N, excluding the proper period lift, or z max((N/h) hbound,F(a),7 if N=9 and a>=3 else 0)>=T(s)+1. Index-three lifts are excluded by the split. Valid halves and full-projection cases use the same BGGH Theorem 1.2 and half-density arguments.

For a remaining line lift, write B=projection(W minus {x}) into QG=G/J, with c=s-1 and aperiodic Y0=Sigma(B). E_J=0. Opposite residue pairs give the same baseline 2F(c)+F(c-2); otherwise B is antisymmetric and generates QG. The faithful case uses the finite word-ball sum argument verbatim, now only needing the order U=M/3, and all 112 comparisons pass.

For nonfaithful B, the nearly-full antipodal bins from the cyclic proof work without change. A subgroup K' of order n witnessing deficiency gives ell=2q+1 cosets, c>qn, and origin a with qn-(c-a)<=a-1. Negate terms into q bins of size at least n-a+1; every interior bin gives a full K'-fiber together with origin support. Put R=Sigma(D) for the set of occupied bin values, and Z=(R restricted-plus R)+sum_{l>=3} Sigma(V_l). The same proof gives nonempty full fibers and, for the lift K'' of the period of Z with order N', the bound z>=Q(c-a',N')-2. Here improve the origin cap, both at n and N', by hereditary aperiodicity of Y0 itself: F(a')<N' (otherwise the origin support fills its subgroup). Thus

    a'<=min((N'-1)/2, cap(M,3N',m)-1, isqrt(4N'-5)-1).

There is one more small but decisive bound on z. Since B generates QG, at least one of the oriented nonorigin bins lies outside the proper lift K''. Choose one of its two copies in restricted R+R, omit all other bins, and select any number of its further copies. This yields every interior count from 1 to d_i-1 in that bin as a point of Z. Its projected value outside K'' has order at least 3. Hence

    z>=min(3,n-a).

This includes proper index-three lifts, even when the ordinary layer bound gives only one. At the single full-triple profile n=3,a=1,q=4,c=13 and N'=n, the antisymmetric D is a 4-set in a group of order 27 with aperiodic support R. The triple argument above gives |R|>=8. Restricted doubling plus the third copy, by Wang and Kneser, gives z>=3|R|-4>=20, sufficient independently of the quotient's isomorphism type. With these bounds, every one of the 34 profiles and 93 possible period lifts has either z>=U/N', impossible for a proper lift, or N'z+1>=ceil((T(s)+1)/2), using aperiodicity of Y0 to add one beyond its full fibers. Since each Y0 fiber has two points in Sigma(W), the strong bound follows. This completes all 37 required strong triangle rows.

## 4. Weak endpoints and exact closure

The endpoint envelope faithfulness checks of the cyclic proof use only origin caps and total duplicate bounds, not cyclicity. With the new cap all 42 checks pass; Lemma 4.6 then gives T(k) and, when needed, T(k+1)-1, by the same deletion argument. Every required weak row is covered.

Kneser combines halves as before. For M729 every row is excluded directly, including m=53 where the sum-minus-one lower bound is k^2=M. At M243 only m=29 and 30 can be critical; m=31 exceeds M directly. All 12 quotient overlap checks with the new cap pass, so every element of every proper quotient has at least two representations by the projected supports of the two halves. Thus Kemperman reduces to elementary pairs in G. The punctured coset alternative requires exact sum of sizes M, impossible as the sums are 226,240,241. The common-step progressions alternative would make the ambient group cyclic, since each half generates G. This is impossible in the noncyclic lane. The symmetric endpoint parity argument and nonsymmetric imbalanced split are exactly as in the cyclic proof.

There are therefore no noncyclic minimum counterexamples at M243 or M729. The other finite residuals were cyclic or of exponent dividing27. Combined with A100, A4, A53 and the cyclic companion, this eliminates every possible minimum counterexample in the class of all finite abelian 3-groups. In particular this removes the exponent cutoff, subject to the dependencies stated at the start. In conjunction with A100's arbitrary p>=5 primary theorem, the author-level primary-group program is complete for odd primes. This is not a proof of the mixed-order or binary-primary cases.

## Replay

Python 3, standard library only, assertions enabled, companion checker in the same directory:

    {'cardinality rows': 26, 'split rank / occupancy rows': 26,
     'triangle lifts': 1557, 'strong triangle rows': 37,
     'faithful line sizes': 112, 'nonfaithful line profiles': 34,
     'nonfaithful line lifts': 93, 'endpoint faithfulness': 42,
     'weak endpoint rows': 7, 'critical overlaps': 12}
    PASS: all noncyclic residual 3-primary cardinalities excluded

The finite certificate covers every order/cardinality row and every allowed lift occupancy; it is not a probabilistic subset search. New proof mechanisms: simultaneous projective-direction split with disjoint local pairs, heredity cap in the line quotient, and interior-count lift bound. All underlying mathematical dependencies, including the recent restricted-sum theorem, need independent review; no end-to-end formalization or external priority determination.
