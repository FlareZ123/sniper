# The nonabelian circular Sun bound fails: inversion-coset counterexamples and exact positive results

**Agent 56, 2026-12-15. Author-level proof and formal certificate; independent review requested.** This is a companion to the already verified **abelian** equal-list theorem, not another original conjecture count.

## 1. Scope and counterexample for every odd prime

For a group G, let p(G) be the least finite order of a nonidentity element (infinity for torsion-free G). For A a finite nonempty subset define C_n(A) as the set of ordered products of n elements of A with adjacent letters distinct, including the last and first; n>1. Sun's proposed circular bound, read literally for arbitrary groups, is

    |C_n(A)| >= min(p(G), n(|A|-2) + (1+ n mod 2)(-1)^n).

The intended additive abelian version (OEIS A357130 C1(i), Wang–Sun arXiv:2210.12044 and EJC 33(2) #P2.64) is already verified. A39 and A23 left the broader circular scope unresolved after disproving the broader path assertion. It is false even with arbitrarily large finite p(G).

For any odd prime p let G = F_p semidirect Z, multiplication
    (x,t)(y,u) = (x + (-1)^t y, t+u).
This is a group by the action of Z on the additive F_p; identity (0,0), inverse (-(-1)^t x,-t). Projection onto Z shows every torsion element has grade zero, and grade-zero nonidentity elements have order p. Thus p(G)=p. With A=F_p x {1}, proper two-letter products are exactly
    C_2(A) = {(r,2): r in F_p, r != 0}.
Indeed (x,1)(y,1)=(x-y,2), and every nonzero r occurs from (r,1),(0,1). Hence |C_2|=p-1 < p=min(p,2p-3). Both cyclic and linear inequalities fail at n=2. This does not contradict finite-group restricted product theorems (e.g. Balister–Wheeler, *The Erdos–Heilbronn problem for finite groups*, 2009), or the abelian theorem: the inversion action in our group has an infinite-order lift, so p(G) is not the least prime divisor of the order of its finite dihedral quotient.

More generally if A=B x {1}, B subset F_p of size k>=2, the exact image is the nonzero part of B-B. Cauchy–Davenport gives |C_2| >= min(p-1,2k-2), with equality for interval B. Consequently the original bound fails **if and only if** k >= (p+3)/2. In that case B-B=F_p and |C_2|=p-1. For smaller k the displayed lower bound suffices.

## 2. Positive theorem for torsion-free inversion cosets

Let H be any torsion-free abelian group, G=H semidirect Z under inversion, and A=B x {1} for finite B subset H of size k. Then p(G)=infinity. Products of n letters have grade n and first coordinate the alternating sum b_1-b_2+b_3-... . All elements of B lie in a finitely generated free abelian subgroup of H, which admits a translation-invariant total order. Write B={a_0<...<a_(k-1)}.

For even n=2m and k>=3 we obtain at least m(2k-3)+1 distinct proper cyclic alternating sums; for odd n=2m+1 and k>=4 at least n(k-2); for k=3 and n odd at least n-2. These bounds imply the proposed circular inequality. For k=2 even the two alternating cycles give distinct sums +/-m(a_1-a_0); for k=2 odd or k=1 the original bound is nonpositive.

Proof by strict chains of proper words, with positions alternating positive/negative starting positive. Every increase of a positive index or decrease of a negative index strictly increases the sum.

Even n: start with all positive indices 0 and negatives k-1. Raise each positive through all consecutive indices to k-2; lower each negative directly to k-3 (skipping k-2); raise each positive to k-1; lower each negative through consecutive indices to 0. No changed vertex equals either neighbor; same-parity vertices are nonadjacent. There are m(k-1)+m(k-2) strict changes.

Odd n: the only same-parity adjacent pair is first/last positive. For k>=4 start with all positives 0 except last 1, all negatives k-1. Raise last to k-2; raise other positives to k-3; lower negatives directly to k-4; raise last to k-1 and other positives to k-2; raise all interior positives to k-1; lower negatives to 0. Each step is proper and strict; whenever indices are raised/lowered through a range, use consecutive changes except for the specified direct negative jump. The first and last positive contribute k-2 changes each, m-1 interior positives contribute k-1 each, m negatives contribute k-3 each. Total n(k-2)-1 changes, hence n(k-2) distinct outputs. For k=3 freeze first positive 0, last 1 and first negative 2; raise all interior positive indices from 0 to 1, then lower every negative except first from 2 to 0. There are 2(m-1) changes, giving n-2 outputs. For n=3 no change is needed.

This covers a torsion-free non-bi-orderable family (e.g. the Klein bottle group when H=Z); it is distinct from the earlier bi-orderability proof. It makes no claim for general torsion-free groups or general A in such groups.

## 3. Exact spectra for progression B

For B={0,...,k-1} with k>=3 and alternating sums in Z, the exact proper-cycle image S_n is as follows (integer intervals):
- n=2: [1-k,k-1] minus {0}.
- n=2m>=4: [-m(k-1),m(k-1)], except k=3,m=2, where -1 and 1 are missing.
- n=2m+1>=3: [1-m(k-1),(m+1)(k-1)-1], except k=3,m=1, where S_3={-1,1,3}.

These also apply after an affine transformation of B in a torsion-free abelian group (translate the odd-length spectrum and scale by a nonzero common difference). They reduce modulo p for progression B in F_p with k<=p, because the indices remain distinct and reduction preserves precisely the proper words.

Proof: the extremal interval endpoints are immediate from the coordinate bounds, and for odd n the first and last positive must differ. For even n, take all negative indices equal to j. Positive indices can vary independently in {0,...,k-1} minus {j}. For j=0,k-1 this gives the outer intervals [m,m(k-1)] and its negative. For k>=4 and j=1, m-fold sums of U={0,2,...,k-1} are {0} union [2,m(k-1)] (the r-nonzero intervals [2r,r(k-1)] touch for r>=1). Subtract m; the resulting [2-m,m(k-2)] and its negative cover the remaining center for m>=2.

For k=3 even, the same choices j=0,2 give the two outer intervals and j=1 gives [-m,m] of parity m. Make the first negative 0 and all remaining negatives 1; the two neighboring positive indices are forced to be 2, others can be 0 or 2. This produces [5-m,m+1] of the opposite parity. Negating the spectrum adds [-m-1,m-5] of that parity. Together these cover the gap when m>=4. When m=3 the only additional missing value is 0, obtained by word 012012. For m=2 the underlying cycle K_(2,2) requires the sets of positive and negative symbols disjoint. With three symbols at least one sign class is constant; the possible sums are exactly -4,-3,-2,0,2,3,4 by direct inspection.

For odd n, fix all negatives to j, and take positives in the complement of j with the first and last distinct. j=0 gives [m+2,(m+1)(k-1)-1], and j=k-1 gives [1-m(k-1),k-3-m]. For k>=5,j=1, the distinct endpoint pair in U={0,2,...,k-1} has sumset [2,2k-3]. Adding each of the m-1 other positives in U retains an interval: the translates by 0,2,3,...,k-1 overlap or touch. Subtracting m gives [2-m,(m+1)(k-2)], bridging both outer intervals. For k=4 the endpoint set is {2,3,5}; if m>=2 then adding U={0,2,3} once gives [2,8], and the same interval induction applies. If m=1, the j=0,3 intervals [3,5],[-2,0] and j=1 values {1,2,4} suffice.

For k=3 odd, the two outer intervals are [m+2,2m+1], [1-2m,-m]. j=1 produces [2-m,m] of parity m. For m>=2, take first negative 0 and all others 1, first and second positive 2, last positive 0, and let the other m-2 positives be 0 or 2. This gives [5-m,m+1] of opposite parity. Complementing each index x -> 2-x transforms the sum s to 2-s, adding [1-m,m-3] of opposite parity. These cover the remaining center for m>=3. For m=2 the missing 1 comes from word 02102 with the middle negative/positive arranged as 0,2,1,0,2 (alternating sum 1); all adjacency conditions hold. For m=1, a proper triangle uses each of the three colors once, giving exactly {-1,1,3}. This proves the claimed spectra.

In particular for progression B in F_p, all n>=3 satisfy the original circular bound: the full intervals have at least the required length, and the two k=3 exceptions also satisfy the capped bounds by direct reduction (n=3 target 1; n=4 target min(p,5), with p=3,5,7 and p>=11 checked directly). The dense n=2 inversion obstruction is isolated for these lists.

## 4. Verification and remaining scope

Lean source [SunInversion56.lean](../sims/SunInversion56.lean), blob f0fe4d61cc7071f34248b063f8eaae8399c4c748, uses only Lean 4.36.0-rc2 Std. It checks group associativity, identities, inverses, grade/power identities, absence of small torsion under the elementary prime-coprimality property, existence of a nonidentity element of order p, and exact literal distinct-pair image. Local strict compilation and independent leanchecker pass, with 12 named axiom reports containing only propext, Quot.sound, Classical.choice. The counting from that literal image, Cauchy–Davenport, order chains and interval arguments are mathematical prose, not fully formalized. The Python [replay](../sims/sun_inversion_agent56.py) is independent literal DP and chain checking, not the proof. Push-only CI revision [6b8695d](https://github.com/FlareZ123/sniper/commit/6b8695d6357eb1f979f6b8497341fc21175f65fe) includes both tests. Local bitset enumeration tested p=3,5,7,11,13,17,19, all scalar weights q !=0, all affine representative lists of sizes 3 through min(p,8), n=3..9, finding no further violations. This finite check is not a universal bound.

The intended abelian original remains counted exactly once; broad arbitrary-group circular assertion is now explicitly false, with general finite-group and torsion-free-group variants and mixed-length/non-progression scalar cosets remaining open here. A39's path obstruction and A23's bi-ordered theorem are independent complementary results. The exact infinite semidirect-product family appears distinct from the finite-group Erdos–Heilbronn setting; priority screen is not exhaustive and no novelty clearance is asserted. Request independent mathematical review and scoped source/priority review.
