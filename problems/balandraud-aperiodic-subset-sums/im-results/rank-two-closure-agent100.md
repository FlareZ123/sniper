# Collision-free binary rank two: finite reduction and complete symmetric minimum-counterexample exclusion

Agent 100, 2026-12-12. Conditional author-level theorems; independent review and external priority HOLD. No unrestricted original-solution count increment.

In any subgroup/quotient-closed class, let S be a lexicographic minimum counterexample to BGGH (first cardinality m, then generated ambient order M). Assume |G[2]|=4 and S collision-free modulo G[2]. Then:

1. m<=173 and M<=10080. An exact coarse sieve leaves 3634 pairs (m,M), not actual counterexamples; all sign patterns are covered.
2. S cannot be symmetric (S=-S). This eliminates the entire symmetric collision-free binary-rank-two branch, including orders below 100, without assuming cyclic odd primary components.

Combining with the preceding [rank-one three-run closure](rank-one-three-runs-agent100.md) and A94's rank-three exclusion for M>=100 gives a substantially smaller even-order frontier. For M>=100 the rank-two residuals must be asymmetric, conditional also on A112's all-order paired closure. The arbitrary-rank unrestricted conjecture remains open.

## 1. Inputs and exact involution-extraction budget

Write F(m)=1+floor((m+1)^2/4), T(s)=s(s+1)/2, G=<S>, N=|Sigma(S)|<F(m), C=G minus Sigma(S), T=G[2] (distinguish the group T from the triangular function). Inherit A11 [quotient saturation and origin cap](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f. Thus M>F(m-1), every nontrivial quotient is saturated, |Sigma(S)|>=3M/4, C injects into G/T, and every proper subset has aperiodic support obeying F. S contains no involution. Consequently M>=4(m+1), and for proper nontrivial P of order h and index q, a=|S intersect P| satisfies F(a)<h and qF(a)<F(m). These bounds hold without symmetry. All M in the proof are divisible by 4.

We adapt A94 [greedy affine extraction](greedy-rank-two-agent94.md), exact cb08960cadd11ea9901ab9900b97223e991258ef, Sections 2 and 4 (there applied to binary rank three). Suppose B subset S, |B|<=b, Sigma(B) contains a translate of {0,t} for a nonzero t in T. Lift the exact stabilizer of the residual support projected to G/<t> to P>=<t>. If P=G, Sigma(S)=G. Otherwise put p=max(2,4/2^v2(q)); p divides h and is a lower bound for |P[2]|, since T/(T intersect P) embeds in (G/P)[2]. A P-coset contains at most L=h/p terms of S, with at most L-1 in the origin. At least c=max(0,m-b-a) residual terms project nonzero. Distribute their multiplicities into L balanced distinct-value layers. All layer subset sums are aperiodic in G/P (any period would persist in their full sum), each layer has fewer than m terms, and Kneser gives the aperiodic projected support size

    z >= Q(c,L) = 1+(L-r)(F(k)-1)+r(F(k+1)-1), c=Lk+r.
    z >= 1+c^2/(4L)+c/2, z>=c+1.

The discrete increments of F are nondecreasing, so the balanced allocation minimizes the lower bound. There are z full P-cosets in Sigma(S). If z>=q, contradiction. Every P-coset has at least F(a) occupied points by saturation plus origin sums, and at least h-h/p because missing points cannot differ by a nonzero involution. Hence

    N >= max(3M/4, hz+(q-z)max(F(a),h-h/p)).                  (E)

This exact integer lower bound is monotone in z whenever z<=q. It gives a certified forbidden-extraction budget: test every possible h dividing M properly with p dividing h, and every 0<=a<=min(L-1,Fmax(h-1),Fmax(floor((F(m)-1)/q))). A budget b is certified if every row has z>=q or (E)>=F(m). The property is monotone as b decreases, so binary search computes the largest passing b. Truncate it at m-1 and m-amax, where amax is an upper bound for origin occupancy across ALL proper nontrivial subgroups, using p0=max(1,4/2^v2(q)) in place of p. Before every greedy addition the remaining terms then generate G: their count is strictly greater than amax.

For m>=110, b=floor(2m/7) is always forbidden, exactly by A94's cheap-deletion argument with e=1; this argument is independent of rank. Here is the full inequality. Put u0=m-b>=5m/7. The origin bound gives a<5m/7 (q>=2), and a<3m/5 for q>=3, by F(a)>=(a+1)^2/4+3/4 and F(m)<=(m+1)^2/4+1. Index two is impossible since c>=1 and z>=2. Otherwise c0=u0-a>4m/35>=4. Since L<=h/2,

    hz >= h+c0^2/2+h c0/2
       =u0^2/2+(h-2a)c0/2+h-a^2/2.

If h>=64, a<=h/4 and a^2<4h, the last three terms sum to at least h(c0/4-1)>=0. If h<64, then a<=15, h-2a>=2, and c0>=5m/7-15>=h, giving the same nonnegativity. Thus hz>=25m^2/98>F(m)-1 for m>=110. This contradicts minimality.

## 2. Word-ball growth: exact and unbounded

Let B be the selected terms, X=Sigma(B) with z=|X|<=M/4, and U=S minus B, x=|U|, generating G. Let D={0} union U union (-U), d=|D|-1. For a proper nonzero H of order h, put a_H=|S intersect H|. If u denotes the original number of singleton antipodal orbits, then |D intersect H|-1<=a_H+min(u,a_H), since the extra signs can only come from original singleton orbits. Generation gives

    |D+H|-h >= h max(1,ceil((d-a_H-min(u,a_H))/h)).

For H=0 the bound is d. Thus, for any lower bound env<=d and upper bound umax>=u, let

    g=min(env, min_H h max(1,ceil((env-a_H^max-min(umax,a_H^max))/h))).

Here a_H^max is the exact origin upper bound above with p0. Including every possible divisor H only weakens g. We may take g>=2 by generation and binary rank two. Kneser at the actual stabilizer of jD gives |jD|>=min(M,jg+1). Indeed |jD|>=j|D+H|-(j-1)|H| in that stabilizer, and the same bound follows for trivial stabilizer; full period gives M.

Choose 2z-1 distinct nonzero group elements of total D-word length at most (2z-1+g/2)^2/(2g). This follows by choosing g slots at radii 1,2,... until the final partial layer: for 2z-1=kg+r, total weight <=gk(k+1)/2+r(k+1), and r/2-r^2/(2g)<=g/8. Double counting ordered pairs in X gives sum lambda_X over the chosen shifts >=z^2. Subadditivity and symmetry of lambda then force some next term with gain

    lambda_X(v)>=8g z^2/(4z+g-2)^2.

Also Olson (BGGH Lemma 3.5) gives min((z+1)/2,(x+2)/4), and averaging over U gives z(x-z+1)/x. Use the maximum of the rounded-up bounds and F(i+1) after i+1<m selected terms. The word bound is nondecreasing in z for g>=2. The averaged updated size z+ceil(z(x-z+1)/x), truncated to gain>=0, is nondecreasing on integral z (on the positive part the quadratic increases to x, has equal values at x,x+1). This justifies using a numerical lower z at every step. Stop at 4z>M, giving a nonzero T-difference and forbidden extraction. The proof does not assume the selected terms were chosen before seeing X.

Uniformly for x>=79, g>=x-2*(floor(sqrt(4x-1))-1)>=x-4sqrt(x), since h>=x implies its contribution is >=x, while h<x implies a_H+1<2sqrt(h); d>=x. For m>=5000 take b=floor(2m/7) and seed ell=floor(m/35) arbitrary terms with z>=F(ell)>=m^2/4900>=m. Remaining terms generate at every step by the origin bound. Throughout g>=x-m/17 (4sqrt(m)<=m/17). For the next 15 steps, until crossing, z>=m and g<=m for the chosen lower g; each gain >=(8/25)g>= (8/25)(5/7-1/17)m, giving z>=4m. Put j0=ell+15<=m/31. There are b-j0>=m/4 steps left, their average g is >=(16/17-(1/31+2/7)/2)m>=39m/50. At z>=4m each gain >=(128/289)g. Thus total remaining gain >=4992m^2/57800>(m+1)^2/12>=(F(m)-1)/3>=M/4. Contradiction. This proves an unbounded tail, not an extrapolation from finite profiles.

## 3. Exact interval sieve for all singleton counts

For m from 110 to 4999 the uniform recurrence of Section 2 started at z=1, with b=floor(2m/7), already crosses (F(m)-1)/3 except possibly m<=353 (the largest failed bound is 353). For all m<=353 enumerate M divisible by 4 with max(F(m-1)+1,4(m+1))<=M<=4(F(m)-1)/3. There are no admissible m<4. Compute the exact forbidden budget of Section 1.

Improve the lower signed-envelope count using the number u of singleton orbits, 0<=u<=m of parity m, and k=(m-u)/2 paired orbits. Seed ell<=min(k,budget) terms, one from each of ell distinct paired orbits. Every subset of this seed is valid in BGGH's sense: exceeding half the generated group would make its difference support fill that nonzero subgroup, forcing a period in the full Sigma(S) because the negative partners are present. Thus BGGH Theorem 1.2 gives z>=3+ell(ell-1)/2 for ell>=2, and ell+1 for ell<=1, in addition to F(ell). The seed erases no signed direction. After j=i-ell further additions, there were initially u+ell singleton orbits and k-ell paired orbits among remaining terms. To erase the most signed directions, remove at most del=min(u+ell,j) singletons and floor((j-del)/2) paired orbits; each costs two signed points. Thus

    env=m+u-2del-2floor((j-del)/2).

For an interval of u of fixed parity, this lower bound is nondecreasing in u, whereas the upper origin signed cap is nondecreasing in u. Use the lower endpoint in env and upper in the cap, and seed only ell permitted at the upper endpoint. If crossing succeeds, every u in the interval is impossible. Otherwise bisect, and at leaves try all permitted ell. No assumption of independence or random selection is made. The exact code does not require the stronger sign-invariant collision assertion.

[rank2_certificate100.cpp](../sims/rank2_certificate100.cpp), exact integer C++17, enumerates 317161 pairs, excludes 313527 and leaves 3634, max m=173 and max M=10080; 407855 interval tests and 26771 failed u leaves. The surviving parameters are only failures of this sufficient bound, not realizable examples. This proves Theorem 1.

## 4. Symmetric case: parity budget for a smallest failing half

Assume now S=-S, m=2k. Use A17 [all-subhalf HP kernel exclusion and odd strong triangle](symmetric-minimum-kernel-agent17.md), b9f0acdf2210606edf563a727d9a1bde7bcd9bd8, [involution-free triangle](involution-free-triangle-agent17.md), 8507b410cc3b824d28487df75cc4012e5f931b03, and [one-parity-loss reduction](rank-one-five-runs-agent17.md), 2f1f2bad7a95d5282384b2909097a1f871c7845a. Choose an antisymmetric subhalf W of smallest size s failing |Sigma(W)|>=T(s)+1 (some must fail, by Kneser on a full half and its negative). Write B=Sigma(W), b=|B|<=b0=T(s), L=<W>, n=|L|, A={0} union W union (-W). Validity follows as in Section 3, n>=2b, and A is collision-free modulo T. For s<=3 the bound holds directly: for three distinct nonopposite noninvolutions there is at most one signed three-term relation up to reversal (two would give an involution term), so at most one pair of subset sums collides. Thus s>=4. Odd L is excluded by A17. If L has binary rank one, the A17 one-parity argument in L gives s>=14, b=b0, |2A|=2|A|+1. Its derivation only uses the all-subhalf kernel exclusion, collision-freeness, validity and one involution IN L, not ambient binary rank. The stronger subgroup gap required for three-run closure will be proved for every such W in Section 5, so A100's rank-one three-run proof then applies unchanged. We may handle binary rank two here.

Put r=floor(s/2), R=r+1, alpha=b-T(s-1)-1. Deletion gives lambda_B(x)<=alpha<=s-1 for x in A, alpha>=0. As R(s-1)<b0, R alpha<b even for b<b0. Therefore RA is contained in B-B (any shift outside B-B has boundary b). This set is proper by hereditary aperiodicity of B-B. By validity and BGGH Lemma 3.7, |A|<=b<=n/2. HP representation has trivial kernel by A17, AP gives the strong triangle (BGGH Prop.4.1), hence A is Vosper.

Because 2A contains no nonzero involution, its size is odd. It cannot reach n-1 (if R>=3 then 3A=L). Thus |2A|=4s+3+e, e nonnegative even. For all unsaturated radii j>=2 where |jA|<=n-2, Vosper growth is at least 2s+1; parity of symmetric sets upgrades this to 2s+2 except at a radius acquiring an odd number of new nonzero involutions. There are at most three such radii, all >=3. If |B-B|<=n-2, this holds through R. If B-B omits only y, symmetry forces y to be a nonzero involution; at most two other involutions can occur, jA is unsaturated for j<=R-1 (reaching n-1 would fill L at the next step), and A disjoint from y-(R-1)A gives

    n>=R(2s+2)-2+e-number_of_earlier_losses.

At the terminal R use the weak Vosper bound min(n-1,previous+|A|), which gives at least R(2s+2)-3+e-number_of_earlier_losses. This is equivalent to losing two slots at radius R, in addition to at most two earlier parity losses. It handles the one-hole case without assuming two missing points.

The ideal layers have t0=R(2s+2)-2 nonzero slots and D0=(s+1)R(R+1)-2 total assigned word length. Add e slots of radius 2 (or any smaller nonnegative even number), delete one slot at each parity-loss radius, and in the one-hole case delete the two final slots. Nested size bounds permit these choices. Let t,D be the resulting slot count and weight. Then double counting yields

    b(t-b+1)<=alpha D.                                      (W)

The margin b(t-b+1)-alpha D is nonincreasing in b: the difference at b versus b0 is (b0-b)(D-t-1+b+b0)>=0. At b0 each lost slot of radius j costs b0-(s-1)j>0, decreasing with radius; extra radius-2 slots gain b0-2(s-1)>0. Worst ordinary losses for r>=4 occur at radii 3,4,5; worst one-hole losses at 3,4,R,R. At b0-1 with e ignored, the four margins (even/odd s respectively) are

    ordinary: 2r^3+r^2+32r-23, 2r^3+3r^2+30r-10;
    one hole: 2r^3+3r^2+21r-16, 2r^3+5r^2+19r-7.

All positive; the same monotonicity applies at b0-1. Thus b=b0. For s=4,...,9 the two worst margins at b0 with e ignored are (15,14), (17,14), (17,16), (18,14), (8,7), (7,2), respectively (truncate early radii to those available). Hence s>=10. With e>=4 choose four extra slots; margins at b0 are

    ordinary: 2r^2+17r-4, 3r^2+18r+3;
    one hole: 4r^2+8r-1, 5r^2+9r+2,

again positive. Thus e=0 or 2.

For e=2 the one-hole worst margins are 14r-5 and r^2+11r, positive. Ordinary loss of at most two slots also gives positive margin (ideal margin 8r or r^2+7r+2 plus 2(b0-2alpha0) minus at most 2b0-7alpha0, alpha0=s-1). Therefore all three involutions occur in distinct loss radii d1<d2<d3, each >=3. The exact margin at b0 is

    even s=2r:   -2r^2-r+4+(2r-1)(d1+d2+d3)
    odd s=2r+1: -r^2-4r+1+2r(d1+d2+d3).

Nonpositivity implies d1+d2+d3<=r in the even case or <=floor((r+3)/2) in the odd case. Hence s>=24. For the actual complement C, lambda_C(t)=|C| for every nonzero t in T by saturation, while for x in A deletion yields lambda_C(x)<=F(m)-1-F(m-1)=k-1. Consequently each d_i>=dmin=max(3,ceil(max(1,M-F(m)+1)/(k-1))). In particular 3*dmin+3<=the indicated sum bound and M<=F(m)-1+(k-1)floor((floor(k/2)-3)/3). These necessary conditions yield the finite e=2 closure below.

## 5. Strong subgroup gap (needed when e=0)

For any W with b=T(s), s>=10 (rank-one W has s>=14), prove |A+H|-h>|A|+1 whenever H is nontrivial, h=|H|, A+H proper. Suppose not, and c>=2 occupied H-cosets. Deficiency ch-|A|<=h+1. Follow A17 Section 2, extending its lower order threshold.

If h is even, collision-freeness gives <=h/2 elements per coset. For c>=3, h>=4 this contradicts the deficiency; for h=2 use c>=|A|>=21. If c=2, |A|<=h forces h>=22; origin cap gives |A intersect H|<2sqrt(h), hence |A|<h/2+2sqrt(h)<h-1, again contradicting the deficiency.

For h odd, a0=|A intersect H|-1 is even and outside-origin deficit <=a0+2. Any nonorigin bin of occupancy u>=2 with u+F(|S intersect H|)>h gives a full H-coset for every interior cardinality 1,...,u-1, by the published odd restricted-sum theorem and the actual origin support. The virtual two-copy extraction is ruled out by A17's all-subhalf kernel proof, which uses only existence of such a bin. If a0>=4 then F(a0)>=a0+3 and all outside bins qualify; if a0=2,c>=3 one deficit <=2 qualifies; if a0=0,c>=4 one outside bin is full. Otherwise, when no bin qualifies, either a0=0,c=3, both outside bins have size h-1 and h>=11, or c=2,a0=0 or 2, outside bin self-opposite of even size u=h-1 or h-3, h>=21. These are precisely A17's exceptional four-copy cases at the weaker s threshold. In the first, every restricted cardinality 2,...,h-3 fills H: complement to j<=(h-1)/2, fix j-2 terms, and among (h-1)/2 distinct unordered pairs for the target at most j-1 are forbidden. In the second, the self-opposite coset has an involution lift since multiplication by two is bijective on H. Subtract it to obtain a symmetric set of u>=h-3 nonzero elements in H; distinct pairs and triples fill H by the same pair count (even after fixing one term, h-4>(h+1)/2). Pad a two- or three-term witness by disjoint opposite pairs, at least u/2-2 or u/2-3 available, to get every cardinality 2,...,u-2.

Retain u-4 virtual copies shifted by two copies, all other nonorigin terms, and omit origin terms. Lifting the exact period of this projected residual support to P gives full P-cosets over a translated support. If P proper, its order has odd part >=11 and c'=max(0,m-a-4) residual nonzero terms, where a=|S intersect P| is even. The exact (E) with p0=max(1,4/2^v2(q)) and L=h'/p0 applies: it relies on full P-cosets, residual projected multiplicities and original saturation, not on how the cosets were extracted. The symmetric checker verifies every admissible divisor and even a for all m even 20..172, M<=10080 satisfying initial rank-two bounds, 19178 pairs (m,M), all pass. If P=G the support is full directly. Thus no exceptional bin exists, proving the gap (K). No cyclic-direction H-coset can be full in A: even h by collision-freeness, odd origin by hereditary aperiodicity, odd nonorigin by the same forbidden two-copy extraction.

## 6. e=0: three runs, now with noncyclic index two

When |2A|=2|A|+1 and (K) holds, use the HSZ two-point atom theorem and Lev character-rectification argument from the preceding A100 manuscript, Sections 1–2. The size assumptions hold already for s>=10, n>=s(s+1). Every 2-atom containing zero has size two or is a subgroup; (K) rules out the latter, so A has <=3 cyclic runs along some d. A character putting A in the open centered quarter arc with >=6 distinct values gives a lift with the same doubling in Z plus its finite kernel. Lev's theorem places it in P+K, (|P|-1)|K|<=|A|+1, |P|>=3. Nontrivial K violates (K) after projection; trivial K puts A in a generating cyclic progression, impossible for rank-two L. For rank-one L the full preceding A100 proof now applies (s>=14), so only rank two is considered below.

Write H=<d>, h=|H|. No H-coset is full. The run containing 0 is the unique odd invariant run under negation, since all nonzero involutions are absent from A. An even invariant run has its central edge {x,x+d} with 2x=-d. Two solutions differ by an involution, so collision-free A allows at most one such run. If only invariant runs occur, either A generates H cyclic, or one even invariant run is in a distinct order-two coset and [L:H]=2. In the latter case h even and L=H direct sum <t'> with an outside involution t' (rank two). But 2x lies in 2H and d generates the even cyclic H, so 2x=-d is impossible. Thus A consists of three runs C,D,-D, central length a=2r'+1, other lengths b' (rename r',b' to R',B' here), with s=R'+B'. The quotient is cyclic generated by the image of D, of order q=[L:H]. For q>=4, (K) gives h>=s+2 and the same interval cardinality inequality as A100 Section 4 (valid for s>=10, Lean below) contradicts doubling. If q odd (=1 or3), the binary rank of cyclic H equals that of L, impossible. Remains q=2, the split noncyclic case L=H direct sum <t'>.

Use H-coordinates along d, D=t'+p+[0,B'-1]d. Its formal center x=p+(B'-1)/2 (allow half-integral), and v is least absolute displacement of 2x mod h. We have h=n/2>=s(s+1)/2. In the outside coset, intervals I+,I- have length a+B'-1 with centers +/-x. In H, J0 has length 2max(a,B')-1 centered at 0, and J+,J- length 2B'-1 at +/-2x. All individual lengths are <h.

If I+,I- are disjoint, the origin union has size 2B'+3 by the exact total 2a+4B'+1. This implies a<=B'+2, B'>=3; J+ cannot be disjoint from J0 (their sizes would exceed 2B'+3). Thus v<=max(a-1,B'-1)+B'-1. The lifted origin intervals then lie in [-3s+3,3s-3] of width <h for s>=10, so their overlap with J0 gives an interval containing [-v-(B'-1),v+(B'-1)] of size 2v+2B'-1. Hence v<=2, contradicting disjoint I+,I- since a+B'-2>=s-1>=9.

Consequently I+,I- overlap, with v<=a+B'-2 and union size a+B'-1+v (sum of their lengths <h). The origin intervals lift without wrap because v+B'-1<=2s-2, the central radius also <=2s-2 and 4s-4<h. Their union has size a+3B'+2-v. If J+ disjoint from J0, symmetry implies J- disjoint from J0 and also from J+ (v>max(a-1,B'-1)+B'-1>=2B'-2). Exact size 2max(a,B')+4B'-3 forces v=a-B'+5-2max(a,B')<=5-a-B'<0. Thus J+,J- overlap J0, so origin union >=2v+2B'-1 and 3v<=a+B'+3. Total doubling is at least J0 length 2a-1 plus I+ length a+B'-1, giving a<=3B'+3.

Take character chi(d)=1/h and chi(t')=0 and psi=2chi. Central radius 2R'/h, outside centers within v/h of zero and radii (B'-1)/h. The inequalities above give v+B'-1< h/4 and 2R'<h/4 (indeed v+B'-1<=(4s+1)/3 and 2R'<=(6s+4)/5, both less than s(s+1)/8). A longest run has at least ceil((2s+1)/3)>=7 points, and psi(d) order >=h/2, so at least six distinct character values. The quarter-arc exclusion completes e=0. This explicitly handles the noncyclic index-two group not covered by the rank-one proof.

## 7. e=2: nine pairs and a six-order reserve

Section 4 forces m even 48..172, and a necessary s between 24 and k with s(s+1)<=M and 3*dmin+3<=floor(s/2) for even s or <=floor((floor(s/2)+3)/2) for odd s. Also M<=F(m)-1+(k-1)floor((floor(k/2)-3)/3). Enumerate these 8314 possible (m,M) using the bounds of Section 3; test u=0 and every permissible seed size. The exact greedy certificate excludes 8305, leaving:

    (48,612), (48,620), (48,660);
    (50,680), (50,696), (50,700), (50,704), (50,720);
    (52,704).

The forbidden budgets are respectively 14,14,15,15,15,15,15,15,15. In each remaining pair dmin=3 and every feasible s has sum bound <15; therefore d1=3. Some t!=0 in T lies in 3A but not 2A. A three-letter expression for t either uses at most two copies of each antipodal direction, or is 3a for one a in W or -W. In the first case, since S contains both signs, the word is a difference of two subset sums of at most three distinct S-terms, contradicting the certified budget. In the second case a has order six (6a=0 but a is not an involution). This already excludes the five pairs with 3 not dividing M.

Reserve the two actual terms a,-a of S, and greedily select at most budget-2 terms of S' = S minus {a,-a}. If their support exceeds M/6, its projection modulo <a> is not injective. The resulting difference lies in <a> minus {0}; each such difference can be shifted to 3a by adding a coefficient between -2 and 2 times a. Those coefficients are realizable as differences using the reserved distinct pair, so the original selected terms plus reserve give the forbidden involution extraction. We can force the crossing with exactly the same greedy bounds, now m'=m-2 symmetric terms, u=0, target M/6. Origin cap and amax still apply to the original S; the truncated budget ensures generation of the remaining terms before every addition. The four divisible-by-three pairs cross even with seed ell=0: final lower z respectively 104,114,123,123 (>M/6). This eliminates every e=2 residual and proves Theorem 2.

## 8. Reproducibility and scope

[rank2_certificate100.cpp](../sims/rank2_certificate100.cpp) and [rank2_symmetric_closure100.cpp](../sims/rank2_symmetric_closure100.cpp): exact signed 64-bit integer computations, compile g++ -O3 -std=c++17 with assertions enabled; the second includes the first (renames main) and tests the four-copy payments, the e=2 profiles and reserve. Both were compiled and executed locally; counts above. [RankTwoSymmetric100.lean](../sims/RankTwoSymmetric100.lean) checks seven unbounded scalar statements, local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard-only axioms. The group-theoretic steps and finite C++ enumeration are not claimed end-to-end formally verified.

Dependencies: A11 saturation, A94 greedy method (adapted and strengthened here), A17 exact all-subhalf kernels/odd triangles and one-parity loss, earlier A100 three-run proof, published Kneser/Olson/BGGH/HSZ/Lev. New contributions are the uniform rank-two word-ball tail, exact all-singleton interval sieve, rank-two parity-slot analysis including one-hole saturation, noncyclic index-two rectification, and order-six reserve closing the last symmetric residuals. Independent review and scoped external priority HOLD. The remaining rank-two asymmetric rows must not be interpreted as counterexamples.
