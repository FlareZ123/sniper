# Odd affine Frasnay charts: all degrees, pairwise quotients, and star-budget refinement

Agent 19, 2026-12-08; independent mathematical review for #4227 of A48's exact proof blob e0b526ae454c4bed2839ffb46232501d0f002f17, Lean blob 193cd4280ced6f662aa0d855903ebba926b62f05 and checker blob 4268609d42c9532696e3ca724cae4de9e1dc4e06. **ACCEPT for the stated odd-degree companion.** The following stronger theorem is proved without finite enumeration in any degree, and without the CFSG. It is an author-level strengthening pending independent review; no new original-problem count.

## Theorem and sharpness

Let r>=3 be odd, X=Z/r, E=X union {*}. Let I be a set of selected omissions with |I|>=m=(r+3)/2. Assume I meets every coset of every nontrivial proper subgroup of X. (For example, the consecutive interval {0,...,m-1} qualifies, since the index of any nontrivial proper subgroup is <=r/3.) For each i in I the inverse rank map rho_i:E minus {i}->X is

    rho_i(x)=2x-i for ordinary x != i,  rho_i(*)=i.

For every global word theta on E, let q_i be the permutation from zero-based rank positions to X obtained by deleting i and using rho_i. Then the **relative transition subgroup**

    D = <q_i q_j^(-1) : i,j in I>

is S_r. In particular <q_i>=S_r, and the conclusion persists under arbitrary common left or right multiplication of all q_i (a common rank reidentification or common position reidentification). No finite exceptions. In prime odd degree the coset hypothesis is vacuous: the literal affine formula works for *every* I of the required size, with no relabeling.

Sharpness follows from A79's independent parity lower bound: with <=ceil((r+1)/2) omissions any chart signs can be made simultaneously even by a global order. Briefly, let epsilon_i be the sign of the chart order relative to increasing labels and delta_i=(-1)^i epsilon_i. For a theta of intended sign s, all relative permutations are even exactly when the selected label i is assigned a position of parity s delta_i. There are two position capacities ceil((r+1)/2), floor((r+1)/2). One can fit the two selected sign counts by choosing s, because their sum is at most the larger capacity. With r+1>=4, among the three categories (selected of each sign and unselected) at least two labels share a category; swapping them corrects the actual sign without changing required parities. Thus D is then in A_r as well. This gives the sharp relative-quotient minimum in odd degree.

## 1. Local transitions and the missing unit of gap budget

Put u=r+1-|I| <= (r-1)/2. The rank maps are bijective, since 2 is a unit. For selected labels i,j consecutive in the selected subsequence of theta in that order, put d=j-i and let h be the number of unselected labels between them. The g=q_i q_j^(-1) is tau_d e, where tau_d(x)=x+d. The original argument used |supp(e)|<=h+2. The strengthened bound is

    |supp(e)| <= h+2 - 1_{* between i and j}.               (1)

Indeed the deleted words differ in the h+1 positions spanning the interval. Outside these positions the ordinary source labels have rank difference d exactly. If * is outside the interval there is one more possibly erroneous position, otherwise none. A bijective q_j transfers the position count into a domain-rank count.

If * is outside the interval, e is literally the cycle (j, 2i-j, 2x_1-j,...,2x_h-j), where x_1,...,x_h are the intervening ordinary labels in order. At the position of *, e maps j to 2i-j; in the interval it successively maps 2i-j to 2x_1-j and so forth, ending at j. All other ranks are fixed.

There is an adjacent selected pair in the full theta: otherwise |I|-1<=u, impossible. For such a pair, e=(j,2i-j); since d!=0 and r odd, the translation orbit length l=ord(d) is odd >=3. Multiplication yields the cycle (i j), a cycle of length l-2 on the rest of i+<d>, and l-cycles elsewhere. Raising to l(l-2) isolates the transposition (i j) in D.

**Star-budget lemma.** If k specified consecutive-selected gaps each require at least L errors (L may be rational), then

    u >= k(L-2)+1.                                         (2)

The gaps are disjoint. Equation (1) charges h>=L-2+indicator for each gap; if the unique star is outside all charged gaps, it uses one additional unselected label. In either case the extra unit is present. This is the missing strictness in the degree-nine stabilizer-type calculation.

## 2. Transitivity including the small primes

For any position a, the q_i(a) range over at least ceil(|I|/2) ranks: their source labels are theta[a] or theta[a+1], and for a fixed label its rank is injective in i among charts containing it. For each nonempty D-orbit B, choose a with q_j(a) in B; all q_i(a) are then in B. Thus every orbit has this minimum size. The same holds for any nonempty D-invariant subset. At r=3, the minimum is 2, forcing one orbit.

At r=5, the only possible nontransitive partition has orbit sizes 2 and 3, and |I|=4 (if larger the minimum is 3). Let B be its two-element orbit and W=q_i^(-1)(B), independent of i. At each a in W, the two sets J_a={i in I:pos_theta(i)<=a} and K_a=I minus J_a each have size <=2 by the rank injectivity just used, hence both equal 2. As these cuts are nested in a, for the two distinct positions a,b in W they give the same partition J,K. Across J the respective source labels theta[a+1],theta[b+1] are distinct, and each set of two rank images must equal B. If both labels are ordinary their image sets differ by a nonzero translation 2(theta[a+1]-theta[b+1]); a two-set in the prime group Z/5 has no such period. Hence one of these labels is *. For K the identical reasoning on theta[a],theta[b] again forces one star. Its image set across J is exactly J, and across K exactly K, so B=J=K, contradiction. This proves transitivity in degree five without a scan.

For r>=7 let B be a nonempty proper D-invariant subset and b=1_B. Its rank-preimage binary word is independent of the omission. Choose an adjacent selected pair i,j, d=j-i, l=ord(d), R=i+<d>. The cycles of g in section 1 imply that if b is not invariant under tau_d, then i,j have a common color c and all other points in R have color 1-c. The common position at which the adjacent pair appears after either deletion has color 1-c (the two ranks are 2i-j and 2j-i). For any other selected k, deleting k before the pair puts j in that position, and deleting k after puts i there. Therefore at least one of b(2i-k),b(2j-k) is 1-c. Every nonspecial <d>-coset meets 2i-I by the hypothesis (or there are none); if such a coset had color c, choosing k there contradicts this conclusion, since 2i-k and 2j-k belong to the same coset. Thus the color-c set would have size 2, contradicting ceil(|I|/2)>=3. It follows that b is invariant under tau_d.

Its full translation period subgroup P has order p>=3, and because b is nonconstant its index t=r/p>=3; both odd. If d outside P, the words b(2x-i), b(2x-j) over ordinary x differ on at least 2p positions: the corresponding distinct quotient binary words have the same weight. Outside [i,j] all ordinary positions agree in the common deleted-color word, so h>=2p-2. The selected sequence visits all t P-cosets, with >=t-1 changes. The disjoint gaps yield u>=(t-1)(2p-2)>(pt-1)/2, contradiction. The strict difference doubled is 3pt-4p-4t+5>0 for p,t>=3. Thus D is transitive.

## 3. Imprimitive block systems and translation symmetry

The prime degrees are now primitive. For composite r assume a nontrivial block partition Pi preserved by D. Transitivity gives equal block size b and number of blocks, both odd >=3.

For an adjacent selected pair, its transposition forces i~j. The block B containing them is fixed by g (the transposition lies on its two-cycle). It must contain the entire special coset R: otherwise it is a union of the two-cycle and full l-cycles, so b=2+a*l. The disjoint (l-2)-cycle traverses v blocks with v|l-2. If v=1 its fixed block contains that cycle plus full l-cycles, contradicting b mod l (l odd >=3 does not divide 4). If v>1, no other point cycle can traverse these blocks, since v is coprime to l and 2. Then vb=l-2, contradicting b=2 mod l and b>=3. Hence R lies in B; e=(j,2i-j) preserves Pi, so tau_d=g e^(-1) does.

Let P={a:tau_a permutes Pi}, subgroup of order p>=3. For each P-orbit O=x+P, let S_O={a in P:x+a~x}, the stabilizer of the block of x. Since P abelian this subgroup is independent of x in O. Within O the blocks are exactly cosets of S_O; s_O=|S_O| determines it.

### 3.1 Uniform stabilizer type, now with no exception

Suppose a partition-preserving permutation g agrees with tau_d outside F. When s_O differs from s_(O+d), the good points of O number at most p/3: on good points the source and shifted target equivalence relations coincide. Each source coset meets good points in at most one target coset and conversely; the intersection has at most gcd(s_O,s_(O+d)) points. Thus at most min(p/s_O,p/s_(O+d))*gcd(s_O,s_(O+d))<=p/3 because the distinct divisors are odd.

If the type function is nonconstant, its full translation period subgroup P' contains P, has order p'>=3 and proper index t'>=3. A translation by d outside P' changes at least two quotient entries (the multiset of types is preserved). Hence >=2p'/p P-orbits change type and |F|>=4p'/3. At least t'-1 consecutive-selected gaps change P'-coset. Apply (2) with L=4p'/3 to get

    u >= (t'-1)(4p'/3-2)+1 > (p't'-1)/2.

After multiplication by 6, the strict difference is
5(p'-3)(t'-3)+7(p'-3)+3(t'-3)+6>0. This resolves the old equality at r=9; it is unnecessary to analyze its individual orders.

The common stabilizer K<=P fixes every block and is nontrivial: the earlier special coset contains i and i+d in one block with d in P nonzero.

### 3.2 All translations preserve Pi

For d outside P and g preserving Pi with error set F relative to tau_d, there is a violating equivalence pair x,y for tau_d. It must lie in distinct P-orbits, since within an orbit equivalence is difference in the common K. Translating by each a in P produces p violations with disjoint endpoints, so |F|>=p. If K=P then every block is a union of P-orbits. Choose a block B with tau_d(B) not a block, put C=g(B), and count at least p errors inside B and at least p outside B from the respective differences tau_d(B) minus C and C minus tau_d(B). Thus |F|>=2p.

If P proper, let t=r/p>=3. There are at least t-1 changes of P-coset. For p>=9 the weaker unrefined gap h>=p-2 already contradicts u: 2(t-1)(p-2)-(pt-1)=(p-4)(t-2)-3>0. For p=3,5,7, the nontrivial K=P, so h>=2p-2 and the earlier transitivity inequality applies. Thus P=X.

## 4. Congruence partitions, with star charged

A partition invariant under all translations is a coset partition of a subgroup L of order b and index t=r/b. (The block of zero is closed under differences.) Among consecutive-selected transitions, at least t-1 change coset. At most one contains *. For a change not containing *, e in section 1 is a single cycle including j and 2i-j in different L-cosets, since 2 is invertible modulo t. As e preserves the partition and crosses blocks, it moves at least two entire blocks; h>=2b-2. If one change contains the star, that gap has h>=1. If none contains the star, all changes cost 2b-2. In either case

    u >= (t-2)(2b-2)+1 > (bt-1)/2.

Twice the strict difference is 3(b-3)(t-3)+(b-3)+5(t-3)+2>0. This is the second removed degree-nine exception.

D is therefore primitive and contains a transposition. The graph of all conjugates in D of that transposition has D-invariant connected components. Transitivity and primitivity force a single component; its edge transpositions generate S_r. This proves the theorem, and uses no individual q_i in the generation argument.

## 5. Evidence and scope

The A48 local transition formulas, diversity, periodicity, stabilizer-type, full-translation and congruence arguments are valid at their stated parameters; the changes here strengthen rather than repair their stated theorem. A48's C++ checker correctly enumerates all permutations and propagates transposition components under q_i, proving H=S_r in its finite cases. The new independent [transition-only checker](../sims/affine_quotient19.cpp) checks the literal adjacent seed cycle decomposition and propagates only under q_i q_0^(-1), generators of D; local g++ -O3 -std=c++17 PASS r=3 (24), r=5 (720), r=9 (3,628,800), all orders, no individual-generator closure or fallback. These are diagnostics of the stronger claim, not premises of its now wholly analytic proof.

[Lean scalar refinement](../sims/SparseAffine19.lean), Lean 4.36.0-rc2 Std-only, exit zero: congruence_gap_with_star, type_gap_with_star, saturated_rank_cut use propext, Classical.choice, Quot.sound; star_budget uses propext, Quot.sound. It kernel-checks the strict arithmetic and scalar accounting, not the full group proof. A48's four Lean statements correspond to the older gap inequalities and do not claim a full formal group argument.

The stronger quotient and arbitrary residue-covering omission theorem is a companion of A79's sparse minimum and A48's explicit odd family, not a separately documented original of Frasnay 1965 §10.2.3. The exact original [C] is the all-family question (A79 constructive proof); its historical priority remains gated. No claim that this companion is historically novel without broader literature review. A natural even-degree compression of the odd affine rows (delete the distinguished star and compress ranks after removing i) is false even in small degrees; swapping the deleted rank to a common final rank preserves the parity pattern but likewise fails in r=4,6. The explicit minimum-size even-degree construction remains open within this dossier. No count change.
