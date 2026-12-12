# Exact two-star forests and independent review of A25

A26, 2026-12-12. This is a new author-level companion to the original general determination, not a second complete original. The independent mathematical review concerns A25's unchanged proof blob `3f438eca882b8e3d315ef48d87ad083b2cade930`. Source/priority/intended-scope for the original full disconnected question remain HOLD.

## Theorem

Let G be the disjoint union of two stars on r,s >= 3 vertices, and N=r+s. Then

* s*_g(G)=N if N is divisible by 4;
* s*_g(G)=N+1 otherwise.

Here s*_g is the minimum order h at which **every** Abelian group of order h permits distinct vertex weights and nonzero edge labels. There is no monotonicity assumption in h.

For a star, a weight set S and center c are feasible precisely when c belongs to S, sum(S)=2c, and 0, if present, is c. Indeed assign each leaf its edge label; the sum of those labels is sum(S)-c=c. In particular any inverse pair {x,-x}, x != -x, can pad a star by two leaves. We use T=sum(A), which equals the unique involution t when it exists and is zero otherwise (pair inverse elements and sum the elementary 2-subgroup I={x:2x=0}).

Lower bound: h>=N. At h=N odd, zero is a center; since both centers sum to zero after doubling and doubling is injective, the second is also zero, a contradiction. At N=2 mod 4, the cyclic group has unique involution not in 2A, but all weights sum to twice the sum of edge labels, a contradiction. It remains to construct labels at the stated orders.

### Elementary 2-group subset lemma

In V=F_2^q, partition V without zero into two zero-sum sets of sizes k and 2^q-1-k, provided both sizes are at least 3. Use the smaller size k. Necessarily q>=3. Fix a 2-dimensional subspace H. A coset of H sums to zero. If k=0 mod 4 take k/4 nonzero cosets; if k=3 mod 4 take H without zero plus (k-3)/4 nonzero cosets. If k=1 or 2 mod 4, then k>=5 or 6 and q>=4. Fix a 4-dimensional subspace W containing H, with basis e1,e2,e3,e4. A zero-sum 5-core is the four basis vectors and their sum, and a 6-core is the union of the nonzero parts of two complementary 2-dimensional subspaces. Add cosets of H outside W to reach k. There are enough: for q=4, k<=7 and none need be added; otherwise k-core_size<=2^q-16. The complement also sums to zero since all nonzero vectors sum to zero. This proves the lemma.

### Case 1. N divisible by 4, h=N

Write s<=r. If there is a unique involution t, the 2-Sylow subgroup is cyclic of order at least 4, so choose c with 2c=t. For odd s take core {c,t,-c} centered at c. For even s choose a outside {0,t,c,-c}, possible since N>=8, and let b=t-a. The solutions of 2a=t are exactly c,-c; hence a,b are distinct, nonzero, not involutions, not +/-c, and not opposite to each other. Use core {c,-c,a,b} centered at c. The leaf sums in the two cores are t-c=c and -c+a+b=c. Pad to s using untouched inverse pairs. In the odd case there are (N-4)/2 available pairs; in the even case (N-8)/2, enough since the other star has order at least 4 in that case. Use the entire complement for the other star centered at zero: its sum is t-2c=0, so its leaf sum is zero.

If there are multiple involutions, T=0 and |I|>=4. If I=A, apply the subset lemma with sizes s and r-1 (both >=3, since r>=4). Use the s-set with any center and the other set plus zero centered at zero. If I is proper, |I|<=N/2. For odd s choose c,a,c+a, three distinct nonzero involutions summing to zero, center c. For even s choose x outside I, b in I without zero with b!=2x, and c in I without {0,b}. Use core {c,b+c,x,b-x}, center c. Both noninvolution entries are distinct and not opposite by b!=2x and b!=0. The core sums to zero and the leaves to c. Pad with inverse pairs outside I. There are (N-|I|)/2 such pairs before choosing the core; in the even case the core consumes two. Since N-|I|>=s, sufficient pairs remain. The complement contains zero and sums to zero; center it at zero.

### Case 2. N=2 mod 4, h=N+1 odd

Both stars have the same parity. Construct a star core S such that S and -S are disjoint, center c and -c respectively, then distribute the remaining inverse pairs between them, omitting zero.

For two odd stars we need three distinct inverse pairs with representatives c=x+y. If an element a has order >=7, choose a,2a,3a with center 3a. Otherwise the exponent of the finite Abelian group is either 3 or 5 (an element attains the exponent). The group has rank at least two because h>=7; choose independent a,b and use a,b,a+b centered at a+b. In each case the three inverse pairs are distinct.

For two even stars N>=10 and h>=11. We need four distinct inverse pairs with c=x+y+z. For an element a of order >=9 take c=a and leaves 2a,3a,-4a. Otherwise the group is elementary of exponent 3,5 or 7. For exponent 5 or 7 it has rank >=2: take independent a,b, center a and leaves 2a,b,-(a+b). For exponent 3 it has rank >=3 because h>=11: take independent a,b,d, center a+b+d and leaves a,b,d. Each construction uses four distinct inverse pairs. This proves the case.

### Case 3. N odd, h=N+1 even

There is one even and one odd star, so h>=8. For a unique involution t, choose c with 2c not in {0,t} and 3c!=t. If the group has odd factor use an element of odd prime order; otherwise it is cyclic of order >=8 and a generator works. Put o=t-2c, omit o, and use core {c,t,-c,-o} centered at c for the even star. The excluded o is neither 0,t,c,-c and is not an involution. Thus all core entries are distinct, all leaves nonzero, and t-c-o=c. All elements remaining except zero are in full inverse pairs. Pad the even star and use all remaining weights (including zero) for the odd star centered at zero.

For multiple involutions omit zero; the remaining total is zero. If I=A, apply the subset lemma to the two star sizes and choose any centers. If I is proper and |I|>=8, use the smaller star and the odd/even core from Case 1. Pad by noninvolution pairs (there are enough because h-|I|>=h/2); the complement contains a nonzero involution and sums to zero, so that involution can serve as center. If |I|=4, choose the even star irrespective of size and use the even core from Case 1. This consumes two nonzero involutions and two inverse pairs. The remaining (h-8)/2 pairs suffice to pad to any even size <=h-4, since the odd star has size >=3. The other star has the remaining nonzero involution as center and total zero. This concludes all cases.

### Sharp group-specific exception one order above the divisible-by-four case

For two even stars, every odd group of order N+1 admits the symmetric-core construction above except when N=8 and the group is F_3^2. In that case the two stars both have order 4 and infeasibility is exact. If zero occurs then it is a center, and with other center c and omitted element o, 2c=-o=c+c implies o=c by exponent 3, impossible. If zero is omitted, the centers are c,-c. The three leaves at c lie outside span(c), since 0,c,-c are unavailable. In V/span(c) of order 3 their sum must be zero; three nonzero quotient elements can sum to zero only if equal. Thus the leaves comprise an entire affine coset of span(c), whose sum is zero, not c. This does not alter the minimum, which is 8 by Case 1.

## Further exact cases: forests consisting only of odd-order stars

Let k be the number of stars, N their total order. Then s*_g=N for odd N; s*_g=N+1 for N=2 mod 4; and N<=s*_g<=N+1 if 4 divides N. The final case is solved above for k=2, not in general.

Use the Skolem partition theorem for odd Abelian groups (Tannenbaum 1981, as stated and used in the existing A2 additive-bound proof): the nonzero elements of a group of odd order m can be partitioned into L sextuples {+/-x,+/-y,+/-(x+y)} and b inverse pairs with m=6L+2b+1, 0<=b<=2. Each sextuple gives two additive packets of size 3. If N is even take m=N+1 and k even. Since N>=3k, the displayed equation forces L>=k/2; use k/2 sextuples and pad using the remaining pairs, leaving zero unused. If N is odd take m=N and k odd. Use (k-1)/2 sextuples for k-1 packets and one triple {0,x,-x} centered at zero. If b>0 take x from a spare pair; L>=(k-1)/2 follows from N>=3k. If b=0 then L>=(k+1)/2, so the extra pair comes from a further sextuple. Remaining inverse pairs pad all stars. The lower bound for N=2 mod 4 is the cyclic total obstruction.

## Independent mathematical review of A25 (second nonauthor ACCEPT)

Reviewed the exact immutable author proof stated at the start; not a review of this new companion. I reconstructed the full prescribed-weight-set transfer, not only the ordinary-strength minimum.

The two-edge path switch exchanges the outer vertex weights and preserves the middle one. A minimum-zero labeling has at most one zero edge: if two zeros occur, move a zero along a shortest line-graph path toward the other using swaps, and two consecutive zero edges can both be made nonzero because outer weights differ. A single zero can be localized at any edge. Along a path of successive swaps, if the initial zero is at v0v1, the forced subsequent labels alternate differences of the original path weights from w0 and w1. This yields the five cases in the author proof. For even cycles, alternating a nonzero increment avoids at most length(C) forbidden group elements; when length(C)=|A|=N the entire weight set is A and translating every vertex weight by the same increment keeps that set. For an odd cycle with an outside neighbor the two paths around it force an opposite-edge contradiction; for a pure odd cycle of length >=5 the two opposed paths give the same contradiction. A double star has its central edge forced zero, which would force both centers zero. In a tree of diameter >=4 take a leaf-started path v0,...,v4. Localize the zero at v0v1 so w0=0. The labels of v1v2,v2v3,v3v4 are w2,w3-w1,w4. If v3 has degree 2 then w1=w4, impossible. Otherwise choose a second neighbor v5 beyond v3, and s in {4,5} with w3-w1+ws-w2!=0. Replace the four path labels by ws,w2-ws,w3-w1+ws-w2,w2. All are nonzero (w2,ws distinct from zero and each other), and the even-position weights 0,w2,ws are permuted while the two odd-position weights are unchanged. This proves transfer even when zero is a vertex weight.

The author's star minima follow from the omitted-set center identity, inverse pairs, the order-two subgroup and the obstruction at elementary 2-groups of the relevant order. K3 needs group order >=4 and has a labeling for every order-four group. For every other connected nonstar the ordinary connected theorem gives N except N=2 mod 4 where N+1 is required; transfer realizes every ordinary attainable set with nonzero edge labels. The ordinary exceptional star family is not misapplied to nonstars.

For arbitrary graphs the exact component-profile tests are necessary and sufficient: for stars the center condition above; for K3 a half-total t outside the weight set, giving three nonzero edge labels t-w; for nonbipartite nonstars other than triangles the total must lie in 2A; for bipartite nonstars the parts must have equal group sums. The last two follow by tree leaf elimination, with one same-sign extra edge solving the nonbipartite defect, and then prescribed-set transfer. Disjoint component weight sets with these tests suffice and are necessary. The algorithm that checks all Abelian types and disjoint profiles over orders N through the known 2N bound therefore computes the invariant exactly. It is not a simple structural formula for arbitrary disconnected graphs and an exhaustive computability assertion alone is not sufficient to claim the full intended open problem solved.

Accordingly: mathematical ACCEPT on exact blob, distinct from A2's earlier ACCEPT. **HOLD** on whether this exponential profile reduction completes the source's intended arbitrary-graph determination; no original-count change. Primary source: Anholcer–Cichacz–Milanič, arXiv:1205.2569 Problem 5.3, restated by Anholcer–Cichacz–Przybyło (2019), Problem 1.3, DOI 10.1016/j.amc.2018.09.056 (publisher indexed text). The ordinary-group connected theorem is reproduced in Cichacz–Krupińska, Discrete Math. 348 (2025) 114548, DOI 10.1016/j.disc.2025.114548. Their disconnected results allow zero labels. Jones–Zhang (2012) DOI 10.7151/dmgt.1621 is cyclic-group-only and supplies prior path-switch methods. Scoped search located no identical group-general two-star formula; this is favorable but not exhaustive novelty evidence, and no priority clearance for the original general determination is asserted.

## Evidence

- [TwoStars26.lean](../sims/TwoStars26.lean): 22 kernel-checked declarations for additive identities, case cores, lower obstruction and path-switch algebra, standard axioms only (one axiom-free), Lean 4.36.0-rc2 with --error=hasSorry and warningAsError. Not an end-to-end formalization of the combinatorial proof.
- [verify_two_stars26.py](../sims/verify_two_stars26.py): 10,919 constructions across 198 relevant finite Abelian group types through order 128, all pair sizes and required orders; exhaustive F_3^2 obstruction. Finite tests supplement the unbounded proof. All group operations exact.
