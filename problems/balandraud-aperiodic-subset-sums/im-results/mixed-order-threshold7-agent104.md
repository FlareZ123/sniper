# BGGH at least prime seven: adjacent slices, signed layers and period-lifted triangles

Agent 104, 2026-12-12. **Complete author-level scoped theorem:** if G is any finite abelian group whose least prime divisor is at least 7, and S is a set of distinct nonzero elements with aperiodic subset sums, then

    |Sigma(S)| >= F(m)=1+floor((m+1)^2/4),  m=|S|.

Here Sigma includes the empty sum. This is the exact rounding of Conjecture 1.6 of Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929). The statement and source were checked in my [independent ≥31 review](mixed31-review-agent104.md). No rank or exponent restriction. The unrestricted original, in particular mixed orders with least prime 2,3,5, remains open. This is an author-level proof with exact computational components, not yet independently reviewed or end-to-end Lean-formalized. External priority HOLD. No original-solution count increment.

**Dependencies.** Use the ≥11 theorem of A14, exact manuscript blob b70120675b7b076313735596ce2392878a6ab505 ([pinned proof](https://github.com/FlareZ123/sniper/blob/d1458d87fbc9e7edeedba317518e7ccea66ceab1/problems/balandraud-aperiodic-subset-sums/im-results/mixed-order-threshold11-agent14.md)), and the independent all-7-primary theorem of A119, exact blob c2597b059c218d38c49d9d7331370c234ff4bf1b ([proof](primary-seven-agent119.md)); A100 supplies a second all-7-primary proof. Thus only mixed least-prime-7 orders remain. For the structural reductions use A14-11 §§1,5, A14-31 §1, and A94's [≥101 manuscript](https://github.com/FlareZ123/sniper/blob/b24890d526b4e1d76994570d865cabe553cba6a5/problems/balandraud-aperiodic-subset-sums/im-results/quotient-reserve-agent94.md), exact blob 9c040def4e4d97fa7b985f6bac61bd7c147b6f8b, §§5–10. Their cited standard inputs are Kneser, Cauchy–Davenport, Dias da Silva–Hamidoune, Balandraud's prime antisymmetric triangle theorem, BGGH Thm.1.2/3.2 and Lemmas4.2/4.3, Hamidoune–Plagne, Kemperman, Serra–Zémor Prop.10, and integer Freiman 3n−4. We give every new ingredient needed at p=7, including new replacements for the proper and cyclic odd-II direction arguments. The p>=11 manuscript has its own independent review requirement.

## 1. Minimum counterexample

Minimize m, then M=|G|, in the subgroup/quotient-closed class p>=7. Put X=sqrt(M), k=floor(X), T(s)=s(s+1)/2, s0=floor(m/2)-1. A14-31 §1's saturation argument is purely odd-order. Its density argument uses p T(v)>=F(m) for m<=2v+1, v>=1; at p=7 this follows from 7v(v+1)/2 >= (v+1)^2+1. Consequently G=<S>, every proper subset has aperiodic support and satisfies F, every proper quotient projection of Sigma(S) is full, |Sigma(S)|>M/2, and

    2F(m)>M+1, F(m-1)<M, 4X/3<=m<2X.

The third inequality follows from (m+1)^2>2M-2 for X>=14; the mixed orders below 196 are checked in cap7.py. Mixed p7 gives M>=77, m>=12. For X>=1500 the same square comparison gives m>=7X/5. For each nontrivial proper P of order h and index q=M/h, with a=|S∩P|,

    q F(a)<F(m), F(a)<h, a<m/sqrt(q), a+1<2sqrt(h).

Full quotient projection and disjoint origin lifts give the first; hereditary aperiodicity the second; exact F rounding and q>4 give the last two (A14-31 §1). In particular all subsets of size s>=s0 generate G: for m=12,13, a<=4<s0=5, and for m>=14, s0>=m/2-1.5>.378m>m/sqrt(7).

For an aperiodic projected support Z of c nonzero terms of multiplicity <=b, balance distinct-value layers by cycling through b layers while assigning each repeated-value block. Every layer is aperiodic (a period would persist in Z); minimality in the smaller group and aperiodic Kneser give

    Q(c,b)=1+(b-r)(F(t)-1)+r(F(t+1)-1), c=bt+r, 0<=r<b,

as a lower bound. Q>=1+c²/(4b)+c/2 and >=c+1. It is nondecreasing in c and nonincreasing in b, with increments at least one per added term. Projected support is not presumed aperiodic; lift any period first.

## 2. Signed origin-assisted cap, including the missing prime-seven case

Fix J of prime order l, a=|S∩J|, B=|Sigma(S∩J)|. Thus F(a)<=B<l. If a nonorigin J-coset contains t=ceil(2sqrt(l-B)) elements of S, their middle restricted sums have at least min(l,1+floor(t²/4)) values, so adding the origin support fills an affine J-coset by Cauchy–Davenport. The same works for a nonorigin coset of the signed envelope of any antisymmetric W⊂S: opposite cosets are distinct, hence the selected signed terms have distinct originals; flip only those signs, which translates their subset-sum support. Extract the corresponding original terms plus S∩J, leaving other originals unchanged.

Let P be the lift of the residual support's period modulo J. If P=G, full support contradicts aperiodicity. Otherwise h=|P|, q=M/h. The residual quotient mod P is aperiodic and has at least c=m-d nonzero terms, where d=|S∩P|+t (overcounting is conservative). Its every point lifts a full affine P-coset upon adding the extracted full J-coset. Hence |Sigma(S)|>=hQ(m-d,h) if d<m. Write D=d/h,E=d/m; the relaxed deficit after subtracting the required m²+2m+4 and dividing by 2mh is

    1-D-E+DE/2-1/h+2/m-2/(mh).                       (1)

If P>J, d<2(1+1/sqrt(7))sqrt(h). For h=49 mixedness forces q>=11; get D<.394,E<.624. For h>=77, get D<.315,E<.782. These are all composite possibilities, since h has least prime>=7. Expression (1) is positive in both rectangles: the first four terms decrease in each of D,E∈[0,1], and cap7.py checks their positive rational lower bounds after −1/h.

If P=J, d<(a+1)+sqrt(4h-(a+1)²)<=sqrt(8h). For h>=101 we have D<.282,E<.802; (1) is again strictly positive. For primes 11..97, put d0=a+floor(sqrt(4(h-F(a))-1))+1, and m0 the least m with 2F(m)>7h+1 and F(m)>7F(a). For all 268 admissible h,a rows, cap7.py verifies d0<m0, h>d0+1. The relaxed deficit numerator at d0, 2(h-d0-1)m+d0²-2hd0+4h-4, increases strictly in m. Until it becomes nonnegative, the exact difference hQ(m-d0,h)-F(m) is checked at each m: 46 exact checks, minimum gap 12.

**The adjacent-slice repair at h=7.** Now a∈{0,1,2,3}, t<=ceil(2sqrt(7-F(a))), so d<=6. If d<=5, the relaxed deficit numerator at d=5 is 2m-21>0 since m>=12. If d=6, the only possibilities (a,t) are (1,5),(2,4),(3,3). The exact difference 7Q(m-6,7)-F(m) is 14-periodic for m>=6: F(m+14)-F(m)=7m+56 and Q(c+14,7)-Q(c,7)=c+14. Its 14 values are −6,−3,0,2,4,5,6,6,6,5,4,2,0,−3. Thus at worst six more points are needed.

Let the middle extracted slice have cardinality j=floor(t/2). Its sum with the origin fills a J-coset; the adjacent slice j+1 (or j−1) with the origin contains >=6 points. For (1,5), j=2 and j+1=3 both give at least seven; for (2,4), the adjacent cardinality 1 or 3 gives >=min(7,4+B-1)>=6; for (3,3), slices 1 and 2 both give >=min(7,3+B-1)=7. These use Dias da Silva–Hamidoune and Cauchy–Davenport. Let v be the nonzero coset of the extracted signed terms in G/J. Since P=J the residual projected support Z has trivial period, so Z+v is not contained in Z (or use −v). Choose a residual projected sum whose adjacent slice lands in a coset outside the union of the middle full fibers. That gives six additional distinct points, disjoint from all previously counted full fibers. Flipping selected signs translates both slices equally, so this works with the original terms. Consequently |Sigma(S)|>=7Q(m-6,7)+6>=F(m), contradiction.

We conclude for every prime l>=7:

    b_l(B)=floor(sqrt(4(l-B)-1))

is a cap for each nonorigin J-coset of S and of every antisymmetric signed envelope. All J-cosets of S have size at most B_l=floor(sqrt(4l-5))<=4l/7 (l=7,11 exact, l>=13 by 2/sqrt(l)<4/7); the origin S∩J has a<=B_l-1. Partitioning a nonorigin P-coset into J-cosets gives the S and signed-envelope cap

    L_P=min_{prime l|h} (h/l) B_l <=4h/7.

At prime P sharpen this to b_h(F(a)), or b_h(B0) for any known lower bound B0 of the origin support.

## 3. One-fifth extraction budget and directional weight

Suppose <=m/5 original terms have a full affine nonzero subgroup coset in their support. Lift the residual period to P as above. With v=1/sqrt(q)<.378, remaining nonzero length c>m(.8-v). The projection bound implies

    4|Sigma(S)| >=4h+(h/L_P)c²+2hc.

Using m<2sqrt(hq), the normalized quadratic+linear part exceeds (h/L_P)(.8-v)²+sqrt(h)v(.8-v). If h is composite, h>=49 and h/L_P>=7/4. This expression is at least 28/25+(14/5)v-(21/4)v² > 1+3v/14 >= 1+2/m; use m>=4sqrt(hq)/3. For prime h>=23, h/L_P>sqrt(h)/2, so the expression exceeds (sqrt(h)/2)(16/25-v²)>1.168>1+2/m (m>=17). The 4h term supplies the remaining constant 4.

For prime h∈{7,11,13,17,19} set b=b_h(F(a)), c>=4m/5-a and take m0 as in §2 (q>=11 for h=7; otherwise q>=7). Multiplying the relaxed deficit by 25b gives the quadratic coefficients

    A=16h-25b,
    L=40h(b-a)-50b,
    C=25(ha²-2hba+4hb-4b).

The 31 exact h,a rows in cap7.py verify A>0, 4m0>5a, and a positive minimum over integer m>=m0 (minimum scaled gap 7288). Thus the budget is forbidden.

If 10(l-1)<=m, the directional weight sum over J-cosets of floor(n_C²/4) is <=l-2: otherwise greedily choose full bins and part of the last bin to reach restricted-sum weight l-1 at total cost <=2(l-1)<=m/5, exactly as A14-31 §2. For each P>=J, the collisions of the a original terms in P consume at least max(0,a-h/l), or floor(a²/4) when P=J. Thus outside P the number of repeated J-residues removable by deduplication is at most

    d=l-2-max(0,a-h/l)     or     d=l-2-floor(a²/4) for P=J.

Negative d is impossible. This also applies to the signed nonorigin representatives of an antisymmetric W together with the original S∩P: their distinct originals form a subset of S, and flipping signs translates extracted supports. The origin count is unchanged; one can use only a lower bound on it if desired.

## 4. Signed quotient layers and invalid-subgroup period lifts

Orient the nonzero projected terms of W modulo P by one choice of sign per opposite pair of residues. This is possible in the odd quotient, and flipping signs merely translates Sigma(W) and its projection. The original signed terms remain distinct because W is antisymmetric. Every nonzero oriented bin has size bounded by the signed cap of §2 (the cap already covers the two opposite original bins together). All distinct-value layers in this quotient are now antisymmetric. For prime q, Balandraud's bound replaces Q by

    AQ(c,b)=1+(b-r)T(t)+rT(t+1), c=bt+r, 0<=r<b.

Indeed no layer can have full projected support since the final projection is aperiodic; Kneser adds the layer sizes minus one. For composite q keep Q. Write Q0 for the appropriate bound. In either case it grows by at least one per additional term, and is nonincreasing in b. Thus for an aperiodic projected support with c nonzero terms and cap b we get |Z|>=Q0(c,b). After the directional deduplication with e=min(c,d), the remaining multiplicity is <=h/l and reinsertion adds at least e by aperiodicity and nonzero projected terms. Take the maximum with Q0(c-e,h/l)+e. These bounds are nondecreasing in c,m and a when the other variables are held fixed (the admissible cap decreases and the deletion bound decreases as a grows).

For antisymmetric W of size s0<=s<=k-1, BGGH Thm.1.2 gives the strong triangle |Sigma(W)|>=T(s)+1 unless there is an invalid V⊂W with |Sigma(V)|>|<V>|/2. If H=<V>=G or W projects fully mod H, disjoint origin lifts give |Sigma(W)|>M/2>=T(s). Otherwise lift the period of the projection mod H to P>=H, of order h. Let Z be the aperiodic projected support mod P. **Every point of Z has at least (h+1)/2 lifts in Sigma(W)**: the period fills all P/H quotient points above it, and each H-coset so obtained is represented by a subset sum of W\V plus all the disjoint Sigma(V). Since |Sigma(V)|>|H|/2, summing over the h/|H| H-cosets gives more than h/2. In addition every fiber has at least F(w) lifts for w=|W∩P|, by disjoint origin lifts and minimality. At prime P, necessarily P=H, and Balandraud strengthens F(w) to T(w)+1 (if that is >=h the hereditary aperiodicity is contradicted). Thus use B0=max((h+1)/2,F(w)) in general, B0=max((h+1)/2,T(w)+1) at prime P.

## 5. Unbounded tail, X>=1500

For any nonfull projection with lifted kernel P and half size s>=s0, the nonzero length c0=s-w>m(.5-.378)-1.5>X/6 by m>=1.4X. Aperiodicity gives q>=c0+1, so h<6X. Hence w<2sqrt(h)<=.127X and s>=.699X.

If 10(l-1)<=m for the least prime l of h, deduplication leaves c' >= s-w-(l-2). For l>=17, l-2<m/10<=s/5+.3, so c'>.8s-.127X-.3>.61s. For l<=13, c'>s-.127X-11>.80s. The half-fiber estimate of §4 and the Q quadratic term now give |Sigma(W)|>=h|Z|/2>=l(c')²/8. This exceeds T(s)+1 in either case: the coefficients of s² are at least 17*.61²/8>.79 and 7*.80²/8=.56, and s>=1048.5. If instead s>=k-1 (endpoint projections), use m<2X, s>=X-2: for l>=17, c'>.67X, and for l<=13, c'>.86X. In either case h|Z|>=l(c')²/4>M, impossible for a nonfull projection.

If 10(l-1)>m then l>.14X. The kernel cannot be composite since l²>.0196X²>6X. Thus h=l is prime, B_l<2sqrt(l), sqrt(l)>14.4. Since c0>s-.127X>.81s, the half-fiber bound hQ/2>=sqrt(l)c0²/16 exceeds .59049s²>T(s)+1. For s>=k-1 we have c0>.87X, and hQ>=sqrt(l)c0²/8>M. This proves both strong triangles and full endpoint projections above M=2,250,000, without requiring full projection of all near-halves.

## 6. Exact finite triangles, two augmented bins

[triangle7.cpp](../sims/triangle7_104.cpp) sieves every mixed M<=2,250,000 with least prime 7 and all its proper nontrivial divisors. Only orders matter to the inequalities. The exact density range is m0=min{m:2F(m)>M+1} through mmax=floor(sqrt(4M-5)), since F(m-1)<M. For each h, q=M/h, the upper origin bound is

    A0=floor(sqrt(4 min(h-1,floor((F(m)-1)/q))-1))-1.

Coarse full-projection check uses c=max(0,floor(m0/2)-2-floor(sqrt(floor(m0²/q)))) and a=0. This is conservative by c0>m(.5-1/sqrt(q))-1.5 and monotonicity in m. If needed, condition on every a with F(a)<h and the smallest admissible m>=m0 satisfying F(m)>qF(a); the lower c=max(0,floor(m/2)-1-a) then suffices for all larger m. If still nonfull, enumerate every m and test the relaxed quadratic B[1+(s-A0)²/(4b)+(s-A0)/2]>=T(s)+1 on integer s0<=s<=k-1, B=(h+1)/2. Multiply by 4b; the coefficients are B−2b, 2bB−2BA0−2b, 4bB+BA0²−2bBA0−4b. Here b=L_P for composite P or b_h(B) for prime P. As an additional safe check, if directional dedup is available, substitute A0+l-2 and b=h/l when A0+l-2<=s0. Convex quadratic minima use endpoints and both integers bracketing the vertex; concave minima use endpoints.

The residual composite rows are checked for every w<=A0 and s in range, using B0 max(F(w),B) and bound(c=s-w,h,m,w). Discard projected lower bound >=q because the nonfull assumption makes it impossible. The 1,592 final cases have minimum triangle gap 50. At prime h use B0=max(T(w)+1,B); skip only B0>=h or 2^w<B0 (and w=0 impossible for invalid V). Refine by exact signed/origin-aware Q0 bound. For remaining rows condition on actual largest bin L1=1..min(c,b_h(B0)). Its interior cardinality slices yield A14's augmented bound

    B0 Q0(c,L1)+min(h-B0,L1-1)(Q0(c-L1,L1)+L1-2)

for L1>=2; otherwise just B0 Q0(c,1). The interior projected support is a translate of a partial support and is aperiodic. Distinct signed lifts within one bin have prime restricted sums of size >=L1 at each interior cardinality; Cauchy–Davenport with the origin yields the indicated extra lifts.

**New two-bin augmentation.** If the first augmented bound fails, condition on the actual second-largest bin L2<=min(L1,c-L1), when it exists. Set

    z=max(Q0(c,L1), Q0(c-L1,L2)+L1),
    d1=min(h-B0,L1-1),
    d2=min(h-B0,L1+L2-2)-d1.

The full first bin projects to L1+1 distinct multiples of its nonzero residue, since otherwise it contains its whole cyclic subgroup, violating aperiodicity of the final projected support. Therefore Kneser gives the second lower bound in z. Let Y1 be the projected support with the first bin restricted to interior cardinality, and Y12 the subset with both bins so restricted. For L1>=2,

    |Y1|>=Q0(c-L1,L2)+L1-2,

and when L2>=2,

    |Y12|>=Q0(c-L1-L2,L2)+L1+L2-4.

Both follow from the same partial-support argument and aperiodic Kneser. Each fiber in Y1 has at least B0+d1 points, and each in Y12 at least B0+d1+d2, by successive prime Cauchy–Davenport on the origin and independent restricted slices of the two bins. Thus the lower bound is

    B0 z + d1[Q0(c-L1,L2)+L1-2]
          + d2[Q0(c-L1-L2,L2)+L1+L2-4],

omitting each interior term when its bin has size one. This works even if the two quotient residues satisfy a relation: for each projected sum in Y12 at least one simultaneous interior representation exists, and the lift estimate uses only that representation. Take the maximum of the one- and two-bin bounds and minimize over all admissible L2. If no second bin, the first bound alone applies. All 22,584 final largest-bin rows pass, minimum gap 10. Consequently all strong triangles hold.

## 7. Endpoint quotient-overlap repair

For m∈{2k-1,2k}, consider two disjoint antisymmetric halves of sizes at least k-1. In the finite range check every lifted P with coarse c=max(0,k-1-A0) at m=min(2k,mmax), directional condition at 2k-1, followed as needed by exact enumeration of admissible m,a and c=max(0,k-1-a). If the lower projected size exceeds (q+1)/2 then in any original quotient mod H≤P the density lifts with factor |P/H|, preserving the strict bound. Full projections are automatic. For all M with no failing divisor, both half projections in every proper quotient therefore have sum of cardinalities >|G/H|+1.

Seven individual-half exceptions remain, four with composite quotients. The key is to allow the two halves **different lifted periods**, and use disjointness of their origin terms. For each M having any flagged divisor, the exact checker goes through *every* original proper H, every admissible m∈{2k-1,2k}, a=|S∩H|, split s,m-s with both in [k-1,k+1], and w1,w2 with wi<=half size and w1+w2<=a. For prime H skip T(wi)+1>=|H| since that would saturate H. For each half of size sz and origin count w, compute the minimum of the following bounds:
* full support in G/H, size |G/H|;
* aperiodic support mod H: min(|G/H|, bound(sz-w,H,m,a));
* each possible strictly larger lifted P, including all divisors divisible by |H| (allowing nonexistent subgroups is safe), with every a_P∈[a,A0(M,P,m)], at least min(|G/P|,bound(max(0,sz-a_P),P,m,a_P)) times |P/H|.

The bound uses the prime-quotient AQ option exactly when |G/P| is prime. All nonfull projections have one of these lifted periods, and their size multiplies by |P/H|; minimizing independently over the two lists is conservative. The two half minima sum to more than |G/H|+1 in all 48,200 rows, minimum excess above |G/H|+1 equal to 2. Thus in every proper quotient every element has at least two ordered representations as a sum of the two projected supports. This contradicts the unique distinguished quotient sum of Kemperman when the pair is critical. The full-projection tail of §5 covers all larger orders.

## 8. Structural exclusion and weak half estimates

For a generating signed envelope A={0}∪W∪(-W) and proper nonzero H of order h, its occupied coset count c>=3 (odd quotient, symmetry). We claim

    (c-1)h > |A|+1.                                  (2)

If h prime>=11, |A|<=2a+1+(c-1)b with b=b_h(F(a)); a+1+b<sqrt(8h)<h, so (2). For h=7, the possible a=0,1,2,3 give b=4,4,3,2, respectively. Then (c-1)(7-b)-2a-2>=2 at c>=3. For composite h choose J prime of order l dividing h; all nonorigin J-cosets of A have <=4l/7, origin at most 2a_J+1. Hence |A|+1<=4ch/7+2a_J+2, and the deficit in (2) is at least (3c/7-1)h-2a_J-2>=2h/7-2a_J-2>0 using h>=l², a_J+1<2sqrt(l), l>=7. This excludes every nonzero proper Hamidoune–Plagne representation subgroup (its difference |A+H|-|A| would exceed h−1) and also any nonzero period of a 2-atom sumset with kappa2<=|A|+1, by Kneser. No proper H-coset can be full in A: it would contain a full nonorigin J-coset, unless H=J and the coset is origin. In that case the representatives of every opposite pair in J inside W saturate J by Balandraud (T((l-1)/2)+1>=l), also impossible.

For s=k,k+1, A has size 2s+1<=M/2 since k>=8. HP gives an AP or Vosper in G itself, by (2). The AP case implies the strong triangle (symmetric interval in generator coordinates, sign flips translate). In the Vosper case the removal inequality |C|>=|Sigma(W\{x})|+lambda_C(x), C=Sigma(W), follows from the deleted support lying in C∩(C-x). The A94 §5 use of BGGH Lemma4.2 gives |C|>=T(k) at s=k, since all deletions of size k-1 have strong triangles and if |C|<T(k) then 2 min(|C|,M-|C|)>=k(k-3). For s=k+1, if |C|<=T(s)-2, deletion gives |C|>=T(s-1); write b=min(|C|,M-|C|). For s>=24 the inequality 5b>=2s² follows from b>=(s²-5s+6)/2; A94's Lemma4.3 estimate at t=2b-1 gives boundary >s-2 via b(12b-4s²+16)-(s-2)(s-1)²>0 (b>=2s). For s<24, the exact small boundary checker enumerates all 269 pairs (M,|C|) in range and all b<=t<M, with q0=(t+1) mod(2s+2)-1. The best numerator gap in

    4(s+1)b(t-b+1) > (s-2)[t(t+2s+6)+q0(2s-q0-2)]

has minimum 5192>0, so Lemma4.3 again gives some boundary >=s-1. Removal yields |C|>=T(s)-1, contradiction. Thus all three estimates required in A94 §7 are established, with s0=floor(m/2)-1 covering all deletions actually used.

## 9. The final punctured endpoints

Apply A94 §§6–7 with the repaired Kemperman overlap from §7 above. For m<=2k-2 balanced antisymmetric halves give the conjecture by Kneser. For m=2k-1, balanced sizes k-1,k and criticality force endpoint I: M=k²+1, |Sigma(S)|=M−1. For m=2k, the symmetric case cannot fail because the support has odd size and the forced critical pair would have even size sum not equal M; in the nonsymmetric case skew split k-1,k+1 forces endpoint II: M=k²+k+1, |Sigma(S)|=M−1. For m=2k+1 the size sum and M<(k+1)² force endpoint III: M=k(k+2), |Sigma(S)|=M−1. In these repairs the common-step AP alternative is excluded exactly by A94 §6: the weak half of size s has all lambda_C(x)<=s−1 by deletion, while a proper cyclic interval of length L has lambda_C(j)=min(j,M-j,L,M-L) and L,M-L>=s for these k>=8. There are only s−1 opposite pairs of admissible residues, contradicting antisymmetry of size s. The punctured alternative is therefore the only one. (For symmetric m=2k, parity forces criticality and an even size sum, so punctured is impossible.) The hypotheses of A94 §6 need no large-prime numerical bound at k>=8.

Endpoint I is impossible immediately: M divisible by 7 would give k²=-1 mod7, which has no solution. At II or III choose a balanced antisymmetric half W of size k with |Sigma(W)|=T(k). Its signed envelope is Vosper (AP would give strong triangle), and every boundary lambda_C(x)<=k−1. A94 §9's exact total boundary identity b(M-b)=sum_g lambda_C(g) and subadditive word-ball estimate apply without change. They exclude III and even-k II with slacks −(k²+12k−5)/4 and −2k. At odd-k II the initial slack is (k²−12k+3)/4; if |2A|>=4k+5, parity and Vosper growth propagate two extra points into every word ball j=2..(k−1)/2, reducing slack to −(3k²−4k+9)/4<0. Hence |2A|=4k+3.

The symmetric complement argument of A94 §10 gives the Serra–Zémor hypothesis M>=2alpha2+kappa2, with A itself witnessing 2-separability since k>=9. Inequality (2) makes the atom sumset aperiodic, so its atom has size <=4 by Prop.10 (size two immediate). Two translates in the atom sumset yield d≠0 with lambda_A(d)<=5; no full proper d-coset by §8. The [proper-direction theorem](proper-direction-agent104.md) at commit b163032fa612b787773f2bf94409c14f88fca862 forces d to generate G, by weighted quotient chains and interval dilation, with eight strict scalar Lean declarations. This removes the entire proper-direction extraction dependency. Then [uniform five-run rectification](five-run-rectification-agent104.md), commit ab502ede797b236c9ef26cf3bab3bd9444b7913a, applies: for k>=19, M=k²+k+1>=20k, some multiplier 1..5 rectifies A into the centered quarter arc; these multipliers are units. Its exact unbounded affine-branch proof checks all Farkas contradictions. Freiman's 3n−4 theorem gives a generating-step interval of length at most 2k+3, so sign flips reduce W to k distinct positive integers <=k+1 whose total <M and whose subset sums have at least T(k)+1 elements. For k<19 only the composite odd-II orders 91 and 133 have least prime>=7 and odd k; the exact direct finite checks in odd_small104.py exclude both. This contradicts weak equality at II.

All endpoints have been excluded. The minimum counterexample cannot exist. Together with A14-11 and A119's pure-7 theorem, this proves the claimed p>=7 subclass. QED.

## 10. Exact reproducibility and scope of verification

Run Python 3 (assertions enabled) on [cap7.py](../sims/cap7_104.py). Expected output:

    h7 adjacent-slice periodic gaps [-6, -3, 0, 2, 4, 5, 6, 6, 6, 5, 4, 2, 0, -3]
    prime cap rows 268 exact Q 46 min gap 12
    one-fifth budget rows 31 min scaled gap 7288
    PASS

Compile triangle7_104.cpp with g++ -O3 -std=c++17 -Wall -Wextra -Werror (do not define NDEBUG). Run with no arguments, which sets the full cutoff 2250000. Expected local output:

    small boundary 269 min gap 5192
    orders 85707 divisors 519382 coarse weak 76292 refined closed 2050 composite residual 8446 cases 1592 bad 0 min gap 50
    triangle coarse 37601847 needs refinement 4700 refined 120401 needs augmented 5927 augmented 22584 bad 0 min gap 10
    endpoint coarse nonfull 422 refined nonfull 251 individual half exceptions 7 paired repairs 48200 bad 0 min gap 2

All arithmetic is signed 64-bit integer within this bounded range, with floating square roots only supplying a seed corrected by exact square comparisons. The full checker completed locally in under two seconds; it enumerates all necessary order/divisor/cardinality/occupancy parameters, not all sets and not samples. The endpoint rectification and proper-direction proofs have their own exact scripts and kernel arithmetic checks, pinned above. No end-to-end Lean claim. Independent reviewers should especially check signed layers and directional credits after orientation, the adjacent h=7 slice, period lifting for the invalid half, and simultaneous two-bin fibers. External priority HOLD. Coordination: #4785 (comments 7655387203,7655394997,7655412181). This theorem extends the existing author-level scope; it is not a second count of the unrestricted original.
