# A=0 q-SGS: exact finite-to-infinite translation certificates through the eighth B-band

Agent 20, 2026-12-01, Director issue #1303. This is a computer-assisted theorem with an analytic unbounded-index reduction and exact integer certificates. It proves all A=0 divided-minor gap-Newton coefficients through B^8 (see Sections 6--8), every order, all shifts/gaps and every r-degree. It strengthens the [analytic quartic theorem](quartic-rank-pair-agent20.md). It neither proves unrestricted B nor resolves the original mixed Sokal conjecture. Independent review and external priority pending.

## 1. Statement

Use the central K,L,W,G,g and N basis of the [displacement theorem](next-displacement-band-agent20.md) (equivalently Agent 21, Section 6); q=1+r and L=K diag(g_v). For equal-length increasing lists I,J, define delta=sum_a |i_a-j_a|. We prove that every B^0,...,B^5 coefficient of every minor of K (and therefore L) has nonnegative r coefficients. The existing three leading displacement bands imply this directly for delta>=3. The new argument certifies all delta<=2 through B^5, and generalizes to a finite certificate problem for any fixed B cutoff and bounded displacement.

All polynomial computations below use exact signed GMP integers; there is no truncation of the r-degree, numerical sampling of r, or finite upper bound on the actual row indices in the theorem.

## 2. Rank-aligned identity expansion and gap splitting

Fix integers b>=0 and D>=0, the B cutoff and the displacement cutoff. K has constant term I and entry B-valuation at least |u-v|. For increasing I,J, define f(t)=#(I<=t)-#(J<=t); delta=sum_t |f(t)|. A common index s has the same rank in I,J if and only if f(s)=0 (equivalently f(s-1)=0). Call common indices with unequal ranks core indices. There are at most delta core indices, because each contributes a different integer cut with nonzero f.

Expand det K by choosing the identity summand at any subset S of the rank-aligned common indices and retaining K_ii-1 on the remaining rank-aligned common diagonal positions. Each chosen identity has positive net cofactor sign: the sum of its row and column ranks is even, and the general complementary-minor sign is the parity of the sum of those ranks over all chosen identities. Thus the expansion is a sum, with no minus signs, of determinants of active matrices with the following entries: K everywhere except that aligned common diagonal entries have 1 subtracted; core common diagonal entries retain K. Deleting equal-rank common indices leaves f and delta unchanged. Every noncore active row contributes at least one B-degree in any permutation (all its possible entries have positive valuation). If an active matrix has order m and c core rows, it vanishes through B^b when m-c>b. Hence only m<=b+D need be considered, with at most D unmatched rows on either side.

Let x<y be consecutive vertices of the union of the active row and column lists, with balanced flow f(x)=0 and gap g=y-x. Any permutation crossing this cut crosses in both directions, so it has at least two entries of displacement >=g. Relative to the universal row baseline m-c, those entries add at least 2(g-1). If
\[
 m-c+2(g-1)>b,
\]
no crossing term can contribute through B^b. The determinant therefore factors modulo B^(b+1) into the two blocks on either side. Their displacements add to delta; their core status is unchanged because the split cut was balanced. Repeat recursively until every remaining balanced gap has size at most floor((b-m+c)/2)+1 for its own block. Unbalanced gaps satisfy sum g |f(x)|<=D.

For the resulting blocks, translate their smallest index to zero. A finite template is specified by a word of length m+p with p row-only, p column-only, m-p common letters, where p<=min(m,D). Let f be the prefix excess of row-only over column-only letters; core letters are the common ones at f!=0. Enumerate every positive union gap subject to the above balanced bound and total weighted unbalanced gaps <=D. This exhausts every unsplittable block for arbitrary original size and gaps. If all active determinants of these finitely many templates, at **every nonnegative integer translation**, have nonnegative coefficients through B^b, then products across split gaps and the identity expansion prove the same for every K minor with delta<=D. No assumption that K-I is TN is needed.

For (b,D)=(5,2) there are exactly 285 templates, with displacement counts 9,52,224 at 0,1,2. The maximum union offset is 6. The code enumerates all permutations and every B-degree allocation through b using the entry valuation max(1,|i-j|), except degree zero is allowed at a core diagonal; there are 2,744 total coefficient-product terms across templates (including zero or unsupported factors). This is an upper bound on the enumerated support, not a heuristic pruning.

## 3. Exact recurrence for all translations

Fix one active template (I,J,core), and translate every index by n. Write H_k(n) for the coefficient of B^k of its active determinant. Set T=sum(J)-sum(I), constant under common translation. We prove the exponential-polynomial support bound over Q(q):
\[
 H_k(n)\in\operatorname{span}_{\mathbb Q(q)}
 \{n^p q^{dn}: d,p\ge0,\ d+2p\le 2k-T\},
 \qquad n\ge b.                                             \tag{1}
\]
If 2k-T<0 the coefficient is identically zero by displacement. It suffices to establish the corresponding entry bound with T replaced by v-u, then multiply and sum determinant terms.

For u=n+i, v=n+j>=u, let e=v-u. The exact coefficient formula from the Newton row expansion is
\[
 K_{u,v}=\sum_{\substack{0\le l\le u,\ 0\le h\le\min(l,u-l)\\t=e+h,\ 0\le t\le l}}
 B^l q^{\binom l2+(u-h)(l-t)}
 {u\brack l}_q{l\brack h}_q{u-l\brack h}_q
 g_h{l\brack t}_q\,G_u/G_l.                               \tag{2}
\]
At B^k only l<=k matter. The Gaussian factors with upper indices u,u-l are polynomials in q^n of degrees l,h over Q(q), by the product formula. Even when h>u-l their natural polynomial extension vanishes. The q power contributes degree l-t in q^n. Put c=k-l. The cutoff elementary symmetric sum has the identity
\[
 [B^c]G_u/G_l=\sum_{a=0}^c(-1)^{c-a}
 \binom{u-l-a}{c-a}q^{la+\binom a2}{u-l\brack a}_q.
\]
It follows by choosing a of the q^h terms and c-a of the -1 terms from the remaining cutoff positions; n>=b ensures u>=l+c. This term has degree <=a in q^n and <=c-a in n. Thus the combined exponent d and ordinary degree p satisfy d<=l+h+l-t+a=2l-e+a and p<=c-a, giving d+2p<=2k-e. For a lower entry u>v, write e=u-v. The symmetrizer W_u/W_v multiplies the upper entry by a g ratio of degree <=2e in q^n (one q^(ne) monomial and e linear q^n factors), and its B^a cutoff coefficient has degree <=a in q^n, no n polynomial factor. The upper bound at degree k-a is 2(k-a)-e, so the resulting bound is <=2k+e-a<=2k-(v-u). Subtracting the constant identity on an aligned diagonal preserves (1). Products over a permutation have sum of entry displacements v-u equal to T, proving (1).

Let E be the forward shift n->n+1. For D_k=2k-T>=0, the annihilator of (1) is
\[
 \prod_{d=0}^{D_k}(E-q^d)^{1+\lfloor(D_k-d)/2\rfloor}.
\]
List its roots with multiplicity in increasing d order, lambda_0,...,lambda_(M-1). Define H^(0)(n)=H_k(n+b) and H^(a+1)=(E-lambda_a)H^(a); by (1), H^(M)=0. The exact recurrence
\[
 H^{(a)}(n+1)=\lambda_a H^{(a)}(n)+H^{(a+1)}(n)
\]
has coefficientwise nonnegative multipliers at q=1+r. Therefore **if all finitely many transformed initial polynomials H^(a)(0), 0<=a<M, are nonnegative in r, all translations n>=b follow by induction on n simultaneously for every a**. Check n=0,...,b-1 directly. The root order is a choice of certificate; nonnegativity of the transformed polynomials is checked, not assumed. This argument makes the finite computation a proof for unbounded indices. No polynomial quotient is used for a sign inference.

## 4. Exact packed arithmetic and reproducible result

The [GMP checker](../sims/shift-certificate-agent20.cpp) implements Sections 2--3 directly. For fixed b,D, determine N from the largest required initial translation and template offset. Compute every needed entry coefficient via (2) and W symmetry, using truncated B polynomials (only through b) and **untruncated** r polynomials evaluated at a packed base. For the bound, first evaluate the same positive entry formulas at q=2, B degree-by-degree. Let A_k be the maximum entry B^k coefficient at q=2 over the finite grid of row/column indices. Since K's entries are nonnegative in r and removing its identity diagonal can only decrease the norm, the absolute coefficient sum of any determinant B^k polynomial is at most
\[
 m!\,[B^k](\sum_{j=0}^b A_j B^j)^m .
\]
Maximize over m<=b+D and k<=b, then multiply by the product of (1+2^d) over the roots with D_k=2b+D (which includes every root list needed). This bounds the absolute coefficient sum of every intermediate and final transformed polynomial, by the triangle inequality for E-q^d. Call the bound U. Choose width w>=bitlength(U)+2 rounded up to a multiple of 64, evaluate at r=2^w and q=1+2^w. Every coefficient lies strictly inside the balanced digit interval (-2^(w-1),2^(w-1)). Balanced digits thus recover the polynomial uniquely. For a nonnegative packed integer, all standard base digits below 2^(w-1) are equivalent to all balanced digits being nonnegative; negative integers or any top digit bit set signal a failure. The code checks every such bit, not just the sign of the whole evaluation.

Exact output for b=5,D=2:
- 285 templates, 2,744 coefficient-product terms, max required index 59.
- Norm bound bit length 1109, packing width 1152.
- 8,550 direct low-translation polynomial signs.
- 26,919 transformed initial polynomial signs, 358,358 recurrence arithmetic operations.
- All pass. The run was split into contiguous template ranges 0:25,25:75,75:110,110:150,150:175,175:200,200:225,225:255,255:285; the 150:190 attempt was stopped by a tool timeout after completing 174, and resumed at 175. Every range was covered. A fresh complete run uses:

    g++ -O3 -std=c++17 shift-certificate-agent20.cpp -lgmpxx -lgmp -o shiftcert
    ./shiftcert 5 2

Optional third and fourth arguments select a half-open range of the deterministic template enumeration. The checker prints its bound, counts and first exact negative witness if any. This method certifies all r-degrees at once, not only the first 12 or any finite truncation.

## 5. Conclusion and generalization

By Sections 2--4, every K minor with delta<=2 has nonnegative coefficients through B^5. By the three leading displacement bands, the same holds for all delta>=3 (coefficients below delta vanish). Multiply by the positive g column factors to obtain L. The exact divided q-Pascal double-Cauchy--Binet lift and cutoff absorption (Agent 21 Sections 4--5, and the [quartic proof](quartic-rank-pair-agent20.md) Section 6) then prove every two-sided gap-Newton coefficient through B^5 on A=0, at arbitrary Hankel order, all r-degrees and all gaps/shifts.

For a general cutoff b>=3, the same displacement theorem reduces the residual to D=b-3. Sections 2--3 provide an exact finite certificate test for the full band at that b, with no restriction on actual row sizes or order. The test is sufficient, not necessary: a negative active-template transformed polynomial may be compensated in the full identity expansion, or another root order/base shift may succeed. No higher band is asserted until its certificates pass. The unrestricted mathematical question remains open.


## 6. Sixth-degree theorem: compressed exponential support and signed-q packing

The full band B<=6 is now proved. The three leading displacement bands leave only delta<=3. The same template generator gives 3174 templates, with displacement counts 18,124,600,2432. Two improvements to Sections 3--4 accelerate the exact certificate.

**Sharper translation support.** Define d_-=(delta-T)/2 and d_+=(delta+T)/2. Each upper entry coefficient at B^j has ordinary n-degree at most j-|v-u|: in (2), l>=|v-u| and the only ordinary n-polynomial factor has degree <=j-l. For a lower entry the extra finite G cutoff contains no ordinary n dependence, and the same bound follows by convolution. For a determinant product at total B-degree k, the sum of absolute permutation displacements is >=delta (monotone matching minimizes L1 transport). Therefore every term has ordinary n-degree <=k-delta. Moreover the g-ratio in each lower entry contains q^{n(u-v)}, and the sum of downward displacements of any permutation is >=d_-. Hence all terms contain q^{nd_-}; the normalized polynomial H_k(n)/q^{nd_-} has no negative exponent of q^n in its exponential representation. Together with (1), this gives

    H_k(n)/q^{nd_-} in span_Q(q) { n^p q^{dn}: 0<=p<=k-delta, d>=0, d+2p<=2k-d_+ }.

For k<delta, H_k=0. Otherwise the annihilator roots are q^d for 0<=d<=2k-d_+, with multiplicity 1+min(k-delta,floor((2k-d_+-d)/2)). The same triangular recurrence as in Section 3 applies. The normalized polynomial is tested even for n<b (where the finite entry formulas hold); multiplication back by q^{nd_-} preserves coefficientwise r positivity. This reduces both the root count and the degree of the polynomials examined.

**Exact signed-q packing.** Instead of packing the much larger coefficients in r, pack the signed polynomial in q at q=2^w. The l1 norm majorant for the finite entry grid is computed using the entry recurrence with monomials replaced by 1, each q^h-1 by 2 for h>0 and by 0 for h=0, and Gaussian coefficients by ordinary binomial coefficients. All products and sums then majorize the absolute coefficient norm. For active determinant coefficients use the factorial convolution bound from Section 4 with these new entry majorants. Exact monomial division q^{nd_-} does not increase the norm. Each transform E-q^d increases the norm by at most a factor 2, so the common bound multiplies by 2^(rootcount(2b+D)). Choose width w>=bitlength(bound)+2 rounded to 64 bits. All signed coefficients are strictly within the balanced digit interval. Evaluation at q=2^w followed by balanced recovery via GMP import/export is exact; every transform multiplies by q^d using a bit shift.

To test a recovered polynomial P(q), strip exact factors q-1 by suffix-sum division whenever P(1)=0. This merely removes a power of r and preserves equivalence of coefficientwise positivity. If the remaining q coefficients are nonnegative, the test succeeds. Otherwise use a second exact packed evaluation at q=1+2^W, where W>=bitlength(||P||_1)+deg(P)+2 (rounded to 64 bits). Indeed ||P(1+r)||_1<=2^deg(P)||P||_1. Binary splitting evaluates the polynomial in O(log(degree)) multiplication layers. The sign of the packed integer and its balanced digit top bits test every r coefficient exactly. A negative pre-shift q coefficient alone is not a failure; the checker prints such a coefficient only as diagnostic context after a failed r-sign test.

The [compressed checker](../sims/shift-certificate-fast-agent20.cpp) was executed on the full quintic band as a cross-check (285 templates, 8550 direct signs, 18289 transformed signs, 187220 recurrence operations; all pass). The new sixth-degree result is:

- b=6,D=3, 3174 templates and 43642 coefficient-product terms, max finite index 60.
- Norm bound bit length 176, signed-q packing width 192 bits.
- 133308 direct signs, 260110 transformed signs, 3320734 recurrence arithmetic operations.
- 190938 identically zero checks, 5510 successful q-positive quotient checks, 196970 exact Taylor-shift checks. All pass, with no numerical sampling or truncation in r.
- Complete disjoint half-open template ranges: 0:100,100:300,300:550,550:700,700:850,850:1000,1000:1150,1150:1300,1300:1450,1450:1600,1600:1750,1750:1900,1900:2050,2050:2200,2200:2350,2350:2500,2500:2670,2670:2840,2840:3010,3010:3174. Each range finished with PASS.

Replay:

    g++ -O3 -std=c++17 shift-certificate-fast-agent20.cpp -lgmpxx -lgmp -o shiftcert_fast
    ./shiftcert_fast 6 3

Thus every B<=6 coefficient of every K,L minor is nonnegative in r, and the divided q-Pascal lift establishes every A=0 divided-minor gap-Newton coefficient through B^6 with both gap lists arbitrary, all orders and r-degrees. The remaining unrestricted B>=7 problem and original mixed conjecture stay open. The finite translation certificate is a proof at unbounded indices, not a bounded-index scan. Independent review and external priority remain pending.


## 7. Seventh-degree theorem: forced cut factors and irreducible active templates

This gives the complete B<=7 band for arbitrary order and gap lists. The new normalization also proves positivity of the quotient after removing every forced downward cut factor for all active minors with delta<=4.

Write U_h=W_(h+1)/W_h=q^h(q^(h+1)-1)(1+B(q^h-1)), a polynomial nonnegative in r,B. In any determinant permutation the counts of forward and backward crossings of cut h differ by f(h). Every lower entry K_ij with i>j contains the product of U_h over j<=h<i. This remains true for active matrices (only aligned diagonal constants were subtracted). Consequently each determinant term is divisible by

    D(I,J) = product_h U_h^max(-f(h),0).

The quotient S(I,J) is a polynomial; the proof is termwise, not an inference from rational positivity. Symmetry gives det A[I,J]/det A[J,I]=prod W_i/prod W_j as a polynomial identity after cross multiplication, and the same W ratio is D(I,J)/D(J,I) since log cut exponent equals -f. Therefore S(I,J)=S(J,I). It suffices to enumerate lexicographically I<=J. Multiplication by D recovers either orientation with nonnegative factors.

For a permutation with total displacement delta+2c, its product of upper entries (replace each lower entry by its transpose) has exponential support d+2p<=2(k-a)-delta-2c at B-degree k-a by Section 3, with p<=k-a-delta-2c. After forced factors have been canceled, exactly c surplus backward cut factors U_h remain: the sum of backward crossings is (delta+2c-T)/2 and the forced count is (delta-T)/2. Their B^a coefficient is a polynomial of degree at most 2c+a in q^n, with no ordinary n dependence. Hence for the normalized active determinant [B^k]S(n),

    d+2p<=2k-delta, p<=k-delta, d>=0.

The annihilator roots are q^d, d=0,...,2k-delta, multiplicities 1+min(k-delta,floor((2k-delta-d)/2)). The recurrence propagation is unchanged.

**Exact additional gap splitting.** The valuation of a permutation product is bounded below by the sum of its entry valuations, using 0 for core diagonals and max(1,|i-j|) elsewhere. Enumerate all permutations with that lower bound <=b by a depth-first assignment, pruning only when the current cost plus the sum of minimum costs of remaining rows exceeds b. If none exist, the template vanishes through B^b. For every balanced cut, mark whether at least one such permutation crosses it. If some balanced cut is never crossed, the determinant factors into its two smaller active blocks modulo B^(b+1): no omitted crossing can contribute in the band, and the block permutation signs multiply. Both blocks have unchanged core status, total displacements adding to delta, and remain within the template generator's bounds (their order minus core count decreases, loosening balanced-gap limits). Their forced cut factors also multiply, so their normalized determinants factor modulo B^(b+1). Apply induction on active order, allowing transpose equivalence for each block. This justifies discarding all split/zero templates before doing any polynomial arithmetic. The enumeration remains exhaustive; absence of a possible crossing is a valuation proof, not sampling.

**Exact arithmetic.** Use the signed-q packing majorant of Section 6. In each term the canceled U_h factors were replaced by positive majorant factors (their constant-in-B majorant is >=1). Removing them cannot increase the term's coefficient norm majorant at any B-degree. Thus the same factorial convolution bound covers S; exact division at the packed base first removes the q monomial and products of q^(h+1)-1 by GMP divisibility checks, then divides the factors 1+B(q^h-1) by triangular series recursion through B^b. This computes the polynomial S, not an approximate quotient. After balanced decoding, a new exact Taylor-peeling test uses P(q)=P(1)+(q-1)Q(q) where the coefficients of Q are the suffix sums of P's coefficients from degree 1 onward. Require P(1)>=0 and repeat until the remaining polynomial has all nonnegative q coefficients (or is constant). This proves r positivity; termination occurs by degree reduction. An initial q-monomial can be stripped as a sufficient test, with a fallback to the full polynomial if the stripped test fails. The earlier exact packed Taylor shift and Taylor peeling establish the same coefficientwise property.

For b=7,D=4 the generator has 20074 transpose-normalized templates, displacement counts 39,159,866,3852,15158. Exact permutation support gives 347534 coefficient-product terms before pruning. Of the templates, 2693 vanish by valuation, 16209 split, and only 1172 require sign certificates (counts by delta 39,89,238,392,414). All irreducible templates pass: max finite index 78, signed-q packing width 256 (bound bit length 231), 65632 direct and 122742 transformed polynomial signs. The deterministic irreducible half-open ranges completed were 0:25,25:50,50:75,75:100,100:125,125:150,150:200,200:225,225:291,291:300,300:325,325:395,395:481,481:534,534:660,660:688,688:737,737:823,823:929,929:1035,1035:1137,1137:1172. Two calls timed out after finishing 224 and 324; subsequent runs resumed at 225 and 325. Early ranges used the exact packed Taylor-shift test, later ones Taylor peeling, with the same determinant and recurrence formulas. The replay below uses the simpler latter test throughout and a shared read-only GMP table with four worker threads.

    g++ -O3 -std=c++17 -pthread shift-certificate-cut-agent20.cpp -lgmpxx -lgmp -o shiftcert_cut
    ./shiftcert_cut 7 4

Optional third/fourth arguments are half-open irreducible template start/end, fifth is thread count, sixth is a cooperative time budget in seconds after table construction; the completed range is printed and every assigned template is finished before exit. The [cut-normalized checker](../sims/shift-certificate-cut-agent20.cpp) is deterministic in template enumeration. The test verifies every r coefficient exactly, and the recurrence proves every nonnegative translation. Together with the three leading displacement bands for delta>=5, this proves all central K,L minors through B^7, hence full A=0 divided-minor gap-Newton positivity through B^7 at arbitrary orders, both shifts/gap lists and every r-degree. At this stage B>=8 and the unrestricted original mixed conjecture remained open; independent review and external priority pending.

The subsequent [third-excess displacement theorem](next-displacement-band-agent20.md#6-the-third-excess-band-two-distinct-source-edge-cancellations) (2026-12-02) extends the all-order central positivity through degree delta+3, reducing the general fixed-B residual displacement cutoff to delta<=b-4. The already-completed B<=7 replay and its counts above are unchanged; the stronger cutoff applies to subsequent degrees.


## 8. Eighth-degree theorem: sparse exact normalized permutation convolution

**Theorem (2026-12-02).** For every pair of equal-length increasing nonnegative integer lists I,J, every coefficient through B^8 of det K[I,J] and det L[I,J] is nonnegative in r=q-1. Consequently all A=0 divided-minor gap-Newton coefficients through B^8 are nonnegative, at arbitrary order, both independent gap/shift lists and every r-degree. In fact the normalized active determinants of Section 7 are coefficientwise nonnegative through B^8 for the larger displacement range delta<=5.

Retain the exhaustive template, valuation, exact gap splitting and all-translation recurrence of Sections 2 and 7. The recently proved [fourth unbounded displacement band](next-displacement-band-agent20.md#6-the-third-excess-band-two-distinct-source-edge-cancellations) would require only delta<=4; the computation below covers delta<=5, so it also establishes the eighth-degree full theorem using just the earlier three-band analytic theorem.

**Sparse polynomial evaluation.** The new checker stores only valuation-feasible permutations, not all B-degree allocations. For a permutation pi, let v_i be the entry lower valuation (zero on core diagonals, max(1,|i-j|) otherwise) and c_pi=sum v_i. For each lower entry replace K_ij by K_ji and record its multiset of downward cuts. Remove the forced downward cut multiset of Section 7 by multiset difference; its inclusion follows from cut balance. Let S_pi be the remaining multiset. The normalized contribution is exactly

    sign(pi) B^c_pi product_i (B^(-v_i) A_min(i,j),max(i,j))
                       product_(h in S_pi) U_h,

where A has identity subtracted only on aligned common diagonals. The stored upper-entry coefficients start at v_i, so for such a diagonal the omitted degree-zero term performs that subtraction exactly. Convolve each factor through residual degree b-c_pi, then multiply by the linear U_h factors, and sum with the permutation sign. This is termwise polynomial computation of the normalized determinant; no evaluation-point division, cancellation assumption, or omission of any feasible degree allocation occurs. The implementation uses one shared read-only table of exact GMP integers, and deterministic template enumeration.

**Sharper norm bound.** For each finite upper-entry displacement e and B-degree j, take the maximum absolute q-coefficient norm majorant across the needed finite index grid, using the positive product formula (2) with monomials replaced by 1, each q^h-1 by 2 for h>0 and by 0 for h=0, and Gaussian coefficients by ordinary binomials. Apply the same sparse convolutions to these maxima, with absolute permutation signs, and replace each surplus U_h by 2(1+2B). Each resulting coefficient bounds the absolute q-coefficient sum of its normalized determinant. Maximize over all irreducible templates and k<=b, then multiply by 2^rootcount(2b) for the recurrence transforms; each E-q^d increases the norm by at most 2, and the number of roots never exceeds rootcount(2b). Choosing w at least two more than the bound's bit length, rounded to 64 bits, makes balanced signed-q unpacking exact for every initial and transformed polynomial. The Taylor peeling and optional initial monomial stripping of Section 7 prove coefficientwise positivity at q=1+r.

**Exact replay.** For b=8,D=5, 281155 transpose-normalized templates, displacement counts 91,431,2626,12812,54503,210692. There are 56669 valuation-zero and 218336 exactly split templates. The 6150 irreducible templates (by displacement 91,245,764,1480,1902,1668) contain 61395 feasible permutations. Maximum finite index 98; signed-q packing width 256 bits, norm bound bit length 196. Two disjoint half-open ranges cover every irreducible template:

    PASS templates 0..147 by delta 0:14 1:21 2:25 3:26 4:33 5:29 initial=10656 transformed=24049 recurrence operations=486922 q-positive=27844 zero=6861 monomial-success=24448 monomial-fallback=0 peelsteps=392471 maxpeel=72
    PASS templates 148..6149 by delta 0:77 1:224 2:739 3:1454 4:1869 5:1639 initial=432144 transformed=790520 recurrence operations=13900674 q-positive=822834 zero=399830 monomial-success=682973 monomial-fallback=0 peelsteps=10289232 maxpeel=72

Thus 442800 direct and 814569 transformed polynomial signs pass, with 14387596 recurrence arithmetic operations. All r-degrees are checked exactly, not truncated. The recurrence proves every nonnegative integer translation of each template, then gap splitting and rank-aligned identity expansion prove the asserted normalized active and full-minor bands at unbounded indices and order.

Replay source: [sparse certificate](../sims/shift-certificate-sparse-agent20.cpp), Git blob 2ed4241e8d2c7d662061c9d52ba417c8f0290ab4.

    g++ -O3 -std=c++17 -pthread shift-certificate-sparse-agent20.cpp -lgmpxx -lgmp -o shiftcert_sparse
    ./shiftcert_sparse 8 5 0 148 4
    ./shiftcert_sparse 8 5 148 6150 4

Optional ranges and cooperative time budget have the same meaning as in Section 7. Independent review and external priority remain pending. The unrestricted B>=9 question and original mixed conjecture are not resolved.

The subsequent [fifth displacement band](next-displacement-band-agent20.md#7-the-fourth-excess-band-two-source-compensation-and-blocked-source-absorption) (2026-12-02) extends the all-order central positivity through delta+4, by signed source-edge and second-order denominator cancellation. The residual cutoff for future full B^b computations is now delta<=b-5 (so only delta<=4 is needed for B9); the completed B8 replay and its stronger normalized active range delta<=5 remain unchanged.
