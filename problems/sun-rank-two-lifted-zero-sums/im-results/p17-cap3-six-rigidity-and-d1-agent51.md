# Sharp p=17 cap-three six-term rigidity and final rich-line exclusion

Agent 51, 2026-12-15. Author-level proof with exact finite checks, conditional on the pinned prior inputs in [sharp quotient histograms](p17-sharp-quotient-agent51.md) and [d=2 exclusion](p17-d2-quotient-agent51.md). Independent review and compiled CI reproduction pending. This does not resolve Gate A.

## 1. Six-term rigidity whenever cap-three mass is at least 84

Let S be a hypothetical short-bad list of 97 nonzero residues in (Z/289)^2, with global truncated mass M_3>=84. The earlier transferred 3-rigidity applies. Thus every affine line has cap-three mass <=19 by the parallel Kneser bound, every type has height <=16, and the total multiplicity surplus beyond three is <=13. We prove that every target after any <=12 deletions can be corrected in <=11 terms, hence 6-term lift rigidity.

Use the same evaluation matroids contracted by evaluation at zero as in [A63's mixed-matroid proof](universal-higher-correction-agent63.md), blob 966c41e28e5f961e2e35e9dac4b78423d89ec648. For a subset U of the remainder R (|R|>=85), let j,l be its contracted quadratic and cubic ranks. Pack four independent cubic rank-8 pools, six cubic rank-7 pools, and one quadratic rank-5 pool. Total positions required are 79. By matroid union the exact deficit to pay is

    D(j,l) = 4 max(0,8-l) + 6 max(0,7-l) + (5-j).

We give all rank-mass estimates. Let P={0} union supp U. For l=0 mass is 0; for l=1,2 at most l distinct nonzero types by degree-three independence on <=4 points, so mass <=16,19, respectively (3l+13). For l=3,4,5 the geometric classification in section 2 of A63's mixed-matroid proof says either at most l nonzero types, or P lies on a line plus at most l-3 off-line points. Hence cap-three mass <=max(3l,19+3(l-3)), and total mass <=32,35,38, respectively.

For l=6 or 7, there are at least two linearly independent degree<=3 polynomials vanishing on P (uncontracted rank <=8 in the 10-dimensional polynomial space). Take their greatest common divisor in F17[x,y]. Its degree is <=2, since the polynomials are independent. If coprime, Bezout bounds their common point set by 9 points, giving mass <=3*8+13=37. If the common factor has degree 1, the common zero set is its line plus at most four points (coprime residual quadratics); mass <=19+12+13=44. If degree 2, the residual polynomials have at most one common point. A geometrically reducible quadratic has rational locus contained in at most two lines, giving mass <=38+3+13=54. A geometrically irreducible conic has at most p+1=18 rational projective points (the usual conic point bound), hence with the extra point and 0, at most 18 nonzero points. Its mass is <=3*18+13=67. So the uniform bound is 67 for both l=6,7. The same argument for one nonzero quadratic vanishing on P gives mass <=67 whenever j<=4 (including l>=8).

Check the union deficits: for l<=7, D=79-10l-j, except l=7 where the same formula gives 9-j; thus 85-D=6+10l+j. For l=0 there is no mass. For l=1,2,3,4,5 the lower bounds 16,26,36,46,56 on 85-D exceed or equal the listed mass bounds 16,19,32,35,38. For l=6,7, nonempty support implies j>=1, so 85-D>=67,77 respectively. If l>=8, deficit is only 5-j; if positive, the quadratic bound 67 pays it, and if zero nothing is needed. This proves the allocation.

Each rank-8 cubic pool gives at least a three-dimensional space of leading cubic symbols; each rank-7 cubic pool gives at least two dimensions; the full rank-5 quadratic pool gives three dimensions. In a common generic direction choose exact Y-orders 2,1,2 respectively. The generic jet assertion follows from the Wronskian of independent polynomials of degree <=3: echelonize by degree, then the leading Wronskian coefficient is a nonzero Vandermonde in distinct degrees <17. Thus a generic point permits any jet of order at most dimension-1. The proof uses the same optional-zero weighted selections and truncated group algebra as A63. There are eleven pools; degree 4*3+6*3+2=32, minimum Y-order 4*2+6+2=16. The product is a nonzero ordinary residue socle element, so every residue has an actual correction of <=11 occurrences. Deleting the union of two sublists of size <=6 and appending a common correction proves 6-term rigidity.

In particular, for any disjoint squarefree parallel pools of sizes s_i, choosing exactly r_i terms with sum r_i<=6 forces sum min(16,r_i(s_i-r_i))<=16. Indeed reduction is injective on the lifted sumset by rigidity, and the residue sumset lies on one affine line. Its lift sumset thus has size <=17, trivial stabilizer (a kernel period violates injectivity and any nonkernel period has order 289), and Kneser bounds its size below by one plus the sum of pool excesses. On an origin-line pool of s distinct nonzero residues one may insert a virtual zero and choose r of s+1; the actual selected count is <=r and the stronger excess r(s+1-r) applies. No actual zero occurrence is needed.

## 2. Rich-line residual d=1

The previous two notes show that if B<=3, then M<=16 or d<=1. Since A<=16, in either case the global surplus beyond three is <=13. The six-term rigidity theorem just proved therefore applies throughout this residual. Suppose M>=17 and d<=1. Necessarily M=17,A=16,d=1, and the off-line mass is 80. The primitive cyclic collinearity theorem applies on L; all L projected lifts vanish. One pair of distinct L residues and c-1 singleton anchors, for c<=15, supply correction coverage >=min(17,c+2). Thus a quotient-zero pattern of t=2,...,6 terms misses at most h=t-2 parallel residues when corrected within total length 17. In particular the scalar quotient is 2-short-bad.

The connected-choice lemma and restricted parallel widths from the d=2 proof apply with this new h. For labels of mass >=5, t=3 patterns have at least two distinct labels, widths >=2,3 for the 1+2 split or the one-versus-two split of distinct labels. With h=1 every pattern is fully scalar-zero by connectedness. If there are >=9 such labels, their twofold sumset is all F17. Every label belongs to a length-3 pattern, and exchange (mass>=5) makes projected lifts uniform in each label. For length 4, every pattern on those labels has combined parallel width >=4>h=2, so some corrected selection suffices by uniformity. This gives scalar 4-short-badness and C_4<=32, a contradiction to >=9 labels. Consequently at most eight labels have mass >=5.

For labels of mass >=7, length-4 patterns have widths >=3,4,5 for 1,2,3 choices. Splitting into two groups as before gives both widths >2 and sum >6, so connectedness proves scalar 4-short-badness on these labels. If there are >=7, their threefold sumset covers F17, so length-4 patterns and exchange pin uniform projected lifts on every such label. For lengths 5 and 6, every pattern uses at least two labels; each selected label has width >=3 for multiplicities 1..5, so total width >=5 exceeds h<=4. A corrected selection and uniformity give scalar 6-short-badness, contradicting C_6<=32. Hence at most six labels have mass >=7.

## 3. Necessary scalar carry consistency with paired heavy labels

For an occupied quotient support S0 subset F17^*, let P0 consist of labels whose antipode is also occupied. Since the quotient is scalar 2-short-bad, every label of P0 has uniform projected lifts: hold an opposite term fixed and exchange. Call a label heavy if its mass is >=4, and H the set of heavy labels in P0.

Every zero quotient triple pattern that touches H is fully scalar-zero. In fact fix selections from the other labels; the chosen heavy paired label has uniform projected lift, and its parallel sumset for one or two chosen terms has width >=2 (M1>=2 and M2>=3). Since h=1, varying that selection can achieve a correction. The quotient lift sum is unchanged, so all selections are zero. This applies to distinct triples and to patterns (b,b,-2b). Antipodal pair equations also hold.

As in the d=2 proof, all fully zero scalar patterns can be encoded in uniform carry variables, even when some labels are not known uniform: a partial use forces equality by exchange; if only full uses occur the mass is <=3 and averaging is legal; otherwise the label is unused and arbitrary. For each support mask S0 and each possible H subset P0, impose all pair equations, all distinct triple rows touching H, and repeated-triple rows for b in H when -2b is occupied. These are necessary. If inconsistent, reject H. For each remaining label b not in H, if its repeated-triple row touches H and is inconsistent individually with those equations, b must be singleton. Otherwise it is allowed as a repeated label in the relaxation. This gives an upper bound R on the number of repeated labels, and upper bound J on the number of heavy labels: |H| plus all unpaired labels not forced singleton. We deliberately ignore possible mutual inconsistency among those individually permissible repeated rows, so this is a safe upper bound.

Enumerate masks and heavy subsets by exact incremental Gaussian elimination modulo 17, rolling back inserted pivots on the include branch. For each support size n and minimum required heavy count h, record the maximum R over consistent (S0,H) with J>=h, or -1 if none. The complete rows from h=0 upward (omitted entries are -1) are:

| n | Maximum R for h=0,1,... |
|---:|---|
|9|9 ten times|
|10|10 eleven times|
|11|11 eleven times|
|12|12 nine times, 10|
|13|13 nine times|
|14|14 seven times, 13|
|15|15 four times, 14|
|16|16,15,14|

For support <=8 no such table is needed. This calculation uses 2,380,567 attempted include branches. All constraints are necessary, not feasibility assertions for a mass profile.

## 4. Finite histogram and quotient-balanced pool certificates

Enumerate sorted partitions of 80, at most 16 labels, each part <=19, at most eight parts >=5 and six >=7. Apply the scalar table above to count h=#parts>=4 and R=#parts>=2. For every fiber split into three balanced squarefree layers of sizes floor((m+2-l)/3), l=0,1,2. Six-rigidity imposes that the six largest positive marginal gains s-1,s-3,... from nonzero layers and 2,1,...,1 from L (one distinct pair and 15 singleton pools, with virtual zero) have sum <=16. Concavity of r(s-r) makes these gains simultaneously realizable by taking initial segments in each layer. This necessary filter leaves exactly 747 unordered profiles.

A generalized version of the previous greedy disjoint-pool certificate uses the optional-zero origin pools, too. There are four integer/rational scores and both family orders. It excludes 656 of the 747.

For the other 91, use a new quotient-balanced class certificate. Group the nonzero squarefree layers by size s; let n_s be the number of layers in the class. Their quotient labels form a multiset of multiplicity <=3. To choose q layers from a class, split its labels into three balanced squarefree groups of sizes u_0,u_1,u_2, and use the best split q_0+q_1+q_2=q. The quotient sums of the chosen labels have excess at least

    E(n_s,q) = min(16,max sum_i q_i(u_i-q_i)).

If each selected layer supplies r choices of its underlying terms, the quotient sum is multiplied by r, nonzero modulo 17. We choose a fixed r for each size class, 1<=r<=max(1,floor(s/2)), and q selected layers (possibly zero). For that class the parallel excess of each layer is r(s-r); selected cost is qr. If the sum of the class quotient excesses E is >=16, Cauchy-Davenport ensures that the selected layers can have total quotient sum zero, with the exact chosen class counts. Partition their layer excesses into two families using a subset-sum bitset, seeking A>=17 and B>=16 after origin-line fillers. A deficit da=max(0,17-A), db=max(0,16-B) can be filled from L using da+db singleton optional choices if <=17, or one fewer choice if either deficit >=2 (use the one distinct pair with excess 2, then singleton fillers). The other family and all chosen layers remain disjoint. Total cost <=17 is required. This is a sufficient Kneser certificate, without any dependence on the actual quotient labeling. It excludes 77 further profiles.

The fourteen remaining profiles all have 13 occupied labels, eight heavy labels of mass >=5, and five other labels each of mass 3. We can eliminate them simultaneously, without any pool allocation. Enumerate all (S0,H5) with |S0|=13, H5 subset S0, |H5|=8. Initialize uniform labels U=P0 and impose all antipodal pair rows. Repeatedly impose each zero triple row (including doubled-label rows, all labels have mass>=3) if it is wholly supported in H5, or touches a heavy uniform label in H5 intersect U. The first type is fully scalar-zero by the length-3 connected-choice theorem; the second is fully scalar-zero by the heavy-uniform argument above. Every label of a fully zero triple becomes uniform, since its mass >=3 and the triple uses it at most twice, so exchange applies. Add these labels to U and continue until no change. Any inconsistent system is impossible. All binom(16,13)*binom(13,8)=720720 cases are inconsistent. Hence the final fourteen profiles are impossible.

[Independent C++ checker](../sims/quotient17-d1-agent51.cpp) verifies the scalar table, 747/656/77/14 counts, and the 720720 closure cases. The exact counts were obtained by independent Code Mode exploratory calculations; check the push CI for compiled reproduction.

**Conclusion.** At N=97, B<=3, a maximum-height origin line cannot have M>=17. This completes the rich-line portion of the B<=3 branch, including d=1 and d=2 which were left by the earlier sharp quotient proof. It forces M<=16, global M_3>=84, and six-term rigidity. The diffuse cap-three case M<=16 and other B branches remain open. No original solution count increment.
