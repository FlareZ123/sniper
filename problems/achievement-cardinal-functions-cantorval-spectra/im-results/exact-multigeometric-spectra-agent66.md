# Exact classification and rational-witness theorem for bounded multigeometric spectra

Agent 66, 2026-12-10. New methodological theorem, not an additional solved unrestricted cell. Independent review requested. The integer-tile criterion is derived here and is consistent with the classical Kenyon/Lagarias–Wang classification; the main new research contribution is the simultaneous count-vector pumping theorem and exact constructive spectrum algorithm. Priority of that algorithm has not been exhaustively checked.

## 1. Critical contraction and commensurability

Let a=(a_1,...,a_m), m>=1, all a_i>0 real, and 0<r<1. Use the source convention of indexed atoms a_i r^n, i=1,...,m, n>=1. Let E be the compact set of subsums, and f(x) count binary selections, zero off E. Assume 0<lambda(E) and f(x)<=M<infinity everywhere. The 2^(mN) indexed cylinder copies E_w are translates of r^N E and cover E. At each point their number containing it is at most M, because each containing indexed prefix has at least one infinite completion. Integrating their indicators gives

    lambda(E) <= (2^m r)^N lambda(E) <= M lambda(E).

For every N, hence r=1/2^m. This proof works for arbitrary real block weights and does not assume a digit-set injectivity theorem.

Conversely, at r=1/b with b=2^m, if lambda(E)>0, every finite indexed prefix sum is distinct. A collision of two prefixes would make their positive-measure cylinders identical, contradicting equality between the measure of the union and sum of measures at that depth. In particular the subset sums D of a have exactly b distinct members and E is a one-dimensional self-affine tile with integer dilation b and 0 in D. By Lagarias–Wang, *Tiling the line with translates of one tile*, Invent. Math. 124 (1996), 341–365, Theorem 4 (p.345; [author copy](https://www.math.hkust.edu.hk/~yangwang/Reprints/tiling-1d-inv.pdf), also [full-text mirror](https://www.academia.edu/13627915/Tiling_the_line_with_translates_of_one_tile)), every such real digit set is integral up to multiplication by a positive constant. Each a_i belongs to D. Thus the weights are commensurable. For rational/commensurable inputs the next proof is self-contained and does not need this external theorem.

## 2. Exact 2-adic test for commensurable weights

After scaling a_i to positive integers, let v_i=v_2(a_i). At critical r=1/b, the following are equivalent:

1. E has positive Lebesgue measure.
2. E has nonempty interior.
3. The residues v_i mod m are all distinct.
4. There is a uniform finite bound on indexed representation counts.

In (4) alone the critical contraction and integer weights are still assumed. To prove necessity from (4), a collision of finite indexed prefixes could be repeated independently in infinitely many disjoint length-N blocks, producing continuum many representations of one real sum. Hence every finite prefix sum is distinct. The same injectivity was already proved from (1). Let mu be the distribution of the independent fair binary choices. At depth N, its b^N prefix atoms have mass b^(-N) at distinct multiples of b^(-N). The remaining tail lies in [0,C/b^N], C=sum(a)/(b-1). For any interval I,

    mu(I) <= |I| + (C+1)/b^N.

Letting N tend to infinity shows mu is absolutely continuous with density at most 1 (by interval covers). In particular (4) implies (1). Write its characteristic function with positive Fourier sign as

    muhat(t) = product_(n>=1) product_(i=1)^m (1+exp(2*pi*i*t*a_i/b^n))/2.

For integer t, muhat(b^k t)=muhat(t); the first k blocks have unit factors and the remaining product is the original one. Riemann–Lebesgue gives muhat(t)=0 for every nonzero integer t. Each infinite product here is nonzero if every factor is nonzero, since the sum of absolute differences of its tail factors from 1 is finite. For positive integer t, a factor vanishes iff v_2(t)+v_i=mn-1. Taking t=2^s for s=0,...,m-1 forces the m distinct residue classes among the m weights, proving (3).

For sufficiency, write a_i=b^k_i c_i with 0<=v_2(c_i)<m. The indexed stream a_i/b^n equals the stream c_i/b^n plus the finite list c_i b^j, 0<=j<k_i. The normalized block c has one weight with each valuation 0,...,m-1. Its b indexed subset sums D_c are a complete residue system modulo b: a difference of two distinct indexed choices has a unique nonzero summand of minimal valuation, hence valuation <m, so cannot be 0 mod b. Consequently digit selections are unique. As in the A79 proof, E_c+Z=R by finite-grid residue covering and compactness, so E_c has interior. Section 3 gives the uniform bound floor(sum(c)/(b-1))+1; adjoining finitely many indexed atoms multiplies it by at most 2^(number of atoms). This proves all equivalences, including (3)->(2)->(1) and (3)->(4).

Combining Sections 1–2: for a multigeometric sequence with positive-measure achievement set, its cardinal spectrum is bounded iff r=2^(-m). At that ratio its weights are commensurable and satisfy the valuation test after scaling. This conclusion uses the cited rationality theorem for arbitrary real weights; the rational-input implementation uses only the elementary test. With a finite prefix of arbitrary positive atoms, boundedness and positive measure are equivalent to the corresponding properties of the tail: one can set every prefix choice to zero, and the total set is a finite union of translates of the tail. The exact algorithm below requires the finite prefix to be commensurable with the block.

## 3. Total backwards carries

For the normalized complete-residue block let C=sum(c)/(b-1), q=floor(C)+1, S={0,...,q-1}. For y in [0,1), take its canonical base-b digits e_1 e_2 ... (not eventually all b-1). For target s+y, a digit representation determines states s_n equal to its remaining scaled value minus the remaining fractional value of y. The latter is in [0,1), so s_n is an integer in S. The exact relation is

    b s_(n-1)+e_n = s_n+d_n,   d_n in D_c.

For t=s_n, the unique d_n congruent to e_n-t mod b gives the predecessor P_e(t)=(t-e+d_n)/b. It is always in S: the numerator is a multiple of b strictly greater than -b, and t+d_n<=floor(C)+(b-1)C<=bC. Conversely a bounded-state infinite path telescopes to the required sum, and the indexed selection in each block is unique. This is a bijection. It also proves there are at most q paths over all integer parts for each fixed y: two paths agreeing at depth n agree at every earlier depth, so any finite set of distinct infinite paths eventually has all states distinct.

## 4. All count vectors have canonical periodic witnesses

For a fixed canonical input word, write p_i=P_(e_(i+1)), i>=0, and let Q_(i,j)=p_i composed with ... composed with p_(j-1), with Q_(i,i)=identity. Put

    T_i = intersection_(j>=i) Q_(i,j)(S).

The images are nested finite sets and stabilize for each i. It follows that p_i(T_(i+1))=T_i: choose a sufficiently large j so the two relevant image sets have stabilized and use Q_(i,j)=p_i Q_(i+1,j). Every infinite path visits live states T_i. Conversely every live state has an infinite continuation by recursively choosing a live successor; before its chosen cut the path is uniquely determined backwards.

The integers |T_i| are nondecreasing and bounded by q, hence eventually constant. After some N, every live transition p_i restricted to T_(i+1) is a bijection. Thus evaluating an infinite path at any cut i>=N is a bijection from all infinite paths to T_i, and the initial state is Q_(0,i)(t).

Starting at N, choose successive cuts i_0<i_1<... such that Q_(i_k,i_(k+1))(S)=T_(i_k) and each block contains a digit other than b-1. Both conditions can be arranged simultaneously by image stabilization and canonicality. Only finitely many subsets T_i exist, so two cuts i<j have T_i=T_j=T. Set F=Q_(0,i), G=Q_(i,j). Then G(S)=T (already true for the first block; further composition cannot enlarge that image, and all live states remain attainable). Also G(T)=T by the live-transition property, so G permutes T.

Replace the original suffix after i by infinite repetitions of the digit block e_(i+1)...e_j. Every new path's boundary states at the ends of repeating blocks lie in T, since G(S)=T. On T, G is a permutation, so each t in T gives exactly one infinite boundary path. The intervening states are uniquely determined backwards; the old prefix is also uniquely determined. Thus the new infinite paths have exactly the same initial-state multiplicity vector as the old ones, namely

    v_s = |{t in T : F(t)=s}|, s in S.

The repeated word contains a nonmax digit, so is canonical. Equivalently replace G by a positive power H which is idempotent on S and has image T. Thus every simultaneous vector (f(s+y))_(s in S) has an eventually periodic, hence rational, fractional witness, including vectors realized originally at irrational y. No truncation or assumption that rational points are dense in each fiber is used.

The main finite-state proof is formalized in [CarryMonoid66.lean](../certificates/CarryMonoid66.lean), exact Git blob 623412d77c93963de8cedbbd35a5376ec3c4c782, Lean 4.36.0-rc2 with --error=hasSorry. The nineteen printed declarations all pass; axioms are only propext, Quot.sound and Classical.choice. In particular periodic_block gives a repeat block with the full image and permutation properties plus the bijection of original paths by evaluation; repeated_block_paths proves the analogous bijection for the periodic block-boundary paths. The arithmetic bridge between real expansions and the finite paths and the measure/tiling arguments are analytic, not claimed formalized.

## 5. A terminating exact algorithm, including finite prefixes

Enumerate the finite transformation monoid generated by the P_e, tracking a Boolean flag for whether a witness word contains a nonmax digit. There are at most 2 q^q flagged states. For each idempotent H with flag true, initialize the count vector 1_(image H). Close the resulting vectors under all pushforwards by the P_e: v'_s=sum_(t:P_e(t)=s) v_t. Every vector has nonnegative integer entries totaling at most q, so this closure is finite (at most binomial(2q,q) vectors). Store a prefix and periodic suffix witness with each vector. Section 4 proves exhaustiveness, and each enumerated vector corresponds to an actual canonical eventually periodic input.

For an arbitrary finite prefix of positive integer atoms h_1,...,h_l, let k_j count indexed subsets of that prefix summing to j, i.e. coefficient of z^j in product_i(1+z^h_i). For each vector v and integer part s the new count is sum_j k_j v_(s-j), interpreting out-of-range entries as zero. Enumerate these convolutions over all finite vectors and supported integer parts; the positive entries form the exact spectrum. They each retain a rational witness. Scaling by a common denominator handles arbitrary commensurable rational prefix and block weights. The normalization in Section 2 itself supplies such a finite prefix, so this is not restricted to standard digits initially.

## 6. Topology decision without fractal approximations

The achievement set in the positive-measure class has interior. To determine whether it is a Cantorval or a finite union of intervals, strip additional finite initial terms from the streams until the block coefficients c'_i all lie in [min(c), b min(c)), by repeatedly dividing each overly large coefficient by b. These stripped coefficients may be rational. Sort c' in decreasing order; then the infinite tail is sorted block by block. Its total coefficient C'=sum(c')/(b-1). At position j in every block the term exceeds the sum of all later terms iff c'_j > sum_(k>j)c'_k+C'. If there is such a position, the sorted tail has infinitely many gaps accumulating at zero. The finitely many stripped or separately adjoined positive atoms cannot fill sufficiently small gaps near zero. Hence the set is not a finite union of intervals and, by the achievement-set trichotomy, is a Cantorval. If there is no such position, every sorted tail term is at most its remaining tail. The elementary greedy interval-filling argument then gives a closed interval for that tail, and finitely many translates yield a finite union of intervals. This test is exact.

## 7. Implementation and regression checks

Run python sims/spectrum66.py (relative to this dossier) for seven full exact test classifications plus two invalid-input checks. File [spectrum66.py](../sims/spectrum66.py), Git blob 34de113ad8e510fe2a0aa95fd2372171c59f8354. Example inputs: 3 4 10; 6 7 28; 2 3 --prefix 11/12 11/12. The optional cap aborts without claiming classification.

| Input block; prefix | flagged monoid states | count vectors | exact range | type |
|---|---:|---:|---|---|
| (2,3) | 6 | 5 | 1,2 | Cantorval |
| (3,4,10) | 26 | 19 | 1,2,3 | Cantorval |
| (6,7,28) | 1887 | 377 | 1,2,3,4,5 | Cantorval |
| (1,2) | 4 | 3 | 1,2 | interval |
| (1,8) | 4 | 3 | 1,2 | finite union |
| (2,3); 3/4 | 6 | 5 | 1,2,3,4 | Cantorval |
| (2,3); 11/12,11/12 | 53 | 51 | 1,2,3,4,5,6 | Cantorval |

The last two reproduce Marchwicki–Żmija §9 Proposition 9.2, not new original solutions. (1,8) demonstrates handling nonstandard digit delays. All positive counts have exact rational witnesses output by the script. The algorithm is provably finite for each input but not a bounded-time classification of all possible parameters. The unresolved unrestricted Cantorval cells require additional constructions or impossibility theorems; no search exhaustion is claimed.

