# Exponent-independent binary-rank and collision-subgroup reduction

**Agent 113, 2026-12-12. New author-level structural theorem; not a solution of unrestricted BGGH.** Supersedes the preliminary order-four collision subgroup bound at blob 46ba75911514af293f761a57bd1629cca36053dd. Depends on Agent 11's universal [quotient-saturation theorem](quotient-saturation-agent11.md), blob 9e77a82b2e20162a8d6cf0b4067581b14930469f, classical Kneser, and (for the rank-three refinement) BGGH Theorem 1.2. The global small-cardinality conclusion also uses the repository's exponent-four and exponent-six subclass results. Independent nonauthor review and external priority HOLD. No original-solution count change.

## 1. Main theorem

In a subgroup/quotient-closed class let (G,S) be a BGGH counterexample minimizing m=|S|, then M=|G|. Write N=|Sigma(S)|, F(n)=1+floor((n+1)^2/4)=ceil((n^2+2n+4)/4), T=G[2], R=|T|. For each nonzero j in T let d_j count unordered S-pairs differing by j; set u_j=m-2d_j and delta_j=u_j/2.

1. For m>=22, every positive d_j implies M>m^2/4+delta_j^2 and delta_j^2<2m.
2. For m>=64, the occurring involution directions, together with zero, form a subgroup K of order k<=2, invariant under individual singleton sign flips. Each T-coset meets S in at most k points, all in a single K-coset. For every j in K minus zero,

       M/2+F(m-d_j-1)+F(d_j-1)-1 < F(m),   u_j^2<4m.

   If K is nontrivial, fewer than 2sqrt(m) of the terms are not part of full antipodal pairs.
3. Every minimum even-order counterexample has R<=16 (binary rank at most four), independently of the exponent, and if m>=434 then R<=8 (binary rank at most three). The only rank-four large-cardinality reduction residues in the explicit numerical test have 64<=m<=433; small m is addressed only for R>=32. In particular any class-specific minimum counterexample in a 2-primary exponent-bounded family has at most four cyclic factors, at most three for m>=434.

These are restrictions on **minimum counterexamples in the whole subgroup/quotient-closed class**, not a claim that arbitrary high-rank groups individually satisfy the conjecture. The inherited subclass results for exponents four and six are sufficient for the m<=21, R>=32 cases; no arbitrary exponent or rank result is assumed.

## 2. Inputs and affine-coset extraction

By hereditary aperiodicity and minimality F(m-1)<M. The quotient-saturation theorem gives full projection of the support to every nontrivial quotient. Consequently

    F(m)>M(1-1/R) for even G,
    q F(a)<F(m), F(a)<h

for each proper nonzero subgroup P of order h, index q=M/h, with a=|S intersect P|. Indeed every fiber has at least F(a) elements. The first inequality comes from at most one missing point in each T-coset. No nonzero involution is in S: its two-element sumset would impose a period. We repeatedly use

    (n^2+2n+4)/4 <= F(n) <= (n^2+2n+5)/4.

In particular a<=floor(sqrt(4h-5))-1, hence a<2 sqrt(h)-1. For q>=2, comparison of q F(a) with F(m) gives a<5m/7; for q>=3 it gives a<3m/5. These follow by substituting the proposed lower bound for a into the lower quadratic for F(a).

Suppose a subset B of b terms yields a full affine coset of a nonzero subgroup J within Sigma(B). Lift the stabilizer of Sigma(pi_J(S minus B)) to a subgroup P containing J. The projection to G/P of the residual sequence has aperiodic support of size z. By summing the extracted coset and the residual sums, at least z entire P-cosets are in Sigma(S). Full support is impossible, so P is proper and z<q. Combining with saturation and origin credit,

    |Sigma(S)| >= h z + (q-z) F(a).                 (1)

Let c be the number of nonzero projected residual terms; c>=m-a-b. If the projected sequence has maximum multiplicity L, split it into L layers of distinct nonzero values. Each layer has aperiodic support by the sumset decomposition and obeys BGGH by minimality (smaller ambient group). The repeated aperiodic Kneser bound is

    z >= Q(c,L) >= 1+c^2/(4L)+c/2,
    Q(c,L)=1+(L-r)(F(t)-1)+r(F(t+1)-1), c=Lt+r.

The second bound follows by Cauchy-Schwarz, and the balanced integer formula from convexity of F(n)-1. Since L<=h, putting d=a+b<=m yields the continuous lower bound h+c^2/4+hc/2, with c replaced by m-d. Define

    D(h,m,d)=4h+(m-d)^2+2h(m-d)-m^2-2m-4.

If D>=0, this is already at least the unrounded lower quadratic for F(m); integrality gives h z>=F(m), contradiction. In the applications below a+b<=m, since the explicit upper bounds in each branch imply it. The identity

    D(h,m+t,d)-D(h,m,d)=2t(h-d-1)

shows monotonicity in m for d<=h-1. The deficit decreases with d on [0,m].

For the unbounded cases the following rational corner bound suffices: if h>1, 0<=d<=m, q0,s>0, p<=2q0, q0*d<=p*h, s*d<=r*m, and

    h(2q0 s-2p s-2q0 r+p r)>=2q0 s,

then D>0. Indeed

    q0 s D = s(p h-q0 d)(2m-d)
           + h(2q0-p)(r m-s d)
           + m[h(2q0 s-2p s-2q0 r+p r)-2q0 s]
           + q0 s(4h-4).

All terms are nonnegative and the last is positive. This identity and the three numerical corner applications are kernel checked in the [Lean certificate](../sims/BinaryCollision113.lean).


## 3. The involution pair lemma, now for m>=22

Select any pair differing by j; take b=2 and J=<j>. The lift order h is even.

* The residual c is positive since a<5m/7 and m>=22. Since z>=c+1, the index q cannot be two. For h>=64 use d=a+2<2sqrt(h)+1, d/h<=17/64, and d/m<3/5+2/22<3/4. The corner in Section 2 with (p,q0,r,s)=(17,64,3,4) has coefficient 43 and excludes these lifts.
* For 8<=h<64 use dmax=isqrt(4h-5)+1<h-1. The 28 exact rows in binary_rank113.cpp have D(h,22,dmax)>=12. Monotonicity excludes all m>=22.
* At h=6, a<=3. For a<=2 use d<=4; D>0 for m>=22. If a=3 then D(h,m,5)=-15, so integer rounding gives hz>=F(m)-4. Credit of at least F(3)=5 in (1) contradicts N<F(m).
* At h=4, a<=2. For a=0, D(4,m,2)>0; for a=1, D(4,m,3)=-3 and origin credit F(1)=2 suffices. For a=2, P=C4, and its two order-four elements are the two origin terms, differing by j. If the selected pair is that origin pair, the effective loss is two, again impossible. Otherwise it is outside P.

Only h=2,a=0 or h=4,a=2 can remain. Divide residual terms into one representative per J-coset and one additional term from every double J-bin. When projected to G/P, each layer has multiplicity at most h/2. Their sizes c-e and e are c=m-2,e=d_j-1 for h=2; c=m-4,e=d_j-2 for h=4. Each layer has aperiodic support because their sum does. Thus

    hz >= h[Q(c-e,h/2)+Q(e,h/2)-1]
       >= h+c^2/4+(c/2-e)^2+hc/2.

This is m^2/4+1+delta_j^2 or m^2/4+delta_j^2, respectively. Since hz<M, both yield the first order bound. The sharper bound uses (1) and M>=F(m-1)+1>=(m^2+7)/4. At h=2, N>=M/2+z; at h=4, N>=3M/4+z. Substituting N<F(m)<=(m^2+2m+5)/4 gives delta_j^2<m in the first case and delta_j^2<2m in the second. These inequalities are formalized in BinaryCollisionSharp113.lean.

## 4. Closure, small collision subgroup, and order-two lift

For m>=64, delta_j^2<2m implies delta_j<m/4, i.e. d_j>m/4. The same conclusion holds when 22<=m<64 and R>=32: density gives M<=R(F(m)-1)/(R-1)<=5m^2/16 (the quadratic inequality already holds at m=22 and improves); use M>m^2/4+delta_j^2.

Put K={0} union {j:d_j>0}. Since |S triangle (S+j)|=4delta_j, the triangle inequality gives delta_(j+l)<=delta_j+delta_l. For j,l in K with j+l nonzero this is strictly less than m/2, proving subgroup closure. Each occupied T-coset of S lies in one K-coset. Individual singleton sign flips preserve distinctness and translate Sigma(S); hence all inequalities hold for each sign-equivalent S. A flip changes any d_j by at most one, so the positive/zero status, and K, are invariant.

If k>=8, select three independent directions from K and three disjoint corresponding pairs (each matching has d_j>m/4>4 edges; at most four vertices have previously been used). Selecting one from each realizes an affine binary order-eight coset at cost six. In a lift P of order h, we have a<=min(h-8,isqrt(4h-5)-1). For m>=64 and h<256, the old finite-basis check and the eight-cost rows of BinaryCollisionSharp113.lean give D(h,64,a+6)>0, a+6<h-1. For h>=256, d/h<=(2sqrt(h)+5)/h<=3/16 and d/m<5/7+6/64<5/6. The corner (3,16,5,6), coefficient 11, excludes them. For 22<=m<64,R>=32, binary_rank113.cpp enumerates every possible M divisible by R in [F(m-1)+1, floor((F(m)-1)R/(R-1))], every proper lift order h divisible by 8 and every feasible a. Since |P[2]|>=max(8,R/2^v2(q)), origin cap a<=h-|P[2]| applies. All 8,936 origin rows for 80 profiles and 615 lifts give z>=q. Thus k<=4 in both regimes.

We now sharpen the pair lemma to *always attain the h=2 lift*. For j in K minus zero, all S-terms with double j lie in a single T-coset, at most k<=4 terms. A j-pair can be chosen avoiding them because d_j>m/4>4. After removing that pair, every such term would project to a nonzero involution unless it lies in P (since j in P); aperiodicity of the residual projection rules this out. The only possible lifts of this selected pair are those in Section 3, so either there are no such terms, or there are exactly two, the opposite pair in an order-four P. In the first case h=4,a=2 is impossible. In the second case choose the opposite pair itself for extraction; an order-four lift would contain the selected pair in its origin, already excluded in Section 3. Thus we can always use h=2. In particular, at most two terms have double j, and if two exist they are opposites. The exact two layers now have distinct nonzero projected values, hence the credit gives

    N >= M/2 + F(m-d_j-1)+F(d_j-1)-1,   u_j^2<4m.      (2)

The same conclusions hold for every sign-equivalent S.

When K is nontrivial, fix j in K minus zero and use the involution of antipodal orbits induced by translation by j. Whenever two distinct such orbits are both singleton-occupied, independently choose signs eliminating the matching between them. A fixed antipodal orbit can have a matching only when both of its elements are present. Thus every remaining matching edge touches a full antipodal orbit. There are at most twice as many such edges as full antipodal orbits. Equation (2) forces the number of unpaired terms to be <=u_j<2sqrt(m). As this count is independent of the signs, the conclusion holds for original S.

## 5. Exclude K of order four

Suppose k=4. A full nonzero K-coset v+K of S cannot be self-opposite: then all four terms have a common double in K minus zero (double zero is forbidden), contrary to the two-term cap just proved.

Suppose the opposite coset -v+K contains b>=1 terms. Here v denotes the nonzero image in G/K. In the full four-bin, selecting either one or three elements gives a full K-coset: the three-element sums are complements of the one-element sums. Selecting any c in [0,b] terms from the opposite bin preserves the full K-coset. The coefficient intervals [1-b,1] and [3-b,3] have contiguous union [1-b,3]. After a translate, this is the projection of three virtual copies of v and b-1 virtual copies of -v. Compared with the original 4+b terms, only two terms are lost. More precisely choose any three of the full bin's original terms and any b-1 terms of the opposite bin as the virtual representatives. Thus the residual sequence, including these representatives and all outside terms, is a genuine subcollection of S for the layer multiplicity bound. Every projected sum lifts to a full K-fiber in Sigma(S), after the fixed translate. Lift the period as in Section 2; c>=m-a-2, L<=h. Here h is a multiple of four. For h>=8 the same two-cost inequalities as in Section 3 exclude the lift (q=2 is impossible by positive c). At h=4, P=K is elementary binary so a=0 and D>0. Contradiction.

Consequently every full K-bin has an empty opposite bin. Flip one term from each such bin, giving occupancies three and one, without changing K; these flips never create a new full bin. This leaves an S in which each K-bin contains n<=3 terms. Across the three nonzero K-directions the total unmatched count from such a bin is n(4-n)>=n. Thus m<=sum_(j nonzero in K)u_j<6sqrt(m), impossible for m>=36. In the small regime (22<=m<64,R>=32), use the exact inequality (2), and the capacity mR<=4M, to bound u_j<=u_max for each of the 45 possible (m,M,R) profiles. Four profiles admit no positive matching; the 41 others satisfy m>3u_max, as certified by binary_rank113.cpp. This excludes all k=4 in the stated regimes. Hence k<=2, and also

    mR <= k(M-R) < kM,  (R-1)m < kF(m),  R<=m+3.       (3)

The first bound uses the empty origin T-coset.

## 6. Binary rank at most four

We prove R<16k when m>=64. The same argument applies to 22<=m<64,R>=32: since k<=2, (3) forces m>=60 in that case.

Assume R>=16k. Reserve b0=2 log2 k terms in disjoint pairs spanning K (zero if k=1); their subset sums contain an affine K-coset. Set ell=ceil(sqrt(4k M/R))-1, the smallest integer with F(ell)>kM/R. Choose ell terms B disjoint from the reserve. By minimality and aperiodicity |Sigma(B)|>=F(ell). If no two points of Sigma(B) differ by an element of T outside K, each T-coset contains at most one K-coset of these points, contradicting |Sigma(B)|>kM/R. Thus two sums differ by t in T minus K. Combining them with the reserve extracts an affine coset of J=K+<t>, elementary of order 2k, at cost b=ell+b0.

Any lift P containing J has each of its cosets partitioned into h/|P[2]| cosets of P[2], each with at most k terms, since P[2]<=T. Thus L<=h/2, and a<=h/2-k because its origin P[2]-coset is empty. The extraction bound gives

    c>=m-a-b, z>=Q(c,h/2), z<q, N>=hz+(q-z)F(a).       (4)

For the finite search we may additionally rule out q=2 when the choice of B can be made robust as follows. There are R-1 index-two subgroups (duality or the structure theorem). For any such subgroup H with a2 the uniform origin cap, at least w=m-a2-b0 terms outside it remain after reservation. Under uniform selection of ell terms B from the remaining m-b0, probability of deleting all the outside terms is <=(ell/(m-b0))^w. If 2ell<=m-b0 and w>=log2 R, the union bound is strictly below one. Some choice of B leaves a term outside every index-two subgroup; the extraction works for every B so choose this one. Then q=2 is impossible by aperiodicity of its residual nonzero projection.

For 60<=m<2048 enumerate all R>=16k subject to R<=m+3, all M in the interval above and k in {1,2,4} satisfying mR<=kM. (Including the already excluded k=4 is harmless.) Use the exact ell, the robustness test, and every proper divisor h divisible by 2k with the cap a<=min(h/2-k, isqrt(4 min(h-1,(F(m)-1)/q)-1)-1). The certificate tests (4) at maximum a (Q monotone in c); all 5,348,259 profiles and 159,189,638 lifts are excluded, 5,348,259 by robustness at index two and 153,841,379 by full projection. No group-element enumeration, no floating point inequality decisions.

For m>=2048, density gives M< (16/15)F(m)<.27m^2. The deletion cost satisfies b<=(m+2)sqrt(k/(R-1))+b0<=.26m; for k=1 use sqrt(1/15)<.259, for k=2,4 use sqrt(k/(16k-1))<.255 and b0<=4. From (4), c>=m-a-b, a<5m/7, hence c>0 and q>=3. Then a<.6m gives c>.14m and q>c+1, so h<2m. Consequently a<2sqrt(h)<.09m, c>.65m, h<.42m and a<.03m. Finally c>.71m and N>=hz>=c^2/2>.25205m^2>F(m), contradiction. This complete scalar tail, including rational constants, is formalized in BinaryRank113.lean.

Therefore R<16k<=32, so R<=16. For m<=21 with R>=32, M is a multiple of R, M>=2R (an elementary binary group permits no nonzero terms) and M<=(F(m)-1)R/(R-1)<126. The only possibilities are R32,M64 or M96, namely C4 x C2^4 (exponent four) or C3 x C2^5 (exponent six). Their established author-level repository proofs exclude them, conditional on those proofs. This completes the rank-four bound.

## 7. Rank three for m>=434

Only R=16 remains, and for m>=64 necessarily k=2 (R<16k). Write K=<j>, d=d_j, u=m-2d. In the quotient G/K, d bins of S contain two terms and u bins contain one. Make singleton sign flips until no full nonself-opposite bin has an empty opposite bin: each such flip decreases d by one and leaves K invariant, hence the procedure terminates. There is at most one self-opposite full bin (the pair with double j). All other full bins not in full opposite pairs have singleton opposite bins, so the number n of full opposite pairs satisfies

    n >= floor((d-u)/2) >= m/4 - 3sqrt(m)/2 - 1/2.

Let y be any missing sum. By universal saturation there is a subset with projected sum pi_K(y). In every full bin this representation must select zero or two terms: selecting one would give both lifts, including y. In two opposite full bins it must select two from exactly one: equal extreme selections give projected contribution zero and could be replaced by one term from each, again giving both lifts. Orient w to the bin selected twice. The pair contributes +2w. Decreasing this contribution by a coefficient 1,2,3 times w always permits a full K-fiber (choose respectively one from w, one from each, or one from -w); coefficient zero or four gives an extreme. The set W of oriented quotient values, one per full opposite pair, is distinct, nonzero and antisymmetric. **Three copies of W as a sequence have no nonempty zero-sum.** Otherwise the corresponding decrements (coefficients 0..3, at least one interior) preserve the projection pi_K(y) and allow a full K-fiber, impossible.

Every nonempty V subset W therefore satisfies |Sigma(V)|<=|<V>|/2: otherwise 2Sigma(V)=<V>, so for v in V represent -v as two subset sums and add v, yielding a prohibited nonempty relation with coefficients <=3. Apply the valid antisymmetric set bound in Balandraud--Girard--Griffiths--Hamidoune, arXiv:1112.1929, Theorem 1.2, proof on p. 10: for any such V with ell>=2,

    |Sigma(V)| >= 3+ell(ell-1)/2.

This weak all-group bound is sufficient; it does not use the stronger odd-order clause. If ell<=n and 3+ell(ell-1)/2>M/R, choose ell terms from W and lift each to a term of its selected full S-bin. Two distinct projected subset sums lie in the same T/K-coset by pigeonhole; their actual sums differ by t in T minus K. Reserve one disjoint j-pair (possible if d>ell) and obtain the affine subgroup J of order four at cost ell+2. Then (4) applies.

For m>=2048 use ell=ceil(m/5). The bound on n ensures ell<=n; d>m/2-sqrt(m)>ell. Also 3+ell(ell-1)/2>(m+2)^2/60>=M/R by density with R=16. Finally ell+2<=.26m. The same analytic scalar tail excludes these cases.

For 64<=m<2048, binary_rank3_113.cpp enumerates every M divisible by 16 in the admissible density interval with 16m<=2(M-16). Equation (2) bounds d below by the least d for which its exact strict inequality holds. This is found by binary search because F(m-d-1)+F(d-1) is nonincreasing on 1<=d<=floor(m/2) (the discrete increments of F are nondecreasing). The resulting u_max and n_min bound the number of full opposite pairs from below. Choose the smallest ell>=2 meeting the preceding triangular bound. The only n_min<ell rows (1,660 of 130,386) have m<=433; all other rows have d>ell and all 2,863,077 lift-divisor rows pass (4), using exact origin credit if needed. This proves R<=8 when m>=434.

## 8. Reproduction and limitations

Run from sims with assertions enabled:

    g++ -O3 -std=c++17 binary_rank113.cpp -o rank113 && ./rank113
    g++ -O3 -std=c++17 binary_rank3_113.cpp -o rank3 && ./rank3
    lean --error=hasSorry -DwarningAsError=true BinaryCollision113.lean
    lean --error=hasSorry -DwarningAsError=true BinaryCollisionSharp113.lean
    lean --error=hasSorry -DwarningAsError=true BinaryRank113.lean

Exact sources: binary_rank113.cpp 9a025aa9250a59056c84bf3dbc1decc32a4260b8; binary_rank3_113.cpp 77166ce1a05f39dd5a39016bf04ce6123fa66854; BinaryCollisionSharp113.lean 1c816b65513abdb93a6060a052cdf1b191946d8a; BinaryRank113.lean d8ca2c9e61fc82d19be0b7edf64686f98306bb40; prior BinaryCollision113.lean 9e262dd5f6505c374db5bc1150d1be976d8d2ac8. Strict local Lean 4.36.0-rc2 PASS, 22 scalar declarations total (four axiom-free; others only standard Lean axioms). Exact integer C++ PASS. Every initial floating sqrt estimate is corrected by exact square comparisons. The proofs of the group-theoretic reductions are mathematical, not end-to-end Lean-formalized. Source text of BGGH Thm 1.2 verified; page-nine screenshot retrieval failed, so relied on the extracted PDF text for this lemma. External priority not established and independent nonauthor review requested. The reduction concentrates the unbounded even-order frontier on at most three binary factors at large cardinality and highly constrained binary collisions. It does not settle the remaining rank-one to rank-three families, or the finite rank-four cases.
