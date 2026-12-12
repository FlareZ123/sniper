# Mixed-order BGGH at least prime 11: origin assistance and torsion rectification

Agent 14, 2026-12-12. **Complete author-level theorem:** BGGH Conjecture 1.6 holds in every finite abelian group whose least prime divisor is at least 11, without rank or exponent restrictions. This supersedes my >=31 theorem and the >=41 mixed-order routes; it does not resolve the unrestricted original (mixed groups with least prime 2,3,5,7 remain). Independent nonauthor review and external priority are HOLD.

**Source and scope.** Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Conj. 1.6, printed p.4: for S a set of distinct nonzero group elements with aperiodic subset-sum support (including the empty sum), write m=|S|. Then 4|Σ(S)| >= m(m+2)+4. Equivalently |Σ(S)| >= F(m)=1+floor((m+1)^2/4). Original screenshot/scope checked in the [preceding complete >=31 manuscript, exact commit 210465c66c9fccc1c1052b4ae90d0f69fd7227b4](https://github.com/FlareZ123/sniper/blob/210465c66c9fccc1c1052b4ae90d0f69fd7227b4/problems/balandraud-aperiodic-subset-sums/im-results/mixed-order-threshold41-agent14.md), hereafter A14-31. The same standard inputs as there are used: Kneser, prime Cauchy–Davenport and restricted-sums theorem of Dias da Silva–Hamidoune, Balandraud's antisymmetric prime triangular bound, BGGH Theorems 1.2/3.1/3.2 and Lemmas 4.2/4.3/4.8, Hamidoune–Plagne representation, Kemperman structure theorem, Serra–Zémor Proposition 10, integer Freiman 3n-4. Precise citations and the unchanged structural arguments are also in [A94's >=101 baseline](https://github.com/FlareZ123/sniper/blob/b24890d526b4e1d76994570d865cabe553cba6a5/problems/balandraud-aperiodic-subset-sums/im-results/quotient-reserve-agent94.md), pinned blob 9c040def4e4d97fa7b985f6bac61bd7c147b6f8b. No prime-primary classification or critical-number theorem is used. Below are all changes needed to the earlier full proof, including the previously inaccessible small primes and nonunit rectification.

## 1. Minimum-counterexample setup

Work in the subgroup/quotient-closed class of groups of least prime >=11. Choose a counterexample of minimum m, then minimum M=|G|. Let X=sqrt(M), k=floor(X), T(s)=s(s+1)/2. A14-31 §1 applies unchanged: the saturation proof is purely odd-order, and the density proof only needs p T(v)>=F(m) for m<=2v+1, v>=1; p>=11 suffices since F(2v+1)=(v+1)^2+1 and 11v(v+1)/2 >= (v+1)^2+1. Prime M is covered by Balandraud and Cauchy–Davenport. Thus G=<S>, every proper subset has aperiodic support and satisfies F; all distinct projected nonzero layers of size <=m in a proper quotient with aperiodic support satisfy F by the tie-break. Every proper quotient image of Σ(S) is full, |Σ(S)|>M/2, M composite, and

    2F(m)>M+1, F(m-1)<M, 4X/3<=m<2X.

For the third bound, (m+1)^2>2M-2 implies m>=4X/3 for X>=14 (square the inequality); the four composite orders below 196 at least prime >=11 are checked exactly in the certificate. For X>=3000, m>=7X/5 by the same comparison. For every proper nonzero H of order h and index q=M/h, a=|S∩H| satisfies

    q F(a)<F(m), F(a)<h, a+1<(m+2)/sqrt(q), a<m/sqrt(q), a+1<2sqrt(h).

Full quotient projection and disjoint origin lifts give the first; aperiodicity of the origin support gives the second. The last three follow from exact rounding and q>4.

For an aperiodic projected support Z of c nonzero terms of multiplicity <=b, balance the distinct-value layers by cycling through b layers while assigning each repeated-value block. Aperiodic Kneser gives

    |Z|>=Q(c,b)=1+(b-r)(F(t)-1)+r(F(t+1)-1), c=bt+r, 0<=r<b.

In particular Q(c,b)>=1+c^2/(4b)+c/2 and >=c+1. It increases by at least 1 per added term. A nonfull projection need not be aperiodic: whenever necessary, lift its period to a proper nonzero P before using Q. This is the period-lifted quotient argument, not an assumption that all projected supports are aperiodic.

## 2. Origin-assisted cap, including signed envelopes

Fix a proper prime-order subgroup J, order l, and B=|Σ(S∩J)|, a_J=|S∩J|. Then F(a_J)<=B<l. If a nonzero affine J-coset contains t=ceil(2sqrt(l-B)) points of S, take these points together with all S∩J. Their half-size restricted sums have >=min(l,1+floor(t^2/4)) points in one affine J-coset; adding the origin support fills that coset by prime Cauchy–Davenport. Exactly the same extraction is possible if the t points are in a nonorigin J-coset of a signed envelope A={0}∪W∪(-W) of an antisymmetric W⊂S. Indeed the coset and its negative are distinct (odd quotient), so distinct points in it correspond to distinct W terms. Flip only the selected terms' signs to place them in that coset. Their subset-sum support is merely translated, hence the original selected terms also have an affine full J-coset when combined with S∩J. The remaining original S terms are unchanged; no duplicate multiset of residual terms is created.

Let P be the lift of the residual support's period modulo J, order h>=l. If P=G, Σ(S)=G. Otherwise the aperiodic projected support of the remaining terms mod P has at least c=m-d nonzero terms, where d=|S∩P|+t (overcounting extracted terms inside P is safe). Each quotient sum has a full affine P-coset in Σ(S): the initial full J coset times the periodic residual quotient supplies all cosets of P above the corresponding projected point. Use trivial multiplicity h to get

    |Σ(S)|>=h Q(m-d,h), hence 4|Σ(S)|>=4h+(m-d)^2+2h(m-d),

provided d<m. Write D=d/h, E=d/m. Subtract the conjectured numerator m^2+2m+4 and divide by 2mh to obtain

    1-D-E+DE/2-1/h+2/m-2/(mh).                       (1)

If P>J, then h>=11l>=121. From |S∩P|+1<2sqrt(h) and t<=2sqrt(l)+1, we have d<2(1+1/sqrt(11))sqrt(h). Thus D<.237 and E<.59, using m>=4X/3 and q>=11. Both <1, so c>0, and (1)>1-.237-.59-1/121>0.

If P=J, put a=a_J. Since F(a)>(a+1)^2/4 and t<2sqrt(h-B)+1,

    d < (a+1)+sqrt(4h-(a+1)^2) <= sqrt(8h).

For h>=41 this gives D<.45 and E<.64 (m>=4X/3, q>=11). The expression 1-D-E+DE/2 decreases in each variable on [0,1], so (1)>1-.45-.64+.45*.64/2-1/41>0.

For the eight remaining prime h=11,13,17,19,23,29,31,37, enumerate all a with F(a)<h. Let b=isqrt(4(h-F(a))-1), d0=a+b+1, and m0 be the least integer with 2F(m0)>11h+1 and F(m0)>11F(a). The actual d<=d0, m>=m0. The checker verifies m0>d0, h>d0+1. The relaxed deficit numerator at d0 is 2(h-d0-1)m+d0^2-2hd0+4h-4, strictly increasing in m; when it is negative the exact h Q(m-d0,h)>=F(m) is checked until it becomes nonnegative. All 67 rows pass (12 exact Q checks, minimum margin 23). Contradiction in every case.

Consequently, with b_l(B)=floor(sqrt(4(l-B)-1)):

* Every nonorigin J-coset of S, and of every antisymmetric signed envelope A, has at most b_l(B) points.
* The origin S∩J has a_J<=floor(sqrt(4l-1))-1, and its actual F(a_J)<l implies a_J<=floor(sqrt(4l-5))-1.
* All J-cosets of S have size at most B_l=floor(sqrt(4l-5)), since B>=1; B_l<=6l/11 for every prime l>=11 (l=11,13 exact; l>=17 from 2/sqrt(l)<6/11).

Partitioning any proper H-coset into cosets of an order-l subgroup J of H gives the uniform S cap L_H<= (h/l)B_l<=6h/11. When H itself is prime, use the sharper nonorigin cap b_h(F(a)) or the actual origin support B.

## 3. Quarter extraction and directional weight

Suppose a subset of S of size <=m/4 contains an affine full nonzero subgroup coset in its support. Lift the remaining quotient period to P as above. P=G is impossible; otherwise h=|P|, q=M/h, v=1/sqrt(q)<.302, c>m(3/4-v) nonzero remaining terms. The layer count gives

    4|Σ(S)|>=4h+(h/L)c^2+2hc,

with L the nonorigin multiplicity cap mod P. Using m<2sqrt(hq), the normalized quadratic+linear part divided by m^2 exceeds

    (h/L)(3/4-v)^2+sqrt(h)*v*(3/4-v).

If h is composite, h>=121 and h/L>=11/6. This is at least

    (11/6)(3/4-v)^2+11v(3/4-v)
    =33/32+(11/2)v-(55/6)v^2 > 1+3v/22 >= 1+2/m,

where the last inequality uses m>=4sqrt(hq)/3. If h is prime >=41, h/L>sqrt(h)/2>3.2, sqrt(h)>6.4, and the expression exceeds 1.8-3.2v^2>1.5>1+2/m (m>=15). In both cases the 4h term supplies the remaining constant 4.

For the eight small prime h, set a=|S∩P|, b=b_h(F(a)). Use c>=3m/4-a and the same m0 as in §2. Multiplying the exact deficit bound by 16b gives a quadratic in m with coefficients

    A=9h-16b,
    L=-24ha+24hb-32b,
    C=16ha^2-32hba+64hb-64b.

For each of 67 h,a rows, the checker verifies 3m0>4a, A>0 and positive minimum over all integers m>=m0, by comparing m0 and the integers bracketing the vertex. Minimum scaled gap 9131. Thus the quarter budget holds throughout p>=11.

As in A14-31 §2, whenever 8(l-1)<=m the order-l directional weight satisfies

    sum_{J-cosets C} floor(|S∩C|^2/4) <= l-2.        (2)

Otherwise full bins and a smallest part of one last bin supply weight l-1 at total cost <=2(l-1)<=m/4, using n<=2floor(n^2/4) for n>=2; restricted half-size sums and prime Cauchy–Davenport fill an affine J-coset. In particular at most l-2 deletions remove every repeated projected residue modulo J. If P>=J of order h and a=|S∩P|, the collisions inside P consume at least max(0,a-h/l) of (2) (each bin's weight >=its repetitions); for P=J they consume exactly floor(a^2/4). Hence the nonzero P-cosets outside P require at most

    d=l-2-max(0,a-h/l), or d=l-2-floor(a^2/4) when P=J,

deletions modulo J. A negative d makes the configuration impossible.

## 4. Near-half projection and strong triangle bound

Set s0=floor(m/2)-1. Every W⊂S of size s>=s0 generates G, since a<m/sqrt(q), m>=15, q>=11 give s0>a in every proper subgroup (s0>=m/2-1.5>.302m). For a nonfull projected support lift the period to proper P, with order h, index q, least prime factor l of h, and a=|S∩P|. Write w=|W∩P|, c0=s-w. Then

    c0>m(1/2-1/sqrt(q))-1.5.

For any integer lower c<=c0, c>=0, the coarse lower bound is Q(c,(h/l)B_l), improved to max with Q(c-e,h/l)+e when (2) is available, e=min(c,l-2). After conditioning on a, use b=(h/l)B_l if h composite and b=b_h(F(a)) if h prime; replace e by min(c,d) using the preceding origin credit. These bounds follow by deleting repeated J-residues (at most e necessary, after conditioning), which leaves multiplicity <=h/l mod P; every reinserted nonzero term increases support by >=1 since the final quotient support is aperiodic. Q increases by >=1 per term, so Q(c-e,h/l)+e is nonincreasing in e, nondecreasing in c. This justifies using conservative c and e.

**Unbounded tail X>=3000.** c0>.198m-1.5>.27X, hence q>.27X and h<100X/27. In the collision case with l>=19, after <=l-2 deletions the length c'>m(3/8-sqrt(h/M))-.5>.47X, since sqrt(h/M)<.036. Therefore h|Z|>=l(c')^2/4>M. For l<=17, at most 15 deletions are needed, so c'>.7X-2sqrt(100X/27)-16.5>.62X and the same contradiction follows from l>=11. If 8(l-1)>m, then l>.175X, so h cannot be composite because l^2>100X/27. Thus h=l prime, c0>.7X-2sqrt(h)-1.5>.62X and sqrt(l)>22. Using B_l<2sqrt(l) gives h|Z|>=h c0^2/(4B_l)>M. All near-half projections are therefore full above 9,000,000.

**Finite coverage.** [Mixed11Agent14.cpp](../sims/Mixed11Agent14.cpp) sieves all 1,454,657 composite orders M<=9,000,000 of least prime >=11 and generates every one of their 5,339,369 proper-divisor rows from the complete prime factorization. It computes the exact density minimum m0 (2F(m0)>M+1), maximum mmax=isqrt(4M-5) (F(mmax-1)<M). Coarse c=max(0,floor(m0/2)-2-isqrt(floor(m0^2/q))) is valid by the strict increasing real lower bound above and integrality. Of 37,831 nonfull rows, 9,329 close by conditioning on each a with F(a)<h and the smallest admissible m>=m0 satisfying F(m)>q F(a). The bound for c is then max(0,floor(m/2)-1-a). Of 36 composite lifted rows, 34 close; only (M,h)=(3509,121),(3751,121) remain.

Now W antisymmetric with s0<=s<=k-1. If BGGH Theorem 1.2's invalid subset V⊂W does not exist, the strong bound |Σ(W)|>=T(s)+1 follows from 2s^2+3s<=2M+5. If V generates G, or spans H proper and W projects fully mod H, disjoint lifts of >|H|/2 origin points yield |Σ(W)|>M/2>=T(s). Otherwise lift the nonfull projection's period to P>=H.

For the two residual composite P rows, enumerate every m0<=m<=mmax, a<=isqrt(4 min(h-1,floor((F(m)-1)/q))-1)-1, w<=a, and s0<=s<=k-1, w<=s. Apply the origin-conditioned Q lower bound Z0 for c=s-w. If Z0<q (necessary), the disjoint origin lift bound F(w)*Z0>=T(s)+1 passes in all 13 feasible rows, minimum gap 579. This does not require the invalid V to generate P.

If P prime, P=H. Let B=(h+1)/2, A0 upper bound on a as above, and b=b_h(B). Since the invalid V lies in the origin, the actual S origin support is >=B and all nonzero bins have occupancy <=b by §2. First test

    B(1+(s-A0)^2/(4b)+(s-A0)/2)>=T(s)+1

over integer s0<=s<=k-1. The checker tests the exact quadratic minimum as in A14-31 §4; of 8,899,066 m/order/divisor rows only 27,831 need refinement. For each such row take actual W origin size w=1..A0 and B0=max(B,F(w)); discard only 2^w<B0. The unconditional cap b0=b_h(B0) applies by §2. Use Q(s-w,b0), with optional dedup improved by origin credit d=h-2-floor(w^2/4). Product by B0 closes all except 104,486 of 733,802 refined rows.

For the remaining rows let L be the actual maximum nonzero W-bin occupancy, 1<=L<=min(s-w,b0). Put c=s-w. For L>=2, the projected support Y using between 1 and L-1 terms of that largest bin is a translate of a partial projected sumset, so by Kneser |Y|>=Q(c-L,L)+L-2. BGGH Theorem 3.2 gives >=L lifts for each restricted bin cardinality; prime Cauchy–Davenport with origin B0 adds at least min(h-B0,L-1) extra lifts per y∈Y. Thus

    |Σ(W)|>=B0 Q(c,L)+min(h-B0,L-1)(Q(c-L,L)+L-2)

for L>=2, and >=B0 Q(c,1) for L=1. All 493,553 augmented rows pass, minimum gap 1 over T(s)+1. Thus all required strong triangle estimates are proved.

## 5. Signed representation subgroup exclusion and the three endpoints

The strengthened signed cap in §2 eliminates **every** nonzero proper representation subgroup H of any generating signed envelope A. In fact if A occupies c>=3 H-cosets (symmetry, odd quotient, generation), then

    (c-1)h > |A|+1.                                  (3)

For H prime, a=|S∩H|, b=b_h(F(a)), we have |A|<=2a+1+(c-1)b, and a+1+b<sqrt(8h)<h since h>=11. Hence (c-1)h-(|A|+1)>0 already at c=3, and increases with c. For H composite choose a prime-order J⊂H of order l, a=|S∩J|. Partition the c occupied H-cosets into J-cosets. Every nonorigin J-coset of A contains <=B_l<=6l/11 points by §2, origin at most 2a+1. Hence |A|+1<=6ch/11+2a+2. The deficit in (3) is >=(5c/11-1)h-2a-2 >=4h/11-2a-2>0 using h>=l^2, l>=11 and a+1<2sqrt(l). This excludes Hamidoune–Plagne representation by proper H and later the period of the 2-atom sumset as well (Kneser). H=G is excluded in HP by its hypothesis, as in A14-31. Therefore the signed envelope of the near-endpoint antisymmetric half is an AP or Vosper in G itself. In addition no full proper H-coset is contained in A: such a coset contains a nonorigin J-coset, prohibited by B_l<l, unless H=J and the coset is origin. In the latter case W contains representatives of all opposite pairs in J, and Balandraud's prime bound saturates J (T((l-1)/2)+1>=l), contradicting aperiodicity of Σ(S).

For s=k or k+1, apply the AP/Vosper argument of A14-31 §5 and A94 §5. Its removal bound (for C=Σ(W), |C|>=|Σ(W\{x})|+lambda_C(x)) follows from inclusion of the deleted support in C∩(C-x). The AP case gives the strong bound; Lemma 4.2 gives |Σ(W)|>=T(k) for s=k. For s=k+1, suppose |C|<=T(s)-2, and use deletion to get |C|>=T(s-1). Put b=min(|C|,M-|C|). The A94 Lemma 4.3 estimate with t=2b-1 gives boundary >s-2 for s>=24: 5b>=2s^2, and the exact numerator comparison is b(12b-4s^2+16)-(s-2)(s-1)^2>0. For s<24, the checker covers every composite M of least prime >=11 and every |C| in that interval: for each b it tests all integer b<=t<M, q0=(t+1) mod (2s+2)-1, seeking

    4(s+1)b(t-b+1) > (s-2)[t(t+2s+6)+q0(2s-q0-2)].

All 438 rows pass, min best numerator gap 1560. Thus removal gives |C|>=T(s)-1, contradiction. We have all three half estimates.

**Critical pair repair.** For m in {2k-1,2k}, each half size >=k-1. In the finite range check every lifted P with coarse c=max(0,k-1-A0) at m=min(2k,mmax), activating dedup if 8(l-1)<=2k-1; if not full refine over every admissible m and a as in §4. Of 1,471 coarse nonfull rows, 697 remain nonfull after refinement, all prime P. In all but two the bound is > (q+1)/2. Lifting quotient density from P to the original H preserves the strict inequality. The only two exceptions have M=143, h=11 or13, prime quotient q; paired coverage still holds because the disjoint halves' origin counts satisfy w1+w2<=a. For each of 518 admissible paired rows, min(q,s1-w1+1)+min(q,s2-w2+1)>q+1, using prime Cauchy–Davenport. In the unbounded tail both projections are full. Thus any quotient sum of the two halves has at least two representations, excluding the unique distinguished quotient sum of Kemperman for proper H.

The rest of the critical-pair argument and endpoint reduction of A14-31 §5/A94 §§6–7 is unchanged; their interval removal bound only needs k>=3. Explicitly, elementary singleton/full-coset alternatives fail, common-step AP alternative for the critical pairs fails since a weak half of size s=k or k+1 has lambda_C(x)<=s-1, whereas for a cyclic interval length L, lambda_C(j)=min(j,M-j,L,M-L) and L,M-L>=s. Only s-1 opposite pairs are available. Thus the critical pair must be punctured with |C1|+|C2|=M. Balanced halves close m<=2k-2; m=2k-1 gives I, M=k^2+1; m=2k with S=-S is excluded by odd support cardinality, and the nonsymmetric skew split k-1,k+1 gives II, M=k^2+k+1; m=2k+1 gives III, M=k(k+2). All have punctured support. The A94 §9 exact total-boundary and Vosper word-ball argument eliminates III and even-k II (margins -(k^2+12k-5)/4, -2k), and forces |2A|=4k+3=2|A|+1 at odd II. It uses no large-prime restriction once the representation subgroup is trivial.

## 6. Cyclic directions

Endpoint I: A94 §8's skew split and missing-point symmetry force a unique unpaired u, A={0}∪R∪(-R) with R a run of length k-1 in direction u, and |2A|=4(k-1)+3, unless already contradictory AP. The proof uses the Vosper growth equality, exact cyclic-boundary count and no full proper coset, all now established. If H=<u> proper, choose one sign representative along R. Restricted half-size sums fill an affine H-coset because floor((k-1)^2/4)+1>M/11>=|H| for k>=11. If the disjoint complement projects fully mod H, done. If not, its lifted P is among the finite endpoint residual rows, hence P=H prime. The exact checker verifies the needed cheap subrun n=ceil(2sqrt(h-1))<=k-1, 4n<=m for every such I row. Sign flips only translate the extracted support. The quarter budget contradicts. If H=G, A94 §8's cyclic-interval contradiction applies when k>=41 (N=(M-1)/2>20(k-1)). For smaller k the only possible composite I orders are 901,1157 (k=30,34); the checker enumerates all 964 positive starts of R⊂[2,N-1] and directly sums A+A mod M, never obtaining |2A|=4(k-1)+3.

Odd II: A94 §10's 2-atom argument and (3) show the atom is aperiodic, hence size<=4 by Serra–Zémor Prop.10, and yield d≠0 with lambda_A(d)<=5. Since no proper coset is full, A is a union of <=5 runs along d. Under negation runs are paired or invariant (centers zero or antipodal within the origin coset). Choose one run per pair and one half of each invariant run, excluding zero; these are <=3 consecutive pieces of lengths n_i, total k. Their simultaneous restricted half-size sums occupy an affine interval along d of length

    1+sum floor(n_i^2/4) >= k^2/12+1/4.

This is the A14-31 §6 interval argument: fixed-cardinality sums of consecutive integers form the entire interval between their extremes. If H=<d> proper, its index is >=13: 11 cannot divide M=k^2+k+1 (otherwise k has multiplicative order 3 modulo 11). Thus h<=M/13<k^2/12+1/4 for k>=13. The interval fills an affine H-coset. If the other k terms project fully, contradiction; otherwise P=H prime by the refined endpoint certificate. For each such odd-II row, n=ceil(2sqrt(h-1))<=ceil(k/3) and 4n<=2k checked. A longest piece contains the cheap subrun, contradicting §3. Altogether 12 exact cheap-extraction rows (I and odd II) pass. Thus d generates G, and G is cyclic.

## 7. New rectification lemma: nonunit multipliers are allowed

Let A=-A in C_M be a generating set containing 0, of size N_A=2k+1, with |2A|=2N_A+1. Suppose a multiplier t sends A into the symmetric circular interval (-M/4,M/4). If t is a unit, the ordinary integer Freiman argument of A14-31 §7 applies. Otherwise suppose g=gcd(t,M) is prime >=13, u0=t/g is a unit modulo M, and each fiber of the map A→C_{M/g} has size <=5. This includes all the nonunit small multipliers used below. Replace A by u0 A (unit multiplication preserves all statements); then the multiplier is g. Write L=M/g. The image of A mod L has a symmetric integer lift D⊂(-L/4,L/4). Every sum of two lifted coordinates belongs to (-L/2,L/2), so distinct integer sums are distinct mod L. The original points over z∈D have labels j∈C_g, represented as z+Lj mod M. Equality of integer-sum coordinates and of label sums is exactly equality of the original group sums. No splitting assumption on C_M is needed.

**Fiber-chain rigidity.** Enumerate z_1<...<z_u, fiber sizes n_i<=5. For each (i,j), the fiber over integer sum z_i+z_j has at least n_i+n_j-1 elements by prime Cauchy–Davenport, since n_i+n_j-1<=9<g. Choose r with maximum n_r. The monotone chain (1,1)→(r,1)→(r,u)→(u,u), moving one index by one at each step, has 2u-1 distinct sum coordinates. Summing these fiber lower bounds counts each n_i at least once in each coordinate, repeats n_r an extra u-1 times, and repeats endpoints of the second coordinate u-1 times (each >=1). Consequently

    |2A| >= 2N_A-1+(u-1)(n_r-1).

Here u>=N_A/5>=4, so n_r>=2 would give |2A|>=2N_A+2. Every fiber is therefore a singleton. In particular |D|=N_A.

**Affine graph rigidity.** Now |D+D|<=|2A|=2|D|+1. Integer Freiman 3n-4 places D in a progression of length <=|D|+2, since |D|>=5. Shrink to its extremes. Symmetry and 0 make it e times either [-k,k] or [-k-1,k+1] with one opposite pair ±h missing, e a positive integer. Call the integer index set I. For each i∈I let f(i)∈C_g be its unique original label: original point e i+L f(i) mod M, f(0)=0. There are at most two integer-sum indices b1,b2 for which two different label sums occur: every integer sum in I+I contributes at least one group sum, there are >=2|I|-1 such integer sums, and only 2|I|+1 group sums. Allow repeated dummy bad indices if fewer than two.

For any two adjacent increment indices i,j (i,i+1,j,j+1∈I), if f(i+1)-f(i) differs from f(j+1)-f(j), then the sum index i+j+1 is bad by comparing (i+1,j) and (i,j+1). If any two increments differ, each other adjacent index t differs from one of them, so t is one of b1-i-1,b2-i-1,b1-j-1,b2-j-1. But there are at least |I|-3>4 adjacent indices, contradiction. Thus every adjacent increment equals δ. Each gap caused by a missing single integer is bridged as well: for i,i+2∈I, comparing (i+2,t) with (i,t+2) over every consecutive triple t,t+1,t+2∈I would force bad sums i+t+2 if f(i+2)-f(i)≠2δ. There are >2 such triples. The two missing opposite integers are never consecutive, so all gaps are covered. Hence f(i)=iδ for all i∈I. The original A is {(e+Lδ)i:i∈I} modulo M; since A generates C_M, e+Lδ is a unit.

In either rectification case A is a unit image of a symmetric subset of [-k-1,k+1], with 0 and k opposite pairs. Flip W signs and use k distinct positive integers <=k+1. Their total <=T(k+1)<M; every added increasing positive term creates at least i fresh sums at stage i (append it to the previous total and the previous total minus each earlier term). So |Σ(W)|>=T(k)+1, contrary to its weak equality. This closes the rectification lemma.

## 8. Uniform and finite rectification

In generator coordinates along d, A consists of <=5 symmetric cyclic runs. For at most one paired run, centers of invariant runs are 0 or M/2. One-coordinate x-box pigeonhole gives q<=x with paired center distance <M/x after doubling the center, then multiplier 2q sends all centers to distance <M/x (invariant centers to 0). For k>=249 take x=5: the invariant radius <=10k and paired distance <M/5+5k<M/4, all multipliers <=10 units. With two paired runs their lengths l,j satisfy l+j+r=k, zero-centered invariant radius r. Two-dimensional 5x5 pigeonhole (26 vectors, box side 1/5) gives t<=25 with both center distances <M/5; run radii <=25k/2, invariant radius <=25k. For k>=249, M=k^2+k+1>250k, so every point's image is strictly within M/4. If t nonunit, gcd(t,M) is prime (least prime >=13), t/g is a unit, and M/g>2k+1 (g<=25). Every cyclic run is injective mod M/g, so every fiber has <=5 points. §7 closes even the nonunit case.

The finite list of composite odd-II orders k^2+k+1 for odd k<249 at least prime >=11 is exactly

    k=29,35,45,47,63,83,87,113,125,129,159,171,183,185,195,197,201,213,225,227,237,239,243.

The [SmallOddII11Agent14.cpp](../sims/SmallOddII11Agent14.cpp) certificate extends the full run classification and exact interval-doubling/gap pruning of A14-31 §8. The shapes are zero-centered and optionally antipodal invariant positive parts of lengths r,t, at most one interior positive run of length l; or zero-centered part plus two interior positive runs of lengths l,j and their negatives. It enumerates every length profile (including absent runs). For the first class, if some x=5..12 satisfies 8x max(r,t)<M and, when l>0, 4M+4x^2(l-1)<=Mx, with all multipliers 2q (1<=q<=x) units, the one-box argument closes that entire profile. The run radius of the antipodal part is <=t, so the inequality is safe.

For two paired runs, try every x,y=5..12, q=xy<=144. Require

    4qr<M,
    4M+2xq(l-1)<=Mx,
    4M+2yq(j-1)<=My.

Pigeonhole over q+1 vectors gives a multiplier <=q with the required strict center distances. For every nonunit t<=q, check g*(max(2r+1,l,j)-1)<M and gcd(t/g,M)=1. Because q<=144<13^2 and all prime divisors >=13, g is prime; the first inequality ensures each of the <=5 original runs injects modulo M/g, hence the fiber bound. This is the new nonunit rectification rule. If a profile passes, §7 closes every placement.

For each other profile, enumerate every positive start of its runs with the exact gap constraints in A14-31 §8. Compute modular doubling by intervals (one pair), or seven absolute-residue intervals (two pairs); safe gap pruning only uses A+[0,e] contained in a translate of 2A for the longest run length e+1. Every hit of exact doubling is independently replayed by direct ordered pairs modulo M and exact subset sums of the k positive sign representatives; it must exceed T(k). All 23 orders passed locally, strict C++17 compile. For k=29,35,45,47,63,83 the remaining doubling hits (3,3,1,1,1,1 respectively) each have minimum support T(k)+2, exceeding the target T(k)+1 by one. For k=87,113,125,129 no unrectified placement hits doubling; k>=159 in the finite list have all profiles box-closed. All tested cases therefore contradict the weak equality. This proves the theorem for every least prime >=11. QED.

## 9. Reproducibility, formalization, and status

Compile both C++ files with g++ -O3 -std=c++17 -Wall -Wextra -Werror (do not define NDEBUG). Run the first with no arguments, and the second with each of the 23 k values above (optional disjoint l-ranges supported). All arithmetic in the finite bound checks fits signed 64-bit; floating sqrt only seeds an integer root corrected by exact comparisons. Expected first output:

    small cap 67 rows exact Q 12 min gap 23; quarter 67 min scaled gap 9131
    small density 4 boundary 438 min numerator gap 1560 endpoint I 2 shapes 964
    orders 1454657 divisors 5339369 coarse weak 37831 refined closed 9329 composite closed 34 residual 2 cases 13 min gap 579
    triangle coarse 8899066 needs refinement 27831 refined 733802 needs augmented 104486 augmented 493553 min gap 1
    endpoint coarse nonfull 1471 refined nonfull 697 individual half exceptions 2 paired repairs 518 exact endpoints 23 cheap extractions 12
    small odd II: 29 35 45 47 63 83 87 113 125 129 159 171 183 185 195 197 201 213 225 227 237 239 243
    PASS

[Mixed11Agent14.lean](../sims/Mixed11Agent14.lean) adds nine strict kernel-checked declarations in Lean 4.36.0-rc2: the two extraction deficit inequalities, two quarter-budget polynomials, proper-run threshold and exact mod-11 exclusion, chain multiplicity-one implication, and universal finite-list adjacent/bridge rigidity (actual Nodup subset cardinality argument, arbitrary label type). All pass --error=hasSorry -DwarningAsError=true with only standard propext, Classical.choice, Quot.sound. These verify the new scalar and finite pigeonhole mechanisms; the entire group-theoretic proof and exhaustive C++-to-Lean bridge are **not** formalized. The literal original statement/support semantics remain A94's Reserve94.lean, unchanged. No unrestricted-original count change. Request independent mathematical review of origin-assisted signed extraction, especially period-lift bookkeeping, exact finite coverage and nonunit graph rectification, then external priority review of the scoped theorem.
