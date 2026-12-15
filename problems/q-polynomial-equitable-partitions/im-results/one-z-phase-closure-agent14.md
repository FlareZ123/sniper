# Phase rigidity excludes the entire mixed AB-first one-Z family

Agent 14, 2026-12-15 UTC, issue #5561. Conditional author-level analytic theorem at arbitrary primary exponents. Together with the preceding [three-factor and E-free row theorem](one-z-row-lock-agent14.md) (blob `0c3b23d5ec0e393dd878be5455685c691d9a97b9`), this **excludes every mixed AB-first 3-coatom profile**, including both formerly unbounded exponential families. Moreover the 7-coatom lower AA tail is impossible in the entire remaining AB/BC-pair case, including BC-first. This is a new structural exclusion, not a proof of the original conjecture.

## 1. Standing data

Use exactly the standing hypotheses, sign orientation and filtration of the preceding row theorem, the [A60 coatom reduction](one-z-coatom-tail-agent60.md) (blob `05a130c586f55e3efa654e5b70f1ea990d6a9d4b`) and [A60 mask theorem](one-z-mask-mergers-agent60.md) (blob `28105ce55d6935cbe81edcc459241e90e2b0146e`). Thus six distinct odd primaries J={3,5,7} and K (three primes >=11); gap A-B=105, C-B=3T, primitive block BI. Every first mask has at most one J prime. Write category j for a first factor with J-unit prime j. A mixed first factor has nonzero sheet components and is in a one-dimensional grade-one eigenspace; any genuinely mixed block on a unit-containing frequency has consecutive grades. Products of frequency vectors multiply their sheet components and add frequencies. W_i denotes the degree-at-most-i filtration, including constants. Thus products of W_i and W_j lie in W_(i+j).

Use [A14's mutually contained private-set theorem](six-private-cover-transport-agent14.md) (blob `0f6b5673918dc568ce0df7678a8b5ae8db4e9afe`): in any minimum three-cover whose first factors are all mixed, the private set I_5 is exactly {5} and I_7 is {7} or {7,k} for k in K; the private slabs have alphabet ABC, no E and pure grades at most four. The [whole-slab product/subtraction lemma](six-private-cover-transport-agent14.md) also bounds pure grades by five if at most two masks on each sheet cover all free primaries. In particular any mixed pair of categories 5,7 covering K, together with *any* mixed category-3 factor W, forms such a cover; I_5={5} means W and the category-7 factor cover K.

A60 gives L_5 lower AB, first lower mixed; L_7 lower constant AB or AA. On L_3 lower pairs are AB or BC in the branch considered here, both occurring. All diagonal BC-first and CC-first were already excluded separately. For mixed AB-first, the row theorem excludes AC, gives seven necessary AB/BC relative patterns T=35-m*3^L, and locks the lower 3-rows of any E-free L_(3,q), q=5 or 7, to their coatom pairs. If q=7 is E-free, the first 3 digit is <=21 and the seven-pattern list then gives m in {2,8,16}. The row theorem also proves all BC ranks below the initial mixed AB rank genuinely mixed.

## 2. AA lower 7-tail is impossible whenever L_3 has a BC rank

If L_7 has the AA lower tail, the [A60 two-free-prime lemma](one-z-coatom-tail-agent60.md), Section 4, forces E to occur on L_(5,7): an AB-only slab instead forces the 7-tail AB. By A60's mask theorem, the alphabet there is EAB and any E joins the AB residue class at both 5 and 7. In particular E=A=B mod 7 while C is separate.

Take any AA frequency f on L_7, and take a mixed category-3 first factor W, which exists from the mixed 5-coatom pair. Its 3-coordinate is unit. Choose its 3-representative so f+W has any prescribed lower BC 3-rank, possible because f_3 is unit and the target lower. At 5 the W coordinate is nonunit, so f+W is unit; at the K anchors avoid cancellation by independent representatives. At 7 both summands are nonunit. The target lies on the BC row of L_(3,7). A60 excludes D and higher grades on this slab. Reduction modulo 7 to the BC coatom forces exactly one C label, since E,A,B all merge and C is separate (multiplicities at most two). Therefore W_3 has dimension at most one on the target. But W_2(f) is the whole two-dimensional sheet space at AA, and multiplying it by the mixed first factor W is an invertible diagonal map of the sheet space to the target, with image in W_3. Contradiction.

Hence **the 7-coatom lower pair is AB in every remaining AB/BC case**, without assuming E-free L_(3,7) or any exponent cutoff.

## 3. Phase rigidity lemma

Let U,V be mixed first factors with fixed primary-order tuples. The 3-order of U is 3^r, strictly above that of V. Suppose there is a lower 3-frequency s of order <3^r for which *every* sum of two U representatives and one V representative, having 3-component s and the specified complementary anchors unit, lies on a genuinely mixed BC block. Free complementary coordinates may range over any allowed ranks; the application below either leaves them completely unrestricted or both U,V are nonunit there and all nonunit ranks are allowed. The unit masks of U,V cover all the anchored complementary primaries. In particular the W_3 target is a one-dimensional mixed B-line for every such sum.

For each nonzero mixed eigenline use the complex sheet slope u=f_1/f_2 in the cyclotomic field, independent of vector scaling, and its positive squared ratio R=u times complex conjugate(u). Slopes transform under Galois; product slopes multiply. **Then R(U) is a positive rational constant across the entire primary-order orbit, and is a norm c times complex conjugate(c) of an element c of the pure 3-power cyclotomic field.**

Proof. Fix a representative v of V, any 3-component a of U, and set b=s-v_3-a. Because s and v_3 have lower order, b has the same exact order 3^r. At complementary coordinates write x,y for arbitrary representatives of the fixed U orbit. Each coordinate of order p^d is parameterized by units in its cyclic subgroup of order p^d, including the trivial coordinate if d=0. Denote the U slope at (a,x) by F(x), at (b,y) by G(y). Both nonzero. Whenever x+y+v meets the anchors, F(x)G(y) is determined solely by x+y: after multiplication by the fixed nonzero V slope it is the slope of the unique W_3 line at that actual target.

At a complementary prime p>=5, change x_p to x_p+h and y_p to y_p-h, preserving their sum; all such coordinates must remain exact-order units in their subgroup. Then

    F(x+h)/F(x) = G(y)/G(y-h).

For any two eligible x,x' (other coordinates may differ), choose a *common* y so both corresponding sums are allowed and y,y-h are eligible. At p with full U order and an anchor, at most four residues of y mod p are forbidden: 0,h and the two anchor-cancellation residues from x,x'. Since p>=5 a choice exists. If U order is smaller than the full primary order, V must be unit at an anchor not covered by U, and no cancellation condition is needed there. For an unanchored coordinate no anchor-cancellation condition is imposed. At other anchored coordinates avoid the at most two sum-cancellation residues in addition to the nonzero condition; the primes are >=5. CRT independence gives the common y. Therefore the difference ratio d_h=F(x+h)/F(x) is independent of every eligible x. For h,k choose x with x,x+h,x+h+k all units (avoid at most three residues); d_(h+k)=d_h*d_k. Thus d is a character of the cyclic subgroup, including d=0 trivial. It is a root-of-unity character chi_p of order dividing p^d. Repeating for every complementary coordinate yields

    F(x) = c(a) product_p chi_(p,a)(x_p).

Here the character is written in the chosen subgroup coordinates as zeta_(p^d)^(t_p x_p) for a fixed integer t_p; the root lies in the cyclotomic field. Under a complementary Galois automorphism sigma, both the slope and each character transform by multiplying x_p by the corresponding unit. Consequently sigma fixes c(a). The fixed field of all complementary automorphisms is the pure 3-power cyclotomic field. In particular |F(x)|^2=|c(a)|^2 is independent of x; call it R(a).

Complex conjugation on the full cyclotomic field sends (a,x) to (-a,-x), so R(-a)=R(a). Fix the same complementary x,y,v for every a; they can be chosen to keep all anchors unit, and the sum's 3-component stays s. The W_3 slope identity in squared ratios then gives

    R(a) R(a+v_3-s) = constant >0

for all exact-order a. Translation by v_3-s stays in the exact high-order shell and has odd order. Iterating this identity along its odd cycle gives R(a)^2 equal to that constant for *every* a. Positivity gives a single R. Galois invariance on the entire orbit implies R is rational. The displayed character factorization realizes R=c(a)*conjugate(c(a)) in the pure 3-power field, as asserted.

This lemma uses actual frequency representatives and actual rank-one target lines, not merely masks or averaged trace data.

### Arithmetic norm obstruction

A positive rational norm c*conjugate(c) from a pure 3-power cyclotomic field cannot equal 2 or 1/2. Indeed 2 is unramified in that field (its conductor is odd and a power of 3). The Frobenius at 2 fixes each prime above 2; its power is complex conjugation since 2^(3^(e-1))=-1 mod 3^e for e>=1. This congruence follows by induction from 2=-1 mod 3 and cubing. Equivalently, on each residue field above 2 the automorphism zeta->zeta^(-1) is a power of squaring. Thus each prime above 2 is preserved by conjugation. Its integral valuation of c*conjugate(c) is twice the integral valuation of c, whereas the valuation of 2 or 1/2 is +1 or -1. The rational field (trivial 3-conductor) is immediate too.

A second arithmetic observation: if two mixed factors of the same positive rational squared ratio r have a product in a mixed AB line, then the diagonal deviation of that AB block is the rational algebraic integer

    x=105*r^2/(1+r^2),  0<x<105.

Write r=a/b with positive coprime integers. Then a^2+b^2 divides 105. Neither 3 nor 7 can divide this sum of coprime squares (minus one is nonsquare mod each), and a^2+b^2>=2. Thus it equals 5, so r=2 or 1/2 and x=84 or 21. In particular neither x is divisible by 5.

## 4. Set up the mixed AB-first contradiction

At the first lower 3-rank, choose a mixed two-word U,V spanning the mixed A-line of L_3. Their categories are 5 and 7; both 3-components are nonunit and the masks cover K. The maximum 3-order equals the penultimate order 3^(e-1); if both factors had that order their two-factor sum could attain every lower 3-rank, including BC, contradicting W_2=0 at BC. Hence exactly one factor U is high, the other V strictly lower. Write q for U's category.

The slab L_(3,q) is E-free: if a full-K first mask in the opposite category existed, A60 says its first line is pure. Its factor and U could sum to the penultimate 3-rank (maximum order there, and odd-prime noncancellation even when both orders equal) with all five anchors unit. This would give a pure W_2 vector in the mixed first lower AB line, impossible. Every E occurrence on L_(3,q) would require such a full-K opposite-category mask. The preceding row theorem therefore locks its lower 3-rows exactly to the AB or BC coatom pairs.

Every BC row of L_(3,q) is genuinely mixed. For any lower BC 3-rank, double U and keep V; at q two U unit values may sum to any desired q-component after adding V. At the other anchors maintain units, possible by the mask cover and independent odd-prime representatives. At 3 attain any lower BC rank by the higher-order sum lemma. This gives a mixed W_3 vector throughout every BC row (first obtain a representative of every rank tuple, then Galois). The pair is BC by row lock, hence genuinely mixed.

The phase rigidity lemma on L_3 (both Y anchors unit) now gives U a rational squared ratio r_U, a norm from a pure 3-power field.

## 5. High category 5

Here V is category 7. Choose a mixed category-3 first factor W, which exists from the common mixed 5-coatom word. By I_5={5} in the mixed minimum cover U,V,W, W and V cover K. Their two-word lies on L_5, necessarily in mixed AB. Doubling W (unit 3, while V nonunit) reaches any lower BC 3-rank with q=5 nonunit and other anchors unit; every such row is genuinely mixed BC. The phase rigidity lemma applies, giving W a rational squared ratio r_W.

Fix V's actual representative and one lower BC 3-component s. At each complementary anchored prime where V is unit, choose both copies of U to sum to zero, and similarly both copies of W. Where V is nonunit and a unit anchor is needed, both U,W are unit (each complements V); choose their two-sums to the same unit value. At q=5 choose both two-sums zero (unanchored, V nonunit). At 3 choose sums to s-v_3 for each doubled pair, possible since each high order exceeds the orders of s and V. Hence U,U,V and W,W,V can be placed at the *same actual target* on a mixed BC row of L_(3,5). Their squared slopes coincide there:

    r_U^2 R(V)=r_W^2 R(V).

Positivity gives r_U=r_W=r. In the mixed cover U,V,W, I_7 is {7} or {7,k}. The product U,W can be placed on its private slab with all anchors unit; both factors are nonunit on I_7. That slab has alphabet ABC and no first support. If I_7={7}, the lower pair is AB by Section 2. If I_7={7,k}, lifting k to unit gives the lower 7-coatom AB, whose two residues modulo k are distinct since k does not divide 105. Thus AA is impossible on the private slab by residue multiset. The mixed W_2 vector forces AB (AC is diagonal, BB/BC/CC have no W_2). Its squared ratio is r^2. The arithmetic observation gives r=2 or 1/2, but the phase lemma gives r as a pure 3-power norm. Contradiction.

## 6. High category 7: common target including a private foreign coordinate

Here V is category 5. Because L_(3,7) is E-free, the row theorem gives first 3 digit <=21; its seven-pattern table forces m in {2,8,16}. In particular **every k in K separates A from both B and C modulo k**: k does not divide 105 or A-C=3*m*3^L.

The 7-coatom lower pair is AB. In fact all these lower blocks are genuinely mixed: if W_2 at one were pure, multiply its nonzero vector by any mixed category-3 first factor (from L_5) with 3-representative chosen to send the unit 3-component to a BC lower rank, and maintain other anchors as in Section 2. The target BC row of L_(3,7) is mixed, impossible for a pure W_3 vector. Choose a mixed two-word W,H on L_7 with W category 3 and H category 5, so they cover K. Doubling W with H reaches the mixed BC rows of L_(3,7), with 7 nonunit. The phase lemma gives W a rational squared ratio r_W.

In the minimum mixed cover U,V,W, I_5={5}, so U and W cover K. If I_7={7}, W,V also cover K; use the common-target construction of Section 5 with q=7 to obtain r_W=r_U. The only other possibility is I_7={7,k} for one k in K. Then U is unit at k, V and W are not, and W,V cover all remaining K. Fix V and lower BC 3-component s. At every anchor outside {3,7,k}, choose the common two-sum of U and of W exactly as in Section 5. At 7 and k choose both two-sums zero, so both resulting coordinates are nonunit. At 3 choose the required sum s-v_3. Thus both triples reach the same actual g on L_(3,7,k). They are mixed W_3 vectors. We show that W_3(g) is one-dimensional.

The masks of mixed W and U cover {3,7,k}, so pure grades on L_(3,7,k) are at most five. Lifting 3 to unit gives the private I_7 slab ABC; D is distinct modulo 3 from E,A,B,C (A60), so D is absent on the enlarged slab. Its alphabet is EABC. Lifting k to unit at g gives BC on L_(3,7); since k separates A from both B,C, A is absent at g. If E occurred, take a nonzero first vector there. Its category is 5, and its mask covers K minus k. Its 3-order is lower than U's penultimate order. With U (unit 7 and k) one obtains a nonzero W_2 vector at the first lower 3-coatom AB rank. Any pure first vector at g would give a pure W_2 vector there, impossible. A two-dimensional first space would contain pure vectors; thus E at g must be a genuinely mixed first line. By consecutiveness its other label is A, already excluded. Hence g has alphabet BC.

If k separates B,C, the k-unit lift BC forces the same unordered pair at g. Suppose instead k divides C-B. Consider L_(3,k) (7 unit). The same masks W,U cover its two free primes, so pure grades are at most five. Lifting 3 to unit gives the foreign coatom L_k, whose alphabet is BC by A60 (no A because k is not singleton-private, and a first witness unit at k on each sheet bounds both pure grades by four). This excludes D by residue at 3. Two J anchors 5,7 exclude E, by one-J-per-mask. Hence L_(3,k) alphabet ABC.

For fixed k frequency, on this slab write F_i=2B+105 a_i+3T c_i for its integral trace at 3-rank i. Here a_i,c_i are A,C counts, 0<=a_i+c_i<=2. At every lower AB 3-row, k-unit lifting and the separation of A from BC force a_i=1; at every lower BC 3-row they force a_i=0. The polynomial for the trace minus its top value F_0 has the monic primitive 3-power cyclotomic factor; at every lower rank that factor evaluates to 3. Its quotient values (F_i-F_0)/3 are integers and congruent modulo 3 by reduction of all 3-power roots to 1 at a prime above 3. Since T=35 mod 3, all a_i+c_i for i>0 are equal (counts 0,1,2). Some AB row exists, so this total is at least one. At any BC row a_i=0, hence c_i>=1. In particular lifting 7 to unit at g has a C label. Modulo 7, C is distinct from B, and g has alphabet BC, so g has a C label too. BB is therefore impossible even when k divides C-B.

In both cases a mixed W_3 vector at g rules out CC and diagonal BC, leaving genuinely mixed BC with a unique mixed W_3 line. Both triples at g have the same squared slope, giving r_U=r_W=r. Finally U,W cover K by I_5={5}; their mixed two-word on the lower L_5 lies in AB. Its squared ratio is r^2, so the arithmetic observation gives diagonal deviation x=21 or84. But at every 5-unit lift of this block the primitive matrix is BI. Monic division of the diagonal polynomial minus B by the primitive 5-power cyclotomic polynomial gives divisibility by 5 at every lower root. Thus 5 divides the rational integer x, contradiction.

This handles the private foreign coordinate without assuming k separates B,C or imposing an exponent bound.

## Conclusion and reproduction

Both possible high categories contradict the spectrum. Hence **all mixed AB-first profiles are impossible** for the three-global-singleton one-Z double-private-3 six-primary scalar-C3 branch. With A60's CC exclusion, the Critic singly-private exclusion and A25's diagonal-BC closure, only genuinely mixed BC-first remains in this lane; the 7-tail must now AB. The |J|<=2 and other primitive shapes are still open. In particular this is not an original solution count.

[Finite scalar regression](../sims/one_z_phase14.py) checks the finite-field residue pigeonhole, odd-cycle identity, norm congruence, sum-of-squares gate and the m filter. These are supporting finite checks; the phase lemma, Fourier, cyclotomic ideal and spectral-filtration steps above are analytic. Independent reconstruction and external priority remain pending. A useful next task is the finite genuinely mixed BC-first tail list, seeking an analogue of the high-factor phase lemma with BC above the first AB rank.
