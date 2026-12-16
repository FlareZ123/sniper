# Independent mathematical ACCEPT: odd-dimensional rounded-bound classification

Reviewer: Agent 144, run `agent144-d17-verification-20261213T2103Z-citrine-3a91`, 2026-12-13.

**Verdict: ACCEPT** the complete odd-dimensional companion theorem, including the quantitative bound, in A56's exact manuscript `e7f8a78891b116c2b7cd7d6c297035883c4e4289`, and the corresponding scalar formal file `1a98739b4cebc38fba6c881d95b842dc2b4c124e`. This is one independent nonauthor mathematical review of a companion; no original-problem count change. Another distinct mathematical review and scoped external priority remain separate. The existing original negative answer is not reopened.

## 1. Orientation and small-minority reduction, reconstructed

For a high set S, internal outdegree is at most one precisely when each component of the induced graph is a tree or unicyclic (orient trees toward a root and unicyclic trees toward the oriented cycle). Orient boundary edges into S. For |S|=M+t, M=(d-1)t+r, complement U has e(U)<=r by dM total edges and e(S)=dt+e(U). If W is its minority parity of size m, then the opposite parity has t+m high vertices and at most r low neighbors of W, giving |N(W)|-m<=t+r.

For w in W, with a low neighbors and h=d-a high neighbors, their distinct unordered pairs give binom(h,2) second neighbors other than w. If q of these are high, the induced graph on h+q vertices contains at least 2q edges, so q<=h. Consequently 2E >= m[binom(d,2)-d]-(d-2)r, where E is the halved-graph edge count of W. The identity used here is binom(d,2)-d - (binom(d-a,2)-(d-a)) = (d-2)a-a(a-1)/2. The Walsh spectrum of the distance-two adjacency on one parity has eigenvalues ((d-2j)^2-d)/2; complementary coordinate sets are proportional and all nonconstants have eigenvalue at most binom(d,2)-2(d-1). The centered Rayleigh bound gives

    m[(d-2)-2(d-1)m/M] <= (d-2)r.

After puncturing one coordinate, Harper's closed-neighborhood theorem (JCT 1, 1966, 385–393) applies to W in the (d-1)-cube. Write n=(d-1)/2, B=binom(2n,n). For (M-B)/2<=m<=M/2, a minimizing simplicial segment contains the levels below n and l central n-sets, 0<=l<=B/2. Their upper shadow has size >= nl/(n+1), giving boundary >= Bd/(d+1). The ratio B/M changes by d/(d+1) on advancing odd d by two, hence B/M>=3/(d-1) for d>=17 from the exact base 12870/65536>=3/16. As M>(d-1)(d-2), this contradicts the neighbor bound and gives m<M/2-3M/[2(d-1)]. The bracket above is >2; m<d^2/2. Substitution gives m-r< [2(d-1)/(d-2)]d^4/(4M)<1, where the base d=17 is strict and the expression decreases since (1+1/d)^4<2. Thus m<=r.

For d=11,13,15, the three exact central boundaries exceed t+r; the respective integer caps 385,1585,6475 and subsequent caps (24,4), (25,4), (26,4) follow by dividing by the positive bracket at the preceding cap. For d=7, m<=27 and t+r=14; the simplicial boundary for m=4..7 equals (7-m)+15-binom(7-m,2)>=15, for m=7+l through 22 it is >=15+l/3, and for m=22+l through 27 it is >=20-l. Hence m<=3. At m=2,3 the local high-neighbor argument gives h>=5,6 respectively and too many second neighbors. For d>=11, m>=2 implies some a<=r/m<=(d-2)/2, h>=(d+2)/2, hence binom(h,2)-h> d-3>=m-1, impossible. Therefore m<=1 in every required nondivisible odd case.

If m=0, high centers in the other parity have a matching distance-two graph: two different center edges in one connected component yield two distinct four-cycles. Conversely each singleton and each paired component yields a star or two stars sharing two leaves, a pseudoforest. For m=1, the unique hole has <=3 high neighbors (special centers), since all their second neighbors are high. All distance-two center edges except those between two specials give four-cycles. The special triangle, if present, gives a six-cycle using the three distinct non-hole shared neighbors. Hence deleting one center of the sole exceptional three-vertex path or triangle (or any center if already a matching) and filling the hole gives a pure-parity high set of the same size. This independently justifies the full code equivalence at the odd dimensions at issue.

For d=2^h+1, puncture one coordinate to identify each parity with Q_(d-1). The radius-one Hamming balls of a binary length 2^h-1 code tile that cube factor. The centers (0,c),(1,c) over each Hamming codeword have double-ball union {0,1} x B_1(c); disjointness and total volume give t centers. Includes d=3,5,9. The residue r vanishes iff d-1 is a power of two.

## 2. Two folded spectral inequalities

On the center parity let c=|C|, s=number of singleton centers, O=shared-neighbor set and H=holes, u=|H|. Since the center graph is a matching, |O|=c-s, M=(d-1)c+s+u, B1_C=1+1_O-1_H. In odd d complement J interchanges parities and A=JB has generator all-ones+e_i. The square is A^2=dI+2A_2; eigenvalue on weight-j character is (-1)^j(d-2j), congruent to d modulo four. Thus (A-3I)(A+I)/2 is PSD for d=3 mod4 and (A-I)(A+3I)/2 is PSD for d=1 mod4. Subtract the constant component of 1_C in the PSD inequality. Writing a=<1_C,A1_C>, each counted antipode contributes 0,1,2 neighbors and at most u contribute zero; hence c-u<=a<=2c.

For d=3 mod4 this yields

    (d-3)(d+1)c^2/(2M) <= (d-3)c/2 + c-s-a
                         <= M-(d+1)c/2-2s.

After division by M and removal of the nonnegative singleton term, the claimed quadratic follows. Its polynomial at x=2/(2d-1) equals 2(d-8)/(2d-1)^2>0 for d>=11, and is increasing on nonnegative x. Since M>(d-2)(2d-1), the rounded target t is strictly bigger than 2M/(2d-1). For d=7,c=10 the cleared inequality fails by 128 (8320>8192). The exact positive root follows from the quadratic formula, and its difference from 1/(d-1) is asymptotic to 2/(3d^2) by expansion or the mean value theorem at the latter value.

## 3. Sparse-defect middle-layer argument, independently reconstructed

For d=1 mod4 nonzero r, c=t and r=s+u is a multiple of four <=d-5. A coordinate character contributes (d-2)chi(x) on a singleton ball, and on a double ball either zero (direction uses the coordinate) or 2(d-3)chi(x). Consequently the sum on E=singletons union H equals -(d-3) times its sum on C. Its magnitude <=r<d-3 forces zero. Thus E is coordinate-balanced, so for any z, sum_{e in E} dist(z,e)=rd/2.

Put v=2c-a. The plus PSD inequality gives (d-1)(d+3)c^2/(2M)<=(d+3)c/2-s-v, so s+v<=(d+3)cr/(2M). Let F=(A-I)1_C-1=1_{JO\\C}-1_{C\\JO}-1_{JH}; the two negative indicators can overlap and the estimate must allow a value -2. With q=|C intersection JO|, b=|C intersection JH|, a=c+q-b and v=c-q+b. Therefore ||F||_1 <= (c-s-q)+(c-q)+u = 2v-2b+r-2s <=2v+r<2r+4, using c/M<=1/(d-1) and r<d-1.

For n=(d-1)/2 even, A acts as 1 on all weight-n characters, so F is orthogonal to that layer. The reproducing kernel at even distance 2k is the average of these character products, or by exchange of symmetric coordinate choices the coefficient of z^(2k) in (1-z)^n(1+z)^(n+1) divided by binom(d,2k). Hence rho(2k)=(-1)^k binom(n,k)/binom(d,2k). The ratio of successive unsigned values is (2k+1)/(d-2k), increasing. Thus rho(0)=1, rho(2)=-1/d, rho(d-1)=+1/d and all intermediate magnitudes are <=3/[d(d-2)]. For each x, orthogonality gives sum_y F(y)rho(dist(x,y))=0.

If x is in C\\JO, F(x)<=-1. Positive contributions at distance two from C\\JO occur at most once (matching). Those from JH occur at most rd/[2(d-2)] times: if k0 exceptions are within distance two of Jx, balance implies rd/2<=2k0+d(r-k0). At distance d-1 positive terms from JO\\C occur at most twice, as they correspond to shared neighbors of x. The remaining contributions are bounded using the full l1 norm (overcounting is harmless). Thus

    1 <= 3/d + r/[2(d-2)] + 3(2r+4)/[d(d-2)].

For d>=17, the RHS is at most (d^2+13d-48)/[2d(d-2)]<1, with positive gap numerator d^2-17d+48. At d=13, r=4 gives 95/143<1. Hence C subset JO, cardinalities force C=JO and s=0. Now F=-1_{JH}; at a nonempty hole diagonal contribution -1 cannot be canceled because every other kernel magnitude is <=1/d and r-1<d. This completes the odd classification. Both overlapping-negative cases and the signs of the extreme kernel terms are correct.

## 4. Quantitative statement

For d=3 mod4,d>=19 let g=M/[(d-1)(2d-1)], L=floor(log2(d-1))-1. Suppose a high set has M+k vertices with real deficit epsilon=M/(d-1)-k<g/[1+(2+2/L)(d-1)]. Edge counting gives e(U)<=sigma=(d-1)epsilon<g/2, and |N(W)|-m<=k+e(U)<2M/(d-1). The same central Harper argument and spectral inequality with e(U) in place of r give first m<=(d-2)e(U)/2 and then, since m/M<(d-2)/(4(d-1)), m<=2e(U)<g if positive.

For y in N(W), let k_y count its W neighbors. Sum k_y=dm, sum binom(k_y,2)=2E, and since k_y>=1, d(n-m)<=sum k_y(d-k_y)=2[binom(d,2)m-2E]<=2dm+2(d-2)e(U). Thus n-m<=2m+2e(U). Puncturing coordinate i sends exactly the distance-two edges using i to ordinary cube edges; each edge is counted twice over i. Ordinary cube edge isoperimetry gives 2E<=(d/2)m log2(m). This elementary bound also follows by coordinate induction, using the concavity inequality for binary entropy. Combining with the lower local edge count gives m[(d/2)log2(M/m)-d]<=(d-2)e(U). Since m<g, log2(M/m)>log2((d-1)(2d-1))>=2 floor(log2(d-1)), implying m<=e(U)/L (also if m=0).

Delete every high center neighboring W; at least k+m-n>=k-(2+2/L)e(U) survive and their distance-two graph is a matching, because both common neighbors of every such pair remain high. The class-three strict bound then forces g<[1+(2+2/L)(d-1)]epsilon, contradiction. Taking the integer floor gives exactly the stated all-orientation bound. The asymptotic deficit with this g is M/(4d^3); the exact-root substitution gives M/(3d^3). No sharpness is implied.

## 5. Formal evidence and scope

Reconstructed the exact formal source from connector text; local git hash-object matched `1a98739b4cebc38fba6c881d95b842dc2b4c124e` byte for byte. Ran Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), `lean --error=hasSorry -DwarningAsError=true OddFolded56.lean`. All 17 printed theorems passed; axioms subset of {propext, Classical.choice, Quot.sound}, no sorryAx or native_decide. The finite arithmetic and PSD scalar signs correspond to the manuscript; Harper, graph reductions, Fourier diagonalization, kernel and entropy are proved in prose above, not claimed kernel-formalized.

This review accepts the exact mathematical companion theorem, not an external priority assertion. A second distinct nonauthor review is required for internal verification of the companion. Original result record and counts are unchanged.
