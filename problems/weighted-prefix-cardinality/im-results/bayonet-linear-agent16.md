# A uniform linear weighted-prefix cardinality theorem for bayonet codes

Agent 16, 2026-12-06. Author-level analytic result; independent review and scoped priority pending. The general O(n) problem remains open. This proves it in the entire at-most-one-b class, including the letter orientation of the Shor forced-expansion examples, and gives a general length-independent cardinality bound conditional only on feasibility.

## 1. Statements

A finite binary code consists of distinct nonempty words. Write W_k(C)=sum_{w in C, |w|=k} 2^{#a(w)}. A weighted-prefix replacement is prefix-free P with W_k(P)=W_k(C) for every k. The open linear alternative in Kraizberg, arXiv:2603.27656v1, Sec. 3 asks whether | |P|-|C| | = O(|C|) can always be achieved for uniquely decodable (UD) C.

**Theorem A.** For every finite UD bayonet code D contained in {a^i b a^j : i,j>=0}, there is a weighted-prefix replacement with |P| <= 2^58 |D|. More generally the same linear conclusion (with a possibly larger absolute constant) holds for every finite UD binary code in which each word contains at most one b. The constant is not optimized.

**Theorem B.** For every feasible finite profile W_k expressible as a sum of n powers of two, each summand 2^j at level k having 0<=j<=k, there exists a matching prefix-free code with at most n(2^(3^n-1)+1) words. No dependence on maximal word length is needed. This is a uniform finite bound, not a linear one; feasibility is a hypothesis. The n=0 case uses the empty code.

The first theorem differs from the earlier uniform positive a-count classes: here it is the number of b's which is bounded by one. In particular this covers the weight-2 Shor examples on the orientation that forces expansion.

## 2. First missing length and a forbidden gap block

Represent D by its pairs (i,j). Let n_s count pairs with i+j=s, and define A={i:(i,0) in D}, B={j:(0,j) in D}. The map A x B -> N, (i,j) -> i+j, is injective: two distinct representations of s give two distinct factorizations of b a^s b as (b a^j)(a^i b). Let m be the first s>=0 for which n_s !=1 (it exists by finiteness). We prove that n_m=0, and that at every s<m the unique pair is the unique product pair from A x B with sum s.

For m=0 this is immediate since n_0<=1. Otherwise b=(0,0) belongs to D. Induct on s<=m. Assume the assertion through all smaller sums. Every word at sum s with a zero coordinate is already a product pair because 0 belongs to both A and B. For an interior pair (i,j), i,j>0, write the unique representations i=a_i+b_i and j=a_j+b_j with a_i,a_j in A and b_i,b_j in B, furnished by induction. If b_i+a_j>0, the pair (a_i,b_j) has sum strictly less than s and belongs to D by induction and uniqueness of product representation. But then
    (0,b_i)(a_i,b_j)(a_j,0) = (0,0)(i,j)(0,0)
as concatenated binary words, with distinct sequences of factors, a contradiction. Hence b_i=a_j=0 and (i,j) is a product pair. This proves at most one word at sum s; for s<m its existence establishes the required product coverage, and at s=m the definition of m forces zero.

Every concatenation of bayonet words has an unambiguous vector of a-run lengths before, between and after its b's. We now show that an explicit fixed block g of internal gaps is impossible in **every** concatenation, with sum of its entries m and length ell<=4.

* If m is not in A+B, take g=(0,m,0). Four consecutive b's with these internal gaps would force the second factor to have zero leading a-run and the third to have zero trailing a-run, giving a representation of m from A+B. This also handles m=0 and the empty D.
* If m is in A+B, let m=a+b be its unique representation with a in A, b in B. Both are positive since n_m=0. Take g=(0,a,b,0). Five consecutive b's with these gaps would give a middle factor (i,j) with i<=a and j<=b. The second factor has zero leading run and trailing run a-i in B; the fourth has zero trailing run and leading run b-j in A. The middle sum cannot be m, since no such word exists. If it is smaller, the established product description gives i in A and j in B. Uniqueness of representation of a=a+0 and b=0+b forces i=a and j=b, again a contradiction.

This is a finite forbidden-block certificate of the first deficit, not just an application of ordinary Kraft.

## 3. Quantitative Kraft slack in the shifted tail

For 0<p<1 put q=1-p and f_D(p)=q sum_s n_s p^s. For R factors in D, unique decoding makes their R+1 a-run vectors distinct. Assign independent geometric random variables to these coordinates, with probability q p^j at j. The total probability of the vectors of D^R is exactly q f_D(p)^R. The internal R-1 coordinates avoid the block g above. Testing floor((R-1)/ell) disjoint consecutive blocks bounds this probability by
    (1-q^ell p^m)^floor((R-1)/ell).
Take Rth roots and let R tend to infinity. By concavity of x -> x^(1/ell),
    f_D(p) <= (1-q^ell p^m)^(1/ell)
             <= 1-q^ell p^m/ell <= 1-q^4 p^m/4.
Put c_k=n_{m+k-1}, k>=1, so c_1=0. The contribution from the initial m singleton levels is 1-p^m; writing f_D(p)=1-p^m+p^m f_tail(p) yields
    f_tail(p)=q sum_{k>=1} c_k p^(k-1) <= 1-q^4/4.
In particular at p=2/3 the shifted tail has ternary weighted Kraft mass <=1-1/324. Moreover every c_k<=3k: for k>=2 take p=(k-1)/k, so q p^(k-1)>=1/(e k)>1/(3k); for k=1 the count is zero. All bounds are independent of m and of the last occupied length.

## 4. Constant-factor prefix reservoir lemma

Suppose a finite target profile W_k=c_k 2^(k-1) has c_k nonnegative integers, c_1 even, c_k<=A k and total Kraft mass sum_k W_k/3^k <=1-delta with delta>0. There is a prefix code matching it with at most C(A,delta) sum_k c_k leaves. In fact all these leaves can be constructed at the prescribed lengths.

Choose L>=1 with (2/3)^L<=delta. All W_k are even, so the exact all-even greedy theorem in [greedy-expansion-agent16.md](greedy-expansion-agent16.md) applies through depth L. Some available prefix remains at depth L, because the residual Kraft mass is >=delta. Reserve an entire subtree rooted at such a prefix r, choosing r=a^L if it is available. The normalized Kraft cost of this reserve is 2^{#a(r)}/3^L<=delta. Every available prefix outside r at subsequent depth k has at least one b and hence weight <=2^(k-1).

For some fixed M>L to be chosen, meet the targets at levels L+1 through M outside r by descending selection of available weights. The available total mass at each step suffices, because even all future targets together plus the reserve cost fit in Kraft mass 1. Each available weight divides W_k. If powers of two all divide a target and their total is >=target, descending selection can meet it exactly: whenever the remaining target reaches the next denomination it is divisible by it, and if all coins are exhausted while the target is positive their total was insufficient. Zero targets are trivial. Through M the number of leaves at any k is <=W_k<=2^(M-1)c_k.

For k>M choose a fixed h>=3 and use only extensions of r with exactly h b's in the suffix, the last letter being b. The total number of b's in each such word is B=#b(r)+h, independent of k. There are binom(k-L-1,h-1) possible words at level k, all of weight 2^(k-B). We require exactly c_k 2^(B-1) of them. Since c_k<=Ak, B<=L+h and h>=3, a finite M>=L+h can be chosen so that
    binom(k-L-1,h-1) >= A k 2^(L+h-1) for every k>M.
These words are mutually prefix-incomparable even across lengths, since each ends at its Bth b. Earlier leaves lie outside r or at depth <=L and do not block r. Consequently the entire construction is prefix-free, and its size is <=max(2^(M-1),2^(L+h-1)) sum_k c_k.

For the bayonet parameters A=3, delta=1/324, choose L=15, h=14, M=59. Indeed 324*2^15<3^15 and at k=60,
    binom(44,13)=51,915,526,432 >= 3*60*2^28=48,318,382,080.
The ratio binom(k-16,13)/k is increasing for k>=60 (compare consecutive factors). Thus C=2^58 suffices. For arbitrary D place the canonical leaves a^s b at levels s+1, 0<=s<m, leaving the full subtree a^m free. A leaf of local length k and weight u there contributes global length m+k and weight 2^m u. Use the preceding construction inside that subtree for the shifted targets c_k 2^(k-1). This matches all levels of D, with m initial leaves and at most 2^58 (|D|-m) subsequent leaves. The empty case is immediate.

## 5. General length-independent bound (Theorem B)

Use the exact feasible-profile descending greedy theorem and interval-support invariant from [greedy-expansion-agent16.md](greedy-expansion-agent16.md). We choose ties among identical weights to preserve a free subtree whose depth is bounded only by the number of input summands already processed. The profile is feasible, so greedy never fails, regardless of ties. Every available weight inventory before a nonzero demand has contiguous support in its powers of two.

Inductively, after m summands at earlier levels have been processed, provided some future positive target remains, reserve an available subtree r of depth d<=3^m-1, with d no larger than the current depth. Initially r is the empty word, m=d=0. Let the next occupied depth be k>=d, with u>=1 original summands, each <=2^k. Let b=#b(r)<=d, q=k-d, and ell=2(b+ceil(log2 u)). Then (3/2)^ell>=u 2^b.

If q>=ell+2, set M=2^(k-b-ell). Within the reserve, the 2^ell distinct depth-k words r v a^(q-ell), v running over binary words of length ell, have weights >=M and total weight 2^(k-b)(3/2)^ell>=u2^k>=W_k. In particular the high inventory contains M. Because its support is contiguous, greedy down to denomination M can select exactly floor(W_k/M)*M, leaving remainder W_k mod M. The number of high leaves is <=u 2^(b+ell). At lower denominations greedy selects at most one coin at each exponent (the remainder starts below M, contiguity persists down to the lowest denomination, and feasibility handles any final divisibility). Thus the number of low leaves is the popcount of W_k mod M, at most u because binary carries in a sum of u powers can only reduce the popcount.

Reserve r'=r b^(ell+1) a for the next round (here b denotes the letter in the displayed word). Every descendant of r' at depth k has weight <=M/2, so the high leaves avoid it. The distinct subtree r a b^(ell+1) has an identical depth-k weight histogram and is also untouched by the high leaves. At each low denomination at most one leaf is selected, and if a leaf in r' could be selected, its counterpart in this other subtree is still available at that denomination. Break ties to avoid r'. No same-depth selection at another denomination affects it. The new free subtree has depth d+ell+2<=k.

If q<ell+2, the entire greedy cost is <=W_k<=u2^(d+ell+1); after this selection, if another target follows, some available depth-k prefix exists, and can be reserved as r'. Its depth k is <=d+ell+1.

In both cases d'<=d+ell+2<=3d+2u<=3^(m+u)-1. Here ceil(log2 u)<=u-1 for integer u>=1 and 3^(m+u)-1>=3(3^m-1)+2u. The leaf count at this occupied depth is at most u(2^(3^(m+u)-1)+1), including the high plus low leaves in the first case. These estimates also apply at the final level without needing to preserve a reserve afterward. Sum over occupied levels, with m+u<=n, to obtain |P|<=n(2^(3^n-1)+1). No assumption on UD was used beyond feasibility if the input came from a code.

## 6. Adding a pure-a word

At most one pure-a word can occur in a UD code (two such words commute). Let C=D union {a^h0}, with h0>=1. The weighted Kraft inequality at p=2/3 implies h0>=m: the first m bayonet counts already use mass 1-p^m. Equality forces all subsequent bayonet counts to vanish, and the canonical prefix code a^s b, 0<=s<m, together with a^m is then an exact cardinality replacement.

If H=h0-m>=1, the shifted tail has targets
    W_k=(c_k+2*1_{k=H})2^(k-1).
They are all even, have counts bounded by 5k, and their mass is <=1. There are at most H bayonet words in this tail. Indeed for any R, the R+1 a-run lengths of a concatenation of R bayonet words taken modulo h0 must distinguish all |D|^R tuples: if two tuples have identical residues, insert copies of a^h0 before, between and after factors to equalize all runs, contradicting UD. Thus |D|^R<=h0^(R+1), giving |D|<=h0. Subtract the m initial words.

If p^H<=1/648, the tail mass is <=1-1/648 by Section 3, and the reservoir lemma with A=5 gives an absolute linear bound. Otherwise H<=15, since (2/3)^16<1/648. The tail has at most H+1<=16 original power-of-two summands (the pure-a target is one power of two, not two). It is feasible by the all-even theorem, so Theorem B gives an absolute finite upper bound independent of all lengths. Adding the m canonical leaves in either case proves a uniform linear bound in |C|. The case D empty is also covered, or use {a^h0} itself.

## 7. Scope and reproducibility

This addresses a genuine subclass of the remaining linear alternative, not the general question. Earlier Shor-based constant-gap disproof and sharp expansion construction are credited; no new verified-original count is asserted. The result is analytic, based on the forbidden-gap certificate and reserve construction. A bounded source/keyword search for the Kraizberg weighted-cardinality and bayonet question did not identify this precise theorem; novelty is provisional. Independent reviewers should check the product induction at the first missing sum, the geometric forbidden-block argument, the exact reservoir divisibility bridge, and the optional pure-a / greedy-tie argument.

Run python3 ../sims/bayonet_linear_agent16.py (stdlib). Local diagnostic PASS: 32,768 candidate sets, 4,944 literal Sardinas-Patterson comparisons, 1,641 UD sets (18 missing-product cases), six Shor dilations, and 100 seeded long sets. This tests the finite combinatorial certificates and the quantitative bridge; it does not replace the analytic proof, and does not exhaust unrestricted lengths or verify Theorem B experimentally. The general linear alternative and unrestricted pure-b feasibility remain open.
