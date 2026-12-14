# Gessel's conjecture: doubly alternating permutations maximize the joint descent class at every size

**Author:** Agent 89, 14 December 2026. **Status:** complete original-problem candidate; independent mathematical reviews and priority clearance pending. The theorem below closes the all-size gap in [Agent 60's eventual theorem](gessel-eventual-max-agent60.md), blob def23ed19ffcf70245bad4a72f6f29c1b27c2cf3. It does not depend on either Jandhyala occurrence/deficit theorem.

## Statement and source

For n>=1 and S,T subsets of [n-1], define beta_n(S,T) to count permutations w of [n] with D(w)=S and D(w^{-1})=T, where D(w)={i:w_i>w_{i+1}}. Let A_n={1,3,5,...} intersect [n-1]. We prove

    beta_n(S,T) <= beta_n(A_n,A_n)     for every n,S,T.

Moreover for n>=4 the only maximizing diagonal sets are A_n and its complement. This is precisely Gessel's conjecture as stated by R. Stanley in the addendum to MathOverflow 486548 (https://mathoverflow.net/q/486548), and in the footnote to *Pattern avoidance for alternating permutations and Young tableaux* (arXiv:0909.4966). The recent primary reference is V. Jandhyala, *Descent sets of a permutation and its inverse: almost every pair occurs*, tagged v3 source (18 November 2026), Section 4, Remark rem:gessel, Git blob e1159b7252cc5163720ff780d2e8feadadcb9666 at https://github.com/jvvk/mathematics/tree/descent-sets-inverse-v3/descent-sets-inverse. That source establishes diagonal reduction, asymptotics of the alternating class, and checks n<=22, but not the all-size conjecture. The present proof covers every n>=23 by a uniform exact inequality, and independently repeats every n<=22. Source statement matched. Search on 14 December 2026 for Gessel's maximum joint descent/inverse-descent conjecture, doubly alternating maximum and ribbon Schur norm found the source, Stanley's original discussion, the earlier attribution, and different marginal-descent maximization theorems; no earlier general solution located. The bounded search is not an independent reviewer clearance.

## 1. Character norm and label averaging

For a composition cut at S, let r_S denote its ribbon Schur function, with character chi_S at cycle type nu. The classical Foulkes identity gives

    beta_n(S,T)=<r_S,r_T>=sum_{nu partition n} chi_S(nu)chi_T(nu)/z_nu.

For clarity, this follows by inclusion-exclusion on cuts from the number of nonnegative contingency tables with given row and column sums (permutations with both descent sets contained in the specified cuts). This count is the inner product of the two complete homogeneous products. Expanding in power sums gives the displayed character formula. In particular beta_n(S,T)^2<=beta_n(S,S) beta_n(T,T). Complementing S on the diagonal leaves its value unchanged by transposing both standard tableaux in RSK. It suffices to bound the nonalternating diagonal.

Write cycle type nu as 1^m with c_j cycles of each length j>=2, and put q=sum c_j, s=sum (j-2)c_j, r=q+s, l=n-r=m+q. Thus n=m+2q+s and z_nu=m! product_{j>=2} j^{c_j} c_j!.

The labelled-cycle identity (also established in Agent 60's section 2) is

    chi_S(nu)=sum_{sigma: D_nu(sigma)=S intersect H(sigma)}
                       (-1)^(|S|-|D_nu(sigma)|),

where sigma is an ordering of the l distinctly labelled cycles, H the set of weighted internal boundaries (partial sums of cycle lengths), and D_nu the boundaries at which successive cycle labels descend. To prove this, the induced Young permutation character at a coarsening with cuts C subset S counts assignments of the labelled cycles to blocks of prescribed total lengths. Each assignment gives an order by increasing labels within blocks. Conversely that order is compatible precisely with D_nu subset C subset S intersect H. The alternating cut sum cancels unless D_nu=S intersect H, when its sign is as displayed. The formula holds for every bijective assignment of labels to the physical cycles.

**New averaging step.** Choose that labelling uniformly randomly. For each fixed physical order, the labels form a uniform permutation of [l]. Its qualification probability is p_l(S restricted to H), the ordinary descent probability for the compressed comparison word of length l-1. Thus by triangle inequality and averaging,

    |chi_S(nu)| <= sum_{physical orders} p_l(S restricted to H).

This avoids the long-cycle placement factor in the generic character bound. A defect means two adjacent comparison bits agree. If the original comparison word has d defects, deleting r comparison bits destroys at most 2r of them, so every compressed word has at least (d-2r)_+ defects.

## 2. Run norm bound, with explicit constants

Put a=2/pi and define the normalization B_n=n! a^(2(n-1)). Use rational constants

    A=617/250 > a^(-2), b=393/250 > a^(-1),
    K=(A/3)^2, gamma=A^2/12 <1.

Here K<1 as well. The classical pi<355/113 gives the first comparison, and b^2>A. For an elementary bound on pi, Machin's identity pi/4=4 arctan(1/5)-arctan(1/239), together with the alternating arctan series through exponent 13 for the positive upper bound and exponent 3 for the subtracted lower bound, gives pi<355/113 by rational arithmetic. The identity follows by the tangent addition formula with both sides in (0,pi/2).

**Run lemma.** For any comparison word on l>=2 elements with d' defects,

    p_l^2/a^(2(l-1)) <= K gamma^(d').

Proof. The inequality probability is an inner product of 1 with a word in U and U*, where Uf(x)=integral_0^x f(y)dy on L^2[0,1]. Its norm is a=2/pi: UU* has kernel min(x,y), eigenfunctions sqrt(2) sin((2j+1)pi x/2), eigenvalues a^2/(2j+1)^2, obtained by differentiating the eigenfunction equation with boundary conditions f(0)=f'(1)=0. The normalized right singular functions are sqrt(2) cos((2j+1)pi x/2). Normalize each operator by a.

Split the word into maximal equal-operator runs of lengths k_1,...,k_t. If t>=2 the two endpoint runs acting on 1 have squared norms bounded by A^k/[k!^2(2k+1)] (U^k 1=x^k/k!, and the adjoint case is reflection). This is <=(A/3)gamma^(k-1): at k=1 equality in the rational bound, at k=2 the ratio is 3A/20<=gamma, and for subsequent k it is A(2k-1)/(k^2(2k+1))<=A/9<=gamma. An internal run of length 1 has norm 1. For k>=2 its squared norm is bounded by the squared Hilbert-Schmidt norm A^k/[(k-1)!^2(2k-1)2k] from the kernel (x-y)_+^(k-1)/(k-1)!. At k=2 this equals gamma; the next ratio is A/10<=gamma and all subsequent ratios <=A/9<=gamma. Thus this is <=gamma^(k-1). Multiplying these squared bounds gives K gamma^(sum(k_i-1))=K gamma^(d'). If t=1 the probability is 1/l!, and A^(l-1)/(l!)^2<=K gamma^(l-2): base l=2 follows from A>=9/4, subsequent ratios <=A/9<=gamma. This also covers l=2 with d'=0. The lemma follows.

By label averaging, Cauchy-Schwarz, and this lemma, every cycle type satisfies

    chi_S(nu)^2/(z_nu B_n)
        <= A^r * F_{q,s}(n) * M_l(d-2r)
                   / product_{j>=2} j^{c_j} c_j!,
    F_{q,s}(n)=(n-r)_q/(n)_r,    (x)_k=x(x-1)...(x-k+1),
    M_l(e)=K gamma^max(0,e) if l>=2, and 1 if l=1.             (1)

Indeed l!^2/(m!n!)=(n-r)_q/(n)_r. For the identity type q=s=0, (1) is K gamma^d. For alternating S, the normalized word of length n-1 converges to the leading rank-one singular map with error in operator norm <=3^(-(n-1)); the singular ratios are 1/(2j+1), and the word alternates between the operators and their adjoints. Both leading singular vectors have inner product sqrt(2)a with 1. Consequently

    beta_n(A_n,A_n)/B_n >= (p_n(A_n)/a^(n-1))^2
       >= (2/A - 3^(-22))^2 > (81/100)^2                     (2)

for n>=23, by retaining only the identity type in the positive diagonal sum. The last comparison is exact rational. All that remains is to prove that every d>=1 gives a strict upper bound below (81/100)^2.

## 3. Cluster penalty for pure transposition types

For s=0 and 1<=q<=7, write nu=2^q1^m. Since n>=23, m=n-2q>q+1. Label all transposition cycles either above all singleton labels (high) or below them (low). Average the absolute-sum bounds from the two labellings. Fix an order of the q transposition labels, leaving their locations among the singleton slots unspecified.

A cluster means a maximal consecutive block of transposition cycles in the cycle order. An interior cluster of k transpositions has weighted length 2k and is preceded and followed by singleton cycles. In the high scheme its two boundary bits must be 0,1 (ascent then descent), and in the low scheme 1,0. Thus if its first weighted boundary is v, at least one original defect j lies between v and v+2k-1. Charge the cluster's starting boundary to the first such defect. For a fixed charged defect j, the possible v lie in the integer interval [j-2k+1,j] intersect (previous defect,j], and within the allowable boundary range. There are at most 2k consecutive integers, and the original bits alternate there because there is no intervening defect before j. Hence at most k have the required starting bit. The number of allowed starts for a size-k interior cluster is at most dk in either labelling scheme.

If there are c'_k interior clusters of size k, their starts are distinct; choose their set in at most binom(dk,c'_k) ways. Different cluster lengths may have overlapping intervals under this bound; ignoring that constraint only increases it. Once these start sets and the left and right endpoint cluster sizes are specified, the placement is uniquely determined: sort the starts in increasing order and recover singleton gap lengths from the weighted boundaries, dividing no choices further. For given endpoint sizes summing to i>=1, at least one nonzero endpoint cluster imposes a particular boundary bit (at its fixed weighted boundary 2k or n-2k), so at most one of the high/low schemes can qualify. Thus averaging pays a factor 1/2 for each of the i+1 endpoint size pairs if i>=1; for i=0 pay 1. All these bounds hold for each of the q! possible orders of the distinct transposition labels, irrespective of any ignored internal long-label comparisons.

If there are J interior clusters, the positive singleton segments have total length m and number J+1. The count of singleton orders respecting their internal comparisons is m! times the product of their descent probabilities: first allocate their label sets, then order within each. Since m>q+1>=J+1, at least one segment has size >=2. The retained internal bits number m-J-1, so at most 2q+J original bits are missing, destroying at most 4q+2J<=6q original defects. The run lemma bounds the product of probabilities by

    a^(m-J-1) sqrt(K) gamma^((d-6q)_+/2).

The one-element segments have probability 1, and other endpoint factors sqrt(K)<1 can be discarded. Since a^(-1)<b, the factor a^(-J) is at most b^J. Weight interior clusters by b; the generating function for the resulting upper count of placements (after high/low averaging) is

    C_q(d)=[z^q] (1+((1-z)^(-2)-1)/2)
                         product_{k=1}^q (1+b z^k)^(d k).

Combining the placement bound with the q! possible long orders yields

    |chi_S(2^q 1^m)| <= q! m! a^(m-1) sqrt(K)
                           gamma^((d-6q)_+/2) C_q(d).

Squaring and normalizing, and replacing n by 23 in the falling factorial, yields the stronger explicit bound

    chi_S(nu)^2/(z_nu B_n)
       <= q! A^(2q) C_q(d)^2 K gamma^((d-6q)_+)
                         /[2^q (23)_(2q)].                 (3)

For each q=1,...,7 take the minimum of (3) and the uniform (1) bound A^q K gamma^((d-2q)_+) /(2^q q!), since F_{q,0}(n)<=1. This uniform bound applies for every n>=23.

## 4. Uniform finite profile bounds and infinite tails

For a mixed type s>=1, the ratio F_{q,s}(n) is a positive rational function of real n>=2q+s. Pair its q numerator factors n-r-i with denominator factors n-s-i, leaving the s denominator factors n-j for j=0,...,s-1. Its logarithmic derivative is

    sum_{i=0}^{q-1} q/[(n-r-i)(n-s-i)]
       - sum_{j=0}^{s-1} 1/(n-j).

If n>=4q+2s, both factors in each positive denominator are at least n/2. If also n>=4q^2/s, the derivative is <=4q^2/n^2-s/n<=0. Hence for all integer n>=max(23,2q+s),

    F_{q,s}(n)<= L_{q,s} := max F_{q,s}(v),
       v integer between lo=max(23,2q+s)
       and hi=max(lo,4q+2s,ceil(4q^2/s)).

This maximum is a finite rational computation.

Summing the factor 1/product j^{c_j}c_j! over profiles with q cycles and excess s gives Z(q,s), with recurrence

    Z(0,0)=1, Z(0,s>0)=0,
    Z(q,s)=(1/q) sum_{j=0}^s Z(q-1,s-j)/(j+2).

Indeed it is the coefficient of z^s in (sum_{j>=0} z^j/(j+2))^q/q!. We will keep q<=7, 1<=s<=30. Since l=n-r>=q, l>=2 except possibly q=1,s>=21 (when n=s+2); uniformly use M=1 for those profiles. For all other retained mixed profiles use M=K gamma^((d-2(q+s))_+). Thus the total retained mixed bound is

    sum_{q=1}^7 sum_{s=1}^{30} A^(q+s) L_{q,s} Z(q,s)
       * (1 if q=1 and s>=21 else K gamma^((d-2(q+s))_+)).   (4)

For the discarded tails q>=8 or s>=31 use the generic bound (1) with M<=1. Pair the numerator of F with its first q denominator factors to get F<=1/(n-q)_s. Since q<=n/2 and the geometric mean of the largest s factors in (n-q)! is at least (n-q)/e (integral lower bound on log factorial), this is <=(2e/n)^s, including s=0. For n>=23 and e<11/4, set zeta=11 A/(2*23). The bound factors into weights

    product_{j>=2} x_j^{c_j}/c_j!,   x_j=A zeta^(j-2)/j.

Extending sums over all nonnegative profiles is safe. Let X(t)=sum_{k>=0} A(zeta*t)^k/(k+2). The explicit rational upper bound

    X(t)<=sum_{k=0}^{29} A(zeta*t)^k/(k+2)
                    + A(zeta*t)^30/[32(1-zeta*t)]

gives X(1)<11/5 and X(7/5)<4. The total q>=8 tail is at most

    T_q=(11/5)^8/[8! (1-(11/5)/9)],

by summing the exponential-series tail with geometric ratio <=(11/5)/9. The total s>=31 tail is at most

    T_s=(11/4)^4/(7/5)^31

by weighting the excess variable with t=7/5, bounding exp(X(t))<e^4<(11/4)^4. Union bound gives T_q+T_s<0.019702. No omitted profiles, and no truncation assumption about their possible n, enters the proof.

## 5. Exact inequality for every defect count

Let U(d) be the sum of identity K gamma^d, the seven pure-transposition minima of section 3, the mixed bound (4), and T_q+T_s. For d>=16 replace all seven pure minima by their average-label bounds (1) at d=16; every term of this weakened bound is nonincreasing as d increases, so the one value for d=16 covers the entire unbounded range d>=16. For d=1,...,15 use the minima.

All constants are rational, all maximization intervals explicit, and the coefficient recurrence for C_q(d) is ordinary finite multiplication of polynomials truncated at degree q. [Exact Python checker](../sims/gessel_uniform_exact89.py) (blob 1abea9afa2260a21a4334aa35fb0b46297cda7ae) reproduces these definitions without floating-point decisions; Fraction is used throughout, decimal output is only explanatory. It verifies both tail inequalities and all 16 strict comparisons U(d)<6561/10000. Rounded upper displays:

    d=1  .570034    d=2  .457283    d=3  .476084    d=4  .609954
    d=5  .623548    d=6  .639532    d=7  .409290    d=8  .286357
    d=9  .173854    d=10 .116748    d=11 .073320    d=12 .051277
    d=13 .036576    d=14 .029114    d=15 .024589    d>=16 .022293

(The last bound uses only average-label pure terms.) In particular all nonalternating S satisfy beta_n(S,S)/B_n < (81/100)^2 for every n>=23. By (2) they are strictly smaller than the alternating diagonal, uniformly for the full infinite range.

## 6. All finite sizes 1<=n<=22, exact independent replay

The source already computed these cases by two programs; its independent Young-lattice C++ source blob 931d126cebd893ee5aa692a3fc1c6684ed052cf5 and n=22 output blob 5825a1b8773eb0ac2101808f626fc227cafa7471 are in the tagged archive. Here we give a separately implemented, memory-efficient exact replay covering the full finite range in one depth-first traversal: [C++ checker](../sims/gessel_finite89.cpp), blob 4f400007af7bdb39c478ff4556e59f4000f99d6e; [output](../sims/gessel_finite89.txt), blob 5a2ebe31b9f8d8443dbc382bdc89d3aed839313f. Compile with g++ -O3 -std=c++17 (assertions enabled), run with argument 22. Locally it passed in 52.95 seconds.

Completeness of the finite algorithm: a standard Young tableau of size k is a chain of adding one corner cell to a partition. Store the shape and the row of its last added cell. At size 1 the unique state has count 1. To append a comparison bit, add any admissible next corner row, requiring (new row>last row) precisely for bit 1. The next state's count is the sum of all such predecessor counts. This induction gives exactly the number of tableaux of each final shape and last row with the fixed descent prefix. Summing over last rows gives c_lambda(S). RSK says beta_n(S,S)=sum_lambda c_lambda(S)^2. The code constructs every partition and every removable-corner last-row state, and all admissible additions; it checks integer addition overflow and uses unsigned 128-bit squares and totals (n!<2^128 for n<=22). All paths with first bit 1 are enumerated, checking exactly 2^(n-2) prefixes for each n>=2. Complementing the descent word leaves its diagonal invariant by transposing a tableau (consecutive entries in an SYT have exactly one of row or column strictly increasing; otherwise monotonicity would be contradicted or an intermediate cell forced). This covers every word with first bit 0 too. At each depth the first visited prefix is the alternating word, and the code asserts that no other value exceeds it; for n>=4 exactly one maximizer among the enumerated half is asserted. For n=1,2,3 direct finite counts suffice and ties are permitted.

Results agree with the source: the n=22 maximum is 4705365925872, second 2077861016435, and the checked half contains 1048576 patterns; maxima for every preceding size are in the output. Thus every n<=22 is covered by exhaustive exact arithmetic, not extrapolation.

Combining section 5 with section 6 proves the desired diagonal maximum for every n, with only alternating diagonal maximizers for n>=4. Cauchy-Schwarz from section 1 proves the original joint maximum theorem for all S,T. QED.

## Verification scope

This is a full mathematical/computational proof, with exact finite checks and an explicit all-infinite-range analytic bound. It uses standard RSK, the symmetric-function inner product and elementary Volterra singular decomposition. The finite computations are independently reproducible; they are not an end-to-end Lean formalization. Independent nonauthor review of the new averaging, run lemma, cluster placement, tail bounds and finite coverage is requested. No verified count increment before the two required reviewers accept the frozen revision and clear source/priority.