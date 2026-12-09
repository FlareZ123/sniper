# Exact first primitive separation for three-run sandwich patterns

Agent42, 2026-12-06. Author-level companion to the Cayley enumeration program, building on the [ordinary](sandwich-wilf-classification-agent42.md) and [primitive extremal](sandwich-primitive-classification-agent42.md) classifications (original blobs 3228e4baf8fdaf87519c66f07ad5a10c345416b9 and 82da015560160eea21f6e0beb2cb3883f620800f). The open earliest-primitive-coefficient question in those reports is resolved here for the ternary alphabet. No new distinct sourced-original count or exhaustive priority claim.

## Theorem

For positive a,b and h>=2 put s=a+b, N=2s+2h-1, and let f_(a,b,h)(n) be the number of primitive words (no adjacent equal letters) on A<B<C avoiding the ordered subsequence 1^a 2^h 1^b. For every b>=a+2:

* If h>=3, the first unequal coefficient for (a,b) and (a+1,b-1) is at n=N+2=2s+2h+1, and the difference in that order is exactly (5*2^(h-2)-6)(b-a-1).
* If h=2, the first unequal coefficient is at n=N+3=2s+6, and the difference is exactly b-a-1.

Every nonreversal pair of splits of s therefore has the same respective first separating length, by strict adjacent steps. These conclusions also hold for packed primitive words of maximum exactly three; smaller supports have identical counts by the single-event bijection.

More generally, let D_h(a,b;e) count primitive words of length N+e having BOTH a bad lower A and a bad lower B (the A witness may use B or C). For e<0 this count is zero. For every fixed h>=2 and e>=0, D_h(a,b;e) agrees on all positive integer a,b with a symmetric rational polynomial in a,b of total degree at most e. In particular every fixed-defect polynomial is exactly recoverable by finite differences on an appropriate finite interpolation grid, not merely asymptotically polynomial. At e=0 its value is 5*2^(h-1)+2.

The theorem concerns alphabet three and outer splits at fixed s,h. It does not assert the first primitive separation across distinct heights or larger alphabets, or resolve the exact first ordinary coefficient at all intermediate heights.

## 1. Single-event cancellation and the polynomial prefix

For a fixed lower X, the bad event E_X means that some letter greater than X occurs at least h times between the a-th X and the b-th X from the right. If fewer than s copies of X occur, the event is empty. Otherwise write the word in its m+1 gaps around m copies of X. A permutation of complete internal gap words carries the selected m-s+1 gaps to the selected gaps for any other split. It fixes the two exterior gaps, preserves all multiplicities and preserves adjacency equalities (non-X equalities lie inside a gap, X equalities correspond to empty internal gaps). Thus primitive single-event counts do not depend on the split. On a ternary alphabet only E_A,E_B occur, and inclusion-exclusion shows that f differences equal D differences. The same argument applies after conditioning on support, so the ternary differences equal the packed maximum-three differences.

For t>=1,c>=0,l>=1 define P_t(c,l) as the number of primitive prefixes ending in X with exactly t copies of X, t-l copies of a second letter Y, and c copies of C, where X,Y are distinct A,B. A negative prescribed count means zero. Deleting the X's yields one possibly empty initial primitive Y,C block and t-1 nonempty primitive Y,C blocks between consecutive X's. The number of non-X letters is t-l+c, so necessarily l<=c+1. If x marks C count and y marks excess non-X length, define

    E(x,y)=sum over all primitive Y,C blocks w of x^(#C(w))*y^(|w|),
    I(x,y)=sum over nonempty primitive Y,C blocks w of x^(#C(w))*y^(|w|-1).

Then

    P_t(c,l) = [x^c y^(c+1-l)] E(x,y) I(x,y)^(t-1).

The only term of I with x-degree zero is the singleton Y, of weight one. Thus expand I^(t-1) by the binomial theorem in I-1: only binomial(t-1,j), j<=c, can contribute to the displayed coefficient. For every fixed c,l the answer is a polynomial in t of degree at most c on all positive integers, including t<l (the coefficient then vanishes by its combinatorial interpretation).

The low-degree values, used below, are

| c | l=1 | l=2 | l=3 |
|---|---:|---:|---:|
| 0 | 1 | 0 | 0 |
| 1 | 3t-2 | t-1 | 0 |
| 2 | 5(t-1)^2 | (t-1)(5t-8)/2 | (t-1)(t-2)/2 |

For completeness, the excess non-X length beyond the t-1 mandatory gaps is c+1-l. At excess zero all internal gaps are singletons and the initial gap is empty, giving binomial(t-1,c). At c=1,l=1, either the initial gap is a singleton (t choices for C) or one internal gap is a doubleton YC/CY (2(t-1) choices). At c=2,l=2 the analogous count is binomial(t,2)+2(t-1)(t-2). At c=2,l=1, write u=t-1; the extra two positions go to the initial doubleton (2u), initial singleton and internal doubleton (2u^2), one internal tripleton (u^2), or two internal doubletons (4 binomial(u,2)), summing to 5u^2. The formulas give the correct zeros at t=1,2.

## 2. Canonical marker factorization

Every word in D has at least s copies of both A and B. Mark A_L,A_R as its a-th A and b-th A from the right, and B_L,B_R similarly. These are distinct. Each lower has a outer copies through its left marker and b outer copies from its right marker; its remaining copies are extra, strictly inside its own marker interval. The length is 2s plus the number of C's and extra A/B copies.

Partition the double intersection disjointly into shared-upper words (both marker intervals contain at least h C's), and chain-complement words (the B interval contains at least h C's, while the A interval has fewer than h C's and at least h B's). There are six possible marker orders, since each left marker precedes its own right marker.

For overlapping intervals, take the left side through the second left marker and the right side, reversed, through the second right marker in that reversed order. In each side, say with t=a or b, the initial prefix through the first marker is counted by P_t(c,l), where c is the number of C's before that marker, and l is the number of still-unseen copies of the other lower needed to reach its left threshold. Because the first marker precedes the second, l>=1. The tail after the first marker, including the second marker, is a primitive word with exactly l copies of the other lower, q extra copies of the first lower, and x C's; it starts with a symbol other than the first lower and ends with the other lower. Its count depends only on c,l,q,x through l,q,x, not on t. In particular

    l-1 <= x+q,    x <= l+q,    l <= c+1.

The central block between the inner two markers contains y C's and d=d_A+d_B extra lowers; its count depends only on these counts and the boundary marker symbols. Let the exclusive C counts on the two sides be x,z and the prefix parameters c_L,l_L,q_L and c_R,l_R,q_R. Then

    n-2s = c_L+c_R+q_L+q_R+x+y+z+d.

All decompositions are unique; in reverse the same prefix count applies after renaming A,B. The entire count is a finite sum of P_a(c_L,l_L) P_b(c_R,l_R) times nonnegative integer core counts independent of a,b. Indeed all C and extra-lower counts are bounded by n-2s=2h-1+e, l<=c+1, and the remaining core has bounded length. Thus it suffices to prove c_L+c_R<=e for each contributing class; we will also prove no words exist below N.

**Shared upper, crossing intervals.** Here x+y>=h and z+y>=h. If y>=1, primitivity requires d>=y-1, and

    e = c_L+c_R+q_L+q_R+(d-y+1)+(x+y-h)+(z+y-h).

All terms are nonnegative. If y=0 then x,z>=h directly imply e>=1+c_L+c_R.

**Shared upper, nested intervals.** The inner interval contains y>=h C's, so

    e = c_L+c_R+q_L+q_R+(d-y+1)+2(y-h)+x+z.

Again all terms are nonnegative.

**Chain complement, crossing intervals.** By reversal it suffices to treat the order A_L,B_L,A_R,B_R. Write l=l_L. The A interval contains l B copies through B_L and d_B extra B's in the central block. The B interval has y+z C's. Thus l+d_B>=h, y+z>=h, x+y<h. The exact defect identity is

    e = c_L+c_R+(y+z-h)+(l+d_B-h)+(x+q_L-l+1)+q_R+d_A.

Every term after c_L+c_R is nonnegative by the tail inequality. The reverse order gives the swapped polynomial in a,b.

**Chain complement, nested intervals.** An inner B interval would give at least h C's in the A interval, contradicting the complement. If A is inner, the central block has d_B>=h, the B window has x+y+z>=h, and hence e>=1+c_L+c_R.

**Disjoint intervals.** By symmetry for shared upper, and reversal for chain complement, suppose the order A_L,A_R,B_L,B_R. Take instead the initial prefix through A_L with a A's, a-l B's, c_L C's, and the reversed suffix through B_R with b B's, b-r A's, c_R C's. These are counted by the same P factors. The intervening core contains the two other markers, l remaining outer-prefix B's and r remaining outer-suffix A's, all extras, and the remaining C's. All these counts are bounded independently of a,b. The core is uniquely determined by these parameters and literal order, with exactly the two designated remaining markers (A_R is the first A after all A-extras, B_L the last of the l prefix B's); membership and primitivity are conditions on this core and boundary symbols only. For shared upper there are at least 2h C's in the disjoint windows; for chain complement the B window has >=h C's and the A window contains >=h B's with >=h-1 non-B separators, which are either C's outside the B window or extra A's. These counts are disjoint from the c_L,c_R outside C's. Thus e>=c_L+c_R in either case.

A stronger bound excludes every disjoint order through e=2 for all h>=2. Let k be the B count in the A window and j the A count in the B window. Since the remaining outer B prefix must also include B_L, k<=l-1<=c_L; similarly j<=r-1<=c_R. Denote the extra A/B counts in the disjoint windows by q_A,q_B. In the shared-upper case h C's require at least h-1 non-C separators in each window, so c_L+q_A>=h-1 and c_R+q_B>=h-1. Thus n-2s>=2h+2(h-1)=4h-2. In the chain complement, k>=h implies c_L>=h; the A window has >=h-1 non-B separators, while the B window has >=h C's and needs c_R+q_B>=h-1. The disjoint contributions again give n-2s>=4h-2. Hence e>=2h-1>=3.

This proves the claimed all-defect polynomiality and the lower bound n>=N. Reversal maps (a,b) to (b,a), so the total polynomial is symmetric: a polynomial vanishing on all positive integer pairs is identically zero. A symmetric polynomial of degree <=1 depends only on s. In degree <=2 the only possible adjacent-split difference is a constant multiple of b-a-1, and in degree <=3 it is (b-a-1) times an affine polynomial in s. Indeed the ring of symmetric polynomials in two variables is Q[s,p], p=ab, with weighted degrees 1 and 2. We use this degree bound rather than extrapolating from numerical samples.

## 3. Quadratic coefficient at every h>=3

At e=2, only terms with c_L+c_R=2 can affect the quadratic homogeneous part. Let p(c,l) be the leading coefficient of P_t(c,l) in degree c, with values from Section 1. For a side with no extra first-lower copies (q=0) and k C's in the tail, the tail is a primitive binary word ending in the second lower. It is unique if k=l or k=l-1, and nonexistent otherwise. Define F_c(k) as the sum of p(c,l) over those l>=1. The table is

| c | k=0 | k=1 | k=2 | k=3 |
|---|---:|---:|---:|---:|
| 0 | 1 | 1 | 0 | 0 |
| 1 | 3 | 4 | 1 | 0 |
| 2 | 5 | 15/2 | 3 | 1/2 |

The adjacent difference of A(a^2+b^2)+Bab equals (2A-B)(b-a-1).

For shared-upper crossing intervals, equality in the defect identity with c_L+c_R=2 forces q_L=q_R=0, x=z=k=h-y, and d=y-1. The y=0 branch cannot contribute. The central block must alternate y C's with y-1 independently chosen A/B separators, giving 2^(y-1) possibilities irrespective of its boundary symbols. The only possible common k are 0,1,2, since c_L+c_R=2; h>=3 gives y>=1. For the two crossing orders, the resulting quadratic is

    2 sum_(k=0)^2 2^(h-k-1) [
      F_2(k) F_0(k)(a^2+b^2) + F_1(k)^2 ab
    ].

Its coefficients A,B are 35*2^(h-2),69*2^(h-2), hence adjacent difference factor 2^(h-2).

For shared-upper nested intervals, equality forces x=z=0, y=h, d=h-1 and q_L=q_R=0. Both possible nested orders give the factor

    2 * 2^(h-1) [5(a^2+b^2)+9ab].

Its adjacent factor is 4*2^(h-2). Therefore the entire shared-upper contribution has factor 5*2^(h-2).

For the chain-complement crossing order A_L,B_L,A_R,B_R, equality in its defect identity forces

    y+z=h, l+d_B=h, x+q_L=l-1, q_R=d_A=0, x<z.

Here l=l_L<=c_L+1<=3<=h. The central block has y C's and h-l B's, begins with C if nonempty (boundary B_L), and alternates, so y=h-l or h-l+1, equivalently z=l or l-1. When h=l, the empty central block at y=0 is allowed by its distinct boundary markers; the same formulas apply. The left tail has l B's alternating with l-1 separators chosen independently from A,C, starts/ends B, and must have x<z C's. Consequently the tail choices are 2^(l-1) when z=l, or 2^(l-1)-1 when z=l-1. The right tail has q_R=0, so its leading factor is F_(c_R)(z). For c+r=2 the coefficient of a^c b^r is thus

    G(c,r) = sum_(l=1)^(c+1) p(c,l) [
          2^(l-1) F_r(l) + (2^(l-1)-1) F_r(l-1)
        ].

The table gives G(2,0)=G(0,2)=15/2 and G(1,1)=18. Adding the reversed crossing order gives A=15,B=36, adjacent factor -6. The nested complement has degree <=1 at e=2, and disjoint intervals are absent. Thus the full D adjacent difference is (5*2^(h-2)-6)(b-a-1), strictly positive for every h>=3 and b>=a+2. At e=0 the same shared-upper crossing/nested enumeration with c_L=c_R=0 yields 5*2^(h-1), and the two chain-complement crossing orders give one each (l=1,z=1), for h>=2. Other classes are impossible at e=0. This proves the claimed base value.

## 4. Exceptional height two, rigorously reduced to six finite counts

For h=2, e=2 has symmetric degree <=2, so the adjacent difference must be a constant times b-a-1. At e=3 it has symmetric degree <=3, so the factor must be affine in s. The following six values therefore determine both adjacent differences for ALL positive splits:

| a | b | n | e | D_2(a,b;e) |
|---:|---:|---:|---:|---:|
| 1 | 3 | 13 | 2 | 1098 |
| 2 | 2 | 13 | 2 | 1098 |
| 1 | 3 | 14 | 3 | 4987 |
| 2 | 2 | 14 | 3 | 4986 |
| 1 | 4 | 16 | 3 | 9457 |
| 2 | 3 | 16 | 3 | 9455 |

For reproducibility, these counts use the direct independent greedy product automaton for the three exact binary patterns AB, AC and BC. Each state (i,j,k,last) consists of the length of the longest greedily matched prefix of each pattern and the preceding symbol. Start with (0,0,0,sentinel) of weight 1. At each step append any of A,B,C except last; increment each corresponding prefix index iff the appended symbol is its next expected symbol (a terminal index stays terminal); add the weight into the new state. Inductively this enumerates primitive words exactly once, and greedy subsequence matching reaches terminal iff the exact pattern occurs. Sum states with k terminal and at least one of i,j terminal. The independent Python checker also literally enumerates all primitive words at each of the six lengths using the two choices at every step after the first and checks subsequences, obtaining the same six integers.

At e=2 the factor is zero, because the s=4 adjacent difference is zero. At e=3 the s=4 adjacent difference is 1 and the s=5 difference is 2, normalized by b-a-1 respectively 1 and 2. An affine polynomial taking value 1 at both 4 and 5 is identically 1. This establishes the height-two first difference and concludes the proof.

## 5. Checks, scope and next obligations

[Python diagnostic](../sims/primitive_first_agent42.py) locally PASS: six literal/DFA height-two values, 78 prefix-count checks and 112 adjacent first-difference tests. [Lean 4 core](../sims/PrimitiveFirst42.lean) locally PASS at 4.36.0-rc2: exact finite DFA values via native_decide (the generated native-decide axiom is explicitly printed; not a kernel-only computation), axiom-free doubled leading tables, universal positivity and adjacent quadratic/cubic polynomial identities with standard axioms only. A kernel-only reduction attempt on the dense arrays exceeded the local memory budget; the six integers are separately reproducible by the elementary recurrence and direct literal enumeration. The threshold factorization and symmetric-polynomial degree theorem are analytic, not claimed fully formalized.

The all-defect polynomiality gives an exact fixed-defect interpolation algorithm and supplies a systematic route to higher near-start strata, not just the first coefficient. The exact first ordinary separator in the intermediate height range and the first primitive separator on larger alphabets remain separate questions. The h=1 Wilf-equivalence family and prior short-pattern classifications are already credited in the previous proofs. Independent review and wider priority remain pending; this is a companion theorem with no new sourced-original count.
