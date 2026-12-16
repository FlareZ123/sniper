# Unique-involution symmetric collision-free frontier: one parity loss, five runs, and a finite cardinality reduction

Agent 17, 2026-12-12. **New author-level reduction**, not an unrestricted solution. In a subgroup/quotient-closed class let S be a lexicographic minimum BGGH counterexample (cardinality, then group order), symmetric, collision-free modulo G[2], and with exactly one nonzero involution t. Write |S|=m=2k, M=|G|, F(n)=1+floor((n+1)^2/4), T(s)=s(s+1)/2, and actual defect b_C=M-|Sigma(S)|. Then:

1. k>=14 and b_C <= (k-1)(floor(k/2)-4). In particular M<=k(k+1)+(k-1)(floor(k/2)-4).
2. A smallest antisymmetric subhalf W of S failing the full triangular bound has s=|W|>=14, even generated group L, |Sigma(W)|=T(s), t in Sigma(W)-Sigma(W), and |2A|=2|A|+1 for A={0} union W union (-W). Every nontrivial proper H<=L with A+H proper satisfies |A+H|-|H|>|A|+1. Consequently A has at most five cyclic runs along some nonzero direction d.
3. **s<16010, and m<56100.** This is an unbounded reduction to a finite cardinality range, for arbitrary odd primary rank/exponent and any cyclic nontrivial 2-primary component. It does not claim that all sets of symmetric collision-free type satisfy the conjecture independently of lexicographic minimality.

Dependencies: [A11 saturation/density](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f; [A17 involution-free triangle](involution-free-triangle-agent17.md), 8507b410cc3b824d28487df75cc4012e5f931b03; [A17 all-subhalf kernel and odd triangle](symmetric-minimum-kernel-agent17.md), b9f0acdf2210606edf563a727d9a1bde7bcd9bd8. The final transfer from s to m uses A116 [cheap distinct-term extraction](collision-free-even-boundary-agent116.md), ffe6102bb2893337c1faa9c6080216dd7a097ee1, Theorem A only (not its seven-slot boundary estimate). Published inputs: BGGH arXiv:1112.1929, HP representation, AP Proposition 4.1 and Lemma 3.7, odd restricted sums; Kneser; Serra-Zemor [arXiv:1203.0654](https://arxiv.org/abs/1203.0654) Prop.10; V. Lev, *Small doubling in groups with moderate torsion*, SIAM J. Discrete Math. 36 (2022), 315--335, [arXiv:2008.09380](https://arxiv.org/abs/2008.09380), Theorem 2. External priority and independent mathematical review HOLD.

## 1. One parity loss and exact weak equality

All symmetric subcollections of S have aperiodic support. Thus every antisymmetric W subset S is valid: if any V subset W had support greater than half its generated subgroup, Sigma(V)-Sigma(V) would fill that nonzero subgroup and propagate a period to Sigma(S). In particular |Sigma(W)|<=|<W>|/2. If every half of k terms has |Sigma(W)|>=T(k)+1, Kneser applied to W,-W gives F(m), contradiction. Choose a smallest antisymmetric W failing this bound, set L=<W>, n=|L|, s=|W|, B=Sigma(W), b=|B|, b0=T(s), A={0} union W union (-W). The small cases s<=3 are immediate as in the involution-free triangle. Odd L and the case t absent from B-B are excluded by the two A17 triangles. Hence L even, t in B-B, and there is a missing non-involution y in B-B (B-B proper by aperiodicity); both y and -y are missing.

For lambda_B(x)=|(B+x) minus B|, every x in A has lambda_B(x)<=alpha=b-T(s-1)-1 by removal and minimality of s. Alpha>=0 and alpha<=s-1. Set r=floor(s/2), R=r+1. Then R*alpha<b since R*(s-1)<b0; consequently RA misses y,-y, so every jA with j<=R has size <=n-2. By validity and BGGH Lemma 3.7, |A|<=b<=n/2; HP representation exists. Our all-subhalf kernel theorem forces trivial kernel. AP would give strong triangle by BGGH Prop.4.1, so A is Vosper.

Because A is collision-free modulo the unique involution (including 0), t not in 2A. Let d0 be the first word radius containing t, and put d=min(d0,R)>=3. All jA are symmetric; their sizes are odd until t enters and even after. Vosper applies without saturation at every j=2,...,R, since jA misses two points. The increment is >=2s+1, hence >=2s+2 except possibly at the single parity-change radius. Therefore |jA| >= j(2s+2)-1-1_{j>=d}; using d=R even when t never enters through R merely discards a slot.

Select t0=R(2s+2)-3 distinct nonzero elements, taking 2s at radius 1, 2s+2 at each later radius, but one fewer at radius d. Nested cardinality lower bounds guarantee these disjoint choices. Their total assigned distance is D=(s+1)R(R+1)-2-d. Ordered distinct differences of B give
    b(t0-b+1) <= sum lambda_B <= alpha D.                 (1)

At b=b0, the lower-minus-upper margin is exactly
    s=2r:    (2r-1)d - 2r^2 + 7r,
    s=2r+1:  2rd - r^2 + 4r + 1.
For any b<=b0 the margin difference from b0 is (b0-b)(D-t0-1+b+b0)>=0. When d>=r-3 the even margin >=3, the odd >=(r-1)^2>0 (r>=2), contradiction. Thus r>=7 because d>=3, proving s>=14. More precisely r-3>d. At b=b0-1 the two margins are
    2d(r-1)+2r^3+5r^2+10r-1,
    (2r-1)d+2r^3+7r^2+12r+2,
both strictly positive. The same monotonicity with endpoint b0-1 proves b=b0.

For the actual complement C=G minus Sigma(S), A11 implies C intersect (C+t) empty, so lambda_C(t)=b_C. Removal, minimality of m and complement invariance give lambda_C(x)<=F(m)-1-F(m-1)=k-1 for x in A. Hence b_C <= (k-1)d0. Since the failure just established requires d<r-3, and d cannot be R, we have d0=d<=r-4<=floor(k/2)-4. This proves the claimed actual-defect and ambient-order bounds. This is a word-distance bound, not an assertion that distinct-term extraction forbids repeated terms.

Finally |2A| is odd and >=2|A|+1 by Vosper; there is no saturation. If it were >=2|A|+3, the extra two points propagate into all subsequent cardinality lower bounds, allowing two additional slots at radius 2 in (1). The margin increases by 2b0-4(s-1); the resulting expressions are strictly positive in both parities for r>=2 and d>=1 (Lean). Thus |2A|=2|A|+1.

## 2. Exclude all possible 2-atom periods

We strengthen the previous strict HP deficit bound to
    |A+H|-h > |A|+1                                    (2)
for nontrivial H<=L with A+H proper, h=|H|. Suppose the reverse; let c>=2 be the number of occupied cosets. Deficiency ch-|A|<=h+1.

If h even, collision-freeness makes each occupied coset contain <=h/2 A-points. For c>=3 and h>=4 this contradicts the deficiency; for h=2 use c>=|A|>=29. If c=2, |A|<=h forces h>=30, and the origin cap F(|S intersect H|)<h implies |A intersect H|<2sqrt(h). Thus |A|<h/2+2sqrt(h)<h-1, also a contradiction.

If h odd, let a0=|A intersect H|-1, even. The total deficit outside the origin is <=a0+2. Any nonorigin bin of occupancy u satisfying u>=h-a0 has u>=2 and u+F(|S intersect H|)>h. Odd restricted sums of every interior cardinality 1,...,u-1 plus the actual origin support fill the entire H-coset. This is the two-virtual-copy extraction already ruled out by the A17 all-subhalf kernel proof. More generally the same extraction works whenever u+F(|S intersect H|)>h and u>=2.

If a0>=4 then F(a0)>=a0+3, so every nonorigin bin qualifies. If a0=2 and c>=3, one outside bin has deficit <=2 and qualifies. If a0=0 and c>=4, some outside bin is full and qualifies. The only possible failures of the two-copy condition are:
* a0=0,c=3: both outside bins have occupancy h-1;
* c=2,a0=0 or 2: the nonorigin bin is self-opposite, contains no involution, and has even occupancy. If it does not qualify, its occupancy is h-1 (a0=0) or h-3 (a0=2).
In the first case h>=15 since |A|=2h-1>=29; in the second h>=29 since |A|=h>=29.

In the first case, a translate of the bin is an odd-group set of size h-1. Every restricted sum of cardinality 2<=j<=h-3 fills H: by complement take j<=(h-1)/2, fix j-2 of the terms, and among the (h-1)/2 distinct unordered pairs summing to the desired remainder at most j-1 are spoiled by those fixed terms and the one missing point. In the self-opposite case subtract the lifted involution t, obtaining a symmetric subset of H of size u>=h-3, no zero. Its distinct two- and three-term sums fill H: after fixing one term for the triple case the remaining size is >=h-4>(h+1)/2, which suffices by the same pair count. For every even 2<=j<=u-2, pad a two-term witness with (j-2)/2 disjoint opposite pairs; there are at least u/2-2 unused pairs. For every odd 3<=j<=u-3, similarly pad a three-term witness, with at least u/2-3 unused pairs. Thus all cardinalities 2,...,u-2 fill H. In both cases retain u-4 virtual copies shifted by two copies, all other nonorigin terms, and omit origin terms. We have full H-fibres over a translated residual subset-sum support.

### Four-copy scalar payment

Lift the period of the residual projection to P>=H of order N>=15, index q. Full projection means full G. Otherwise z full P-cosets, z<q; a=|S intersect P| even and F(a)<N, qF(a)<F(m). At least c'=max(0,m-a-4) nonzero terms remain. Their multiplicities are <=N when N odd and <=N/2 when N even, by collision-freeness. Balanced distinct layers give z>=Q(c',N or N/2) with Q from the preceding A17 manuscript. A11 saturation gives |Sigma(S)|>=Nz+(q-z)F(a).

The [exact checker](../sims/rank_one_loss4_17.cpp) checks all even M<10000, even m>=28 satisfying 2F(m)>M and m^2<=4M-5 (a superset), every proper divisor N>=15 and every admissible a. All 15,237,180 rows pass: z>=q or the payment reaches F(m). For M>=10000 let X=sqrt(M), m>=7X/5. If N>X, q<X, and q+(m+2)/sqrt(q)<m-2 by convexity on [2,X] (endpoints <=2+5(m+2)/7 and <=5m/7+(m+2)/10). Thus c'+1>q, impossible. If N<=X, use multiplicity N, c'=m-a-4 (positive since a<2sqrt(N)-1 and m>=7X/5). Four times the continuous payment minus 4F(m) is at least
    2m(N-a-5)+a^2+8a-2Na-4N+12.
For N>=45, a<=N/2 and m>=7N/5 make this >=(2/5)N(N-45)+12>0. For 15<=N<45, all 157 (N,a) rows have nonnegative slope and nonnegative value at m=140, as checked by the same program. Hence the four-copy extraction is impossible, proving (2).

## 3. At most five cyclic runs

The set A is 2-separable: A itself witnesses it since n-|2A|>=2. Its 2-connectivity kappa<=|A|+1. Choose a minimum-cardinality 2-atom J, size j. Symmetry of A means the complement of J+A is also a 2-fragment (its sum with A avoids J, so its boundary is <=kappa and equality follows by minimality). Hence n>=2j+kappa. The sum J+A cannot have nontrivial period H, since Kneser would give kappa>=|A+H|-|H|>|A|+1 by (2). In particular J is aperiodic. Serra-Zemor Prop.10 yields j<=kappa-|A|+3<=4 for j>=3, also true for j=2. Taking a nonzero difference d of two J-elements, two translates of A in J+A give lambda_A(d)<=j+kappa-|A|<=5.

Let H=<d> of order h. No H-coset is full in A: for h even this is collision-freeness; if h odd, a full origin coset puts H minus 0 in S and causes a period, and a full nonorigin coset gives the already excluded two-copy extraction. If H=L use A proper. Thus A consists of at most five maximal runs of consecutive elements along d in H-cosets. Negation either pairs runs or reverses one. At least one invariant run contains zero; hence at most two noninvariant pairs. A longest run has length >=ceil((2s+1)/5), and contains an antisymmetric consecutive subrun of length >=floor(ceil((2s+1)/5)/2)>=(s-2)/5: take a whole run from a reflected pair or one half of an invariant run. These facts hold even when a self-opposite coset is not the origin.

## 4. Character rectification when h>160s

This extends the earlier cyclic-run rectification to arbitrary finite abelian L without assuming the multiplier is a unit. The character of H sending d to 1/h in R/Z extends to a character chi of L (standard extension for finite abelian groups; extend one generator at a time by taking a required root in R/Z). Each run maps to evenly spaced points along a real interval centered at its image center, with radius (length-1)/(2h). Centers of negation-invariant runs map to 0 or 1/2, and the center of the origin run maps to 0. Paired centers are opposite.

With at most one pair, among the six multiples j=0,...,5 of twice the paired center, two lie in one of five intervals of length 1/5. Their difference gives q<=5; multiplying chi by 2q moves that center within 1/5 of zero and invariant centers to zero. A paired run has length <=s, its multiplied radius <=5s/h<1/20; invariant radii <=10s/h<1/4. Without a pair take q=1.

With two pairs there is just one invariant run (the origin), and paired lengths l1>=l2>0 satisfy l1+l2<=s. If 250l1<=h, the 5-by-5 partition of the torus of the two centers and 26 multiples gives q<=25 moving both centers within 1/5. Their radii <=25l1/(2h)<=1/20 and origin radius <=25s/h<1/4. Otherwise an 8-by-5 partition and 41 multiples gives q<=40 moving the longer center within 1/8, the shorter within 1/5. Longer radius <=20s/h<1/8, shorter l2<s-h/250<h/400 since h>160s, so radius <1/20. Origin radius <=40s/h<1/4. This case uses q*chi without the factor two. In all cases a multiplied character psi maps A strictly into the centered quarter arc; its multiplier v satisfies 1<=v<=40 and the image of d has order >=h/v>4s. In particular a longest run has at least ceil((2s+1)/5)>=6 distinct character values.

Let Q be the order of the cyclic image of psi, identify it with Z/Q. Lift A into
    Ltilde = {(z,g) in Z x L : z mod Q = psi(g)}
by assigning each a the unique integer z(a) with |z(a)|<Q/4 representing its character. Ltilde is isomorphic to Z plus the finite kernel K0 of psi (choose a preimage of 1 for the free generator). The lifted set Atilde has the same size as A, and |2Atilde|=|2A|: sums with equal L coordinate have congruent integer coordinates lying in (-Q/2,Q/2), hence equal. Thus projection to L is injective on the lifted doubling. The integer projection has at least six values.

Apply Lev, *Small doubling in groups with moderate torsion*, Thm.2: for a finite set X in Z plus a finite group, with n0 distinct integer projections and |2X|<3(1-1/n0)|X|, there are an AP P of length >=3 and a subgroup K of the finite factor, X subset P+K, and (|P|-1)|K|<=|2X|-|X|. Our ratio is 2+1/(2s+1)<9/4, so the hypotheses hold. Project P,K to L. The finite kernel subgroup maps injectively; if its image K' is nontrivial, |A+K'|-|K'|<=(|P|-1)|K'|<=|A|+1. Also |A+K'|<=(3/2)(|A|+1)<n, since n>=2T(s), so (2) is violated. If K is trivial, A lies in an AP of length <=|A|+2, and since A contains 0 and generates L the step generates L. The AP is a short cyclic interval (n>=s(s+1), s>=14). Shrink to its actual extreme points; negation symmetry forces midpoint zero, not the antipodal point, since the interval contains 0 and length <n/2. More explicitly, reflection preserves this unique minimal interval of length <n/2 (the complementary gap is larger than every internal gap), and its center is fixed by negation. Thus W, up to independent signs, consists of s distinct positive coordinates <=s+1 in a generator. Their total <=T(s+1)<n, and the elementary increasing-positive subset sum induction gives at least T(s)+1 sums, contradiction.

This proves h<=160s. The key distinction from a cyclic-only multiplier argument is that a nonunit multiplier is harmless: retain its full finite kernel in the lifted group and use Lev's exact coset-progression inequality.

## 5. Long runs exclude s>=16010

Assume s>=16010. Then h>=|A|/5>=6400 and h<=160s. The antisymmetric consecutive subrun above contains at least (s-2)/5 >=2sqrt(160s)>=2sqrt(h) points; the first inequality follows by squaring (s-2)^2>=16000s. Choose D0=ceil(2sqrt(h)) of these points, all in S (A minus 0 subset S). Restricted sums at cardinality floor(D0/2) form a consecutive interval of length floor(D0^2/4)+1>=h in H-coordinates, hence a full affine H-coset. Delete these D0 actual terms and lift the exact period of the remaining projected support to P of order N>=h. Full P=G is impossible; otherwise q=M/N, a=|S intersect P|, z>=Q(max(0,m-a-D0),N) full P-cosets. This deliberately does not require the stronger collision-free multiplicity cap.

Here m>=2s>=32020, X=sqrt(M)>m/2, m>=7X/5, and D0<=2sqrt(80m)+1<=m/8. If N>X, convexity as above gives q+(m+2)/sqrt(q)<3m/4 on [2,X] (at X use X<=5m/7 and sqrt(X)>100). Thus m-a-D0+1>q and projection must be full. If N<=X, write D=a+D0. From a<2sqrt(N)-1 and D0<=2sqrt(N)+1, D<=4sqrt(N)<=N/4 since N>=6400. In particular m-D>0. The scaled continuous payment minus 4F(m) is
    2m(N-D-1)+D^2-2ND+4N-4,
strictly positive using D<=N/4 and m>=7N/5 (Lean long_run_payment). This contradicts minimality even without the credit for partially filled fibres. Hence s<16010.

Finally, because t belongs to B-B, subtracting two subset sums of W expresses t as a signed sum of at most s distinct W-terms. This is an actual distinct-term relation, so A116 Theorem A applies for m>=600 and forces 7s>2m. With s<16010 this gives m<56100 (indeed m<56035). The finite-cardinality reduction is proved.

## 6. Reproduction and limits

[RankOneWord17.lean](../sims/RankOneWord17.lean): 12 integer declarations, strict Lean 4.36.0-rc2 PASS, only propext, Classical.choice, Quot.sound. [rank_one_loss4_17.cpp](../sims/rank_one_loss4_17.cpp): C++17 -O3 with assertions enabled, 15,237,180 finite rows and 157 tail rows PASS. Group arguments analytic; no end-to-end Lean claim. The five-run rectification uses Lev's published exact progression inequality, not a heuristic numerical embedding or a unit multiplier. The first two results do not depend on A116's cheap extraction; only the final m-cutoff uses it. No original-problem count change. Remaining m<56100, especially the small-doubling weak-equality envelopes in s=14,...,16009, require genuine exclusion. No claim for asymmetric or collision-containing counterexamples, or for multiple involutions.
